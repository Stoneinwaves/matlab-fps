classdef KitMesh
    % Downloaded game meshes in AK preview coordinates.
    methods (Static)
        function [vertices,faces,colors,axisPoint,effectPoint]=make(slot,id,position)
            persistent models
            if isempty(models)
                root=fileparts(fileparts(mfilename('fullpath')));
                models=load(fullfile(root,'fps_kit_meshes.mat'));
            end
            choice=id-1;
            axisPoint=[];effectPoint=[];
            switch slot
                case 1
                    names={'Grip','AngledGrip','Grip','AngledGrip'};
                    scale=[1 .93 .63 .69];
                    mount=[.275+.014*position -.0045 .0315+.0007*position];
                case 2
                    names={'FoldingStock','SlidingStock','FixedStock','FixedStock'};
                    scale=[.68 .74 .71 .86];
                    mount=[-.020+.004*position -.0035 .035];
                case 3
                    names={'Compensator','Brake','Compensator','FlashHider'};
                    scale=[.52 .59 .70 .57];
                    mount=[.481 -.002 .042];
                case 4
                    names={'Micro','Holo'};
                    scale=[1 .76];baseHeight=[-.035 -.052];
                    mount=[.095-.034*position -.0045 .0725-baseHeight(choice)*scale(choice)];
                    axisPoint=mount;
                case 5
                    names={'Laser','Laser','LightLaser','LightLaser'};
                    scale=[.62 .50 .61 .49];
                    mount=[.281 -.021 .063];
            end
            asset=models.(names{choice});
            vertices=asset.Vertices*scale(choice)+mount;
            faces=asset.Faces;colors=asset.Colors;
            if any(strcmp(names{choice},{'Grip','Micro','Holo'}))
                neutral=colors*[.2126;.7152;.0722];
                colors=repmat(neutral,1,3);
            end
            if slot==3
                effectPoint=[max(vertices(:,1)) mount(2:3)];
            elseif slot==5
                effectPoint=asset.Emitter(:)'*scale(choice)+mount;
            end
        end
        function [profile,width,color]=profile(slot,id,position)
            [vertices,~,colors]=fps.KitMesh.make(slot,id,position);
            points=vertices(:,[1 3]);
            profile=points(convhull(points(:,1),points(:,2)),:);
            width=max(vertices(:,2))-min(vertices(:,2));
            color=median(colors,1);
        end
        function image=icon(slot,id)
            [profile,~,color]=fps.KitMesh.profile(slot,id,0);
            center=(min(profile)+max(profile))/2;
            span=.72*max(max(profile)-min(profile));
            [x,z]=meshgrid(linspace(center(1)-span,center(1)+span,132), ...
                linspace(center(2)+span*.64,center(2)-span*.64,86));
            mask=inpolygon(x,z,profile(:,1),profile(:,2));
            image=repmat(reshape(uint8([238 238 238]),1,1,3),86,132);
            for k=1:3
                channel=image(:,:,k);channel(mask)=uint8(255*color(k));image(:,:,k)=channel;
            end
        end
    end
end
