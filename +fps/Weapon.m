classdef Weapon < handle
    properties (SetAccess = private)
        Definition
        Magazine
        Reserve
        LastShot = -inf
        ReloadEnds = 0
        BurstShots = 0
        InfiniteReserve = false
    end
    properties (Access=private)
        AccuracyPenalty=0
        AccuracyAt=nan
        RecoilValue=[0 0]
        RecoilAt=-inf
        LastCrouched=false
        LastSampled=-inf
        CachedShot=[]
        NextShotAt=-inf
        Random
    end
    methods
        function obj=Weapon(definition)
            % Old App versions/custom definitions may lack the new fields.
            defaults=fps.weaponCatalog();index=1;
            if isfield(definition,'Id')
                match=find(strcmp({defaults.Id},definition.Id),1);
                if ~isempty(match),index=match;end
            end
            fields=fieldnames(defaults(index));
            for k=1:numel(fields)
                if ~isfield(definition,fields{k}),definition.(fields{k})=defaults(index).(fields{k});end
            end
            obj.Definition=definition;
            obj.Random=RandStream('mt19937ar','Seed',definition.RecoilSeed);
            obj.reset();
        end
        function reset(obj)
            obj.Magazine=obj.Definition.Capacity;
            if obj.InfiniteReserve,obj.Reserve=inf;else,obj.Reserve=obj.Definition.Reserve;end
            obj.LastShot=-inf;obj.ReloadEnds=0;obj.BurstShots=0;
            obj.AccuracyPenalty=0;obj.AccuracyAt=nan;
            obj.RecoilValue=[0 0];obj.RecoilAt=-inf;
            obj.LastCrouched=false;obj.LastSampled=-inf;obj.CachedShot=[];obj.NextShotAt=-inf;
        end
        function update(obj,now)
            if isnan(obj.AccuracyAt),obj.AccuracyAt=now;end
            elapsed=max(0,now-obj.AccuracyAt);
            obj.AccuracyPenalty=obj.AccuracyPenalty*exp(-log(10)*elapsed/obj.recoveryTime(obj.LastCrouched));
            obj.AccuracyAt=now;
            if obj.ReloadEnds>0 && now>=obj.ReloadEnds
                needed=obj.Definition.Capacity-obj.Magazine;
                if obj.InfiniteReserve
                    count=needed;obj.Reserve=inf;
                else
                    count=min(needed,obj.Reserve);obj.Reserve=obj.Reserve-count;
                end
                obj.Magazine=obj.Magazine+count;obj.ReloadEnds=0;
            end
        end
        function fired=fire(obj,now)
            obj.update(now);fired=false;
            gap=now-obj.LastShot;
            if obj.ReloadEnds>0 || now+1e-9<obj.NextShotAt,return;end
            if obj.Magazine==0,obj.reload(now);return;end
            if gap>max(.32,obj.Definition.RecoveryStandFinal)
                obj.BurstShots=0;
            elseif gap>obj.Definition.Interval*1.8
                obj.BurstShots=max(0,obj.BurstShots-floor((gap-obj.Definition.Interval)/.08));
            end
            if obj.Definition.Automatic && isfinite(obj.NextShotAt) && now-obj.NextShotAt<obj.Definition.Interval
                obj.NextShotAt=obj.NextShotAt+obj.Definition.Interval;
            else
                obj.NextShotAt=now+obj.Definition.Interval;
            end
            obj.Magazine=obj.Magazine-1;obj.LastShot=now;obj.BurstShots=obj.BurstShots+1;
            fired=true;
        end
        function [spread,details]=accuracy(obj,now,speed,grounded,crouched,aimed)
            if nargin<3,speed=0;end
            if nargin<4,grounded=true;end
            if nargin<5,crouched=false;end
            if nargin<6,aimed=false;end
            d=obj.Definition;sniper=strcmp(d.Category,'Sniper');
            scoped=sniper && logical(aimed);crouched=logical(crouched);
            if scoped
                if crouched,base=d.ScopedCrouch;else,base=d.ScopedStand;end
                maxSpeed=d.ScopedSpeed;
            else
                if crouched,base=d.InaccuracyCrouch;else,base=d.InaccuracyStand;end
                maxSpeed=d.MaxSpeed;
            end
            if sniper,threshold=.10;else,threshold=.34;end
            moving=max(0,min(1,(abs(speed)/max(.01,maxSpeed)-threshold)/(.95-threshold)));
            moving=moving^1.25*d.InaccuracyMove;
            penalty=obj.AccuracyPenalty;
            if isfinite(obj.AccuracyAt)
                penalty=penalty*exp(-log(10)*max(0,now-obj.AccuracyAt)/obj.recoveryTime(crouched));
            end
            inaccuracy=base+moving+penalty;
            if ~grounded,inaccuracy=inaccuracy+d.InaccuracyJump;end
            cone=d.Spread;spread=cone+inaccuracy;
            details=struct('Spread',cone,'Inaccuracy',inaccuracy,'Base',base, ...
                'Movement',moving,'FirePenalty',penalty,'Scoped',scoped,'Cone',spread);
        end
        function shot=sampleShot(obj,now,speed,grounded,crouched,aimed)
            % Call ONCE after fire(now) returned true. Repeating for the same
            % successful shot returns the cached sample, without double recoil.
            assert(isfinite(obj.LastShot) && abs(now-obj.LastShot)<1e-6,'fps:ShotOrder', ...
                'sampleShot must follow a successful fire at the same time');
            if obj.LastSampled==obj.LastShot,shot=obj.CachedShot;return;end
            if nargin<3,speed=0;end
            if nargin<4,grounded=true;end
            if nargin<5,crouched=false;end
            if nargin<6,aimed=false;end
            [spread,metrics]=obj.accuracy(now,speed,grounded,crouched,aimed);
            random=rand(obj.Random,1,4);
            offset=random(1)*metrics.Inaccuracy*[cos(2*pi*random(2)) sin(2*pi*random(2))]+ ...
                random(3)*metrics.Spread*[cos(2*pi*random(4)) sin(2*pi*random(4))];
            pattern=obj.Definition.RecoilPattern;index=min(size(pattern,1),obj.BurstShots);
            previous=[0 0];if index>1,previous=pattern(index-1,:);end
            kick=pattern(index,:)-previous;
            if isfield(obj.Definition,'HipRecoilScale')
                if aimed && isfield(obj.Definition,'SimOptic') && obj.Definition.SimOptic
                    scale=obj.Definition.SimRecoilScales;
                    kick=scale.*[.021+.011*random(1),.031*(2*random(2)-1)];
                    offset=[0 0];
                elseif ~aimed
                    kick=kick*obj.Definition.HipRecoilScale;
                end
            end
            before=obj.recoil(now);obj.RecoilValue=before+kick;obj.RecoilAt=now;
            obj.LastCrouched=logical(crouched);obj.AccuracyAt=now;
            obj.AccuracyPenalty=metrics.FirePenalty+obj.Definition.InaccuracyFire;
            shot=struct('Offset',offset,'Spread',spread,'Inaccuracy',metrics.Inaccuracy, ...
                'Pitch',kick(1),'Yaw',kick(2),'RecoilBefore',before,'Recoil',obj.RecoilValue, ...
                'BurstIndex',obj.BurstShots);
            obj.LastSampled=obj.LastShot;obj.CachedShot=shot;
        end
        function value=recoil(obj,now)
            elapsed=max(0,now-obj.RecoilAt-obj.Definition.RecoilHold);
            value=obj.RecoilValue*exp(-obj.Definition.RecoilRecovery*elapsed);
        end
        function amount=damage(obj,region,distance,armored)
            if nargin<3,distance=0;end
            if nargin<4,armored=false;end
            switch lower(char(region))
                case 'head',multiplier=obj.Definition.HeadMultiplier;
                case {'stomach','abdomen'},multiplier=1.25;
                case {'leg','legs','foot'},multiplier=.75;
                otherwise,multiplier=1; % chest, arm, shoulder
            end
            % 500 Source units = 12.5 project metres (0.025m per unit).
            amount=obj.Definition.BodyDamage*multiplier*obj.Definition.RangeModifier^(max(0,distance)/12.5);
            if armored && ~any(strcmpi(region,{'leg','legs','foot'}))
                amount=amount*min(1,obj.Definition.ArmorRatio*.5);
            end
        end
        function reload(obj,now)
            obj.update(now);
            if obj.ReloadEnds==0 && obj.Magazine<obj.Definition.Capacity && obj.Reserve>0
                obj.ReloadEnds=now+obj.Definition.ReloadTime;
            end
        end
        function addReserve(obj,amount)
            if obj.InfiniteReserve || ~isscalar(amount) || ~isfinite(amount) || amount<=0,return;end
            obj.Reserve=min(obj.Definition.Reserve*2,obj.Reserve+amount);
        end
        function setInfiniteReserve(obj,on)
            assert(isscalar(on),'fps:InfiniteReserve','Expected a scalar flag');
            on=logical(on);
            if on==obj.InfiniteReserve,return;end
            obj.InfiniteReserve=on;
            if on,obj.Reserve=inf;else,obj.Reserve=obj.Definition.Reserve;end
        end
        function cancelReload(obj),obj.ReloadEnds=0;end
        function setHipRecoilScale(obj,value)
            obj.Definition.HipRecoilScale=value;
        end
        function setMagazineCapacity(obj,capacity)
            if obj.Definition.Capacity==capacity,return;end
            if ~obj.InfiniteReserve
                obj.Reserve=obj.Reserve+max(0,obj.Magazine-capacity);
            end
            obj.Definition.Capacity=capacity;
            obj.Magazine=min(obj.Magazine,capacity);
        end
        function tune(obj,definition)
            assert(strcmp(obj.Definition.Id,definition.Id),'fps:WeaponTune','Expected the same in-game weapon.');
            fields={'RecoilPattern','Spread','InaccuracyStand','InaccuracyCrouch','InaccuracyFire','EquipHandling'};
            for k=1:numel(fields),obj.Definition.(fields{k})=definition.(fields{k});end
            optional={'HipRecoilScale','SimOptic','SimRecoilScales','OpticZoom'};
            for k=1:numel(optional)
                if isfield(definition,optional{k}),obj.Definition.(optional{k})=definition.(optional{k});end
            end
        end
    end
    methods (Access=private)
        function time=recoveryTime(obj,crouched)
            d=obj.Definition;
            fraction=max(0,min(1,(obj.BurstShots-d.RecoveryStart)/max(1,d.RecoveryEnd-d.RecoveryStart)));
            if crouched,time=d.RecoveryCrouch+(d.RecoveryCrouchFinal-d.RecoveryCrouch)*fraction;
            else,time=d.RecoveryStand+(d.RecoveryStandFinal-d.RecoveryStand)*fraction;end
            time=max(.01,time);
        end
    end
end
