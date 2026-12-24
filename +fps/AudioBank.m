classdef AudioBank < handle
    % Preloaded native MATLAB audio with bounded voice pools.
    properties
        Enabled = true
        IndependentHeadshots = false
    end
    properties (SetAccess=private)
        Ready = false
        LastError = ''
        PlayerCount = 0
        Attempts = 0
        Failures = 0
        LoadedFiles = {}
        BackendName = 'MATLAB'
        Underruns = 0
        MixPeak = 0
        OutputPeak = 0
        LimitedBlocks = 0
    end
    properties (Access=private)
        Pools = struct()
        Next = struct()
        Engine = []
        Levels = ones(1,5)
    end
    methods
        function obj=AudioBank(projectRoot,enabled,mixer)
            if nargin<1,projectRoot=fileparts(fileparts(mfilename('fullpath')));end
            if nargin>1,obj.Enabled=logical(enabled);end
            folder=fullfile(projectRoot,'fps_audio');
            shots={'usp.wav','ak47.wav','m4a1s.wav','awp.wav'};
            if nargin>2 && mixer==2 && ispc && isfile(fullfile(folder,'fps_audio_engine_v6.dll'))
                try
                    NET.addAssembly(fullfile(folder,'fps_audio_engine_v6.dll'));
                    obj.Engine=FpsAudioV6.Engine(folder);
                    obj.Ready=logical(obj.Engine.Ready);obj.PlayerCount=double(obj.Engine.PlayerCount);
                    obj.BackendName='Windows waveOut worker v6';
                    return
                catch err
                    obj.LastError=err.message;
                    if ~isempty(obj.Engine),obj.Engine.Dispose();obj.Engine=[];end
                end
            end
            if nargin>2 && mixer && ispc && isfile(fullfile(projectRoot,'fps_desktop_v5.dll'))
                try
                    NET.addAssembly(fullfile(projectRoot,'fps_desktop_v5.dll'));
                    obj.Engine=FpsDesktopV5.Engine(folder);
                    obj.Ready=logical(obj.Engine.Ready);obj.PlayerCount=double(obj.Engine.PlayerCount);
                    obj.BackendName='Windows waveOut worker v5';
                    return
                catch err
                    obj.LastError=err.message;
                    if ~isempty(obj.Engine),obj.Engine.Dispose();obj.Engine=[];end
                end
            end
            if ispc && isfile(fullfile(folder,'fps_audio_engine_v4.dll'))
                try
                    NET.addAssembly(fullfile(folder,'fps_audio_engine_v4.dll'));
                    obj.Engine=FpsAudioV4.Engine(folder);
                    obj.Ready=logical(obj.Engine.Ready);obj.PlayerCount=double(obj.Engine.PlayerCount);
                    obj.BackendName='Windows waveOut worker v4';
                    names=[shots arrayfun(@(n)sprintf('kill%d.wav',n),1:5,'UniformOutput',false) ...
                        {'headshot.wav','scope.wav','hurt.wav','knife_draw.wav','gun_draw.wav','pistol_draw.wav','knife_swing.wav','step1.wav','step2.wav'}];
                    obj.LoadedFiles=cellfun(@(n)fullfile(folder,n),names,'UniformOutput',false);
                    return
                catch err
                    obj.LastError=err.message;
                    if ~isempty(obj.Engine),obj.Engine.Dispose();obj.Engine=[];end
                end
            end
            if ispc && isfile(fullfile(folder,'fps_audio_engine_v3.dll'))
                try
                    NET.addAssembly(fullfile(folder,'fps_audio_engine_v3.dll'));
                    obj.Engine=FpsAudioV3.Engine(folder);
                    obj.Ready=logical(obj.Engine.Ready);obj.PlayerCount=double(obj.Engine.PlayerCount);
                    obj.BackendName='Windows waveOut worker v3';
                    names=[shots arrayfun(@(n)sprintf('kill%d.wav',n),1:5,'UniformOutput',false) ...
                        {'headshot.wav','scope.wav','hurt.wav','knife_draw.wav','gun_draw.wav','pistol_draw.wav','knife_swing.wav','step1.wav','step2.wav'}];
                    obj.LoadedFiles=cellfun(@(n)fullfile(folder,n),names,'UniformOutput',false);
                    return
                catch err
                    obj.LastError=err.message;
                    if ~isempty(obj.Engine),obj.Engine.Dispose();obj.Engine=[];end
                end
            end
            if ispc && isfile(fullfile(folder,'fps_audio_engine_v2.dll'))
                try
                    NET.addAssembly(fullfile(folder,'fps_audio_engine_v2.dll'));
                    obj.Engine=FpsAudioV2.Engine(folder);
                    obj.Ready=logical(obj.Engine.Ready);obj.PlayerCount=double(obj.Engine.PlayerCount);
                    obj.BackendName='Windows waveOut worker v2';
                    names=[shots arrayfun(@(n)sprintf('kill%d.wav',n),1:5,'UniformOutput',false) {'headshot.wav','scope.wav','hurt.wav'}];
                    obj.LoadedFiles=cellfun(@(n)fullfile(folder,n),names,'UniformOutput',false);
                    return
                catch err
                    obj.LastError=err.message;
                    if ~isempty(obj.Engine),obj.Engine.Dispose();obj.Engine=[];end
                end
            end
            if ispc && isfile(fullfile(folder,'fps_audio_engine.dll'))
                try
                    NET.addAssembly(fullfile(folder,'fps_audio_engine.dll'));
                    obj.Engine=FpsAudio.Engine(folder);
                    obj.Ready=logical(obj.Engine.Ready);obj.PlayerCount=double(obj.Engine.PlayerCount);
                    obj.BackendName='Windows waveOut worker';
                    names=[shots arrayfun(@(n)sprintf('kill%d.wav',n),1:5,'UniformOutput',false) {'headshot.wav','scope.wav','hurt.wav'}];
                    obj.LoadedFiles=cellfun(@(n)fullfile(folder,n),names,'UniformOutput',false);
                    return
                catch err
                    obj.LastError=err.message;
                    if ~isempty(obj.Engine),obj.Engine.Dispose();obj.Engine=[];end
                end
            end
            for index=1:4
                obj.loadPool(sprintf('shot%d',index),fullfile(folder,shots{index}),4,.48);
            end
            for streak=1:5
                obj.loadPool(sprintf('kill%d',streak),fullfile(folder,sprintf('kill%d.wav',streak)),2,.60);
            end
            obj.loadPool('headshot',fullfile(folder,'headshot.wav'),2,.32);
            obj.loadPool('scope',fullfile(folder,'scope.wav'),1,.42);
            obj.loadPool('hurt',fullfile(folder,'hurt.wav'),2,.36);
            obj.Ready=obj.PlayerCount>0;
        end
        function playShot(obj,index)
            if ~isscalar(index) || ~isfinite(index) || index<1 || index>4,return;end
            obj.playKey(sprintf('shot%d',round(index)));
        end
        function playKill(obj,streak,headshot)
            if nargin<3,headshot=false;end
            streak=max(1,min(5,round(streak)));
            if headshot && ~obj.IndependentHeadshots,obj.playKey('headshot');end
            obj.playKey(sprintf('kill%d',streak));
        end
        function playHeadshot(obj),obj.playKey('headshot');end
        function playEquip(obj,kind)
            keys={'knife_draw','gun_draw','pistol_draw'};obj.playKey(keys{kind});
        end
        function playKnife(obj),obj.playKey('knife_swing');end
        function playStep(obj,variant,range)
            if nargin<3,range=0;end
            keys={'step1','step2','npcnear1','npcnear2','npcfar1','npcfar2'};
            offset=0;if range>0,offset=2;if range>8,offset=4;end;end
            obj.playKey(keys{offset+1+mod(variant,2)});
        end
        function playScope(obj),obj.playKey('scope');end
        function playReload(obj,index,stage)
            names={'reload_usp_out','reload_usp_in','reload_ak_out','reload_ak_in','reload_m4_out','reload_m4_in','reload_awp_out','reload_awp_in'};
            obj.playKey(names{2*(index-1)+stage});
        end
        function playBolt(obj,stage)
            names={'bolt_back','bolt_forward'};obj.playKey(names{stage});
        end
        function playEnemyShot(obj,range)
            if range>24,return;end
            if range>10,obj.playKey('npcshotfar');else,obj.playKey('npcshotnear');end
        end
        function playHurt(obj),obj.playKey('hurt');end
        function setLevels(obj,levels)
            obj.Levels=levels;
            if any(contains(obj.BackendName,{'v5','v6'}))
                obj.Engine.SetLevels(levels(1),levels(2),levels(3),levels(4),levels(5));
            end
        end
        function stats=diagnostics(obj)
            if ~isempty(obj.Engine) && any(contains(obj.BackendName,{'v2','v3','v4','v5','v6'}))
                obj.Ready=logical(obj.Engine.Ready);
                obj.Underruns=double(obj.Engine.QueueEmptyEvents);obj.MixPeak=double(obj.Engine.MaxMixPeak);
                obj.OutputPeak=double(obj.Engine.MaxOutputPeak);obj.LimitedBlocks=double(obj.Engine.LimitedBlocks);
                obj.Failures=double(obj.Engine.Failures);
                if obj.Failures>0,obj.LastError=char(obj.Engine.LastError);end
            end
            stats=struct('Backend',obj.BackendName,'Underruns',obj.Underruns,'MixPeak',obj.MixPeak, ...
                'OutputPeak',obj.OutputPeak,'LimitedBlocks',obj.LimitedBlocks,'Failures',obj.Failures);
        end
        function stopAll(obj)
            if ~isempty(obj.Engine),obj.Engine.StopAll();return;end
            names=fieldnames(obj.Pools);
            for k=1:numel(names)
                pool=obj.Pools.(names{k});
                for voice=1:numel(pool)
                    try,stop(pool{voice});catch,end
                end
            end
        end
        function delete(obj)
            if ~isempty(obj.Engine),obj.Engine.Dispose();obj.Engine=[];end
            obj.stopAll();
            names=fieldnames(obj.Pools);
            for k=1:numel(names)
                pool=obj.Pools.(names{k});
                for voice=1:numel(pool)
                    try,delete(pool{voice});catch,end
                end
            end
            obj.Pools=struct();obj.Next=struct();obj.PlayerCount=0;obj.Ready=false;
        end
    end
    methods (Access=private)
        function loadPool(obj,key,file,count,gain)
            obj.Pools.(key)={};obj.Next.(key)=1;
            if ~isfile(file)
                obj.LastError=['Audio asset missing: ' file];return
            end
            pool={};
            try
                [samples,rate]=audioread(file);
                if isempty(samples) || size(samples,2)>2 || rate<8000,error('fps:AudioFormat','Unsupported audio file');end
                % Original recordings, no synthesized gun or kill effects.
                samples=max(-.99,min(.99,gain*samples));
                obj.LoadedFiles{end+1}=file;
                pool=cell(1,count);
                for k=1:count
                    pool{k}=audioplayer(samples,rate,16);
                end
                obj.Pools.(key)=pool;obj.PlayerCount=obj.PlayerCount+numel(pool);
            catch err
                for k=1:numel(pool),try,delete(pool{k});catch,end;end
                obj.LastError=err.message;
            end
        end
        function playKey(obj,key)
            if ~isempty(obj.Engine)
                if ~obj.Enabled || ~obj.Ready,return;end
                names={'shot1','shot2','shot3','shot4','kill1','kill2','kill3','kill4','kill5','headshot','scope','hurt','knife_draw','gun_draw','pistol_draw','knife_swing','step1','step2','npcnear1','npcnear2','npcfar1','npcfar2','reload_usp_out','reload_usp_in','reload_ak_out','reload_ak_in','reload_m4_out','reload_m4_in','reload_awp_out','reload_awp_in','bolt_back','bolt_forward','npcshotnear','npcshotfar'};
                id=find(strcmp(names,key),1);if isempty(id),return;end
                if id>22 && ~any(contains(obj.BackendName,{'v4','v5','v6'})),return;end
                if id>12 && ~any(contains(obj.BackendName,{'v3','v4','v5','v6'})),return;end
                obj.Attempts=obj.Attempts+1;
                try
                    obj.Engine.Play(int32(id-1));obj.Failures=double(obj.Engine.Failures);
                    if obj.Failures>0,obj.LastError=char(obj.Engine.LastError);end
                catch err
                    obj.Failures=obj.Failures+1;obj.LastError=err.message;
                end
                return
            end
            if ~obj.Enabled || ~obj.Ready || ~isfield(obj.Pools,key),return;end
            pool=obj.Pools.(key);count=numel(pool);if count==0,return;end
            obj.Attempts=obj.Attempts+1;
            first=obj.Next.(key);chosen=first;
            % Prefer an idle voice; if all are busy only recycle the oldest tail.
            for offset=0:count-1
                candidate=1+mod(first+offset-1,count);
                try
                    if ~isplaying(pool{candidate}),chosen=candidate;break;end
                catch
                end
            end
            player=pool{chosen};obj.Next.(key)=1+mod(chosen,count);
            try
                if isplaying(player),stop(player);end
                play(player);
            catch err
                obj.Failures=obj.Failures+1;obj.LastError=err.message;
                % No global disable: a transient voice/device failure must not
                % permanently silence all subsequent shots.
            end
        end
    end
end
