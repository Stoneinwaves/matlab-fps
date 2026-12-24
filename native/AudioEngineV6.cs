using System;
using System.Collections.Concurrent;
using System.Collections.Generic;
using System.IO;
using System.Runtime.InteropServices;
using System.Threading;

namespace FpsAudioV6 {
    // One persistent OS output stream. MATLAB only queues small sound IDs.
    public sealed class Engine : IDisposable {
        const int Rate = 44100, Frames = 441, BufferCount = 4, FadeFrames = 882, AttackFrames = 88;
        sealed class Clip { public float[] Samples; public int Group; public Voice[] Voices; }
        sealed class Voice {
            public int Position = -1, FadeRemaining = -1, AgeFrames;
            public int TailPosition = -1, TailRemaining;
            public float TailGain = 1;
            public long Started;
        }
        readonly List<Clip> clips = new List<Clip>();
        readonly ConcurrentQueue<int> events = new ConcurrentQueue<int>();
        readonly IntPtr[] headers = new IntPtr[BufferCount];
        readonly IntPtr[] buffers = new IntPtr[BufferCount];
        readonly float[] mix = new float[Frames * 2];
        readonly byte[] pcm = new byte[Frames * 4];
        readonly int headerSize = Marshal.SizeOf(typeof(WaveHeader));
        readonly AutoResetEvent bufferReady = new AutoResetEvent(false);
        IntPtr output;
        Thread worker;
        volatile bool running;
        long sequence;
        int disposed;
        float limiterGain = 1;
        volatile float[] volume = { 1, 1, 1, 1, 1 };
        public void SetLevels(double master, double weapons, double steps, double feedback, double other) {
            volume = new float[] { Clamp(master), Clamp(weapons), Clamp(steps), Clamp(feedback), Clamp(other) };
        }
        static float Clamp(double value) {
            return Double.IsNaN(value) ? 0 : (float)Math.Max(0, Math.Min(1, value));
        }
        public string LastError = "";
        public int Failures;
        public int Requests;
        public int QueueEmptyEvents;
        public int LimitedBlocks;
        public double MaxMixPeak;
        public double MaxOutputPeak;
        public int PlayerCount { get; private set; }
        public int LoadedFiles { get { return clips.Count; } }
        public bool Ready { get { return running; } }

