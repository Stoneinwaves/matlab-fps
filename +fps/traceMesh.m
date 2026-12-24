function [distance,region]=traceMesh(mesh,matrix,origin,direction,limit)
% Immutable pose BVH; inverse rigid transform preserves hit distances.
names={'head','chest','stomach','arm','leg'};distance=limit;region='';
rotation=matrix(1:3,1:3);o=(double(origin)-matrix(1:3,4)')*rotation;d=double(direction)*rotation;stack=1;
while ~isempty(stack)
    index=stack(end);stack(end)=[];node=mesh.Nodes(index,:);
    near=0;far=distance;hit=true;
    for axis=1:3
        if abs(d(axis))<1e-12
            if o(axis)<node(axis) || o(axis)>node(axis+3),hit=false;break;end
        else
            interval=([node(axis) node(axis+3)]-o(axis))/d(axis);near=max(near,min(interval));far=min(far,max(interval));
            if near>far,hit=false;break;end
        end
    end
    if ~hit,continue;end
    if node(9)>0
        ids=node(9):node(9)+node(10)-1;e1=mesh.E1(ids,:);e2=mesh.E2(ids,:);
        p=cross(repmat(d,numel(ids),1),e2,2);det=sum(e1.*p,2);offset=o-mesh.V0(ids,:);
        u=sum(offset.*p,2)./det;q=cross(offset,e1,2);v=sum(d.*q,2)./det;t=sum(e2.*q,2)./det;
        valid=abs(det)>1e-10 & u>=0 & v>=0 & u+v<=1 & t>0 & t<distance;t(~valid)=inf;
        [value,k]=min(t);if value<distance,distance=value;region=names{mesh.Region(ids(k))};end
    else,stack=[stack node(7:8)];end %#ok<AGROW>
end
end
