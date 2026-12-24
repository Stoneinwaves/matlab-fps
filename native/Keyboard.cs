using System;
using System.Runtime.InteropServices;
using System.Text;

namespace FpsKeysV3 {
    // Sample the chosen virtual keys only when this app is foreground.
    public sealed class Keyboard {
        int[] keys = new int[0];
        readonly StringBuilder title = new StringBuilder(512);
        [DllImport("user32.dll")] static extern IntPtr GetForegroundWindow();
        [DllImport("user32.dll", CharSet=CharSet.Unicode)] static extern int GetWindowText(IntPtr window, StringBuilder text, int count);
        [DllImport("user32.dll")] static extern short GetAsyncKeyState(int key);
        public void Configure(string slots) {
            string[] parts = slots.Split(',');
            if (parts.Length != 27) throw new ArgumentException("Expected 27 key slots.");
            int[] configured = new int[parts.Length];
            for (int k = 0; k < parts.Length; ++k) {
                int vk = Int32.Parse(parts[k]);
                if (vk < 1 || vk > 254) throw new ArgumentOutOfRangeException("slots");
                configured[k] = vk;
            }
            keys = configured;
        }
        bool Foreground(string gameTitle) {
            GetWindowText(GetForegroundWindow(), title, title.Capacity);
            return title.ToString().IndexOf(gameTitle, StringComparison.Ordinal) >= 0;
        }
        public int Read(string gameTitle) {
            if (!Foreground(gameTitle)) return -1;
            int mask = 0;
            for (int k = 0; k < keys.Length; ++k)
                if ((GetAsyncKeyState(keys[k]) & 0x8000) != 0) mask |= 1 << k;
            return mask;
        }
        public int ReadEscape(string gameTitle) {
            if (!Foreground(gameTitle)) return -1;
            return (GetAsyncKeyState(27) & 0x8000) != 0 ? 1 : 0;
        }
    }
}
