classdef Impacts < handle
    % One fixed native patch; no new objects or textures on impact.
    properties (SetAccess=private)
        Mesh
        Expires=zeros(1,32)
    end
    properties (Access=private)
        Vertices=nan(17*32,3)
        Cursor=0
        NextUpdate=0
        Radius=[.032 .014]
    end
    methods
        function obj=Impacts(ax,contrast,rim)
            if nargin<2,contrast=false;end
            color=[.20 .17 .13;.20 .17 .13;.035 .032 .028];
            if contrast
                color=[.52 .42 .31;.43 .34 .24;.029 .024 .020];
                obj.Radius=[.037 .021];
            end
            if nargin>2,color(1,:)=rim;color(2,:)=rim*.8;end
            faces=zeros(24*32,3);colors=zeros(24*32,3);
            for k=1:32
                base=(k-1)*17;offset=(k-1)*24;
                for j=1:8
                    next=1+mod(j,8);
                    faces(offset+(j-1)*3+(1:3),:)=base+[j next 8+j;next 8+next 8+j;8+j 8+next 17];
                    colors(offset+(j-1)*3+(1:3),:)=color;
                end
            end
            obj.Mesh=patch('Parent',ax,'Vertices',obj.Vertices,'Faces',faces, ...
                'FaceVertexCData',colors,'FaceColor','flat','EdgeColor','none', ...
                'HitTest','off','PickableParts','none');
        end
        function add(obj,point,normal,now)
            obj.Cursor=1+mod(obj.Cursor,32);k=obj.Cursor;
            normal=double(normal);normal=normal/max(norm(normal),eps);
            tangent=cross(normal,[0 0 1]);if norm(tangent)<.01,tangent=cross(normal,[0 1 0]);end
            tangent=tangent/norm(tangent);bitangent=cross(normal,tangent);
            angle=(0:7)'*(pi/4)+k*.37;ring=cos(angle)*tangent+sin(angle)*bitangent;
            point=double(point)+.006*normal;
            vertices=[obj.Radius(1)*ring;obj.Radius(2)*ring;zeros(1,3)]+point;
            obj.Vertices((k-1)*17+(1:17),:)=vertices;obj.Expires(k)=now+5;
            obj.Mesh.Vertices=obj.Vertices;
        end
        function update(obj,now)
            if now<obj.NextUpdate,return;end;obj.NextUpdate=now+.1;
            expired=find(obj.Expires>0 & obj.Expires<=now);if isempty(expired),return;end
            for k=expired,obj.Vertices((k-1)*17+(1:17),:)=nan;end
            obj.Expires(expired)=0;obj.Mesh.Vertices=obj.Vertices;
        end
        function clear(obj)
            obj.Expires(:)=0;obj.Vertices(:)=nan;obj.Mesh.Vertices=obj.Vertices;obj.NextUpdate=0;obj.Cursor=0;
        end
    end
end
