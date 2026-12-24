classdef ContainerLock < handle
    properties (Constant)
        Code = '6DFUP'
        Keys = 'ASDF'
    end
    properties
        Figure
        Panel
        Ax
        Message
        Progress
        Clock
        Timer
        Ended = true
        Title
        LastReelStep = nan
        Held = {}
        Kind
        OnDone
        OnCancel
        Index = 1
        Reels
        ReelTime = 0
        Glyphs
        PendingKey = 1
        QTEProgress = 0
        LastTick = 0
        LastPress = -inf
        Path
        Zipped
        Slider
        Dragging = false
        PathIndex = 1
        PreviousMotion
        PreviousUp
    end
    methods
        function obj=ContainerLock(fig,kind,done,cancel)
            obj.Figure=fig;obj.Kind=kind;
            prefix='MedicalLock';
            if any(strcmp(kind,{'保险箱','电子保险箱'})),prefix='SafeLock';
            elseif strcmp(kind,'军需物资箱'),prefix='SupplyLock';end
            obj.Panel=fps.designControl(fig,[prefix 'Panel'],@uipanel,'Units','normalized','Position',[0 0 1 1], ...
                'BackgroundColor',[.041 .061 .074],'BorderType','none','Visible','off');
            grid=fps.designControl(obj.Panel,[prefix 'Layout'],@uigridlayout,[4 3],'ColumnWidth',{'1x','3x','1x'}, ...
                'RowHeight',{68,'1x',42,56},'BackgroundColor',[.041 .061 .074],'Padding',[24 16 24 16]);
            obj.Title=fps.designControl(grid,[prefix 'Title'],@uilabel,'Text',kind,'FontColor',[.92 .94 .89],'FontSize',27, ...
                'FontWeight','bold','HorizontalAlignment','center');
            obj.Title.Layout.Column=[1 3];
            obj.Ax=fps.designControl(grid,[prefix 'Axes'],@uiaxes,'Color',[.06 .087 .1]);obj.Ax.Layout.Row=2;obj.Ax.Layout.Column=2;
            axis(obj.Ax,'off');disableDefaultInteractivity(obj.Ax);obj.Ax.Toolbar.Visible='off';hold(obj.Ax,'on');
            obj.Message=fps.designControl(grid,[prefix 'Message'],@uilabel,'FontColor',[.92 .88 .76],'HorizontalAlignment','center','FontSize',15);
            obj.Message.Layout.Row=3;obj.Message.Layout.Column=[1 3];
            button=fps.designControl(grid,[prefix 'Cancel'],@uibutton,'Text','取消 [Esc]','BackgroundColor',[.16 .22 .24], ...
                'FontColor',[.93 .94 .89],'ButtonPushedFcn',@(~,~)obj.finish(false));
            button.Layout.Row=4;button.Layout.Column=2;
            if any(strcmp(kind,{'保险箱','电子保险箱'}))
                obj.buildReels();
            elseif strcmp(kind,'军需物资箱')
                obj.buildQTE();
            else
                obj.buildZipper();
            end
            if ~strcmp(kind,'急救箱')
                obj.Timer=timer('ExecutionMode','fixedSpacing','Period',.045, ...
                    'TimerFcn',@(~,~)obj.tick());
            end
            if nargin>=4,obj.open(kind,done,cancel);end
        end
        function open(obj,kind,done,cancel)
            obj.Kind=kind;obj.OnDone=done;obj.OnCancel=cancel;obj.Title.Text=kind;
            obj.Ended=false;obj.Held={};obj.LastPress=-inf;obj.LastTick=0;
            if ~isempty(obj.Reels)
                obj.Index=1;obj.ReelTime=0;
                obj.resetReels();
                obj.Message.Text='绿色字符进入中框时按空格。';
            elseif strcmp(kind,'军需物资箱')
                obj.QTEProgress=0;obj.PendingKey=randi(numel(obj.Keys));obj.Glyphs.String=obj.Keys(obj.PendingKey);
                obj.Progress.Position=[.102 .195 .001 .08];
            else
                obj.Dragging=false;obj.PathIndex=1;
                set(obj.Zipped,'XData',obj.Path(1,1),'YData',obj.Path(1,2));
                set(obj.Slider,'XData',obj.Path(1,1),'YData',obj.Path(1,2));
                obj.PreviousMotion=obj.Figure.WindowButtonMotionFcn;
                obj.PreviousUp=obj.Figure.WindowButtonUpFcn;
                obj.Figure.WindowButtonMotionFcn=@(~,~)obj.drag();
                obj.Figure.WindowButtonUpFcn=@(~,~)obj.endDrag();
            end
            obj.Panel.Visible='on';obj.Clock=tic;
            if ~isempty(obj.Timer),start(obj.Timer);end
        end
        function buildReels(obj)
            ax=obj.Ax;ax.XLim=[.38 5.62];ax.YLim=[.5 5.5];
            obj.Reels=cell(1,5);
            obj.Glyphs=gobjects(7,5);
            for col=1:5
                rectangle(ax,'Position',[col-.43 .5 .86 5],'FaceColor',[.09 .13 .15], ...
                    'EdgeColor',[.18 .25 .28],'HitTest','off');
                for row=1:7
                    obj.Glyphs(row,col)=text(ax,col,row-1,'','HorizontalAlignment','center', ...
                        'FontName','Consolas','FontSize',29,'FontWeight','bold','Clipping','on');
                end
            end
            obj.Progress=rectangle(ax,'Position',[.56 2.53 .88 .94], ...
                'EdgeColor',[.92 .77 .53],'LineWidth',2,'HitTest','off');
            obj.Message.Text='绿色字符进入中框时按空格。';
        end
        function elapsed=elapsedReel(obj,now)
            elapsed=(now-obj.ReelTime)/.23;
        end
        function index=centerCharacter(obj,now)
            index=1+mod(floor(obj.elapsedReel(now)+.5),9);
        end
        function resetReels(obj)
            alphabet='ABCEGHJKLMNQRSVWXYZ123457890';
            for col=1:5
                others=alphabet(randperm(numel(alphabet),8));
                obj.Reels{col}=[others(1:3) obj.Code(col) others(4:end)];
                for row=1:7
                    w=obj.Glyphs(row,col);w.Position=[col row-1 0];
                    obj.setGlyph(w,obj.Reels{col}(1+mod(row-4,9)),obj.Code(col));
                end
            end
            obj.LastReelStep=nan;obj.Progress.Position=[.56 2.53 .88 .94];
            obj.paintReels(0);
        end
        function setGlyph(~,label,letter,correct)
            color=[.93 .94 .94];if letter==correct,color=[.38 1 .59];end
            set(label,'String',letter,'Color',color);
        end
        function paintReels(obj,now)
            elapsed=obj.elapsedReel(now);step=floor(elapsed);offset=elapsed-step;
            col=obj.Index;
            for row=1:7
                label=obj.Glyphs(row,col);
                label.Position=[col row-1-offset 0];
                if step~=obj.LastReelStep
                    letter=obj.Reels{col}(1+mod(step+row-4,9));
                    obj.setGlyph(label,letter,obj.Code(col));
                end
            end
            obj.LastReelStep=step;
        end
        function buildQTE(obj)
            ax=obj.Ax;ax.XLim=[0 1];ax.YLim=[0 1];
            rectangle(ax,'Position',[.10 .19 .80 .09],'FaceColor',[.13 .19 .21], ...
                'EdgeColor',[.30 .41 .42]);
            obj.Progress=rectangle(ax,'Position',[.102 .195 .001 .08], ...
                'FaceColor',[.42 .82 .61],'EdgeColor','none');
            obj.Glyphs=text(ax,.5,.59,'','HorizontalAlignment','center','FontName','Consolas', ...
                'Color',[1 .91 .72],'FontSize',49,'FontWeight','bold');
            obj.PendingKey=randi(numel(obj.Keys));obj.Glyphs.String=obj.Keys(obj.PendingKey);
            obj.Message.Text='按屏幕提示的键。按错或等待时，进度会回落。';
        end
        function buildZipper(obj)
            ax=obj.Ax;ax.XLim=[0 1];ax.YLim=[0 1];ax.DataAspectRatio=[1 1 1];
            theta=linspace(145,395,100)';
            obj.Path=[.50+.39*cosd(theta), .52+.31*sind(theta)];
            plot(ax,obj.Path(:,1),obj.Path(:,2),'Color',[.19 .29 .32], ...
                'LineWidth',14,'HitTest','off','PickableParts','none');
            plot(ax,obj.Path(:,1),obj.Path(:,2),':','Color',[.72 .77 .76], ...
                'LineWidth',4,'HitTest','off','PickableParts','none');
            obj.Zipped=plot(ax,obj.Path(1,1),obj.Path(1,2),'Color',[.39 .87 .64], ...
                'LineWidth',5,'HitTest','off','PickableParts','none');
            obj.Slider=line(ax,obj.Path(1,1),obj.Path(1,2),'Marker','s','MarkerSize',18, ...
                'MarkerFaceColor',[1 .82 .47],'MarkerEdgeColor',[.16 .13 .10], ...
                'LineStyle','none','ButtonDownFcn',@(~,~)obj.startDrag());
            text(ax,.5,.5,'沿拉链拖动','Color',[.91 .93 .88],'FontSize',18, ...
                'HorizontalAlignment','center','HitTest','off','PickableParts','none');
            obj.Message.Text='按住黄色拉头，沿着弧线拖动到底。';
        end
        function startDrag(obj)
            obj.Dragging=true;
        end
        function endDrag(obj)
            obj.Dragging=false;
        end
        function drag(obj)
            if ~obj.Dragging || obj.Ended,return;end
            point=obj.Ax.CurrentPoint;obj.dragTo(point(1,1:2));
        end
        function dragTo(obj,xy)
            if ~obj.Dragging || obj.Ended,return;end
            candidates=obj.PathIndex:min(size(obj.Path,1),obj.PathIndex+12);
            [distance,k]=min(vecnorm(obj.Path(candidates,:)-xy,2,2));
            if distance>.09,return;end
            obj.PathIndex=candidates(k);
            path=obj.Path(1:obj.PathIndex,:);
            set(obj.Zipped,'XData',path(:,1),'YData',path(:,2));
            set(obj.Slider,'XData',path(end,1),'YData',path(end,2));
            if obj.PathIndex>=size(obj.Path,1)-1,obj.finish(true);end
        end
        function press(obj,name)
            if any(strcmp(obj.Held,name)),return;end
            obj.Held{end+1}=name;obj.key(name);
        end
        function unpress(obj,name)
            obj.Held(strcmp(obj.Held,name))=[];
        end
        function key(obj,name)
            if obj.Ended,return;end
            if strcmp(name,'escape'),obj.finish(false);return;end
            now=toc(obj.Clock);
            if now-obj.LastPress<.13,return;end
            if ~isempty(obj.Reels) && strcmp(name,'space')
                obj.LastPress=now;
                if obj.Reels{obj.Index}(obj.centerCharacter(now))~=obj.Code(obj.Index)
                    obj.Message.Text='还没对准中框，再试一次。';return
                end
                col=obj.Index;
                set(obj.Glyphs(:,col),'String','');
                obj.Glyphs(4,col).Position=[col 3 0];
                obj.setGlyph(obj.Glyphs(4,col),obj.Code(col),obj.Code(col));
                obj.Index=col+1;
                if obj.Index>numel(obj.Code),obj.finish(true);return;end
                obj.ReelTime=now;obj.LastReelStep=nan;
                obj.Progress.Position=[obj.Index-.44 2.53 .88 .94];
                obj.paintReels(now);
                obj.Message.Text=sprintf('已锁定 %d / 5，继续下一列。',obj.Index-1);
            elseif strcmp(obj.Kind,'军需物资箱') && numel(name)==1
                obj.LastPress=now;
                if strcmpi(name,obj.Keys(obj.PendingKey))
                    obj.QTEProgress=min(1,obj.QTEProgress+.29);
                    if obj.QTEProgress>=1,obj.finish(true);return;end
                    obj.PendingKey=1+mod(obj.PendingKey+randi(3)-1,numel(obj.Keys));
                    obj.Glyphs.String=obj.Keys(obj.PendingKey);
                else
                    obj.QTEProgress=max(0,obj.QTEProgress-.10);
                end
            end
        end
        function tick(obj)
            if obj.Ended || ~isgraphics(obj.Panel),return;end
            now=toc(obj.Clock);
            if ~isempty(obj.Reels),obj.paintReels(now);
            else
                obj.QTEProgress=max(0,obj.QTEProgress-.044*(now-obj.LastTick));
                obj.Progress.Position=[.102 .195 max(.001,.796*obj.QTEProgress) .08];
            end
            obj.LastTick=now;
        end
        function finish(obj,success)
            if obj.Ended,return;end
            obj.release();
            if success,obj.OnDone();else,obj.OnCancel();end
        end
        function release(obj)
            if obj.Ended,return;end
            obj.Ended=true;
            if ~isempty(obj.Timer) && isvalid(obj.Timer),stop(obj.Timer);end
            if strcmp(obj.Kind,'急救箱') && isgraphics(obj.Figure)
                obj.Figure.WindowButtonMotionFcn=obj.PreviousMotion;
                obj.Figure.WindowButtonUpFcn=obj.PreviousUp;
            end
            if isgraphics(obj.Panel),obj.Panel.Visible='off';end
        end
        function delete(obj)
            obj.release();
            if ~isempty(obj.Timer) && isvalid(obj.Timer),delete(obj.Timer);end
            if isgraphics(obj.Panel),delete(obj.Panel);end
        end
    end
end

