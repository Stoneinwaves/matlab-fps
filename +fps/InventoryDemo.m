classdef InventoryDemo < handle
    % An isolated inventory workshop. It owns its session and no player save.
    properties (SetAccess=private)
        Panel
        View
        Loot
        Site = 0
    end
    properties (Access=private)
        Session
        Weapon
        SearchButton
        SampleSite
    end
    methods
        function obj=InventoryDemo(parent,root,nav,spawn,back)
            obj.Session=fps.Session('practice');
            definitions=fps.weaponCatalog();
            obj.Weapon=fps.Weapon(definitions(2));
            obj.Loot=fps.LootRun(nav,spawn,42,false,true);
            obj.Loot.enableGrid();
            score=zeros(size(obj.Loot.Contents));
            for k=1:numel(score)
                ids=obj.Loot.Contents{k}(:,1);
                sizes=arrayfun(@(id)prod(fps.Grid.footprint(id)),ids);
                score(k)=3*numel(unique(sizes))+numel(ids);
            end
            [~,obj.SampleSite]=max(score);
            atlas=imread(fullfile(root,'fps_loot_atlas.png'));
            rows=round(linspace(0,size(atlas,1),11));
            cols=round(linspace(0,size(atlas,2),11));
            icons=cell(1,100);
            for id=1:100
                r=floor((id-1)/10)+1;
                c=mod(id-1,10)+1;
                icons{id}=atlas(rows(r)+1:rows(r+1),cols(c)+1:cols(c+1),1:3);
            end
            obj.Panel=fps.designControl(parent,'InventoryDemoPanel',@uipanel,'Visible','off','BackgroundColor',[.05 .067 .08], ...
                'Position',[20 17 1000 610],'AutoResizeChildren','off');
            callbacks=struct('Refresh',@()obj.refresh(),'Use',@(row)obj.use(row),'Close',back);
            obj.View=fps.LootUI(obj.Panel,icons,callbacks,'DemoLoot');
            fps.designControl(obj.Panel,'InventoryDemoTitle',@uilabel,'Text','背包实验','Position',[22 574 165 23], ...
                'FontWeight','bold','FontColor',[.54 .86 .80]);
            % Replace the generic workshop header without touching drag callbacks.
            old=findobj(obj.Panel,'Text','FIELD EQUIPMENT  /  搜索与收纳');
            old.Visible='off';
            old=findobj(obj.Panel,'Text','返回行动 [Tab/Esc]');
            if ~isempty(old),old.Text='返回商店 [Tab/Esc]';end
            obj.SearchButton=fps.designControl(obj.Panel,'InventoryDemoSearch',@uibutton,'Text','搜索样本容器','Position',[773 541 181 32], ...
                'BackgroundColor',[.14 .38 .40],'FontColor',[.9 .97 .96], ...
                'ButtonPushedFcn',@(~,~)obj.search());
            obj.refresh();
        end
        function layout(obj,bounds)
            obj.Panel.Position=[max(0,(bounds(1)-1000)/2) max(0,(bounds(2)-610)/2) 1000 610];
        end
        function refresh(obj)
            obj.View.refresh(obj.Loot,obj.Session,obj.Weapon,obj.Site);
            obj.View.Title.Text='随身装备与物资整理';
            if obj.Site==0
                obj.View.Message.Text='先搜索右侧样本容器，再拖入中间背包。F 快速转移，R 旋转。';
            end
        end
        function search(obj)
            obj.Site=obj.SampleSite;
            obj.Loot.reveal(obj.Site);
            obj.SearchButton.Text=obj.Loot.Types{obj.Site};
            obj.SearchButton.Enable='off';
            obj.refresh();
            obj.View.Message.Text='选择或拖动一个物品。绿色预览可放，红色表示越界或重叠。';
        end
    end
    methods (Access=private)
        function use(obj,row)
            if row<1 || row>size(obj.Loot.Inventory,1),return;end
            item=obj.Loot.Catalog(obj.Loot.Inventory(row,1));
            switch item.Effect
                case 'heal'
                    if obj.Session.Health>=100,obj.View.Message.Text='实验人物的生命值已满。';return;end
                    obj.Session.heal(item.Power);
                case 'armor'
                    if obj.Session.Armor>=100,obj.View.Message.Text='实验人物的护甲已满。';return;end
                    obj.Session.repairArmor(item.Power);
                otherwise
                    obj.View.Message.Text='这个物品可收纳和转移。';
                    return
            end
            obj.Loot.remove(row);
            obj.refresh();
            obj.View.Message.Text=['已使用 ' item.Name];
        end
    end
end
