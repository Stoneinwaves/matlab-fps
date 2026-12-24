classdef Navigation < handle
    properties (SetAccess=private)
        Points
        Graph
        Components
        Neighbors
    end
    methods
        function obj=Navigation(file)
            data=load(file,'Points','Edges');
            obj.Points=data.Points;
            e=data.Edges;
            obj.Graph=graph(e(:,1),e(:,2),e(:,3),size(obj.Points,1));
            obj.Components=conncomp(obj.Graph);
            obj.Neighbors=cell(size(obj.Points,1),1);
            [from,to]=find(adjacency(obj.Graph));
            for k=1:numel(from),obj.Neighbors{from(k)}(end+1,1)=to(k);end
        end
        function index=nearest(obj,point)
            [~,index]=min(sum((obj.Points-point).^2,2));
        end
        function path=route(obj,origin,destination)
            % A*: Euclidean distance is admissible for Euclidean edge costs.
            start=obj.nearest(origin); goal=obj.nearest(destination);
            n=size(obj.Points,1); cost=inf(n,1);cost(start)=0;
            estimate=inf(n,1);estimate(start)=norm(obj.Points(start,:)-obj.Points(goal,:));
            parent=zeros(n,1);closed=false(n,1);path=zeros(0,3);
            while true
                [best,current]=min(estimate);
                if isinf(best), return; end
                if current==goal
                    ids=current;
                    while ids(1)~=start, ids=[parent(ids(1)) ids]; end %#ok<AGROW>
                    path=obj.Points(ids,:);return
                end
                estimate(current)=inf;closed(current)=true;
                adjacent=obj.Neighbors{current};
                for next=adjacent'
                    if closed(next), continue; end
                    candidate=cost(current)+norm(obj.Points(current,:)-obj.Points(next,:));
                    if candidate<cost(next)
                        parent(next)=current;cost(next)=candidate;
                        estimate(next)=candidate+norm(obj.Points(next,:)-obj.Points(goal,:));
                    end
                end
            end
        end
    end
end
