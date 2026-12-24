classdef Guard < fps.Bot
    % Low-frequency perception and aim, independent of rendering visibility.
    properties
        Alert=0
        PerceptionAt=nan
        HitChance=0
        LateralSpeed=0
        InvulnerableUntil=0
        RespawnAt=inf
        WalkDistance=0
        OnGround=false
        Difficulty='standard'
        GuardPosts=zeros(0,3)
    end
    properties (Access=private)
        Random
        PostIndex=1
        RouteGoal=[inf inf inf]
        DecoyPoint=[0 0 0]
        DecoyUntil=-inf
    end
    methods
        function obj=Guard(position,goal,seed)
            obj@fps.Bot(position,goal);
            if nargin<3,seed=1;end
            obj.Random=RandStream('mt19937ar','Seed',seed);
        end
        function [damage,fired]=think(obj,now,player,nav,trace,playerVelocity)
            damage=0;fired=false;if obj.Health<=0,return;end
            if nargin<6,playerVelocity=[0 0];end
            advanced=~strcmp(obj.Difficulty,'standard');
            reaction=1.2;opening=.45;interval=.72;shotDamage=18;turnRate=2.6;vision=38;
            if advanced
                reaction=.82;opening=.36;interval=.62;shotDamage=24;turnRate=3.6;vision=44;
            end
            switch obj.Difficulty
                case 'raid-normal'
                    reaction=1.25;opening=.55;interval=.82;shotDamage=16;vision=37;
                case 'raid'
                    reaction=.72;opening=.34;interval=.64;shotDamage=25;
                case 'raid-hard'
                    reaction=.59;opening=.29;interval=.53;shotDamage=32;vision=48;
            end
            dt=.2;if isfinite(obj.PerceptionAt),dt=min(.4,max(0,now-obj.PerceptionAt));end
            obj.PerceptionAt=now;delta=player-obj.Position;distance=norm(delta);
            target=atan2(delta(2),delta(1));
            error=atan2(sin(target-obj.Heading),cos(target-obj.Heading));
            aware=now-obj.SeenAt<5;
            visible=distance<vision && (aware || distance<4 || abs(error)<110*pi/180) && trace(obj.Position,player)>.999;
            if visible
                obj.Alert=min(1,obj.Alert+dt/reaction);
                if obj.Alert>=1 || aware
                    if ~aware,obj.NextShot=now+opening;end
                    obj.State='engage';obj.SeenAt=now;obj.LastSeen=player;
                    turn=max(-turnRate*dt,min(turnRate*dt,error));
                    obj.Heading=obj.Heading+turn;
                    [obj.HitChance,obj.LateralSpeed]=fps.Guard.accuracy(delta,playerVelocity);
                    if advanced,obj.HitChance=min(.84,obj.HitChance+.07);end
                    aimError=error;
                    if advanced,aimError=error-turn;end
                    if now>=obj.NextShot && abs(aimError)<.32
                        fired=true;obj.LastFiredAt=now;obj.NextShot=now+interval+.18*rand(obj.Random);
                        if rand(obj.Random)<obj.HitChance,damage=shotDamage;end
                    end
                    if distance<17,obj.Velocity(:)=0;return;end
                    goal=player;
                else
                    obj.State='suspicious';obj.HitChance=0;
                    if obj.Alert>.3,obj.Heading=obj.Heading+max(-1.5*dt,min(1.5*dt,error));end
                    obj.Velocity(:)=0;return
                end
            elseif now<obj.DecoyUntil
                obj.State='investigate';obj.HitChance=0;
                goal=obj.DecoyPoint;
                if norm(obj.Position-goal)<1.4
                    obj.Velocity(:)=0;obj.Heading=obj.Heading+dt*.9;return
                end
            elseif aware
                obj.State='search';obj.Alert=max(.4,obj.Alert-dt*.12);goal=obj.LastSeen;obj.HitChance=0;
                if advanced && norm(obj.Position(1:2)-goal(1:2))<1.3
                    obj.Velocity(:)=0;obj.Heading=obj.Heading+dt*.9;return
                end
            else
                obj.State='patrol';obj.Alert=max(0,obj.Alert-dt*.7);obj.HitChance=0;goal=obj.PatrolGoal;
                if ~isempty(obj.GuardPosts)
                    goal=obj.GuardPosts(obj.PostIndex,:);
                    if norm(obj.Position(1:2)-goal(1:2))<1.1
                        obj.PostIndex=1+mod(obj.PostIndex,size(obj.GuardPosts,1));
                        goal=obj.GuardPosts(obj.PostIndex,:);
                    end
                elseif norm(obj.Position(1:2)-goal(1:2))<2
                    at=nav.nearest(obj.Position-[0 0 1.62]);ids=find(nav.Components==nav.Components(at));
                    goal=nav.Points(ids(randi(obj.Random,numel(ids))),:)+[0 0 1.62];obj.PatrolGoal=goal;
                end
            end
            obj.navigate(now,goal,nav,dt);
        end
        function investigate(obj,position,until)
            if obj.Health<=0,return;end
            obj.DecoyPoint=position;obj.DecoyUntil=until;
            obj.NextRoute=0;
        end
        function reset(obj,position,goal,now)
            obj.OnGround=false;
            obj.Position=position;obj.PatrolGoal=goal;obj.Health=100;obj.State='patrol';obj.Alert=0;
            obj.SeenAt=-inf;obj.LastSeen=position;obj.LastFiredAt=-inf;obj.NextShot=now+1;
            obj.NextThink=now+.2;obj.NextRoute=0;obj.Path=zeros(0,3);obj.Velocity(:)=0;
            obj.PerceptionAt=nan;obj.RespawnAt=inf;obj.InvulnerableUntil=now+1;obj.WalkDistance=0;
            obj.PostIndex=1;obj.RouteGoal=[inf inf inf];
            obj.DecoyUntil=-inf;
        end
    end
    methods (Static)
        function [chance,lateral]=accuracy(delta,velocity)
            radial=delta(1:2)/max(.01,norm(delta(1:2)));
            lateral=abs(dot(velocity(1:2),[-radial(2) radial(1)]));
            chance=max(.12,min(.76,(.76-.012*max(0,norm(delta)-8))*exp(-.23*lateral)));
        end
    end
    methods (Access=private)
        function navigate(obj,now,goal,nav,dt)
            changed=~strcmp(obj.Difficulty,'standard') && ~strcmp(obj.State,'engage') && ...
                norm(goal-obj.RouteGoal)>3 && now+1<obj.NextRoute;
            if now>=obj.NextRoute || changed
                obj.Path=nav.route(obj.Position-[0 0 1.62],goal-[0 0 1.62]);obj.Waypoint=min(2,size(obj.Path,1));obj.NextRoute=now+1.4;
                obj.RouteGoal=goal;
            end
            obj.Velocity(:)=0;if isempty(obj.Path),return;end
            point=obj.Path(obj.Waypoint,:)+[0 0 1.62];
            if norm(point(1:2)-obj.Position(1:2))<.5 && obj.Waypoint<size(obj.Path,1)
                obj.Waypoint=obj.Waypoint+1;point=obj.Path(obj.Waypoint,:)+[0 0 1.62];
            end
            direction=point-obj.Position;direction(3)=0;
            if norm(direction)>.2
                obj.Velocity=2.1*direction/norm(direction);
                if ~strcmp(obj.State,'engage')
                    target=atan2(direction(2),direction(1))+.32*sin(now*.7);
                    turn=atan2(sin(target-obj.Heading),cos(target-obj.Heading));
                    obj.Heading=obj.Heading+max(-2.2*dt,min(2.2*dt,turn));
                end
            end
        end
    end
end

