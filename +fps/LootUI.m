classdef LootUI < handle
 properties
  Parent; Figure; Icons; Bag; BagScroll; Source; SourceScroll; Title; Message; Details; Status; Equipment
  SourceTitle; CaseButton; CaseHint; CaseView=false
  Portrait; PortraitGear=[]
  InspectTimer; InspectClock; InspectRow=0; InspectSite=0; InspectDuration=0
  InspectGlyph; InspectAnchor; InspectFlash; InspectColor
  Loot; Session; Weapon; Site=0; Selected=0; FromBag=false; Rotation=0
  Dragging=false; Moved=false; StartPoint; Offset=[0 0]; Ghost; Outline; OnRefresh; OnUse; OnClose
 end
 methods
  function obj=LootUI(parent,icons,callbacks,prefix)
   if nargin<4,prefix='RaidLoot';end
   obj.Parent=parent;obj.Figure=ancestor(parent,'figure');obj.Icons=icons;
   obj.OnRefresh=callbacks.Refresh;obj.OnUse=callbacks.Use;obj.OnClose=callbacks.Close;
   bg=[.055 .067 .074];fg=[.87 .90 .88];
   fps.designControl(parent,[prefix 'Heading'],@uilabel,'Position',[22 576 700 18],'Text','FIELD EQUIPMENT  /  搜索与收纳','FontName','Consolas','FontColor',[.5 .65 .62]);
   obj.Title=fps.designControl(parent,[prefix 'Title'],@uilabel,'Position',[22 540 850 32],'FontSize',23,'FontColor',fg,'FontWeight','bold');
   fps.designControl(parent,[prefix 'EquipmentTitle'],@uilabel,'Position',[22 510 190 22],'Text','行动者 / EQUIPMENT','FontColor',fg);
   obj.Portrait=fps.designControl(parent,[prefix 'Portrait'],@uiimage,'Position',[22 260 188 242], ...
    'ScaleMethod','fit','ImageSource',fps.CTPortrait.frame(0,0));
   obj.Equipment=fps.designControl(parent,[prefix 'Equipment'],@uilabel,'Position',[22 132 190 122],'FontColor',[.77 .84 .80],'FontSize',12,'WordWrap','on');
   fps.designControl(parent,[prefix 'BagTitle'],@uilabel,'Position',[232 510 325 24],'Text','随身背包 / BACKPACK','FontColor',fg,'FontWeight','bold');
   obj.BagScroll=fps.designControl(parent,[prefix 'BagScroll'],@uipanel,'Position',[232 280 324 221],'BorderType','none','Scrollable','on','BackgroundColor',bg);
   obj.Bag=obj.axes([0 0 324 216],obj.BagScroll,[prefix 'BagAxes']);
   obj.SourceTitle=fps.designControl(parent,[prefix 'SourceTitle'],@uilabel,'Position',[618 510 338 24],'FontColor',fg,'FontWeight','bold');
   obj.CaseButton=fps.designControl(parent,[prefix 'CaseButton'],@uibutton,'Position',[463 510 93 24],'Text','安全箱', ...
    'BackgroundColor',[.16 .35 .31],'FontColor',fg,'FontWeight','bold', ...
    'ButtonPushedFcn',@(~,~)obj.toggleCase());
   obj.SourceScroll=fps.designControl(parent,[prefix 'SourceScroll'],@uipanel,'Position',[618 165 338 336],'BackgroundColor',bg,'BorderType','none','Scrollable','on');
   obj.Source=obj.axes([0 0 324 324],obj.SourceScroll,[prefix 'SourceAxes']);
   obj.CaseHint=fps.designControl(parent,[prefix 'CaseHint'],@uilabel,'Position',[618 438 305 54],'FontColor',fg,'FontSize',13,'WordWrap','on', ...
    'Text','未装备安全箱。可在个人据点购买普通安全箱。','Visible','off');
   obj.Details=fps.designControl(parent,[prefix 'Details'],@uilabel,'Position',[232 160 324 112],'FontSize',12,'WordWrap','on','FontColor',[.68 .79 .75]);
   obj.Status=fps.designControl(parent,[prefix 'Status'],@uilabel,'Position',[232 124 724 28],'FontColor',[.68 .82 .71],'FontName','Consolas');
   actions={'快速转移 [F]','旋转 [R]','全部收取','使用','丢弃'};
   handlers={@(~,~)obj.quick(),@(~,~)obj.rotate(),@(~,~)obj.takeAll(),@(~,~)obj.use(),@(~,~)obj.discard()};
   for k=1:5
    fps.designControl(parent,[prefix 'Action' num2str(k)],@uibutton,'Position',[232+(k-1)*145 78 135 34],'Text',actions{k},'BackgroundColor',[.13 .19 .19], ...
     'FontColor',fg,'ButtonPushedFcn',handlers{k});
   end
   fps.designControl(parent,[prefix 'Back'],@uibutton,'Position',[22 78 188 34],'Text','返回行动 [Tab/Esc]','BackgroundColor',[.16 .35 .31], ...
    'FontColor',fg,'ButtonPushedFcn',@(~,~)obj.OnClose());
   obj.Message=fps.designControl(parent,[prefix 'Message'],@uilabel,'Position',[22 18 934 44],'WordWrap','on','FontSize',12,'FontColor',[.78 .76 .60], ...
    'Text','拖动放置 · R 旋转 · F 或双击快速转移 · 绿色可放 / 红色受阻');
  end
  function ax=axes(obj,position,parent,name)
   ax=fps.designControl(parent,name,@uiaxes,'Position',position,'PositionConstraint','innerposition','Color',[.045 .055 .06]);
   disableDefaultInteractivity(ax);ax.Toolbar.Visible='off';axis(ax,'off');hold(ax,'on');
   ax.YDir='reverse';ax.DataAspectRatio=[1 1 1];ax.ButtonDownFcn=@(~,~)obj.placeAt(ax);
  end
  function refresh(obj,loot,session,weapon,site)
   if isempty(obj.Loot) || obj.Loot~=loot || obj.Site~=site,obj.CaseView=site==0;end
   obj.Loot=loot;obj.Session=session;obj.Weapon=weapon;obj.Site=site;
   gear=[loot.BagTier session.ArmorTier];
   if ~isequal(gear,obj.PortraitGear)
    obj.Portrait.ImageSource=fps.CTPortrait.frame(gear(1),gear(2));
    obj.PortraitGear=gear;
   end
   obj.CaseButton.Enable=matlab.lang.OnOffSwitchState(site>0 && loot.SafeSlots>0);
   obj.CaseButton.Tooltip='';
   obj.CaseButton.Text='安全箱';
   if loot.SafeSlots==0
    obj.CaseButton.Text='无安全箱';
    obj.CaseButton.Tooltip=obj.CaseHint.Text;
   elseif obj.CaseView && site>0
    obj.CaseButton.Text='搜索容器';
   else
    obj.CaseButton.Text=sprintf('安全箱 %d 格',loot.SafeSlots);
   end
   obj.Selected=0;obj.Dragging=false;obj.Ghost=[];
   obj.Title.Text='装备与随身物资';
   if site>0,obj.Title.Text=['正在搜索 · ' loot.Types{site}];end
   obj.Equipment.Text=sprintf('01  现金   $%d\n\n02  武器   %s\n\n03  护甲   %d / 100\n     生命   %d / 100', ...
    session.Money,weapon.Definition.Name,round(session.Armor),session.Health);
   obj.Equipment.Text=strrep(obj.Equipment.Text,'/ 100',sprintf('/ %d',session.armorLimit()));
   obj.Equipment.Text=strrep(obj.Equipment.Text,sprintf('生命   %d / %d',session.Health,session.armorLimit()),sprintf('生命   %d / 100',session.Health));
   rows=loot.GridRows;
   if ~isempty(loot.BagMask),rows=find(any(loot.BagMask,2),1,'last');end
   cellWidth=min(50,floor(306/loot.GridCols));
   obj.Bag.Position=[0 0 loot.GridCols*cellWidth rows*cellWidth];
   obj.draw(obj.Bag,loot.Inventory,loot.GridPositions,loot.GridCols,rows,true);
   contents=zeros(0,2);positions=zeros(0,3);rows=6;
   if site>0,contents=loot.Contents{site};positions=loot.SourcePositions{site};rows=loot.SourceRows(site);end
   cols=6;
   obj.SourceTitle.Text='搜索容器';
   noCase=obj.CaseView && loot.SafeSlots==0;
   obj.CaseHint.Visible=matlab.lang.OnOffSwitchState(noCase);
   obj.SourceScroll.Visible=matlab.lang.OnOffSwitchState(~noCase);
   if obj.CaseView,obj.SourceTitle.Text='随身安全箱';end
   if obj.CaseView && ~noCase
    dims=fps.RaidGear.caseSize(loot.SafeSlots);cols=dims(1);rows=dims(2);contents=loot.SafeInventory;positions=loot.SafePositions;
   end
   if ~noCase
    obj.Source.Position=[0 0 cols*54 rows*54];obj.draw(obj.Source,contents,positions,cols,rows,false);
   end
   [weight,value]=loot.totals();occupied=0;
   for k=1:size(loot.Inventory,1),occupied=occupied+prod(fps.Grid.footprint(loot.Inventory(k,1)));end
   obj.Status.Text=sprintf('负重 %.2f / %.0f kg    占格 %d / %d    估值 $%d',weight,loot.MaxWeight,occupied,loot.MaxSlots,value);
   obj.Details.Text=sprintf('选择物品查看详情。\n1 / 2 / 4 / 6 格真实占位，旋转和拖放均检查边界与重叠。');
  end
  function draw(obj,ax,items,positions,cols,rows,isBag)
   cla(ax);hold(ax,'on');ax.XLim=[0 cols];ax.YLim=[0 rows];ax.YDir='reverse';
   vertices=[];faces=[];
   for r=0:rows-1
    for c=0:cols-1
     if isBag && ~isempty(obj.Loot.BagMask) && obj.Loot.BagMask(r+1,c+1)==0,continue;end
     first=size(vertices,1);vertices=[vertices;c r;c+1 r;c+1 r+1;c r+1];faces(end+1,:)=first+(1:4); %#ok<AGROW>
    end
   end
   patch(ax,'Vertices',vertices,'Faces',faces,'FaceColor',[.055 .068 .075],'EdgeColor',[.22 .26 .28], ...
    'LineWidth',.5,'ButtonDownFcn',@(~,~)obj.placeAt(ax));
   palette=[.48 .56 .60;.25 .64 .42;.26 .49 .76;.59 .36 .76;.80 .62 .24;.85 .30 .30];
   for row=1:size(items,1)
    id=items(row,1);p=positions(row,:);dim=fps.Grid.footprint(id,p(3));x=p(1)-1;y=p(2)-1;w=dim(1);h=dim(2);
    if ~isBag && ~obj.CaseView && obj.Loot.isConcealed(obj.Site,row)
     obj.drawCover(ax,row,x,y,w,h);continue
    end
    color=palette(obj.Loot.Catalog(id).Tier,:);callback=@(~,~)obj.begin(isBag,row);
    patch(ax,[x+.035 x+w-.035 x+w-.035 x+.035],[y+.035 y+.035 y+h-.035 y+h-.035], ...
     .16*color+[.045 .05 .055],'EdgeColor',color,'LineWidth',1,'ButtonDownFcn',callback);
    side=min(w-.18,h-.37);cx=x+w/2;cy=y+(h-.18)/2;icon=obj.Icons{id};if p(3),icon=rot90(icon,-1);end
    image(ax,'XData',[cx-side/2 cx+side/2],'YData',[cy-side/2 cy+side/2],'CData',icon,'ButtonDownFcn',callback);
    name=obj.Loot.Catalog(id).Name;if w==1 && numel(name)>3,name=[name(1:2) '…'];end
    text(ax,x+.08,y+h-.08,name,'Color',[.9 .92 .88],'FontSize',8, ...
     'VerticalAlignment','bottom','Interpreter','none','ButtonDownFcn',callback,'Clipping','on');
    if items(row,2)>1,text(ax,x+w-.09,y+.08,sprintf('×%d',items(row,2)),'Color',[1 .94 .68], ...
      'FontSize',10,'HorizontalAlignment','right','VerticalAlignment','top','ButtonDownFcn',callback);end
   end
  end
  function drawCover(obj,ax,row,x,y,w,h)
   [col,gridRow]=meshgrid(1:36*w,1:36*h);
   stripe=.135+.065*mod(floor((col-gridRow)/6),2);
   pattern=cat(3,stripe,stripe,stripe+.01);
   image(ax,'XData',[x+.06 x+w-.06],'YData',[y+.06 y+h-.06],'CData',pattern, ...
    'ButtonDownFcn',@(~,~)obj.inspect(row));
   patch(ax,x+[.045 w-.045 w-.045 .045],y+[.045 .045 h-.045 h-.045], ...
    'k','FaceColor','none','EdgeColor',[.42 .44 .44],'HitTest','off','PickableParts','none');
  end
  function inspect(obj,row)
   if obj.InspectRow>0 || obj.CaseView || ~obj.Loot.isConcealed(obj.Site,row),return;end
   obj.stopInspect();obj.Selected=0;obj.Dragging=false;
   obj.InspectRow=row;obj.InspectSite=obj.Site;
   id=obj.Loot.Contents{obj.Site}(row,1);
   tier=obj.Loot.Catalog(id).Tier;
   obj.InspectDuration=1;
   if tier==5,obj.InspectDuration=2;elseif tier==6,obj.InspectDuration=4;end
   p=obj.Loot.SourcePositions{obj.Site}(row,:);d=fps.Grid.footprint(id,p(3));
   obj.InspectAnchor=p(1:2)-1+d/2;
   obj.InspectFlash=false;
   palette=[.75 .52 1;1 .78 .35;1 .36 .31];
   obj.InspectColor=palette(max(1,tier-3),:);
   obj.InspectGlyph=line(obj.Source,nan,nan,'Color',[.94 .95 .88],'LineWidth',2.6, ...
    'PickableParts','none','HitTest','off');
   obj.InspectClock=tic;
   obj.Details.Text='正在鉴定物品…';
   obj.InspectTimer=timer('ExecutionMode','fixedSpacing','Period',.04, ...
    'TimerFcn',@(~,~)obj.inspectTick());start(obj.InspectTimer);
  end
  function inspectTick(obj)
   if ~isgraphics(obj.Parent) || ~strcmp(obj.Parent.Visible,'on') || obj.Site~=obj.InspectSite || obj.CaseView
    obj.stopInspect();return
   end
   elapsed=toc(obj.InspectClock);
   center=obj.InspectAnchor;
   if obj.InspectFlash
    if elapsed>.44 || ~isgraphics(obj.InspectGlyph)
     obj.stopInspect();return
    end
    angle=(0:7)*pi/4;inner=.14+elapsed*.62;outer=inner+.22;
    x=[inner*cos(angle);outer*cos(angle);nan(1,8)];
    y=[inner*sin(angle);outer*sin(angle);nan(1,8)];
    set(obj.InspectGlyph,'XData',center(1)+x(:),'YData',center(2)+y(:), ...
     'Color',obj.InspectColor*(1-.63*elapsed/.44));
   elseif elapsed>=obj.InspectDuration
    obj.Loot.identify(obj.Site,obj.InspectRow);
    item=obj.Loot.Catalog(obj.Loot.Contents{obj.Site}(obj.InspectRow,1));
    obj.InspectRow=0;
    obj.OnRefresh();
    obj.Message.Text=sprintf('已鉴定 · %s   $%d',item.Name,item.Value);
    obj.InspectGlyph=line(obj.Source,nan,nan,'Color',obj.InspectColor,'LineWidth',3, ...
     'PickableParts','none','HitTest','off');
    obj.InspectClock=tic;obj.InspectFlash=true;
   else
    angle=linspace(0,2*pi,30);heading=2*pi*1.65*elapsed;
    x=[.18*cos(angle) nan [.18 .38]*cos(heading)];
    y=[.18*sin(angle) nan [.18 .38]*sin(heading)];
    set(obj.InspectGlyph,'XData',center(1)+x,'YData',center(2)+y);
   end
  end
  function stopInspect(obj)
   if ~isempty(obj.InspectTimer) && isvalid(obj.InspectTimer)
    stop(obj.InspectTimer);delete(obj.InspectTimer);
   end
   if ~isempty(obj.InspectGlyph) && isgraphics(obj.InspectGlyph),delete(obj.InspectGlyph);end
   obj.InspectTimer=[];obj.InspectGlyph=[];obj.InspectRow=0;
  end
  function begin(obj,isBag,row)
   if obj.InspectRow>0,return;end
   obj.FromBag=isBag;obj.Selected=row;[items,positions]=obj.current();
   if row>size(items,1),return;end
   obj.Rotation=positions(row,3);obj.Dragging=true;obj.Moved=false;obj.StartPoint=obj.Figure.CurrentPoint;
   ax=obj.Source;if isBag,ax=obj.Bag;end
   point=ax.CurrentPoint;obj.Offset=max([0 0],floor(point(1,1:2))-(positions(row,1:2)-1));
   obj.highlight();
   item=obj.Loot.Catalog(items(row,1));dim=fps.Grid.footprint(items(row,1),obj.Rotation);
   obj.Details.Text=sprintf('%s  ×%d\n%d×%d 格  |  $%d  |  %.2f kg\nF 快速转移 · R 旋转 · 拖动到目标网格', ...
    item.Name,items(row,2),dim(1),dim(2),item.Value,item.Weight);
   if strcmp(obj.Figure.SelectionType,'open'),obj.Dragging=false;obj.quick();end
  end
  function [items,positions]=current(obj)
   if obj.FromBag,items=obj.Loot.Inventory;positions=obj.Loot.GridPositions;
   elseif obj.CaseView,items=obj.Loot.SafeInventory;positions=obj.Loot.SafePositions;
   elseif obj.Site>0,items=obj.Loot.Contents{obj.Site};positions=obj.Loot.SourcePositions{obj.Site};
   else,items=zeros(0,2);positions=zeros(0,3);end
  end
  function motion(obj)
   if ~obj.Dragging
    [row,isBag]=obj.pointerItem();
    if row>0
     items=obj.destination(isBag);item=obj.Loot.Catalog(items(row,1));
     message=sprintf('%s    价值 $%d',item.Name,item.Value);
     if ~strcmp(obj.Details.Text,message),obj.Details.Text=message;end
    end
    return
   end
   if obj.Selected==0,return;end
   if norm(obj.Figure.CurrentPoint-obj.StartPoint)>4,obj.Moved=true;end
   if ~obj.Moved,return;end
   [ax,isBag,p]=obj.target();if isempty(ax),return;end
   [items,~]=obj.current();if obj.Selected>size(items,1),return;end
   id=items(obj.Selected,1);[target,positions,cols,rows]=obj.destination(isBag);
   ignore=0;if isBag==obj.FromBag,ignore=obj.Selected;end
   yes=fps.Grid.fits(target(:,1),positions,cols,rows,id,p,ignore);
   if yes && isBag && ~isempty(obj.Loot.BagMask),yes=fps.RaidGear.fits(obj.Loot.BagMask,id,p);end
   dim=fps.Grid.footprint(id,p(3));
   if isempty(obj.Ghost) || ~isgraphics(obj.Ghost),obj.Ghost=patch('Parent',ax,'XData',nan,'YData',nan,'FaceAlpha',.25,'HitTest','off','PickableParts','none');end
   obj.Ghost.Parent=ax;obj.Ghost.XData=p(1)-1+[0 dim(1) dim(1) 0];obj.Ghost.YData=p(2)-1+[0 0 dim(2) dim(2)];
   color=[.9 .25 .22];if yes,color=[.28 .9 .58];end
   obj.Ghost.FaceColor=color;obj.Ghost.EdgeColor=color;obj.Ghost.Visible='on';
  end
  function finish(obj)
   if ~obj.Dragging,return;end
   moved=obj.Moved;obj.Dragging=false;
   if ~isempty(obj.Ghost) && isgraphics(obj.Ghost),delete(obj.Ghost);end;obj.Ghost=[];
   if moved,[ax,isBag,p]=obj.target();if ~isempty(ax),obj.place(isBag,p);end;end
  end
  function [ax,isBag,p]=target(obj)
   ax=[];isBag=false;p=[];
   for k=1:2
    if k==2 && (~obj.CaseView && obj.Site==0 || obj.CaseView && obj.Loot.SafeSlots==0),continue;end
    test=obj.Source;if k==1,test=obj.Bag;end
    point=test.CurrentPoint;xy=point(1,1:2);
    if all(xy>=0) && xy(1)<test.XLim(2) && xy(2)<test.YLim(2)
     ax=test;isBag=k==1;p=[floor(xy)+1-obj.Offset obj.Rotation];return
    end
   end
  end
  function [items,positions,cols,rows]=destination(obj,isBag)
   if isBag,items=obj.Loot.Inventory;positions=obj.Loot.GridPositions;cols=obj.Loot.GridCols;rows=obj.Loot.GridRows;
   elseif obj.CaseView,items=obj.Loot.SafeInventory;positions=obj.Loot.SafePositions;dims=fps.RaidGear.caseSize(obj.Loot.SafeSlots);cols=dims(1);rows=dims(2);
   elseif obj.Site>0,items=obj.Loot.Contents{obj.Site};positions=obj.Loot.SourcePositions{obj.Site};cols=6;rows=obj.Loot.SourceRows(obj.Site);
   else,items=zeros(0,2);positions=zeros(0,3);cols=0;rows=0;end
  end
  function placeAt(obj,ax)
   if obj.Selected==0,return;end
   xy=ax.CurrentPoint;obj.place(ax==obj.Bag,[floor(xy(1,1:2))+1 obj.Rotation]);
  end
  function place(obj,isBag,p)
   if obj.InspectRow>0,return;end
   if obj.Selected==0 || (~isBag && obj.Site==0 && ~obj.CaseView),return;end
   if obj.CaseView && (obj.FromBag~=isBag || ~isBag)
    [~,message]=obj.Loot.placeSafe(obj.Selected,obj.FromBag,isBag,p);
    obj.Message.Text=message;obj.OnRefresh();return
   end
   selected=obj.Selected;from=obj.FromBag;same=isBag==from;
   if isBag==obj.FromBag
    yes=obj.Loot.moveGrid(isBag,obj.Site,obj.Selected,p);message='已移动物品';if ~yes,message='目标越界或重叠，物品保留原位';end
   elseif isBag,[~,message]=obj.Loot.take(obj.Site,obj.Selected,p);
   else,message=obj.Loot.putBack(obj.Site,obj.Selected,p);end
   obj.Message.Text=message;obj.OnRefresh();
   if same
    obj.Selected=selected;obj.FromBag=from;[~,positions]=obj.current();obj.Rotation=positions(selected,3);
   end
  end
  function quick(obj)
   if obj.InspectRow>0,return;end
   if obj.Selected==0,return;end
   if obj.CaseView
    [~,message]=obj.Loot.transferSafe(obj.Selected,obj.FromBag);
    obj.Message.Text=message;obj.OnRefresh();return
   end
   if obj.Site==0,return;end
   if obj.FromBag,message=obj.Loot.putBack(obj.Site,obj.Selected);
   else,[~,message]=obj.Loot.take(obj.Site,obj.Selected);end
   obj.Message.Text=message;obj.OnRefresh();
  end
  function rotate(obj)
   if obj.Selected==0,return;end
   obj.Rotation=1-obj.Rotation;obj.Offset=[0 0];
   if obj.Dragging,obj.Moved=true;obj.motion();
   else
    [~,positions]=obj.current();obj.place(obj.FromBag,[positions(obj.Selected,1:2) obj.Rotation]);
   end
  end
  function takeAll(obj)
   if obj.InspectRow>0,return;end
   if obj.Site==0 || obj.CaseView,return;end
   [~,message]=obj.Loot.takeAll(obj.Site,true);obj.Message.Text=message;obj.OnRefresh();
  end
  function use(obj),if obj.FromBag && obj.Selected>0,obj.OnUse(obj.Selected);end;end
  function discard(obj)
   if obj.FromBag && obj.Selected>0,obj.Loot.drop(obj.Selected);obj.OnRefresh();obj.Message.Text='已丢弃所选物品';end
  end
  function key(obj,key)
   if ~obj.Dragging,obj.hover();end
   if strcmp(key,'r'),obj.rotate();elseif strcmp(key,'f'),obj.quick();end
  end
  function toggleCase(obj)
   if obj.Site==0 || obj.Loot.SafeSlots==0,return;end
   obj.stopInspect();
   obj.CaseView=~obj.CaseView;obj.OnRefresh();
  end
  function hover(obj)
   [row,isBag]=obj.pointerItem();
   if row==0,return;end
   obj.Selected=row;obj.FromBag=isBag;
   [~,positions]=obj.current();obj.Rotation=positions(row,3);obj.highlight();
  end
  function [row,isBag]=pointerItem(obj)
   row=0;
   for isBag=[true false]
    if ~isBag && obj.Site==0 && ~obj.CaseView,continue;end
    ax=obj.Source;if isBag,ax=obj.Bag;end
    xy=ax.CurrentPoint;xy=xy(1,1:2);
    [items,positions,~,~]=obj.destination(isBag);
    for k=1:size(items,1)
     p=positions(k,:);dim=fps.Grid.footprint(items(k,1),p(3));
     if all(xy>=p(1:2)-1) && all(xy<p(1:2)-1+dim)
      if ~isBag && ~obj.CaseView && obj.Loot.isConcealed(obj.Site,k),return;end
      row=k;return
     end
    end
   end
  end
  function highlight(obj)
   if ~isempty(obj.Outline) && isgraphics(obj.Outline),delete(obj.Outline);end
   [items,positions]=obj.current();p=positions(obj.Selected,:);dim=fps.Grid.footprint(items(obj.Selected,1),p(3));
   ax=obj.Source;if obj.FromBag,ax=obj.Bag;end
   obj.Outline=patch('Parent',ax,'XData',p(1)-1+[.025 dim(1)-.025 dim(1)-.025 .025], ...
    'YData',p(2)-1+[.025 .025 dim(2)-.025 dim(2)-.025],'FaceColor','none','EdgeColor',[1 .9 .57], ...
    'LineWidth',1.7,'HitTest','off','PickableParts','none');
  end
 end
end
