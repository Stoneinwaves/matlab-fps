classdef ActorPool < handle
    % Prebuilt pose geometry: runtime changes visibility, never actor vertices.
    properties (SetAccess=private)
        Data
        Groups
        Surfaces
        Pose
    end
    methods
        function obj=ActorPool(ax,file,count)
            data=load(file,'Actor');obj.Data=data.Actor;obj.Groups=gobjects(1,count);
            obj.Surfaces=cell(count,size(obj.Data.Vertices,3));obj.Pose=ones(1,count);
            texture=[];try,texture=fps.PoseSurface.texture(obj.Data.Image);catch,end
            for k=1:count
                obj.Groups(k)=hgtransform('Parent',ax,'Visible','off');
                for p=1:size(obj.Data.Vertices,3)
                    obj.Surfaces{k,p}=fps.PoseSurface(obj.Groups(k),obj.Data,obj.Data.Vertices(:,:,p),texture);
                end
                obj.Surfaces{k,1}.Handle.Visible='on';
            end
            % Intersections run on doubles once loaded, not per shot conversion.
            for p=1:numel(obj.Data.HitMeshes)
                mesh=obj.Data.HitMeshes{p};mesh.V0=double(mesh.V0);mesh.E1=double(mesh.E1);mesh.E2=double(mesh.E2);obj.Data.HitMeshes{p}=mesh;
            end
        end
        function pose(obj,k,distance,moving,firing,range,reducedWalk)
            if nargin<7,reducedWalk=false;end
            p=1;
            if moving
                if range<30 && ~reducedWalk,p=2+mod(floor(distance/obj.Data.WalkStride*8),8);
                else,p=2+2*mod(floor(distance/obj.Data.WalkStride*4),4);end
            elseif firing,p=10;end
            if p==obj.Pose(k),return;end
            obj.Surfaces{k,obj.Pose(k)}.Handle.Visible='off';obj.Surfaces{k,p}.Handle.Visible='on';obj.Pose(k)=p;
        end
        function [distance,region]=trace(obj,k,matrix,origin,direction,limit)
            mesh=obj.Data.HitMeshes{obj.Pose(k)};
            [distance,region]=fps.traceMesh(mesh,matrix,origin,direction,limit);
        end
    end
end
