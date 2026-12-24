classdef Armory < handle
    properties (SetAccess=private)
        Magazine=[1 1 1]
        Laser=[1 1 1]
    end
    properties (Access=private)
        Store
    end
    methods
        function obj=Armory(store)
            obj.Store=store;
            data=store.read('armory_magazines_v1',struct());
            if isstruct(data) && isfield(data,'Magazine') && isfield(data,'Laser') && ...
                    numel(data.Magazine)==3 && numel(data.Laser)==3
                for k=1:3
                    if ismember(data.Magazine(k),1:numel(fps.Armory.capacities(k)))
                        obj.Magazine(k)=data.Magazine(k);
                    end
                    if ismember(data.Laser(k),1:5)
                        obj.Laser(k)=data.Laser(k);
                        if ~isfield(data,'LaserVersion') && data.Laser(k)==2,obj.Laser(k)=3;end
                    end
                end
            end
        end
        function setRaidKit(obj,index,magazine,laser)
            obj.Magazine(index)=magazine;obj.Laser(index)=laser;
        end
        function ok=install(obj,index,magazine,laser)
            caps=fps.Armory.capacities(index);
            assert(ismember(magazine,1:numel(caps)) && ismember(laser,1:5));
            data=struct('Magazine',obj.Magazine,'Laser',obj.Laser,'LaserVersion',2);
            data.Magazine(index)=magazine;data.Laser(index)=laser;
            ok=~obj.Store.Available || obj.Store.write('armory_magazines_v1',data);
            if ok,obj.Magazine=data.Magazine;obj.Laser=data.Laser;end
        end
    end
    methods (Static)
        function list=capacities(index)
            sizes={[12 15 20],[30 40 75],[20 30 60 100]};list=sizes{index};
        end
        function data=assets()
            persistent cached
            if isempty(cached)
                root=fileparts(fileparts(mfilename('fullpath')));
                cached=load(fullfile(root,'fps_armory_meshes.mat'));
            end
            data=cached;
        end
        function data=body(index)
            parts=fps.Armory.assets();keys={'USP','AK','M4'};
            data=parts.(keys{index});
        end
        function [v,f,c]=magazineMesh(index,choice,body)
            if choice==1,v=zeros(0,3);f=zeros(0,3);c=zeros(0,3);return;end
            if nargin<3,body=fps.Armory.body(index);end
            models=fps.Armory.assets();
            options={{'', 'PistolMagazine','ExtendedPistol'}, ...
                {'','CurvedAK','Drum'}, {'','RifleMagazine','ExtendedRifle','CarbineDrum'}};
            name=options{index}{choice};asset=models.(name);
            scales={[1 .85 .82],[1 .95 .71],[1 .86 .83 .88]};
            v=double(asset.Vertices);
            isDrum=any(strcmp(name,{'Drum','CarbineDrum'}));
            depth=rangeLocal(v(:,1));width=rangeLocal(v(:,2));
            if (isDrum && depth>width) || (strcmp(name,'CurvedAK') && width>depth)
                v(:,1:2)=[v(:,2) -v(:,1)];
            end
            f=asset.Faces;
            if strcmp(name,'CurvedAK')
                v(:,1)=-v(:,1);
                f(:,[2 3])=f(:,[3 2]);
            end
            top=v(v(:,3)>max(v(:,3))-.012,:);
            origin=[median(top(:,1)) median(top(:,2)) max(v(:,3))];
            v=(v-origin)*scales{index}(choice);
            if index==1
                angle=deg2rad(13);
                v(:,[1 3])=v(:,[1 3])*[cos(angle) -sin(angle);sin(angle) cos(angle)];
            end
            v=v+double(body.MagazineAnchor(:)');
            gray=asset.Colors*[.2126;.7152;.0722];
            c=(.065+.68*gray)*[.97 1 1.035];
        end
        function [v,f,c,emitter]=laserMesh(index)
            [v,f,c,~,emitter]=fps.KitMesh.make(5,3,0);
            transform=[.281 -.021 .063];
            if index==1,scale=.46;mount=[.112 -.002 .010];
            else,scale=.71;mount=[.301 -.028 .061];end
            v=(v-transform)*scale+mount;
            emitter=(emitter-transform)*scale+mount;
        end
        function local=toView(body,positions)
            delta=positions-double(body.PreviewTip(:)');
            local=double(body.Scale)*[-delta(:,2) delta(:,3) -delta(:,1)]+double(body.Muzzle(:)');
        end
    end
end

function width=rangeLocal(values)
width=max(values)-min(values);
end
