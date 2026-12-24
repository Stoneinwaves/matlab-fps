classdef LoadoutExperiment < handle
    % Shop and repeatable A/B trials for the in-game weapon model.
    properties (SetAccess=private)
        Parts
        Wallet = 3400
        Owned = false(3,5)
        Equipped = [1 1 1]
        InstalledPosition = 0
        Plans = struct('Name',{},'Code',{})
        StrongPreset=false
        UnlimitedBudget=false
    end
    properties (Access=private)
        Base
        Store=[]
    end
    methods
        function obj=LoadoutExperiment(store,strongPreset)
            guns=fps.weaponCatalog('models');
            obj.Base=guns(2);
            if nargin>1,obj.StrongPreset=logical(strongPreset);end
            % Price, vertical scale delta, horizontal delta, handling, stability.
            % All values are invented game balance parameters.
            obj.Parts={
                fps.LoadoutExperiment.items({'原装','垂直握把','斜角握把','短直握把','紧凑斜角握把'}, ...
                [0 0 0 0 0; 720 -.22 -.04 -.11 .09; 770 -.05 -.21 -.07 .05; ...
                 540 -.12 -.09 .04 -.03; 690 -.08 -.14 .11 -.06])
                fps.LoadoutExperiment.items({'原装','折叠枪托','伸缩枪托','固定枪托','长型固定枪托'}, ...
                [0 0 0 0 0; 720 .03 -.04 .18 -.08; 950 -.12 -.10 -.09 .16; ...
                 850 -.07 -.08 .04 .07; 1120 -.16 -.13 -.17 .20])
                fps.LoadoutExperiment.items({'原装','紧凑补偿器','制退器','长型补偿器','开槽消焰器'}, ...
                [0 0 0 0 0; 960 -.19 -.03 -.05 .02; 990 -.03 -.19 -.05 .02; ...
                 1090 -.12 -.12 -.09 .07; 630 -.06 -.08 .08 -.04])
                };
            obj.Owned(:,1)=true;
            if nargin>0,obj.Store=store;obj.restore();end
        end
        function setRaidKit(obj,indices,position)
            obj.Equipped=indices;obj.InstalledPosition=position;
        end
        function total=price(obj,indices)
            total=0;
            for k=1:numel(obj.Parts)
                if ~obj.Owned(k,indices(k))
                    total=total+obj.Parts{k}(indices(k)).Price;
                end
            end
        end
        function [purchased,message]=install(obj,indices,position)
            total=obj.price(indices);
            if obj.UnlimitedBudget,total=0;end
            purchased=total<=obj.Wallet;
            message='余额不足，未购买。';
            if ~purchased,return;end
            candidate=obj.snapshot();
            for k=1:numel(obj.Parts),candidate.Owned(k,indices(k))=true;end
            candidate.Wallet=obj.Wallet-total;
            candidate.Equipped=indices;
            candidate.InstalledPosition=position*(indices(1)~=1);
            [purchased,message]=obj.commit(candidate);
        end
        function setUnlimitedBudget(obj,on)
            obj.UnlimitedBudget=logical(on);
        end
        function [ok,message]=savePlan(obj,name,indices,position)
            name=strtrim(char(name));
            if isempty(name),ok=false;message='请填写方案名称。';return;end
            name=name(1:min(numel(name),24));
            candidate=obj.snapshot();
            code=obj.makeCode(indices,position);
            row=find(strcmp({candidate.Plans.Name},name),1);
            if isempty(row),row=min(20,numel(candidate.Plans)+1);end
            candidate.Plans(row)=struct('Name',name,'Code',code);
            [ok,message]=obj.commit(candidate);
        end
        function [definition,stats]=configuration(obj,indices,position)
            changes=zeros(1,4);
            for k=1:numel(obj.Parts)
                changes=changes+obj.Parts{k}(indices(k)).Delta;
            end
            if indices(1)~=1
                % Positive slider means forward in the visual preview.
                changes=changes+position*[.065 .035 .10 -.04];
            end
            stats=max(.45,1+changes);
            definition=obj.Base;
            spreadScale=1;
            if obj.StrongPreset && isequal(indices,[2 5 4])
                % The game awards a matching-set bonus, with slower draw.
                stats(1:2)=[.07 .085]*(1+.13*position);
                stats(3)=.54+.05*position;stats(4)=2.05-.10*position;
                spreadScale=.52;
            end
            definition.RecoilPattern=definition.RecoilPattern.*stats(1:2);
            definition.SimRecoilScales=stats(1:2);
            definition.Spread=definition.Spread*spreadScale;
            definition.InaccuracyStand=definition.InaccuracyStand/stats(4);
            definition.InaccuracyCrouch=definition.InaccuracyCrouch/stats(4);
            definition.InaccuracyFire=definition.InaccuracyFire/stats(4);
            definition.EquipHandling=stats(3);
        end
        function [a,b]=compare(obj,indices,position,distance,shots,seed,crouched,hipFactor,extras,tune)
            base=obj.Base;
            modified=obj.configuration(indices,position);
            if nargin>=8,modified.HipRecoilScale=hipFactor;end
            if nargin>=10,modified=fps.KitCalibration.configuration(obj,indices,extras,tune);end
            a=fps.LoadoutExperiment.trial(base,distance,shots,seed,crouched);
            b=fps.LoadoutExperiment.trial(modified,distance,shots,seed,crouched);
        end
    end
    methods (Static)
        function [a,b]=compareDefinitions(original,modified,distance,shots,seed,crouched)
            a=fps.LoadoutExperiment.trial(original,distance,shots,seed,crouched);
            b=fps.LoadoutExperiment.trial(modified,distance,shots,seed,crouched);
        end
        function code=makeCode(ids,position)
            code=sprintf('AK1-%d%d%d-%03d',ids,round(100*(1+position*(ids(1)~=1))));
        end
        function [ok,ids,position]=parseCode(code)
            token=regexp(upper(strtrim(char(code))),'^AK1-([1-5])([1-5])([1-5])-(\d{3})$','tokens','once');
            ok=~isempty(token);ids=[];position=0;
            if ~ok,return;end
            n=cellfun(@str2double,token);ok=n(4)<=200;
            if ok,ids=n(1:3);position=(n(4)/100-1)*(ids(1)~=1);end
        end
    end
    methods (Access=private)
        function data=snapshot(obj)
            data=struct('Wallet',obj.Wallet,'Owned',obj.Owned,'Equipped',obj.Equipped, ...
                'InstalledPosition',obj.InstalledPosition,'Plans',obj.Plans);
        end
        function [ok,message]=commit(obj,data)
            ok=true;message='已保存。';
            if ~isempty(obj.Store)
                if obj.Store.Available
                    ok=obj.Store.write('ak_workbench_v1',data);
                    if ~ok,message=obj.Store.Notice;return;end
                else
                    message='已应用于本次运行，数据库当前不可用。';
                end
            end
            obj.Wallet=data.Wallet;obj.Owned=data.Owned;obj.Equipped=data.Equipped;
            obj.InstalledPosition=data.InstalledPosition;obj.Plans=data.Plans;
        end
        function restore(obj)
            data=obj.Store.read('ak_workbench_v1',obj.snapshot());
            try
                assert(isnumeric(data.Wallet)&&isscalar(data.Wallet)&&isfinite(data.Wallet)&&data.Wallet>=0&&data.Wallet<=3400);
                assert(isequal(size(data.Owned),[3 5])&&all(ismember(data.Owned(:),[0 1])));
                ids=reshape(data.Equipped,1,[]);
                assert(numel(ids)==3&&all(ismember(ids,1:5))&&isscalar(data.InstalledPosition)&&abs(data.InstalledPosition)<=1);
                for k=1:3,assert(data.Owned(k,ids(k)));end
                if isempty(data.Plans),data.Plans=obj.Plans;end
                assert(isstruct(data.Plans) && numel(data.Plans)<=20);
                for k=1:numel(data.Plans)
                    assert(ischar(data.Plans(k).Name) && obj.parseCode(data.Plans(k).Code));
                end
                obj.Owned=logical(data.Owned);obj.Owned(:,1)=true;obj.Equipped=ids;
                obj.Wallet=data.Wallet;obj.InstalledPosition=data.InstalledPosition;obj.Plans=data.Plans;
            catch
                % Keep defaults if the record cannot be understood.
            end
        end
    end
    methods (Static, Access=private)
        function entries=items(names,values)
            for k=numel(names):-1:1
                entries(k)=struct('Name',names{k},'Price',values(k,1),'Delta',values(k,2:5));
            end
        end
        function result=trial(definition,distance,shots,seed,crouched)
            definition.RecoilSeed=seed;
            gun=fps.Weapon(definition);
            points=zeros(shots,2);
            for k=1:shots
                when=(k-1)*definition.Interval;
                assert(gun.fire(when),'fps:ExperimentShot','Expected a successful experimental shot.');
                shot=gun.sampleShot(when,0,true,crouched,false);
                yaw=shot.RecoilBefore(2);
                pitch=max(-1.4,min(1.4,shot.RecoilBefore(1)));
                direction=[cos(yaw)*cos(pitch),sin(yaw)*cos(pitch),sin(pitch)];
                right=[sin(yaw),-cos(yaw),0];
                up=cross(right,direction);
                ray=direction+shot.Offset(1)*right+shot.Offset(2)*up;
                % Aim along +X at a plane perpendicular to the initial view.
                points(k,:)=100*distance*[-ray(2) ray(3)]/ray(1);
            end
            center=mean(points,1);
            result=struct('Points',points,'Center',center,'SD',std(points,0,1), ...
                'RMS',sqrt(mean(sum(points.^2,2))));
        end
    end
end
