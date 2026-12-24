classdef ViewRig < handle
    % Shared original gloves and cached original weapon_arms animation poses.
    properties (SetAccess=private)
        Group
        Models
        Kind=1
        Mode='Idle'
        Muzzle=[0 0 0]
        LaserOrigin=[]
        Frame=0
        LastAttack=-inf
        DrawSpeed=1.5
        DrawSurfaces
        AnimationDetail=3
        WalkSway=false
    end
    properties (Access=private)
        Surfaces
        Started=0
        Duration=0
        LastKey=''
        LastMatrix=[]
        Display=[]
        SingleSurface=false
        KitGroup=[]
        KitMotion=[]
        KitParts
        KitAttached=false
        KitAnchors=[]
        KitReference=[]
        KitCenter=[]
        KitAim=[]
        KitAimCurrent=[]
        KitMuzzle=[]
        KitEmitter=[]
        ArmoryChoices=ones(3,2)
        MagazineLayer=cell(1,3)
        LaserLayer=cell(1,3)
        ArmoryBodies=cell(1,3)
        OtherEmitters=cell(1,3)
        KitStock=false
        KitHandling=1
        WalkTime=-inf
        WalkPhase=0
        WalkAmount=0
    end
    methods
        function obj=ViewRig(ax,file,singleSurface,drawSpeed)
            if nargin>2,obj.SingleSurface=logical(singleSurface);end
            if nargin>3,obj.DrawSpeed=drawSpeed;end
            data=load(file,'Models');obj.Models=data.Models;
            for k=1:numel(obj.Models)
                names=fieldnames(obj.Models{k}.Clips);
                for n=1:numel(names)
                    clip=obj.Models{k}.Clips.(names{n});
                    if isfield(clip,'VertexScale'),clip.Vertices=single(clip.Vertices)*single(clip.VertexScale);end
                    obj.Models{k}.Clips.(names{n})=clip;
                end
            end
            obj.Group=hgtransform('Parent',ax,'Visible','off');
            obj.Surfaces=cell(1,5);obj.DrawSurfaces=cell(1,5);
            for k=1:5
                mesh=obj.Models{k};obj.Surfaces{k}=fps.PoseSurface(obj.Group,mesh,mesh.Clips.Idle.Vertices(:,:,1));
                if obj.SingleSurface,continue;end
                clip=mesh.Clips.Draw;obj.DrawSurfaces{k}=cell(1,size(clip.Vertices,3));
                for frame=1:size(clip.Vertices,3)
                    obj.DrawSurfaces{k}{frame}=fps.PoseSurface(obj.Group,mesh,clip.Vertices(:,:,frame),obj.Surfaces{k}.Texture);
                end
            end
            obj.Surfaces{1}.Handle.Visible='on';obj.Display=obj.Surfaces{1}.Handle;
            if obj.SingleSurface
                obj.KitGroup=hggroup('Parent',obj.Group,'Visible','off');
                obj.KitMotion=hgtransform('Parent',obj.KitGroup);
                obj.KitParts=gobjects(1,3);
                for j=1:3
                    obj.KitParts(j)=patch('Parent',obj.KitMotion,'Vertices',zeros(0,3),'Faces',zeros(0,3), ...
                        'FaceColor','flat','EdgeColor','none','HitTest','off','PickableParts','none','Visible','off');
                end
            end
        end
        function select(obj,k,now)
            obj.Kind=k;obj.play('Draw',now,obj.drawDuration(k));
            if obj.SingleSurface
                h=obj.Surfaces{k};
                pose=obj.Models{k}.Clips.Draw.Vertices(:,:,1);
                h.vertices(pose);
                obj.updateKit(pose);
                obj.updateArmory(pose);
                obj.show(h.Handle);
            else
                obj.show(obj.DrawSurfaces{k}{1}.Handle);
            end
        end
        function setAnimationDetail(obj,value)
            obj.AnimationDetail=value;obj.LastKey='';
        end
        function enableWalkSway(obj)
            obj.WalkSway=true;
        end
        function setKit(obj,ids,position,handling,extras,tuning)
            if isempty(obj.KitGroup),return;end
            obj.KitHandling=handling;
            obj.KitAim=[];obj.KitAimCurrent=[];
            obj.KitMuzzle=[];obj.KitEmitter=[];
            mesh=obj.Models{2};idle=mesh.Clips.Idle.Vertices(:,:,1);
            tip=mesh.Clips.Idle.Muzzle(1,:);
            gunFaces=double(mesh.Faces(mesh.HandFaceCount+1:end,:));
            gun=unique(gunFaces(:));
            if isempty(obj.KitAnchors)
                stable=gun(idle(gun,3)<-.49 & idle(gun,2)>-.19);
                % Moving pieces can share the receiver's idle bounds. Keep only
                % vertices that stay rigid relative to the baked muzzle track.
                distance=vecnorm(idle(stable,:)-tip,2,2);
                maxDrift=zeros(size(distance),'like',distance);
                for name={'Draw','Shoot','Reload'}
                    clip=mesh.Clips.(name{1});
                    for frame=1:size(clip.Vertices,3)
                        animatedDistance=vecnorm(clip.Vertices(stable,:,frame)-clip.Muzzle(frame,:),2,2);
                        maxDrift=max(maxDrift,abs(animatedDistance-distance));
                    end
                end
                stable=stable(maxDrift<.001);
                obj.KitAnchors=stable(round(linspace(1,numel(stable),min(48,numel(stable)))));
                reference=double(idle(obj.KitAnchors,:));
                obj.KitCenter=mean(reference,1);obj.KitReference=reference-obj.KitCenter;
            end
            scale=double(max(idle(gun,3))-min(idle(gun,3)))/.708;
            if nargin>=5
                ids=[ids extras];
                for j=4:5
                    if numel(obj.KitParts)>=j,continue;end
                    obj.KitParts(j)=patch('Parent',obj.KitMotion,'Vertices',zeros(0,3),'Faces',zeros(0,3), ...
                        'FaceColor','flat','EdgeColor','none','HitTest','off','PickableParts','none','Visible','off');
                end
            end
            obj.KitAttached=any(ids>1);
            obj.KitMotion.Matrix=eye(4);
            for j=1:numel(ids)
                patchHandle=obj.KitParts(j);
                if ids(j)==1,patchHandle.Visible='off';continue;end
                p=position*double(j==1);
                if nargin>=6 && j<=4,p=tuning(j);end
                [v,f,c,axisPoint,effectPoint]=fps.KitMesh.make(j,ids(j),p);
                local=scale*[-v(:,2) (v(:,3)-.042) -(v(:,1)-.488)]+tip;
                if ~isempty(axisPoint)
                    obj.KitAim=scale*[-axisPoint(2) axisPoint(3)-.042 -(axisPoint(1)-.488)]+tip;
                    obj.KitAimCurrent=obj.KitAim;
                end
                if ~isempty(effectPoint)
                    effect=scale*[-effectPoint(2) effectPoint(3)-.042 -(effectPoint(1)-.488)]+tip;
                    if j==3,obj.KitMuzzle=effect;else,obj.KitEmitter=effect;end
                end
                set(patchHandle,'Vertices',local,'Faces',f,'FaceVertexCData',c,'Visible','on');
            end
            replaced=ids(2)~=1;
            if replaced~=obj.KitStock
                obj.KitStock=replaced;
                obj.rebuildSurface(2);
            end
            obj.LastKey='';
        end
        function setArmory(obj,magazines,lasers)
            if ~obj.SingleSurface,return;end
            for index=1:3
                old=obj.ArmoryChoices(index,:);
                choice=[magazines(index) lasers(index)];
                if isequal(old,choice),continue;end
                body=fps.Armory.body(index);obj.ArmoryBodies{index}=body;
                obj.ArmoryChoices(index,:)=choice;
                if old(1)~=choice(1)
                    if isgraphics(obj.MagazineLayer{index}),delete(obj.MagazineLayer{index});end
                    obj.MagazineLayer{index}=[];
                    if choice(1)>1
                        [v,f,c]=fps.Armory.magazineMesh(index,choice(1),body);
                        obj.MagazineLayer{index}=obj.attachmentLayer(body,v,f,c);
                        obj.MagazineLayer{index}.Tag=sprintf('ArmoryMagazine%d',index);
                    end
                    obj.rebuildSurface(index);
                end
                if index~=2 && old(2)~=choice(2)
                    if isgraphics(obj.LaserLayer{index}),delete(obj.LaserLayer{index});end
                    obj.LaserLayer{index}=[];obj.OtherEmitters{index}=[];
                    if choice(2)>1
                        [v,f,c,emitter]=fps.Armory.laserMesh(index);
                        obj.LaserLayer{index}=obj.attachmentLayer(body,v,f,c);
                        obj.OtherEmitters{index}=fps.Armory.toView(body,emitter);
                    end
                end
            end
            obj.LastKey='';
        end
        function suspend(obj,now)
            obj.Group.Visible='off';
            children=obj.Group.Children;
            if ~isempty(children),set(children,'Visible','off');end
            obj.Display=[];
            obj.WalkTime=-inf;obj.WalkAmount=0;
            if strcmp(obj.Mode,'Draw'),obj.play('Idle',now,0);end
        end
        function value=drawDuration(obj,k)
            value=obj.Models{k}.Clips.Draw.Duration/obj.DrawSpeed;
            if k==2,value=value/obj.KitHandling;end
        end
        function equip(obj,now),obj.select(5,now);obj.LastAttack=now;end
        function yes=attack(obj,now,heavy)
            if nargin<3,heavy=false;end
            interval=.55;if heavy,interval=.9;end
            yes=now-obj.LastAttack>=interval;if ~yes,return;end
            obj.LastAttack=now;mode='Shoot';if heavy,mode='Heavy';end
            obj.play(mode,now,0);
        end
        function shoot(obj,now)
            duration=0;if obj.Kind==4,duration=1.455;end
            obj.play('Shoot',now,duration);
        end
        function reload(obj,now,duration),obj.play('Reload',now,duration);end
        function update(obj,now,eye,direction,right,up,reloadEnds,reloadTime,velocity,opticBlend,opticZoom)
            if nargin<9,velocity=0;end
            if nargin<10,opticBlend=0;end
            if nargin<11,opticZoom=1;end
            if obj.Kind~=5 && reloadEnds>0
                start=reloadEnds-reloadTime;
                if ~strcmp(obj.Mode,'Reload') || abs(obj.Started-start)>.02,obj.reload(start,reloadTime);end
            elseif strcmp(obj.Mode,'Reload'),obj.play('Idle',now,0);end
            mesh=obj.Models{obj.Kind};clip=mesh.Clips.(obj.Mode);age=max(0,now-obj.Started);
            duration=clip.Duration;if obj.Duration>0,duration=obj.Duration;end
            if ~strcmp(obj.Mode,'Idle') && age>=duration
                obj.play('Idle',now,0);clip=mesh.Clips.Idle;age=0;duration=clip.Duration;
            end
            count=size(clip.Vertices,3);
            poseAge=age;
            if obj.SingleSurface && obj.AnimationDetail==3
                % Interpolate baked poses at a fixed rate, separate from the camera clock.
                poseAge=floor(36*age)/36;
            end
            index=1+min(1,poseAge/max(.01,duration))*(count-1);
            frame=floor(index);blend=0;
            if obj.SingleSurface && obj.AnimationDetail==1,frame=1+2*floor((frame-1)/2);end
            if obj.SingleSurface && obj.AnimationDetail==3 && frame<count,blend=index-frame;end
            key=sprintf('%d/%s/%.6f',obj.Kind,obj.Mode,frame+blend);
            if strcmp(obj.Mode,'Draw') && ~obj.SingleSurface
                obj.show(obj.DrawSurfaces{obj.Kind}{frame}.Handle);obj.Frame=frame;obj.LastKey=key;
            else
                surface=obj.Surfaces{obj.Kind};
                if ~strcmp(key,obj.LastKey) || isempty(obj.Display)
                    pose=clip.Vertices(:,:,frame);
                    if blend>0,pose=pose+single(blend)*(clip.Vertices(:,:,frame+1)-pose);end
                    surface.vertices(pose);obj.LastKey=key;obj.Frame=frame;
                    obj.updateKit(pose);
                    obj.updateArmory(pose);
                end
                obj.show(surface.Handle);
            end
            if ~isempty(obj.KitGroup)
                visible=matlab.lang.OnOffSwitchState(obj.Kind==2);
                if obj.KitGroup.Visible~=visible,obj.KitGroup.Visible=visible;end
            end
            if obj.WalkSway
                dt=max(0,min(.05,now-obj.WalkTime));if ~isfinite(obj.WalkTime),dt=0;end
                obj.WalkTime=now;
                obj.WalkAmount=obj.WalkAmount+(min(1,velocity/4)-obj.WalkAmount)*(1-exp(-13*dt));
                obj.WalkPhase=mod(obj.WalkPhase+2*pi*velocity*dt/2.8,2*pi);
                vertical=.0044*obj.WalkAmount*sin(2*obj.WalkPhase);
                lateral=.0028*obj.WalkAmount*sin(obj.WalkPhase);
                position=eye+vertical*up+lateral*right;
            else
                walk=min(1,velocity/4);bob=.012*walk*sin(now*13);position=eye+bob*up+.005*walk*cos(now*6.5)*right;
            end
            if opticBlend>0 && ~isempty(obj.KitAimCurrent)
                alignment=-obj.KitAimCurrent(1)*right-obj.KitAimCurrent(2)*up;
                position=eye+(1-opticBlend)*(position-eye)+opticBlend*alignment;
            end
            position=eye+(position-eye)/opticZoom;
            if opticBlend>0 && ~isempty(obj.KitAimCurrent),position=position-.055*opticBlend*direction;end
            matrix=[right'/opticZoom up'/opticZoom -direction' position';0 0 0 1];
            if isempty(obj.LastMatrix) || max(abs(matrix-obj.LastMatrix),[],'all')>1e-7
                obj.Group.Matrix=matrix;obj.LastMatrix=matrix;
            end
            local=clip.Muzzle(frame,:);
            if blend>0,local=local+blend*(clip.Muzzle(frame+1,:)-local);end
            obj.Muzzle=local*matrix(1:3,1:3)'+position;
            obj.LaserOrigin=[];
            if obj.Kind==2 && obj.KitAttached
                combined=matrix*obj.KitMotion.Matrix;
                if ~isempty(obj.KitMuzzle)
                    obj.Muzzle=obj.KitMuzzle*combined(1:3,1:3)'+combined(1:3,4)';
                end
                if ~isempty(obj.KitEmitter)
                    obj.LaserOrigin=obj.KitEmitter*combined(1:3,1:3)'+combined(1:3,4)';
                end
            end
            if obj.Kind<=3 && ~isempty(obj.OtherEmitters{obj.Kind})
                combined=matrix*obj.LaserLayer{obj.Kind}.Matrix;
                emitter=obj.OtherEmitters{obj.Kind};
                obj.LaserOrigin=emitter*combined(1:3,1:3)'+combined(1:3,4)';
            end
        end
    end
    methods (Access=private)
        function layer=attachmentLayer(obj,body,v,f,c)
            layer=hgtransform('Parent',obj.Group,'Visible','off');
            patch('Parent',layer,'Vertices',fps.Armory.toView(body,v),'Faces',f, ...
                'FaceVertexCData',c,'FaceColor','flat','EdgeColor','none','HitTest','off','PickableParts','none');
        end
        function rebuildSurface(obj,index)
            mesh=obj.Models{index};idle=mesh.Clips.Idle.Vertices(:,:,1);
            keep=true(size(mesh.Faces,1),1);
            visible=true(size(mesh.Faces,1)-mesh.HandFaceCount,1);
            stock=index==2 && obj.KitStock;
            if stock
                stockBody=fps.Armory.body(2);
                visible=~logical(stockBody.StockMask(:));
            end
            if obj.ArmoryChoices(index,1)>1
                body=obj.ArmoryBodies{index};
                visible=visible & ~logical(body.MagazineMask(:));
            end
            keep(mesh.HandFaceCount+1:end)=visible;
            mesh.Faces=mesh.Faces(keep,:);mesh.Colors=mesh.Colors(keep,:);
            mesh.UV=mesh.UV(:,repelem(keep,3));
            if stock
                count=size(stockBody.StockCapFaces,1);
                mesh.Faces=[mesh.Faces;stockBody.StockCapFaces];
                mesh.Colors=[mesh.Colors;repmat(stockBody.StockCapColor(:)',count,1)];
                mesh.UV=[mesh.UV repmat(stockBody.StockCapUV(:),1,3*count)];
            end
            old=obj.Surfaces{index};
            if ~isempty(obj.Display) && obj.Display==old.Handle,obj.Display=[];end
            obj.Surfaces{index}=fps.PoseSurface(obj.Group,mesh,idle,old.Texture);
            delete(old.Handle);
        end
        function updateArmory(obj,pose)
            for index=1:3
                if ~isempty(obj.MagazineLayer{index})
                    obj.followLayer(obj.MagazineLayer{index},index,pose,obj.ArmoryBodies{index}.MagazineVertices);
                end
                if ~isempty(obj.LaserLayer{index})
                    obj.followLayer(obj.LaserLayer{index},index,pose,obj.ArmoryBodies{index}.ReceiverVertices);
                end
            end
        end
        function followLayer(obj,layer,index,pose,anchors)
            if obj.Kind~=index,layer.Visible='off';return;end
            reference=double(obj.Models{index}.Clips.Idle.Vertices(anchors,:,1));
            current=double(pose(anchors,:));
            initialCenter=mean(reference,1);center=mean(current,1);
            [u,~,v]=svd((reference-initialCenter)'*(current-center));
            rotation=v*diag([1 1 sign(det(v*u'))])*u';
            layer.Matrix=[rotation center'-rotation*initialCenter';0 0 0 1];
            layer.Visible='on';
        end
        function updateKit(obj,pose)
            if obj.Kind~=2 || ~obj.KitAttached,return;end
            current=double(pose(obj.KitAnchors,:));
            center=mean(current,1);
            [u,~,v]=svd(obj.KitReference'*(current-center));
            rotation=v*diag([1 1 sign(det(v*u'))])*u';
            translation=center'-rotation*obj.KitCenter';
            obj.KitMotion.Matrix=[rotation translation;0 0 0 1];
            if ~isempty(obj.KitAim),obj.KitAimCurrent=(rotation*obj.KitAim'+translation)';end
        end
        function show(obj,h)
            if ~isempty(obj.Display) && obj.Display==h,return;end
            if ~isempty(obj.Display),obj.Display.Visible='off';end
            h.Visible='on';obj.Display=h;
        end
        function play(obj,mode,now,duration)
            if ~isfield(obj.Models{obj.Kind}.Clips,mode),mode='Idle';end
            obj.Mode=mode;obj.Started=now;obj.Duration=duration;obj.LastKey='';
        end
    end
end
