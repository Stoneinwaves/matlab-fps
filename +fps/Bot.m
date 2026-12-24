classdef Bot < handle
    properties
        Position
        Health=100
        State='patrol'
        Heading=0
        LastSeen
        SeenAt=-inf
        NextThink=0
        LastFiredAt=-inf
        NextShot=0
        NextRoute=0
        Path=zeros(0,3)
        Waypoint=1
        Velocity=[0 0 0]
        PatrolGoal
    end
    methods
        function obj=Bot(position,goal)
            obj.Position=position;obj.LastSeen=position;obj.PatrolGoal=goal;
        end
        function killed=damage(obj,amount)
            alive=obj.Health>0;
            obj.Health=max(0,obj.Health-amount);
            killed=alive && obj.Health==0;
            if killed, obj.State='dead';obj.Velocity(:)=0; end
        end
        function damage=think(obj,now,player,nav,trace)
            damage=0;
            if obj.Health<=0, return; end
            delta=player-obj.Position; distance=norm(delta);
            facing=[cos(obj.Heading) sin(obj.Heading) 0];
            visible=distance<32 && (distance<9 || dot(delta/max(distance,.01),facing)>.1) && trace(obj.Position,player)>.999;
            if visible
                if ~strcmp(obj.State,'engage'), obj.NextShot=now+1.0; end
                obj.State='engage';obj.LastSeen=player;obj.SeenAt=now;
                obj.Heading=atan2(delta(2),delta(1));
                if now>=obj.NextShot
                    obj.NextShot=now+1.0;obj.LastFiredAt=now;
                    if rand()<max(.10,.55-distance*.012), damage=8; end
                end
                if distance<13, obj.Velocity(:)=0;return; end
                goal=player;
            elseif now-obj.SeenAt<6
                obj.State='chase';goal=obj.LastSeen;
                if norm(obj.Position(1:2)-goal(1:2))<1.6, obj.State='search'; end
            else
                obj.State='patrol';goal=obj.PatrolGoal;
                if norm(obj.Position(1:2)-goal(1:2))<2
                    origin=nav.nearest(obj.Position-[0 0 1.62]);
                    component=nav.Components;candidates=find(component==component(origin));
                    goal=nav.Points(candidates(randi(numel(candidates))),:)+[0 0 1.62];obj.PatrolGoal=goal;
                end
            end
            if now>=obj.NextRoute
                obj.Path=nav.route(obj.Position-[0 0 1.62],goal-[0 0 1.62]);
                obj.Waypoint=min(2,size(obj.Path,1));obj.NextRoute=now+1.2;
            end
            obj.Velocity(:)=0;
            if isempty(obj.Path), return; end
            waypoint=obj.Path(obj.Waypoint,:)+[0 0 1.62];
            if norm(waypoint(1:2)-obj.Position(1:2))<.45 && obj.Waypoint<size(obj.Path,1)
                obj.Waypoint=obj.Waypoint+1;waypoint=obj.Path(obj.Waypoint,:)+[0 0 1.62];
            end
            direction=waypoint-obj.Position;direction(3)=0;
            if norm(direction)>.2
                obj.Velocity=2.1*direction/norm(direction);
                obj.Heading=atan2(direction(2),direction(1));
            end
        end
    end
end
