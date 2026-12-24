classdef SceneQuality < handle
    % Discrete texture changes happen only when the settings change.
    properties (SetAccess=private)
        Level = 3
        Shading = true
        Base
        Handles
        TextureBytes = 0
    end
    properties (Access=private)
        Batches
        Plaster
        Wall=[]
        SandWall=[]
    end
    methods
        function obj=SceneQuality(ax,file,plaster,wall,sand,level,shading)
            if nargin<6,level=3;end
            if nargin<7,shading=true;end
            data=load(file,'MapMesh','TextureBatches');
            mesh=data.MapMesh;
            obj.Base=patch(ax,'Vertices',double(mesh.Vertices),'Faces',double(mesh.Faces), ...
                'FaceVertexCData',double(mesh.Colors),'FaceColor','flat','EdgeColor','none', ...
                'FaceLighting','none','HitTest','off','PickableParts','none');
            obj.Batches=data.TextureBatches;
            obj.Plaster=imread(plaster);
            if nargin>3 && isfile(wall),obj.Wall=imread(wall);end
            if nargin>4 && isfile(sand),obj.SandWall=imread(sand);end
            obj.Handles=gobjects(1,numel(obj.Batches));
            try
                for k=1:numel(obj.Batches)
                    item=obj.Batches{k};
                    h=matlab.graphics.primitive.world.TriangleStrip('Parent',ax, ...
                        'HitTest','off','PickableParts','none','Visible','off');
                    obj.Handles(k)=h;
                    h.VertexData=item.Vertices;
                    h.StripData=uint32(1:3:size(item.Vertices,2)+1);
                    h.ColorType='texturemapped';
                    h.ColorBinding='interpolated';
                end
                obj.apply(level,shading);
            catch err
                delete(obj.Handles(isgraphics(obj.Handles)));
                obj.Handles=gobjects(1,0);
                warning('fps:TextureFallback','Native map textures unavailable: %s',err.message);
            end
        end
        function setQuality(obj,level,shading)
            if isempty(obj.Handles) || (level==obj.Level && shading==obj.Shading),return;end
            obj.apply(level,shading);
        end
    end
    methods (Access=private)
        function apply(obj,level,shading)
            bytes=0;
            wallNames={'rough_plaster_03','large_sandstone_blocks_01','SandWllWndw', ...
                'csSandWallDJ1','csSandWallGH1a','csSandWallGH1b','csSandWallBTA','csSandWallBTB', ...
                'SandCCrete2','-0SandRock2'};
            sharedWall=[];
            for k=1:numel(obj.Batches)
                item=obj.Batches{k};
                [h0,w0,~]=size(item.Image);
                rgb=item.Image;
                useSand=~isempty(obj.SandWall) && any(strcmp(item.Name,wallNames));
                if useSand
                    rgb=obj.SandWall;
                    if level<3,rgb=fps.SceneQuality.resize(rgb,1/(4/level));end
                elseif level==3 && strcmp(item.Name,'rough_plaster_03')
                    rgb=obj.Plaster;
                elseif level==3 && ~isempty(obj.Wall) && strcmp(item.Name,'large_sandstone_blocks_01')
                    rgb=obj.Wall;
                elseif level==1 && max(h0,w0)>384
                    rgb=fps.SceneQuality.resize(rgb,384/max(h0,w0));
                end
                [h,w,~]=size(rgb);
                uv=item.UV;
                uv(1,:)=(.5+((uv(1,:)*w0-.5)/max(1,w0-1))*(w-1))/w;
                band=uv(2,:)*3;
                shade=floor(band);
                v=((band-shade)*(h0+2)-1.5)/max(1,h0-1);
                if shading
                    uv(2,:)=(shade*(h+2)+1.5+v*(h-1))/(3*(h+2));
                    if ~useSand || isempty(sharedWall)
                        levels=[.64 .82 1];
                        if useSand,levels=[.78 .89 1];end
                        rows=cell(1,3);
                        for n=1:3
                            scaled=uint8(single(rgb)*levels(n));
                            rows{n}=cat(1,scaled(1,:,:),scaled,scaled(end,:,:));
                        end
                        rgb=cat(1,rows{:});
                    end
                else
                    uv(2,:)=(.5+v*(h-1))/h;
                end
                if useSand && ~isempty(sharedWall)
                    obj.Handles(k).Texture=sharedWall;
                else
                    texture=fps.PoseSurface.texture(rgb);
                    obj.Handles(k).Texture=texture;
                    if useSand,sharedWall=texture;end
                    bytes=bytes+4*size(rgb,1)*size(rgb,2);
                end
                obj.Handles(k).ColorData=uv;
                obj.Handles(k).Visible='on';
            end
            obj.Level=level;
            obj.Shading=logical(shading);
            obj.TextureBytes=bytes;
        end
    end
    methods (Static)
        function result=resize(rgb,scale)
            % Block averages on integer tiers suppress aliasing without IPT.
            [h,w,~]=size(rgb);
            factor=max(1,ceil(1/scale));
            h2=floor(h/factor);w2=floor(w/factor);
            if min(h2,w2)<1,result=rgb;return;end
            cropped=rgb(1:h2*factor,1:w2*factor,:);
            blocks=reshape(single(cropped),factor,h2,factor,w2,3);
            result=uint8(reshape(mean(mean(blocks,1),3),h2,w2,3));
        end
    end
end
