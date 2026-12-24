classdef CombatSpawns
    methods (Static)
        function points=exits(nav,origin,containers)
            start=nav.nearest(origin);
            nodes=double(nav.Points);
            % Keep the two interaction regions separate on the same floor.
            clear=true(size(nodes,1),1);
            for k=1:size(containers,1)
                clear=clear & vecnorm(nodes-containers(k,:),2,2)>=6;
            end
            fromStart=distances(nav.Graph,start)';
            candidate=find(clear & isfinite(fromStart) & ...
                vecnorm(nodes-origin,2,2)>=15 & cellfun(@numel,nav.Neighbors)>=2);
            assert(numel(candidate)>=2,'fps:RaidExits','The map needs two accessible exits clear of containers.');
            [~,far]=max(fromStart(candidate));
            first=candidate(far);
            fromFirst=distances(nav.Graph,first)';
            candidate=candidate(candidate~=first & vecnorm(nodes(candidate,:)-nodes(first,:),2,2)>=12);
            assert(~isempty(candidate),'fps:RaidExits','The map needs two separated exits.');
            [~,far]=max(min(fromStart(candidate),fromFirst(candidate)));
            points=nodes([first candidate(far)],:);
        end

        function spawns=fixed(nav,walkable,origin)
            points=double(nav.Points);
            if isempty(walkable),walkable=origin;end
            [~,first]=min(vecnorm(points(walkable,:)-points(origin,:),2,2));
            selected=walkable(first);
            distance=vecnorm(points(walkable,:)-points(selected,:),2,2);
            while numel(selected)<24
                [spacing,next]=max(distance);
                if spacing<4,break;end
                selected(end+1)=walkable(next); %#ok<AGROW>
                distance=min(distance,vecnorm(points(walkable,:)-points(walkable(next),:),2,2));
            end
            spawns=[points(selected,:)+[0 0 1.62] zeros(numel(selected),1)];
            for k=1:numel(selected)
                offsets=points(nav.Neighbors{selected(k)},1:2)-points(selected(k),1:2);
                if isempty(offsets),continue;end
                [~,longest]=max(vecnorm(offsets,2,2));
                spawns(k,4)=atan2(offsets(longest,2),offsets(longest,1));
            end
        end

        function [spawn,index]=select(spawns,enemies,recent,trace)
            options=setdiff(1:size(spawns,1),recent,'stable');
            if isempty(options),options=1:size(spawns,1);end
            if isempty(enemies)
                index=options(randi(numel(options)));spawn=spawns(index,:);return
            end
            nearest=inf(numel(options),1);
            for k=1:size(enemies,1)
                range=vecnorm(spawns(options,1:3)-enemies(k,:),2,2);
                nearest=min(nearest,range);
            end
            % Avoid close spawns while keeping the next encounter reachable.
            scores=min(22,nearest)-.25*max(0,nearest-38);
            [~,order]=sort(scores,'descend');
            contenders=order(1:min(9,numel(order)));
            for j=1:numel(contenders)
                i=contenders(j);point=spawns(options(i),1:3);
                [range,enemyOrder]=sort(vecnorm(enemies-point,2,2));
                for k=1:min(3,numel(enemyOrder))
                    if range(k)>32,break;end
                    if trace(enemies(enemyOrder(k),:),point)>.999
                        scores(i)=scores(i)-8;
                    end
                end
            end
            [~,best]=max(scores(contenders)+.75*rand(size(contenders)));
            index=options(contenders(best));spawn=spawns(index,:);
        end

        function [position,patrol]=posts(points,objective,entry,occupied,trace)
            center=objective+[0 0 1.62];
            distance=vecnorm(points-center,2,2);
            entryDistance=vecnorm(points-entry,2,2);
            separation=inf(size(distance));
            for k=1:size(occupied,1)
                separation=min(separation,vecnorm(points-occupied(k,:),2,2));
            end
            rank=abs(distance-5)+12*(separation<3)+18*(entryDistance<10)+8*abs(points(:,3)-center(3));
            [~,order]=sort(rank);
            position=points(order(1),:);
            for i=order(1:min(24,numel(order)))'
                if trace(points(i,:),center)>.999
                    position=points(i,:);break
                end
            end
            patrol=position;
            range=vecnorm(points-position,2,2);
            choices=find(range>=3 & range<=7 & distance<10 & entryDistance>=10 & ...
                abs(points(:,3)-position(3))<.8);
            for i=choices(1:min(20,numel(choices)))'
                if trace(position,points(i,:))>.999
                    patrol=[position;points(i,:)];return
                end
            end
        end
    end
end
