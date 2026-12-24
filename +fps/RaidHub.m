classdef RaidHub < handle
    properties
        Panel
        Body
        Figure
        Profile
        Catalog
        Icons
        Portrait
        PortraitGear=[]
        Grids
        Head
        Wallet
        State
        BagMenu
        BagButton
        ArmorMenu
        CaseButton
        CaseTitle
        CarryButton
        StashPage
        Prev
        Next
        BuyPage
        Mode
        Action
        Warehouse
        Contact
        Collection
        SellZone
        Back
        Page = 1
        View = 'warehouse'
        ShowCarry = false
        Drag = []
    end
    methods
        function obj=RaidHub(fig,profile,icons,enter,back)
            obj.Figure=fig;obj.Profile=profile;obj.Catalog=fps.lootCatalog(true);obj.Icons=icons;
            obj.Panel=fps.designControl(fig,'RaidHubPanel',@uipanel,'Units','normalized','Position',[0 0 1 1],'BorderType','none', ...
                'BackgroundColor',[.038 .055 .066],'Visible','off','AutoResizeChildren','off');
            obj.Body=fps.designControl(obj.Panel,'RaidHubBody',@uipanel,'BorderType','none','BackgroundColor',[.05 .073 .084], ...
                'AutoResizeChildren','off');
            obj.Head=obj.label('RaidHubHead','个人据点',26);
            obj.Wallet=obj.label('RaidHubWallet','',18);obj.Wallet.HorizontalAlignment='right';
            obj.State=obj.label('RaidHubState','',12);
            obj.Warehouse=obj.button('RaidHubWarehouse','仓库',@()obj.showView('warehouse'));
            obj.Contact=obj.button('RaidHubContact','联络人',@()obj.showView('shop'));
            obj.Collection=obj.button('RaidHubCollection','陈列架',@()obj.showView('collection'));
            obj.Back=obj.button('RaidHubBack','主菜单',back);
            obj.BagMenu=fps.designControl(obj.Body,'RaidHubBagMenu',@uidropdown,'Items',fps.RaidGear.bagNames(),'ItemsData',0:3, ...
                'FontSize',12,'ValueChangedFcn',@(~,~)obj.updateBagButton());
            obj.BagButton=obj.button('RaidHubBagButton','选择',@()obj.pickBag());
            obj.ArmorMenu=fps.designControl(obj.Body,'RaidHubArmorMenu',@uidropdown,'Items',{'购置护甲','I  $650','II  $2500','III  $7500'}, ...
                'ItemsData',0:3,'ValueChangedFcn',@(~,~)obj.pickArmor());
            obj.CaseButton=obj.button('RaidHubCaseButton','',@()obj.upgradeCase());
            obj.CaseTitle=obj.label('RaidHubCaseTitle','',12);
            obj.CarryButton=obj.button('RaidHubCarryButton','上局物资',@()obj.toggleCarry());
            obj.StashPage=obj.label('RaidHubStashPage','',12);
            obj.Prev=obj.button('RaidHubPrev','<',@()obj.turn(-1));obj.Next=obj.button('RaidHubNext','>',@()obj.turn(1));
            obj.BuyPage=obj.button('RaidHubBuyPage','+ 页  $8000',@()obj.buyPage());
            obj.Mode=fps.designControl(obj.Body,'RaidHubMode',@uidropdown,'Items',{'普通模式','封锁区模式','强化封锁区模式'},'ItemsData',1:3);
            obj.Action=obj.button('RaidHubAction','进入战局',@()enter(obj.Mode.Value));
            obj.Action.BackgroundColor=[.91 .76 .52];obj.Action.FontColor=[.11 .14 .15];
            obj.SellZone=obj.label('RaidHubSellZone','拖到这里出售',16);
            obj.SellZone.BackgroundColor=[.19 .27 .25];obj.SellZone.HorizontalAlignment='center';
            obj.Portrait=fps.designControl(obj.Body,'RaidHubPortrait',@uiimage,'ScaleMethod','fit','ImageSource',fps.CTPortrait.frame(0,0));
            for name={'Bag','Case','Warehouse','Shop','Collection'}
                ax=fps.designControl(obj.Body,['RaidHub' name{1} 'Axes'],@uiaxes,'Color','none','PositionConstraint','innerposition', ...
                    'YDir','reverse','DataAspectRatio',[1 1 1]);
                axis(ax,'off');disableDefaultInteractivity(ax);ax.Toolbar.Visible='off';hold(ax,'on');
                obj.Grids.(name{1})=ax;
            end
        end
        function control=button(obj,name,title,callback)
            control=fps.designControl(obj.Body,name,@uibutton,'Text',title,'BackgroundColor',[.16 .22 .23], ...
                'FontColor',[.91 .94 .90],'FontSize',12,'ButtonPushedFcn',@(~,~)callback());
        end
        function control=label(obj,name,title,font)
            control=fps.designControl(obj.Body,name,@uilabel,'Text',title,'FontSize',font,'FontColor',[.92 .92 .85]);
        end
        function show(obj,note)
            obj.Panel.Visible='on';obj.BagMenu.Value=obj.Profile.Data.SelectedBag;
            obj.ShowCarry=~isempty(obj.Profile.Data.Carry);
            obj.State.Text=note;
            obj.Figure.WindowButtonMotionFcn=@(~,~)obj.movePointer();
            obj.Figure.WindowButtonUpFcn=@(~,~)obj.releasePointer();
            obj.refresh();
        end
        function showView(obj,view)
            obj.View=view;obj.Drag=[];obj.refresh();
        end
        function toggleCarry(obj)
            obj.ShowCarry=~obj.ShowCarry;obj.Drag=[];obj.refresh();
        end
        function layout(obj)
            if strcmp(obj.Panel.Visible,'off'),return;end
            window=obj.Figure.Position(3:4);
            canvas=min(window,[940 575]);w=canvas(1);h=canvas(2);
            obj.Body.Position=[floor((window-canvas)/2)+1 canvas];
            x=20;top=h-51;y=top-42;left=round(.18*w);right=floor(.48*w);
            gridTop=y-44;
            obj.Head.Position=[x top 280 40];obj.Wallet.Position=[w-220 top 194 40];
            set(obj.Warehouse,'Position',[right y 86 32]);set(obj.Contact,'Position',[right+90 y 86 32]);
            set(obj.Collection,'Position',[right+180 y 86 32]);
            set(obj.BagMenu,'Position',[x y max(150,left+44) 32]);
            set(obj.BagButton,'Position',[left+78 y 90 32]);
            set(obj.ArmorMenu,'Position',[x y-38 135 30]);
            set(obj.CarryButton,'Position',[x y-76 135 28]);
            set(obj.Portrait,'Position',[x 148 max(100,left-50) max(146,y-242)]);
            obj.State.Position=[x 55 w-52 27];obj.Back.Position=[x 14 110 35];
            obj.Mode.Position=[w-358 14 167 35];obj.Action.Position=[w-180 14 154 35];
            set(obj.CaseButton,'Position',[x 88 max(156,left+11) 30]);
            obj.CaseTitle.Position=[x 118 max(156,left+11) 24];
            bag=obj.bagMask();
            columns=find(any(bag,1),1,'last');rows=find(any(bag,2),1,'last');
            if isempty(rows),rows=3;columns=3;end
            available=y-105;
            shop=strcmp(obj.View,'shop');collection=strcmp(obj.View,'collection');
            cellBag=min([36 floor((right-left-40)/max(6,columns+3)) floor(available/(rows+2+8*shop))]);
            cellBag=max(12,cellBag);
            bagX=left+8;bagY=gridTop-rows*cellBag;
            obj.placeGrid('Bag',bagX,bagY,columns,rows,cellBag,true);
            dims=fps.RaidGear.caseSize(obj.caseSlotsForDisplay());
            obj.placeGrid('Case',bagX+(columns+0.45)*cellBag,gridTop-dims(2)*cellBag, ...
                dims(1),dims(2),cellBag,all(dims>0));
            rightWidth=w-right-26;
            if shop
                cellStash=max(11,min([33 floor((right-bagX-20)/8) floor((bagY-130)/6)]));
                stashX=bagX;stashY=bagY-38-6*cellStash;
                cellShop=max(14,min(57,floor(rightWidth/6)));
                shopY=max(110,gridTop-6*cellShop);
                obj.placeGrid('Shop',right,shopY,6,6,cellShop,true);
            else
                stashX=right;
                cellStash=max(16,min([49 floor(rightWidth/8) floor((gridTop-108)/6)]));
                stashY=gridTop-6*cellStash;
                obj.placeGrid('Shop',right,112,6,6,30,false);
            end
            stashY=max(83,stashY);
            obj.placeGrid('Warehouse',stashX,stashY,8,6,cellStash,~collection);
            cellCollection=max(14,min([57 floor(rightWidth/6) floor((y-134)/8)]));
            obj.placeGrid('Collection',right,104,6,8,cellCollection,collection);
            obj.SellZone.Position=[right 72 rightWidth 32];
            obj.SellZone.Visible=matlab.lang.OnOffSwitchState(shop);
            row=stashY+6*cellStash+3;
            obj.StashPage.Position=[stashX row 84 26];
            obj.Prev.Position=[stashX+87 row 28 26];obj.Next.Position=[stashX+118 row 28 26];
            obj.BuyPage.Position=[stashX+150 row 100 26];
            set([obj.StashPage obj.Prev obj.Next obj.BuyPage],'Visible',matlab.lang.OnOffSwitchState(~collection));
        end
        function placeGrid(obj,name,x,y,cols,rows,cellSize,visible)
            ax=obj.Grids.(name);
            ax.InnerPosition=[x y max(1,cols)*cellSize max(1,rows)*cellSize];
            ax.XLim=[0 max(1,cols)];ax.YLim=[0 max(1,rows)];
            ax.Visible='off';
            if ~visible,set(ax.Children,'Visible','off');end
            ax.UserData=logical(visible);
        end
        function refresh(obj)
            obj.layout();
            d=obj.Profile.Data;
            armor=d.RaidArmor;
            if isstruct(d.RaidGear),armor=max(armor,d.RaidGear.Armor);end
            gear=[d.SelectedBag armor];
            if ~isequal(gear,obj.PortraitGear)
                obj.Portrait.ImageSource=fps.CTPortrait.frame(gear(1),gear(2));
                obj.PortraitGear=gear;
            end
            obj.Wallet.Text=sprintf('$%d',d.Wallet);
            counts=[0 2 4 6 9];names=fps.RaidGear.caseNames();prices=fps.RaidGear.casePrices();
            i=find(counts==d.CaseSlots);
            obj.CaseTitle.Text=names{i};obj.CaseButton.Tooltip=names{i};
            if i<numel(counts)
                obj.CaseButton.Text=sprintf('升级安全箱 $%d',prices(i+1));
                if i==1,obj.CaseButton.Text=sprintf('购买安全箱 $%d',prices(i+1));end
                obj.CaseButton.Tooltip=[names{i} ' → ' names{i+1}];
                obj.CaseButton.Enable='on';
            else
                obj.CaseButton.Text=names{i};obj.CaseButton.Enable='off';
            end
            obj.CarryButton.Enable=matlab.lang.OnOffSwitchState(~isempty(d.Carry));
            obj.CarryButton.Text='上局物资';
            if obj.ShowCarry,obj.CarryButton.Text='返回行动背包';end
            obj.StashPage.Text=sprintf('仓库 %d/%d',obj.Page,d.Pages);
            obj.refreshBagNames();
            obj.updateBagButton();
            bagMask=obj.bagMask();dims=fps.RaidGear.caseSize(obj.caseSlotsForDisplay());
            [records,bagRows,caseRows]=obj.bagRecords();
            from='Stage';if obj.ShowCarry,from='Carry';end
            obj.paint('Bag',bagMask,records(bagRows,:),bagRows,from);
            caseItems=records(caseRows,:);
            if obj.ShowCarry && ~isempty(caseItems),caseItems(:,4)=caseItems(:,4)-14;end
            obj.paint('Case',ones(dims(2),dims(1)),caseItems,caseRows,from);
            warehouseRows=find(d.Stash(:,2)==obj.Page);
            obj.paint('Warehouse',ones(6,8),d.Stash(warehouseRows,:),warehouseRows,'Stash');
            ids=[87;88;93;94];positions=[1 1 0;3 1 0;1 4 0;3 4 0];
            obj.paint('Shop',ones(6,6),[ids ones(4,1) positions],ids,'Shop');
            ids=d.DisplayIds(:);positions=[1+mod((0:numel(ids)-1)',6) 1+floor((0:numel(ids)-1)'/6) zeros(numel(ids),1)];
            visible=positions(:,2)<=8;
            obj.paint('Collection',ones(8,6),[ids(visible) ones(nnz(visible),1) positions(visible,:)], ...
                find(visible),'Collection');
        end
        function mask=bagMask(obj)
            d=obj.Profile.Data;
            if obj.ShowCarry && d.CarryBag<0,mask=ones(7,6);
            elseif obj.ShowCarry,mask=fps.RaidGear.bag(d.CarryBag);
            else,mask=fps.RaidGear.bag(d.SelectedBag);end
        end
        function slots=caseSlotsForDisplay(obj)
            d=obj.Profile.Data;
            slots=d.CaseSlots;
            if obj.ShowCarry,slots=d.CarrySafe;if d.CarryBag<0,slots=0;end;end
        end
        function [records,bag,secure]=bagRecords(obj)
            data=obj.Profile.Data;
            if obj.ShowCarry
                records=data.Carry;bag=find(records(:,4)<=14);secure=find(records(:,4)>14);
            else
                records=data.Stage;bag=find(records(:,2)==1);secure=find(records(:,2)==2);
            end
        end
        function paint(obj,name,mask,items,sourceRows,source)
            ax=obj.Grids.(name);cla(ax);hold(ax,'on');ax.YDir='reverse';
            if ~ax.UserData,return;end
            [rows,cols]=find(mask>0);
            if ~isempty(rows)
                x=cols'-1;y=rows'-1;
                patch(ax,[x;x+1;x+1;x],[y;y;y+1;y+1],[.070 .100 .113], ...
                    'EdgeColor',[.24 .30 .31],'LineWidth',.5,'HitTest','off','PickableParts','none');
            end
            palette=[.48 .56 .60;.25 .64 .42;.26 .49 .76;.59 .36 .76;.80 .62 .24;.85 .30 .30];
            for i=1:size(items,1)
                id=items(i,1);item=obj.Catalog(id);p=items(i,3:5);
                dim=fps.Grid.footprint(id,p(3));
                if strcmp(source,'Collection'),dim=[1 1];end
                x=p(1)-1;y=p(2)-1;
                c=palette(item.Tier,:);row=sourceRows(i);thumb=obj.Icons{id};
                if p(3),thumb=rot90(thumb,-1);end
                cb=@(~,~)obj.grab(source,row,id,p(3),name);
                patch(ax,x+[.03 dim(1)-.03 dim(1)-.03 .03],y+[.03 .03 dim(2)-.03 dim(2)-.03], ...
                    .22*c+[.07 .08 .09],'EdgeColor',c,'ButtonDownFcn',cb);
                side=max(.5,min(dim)-.24);cx=x+dim(1)/2;cy=y+dim(2)/2;
                image(ax,'XData',cx+[-.5 .5]*side,'YData',cy+[-.5 .5]*side,'CData',thumb,'ButtonDownFcn',cb);
                if strcmp(source,'Shop')
                    text(ax,cx,y+dim(2)-.07,sprintf('$%d',item.Value),'Color',[1 .95 .79], ...
                        'FontSize',10,'HorizontalAlignment','center','VerticalAlignment','bottom','ButtonDownFcn',cb);
                end
            end
        end
        function grab(obj,source,row,id,rotation,grid,point)
            if nargin<7,point=obj.Figure.CurrentPoint;end
            item=obj.Catalog(id);obj.State.Text=sprintf('%s   $%d',item.Name,item.Value);
            if strcmp(source,'Collection'),return;end
            obj.Drag=struct('From',source,'Row',row,'Id',id,'Rotation',rotation,'Start',point, ...
                'Grid',grid,'Overlay',[]);
        end
        function key(obj,key)
            if strcmp(key,'r') && ~isempty(obj.Drag)
                obj.Drag.Rotation=1-obj.Drag.Rotation;obj.movePointer();
            end
        end
        function movePointer(obj)
            if isempty(obj.Drag) || strcmp(obj.Panel.Visible,'off'),return;end
            if norm(obj.Figure.CurrentPoint-obj.Drag.Start)<4,return;end
            [target,page,p,name]=obj.target();
            if isempty(target) || strcmp(target,'Sell')
                if isgraphics(obj.Drag.Overlay),obj.Drag.Overlay.Visible='off';end
                return
            end
            ax=obj.Grids.(name);
            d=fps.Grid.footprint(obj.Drag.Id,p(3));
            h=obj.Drag.Overlay;
            if isempty(h) || ~isgraphics(h) || h.Parent~=ax
                if isgraphics(h),delete(h);end
                h=patch(ax,nan,nan,[.46 .87 .65],'FaceAlpha',.4,'EdgeColor',[.46 .87 .65], ...
                    'HitTest','off','PickableParts','none');obj.Drag.Overlay=h;
            end
            ok=obj.Profile.moveHubItem(obj.Drag.From,obj.Drag.Row,target,page,p,obj.Catalog,true);
            color=[.44 .87 .64];if ~ok,color=[.90 .37 .31];end
            set(h,'XData',p(1)-1+[0 d(1) d(1) 0],'YData',p(2)-1+[0 0 d(2) d(2)], ...
                'FaceColor',color,'EdgeColor',color,'Visible','on');
        end
        function releasePointer(obj,point)
            if isempty(obj.Drag),return;end
            if nargin<2,point=obj.Figure.CurrentPoint;end
            [target,page,p,~]=obj.target(point);
            if ~isempty(obj.Drag.Overlay) && isgraphics(obj.Drag.Overlay),delete(obj.Drag.Overlay);end
            dragged=norm(point-obj.Drag.Start)>=4;
            from=obj.Drag.From;row=obj.Drag.Row;obj.Drag=[];
            if ~dragged || isempty(target),return;end
            obj.transfer(from,row,target,page,p);
        end
        function [ok,note]=transfer(obj,source,row,target,page,p)
            [ok,note]=obj.Profile.moveHubItem(source,row,target,page,p,obj.Catalog);
            obj.State.Text=note;
            if isempty(obj.Profile.Data.Carry),obj.ShowCarry=false;end
            obj.refresh();
        end
        function [target,page,p,name]=target(obj,point)
            target='';page=1;p=[];name='';
            if isempty(obj.Drag),return;end
            if nargin<2,point=obj.Figure.CurrentPoint;end
            point=point-obj.Body.Position(1:2)+1;
            if strcmp(obj.SellZone.Visible,'on') && obj.contains(obj.SellZone.Position,point)
                target='Sell';return
            end
            for cellName={'Bag','Case','Warehouse'}
                name=cellName{1};ax=obj.Grids.(name);box=ax.InnerPosition;
                if ~ax.UserData || ~obj.contains(box,point),continue;end
                if strcmp(name,'Warehouse'),target='Stash';page=obj.Page;
                elseif obj.ShowCarry,return
                else,target='Stage';page=1+strcmp(name,'Case');end
                x=floor((point(1)-box(1))*ax.XLim(2)/box(3))+1;
                y=floor((box(2)+box(4)-point(2))*ax.YLim(2)/box(4))+1;
                p=[x y obj.Drag.Rotation];return
            end
        end
        function yes=contains(~,box,point)
            yes=all(point>=box(1:2)) && all(point<box(1:2)+box(3:4));
        end
        function refreshBagNames(obj)
            names=fps.RaidGear.bagNames();prices=fps.RaidGear.bagPrices();
            previous=obj.BagMenu.Value;
            owned=[true obj.Profile.Data.RaidBags>0];
            for index=find(owned)
                if index>1,names{index}=strrep(names{index},sprintf('  $%d',prices(index)),'');end
                names{index}=[names{index} ' · 已拥有'];
            end
            if ~isequal(obj.BagMenu.Items,names)
                obj.BagMenu.Items=names;obj.BagMenu.Value=previous;
            end
        end
        function updateBagButton(obj)
            t=obj.BagMenu.Value;d=obj.Profile.Data;
            obj.BagButton.Enable='on';obj.BagButton.Text='已拥有 · 装备';
            if t==d.SelectedBag,obj.BagButton.Text='已装备';obj.BagButton.Enable='off';
            elseif t>0 && d.RaidBags(t)==0,obj.BagButton.Text='购买';end
        end
        function pickBag(obj)
            [ok,note]=obj.Profile.selectRaidBag(obj.BagMenu.Value,true);
            obj.State.Text=note;
            if ok,obj.ShowCarry=false;end
            obj.refresh();
        end
        function pickArmor(obj)
            tier=obj.ArmorMenu.Value;if tier==0,return;end
            [~,note]=obj.Profile.buyHubArmor(tier);obj.State.Text=note;obj.ArmorMenu.Value=0;obj.refresh();
        end
        function upgradeCase(obj)
            sizes=[0 2 4 6 9];i=find(sizes==obj.Profile.Data.CaseSlots);
            if i<numel(sizes),[~,note]=obj.Profile.buyRaidStorage(sizes(i+1));obj.State.Text=note;end
            obj.refresh();
        end
        function turn(obj,delta)
            obj.Page=max(1,min(obj.Profile.Data.Pages,obj.Page+delta));obj.refresh();
        end
        function buyPage(obj)
            [ok,note]=obj.Profile.buyRaidStorage(0);obj.State.Text=note;
            if ok,obj.Page=obj.Profile.Data.Pages;end
            obj.refresh();
        end
    end
end
