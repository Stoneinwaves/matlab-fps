classdef InlineLoadoutPanel < handle
    properties (SetAccess=private)
        Panel
        Model
        Draft
        Tuning
    end
    properties (Access=private)
        Extras
        Apply
        Controls=gobjects(0)
        Positions=zeros(0,4)
        FontSizes=zeros(0,1)
        PreviewKey=[]
        Preview
        BaseStock
        BaseBody
        PartMeshes
        Armory=[]
        RaidInstall=[]
        WeaponIndex=2
        MagazineDraft=[1 1 1]
        LaserDraft=[1 1 1]
        SlotCount=5
        WeaponTitle
        PartsHeading
        PlanButton
        PresetButton
        ExtrasButton
        ArmoryPreviewKey=[]
        SlotButtons
        CellButtons
        Slot=0
        TuneSlider
        TuneLabel
        StatValues
        StatLabels
        Checkout
        Balance
        Note
        LabAxes
        TrialA
        TrialB
        Distance
        Shots
        Seed
        Stance
        LabNote
        RecordTrial=[]
        ShowResults=[]
        PlanPanel=[]
        Plans
        Code
        Name
    end
    properties (Constant,Access=private)
        Labels={'握把','枪托','枪口','瞄具','镭射','弹匣'}
        Canvas=[1040 640]
        Ink=[23 36 48]/255
        Surface=[42 60 75]/255
        Paper=[226 232 235]/255
        TextColor=[238 243 246]/255
        Accent=[235 190 119]/255
    end
    methods
        function setRaidInstall(obj,callback)
            if isempty(callback) && isempty(obj.RaidInstall),return;end
            obj.RaidInstall=callback;
            obj.Draft=[obj.Model.Equipped obj.Extras.Choices];
            obj.Tuning=obj.Extras.Tuning;obj.Tuning(1)=obj.Model.InstalledPosition;
            obj.MagazineDraft=obj.Armory.Magazine;obj.LaserDraft=obj.Armory.Laser;
            obj.closeCards();
        end
        function obj=InlineLoadoutPanel(parent,mesh,back,model,extras,apply,recordTrial,showResults,ui,armory)
            obj.Model=model;obj.Extras=extras;obj.Apply=apply;
            if nargin>=8,obj.RecordTrial=recordTrial;obj.ShowResults=showResults;end
            obj.Draft=[model.Equipped extras.Choices];
            obj.Tuning=extras.Tuning;obj.Tuning(1)=model.InstalledPosition;
            if nargin>=10
                obj.Armory=armory;obj.SlotCount=6;
                obj.MagazineDraft=armory.Magazine;obj.LaserDraft=armory.Laser;
            end
            if nargin<9
                ui=struct('UIFigure',parent);
                ui.WorkbenchPanel=uipanel(parent,'Visible','off','AutoResizeChildren','off');
                ui.WorkbenchPreviewAxes=uiaxes(ui.WorkbenchPanel);
                ui.WorkbenchTrialAxes=uiaxes(ui.WorkbenchPanel);
                ui.WorkbenchBackButton=uibutton(ui.WorkbenchPanel,'Text','返回');
                ui.WorkbenchRunButton=uibutton(ui.WorkbenchPanel,'Text','运行 A/B');
                ui.WorkbenchTuneSlider=uislider(ui.WorkbenchPanel);
                ui.WorkbenchInstallButton=uibutton(ui.WorkbenchPanel);
                ui.WorkbenchDistance=uispinner(ui.WorkbenchPanel);
                ui.WorkbenchShots=uidropdown(ui.WorkbenchPanel);
                ui.WorkbenchSeed=uispinner(ui.WorkbenchPanel);
                ui.WorkbenchStance=uidropdown(ui.WorkbenchPanel);
            end
            obj.Panel=ui.WorkbenchPanel;
            set(obj.Panel,'BackgroundColor',obj.Ink,'Title','','BorderType','none');
            obj.WeaponTitle=obj.label(obj.Panel,'WorkbenchWeaponTitle','军械库',26);
            obj.WeaponTitle.FontWeight='bold';
            obj.place(obj.WeaponTitle,[24 576 144 44]);
            if ~isempty(obj.Armory)
                selector=ui.WorkbenchWeapon;
                selector.ValueChangedFcn=@(control,~)obj.selectWeapon(control.Value);
                obj.place(selector,[184 580 176 40]);
            end
            obj.PresetButton=fps.designControl(obj.Panel,'WorkbenchPreset',@uibutton,'Text','推荐方案','ButtonPushedFcn',@(~,~)obj.steady());
            obj.PlanButton=fps.designControl(obj.Panel,'WorkbenchPlans',@uibutton,'Text','我的方案','ButtonPushedFcn',@(~,~)obj.openPlans());
            obj.place(obj.PresetButton,[640 580 120 40]);obj.place(obj.PlanButton,[768 580 120 40]);
            ui.WorkbenchBackButton.ButtonPushedFcn=@(~,~)back();
            obj.place(ui.WorkbenchBackButton,[896 580 120 40]);
            obj.Preview=ui.WorkbenchPreviewAxes;
            plate=fps.designControl(obj.Panel,'WorkbenchPreviewPlate',@uipanel,'BackgroundColor',[.73 .79 .83],'BorderType','none');
            obj.Preview.Parent=plate;
            obj.Preview.Position=[0 0 560 224];
            obj.place(plate,[24 336 560 224]);
            obj.buildPreview(mesh);
            obj.PartsHeading=obj.label(obj.Panel,'WorkbenchPartsHeading','配件',16);
            obj.PartsHeading.FontWeight='bold';
            obj.place(obj.PartsHeading,[24 307 560 24]);
            obj.SlotButtons=gobjects(1,obj.SlotCount);obj.CellButtons=gobjects(1,5);
            step=568/obj.SlotCount;
            for k=1:obj.SlotCount
                x=24+step*(k-1);
                obj.SlotButtons(k)=fps.designControl(obj.Panel,sprintf('WorkbenchSlot%d',k),@uibutton,'Text',obj.Labels{k},'Tag',sprintf('kit-slot-%d',k), ...
                    'FontSize',15,'ButtonPushedFcn',@(~,~)obj.openSlot(k));
                obj.place(obj.SlotButtons(k),[x 260 step-8 40]);
            end
            for k=1:5
                x=24+(568/5)*(k-1);
                obj.CellButtons(k)=fps.designControl(obj.Panel,sprintf('WorkbenchChoice%d',k),@uibutton,'Text','','Enable','off', ...
                    'Tag',sprintf('kit-choice-%d',k),'ButtonPushedFcn',@(~,~)obj.pick(k));
                obj.place(obj.CellButtons(k),[x 212 568/5-8 40]);
            end
            obj.TuneLabel=obj.label(obj.Panel,'WorkbenchTuneLabel','',14);obj.place(obj.TuneLabel,[24 186 560 20]);
            obj.TuneSlider=ui.WorkbenchTuneSlider;
            set(obj.TuneSlider,'Tag','kit-tune','Limits',[-1 1],'MajorTicks',[-1 0 1],'MinorTicks',[], ...
                'ValueChangingFcn',@(~,event)obj.setTuning(event.Value), ...
                'ValueChangedFcn',@(sl,~)obj.setTuning(sl.Value));
            obj.place(obj.TuneSlider,[32 180 544 3]);
            obj.buildStats();obj.buildLab(ui);
            obj.Balance=obj.label(obj.Panel,'WorkbenchBalance','',14);obj.place(obj.Balance,[24 36 560 24]);
            obj.ExtrasButton=fps.designControl(obj.Panel,'WorkbenchExtras',@uibutton,'Text','只装瞄具和镭射','Tag','kit-fit-extras','FontSize',14, ...
                'ButtonPushedFcn',@(~,~)obj.fitExtras());
            obj.place(obj.ExtrasButton,[616 24 176 40]);
            obj.Checkout=ui.WorkbenchInstallButton;
            set(obj.Checkout,'Tag','kit-confirm','FontSize',16,'ButtonPushedFcn',@(~,~)obj.buy());
            obj.place(obj.Checkout,[800 24 216 40]);
            set(obj.Checkout,'BackgroundColor',obj.Accent,'FontColor',obj.Ink,'FontWeight','bold');
            obj.Note=obj.label(obj.Panel,'WorkbenchNote','',12);obj.place(obj.Note,[24 12 560 24]);
            obj.buildPlans();
            if ~isempty(obj.Armory),obj.selectWeapon(2);else,obj.syncTune();obj.refresh();end
        end
        function layout(obj,bounds)
            position=[0 0 bounds];
            if ~isequal(obj.Panel.Position,position),obj.Panel.Position=position;end
            scale=min([bounds./obj.Canvas 1.18]);
            offset=max([0 0],(bounds-scale*obj.Canvas)/2);
            scaled=obj.Positions*scale+[offset 0 0];
            scaled(obj.Controls==obj.TuneSlider,4)=obj.TuneSlider.Position(4);
            set(obj.Controls,{'Position'},num2cell(round(scaled),2));
            hasFont=isfinite(obj.FontSizes);
            sizes=max(9,round(obj.FontSizes(hasFont)*min(1,scale)));
            set(obj.Controls(hasFont),{'FontSize'},num2cell(sizes));
            obj.Preview.InnerPosition=[5 5 max([1 1],obj.Preview.Parent.Position(3:4)-10)];
            if isscalar(obj.PlanPanel) && isgraphics(obj.PlanPanel) && strcmp(obj.PlanPanel.Visible,'on')
                obj.positionPlans();
            end
        end
        function closed=closePopup(obj)
            closed=true;
            if isgraphics(obj.PlanPanel) && strcmp(obj.PlanPanel.Visible,'on'),obj.PlanPanel.Visible='off';
            elseif obj.Slot>0,obj.closeCards();
            else,closed=false;end
        end
        function refreshBudget(obj)
            obj.refresh();
        end
    end
    methods (Access=private)
        function names=partNames(obj,slot)
            if slot==6
                caps=fps.Armory.capacities(obj.WeaponIndex);
                names=cellstr(compose('%d 发',caps));names{1}=['原装 / ' names{1}];
            elseif slot==5 && obj.WeaponIndex~=2
                names=fps.OpticSetup.names(slot);
            elseif slot<=3
                names={obj.Model.Parts{slot}.Name};
            else
                names=fps.OpticSetup.names(slot);
            end
        end
        function selectWeapon(obj,index)
            obj.WeaponIndex=index;obj.PreviewKey=[];
            guns=fps.weaponCatalog();
            obj.PartsHeading.Text=[guns(index).Name ' 配件'];
            active=matlab.lang.OnOffSwitchState(index==2);
            set(obj.SlotButtons(1:4),'Visible',active);
            set([obj.PresetButton obj.PlanButton obj.ExtrasButton],'Visible',active);
            set([obj.StatLabels obj.StatValues],'Visible',active);
            for slot=5:6
                position=obj.Controls==obj.SlotButtons(slot);
                if index==2,column=slot-1;else,column=slot-5;end
                obj.Positions(position,1)=24+(568/obj.SlotCount)*column;
            end
            obj.layout(obj.Panel.Position(3:4));
            shots=[5 10 20 30];shots=unique([shots(shots<=guns(index).Capacity) guns(index).Capacity]);
            set(obj.Shots,'Items',cellstr(string(shots)),'ItemsData',shots,'Value',10);
            set([obj.TrialA obj.TrialB],'XData',NaN,'YData',NaN);
            obj.LabNote.Text='运行一次实验后显示靶纸。';
            obj.closeCards();
        end
        function choice=selected(obj,slot)
            if slot==6,choice=obj.MagazineDraft(obj.WeaponIndex);
            elseif slot==5 && obj.WeaponIndex~=2,choice=obj.LaserDraft(obj.WeaponIndex);
            else,choice=obj.Draft(slot);end
        end
        function openSlot(obj,slot)
            if obj.Slot==slot,obj.closeCards();return;end
            obj.Slot=slot;
            obj.updateCards();obj.syncTune();obj.refresh();
        end
        function closeCards(obj)
            obj.Slot=0;
            set(obj.CellButtons,'Text','','Enable','off','Tooltip','','Visible','off');
            obj.syncTune();obj.refresh();
        end
        function updateCards(obj)
            if obj.Slot==0,return;end
            names=obj.partNames(obj.Slot);
            baseline=obj.scores(obj.Draft,obj.Tuning);
            for k=1:5
                if k>numel(names)
                    set(obj.CellButtons(k),'Text','','Enable','off','Tooltip','','Visible','off');
                    continue
                end
                set(obj.CellButtons(k),'Enable','on','Visible','on');
                obj.CellButtons(k).Text=names{k};
                selected=obj.selected(obj.Slot)==k;
                obj.markSelected(obj.CellButtons(k),selected);
                if obj.Slot==6 || obj.WeaponIndex~=2
                    obj.CellButtons(k).Tooltip=names{k};
                    continue;
                end
                draft=obj.Draft;tune=obj.Tuning;
                draft(obj.Slot)=k;
                if ~selected && obj.Slot<=4,tune(obj.Slot)=0;end
                delta=obj.scores(draft,tune)-baseline;
                detail=sprintf('垂直 %+d  ·  水平 %+d\n工效 %+d  ·  稳定 %+d  ·  腰射 %+d',delta);
                if obj.Slot<=3,detail=sprintf('$%d\n%s',obj.Model.Parts{obj.Slot}(k).Price,detail);end
                obj.CellButtons(k).Tooltip=detail;
            end
        end
        function pick(obj,choice)
            if obj.Slot==0 || choice>numel(obj.partNames(obj.Slot)),return;end
            if obj.Slot==6
                obj.MagazineDraft(obj.WeaponIndex)=choice;
            elseif obj.Slot==5 && obj.WeaponIndex~=2
                obj.LaserDraft(obj.WeaponIndex)=choice;
            else
                if obj.Slot<=4 && obj.Draft(obj.Slot)~=choice,obj.Tuning(obj.Slot)=0;end
                obj.Draft(obj.Slot)=choice;
            end
            obj.updateCards();obj.syncTune();obj.refresh();
        end
        function refresh(obj)
            key=[obj.Draft obj.Tuning];
            for k=1:obj.SlotCount
                if k<=4 && obj.WeaponIndex~=2
                    obj.SlotButtons(k).Text=obj.Labels{k};
                    obj.PartMeshes(k).Visible='off';
                    continue
                end
                id=obj.selected(k);names=obj.partNames(k);
                obj.markSelected(obj.SlotButtons(k),obj.Slot==k);
                if id==1,obj.SlotButtons(k).Text=obj.Labels{k};
                elseif k==6,obj.SlotButtons(k).Text=['弹匣 ' names{id}];
                else,obj.SlotButtons(k).Text=names{id};end
                obj.SlotButtons(k).Tooltip=['更换' obj.Labels{k} '：' names{id}];
                if k==6 || obj.WeaponIndex~=2,continue;end
                if ~isempty(obj.PreviewKey) && key(k)==obj.PreviewKey(k) && ...
                        (k==5 || key(5+k)==obj.PreviewKey(5+k)),continue;end
                part=obj.PartMeshes(k);
                if id==1
                    part.Visible='off';
                else
                    tuning=0;
                    if k<=4,tuning=obj.Tuning(k);end
                    [vertices,faces,colors]=fps.KitMesh.make(k,id,tuning);
                    set(part,'Vertices',vertices,'Faces',faces,'FaceVertexCData',colors,'Visible','on');
                end
            end
            obj.PreviewKey=key;
            obj.BaseStock.Visible=matlab.lang.OnOffSwitchState(obj.Draft(2)==1);
            if ~isempty(obj.Armory),obj.refreshArmoryPreview();end
            if ~isempty(obj.RaidInstall)
                [index,draft]=obj.raidDraft(false);
                [~,fee]=obj.RaidInstall(index,draft,true);
                obj.Balance.Text=sprintf('本局改装费用 $%d',fee);
                obj.Checkout.Text=sprintf('确认安装  $%d',fee);
                obj.paintStats();return
            end
            if obj.WeaponIndex~=2
                installed=fps.Armory.capacities(obj.WeaponIndex);
                obj.Balance.Text=sprintf('原装 %d 发  ·  当前方案 %d 发',installed(1),installed(obj.selected(6)));
                obj.Checkout.Text='确认安装';
                obj.paintStats();return;
            end
            price=obj.Model.price(obj.Draft(1:3));
            if obj.Model.UnlimitedBudget
                obj.Checkout.Text='确认安装';
                obj.Balance.Text=sprintf('无限金币   ·   配件标价 $%d',price);
            else
                obj.Checkout.Text=sprintf('确认安装  $%d',price);
                obj.Balance.Text=sprintf('装配预算 $%d    ·    本次需 $%d',obj.Model.Wallet,price);
            end
            obj.paintStats();
        end
        function syncTune(obj)
            slot=obj.Slot;
            canTune=slot>=1 && slot<=4 && obj.Draft(slot)>1;
            obj.TuneSlider.Enable=matlab.lang.OnOffSwitchState(canTune);
            obj.TuneSlider.Visible=matlab.lang.OnOffSwitchState(canTune);
            if slot==0,obj.TuneLabel.Text='选择部位以更换配件';
            elseif slot==5,obj.TuneLabel.Text='选择激光模块';
            elseif slot==6,obj.TuneLabel.Text='选择弹匣容量';
            elseif ~canTune,obj.TuneLabel.Text='选配件后可精调';
            else
                labels={'握把：控制 ←→ 工效','枪托：工效 ←→ 垂直控制', ...
                    '枪口：水平控制 ←→ 垂直控制','瞄具：远 / 工效 ←→ 近 / 倍率'};
                obj.TuneLabel.Text=labels{slot};
                obj.TuneSlider.Value=obj.Tuning(slot);
            end
        end
        function setTuning(obj,value)
            slot=obj.Slot;
            if slot<1||slot>4||obj.Draft(slot)==1,return;end
            obj.Tuning(slot)=round(value*100)/100;
            obj.updateCards();obj.refresh();
        end
        function [values,d]=scores(obj,ids,tune)
            [d,v]=fps.KitCalibration.configuration(obj.Model,ids(1:3),ids(4:5),tune);
            values=round(100*[2-v(1:2) v(3:4) 2-fps.OpticSetup.hipFactor(ids(5))]);
        end
        function paintStats(obj)
            if obj.WeaponIndex~=2
                set(obj.StatValues,'Text','—');
                scale=fps.OpticSetup.hipFactor(obj.selected(5));
                obj.Note.Text=sprintf('当前腰射后坐为原装的 %.0f%%',100*scale);
                return;
            end
            [values,d]=obj.scores(obj.Draft,obj.Tuning);
            for k=1:5
                obj.StatValues(k).Text=sprintf('100 → %d  (%+d)',values(k),values(k)-100);
            end
            obj.Note.Text='悬停配件可预览数值变化。';
            if obj.Draft(4)>1
                obj.Note.Text=sprintf('瞄具倍率 %.2f×     开镜 %.2f 秒', ...
                    d.OpticZoom,fps.OpticSetup.entrySeconds(d.EquipHandling));
            end
        end
        function buildStats(obj)
            names={'垂直控制','水平控制','人机工效','稳定性','腰射稳定度'};
            obj.StatValues=gobjects(1,5);
            obj.StatLabels=gobjects(1,5);
            for k=1:5
                x=24+284*mod(k-1,2);y=140-24*floor((k-1)/2);
                obj.StatLabels(k)=obj.label(obj.Panel,sprintf('WorkbenchStatTitle%d',k),names{k},12);
                obj.place(obj.StatLabels(k),[x y 84 22]);
                obj.StatValues(k)=obj.label(obj.Panel,sprintf('WorkbenchStatValue%d',k),'',12);
                obj.place(obj.StatValues(k),[x+87 y 178 22]);
            end
        end
        function buildPreview(obj,mesh)
            ax=obj.Preview;
            ax.PositionConstraint='innerposition';
            hold(ax,'on');axis(ax,'equal');axis(ax,'off');view(ax,[0 0]);
            ax.Color='none';
            set(ax,'XLim',[-.31 .60],'YLim',[-.19 .19],'ZLim',[-.145 .205]);
            ax.Interactions=[rotateInteraction zoomInteraction];
            ax.Toolbar.Visible='off';
            camzoom(ax,1.30);
            stock=median(reshape(mesh.Vertices(mesh.Faces(:),1),size(mesh.Faces)),2)<-.076;
            obj.BaseBody=patch(ax,'Vertices',mesh.Vertices,'Faces',mesh.Faces(~stock,:), ...
                'FaceVertexCData',mesh.Colors(~stock,:),'FaceColor','flat','EdgeColor','none');
            obj.BaseStock=patch(ax,'Vertices',mesh.Vertices,'Faces',mesh.Faces(stock,:), ...
                'FaceVertexCData',mesh.Colors(stock,:),'FaceColor','flat','EdgeColor','none');
            obj.PartMeshes=gobjects(1,obj.SlotCount);
            for slot=1:obj.SlotCount
                obj.PartMeshes(slot)=patch(ax,'Vertices',zeros(0,3),'Faces',zeros(0,3), ...
                    'FaceColor','flat','EdgeColor','none','Visible','off');
            end
        end
        function refreshArmoryPreview(obj)
            obj.BaseStock.Visible='off';
            index=obj.WeaponIndex;magazine=obj.selected(6);laser=obj.selected(5);
            stock=index==2 && obj.Draft(2)>1;
            key=[index magazine laser stock];
            if isequal(obj.ArmoryPreviewKey,key),return;end
            body=fps.Armory.body(index);
            keep=true(size(body.Faces,1),1);
            if magazine>1,keep=keep & ~logical(body.MagazineMask(:));end
            if stock,keep=keep & ~logical(body.StockMask(:));end
            faces=body.Faces(keep,:);
            colors=body.Colors(keep,:);
            if stock
                faces=[faces;body.StockCapFaces];
                colors=[colors;repmat(body.StockCapColor(:)',size(body.StockCapFaces,1),1)];
            end
            set(obj.BaseBody,'Vertices',body.Vertices,'Faces',faces,'FaceVertexCData',colors);
            if index==1,x=[-.08 .34];z=[-.20 .12];else,x=[-.34 .68];z=[-.27 .235];end
            set(obj.Preview,'XLim',x,'ZLim',z);
            if magazine>1
                [v,f,c]=fps.Armory.magazineMesh(index,magazine,body);
                set(obj.PartMeshes(6),'Vertices',v,'Faces',f,'FaceVertexCData',c,'Visible','on');
            else
                obj.PartMeshes(6).Visible='off';
            end
            if index~=2
                if laser>1
                    [v,f,c]=fps.Armory.laserMesh(index);
                    set(obj.PartMeshes(5),'Vertices',v,'Faces',f,'FaceVertexCData',c,'Visible','on');
                else
                    obj.PartMeshes(5).Visible='off';
                end
            end
            obj.ArmoryPreviewKey=key;
        end
        function buildLab(obj,ui)
            ax=ui.WorkbenchTrialAxes;
            obj.LabAxes=ax;
            heading=obj.label(obj.Panel,'WorkbenchLabTitle','A/B 腰射实验',16);
            heading.FontWeight='bold';
            obj.place(heading,[616 536 400 24]);
            obj.place(ax,[616 304 400 228]);
            hold(ax,'on');grid(ax,'on');axis(ax,'equal');
            set(ax,'Color',obj.Paper,'BackgroundColor',obj.Ink,'XColor',obj.TextColor,'YColor',obj.TextColor, ...
                'GridColor',obj.Ink,'GridAlpha',.24,'FontSize',12,'XLim',[-5 5],'YLim',[-5 5]);
            xlabel(ax,'水平偏移 (cm)');ylabel(ax,'垂直偏移 (cm)');
            obj.TrialA=scatter(ax,NaN,NaN,38,[.13 .32 .47],'o','LineWidth',1.2,'DisplayName','A 原装');
            obj.TrialB=scatter(ax,NaN,NaN,35,[.63 .28 .12],'d','filled','DisplayName','B 当前草案');
            legend(ax,'Location','northoutside','Orientation','horizontal', ...
                'Color',obj.Ink,'TextColor',obj.TextColor,'Box','off');
            obj.Distance=ui.WorkbenchDistance;
            set(obj.Distance,'Limits',[5 25],'Value',15,'RoundFractionalValues','on');
            names={'靶距 (m)','发数','随机种子','姿态'};
            obj.Shots=ui.WorkbenchShots;
            set(obj.Shots,'Items',{'5','10','20','30'},'ItemsData',[5 10 20 30],'Value',10);
            obj.Seed=ui.WorkbenchSeed;
            set(obj.Seed,'Limits',[0 9999],'Value',42,'RoundFractionalValues','on');
            obj.Stance=ui.WorkbenchStance;
            set(obj.Stance,'Items',{'站立','下蹲'},'ItemsData',[0 1],'Value',0);
            fields={obj.Distance,obj.Shots,obj.Seed,obj.Stance};
            for k=1:4
                x=616+208*mod(k-1,2);
                y=238-68*floor((k-1)/2);
                obj.place(obj.label(obj.Panel,sprintf('WorkbenchLabInput%d',k),names{k},14),[x y+40 192 20]);
                obj.place(fields{k},[x y 192 36]);
            end
            ui.WorkbenchRunButton.ButtonPushedFcn=@(~,~)obj.runTrial(true);
            obj.place(ui.WorkbenchRunButton,[616 114 248 40]);
            set(ui.WorkbenchRunButton,'BackgroundColor',[.24 .39 .50],'FontWeight','bold');
            if ~isempty(obj.ShowResults)
                link=fps.designControl(obj.Panel,'WorkbenchResults',@uibutton,'Text','查看结果','ButtonPushedFcn',@(~,~)obj.ShowResults());
                obj.place(link,[872 114 144 40]);
            end
            obj.LabNote=obj.label(obj.Panel,'WorkbenchLabNote','运行一次实验后显示靶纸。',12);
            obj.place(obj.LabNote,[616 81 400 24]);
        end
        function place(obj,control,position)
            control.Position=position;
            if isa(control,'matlab.ui.control.Button')
                set(control,'BackgroundColor',obj.Surface,'FontColor',obj.TextColor,'FontSize',14);
            elseif isa(control,'matlab.ui.control.DropDown') || isa(control,'matlab.ui.control.Spinner')
                set(control,'BackgroundColor',obj.Paper,'FontColor',obj.Ink,'FontSize',14);
            elseif isa(control,'matlab.ui.control.Label')
                control.FontColor=obj.TextColor;
            end
            obj.Controls(end+1,1)=control;
            obj.Positions(end+1,:)=position;
            obj.FontSizes(end+1,1)=NaN;
            if isprop(control,'FontSize'),obj.FontSizes(end)=control.FontSize;end
        end
        function markSelected(obj,button,selected)
            if selected
                set(button,'BackgroundColor',[.24 .39 .50],'FontWeight','bold');
            else
                set(button,'BackgroundColor',obj.Surface,'FontWeight','normal');
            end
        end
        function runTrial(obj,record)
            distance=obj.Distance.Value;shots=obj.Shots.Value;seed=obj.Seed.Value;
            crouched=obj.Stance.Value;
            ids=obj.Draft(1:3);extras=obj.Draft(4:5);
            if obj.WeaponIndex==2
                [a,b]=obj.Model.compare(ids,obj.Tuning(1),distance,shots,seed,crouched, ...
                    fps.OpticSetup.hipFactor(extras(2)),extras,obj.Tuning);
            else
                guns=fps.weaponCatalog();original=guns(obj.WeaponIndex);modified=original;
                modified.HipRecoilScale=fps.OpticSetup.hipFactor(obj.selected(5));
                caps=fps.Armory.capacities(obj.WeaponIndex);modified.Capacity=caps(obj.selected(6));
                [a,b]=fps.LoadoutExperiment.compareDefinitions(original,modified,distance,shots,seed,crouched);
            end
            set(obj.TrialA,'XData',a.Points(:,1),'YData',a.Points(:,2));
            set(obj.TrialB,'XData',b.Points(:,1),'YData',b.Points(:,2));
            radius=max(5,5*ceil(1.08*max(abs([a.Points;b.Points]),[],'all')/5));
            xlim(obj.LabAxes,[-radius radius]);ylim(obj.LabAxes,[-radius radius]);
            obj.LabNote.Text=sprintf('偏靶 RMS    A %.1f cm    B %.1f cm',a.RMS,b.RMS);
            if nargin>1 && record && ~isempty(obj.RecordTrial)
                if obj.WeaponIndex==2,code=fps.OpticSetup.encode(ids,obj.Tuning(1),extras,obj.Tuning);
                else,guns=fps.weaponCatalog();code=guns(obj.WeaponIndex).Name;end
                trial=struct('Distance',distance,'Seed',seed,'Crouched',logical(crouched), ...
                    'LoadoutCode',code,'A',a,'B',b);
                obj.RecordTrial(trial);
            end
        end
        function steady(obj)
            obj.Draft(1:3)=[2 5 4];obj.Tuning(1:3)=0;
            obj.syncTune();obj.updateCards();obj.refresh();obj.runTrial();
        end
        function [index,draft]=raidDraft(obj,extrasOnly)
            index=obj.WeaponIndex;
            if index==2
                parts=obj.Draft(1:3);extras=obj.Draft(4:5);tuning=obj.Tuning;mag=obj.selected(6);
                if extrasOnly,parts=obj.Model.Equipped;tuning=obj.Extras.Tuning;tuning(4)=obj.Tuning(4);mag=obj.Armory.Magazine(2);end
                tuning=fps.KitCalibration.normalize(parts,extras,tuning);
                draft=[parts extras tuning(1) tuning mag];
            else
                draft=[obj.selected(6) obj.selected(5)];
            end
        end
        function buyRaid(obj,extrasOnly)
            [index,draft]=obj.raidDraft(extrasOnly);
            [ok,note]=obj.RaidInstall(index,draft,false);
            if ok,obj.refresh();end
            obj.Note.Text=note;
        end
        function buy(obj)
            if ~isempty(obj.RaidInstall),obj.buyRaid(false);return;end
            if obj.WeaponIndex~=2
                if obj.Armory.install(obj.WeaponIndex,obj.selected(6),obj.selected(5))
                    obj.Apply();obj.Note.Text='已安装。换弹后使用新容量。';
                else,obj.Note.Text='保存失败。';end
                return;
            end
            cost=obj.Model.price(obj.Draft(1:3));
            if ~obj.Model.UnlimitedBudget && cost>obj.Model.Wallet
                obj.Note.Text=sprintf('差 $%d。可恢复较贵配件为原装，或点「只装瞄具和镭射」。',cost-obj.Model.Wallet);
                return
            end
            [ok,note]=obj.Model.install(obj.Draft(1:3),obj.Tuning(1));
            if ok
                tuning=fps.KitCalibration.normalize(obj.Draft(1:3),obj.Draft(4:5),obj.Tuning);
                if obj.Extras.apply(obj.Draft(4:5),tuning),note='已安装。回到靶场持 AK，按右键测试。';
                else,note='已安装基础配件，瞄具和镭射保存失败。';end
                obj.Apply();
            end
            if ok && ~isempty(obj.Armory)
                if obj.Armory.install(2,obj.selected(6),1),obj.Apply();
                else,note='AK 弹匣保存失败。';end
            end
            obj.refresh();obj.Note.Text=note;
        end
        function fitExtras(obj)
            if ~isempty(obj.RaidInstall),obj.buyRaid(true);return;end
            tuning=obj.Extras.Tuning;tuning(4)=obj.Tuning(4);
            ok=obj.Extras.apply(obj.Draft(4:5),tuning);
            if ok
                obj.Apply();
                obj.Note.Text='瞄具和镭射已应用。无需购买草案中的其他配件。';
            else,obj.Note.Text='瞄具和镭射安装失败，请检查存档。';end
        end
        function openPlans(obj)
            if ~isgraphics(obj.PlanPanel),obj.buildPlans();end
            obj.positionPlans();
            obj.refreshPlans();
            obj.Name.Value='';
            obj.Code.Value=fps.OpticSetup.encode(obj.Draft(1:3),obj.Tuning(1),obj.Draft(4:5),obj.Tuning);
            obj.PlanPanel.Visible='on';
        end
        function positionPlans(obj)
            % Designer creates the stat labels after this panel. Keep them behind it.
            children=obj.Panel.Children;
            if children(1)~=obj.PlanPanel
                obj.Panel.Children=[obj.PlanPanel;children(children~=obj.PlanPanel)];
            end
            extent=obj.PlanPanel.Position(3:4);
            origin=max([1 1],1+round((obj.Panel.Position(3:4)-extent)/2));
            obj.PlanPanel.Position=[origin extent];
        end
        function buildPlans(obj)
            obj.PlanPanel=fps.designControl(obj.Panel,'WorkbenchPlanPanel',@uipanel,'Title','AK 方案','Position',[296 130 448 248],'Visible','off');
            set(obj.PlanPanel,'Units','pixels','AutoResizeChildren','off', ...
                'BackgroundColor',[30 48 63]/255,'ForegroundColor',obj.TextColor);
            obj.Name=fps.designControl(obj.PlanPanel,'WorkbenchPlanName',@uieditfield,'text','Position',[16 174 210 29],'Placeholder','方案名称');
            fps.designControl(obj.PlanPanel,'WorkbenchPlanSave',@uibutton,'Text','保存方案','Position',[239 174 189 29],'ButtonPushedFcn',@(~,~)obj.savePlan());
            obj.Plans=fps.designControl(obj.PlanPanel,'WorkbenchPlanList',@uidropdown,'Position',[16 123 210 28]);obj.refreshPlans();
            fps.designControl(obj.PlanPanel,'WorkbenchPlanLoad',@uibutton,'Text','读取方案','Position',[239 123 189 28],'ButtonPushedFcn',@(~,~)obj.loadPlan());
            obj.Code=fps.designControl(obj.PlanPanel,'WorkbenchPlanCode',@uieditfield,'text','Position',[16 72 210 28],'Value', ...
                fps.OpticSetup.encode(obj.Draft(1:3),obj.Tuning(1),obj.Draft(4:5),obj.Tuning));
            fps.designControl(obj.PlanPanel,'WorkbenchCodePreview',@uibutton,'Text','预览此改装码','Position',[239 72 189 28],'ButtonPushedFcn',@(~,~)obj.loadCode(obj.Code.Value));
            fps.designControl(obj.PlanPanel,'WorkbenchPlanClose',@uibutton,'Text','关闭','Position',[312 19 116 27],'ButtonPushedFcn',@(~,~)obj.closePopup());
        end
        function refreshPlans(obj)
            plans=[obj.Model.Plans obj.Extras.Plans];
            obj.Plans.Items=[{'选择方案'} {plans.Name}];obj.Plans.ItemsData=0:numel(plans);obj.Plans.Value=0;
        end
        function savePlan(obj)
            if any(obj.Draft(4:5)>1) || any(obj.Tuning(2:4)~=0)
                ok=obj.Extras.savePlan(obj.Name.Value,fps.OpticSetup.encode(obj.Draft(1:3),obj.Tuning(1),obj.Draft(4:5),obj.Tuning));
            else
                ok=obj.Model.savePlan(obj.Name.Value,obj.Draft(1:3),obj.Tuning(1));
            end
            if ok,obj.refreshPlans();obj.Note.Text='方案已保存。';else,obj.Note.Text='方案未保存，请检查名称。';end
        end
        function loadPlan(obj)
            plans=[obj.Model.Plans obj.Extras.Plans];
            if obj.Plans.Value>0,obj.loadCode(plans(obj.Plans.Value).Code);end
        end
        function loadCode(obj,code)
            [ok,ids,~,extras,tuning]=fps.OpticSetup.decode(code);
            if ~ok,obj.Note.Text='改装码无效。';return;end
            obj.Draft=[ids extras];obj.Tuning=tuning;obj.closePopup();obj.syncTune();obj.updateCards();obj.refresh();
        end
        function h=label(obj,parent,name,text,size)
            h=fps.designControl(parent,name,@uilabel,'Text',text,'FontSize',size);
        end
    end
end
