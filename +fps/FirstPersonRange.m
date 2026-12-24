classdef FirstPersonRange < handle
    % Independent training level. Shares the game's player, camera and gun loop.
    properties (Constant)
        Spawn=[-2.2 0 1.62 0 0]
        Bots=[8 -.85 0; 9.2 -1.75 0; 8.4 -2.7 0; 10.1 -3.6 0; 9.2 -4.55 0]
        ExtraBots=[10.2 3.15 0; 11.3 4.2 0; 13.6 -1.6 0; 14 -3.4 0; 15 4.9 0]
        Bounds=[-4 30; -6 6; -.2 4.5]
        Floor=[-3.8 -5.8 0;29.8 -5.8 0;29.8 5.8 0;-3.8 -5.8 0;29.8 5.8 0;-3.8 5.8 0]
        PlayerLimit=-.58
    end
    properties (SetAccess=private)
        Distance=15
        Hits=zeros(0,2)
        Monitor
    end
    properties (Access=private)
        Group
        Boxes
        Board
        BoardLines
        BoardBox
        Marker
        Center=[1.55 1.58]
        HalfSize=.78
    end
    methods
        function obj=FirstPersonRange(ax,fig,distance)
            obj.Group=hggroup('Parent',ax);
            obj.Boxes=[-4 -6 -.20 30 6 0;29.8 -6 0 30 6 4.5; ...
                -4 -6 0 -3.8 6 4.5;-4 -6 0 30 -5.8 4.5;-4 5.8 0 30 6 4.5; ...
                -.18 -5.8 0 .37 5.8 1.02;-.20 -5.8 1.02 .40 5.8 1.08];
            colors=[.28 .31 .31;.36 .39 .37;.33 .36 .35;.37 .40 .39;.40 .42 .38; ...
                .23 .28 .28;.49 .53 .48];
            fps.FirstPersonRange.drawBoxes(obj.Group,obj.Boxes,colors);
            lanes=-5:2:5;
            endpoints=repmat([.42;29.79;nan],1,numel(lanes));
            offsets=[lanes;lanes;nan(size(lanes))];
            line('Parent',obj.Group,'XData',endpoints(:),'YData',offsets(:), ...
                'ZData',.004*ones(numel(endpoints),1),'Color',[.52 .49 .38],'LineWidth',.8, ...
                'HitTest','off','PickableParts','none');
            obj.Board=patch('Parent',obj.Group,'Vertices',zeros(4,3),'Faces',1:4, ...
                'FaceColor',[.81 .76 .65],'EdgeColor',[.31 .28 .22], ...
                'HitTest','off','PickableParts','none');
            obj.BoardLines=line('Parent',obj.Group,'Color',[.4 .23 .19], ...
                'LineWidth',1.1,'HitTest','off','PickableParts','none');
            obj.Monitor=fps.designControl(fig,'RangeMonitor',@uipanel,'Title','落点监视器','Visible','off','AutoResizeChildren','off', ...
                'ForegroundColor',[.83 .91 .88],'BackgroundColor',[.065 .10 .11]);
            screen=fps.designControl(obj.Monitor,'RangeMonitorAxes',@uiaxes,'Position',[10 10 170 163],'Color',[.12 .16 .16], ...
                'PickableParts','none','HitTest','off');
            hold(screen,'on');axis(screen,'equal');axis(screen,'off');screen.Toolbar.Visible='off';
            disableDefaultInteractivity(screen);
            b=obj.HalfSize;
            xlim(screen,[-b b]);ylim(screen,[-b b]);
            rectangle(screen,'Position',[-b -b 2*b 2*b],'EdgeColor',[.58 .63 .58],'HitTest','off');
            for radius=[.17 .34 .56]
                rectangle(screen,'Position',[-radius -radius 2*radius 2*radius], ...
                    'Curvature',[1 1],'EdgeColor',[.31 .40 .39],'HitTest','off');
            end
            obj.Marker=plot(screen,nan,nan,'.','MarkerSize',14,'Color',[1 .22 .18], ...
                'HitTest','off','PickableParts','none');
            obj.setDistance(distance);
        end
        function setDistance(obj,value)
            obj.Distance=min(25,max(5,round(value)));
            b=obj.HalfSize;y=obj.Center(1);z=obj.Center(2);x=obj.Distance;
            obj.Board.Vertices=[repmat(x,4,1) y+[-b;b;b;-b] z+[-b;-b;b;b]];
            obj.BoardBox=[x y-b z-b x+.035 y+b z+b];
            t=[linspace(0,2*pi,53) nan]';radii=[.17 .34 .56];
            ringY=y+cos(t)*radii;ringZ=z+sin(t)*radii;
            set(obj.BoardLines,'XData',repmat(x-.004,numel(ringY),1),'YData',ringY(:),'ZData',ringZ(:));
            obj.clearHits();
            obj.Monitor.Title=sprintf('落点监视器  ·  %d m',obj.Distance);
        end
        function points=targets(obj,count)
            locations=[obj.Bots;obj.ExtraBots];
            points=locations(1:count,:);
        end
        function clearHits(obj)
            obj.Hits=zeros(0,2);set(obj.Marker,'XData',nan,'YData',nan);
        end
        function record(obj,point,normal)
            offset=[obj.Center(1)-point(2) point(3)-obj.Center(2)];
            if abs(point(1)-obj.Distance)>.001 || normal(1)>-.95 || any(abs(offset)>obj.HalfSize+.001),return;end
            obj.Hits(end+1,:)=offset;
            if size(obj.Hits,1)>100,obj.Hits(1,:)=[];end
            set(obj.Marker,'XData',obj.Hits(:,1),'YData',obj.Hits(:,2));
        end
        function layout(obj,bounds)
            obj.Monitor.Position=[max(0,bounds(1)-204) max(0,bounds(2)-246) 190 201];
        end
        function [fraction,normal]=trace(obj,a,b,hull)
            boxes=[obj.Boxes;obj.BoardBox];d=b-a;
            padding=[.39 .39 .89]*hull;
            lo=boxes(:,1:3)-padding;hi=boxes(:,4:6)+padding;
            fraction=1;normal=[0 0 1];
            for k=1:size(boxes,1)
                near=-inf;far=inf;axis=0;
                for dim=1:3
                    if abs(d(dim))<1e-12
                        if a(dim)<=lo(k,dim) || a(dim)>=hi(k,dim),far=-inf;break;end
                    else
                        limits=sort(([lo(k,dim) hi(k,dim)]-a(dim))/d(dim));
                        if limits(1)>near,near=limits(1);axis=dim;end
                        far=min(far,limits(2));
                    end
                end
                if far<=max(near,0) || near>=fraction || axis==0,continue;end
                fraction=max(0,near);normal=zeros(1,3);normal(axis)=-sign(d(axis));
            end
        end
        function delete(obj)
            if isgraphics(obj.Group),delete(obj.Group);end
            if isgraphics(obj.Monitor)
                if isappdata(obj.Monitor,'FPSDesigned')
                    obj.Monitor.Visible='off';
                    cla(obj.Marker.Parent);
                else
                    delete(obj.Monitor);
                end
            end
        end
    end
    methods (Static,Access=private)
        function drawBoxes(parent,boxes,colors)
            count=size(boxes,1);
            vertices=zeros(count*8,3);faces=zeros(count*6,4);shades=zeros(count*6,3);
            f=[1 2 3 4;5 6 7 8;1 2 6 5;2 3 7 6;3 4 8 7;4 1 5 8];
            for k=1:count
                l=boxes(k,1:3);h=boxes(k,4:6);
                vertexOffset=8*(k-1);faceRows=6*(k-1)+(1:6);
                vertices(vertexOffset+(1:8),:)=[l;h(1) l(2:3);h(1:2) l(3);l(1) h(2) l(3); ...
                    l(1:2) h(3);h(1) l(2) h(3);h;l(1) h(2:3)];
                faces(faceRows,:)=f+vertexOffset;
                shades(faceRows,:)=[.73;1;.85;.89;.87;.8]*colors(k,:);
            end
            patch('Parent',parent,'Vertices',vertices,'Faces',faces,'FaceColor','flat', ...
                'FaceVertexCData',shades,'EdgeColor','none','HitTest','off','PickableParts','none');
        end
    end
end