        public Engine(string folder) : this(folder, true) {}
        public Engine(string folder, bool startOutput) {
            string[] names = { "usp", "ak47", "m4a1s", "awp", "kill1", "kill2", "kill3", "kill4", "kill5", "headshot", "scope", "hurt", "knife_draw", "gun_draw", "pistol_draw", "knife_swing", "step1", "step2", "step1", "step2", "step1", "step2", "reload_usp_out", "reload_usp_in", "reload_ak_out", "reload_ak_in", "reload_m4_out", "reload_m4_in", "reload_awp_out", "reload_awp_in", "bolt_back", "bolt_forward", "ak47", "ak47" };
            for (int k = 0; k < names.Length; ++k) {
                int voices = k < 4 ? 4 : k == 10 ? 1 : k >= 16 ? 3 : 2;
                float gain = k < 4 ? .32f : k < 9 ? .36f : k == 9 ? .18f : k == 10 ? .30f : .22f;
                if (k >= 4 && k <= 8) {
                    double[] liftDb = { 2.5, 2, 3.5, 5, 5 };
                    gain *= (float)Math.Pow(10, liftDb[k - 4] / 20);
                }
                if (k >= 12) gain = k < 16 ? .20f : k < 18 ? .13f : k < 20 ? .055f : k < 22 ? .020f : k < 32 ? .18f : k == 32 ? .07f : .025f;
                int group = k < 4 || k >= 32 ? 1 : k >= 16 && k < 22 ? 2 : k <= 9 ? 3 : 4;
                clips.Add(new Clip { Group = group, Samples = LoadWave(Path.Combine(folder, names[k] + ".wav"), gain), Voices = NewVoices(voices) });
                PlayerCount += voices;
            }
            running = true;
            if (!startOutput) return;
            try {
                WaveFormat format = new WaveFormat { FormatTag = 1, Channels = 2, SamplesPerSec = Rate, AvgBytesPerSec = Rate * 4, BlockAlign = 4, BitsPerSample = 16, Extra = 0 };
                // CALLBACK_EVENT: the device wakes the worker on completed buffers.
                Check(waveOutOpen(out output, UInt32.MaxValue, ref format, bufferReady.SafeWaitHandle.DangerousGetHandle(), IntPtr.Zero, 0x50000), "open");
                for (int k = 0; k < BufferCount; ++k) {
                    buffers[k] = Marshal.AllocHGlobal(pcm.Length);
                    headers[k] = Marshal.AllocHGlobal(headerSize);
                    Marshal.Copy(pcm, 0, buffers[k], pcm.Length);
                    WaveHeader header = new WaveHeader { Data = buffers[k], BufferLength = (uint)pcm.Length };
                    Marshal.StructureToPtr(header, headers[k], false);
                    Check(waveOutPrepareHeader(output, headers[k], headerSize), "prepare");
                    Check(waveOutWrite(output, headers[k], headerSize), "write");
                }
                running = true;
                worker = new Thread(Run) { IsBackground = true, Name = "FPS audio", Priority = ThreadPriority.AboveNormal };
                worker.Start();
            } catch { Dispose(); throw; }
        }
        static Voice[] NewVoices(int count) {
            Voice[] result = new Voice[count];
            for (int k = 0; k < count; ++k) result[k] = new Voice();
            return result;
        }
        public void Play(int id) {
            if (!running || id < 0 || id >= clips.Count) return;
            Interlocked.Increment(ref Requests); events.Enqueue(id); bufferReady.Set();
        }
        public void StopAll() { if (running) { events.Enqueue(-1); bufferReady.Set(); } }
        static void Fade(Voice voice) {
            if (voice.Position >= 0 && voice.AgeFrames == 0) { voice.Position = -1; return; }
            if (voice.Position >= 0 && voice.FadeRemaining < 0) voice.FadeRemaining = FadeFrames;
            if (voice.TailRemaining > FadeFrames) voice.TailRemaining = FadeFrames;
        }
        void Drain() {
            int id;
            while (events.TryDequeue(out id)) {
                if (id < 0) {
                    foreach (Clip clip in clips) foreach (Voice voice in clip.Voices) Fade(voice);
                    continue;
                }
                // Kill tiers are a single musical cue, not five simultaneous songs.
                if (id >= 4 && id <= 8)
                    for (int group = 4; group <= 8; ++group) foreach (Voice voice in clips[group].Voices) Fade(voice);
                if (id == 9) foreach (Voice voice in clips[9].Voices) Fade(voice);
                Clip item = clips[id]; Voice chosen = item.Voices[0];
                foreach (Voice voice in item.Voices) {
                    if (voice.Position < 0) { chosen = voice; break; }
                    if (voice.Started < chosen.Started) chosen = voice;
                }
                // Retain a bounded short tail when reusing a busy gun voice.
                chosen.TailPosition = chosen.Position;
                chosen.TailRemaining = chosen.Position < 0 ? 0 : FadeFrames;
                chosen.TailGain = Math.Min(1f, (float)chosen.AgeFrames / AttackFrames);
                if (chosen.FadeRemaining >= 0) chosen.TailGain *= (float)chosen.FadeRemaining / FadeFrames;
                chosen.Position = 0; chosen.Started = ++sequence; chosen.FadeRemaining = -1; chosen.AgeFrames = 0;
            }
        }
        void RenderBlock() {
            Drain(); Array.Clear(mix, 0, mix.Length);
            float[] levels = volume;
            foreach (Clip clip in clips) foreach (Voice voice in clip.Voices) {
                float level = levels[0] * levels[clip.Group];
                if (voice.Position >= 0) {
                    int count = Math.Min(Frames, (clip.Samples.Length - voice.Position) / 2);
                    for (int frame = 0; frame < count; ++frame) {
                        if (voice.FadeRemaining == 0) { voice.Position = -1; break; }
                        float gain = Math.Min(1f, (float)voice.AgeFrames / AttackFrames);
                        if (voice.FadeRemaining > 0) { gain *= (float)voice.FadeRemaining / FadeFrames; --voice.FadeRemaining; }
                        mix[2 * frame] += clip.Samples[voice.Position] * gain * level;
                        mix[2 * frame + 1] += clip.Samples[voice.Position + 1] * gain * level;
                        voice.Position += 2; ++voice.AgeFrames;
                    }
                    if (voice.Position >= clip.Samples.Length) voice.Position = -1;
                }
                if (voice.TailPosition >= 0 && voice.TailRemaining > 0) {
                    int count = Math.Min(Frames, Math.Min(voice.TailRemaining, (clip.Samples.Length - voice.TailPosition) / 2));
                    for (int frame = 0; frame < count; ++frame) {
                        float gain = chosenGain(voice);
                        mix[2 * frame] += clip.Samples[voice.TailPosition] * gain * level;
                        mix[2 * frame + 1] += clip.Samples[voice.TailPosition + 1] * gain * level;
                        voice.TailPosition += 2; --voice.TailRemaining;
                    }
                    if (voice.TailPosition >= clip.Samples.Length || voice.TailRemaining == 0) voice.TailPosition = -1;
                }
            }
            float peak = 0;
            for (int k = 0; k < mix.Length; ++k) peak = Math.Max(peak, Math.Abs(mix[k]));
            MaxMixPeak = Math.Max(MaxMixPeak, peak);
            float target = peak > .90f ? .90f / peak : 1f;
            if (target < .9999f) ++LimitedBlocks;
            // Look at this complete unplayed block: attack before overload, then
            // release smoothly over 180ms. Scaling avoids flat hard-clipped peaks.
            if (target < limiterGain) limiterGain = target;
            float release = (float)Math.Exp(-1.0 / (.180 * Rate));
            for (int frame = 0; frame < Frames; ++frame) {
                limiterGain = target + (limiterGain - target) * release;
                for (int channel = 0; channel < 2; ++channel) {
                    int k = 2 * frame + channel;
                    float value = mix[k] * limiterGain;
                    MaxOutputPeak = Math.Max(MaxOutputPeak, Math.Abs(value));
                    short sample = (short)(value * 32767);
                    pcm[2 * k] = (byte)(sample & 255); pcm[2 * k + 1] = (byte)((sample >> 8) & 255);
                }
            }
        }
        void Fill(IntPtr destination) {
            RenderBlock();
            Marshal.Copy(pcm, 0, destination, pcm.Length);
        }
        static float chosenGain(Voice voice) { return voice.TailGain * voice.TailRemaining / FadeFrames; }
        // Deterministic offline preview uses the exact mixer, no output device.
        public byte[] RenderOfflineBlock() {
            if (worker != null || output != IntPtr.Zero) throw new InvalidOperationException("Offline engine required");
            RenderBlock(); return (byte[])pcm.Clone();
        }
        void Run() {
            try {
                int next = 0;
                while (running) {
                    int done = 0;
                    for (int k = 0; k < BufferCount; ++k)
                        if ((((WaveHeader)Marshal.PtrToStructure(headers[k], typeof(WaveHeader))).Flags & 1) != 0) ++done;
                    if (done == BufferCount) Interlocked.Increment(ref QueueEmptyEvents);
                    WaveHeader header = (WaveHeader)Marshal.PtrToStructure(headers[next], typeof(WaveHeader));
                    if ((header.Flags & 1) != 0) {
                        Fill(buffers[next]);
                        Check(waveOutWrite(output, headers[next], headerSize), "stream");
                        next = (next + 1) % BufferCount;
                    } else bufferReady.WaitOne(10);
                }
            } catch (Exception error) { LastError = error.Message; Interlocked.Increment(ref Failures); running = false; }
        }
        static void Check(uint result, string operation) {
            if (result != 0) throw new InvalidOperationException("waveOut " + operation + " failed (" + result + ")");
        }
        public void Dispose() {
            if (Interlocked.Exchange(ref disposed, 1) != 0) return;
            running = false;
            bufferReady.Set();
            if (worker != null && worker != Thread.CurrentThread) worker.Join();
            if (output != IntPtr.Zero) waveOutReset(output);
            for (int k = 0; k < BufferCount; ++k) {
                if (headers[k] != IntPtr.Zero) {
                    if (output != IntPtr.Zero) waveOutUnprepareHeader(output, headers[k], headerSize);
                    Marshal.FreeHGlobal(headers[k]); headers[k] = IntPtr.Zero;
                }
                if (buffers[k] != IntPtr.Zero) { Marshal.FreeHGlobal(buffers[k]); buffers[k] = IntPtr.Zero; }
            }
            if (output != IntPtr.Zero) { waveOutClose(output); output = IntPtr.Zero; }
            bufferReady.Dispose();
        }
        static float[] LoadWave(string path, float gain) {
            ushort channels = 0, bits = 0, format = 0; int rate = 0; byte[] data = null;
            using (BinaryReader reader = new BinaryReader(File.OpenRead(path))) {
                if (new string(reader.ReadChars(4)) != "RIFF") throw new InvalidDataException(path);
                reader.ReadUInt32();
                if (new string(reader.ReadChars(4)) != "WAVE") throw new InvalidDataException(path);
                while (reader.BaseStream.Position + 8 <= reader.BaseStream.Length) {
                    string chunk = new string(reader.ReadChars(4)); int length = reader.ReadInt32();
                    long end = reader.BaseStream.Position + length + (length & 1);
                    if (length < 0 || end > reader.BaseStream.Length + 1) throw new InvalidDataException(path);
                    if (chunk == "fmt ") {
                        format = reader.ReadUInt16(); channels = reader.ReadUInt16(); rate = reader.ReadInt32();
                        reader.ReadInt32(); reader.ReadUInt16(); bits = reader.ReadUInt16();
                    } else if (chunk == "data") data = reader.ReadBytes(length);
                    reader.BaseStream.Position = end;
                }
            }
            if (data == null || rate < 8000 || channels < 1 || channels > 2 || format != 1 || bits != 16)
                throw new InvalidDataException("Expected original PCM16 WAV: " + path);
            int frames = data.Length / (2 * channels), count = (int)Math.Ceiling((double)frames * Rate / rate);
            float[] result = new float[count * 2];
            for (int frame = 0; frame < count; ++frame) {
                double position = (double)frame * rate / Rate; int first = Math.Min(frames - 1, (int)position), second = Math.Min(frames - 1, first + 1);
                float blend = (float)(position - first);
                for (int ch = 0; ch < 2; ++ch) {
                    int channel = Math.Min(ch, channels - 1);
                    float a = BitConverter.ToInt16(data, (first * channels + channel) * 2) / 32768f;
                    float b = BitConverter.ToInt16(data, (second * channels + channel) * 2) / 32768f;
                    result[frame * 2 + ch] = (a + (b - a) * blend) * gain;
                }
            }
            return result;
        }
        [StructLayout(LayoutKind.Sequential, Pack = 2)]
        struct WaveFormat {
            public ushort FormatTag, Channels; public uint SamplesPerSec, AvgBytesPerSec;
            public ushort BlockAlign, BitsPerSample, Extra;
        }
        [StructLayout(LayoutKind.Sequential)]
        struct WaveHeader {
            public IntPtr Data; public uint BufferLength, BytesRecorded; public UIntPtr User;
            public uint Flags, Loops; public IntPtr Next; public UIntPtr Reserved;
        }
        [DllImport("winmm.dll")] static extern uint waveOutOpen(out IntPtr output, uint device, ref WaveFormat format, IntPtr callback, IntPtr instance, uint flags);
        [DllImport("winmm.dll")] static extern uint waveOutPrepareHeader(IntPtr output, IntPtr header, int size);
        [DllImport("winmm.dll")] static extern uint waveOutUnprepareHeader(IntPtr output, IntPtr header, int size);
        [DllImport("winmm.dll")] static extern uint waveOutWrite(IntPtr output, IntPtr header, int size);
        [DllImport("winmm.dll")] static extern uint waveOutReset(IntPtr output);
        [DllImport("winmm.dll")] static extern uint waveOutClose(IntPtr output);
    }
}
