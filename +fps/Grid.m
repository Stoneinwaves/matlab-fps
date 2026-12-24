classdef Grid
 methods(Static)
  function size=footprint(id,rotated)
   size=[1 1];
   if any(id==[24 27 70 106 107]),size=[2 1];
   elseif any(id==[87 93 69 99]),size=[1 2];
   elseif any(id==[4 48 28 30 98 59 103 104]),size=[2 2];
   elseif any(id==[88 94 31 100 102]),size=[2 3];end
   if nargin>1 && rotated,size=fliplr(size);end
  end
  function yes=fits(ids,positions,cols,rows,id,p,ignore)
   if nargin<7,ignore=0;end
   dim=fps.Grid.footprint(id,p(3));c=p(1);r=p(2);
   yes=c>=1 && r>=1 && c+dim(1)-1<=cols && r+dim(2)-1<=rows;
   if ~yes,return;end
   for k=1:numel(ids)
    if k==ignore,continue;end
    q=positions(k,:);s=fps.Grid.footprint(ids(k),q(3));
    if c<q(1)+s(1) && c+dim(1)>q(1) && r<q(2)+s(2) && r+dim(2)>q(2),yes=false;return;end
   end
  end
  function p=find(ids,positions,cols,rows,id)
   p=[];
   for rotation=0:1
    for r=1:rows
     for c=1:cols
      trial=[c r rotation];if fps.Grid.fits(ids,positions,cols,rows,id,trial),p=trial;return;end
     end
    end
   end
  end
  function positions=pack(ids,cols,rows)
   positions=zeros(0,3);
   for k=1:numel(ids)
    p=fps.Grid.find(ids(1:k-1),positions,cols,rows,ids(k));
    if isempty(p),positions=[];return;end
    positions(end+1,:)=p;
   end
  end
 end
end
