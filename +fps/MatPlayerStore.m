classdef MatPlayerStore < handle
    % Per-player settings. Same read/write contract as earlier sessions.
    properties (SetAccess=private)
        Path
        Notice=''
        Available=false
    end
    properties (Access=private)
        Values=struct()
        Recovered=false
    end
    methods
        function obj=MatPlayerStore(folder)
            obj.Path=fullfile(folder,'玩家资料.mat');
            try
                if ~isfolder(folder),mkdir(folder);end
                if isfile(obj.Path) || isfile([obj.Path '.bak'])
                    try
                        obj.Values=obj.readFile(obj.Path);
                    catch
                        obj.Values=obj.readFile([obj.Path '.bak']);
                        obj.Recovered=true;
                        obj.Notice='已用上次有效备份恢复设置。';
                    end
                end
                obj.Available=true;
            catch
                obj.Notice='资料无法读取，已停止写入。';
            end
        end
        function value=read(obj,key,otherwiseValue)
            value=otherwiseValue;
            if obj.Available && isfield(obj.Values,key)
                value=obj.Values.(key);
            end
        end
        function ok=write(obj,key,value)
            ok=false;
            if ~obj.Available || ~isvarname(key),return;end
            candidate=obj.Values;
            candidate.(key)=value;
            folder=fileparts(obj.Path);
            temp=[tempname(folder) '.mat'];
            try
                data=candidate; %#ok<NASGU>
                save(temp,'data','-v7');
                if ~isequaln(obj.readFile(temp),candidate)
                    error('fps:verify','资料回读校验未通过。');
                end
                if isfile(obj.Path) && ~obj.Recovered
                    obj.readFile(obj.Path);
                    copyfile(obj.Path,[obj.Path '.bak'],'f');
                end
                movefile(temp,obj.Path,'f');
                obj.Values=candidate;
                obj.Recovered=false;
                obj.Notice='';ok=true;
            catch err
                if isfile(temp),delete(temp);end
                obj.Notice=['保存资料失败，保留原值。' err.message];
            end
        end
    end
    methods (Static,Access=private)
        function value=readFile(file)
            if ~isfile(file),error('fps:missing','没有存档。');end
            record=load(file,'data','-mat');
            assert(isfield(record,'data') && isstruct(record.data) && isscalar(record.data));
            value=record.data;
        end
    end
end
