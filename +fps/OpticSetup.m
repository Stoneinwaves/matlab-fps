classdef OpticSetup < handle
    % Virtual accessory choices and the AK optical transition.
    properties (SetAccess=private)
        Choices=[1 1]
        Tuning=zeros(1,4)
        Wanted=false
        Plans=struct('Name',{},'Code',{})
    end
    properties (Access=private)
        Store=[]
        Time=0
        Span=.2
        From=0
    end
    methods
        function obj=OpticSetup(store)
            if nargin<1,return;end
            obj.Store=store;
            data=store.read('ak_accessories_v1',struct('Choices',[1 1]));
            if isstruct(data) && isfield(data,'Choices') && obj.valid(data.Choices)
                obj.Choices=reshape(data.Choices,1,[]);
            end
            if isstruct(data) && isfield(data,'Plans') && isstruct(data.Plans) && all(isfield(data.Plans,{'Name','Code'}))
                obj.Plans=data.Plans(:)';
            end
            if isstruct(data) && isfield(data,'Tuning')
                obj.Tuning=fps.KitCalibration.normalize([2 2 2],obj.Choices,data.Tuning);
            end
        end
        function setRaidKit(obj,choices,tuning)
            obj.Choices=choices;obj.Tuning=tuning;obj.reset();
        end
        function ok=apply(obj,choices,tuning)
            if nargin<3,tuning=obj.Tuning;end
            ok=obj.valid(choices);
            if ~ok,return;end
            tuning=fps.KitCalibration.normalize([2 2 2],choices,tuning);
            if ~isempty(obj.Store) && obj.Store.Available
                ok=obj.Store.write('ak_accessories_v1',struct('Choices',choices,'Plans',obj.Plans,'Tuning',tuning));
            end
            if ok,obj.Choices=choices;obj.Tuning=tuning;obj.reset();end
        end
        function ok=savePlan(obj,name,code)
            name=strtrim(char(name));ok=false;
            if isempty(name),return;end
            name=name(1:min(end,24));
            plans=obj.Plans;index=find(strcmp({plans.Name},name),1);
            if isempty(index),index=min(20,numel(plans)+1);end
            plans(index)=struct('Name',name,'Code',code);
            ok=isempty(obj.Store) || ~obj.Store.Available || ...
                obj.Store.write('ak_accessories_v1',struct('Choices',obj.Choices,'Plans',plans,'Tuning',obj.Tuning));
            if ok,obj.Plans=plans;end
        end
        function yes=installed(obj),yes=obj.Choices(1)>1;end
        function toggle(obj,now,handling)
            obj.From=obj.blend(now);obj.Time=now;obj.Wanted=~obj.Wanted;
            if obj.Wanted,obj.Span=obj.entrySeconds(handling)*max(.05,1-obj.From);
            else,obj.Span=.23*max(.05,obj.From);end
        end
        function alpha=blend(obj,now)
            if obj.From==double(obj.Wanted),alpha=obj.From;return;end
            t=min(1,max(0,(now-obj.Time)/obj.Span));
            alpha=obj.From+(double(obj.Wanted)-obj.From)*t^2*(3-2*t);
        end
        function reset(obj),obj.Wanted=false;obj.From=0;end
    end
    methods (Static)
        function t=entrySeconds(handling)
            t=.32-.16*min(1,max(0,(handling-1)/.39))+.12*max(0,1-handling);
        end
        function value=sway(now,alpha,speed,crouch)
            if alpha<=0,value=[0 0];return;end
            strength=alpha*(.0021+min(4,speed)*.00055)*(1-.32*crouch);
            t=now*3.4;frame=floor(t);u=t-frame;
            u=u*u*(3-2*u);
            points=2*mod(sin([frame;frame+1].*[12.9898 19.619]+[3.51 8.72])*43758.54,1)-1;
            jitter=(1-u)*points(1,:)+u*points(2,:);
            value=strength*(.62*sin([3.22 2.17]*now+[0 1])+.38*jitter);
        end
        function [names]=names(slot)
            if slot==4,names={'原装','反射瞄具','宽窗全息'};
            else,names={'关闭','蓝色镭射','红色镭射','绿色镭射','紫色镭射'};end
        end
        function factor=hipFactor(id)
            values=[1 .82 .76 .72 .68];factor=values(id);
        end
        function color=color(id)
            palette=[.75 .75 .75;.18 .52 1;1 .20 .15;.20 1 .34;.73 .32 1];
            color=palette(id,:);
        end
        function yes=valid(choices)
            yes=isnumeric(choices)&&numel(choices)==2&&ismember(choices(1),1:3)&&ismember(choices(2),1:5);
        end
        function code=encode(ids,position,extras,tuning)
            code=fps.LoadoutExperiment.makeCode(ids,position);
            if nargin<4,tuning=[position 0 0 0];end
            tuning=fps.KitCalibration.normalize(ids,extras,tuning);
            if extras(1)>2 || any(tuning(2:4)~=0)
                code=sprintf('%s-%d%d-%03d-%03d-%03d',['AK3' code(4:end)],extras,round(100*(1+tuning(2:4))));
            elseif any(extras>1),code=sprintf('%s-%d%d',['AK2' code(4:end)],extras);end
        end
        function [ok,ids,p,extras,tuning]=decode(code)
            code=upper(strtrim(char(code)));extras=[1 1];tuning=zeros(1,4);
            if startsWith(code,'AK3-')
                pieces=regexp(code,'^AK3-(\d{3}-\d{3})-([1-3][1-5])-(\d{3})-(\d{3})-(\d{3})$','tokens','once');
                if isempty(pieces),ok=false;ids=[];p=0;return;end
                raw=cellfun(@str2double,pieces(3:5));
                if any(raw>200),ok=false;ids=[];p=0;return;end
                tuning(2:4)=raw/100-1;
                extras=double(pieces{2})-double('0');
                code=['AK1-' pieces{1}];
            end
            if startsWith(code,'AK2-')
                if isempty(regexp(code,'^AK2-\d{3}-\d{3}-[12][1-5]$','once'))
                    ok=false;ids=[];p=0;return
                end
                extras=double(code(end-1:end))-double('0');
                code=['AK1' code(4:end-3)];
            end
            [ok,ids,p]=fps.LoadoutExperiment.parseCode(code);
            if ok,tuning(1)=p;tuning=fps.KitCalibration.normalize(ids,extras,tuning);end
        end
    end
end
