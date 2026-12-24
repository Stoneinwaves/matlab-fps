classdef fps_v_0_41_0 < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure                matlab.ui.Figure
        TrialResultsPanel       matlab.ui.container.Panel
        TrialSummaryTitle       matlab.ui.control.Label
        TrialSummaryTable       matlab.ui.control.Table
        TrialSummaryInfo        matlab.ui.control.Label
        ExportTrialButton       matlab.ui.control.Button
        TrialReturnButton       matlab.ui.control.Button
        SupplyLockPanel         matlab.ui.container.Panel
        SupplyLockLayout        matlab.ui.container.GridLayout
        SupplyLockCancel        matlab.ui.control.Button
        SupplyLockMessage       matlab.ui.control.Label
        SupplyLockTitle         matlab.ui.control.Label
        SupplyLockAxes          matlab.ui.control.UIAxes
        ShieldValue             matlab.ui.control.Label
        ShieldTrack             matlab.ui.control.Label
        ShieldTitle             matlab.ui.control.Label
        ShieldIcon              matlab.ui.control.Label
        ShieldBar               matlab.ui.control.Label
        SafeLockPanel           matlab.ui.container.Panel
        SafeLockLayout          matlab.ui.container.GridLayout
        SafeLockCancel          matlab.ui.control.Button
        SafeLockMessage         matlab.ui.control.Label
        SafeLockTitle           matlab.ui.control.Label
        SafeLockAxes            matlab.ui.control.UIAxes
        RespawnNotice           matlab.ui.control.Label
        RangeMonitor            matlab.ui.container.Panel
        RangeMonitorAxes        matlab.ui.control.UIAxes
        RaidLootPanel           matlab.ui.container.Panel
        RaidLootTitle           matlab.ui.control.Label
        RaidLootStatus          matlab.ui.control.Label
        RaidLootSourceTitle     matlab.ui.control.Label
        RaidLootSourceScroll    matlab.ui.container.Panel
        RaidLootSourceAxes      matlab.ui.control.UIAxes
        RaidLootPortrait        matlab.ui.control.Image
        RaidLootMessage         matlab.ui.control.Label
        RaidLootHeading         matlab.ui.control.Label
        RaidLootEquipmentTitle  matlab.ui.control.Label
        RaidLootEquipment       matlab.ui.control.Label
        RaidLootDetails         matlab.ui.control.Label
        RaidLootCaseHint        matlab.ui.control.Label
        RaidLootCaseButton      matlab.ui.control.Button
        RaidLootBagTitle        matlab.ui.control.Label
        RaidLootBagScroll       matlab.ui.container.Panel
        RaidLootBagAxes         matlab.ui.control.UIAxes
        RaidLootBack            matlab.ui.control.Button
        RaidLootAction5         matlab.ui.control.Button
        RaidLootAction4         matlab.ui.control.Button
        RaidLootAction3         matlab.ui.control.Button
        RaidLootAction2         matlab.ui.control.Button
        RaidLootAction1         matlab.ui.control.Button
        RaidLootHint            matlab.ui.control.Label
        RaidHubPanel            matlab.ui.container.Panel
        RaidHubBody             matlab.ui.container.Panel
        RaidHubWarehouse        matlab.ui.control.Button
        RaidHubWallet           matlab.ui.control.Label
        RaidHubState            matlab.ui.control.Label
        RaidHubStashPage        matlab.ui.control.Label
        RaidHubSellZone         matlab.ui.control.Label
        RaidHubPrev             matlab.ui.control.Button
        RaidHubPortrait         matlab.ui.control.Image
        RaidHubNext             matlab.ui.control.Button
        RaidHubMode             matlab.ui.control.DropDown
        RaidHubHead             matlab.ui.control.Label
        RaidHubContact          matlab.ui.control.Button
        RaidHubCollection       matlab.ui.control.Button
        RaidHubCaseTitle        matlab.ui.control.Label
        RaidHubCaseButton       matlab.ui.control.Button
        RaidHubCarryButton      matlab.ui.control.Button
        RaidHubBuyPage          matlab.ui.control.Button
        RaidHubBagMenu          matlab.ui.control.DropDown
        RaidHubBagButton        matlab.ui.control.Button
        RaidHubBack             matlab.ui.control.Button
        RaidHubArmorMenu        matlab.ui.control.DropDown
        RaidHubAction           matlab.ui.control.Button
        RaidHubWarehouseAxes    matlab.ui.control.UIAxes
        RaidHubShopAxes         matlab.ui.control.UIAxes
        RaidHubCollectionAxes   matlab.ui.control.UIAxes
        RaidHubCaseAxes         matlab.ui.control.UIAxes
        RaidHubBagAxes          matlab.ui.control.UIAxes
        MinimapPanel            matlab.ui.container.Panel
        MapAxes                 matlab.ui.control.UIAxes
        MedicalLockPanel        matlab.ui.container.Panel
        MedicalLockLayout       matlab.ui.container.GridLayout
        MedicalLockCancel       matlab.ui.control.Button
        MedicalLockMessage      matlab.ui.control.Label
        MedicalLockTitle        matlab.ui.control.Label
        MedicalLockAxes         matlab.ui.control.UIAxes
        KillBannerLabel         matlab.ui.control.Label
        KillBadgeImage          matlab.ui.control.Image
        InventoryDemoPanel      matlab.ui.container.Panel
        InventoryDemoTitle      matlab.ui.control.Label
        InventoryDemoSearch     matlab.ui.control.Button
        DemoLootTitle           matlab.ui.control.Label
        DemoLootStatus          matlab.ui.control.Label
        DemoLootSourceTitle     matlab.ui.control.Label
        DemoLootSourceScroll    matlab.ui.container.Panel
        DemoLootSourceAxes      matlab.ui.control.UIAxes
        DemoLootPortrait        matlab.ui.control.Image
        DemoLootMessage         matlab.ui.control.Label
        DemoLootHeading         matlab.ui.control.Label
        DemoLootEquipmentTitle  matlab.ui.control.Label
        DemoLootEquipment       matlab.ui.control.Label
        DemoLootDetails         matlab.ui.control.Label
        DemoLootCaseHint        matlab.ui.control.Label
        DemoLootCaseButton      matlab.ui.control.Button
        DemoLootBagTitle        matlab.ui.control.Label
        DemoLootBagScroll       matlab.ui.container.Panel
        DemoLootBagAxes         matlab.ui.control.UIAxes
        DemoLootBack            matlab.ui.control.Button
        DemoLootAction5         matlab.ui.control.Button
        DemoLootAction4         matlab.ui.control.Button
        DemoLootAction3         matlab.ui.control.Button
        DemoLootAction2         matlab.ui.control.Button
        DemoLootAction1         matlab.ui.control.Button
        HitStatus               matlab.ui.control.Label
        HealthValue             matlab.ui.control.Label
        HealthTrack             matlab.ui.control.Label
        HealthTitle             matlab.ui.control.Label
        HealthHeart             matlab.ui.control.Label
        HealthBar               matlab.ui.control.Label
        EquipmentShopPanel      matlab.ui.container.Panel
        EquipmentShopWorkbench  matlab.ui.control.Button
        EquipmentShopTitle      matlab.ui.control.Label
        EquipmentShopSlots      matlab.ui.control.Label
        EquipmentShopPurchase   matlab.ui.control.Button
        EquipmentShopPrize      matlab.ui.control.Image
        EquipmentShopMoney      matlab.ui.control.Label
        EquipmentShopMessage    matlab.ui.control.Label
        EquipmentShopInventory  matlab.ui.control.Button
        EquipmentShopDeploy     matlab.ui.control.Button
        EquipmentShopCompare    matlab.ui.control.Label
        EquipmentShopCategory   matlab.ui.control.DropDown
        EquipmentShopCard4      matlab.ui.container.Panel
        EquipmentShopWeapon4    matlab.ui.control.Label
        EquipmentShopSelect4    matlab.ui.control.Button
        EquipmentShopPlate4     matlab.ui.container.Panel
        EquipmentShopPreview4   matlab.ui.control.UIAxes
        EquipmentShopDetails4   matlab.ui.control.Label
        EquipmentShopCard3      matlab.ui.container.Panel
        EquipmentShopWeapon3    matlab.ui.control.Label
        EquipmentShopSelect3    matlab.ui.control.Button
        EquipmentShopPlate3     matlab.ui.container.Panel
        EquipmentShopPreview3   matlab.ui.control.UIAxes
        EquipmentShopDetails3   matlab.ui.control.Label
        EquipmentShopCard2      matlab.ui.container.Panel
        EquipmentShopWeapon2    matlab.ui.control.Label
        EquipmentShopSelect2    matlab.ui.control.Button
        EquipmentShopPlate2     matlab.ui.container.Panel
        EquipmentShopPreview2   matlab.ui.control.UIAxes
        EquipmentShopDetails2   matlab.ui.control.Label
        EquipmentShopCard1      matlab.ui.container.Panel
        EquipmentShopWeapon1    matlab.ui.control.Label
        EquipmentShopSelect1    matlab.ui.control.Button
        EquipmentShopPlate1     matlab.ui.container.Panel
        EquipmentShopPreview1   matlab.ui.control.UIAxes
        EquipmentShopDetails1   matlab.ui.control.Label
        EquipmentShopBack       matlab.ui.control.Button
        EquipmentShopArmor      matlab.ui.control.Button
        DebugStatus             matlab.ui.control.Label
        DamageStatus            matlab.ui.control.Label
        CombatScore             matlab.ui.control.Label
        AmmoDisplay             matlab.ui.control.Label
        WorkbenchPanel          matlab.ui.container.Panel
        WorkbenchWeaponTitle    matlab.ui.control.Label
        WorkbenchTuneLabel      matlab.ui.control.Label
        WorkbenchStatValue5     matlab.ui.control.Label
        WorkbenchStatValue4     matlab.ui.control.Label
        WorkbenchStatValue3     matlab.ui.control.Label
        WorkbenchStatValue2     matlab.ui.control.Label
        WorkbenchStatValue1     matlab.ui.control.Label
        WorkbenchStatTitle5     matlab.ui.control.Label
        WorkbenchStatTitle4     matlab.ui.control.Label
        WorkbenchStatTitle3     matlab.ui.control.Label
        WorkbenchStatTitle2     matlab.ui.control.Label
        WorkbenchStatTitle1     matlab.ui.control.Label
        WorkbenchSlot6          matlab.ui.control.Button
        WorkbenchSlot5          matlab.ui.control.Button
        WorkbenchSlot4          matlab.ui.control.Button
        WorkbenchSlot3          matlab.ui.control.Button
        WorkbenchSlot2          matlab.ui.control.Button
        WorkbenchSlot1          matlab.ui.control.Button
        WorkbenchResults        matlab.ui.control.Button
        WorkbenchPreviewPlate   matlab.ui.container.Panel
        WorkbenchPreviewAxes    matlab.ui.control.UIAxes
        WorkbenchPreset         matlab.ui.control.Button
        WorkbenchPlans          matlab.ui.control.Button
        WorkbenchPlanPanel      matlab.ui.container.Panel
        WorkbenchPlanSave       matlab.ui.control.Button
        WorkbenchPlanName       matlab.ui.control.EditField
        WorkbenchPlanLoad       matlab.ui.control.Button
        WorkbenchPlanList       matlab.ui.control.DropDown
        WorkbenchPlanCode       matlab.ui.control.EditField
        WorkbenchPlanClose      matlab.ui.control.Button
        WorkbenchCodePreview    matlab.ui.control.Button
        WorkbenchPartsHeading   matlab.ui.control.Label
        WorkbenchNote           matlab.ui.control.Label
        WorkbenchLabTitle       matlab.ui.control.Label
        WorkbenchLabNote        matlab.ui.control.Label
        WorkbenchLabInput4      matlab.ui.control.Label
        WorkbenchLabInput3      matlab.ui.control.Label
        WorkbenchLabInput2      matlab.ui.control.Label
        WorkbenchLabInput1      matlab.ui.control.Label
        WorkbenchExtras         matlab.ui.control.Button
        WorkbenchChoice5        matlab.ui.control.Button
        WorkbenchChoice4        matlab.ui.control.Button
        WorkbenchChoice3        matlab.ui.control.Button
        WorkbenchChoice2        matlab.ui.control.Button
        WorkbenchChoice1        matlab.ui.control.Button
        WorkbenchBalance        matlab.ui.control.Label
        WorkbenchWeapon         matlab.ui.control.DropDown
        WorkbenchStance         matlab.ui.control.DropDown
        WorkbenchSeed           matlab.ui.control.Spinner
        WorkbenchShots          matlab.ui.control.DropDown
        WorkbenchDistance       matlab.ui.control.Spinner
        WorkbenchTuneSlider     matlab.ui.control.Slider
        WorkbenchInstallButton  matlab.ui.control.Button
        WorkbenchRunButton      matlab.ui.control.Button
        WorkbenchBackButton     matlab.ui.control.Button
        WorkbenchTrialAxes      matlab.ui.control.UIAxes
        HomePanel               matlab.ui.container.Panel
        HomeCard                matlab.ui.container.Panel
        HomeRaid                matlab.ui.control.Button
        HomeQuit                matlab.ui.control.Button
        HomeSettings            matlab.ui.control.Button
        HomeDeathmatchHint      matlab.ui.control.Label
        HomeTrainingHint        matlab.ui.control.Label
        HomeDeathmatch          matlab.ui.control.Button
        HomeTraining            matlab.ui.control.Button
        HomeLabel               matlab.ui.control.Label
        HomeTitle               matlab.ui.control.Label
        HomeNavigation          matlab.ui.control.Image
        SettingsPanel           matlab.ui.container.Panel
        SettingsPage4           matlab.ui.container.Panel
        ModeSelect              matlab.ui.control.DropDown
        ApplyMode               matlab.ui.control.Button
        DebugCheck              matlab.ui.control.CheckBox
        DebugMoving             matlab.ui.control.CheckBox
        RefillButton            matlab.ui.control.Button
        RangeDistanceLabel      matlab.ui.control.Label
        RangeDistanceSlider     matlab.ui.control.Slider
        UnlimitedMoneyCheck     matlab.ui.control.CheckBox
        RangeTargetCountLabel   matlab.ui.control.Label
        RangeTargetCount        matlab.ui.control.Spinner
        RangeTargetSpeedLabel   matlab.ui.control.Label
        RangeTargetSpeed        matlab.ui.control.Spinner
        SettingsPage3           matlab.ui.container.Panel
        SensitivityCaption      matlab.ui.control.Label
        SensitivityField        matlab.ui.control.NumericEditField
        SensitivitySlider       matlab.ui.control.Slider
        ControlKeys             matlab.ui.control.Label
        KeyTable                matlab.ui.control.Table
        KeyAction               matlab.ui.control.DropDown
        KeyChoice               matlab.ui.control.DropDown
        KeyAssign               matlab.ui.control.Button
        KeyDefaults             matlab.ui.control.Button
        KeyStatus               matlab.ui.control.Label
        KeyBindingsList         matlab.ui.control.ListBox
        SettingsPage2           matlab.ui.container.Panel
        MasterLabel             matlab.ui.control.Label
        WeaponLabel             matlab.ui.control.Label
        StepLabel               matlab.ui.control.Label
        FeedbackLabel           matlab.ui.control.Label
        OtherLabel              matlab.ui.control.Label
        MasterVolume            matlab.ui.control.Slider
        WeaponVolume            matlab.ui.control.Slider
        StepVolume              matlab.ui.control.Slider
        FeedbackVolume          matlab.ui.control.Slider
        OtherVolume             matlab.ui.control.Slider
        SettingsPage1           matlab.ui.container.Panel
        DetailCheck             matlab.ui.control.DropDown
        MapQualityLabel         matlab.ui.control.Label
        AnimationMenu           matlab.ui.control.DropDown
        AnimationLabel          matlab.ui.control.Label
        BakedShade              matlab.ui.control.CheckBox
        FullscreenCheck         matlab.ui.control.CheckBox
        MapSizeDropdown         matlab.ui.control.DropDown
        MapSizeCaption          matlab.ui.control.Label
        SettingsCategory4       matlab.ui.control.Button
        SettingsCategory3       matlab.ui.control.Button
        SettingsCategory2       matlab.ui.control.Button
        SettingsCategory1       matlab.ui.control.Button
        RoundResultBadge        matlab.ui.control.Image
        ReturnHomeButton        matlab.ui.control.Button
        ExitButton              matlab.ui.control.Button
        ResumeButton            matlab.ui.control.Button
        SettingsTitle           matlab.ui.control.Label
        FPSLabel                matlab.ui.control.Label
        Reticle                 matlab.ui.control.Label
        ScopeOverlayAxes        matlab.ui.control.UIAxes
        ArenaAxes               matlab.ui.control.UIAxes
    end

    properties (Access = private)
        PlayerHome
        LoginBusy = false
        Actors
        Vitals
        Deaths = 0
        PlayerRespawnAt = 0
        PlayerGraceUntil = 0
        FixedPlayerSpawns=zeros(0,4)
        LastPlayerSpawns=zeros(1,0)
        HitSlowUntil = 0
        RespawnPoints = zeros(0,3)
        EnemyFlash
        EnemyFlashUntil = zeros(1,10)
        ActionSpeed = 1.25
        ReloadAudioEnd = 0
        ReloadAudioStage = 0
        BoltShot = -inf
        BoltStage = 0
        LastFootAt = -inf
        Impacts
        TracerUntil = 0
        GunEquipAt = -inf
        PlayerStepDistance = 0
        FootIndex = 0
        BotStepDistances = zeros(1,16)
        KnifeView
        KnifeEquipped = false
        GridLoot
        LastKillAt = -inf
        KillChainResetAt = inf
        Loot
        NativeInputReady = false
        InputMask = uint32(0)
        SuppressFireUntilRelease = true
        AmmoLabel
        LastAmmoText = ''
        HudNextAt = 0
        MapFrame
        HandMeshes
        HandPatch
        KillStartedAt = 0
        LastKillPose = []
        NextKillPose = 0
        Sound
        TextureHandles
        Quality
        Workbench
        Armory
        WorkbenchBackdrop=[]
        WorkbenchVisibility={}
        InventoryWorkshop
        Store
        KitModel
        Accessories
        OpticGroup
        ReflexReticle
        HoloReticle
        LaserRay
        Bindings
        KeyDevice
        MenuTimer
        EscapeHeld=false
        AwaitingGameFocus=false
        ShopReturnToGame=false
        RaidRecap=''
        RaidBest=0
        RaidHub
        RaidDifficulty=1
        LootReopenAt=-inf
        SearchKeyHeld=false
        ContainerLock
        LockViews={}
        ContainerLatches=gobjects(1,0)
        SettingsPages=gobjects(1,0)
        SettingsNav=gobjects(1,0)
        TrialPanel
        DarkKeyList
        MapSizeMenu
        OutOfRaidKit={}
        RaidEscapeAt=-inf
        RaidTransitionClock
        RaidExitPoint
        ShopPurchase
        DeployButton
        ShopArmor
        ShopBack
        ShopLabs
        ShopPrize
        WorkbenchReturnToShop=false
        LastTrial=[]
        InventoryReturnToShop=false
        RangeScene
        LoadedMode=-1
        MapFloor
        LoadedPreferences=false
        WorldMesh
        ContainerHandles = gobjects(1,0)
        NpcVisibilityAt
        NpcVisible
        TargetHealth
        CrouchBlend = 0
        ScopeLevel = 0
        ScopeAxes
        ScopeGroup
        ScopeMask
        ScopeCross
        LastScopeState = -1
        RightHeld = false
        AutoNext = 0
        KillStreak = 0
        KillUntil = 0
        KillBadge
        ResultBadge
        KillBanner
        HitInfo
        HitUntil = 0
        HurtInfo
        HurtUntil = 0
        LastHitRegion = '-'
        LastHitDamage = 0
        DebugEnabled = false
        DebugInfo
        DebugNext = 0
        Profile
        RaidToken = ''
        ExtractPoints = zeros(0,3)
        ExtractSite = 0
        ExtractEnds = 0
        ExtractHealth = 100
        ExtractMarkers
        ExtractMap
        LootIcons
        FeedbackPending = false
        LootPanel
        LootHint
        LootMessage
        LootMarkers
        LootMapMarkers
        NearLoot = 0
        OpenLootSite = 0
        LootNextUpdate = 0
        Bots = {}
        Navigation
        CombatLive = false
        FrameClock
        FrameCount = 0
        LastFPS = nan
        RadarNextUpdate = 0
        LastCamera = []
        GroundContact = []
        Session
        ShopPanel
        ShopLayoutControls
        ShopLayoutPositions
        ShopCardControls
        ShopCardPositions
        ShopPreviewAxes
        ShopMoney
        ShopMessage
        ShopButtons
        ShopCards
        ShopCompare
        ShopSlots
        ShopCategory
        SelectedShopWeapon = 1
        RifleMuzzle = [.342 0 .017]
        ShopDetails
        Weapons
        ActiveWeapon
        ActiveWeaponIndex = 1
        SwitchUntil = 0
        TriggerHeld = false
        MeshLibrary
        RifleBody
        Level
        NpcLegs
        Spawn
        TargetPaths
        Grounded = true
        ActorTransforms
        RespawnAt
        Drones
        FloorMapPlayer
        Tracer
        GameTimer
        LastTick
        CommandLatch = struct()
        Keys = struct()
        Position = [0 0 0]
        Yaw = 0
        Pitch = 0
        RiseSpeed = 0
        State = 'ready'
        Elapsed = 0
        Shots = 0
        Hits = 0
        ShotUntil = 0
        Rifle
        MuzzleFlash
        Muzzle
        RifleAudio
        Cursor
        MouseCaptured = false
        Sensitivity = 0.0005
        Velocity = [0 0]
        PitchKick = 0
        YawKick = 0
        Score = 0
    end

    methods (Access = private)
        function ensureRenderer(app)
            if ~isempty(app.KnifeView),return;end
            root=fileparts(which(class(app)));
            ax=app.ArenaAxes;
            hold(ax,'on');axis(ax,'off');disableDefaultInteractivity(ax);
            ax.Toolbar.Visible='off';ax.PickableParts='none';ax.HitTest='off';
            set(ax,'DataAspectRatio',[1 1 1],'CameraUpVector',[0 0 1], ...
                'CameraViewAngle',55,'Projection','perspective','Clipping','on','ClippingStyle','rectangle');
            app.makeTargets([]);
            models=load(fullfile(root,'fps_weapon_models.mat'),'WeaponMeshes');
            app.MeshLibrary=models.WeaponMeshes;
            first=app.MeshLibrary.(app.ActiveWeapon.Definition.MeshKey);
            app.RifleMuzzle=first.Muzzle;
            app.makeRifle(first);app.RifleBody.Faces=[];app.RifleBody.Vertices=zeros(0,3);
            app.Tracer=line(ax,nan,nan,nan,'Color',[1 .87 .46], ...
                'LineWidth',.8,'Visible','off','HitTest','off','PickableParts','none');
            map=app.MapAxes;
            hold(map,'on');axis(map,'off');disableDefaultInteractivity(map);
            map.Toolbar.Visible='off';map.PickableParts='none';map.HitTest='off';
            map.DataAspectRatio=[1 1 1];
            app.MapFloor=patch(map,'Vertices',zeros(0,2),'Faces',zeros(0,3), ...
                'FaceColor',[.16 .28 .32],'EdgeColor','none','HitTest','off','PickableParts','none');
            app.FloorMapPlayer=patch(map,nan(1,3),nan(1,3),[.45 1 .99], ...
                'EdgeColor','none','HitTest','off','PickableParts','none');
            app.buildShop();
            app.buildCombatUI();
            app.KnifeView.setAnimationDetail(app.AnimationMenu.Value);
            app.applyKit();
        end

        function loadMatchMap(app,mode)
            app.unloadMatchMap();
            root=fileparts(which(class(app)));
            if mode==0
                app.RangeScene=fps.FirstPersonRange(app.ArenaAxes,app.UIFigure,app.RangeDistanceSlider.Value);
                app.Spawn=app.RangeScene.Spawn;
                bounds=app.RangeScene.Bounds;
                floor=app.RangeScene.Floor;
                app.ArenaAxes.Color=[.17 .21 .23];
            else
                data=load(fullfile(root,'fps_v_0_5_1_assets.mat'),'Level','Spawn');
                app.Level=data.Level;app.Spawn=data.Spawn;
                bounds=double([min(app.Level.WorldVertices);max(app.Level.WorldVertices)])';
                floor=double(app.Level.FloorVertices);
                app.Quality=fps.SceneQuality(app.ArenaAxes,fullfile(root,'fps_map_gray.mat'), ...
                    fullfile(root,'fps_plaster_detail.jpg'),fullfile(root,'fps_wall_detail_v3.jpg'),'', ...
                    app.DetailCheck.Value,app.BakedShade.Value);
                app.WorldMesh=app.Quality.Base;app.TextureHandles=app.Quality.Handles;
                app.Navigation=fps.Navigation(fullfile(root,'fps_navigation_v2.mat'));
                app.setupSpawns();
                app.ArenaAxes.Color=[.055 .075 .095];
            end
            set(app.ArenaAxes,'XLim',bounds(1,:),'YLim',bounds(2,:),'ZLim',bounds(3,:));
            xy=[min(floor(:,1:2));max(floor(:,1:2))];
            set(app.MapAxes,'XLim',xy(:,1)','YLim',xy(:,2)');
            set(app.MapFloor,'Vertices',floor(:,1:2),'Faces',reshape(1:size(floor,1),3,[])');
            app.LoadedMode=mode;
            app.LastCamera=[];app.RadarNextUpdate=0;app.NpcVisibilityAt(:)=0;app.NpcVisible(:)=false;
            app.savePreferences();app.layoutGame();
        end

        function unloadMatchMap(app)
            app.GroundContact=[];
            if ~isempty(app.RangeScene),delete(app.RangeScene);app.RangeScene=[];end
            old=app.TextureHandles;
            if ~isempty(old),delete(old(isgraphics(old)));end
            if isgraphics(app.WorldMesh),delete(app.WorldMesh);end
            app.TextureHandles=[];app.WorldMesh=[];app.Quality=[];app.Level=[];app.Navigation=[];
            app.LoadedMode=-1;app.Bots={};app.RespawnPoints=[];app.Spawn=[];app.LastCamera=[];
            if ~isempty(app.Drones),set(app.Drones,'Visible','off');end
        end

        function openHome(app)
            stop(app.GameTimer);stop(app.MenuTimer);app.releaseMouse();
            app.State='home';app.clearRaidMarkers();
            if ~isempty(app.TrialPanel),app.TrialPanel.Visible='off';end
            if ~isempty(app.GridLoot),app.GridLoot.stopInspect();end
            if ~isempty(app.RaidHub),app.RaidHub.Panel.Visible='off';end
            if ~isempty(app.OutOfRaidKit)
                for index=1:3,app.setTemporaryKit(index,app.OutOfRaidKit{index});end
                app.OutOfRaidKit={};app.applyKit();
            end
            if ~isempty(app.LootPanel),app.LootPanel.Visible='off';end
            app.hideWorkbench();
            if ~isempty(app.InventoryWorkshop),app.InventoryWorkshop.Panel.Visible='off';end
            app.UIFigure.WindowButtonMotionFcn=[];app.UIFigure.WindowButtonUpFcn=[];
            if ~isempty(app.LootHint),app.LootHint.Visible='off';end
            if ~isempty(app.ShopPanel),app.ShopPanel.Visible='off';end
            if ~isempty(app.Vitals)
                app.Vitals.setVisible(false);app.clearFeedback();app.KnifeView.suspend(app.Elapsed);
                app.ScopeGroup.Visible='off';app.ScopeAxes.Visible='off';app.MapFrame.Visible='off';
                app.OpticGroup.Visible='off';app.LaserRay.Visible='off';app.Accessories.reset();
                app.AmmoLabel.Visible='off';app.DebugInfo.Visible='off';
            end
            app.unloadMatchMap();app.syncRangeControls();
            app.ArenaAxes.Visible='off';app.Reticle.Visible='off';app.FPSLabel.Visible='off';
            app.SettingsPanel.Visible='off';app.HomePanel.Visible='on';
            app.layoutGame();
        end

        function openHomeSettings(app)
            app.HomePanel.Visible='off';app.SettingsPanel.Visible='on';
            app.State='paused';
            app.selectSettingsPage(1);
            app.ResumeButton.Text='返回主菜单';app.ReturnHomeButton.Visible='off';
            app.SettingsTitle.Position=[24 468 270 34];app.SettingsTitle.Text='设置';
            app.DebugCheck.Enable='off';app.syncRangeControls();
            app.CommandLatch=struct();app.ensureMenuTimer();
        end

        function chooseMode(app,mode)
            app.SettingsTitle.Position=[24 423 572 32];
            app.ModeSelect.Value=mode;
            app.changeMode();
        end

        function setRangeDistance(app,value)
            value=round(value);app.RangeDistanceSlider.Value=value;
            app.RangeDistanceLabel.Text=sprintf('靶板距柜台 %d m',value);
            if ~isempty(app.RangeScene),app.RangeScene.setDistance(value);end
        end

        function syncRangeControls(app)
            practice=~isempty(app.RangeScene);
            state=matlab.lang.OnOffSwitchState(practice);
            app.RangeTargetCount.Enable=state;app.RangeDistanceSlider.Enable=state;
            app.RefillButton.Enable=state;app.DebugMoving.Enable=state;
            app.RangeTargetSpeed.Enable=matlab.lang.OnOffSwitchState(practice && app.DebugMoving.Value);
        end

        function setRangeTargetCount(app,count)
            if isempty(app.RangeScene),return;end
            app.TargetPaths=app.RangeScene.targets(count);
            app.TargetHealth(:)=100;app.RespawnAt(:)=0;
            app.NpcVisibilityAt(:)=0;app.NpcVisible(:)=false;
            set(app.Drones,'Visible','off');
            app.updateDrones();
        end

        function changeRangeDistance(app,value)
            app.setRangeDistance(value);app.storeRange();
        end

        function toggleRangeMotion(app)
            app.syncRangeControls();app.savePreferences();
        end

        function storeRange(app)
            settings=struct('Count',app.RangeTargetCount.Value,'Speed',app.RangeTargetSpeed.Value, ...
                'Distance',app.RangeDistanceSlider.Value);
            if app.Store.Available,app.Store.write('range_training_v1',settings);end
        end

        function restoreRange(app)
            settings=app.Store.read('range_training_v1',struct());
            names={'Count','Speed','Distance'};
            controls={app.RangeTargetCount,app.RangeTargetSpeed,app.RangeDistanceSlider};
            if isstruct(settings)
                for k=1:numel(names)
                    field=names{k};control=controls{k};
                    if ~isfield(settings,field),continue;end
                    value=settings.(field);
                    if isnumeric(value) && isscalar(value) && isfinite(value)
                        control.Value=min(control.Limits(2),max(control.Limits(1),value));
                    end
                end
            end
            app.setRangeDistance(app.RangeDistanceSlider.Value);
            app.syncRangeControls();
        end

        function changeRangeCount(app,value)
            app.setRangeTargetCount(round(value));app.storeRange();
        end


        function makeTargets(app,~)
            root=fileparts(which(class(app)));
            app.Actors=fps.ActorPool(app.ArenaAxes,fullfile(root,'fps_phoenix_v2.mat'),10);
            app.Drones=app.Actors.Groups;
            app.TargetHealth=100*ones(1,10);app.RespawnAt=zeros(1,10);app.ActorTransforms=nan(10,4);
            app.NpcVisibilityAt=zeros(1,10);app.NpcVisible=false(1,10);
        end

        function [fraction,normal] = traceMap(app,origin,destination,hull)
            if ~isempty(app.RangeScene)
                [fraction,normal]=app.RangeScene.trace(origin,destination,hull);return
            end
            level = app.Level;
            delta = destination-origin;
            padding = 0.93*hull+0.035;
            near = min(origin,destination)-padding;
            far = max(origin,destination)+padding;
            candidates = find(all(level.BrushBounds(:,1:3)<=far,2) & ...
                all(level.BrushBounds(:,4:6)>=near,2));
            if hull == 1
                nodes = level.ClipNodes;
            else
                nodes = level.Nodes;
            end
            planes = level.Plane;
            fraction = 1;normal=[0 0 1];
            for brush = candidates'
                local = origin-level.BrushOffsets(brush,:);
                [candidate,faceNormal] = app.traceTree(nodes,planes,level.BrushRoots(brush,hull+1), ...
                    local,delta,0,fraction);
                if candidate<fraction,fraction=candidate;normal=faceNormal;end
                if fraction <= 0
                    break
                end
            end
        end

        function [hit,normal] = traceTree(app,nodes,planes,node,origin,delta,first,last,normal)
            if nargin<9,normal=[0 0 1];end
            hit = last;
            while node >= 0
                row = nodes(node+1,:);
                plane = planes(row(1)+1,:);
                offset = origin*plane(1:3)'-plane(4);
                slope = delta*plane(1:3)';
                a = offset+slope*first;
                b = offset+slope*last;
                front = row(2);
                back = row(3);
                if a >= 0 && b >= 0
                    node = front;
                elseif a < 0 && b < 0
                    node = back;
                else
                    cut = max(first,min(last,-offset/slope));
                    if a < 0
                        [front,back] = deal(back,front);
                    end
                    [near,nearNormal] = app.traceTree(nodes,planes,front,origin,delta,first,cut,normal);
                    if near < cut
                        hit = near;normal=nearNormal;
                        return
                    end
                    first = cut;normal=-sign(slope)*plane(1:3);
                    node = back;
                end
            end
            if node == -2 || node == -6
                hit = first;
            end
        end

        function [position,blocked]=moveHull(app,position,delta,forceStanding)
            if nargin<4,forceStanding=false;end
            limit=false;
            if ~isempty(app.RangeScene) && delta(1)>0 && position(1)+delta(1)>app.RangeScene.PlayerLimit
                delta(1)=max(0,app.RangeScene.PlayerLimit-position(1));limit=true;
                if norm(delta)<1e-10,blocked=true;return;end
            end
            fraction=1;
            if app.CrouchBlend>.75 && ~forceStanding && abs(delta(3))<1e-12
                center=position-[0 0 .72];
                if app.traceMap(center,center+delta,1)>=1
                    position=position+delta;blocked=limit;return
                end
            end
            if app.CrouchBlend>.75 && ~forceStanding
                % Reduced-height player hull, traced at corners and centre.
                offsets=[-.39 -.39 0;-.39 .39 0;.39 -.39 0;.39 .39 0; ...
                    -.39 -.39 1.10;-.39 .39 1.10;.39 -.39 1.10;.39 .39 1.10;0 0 0;0 0 1.10];
                for k=1:size(offsets,1)
                    point=position-[0 0 1.62]+offsets(k,:);
                    fraction=min(fraction,app.traceMap(point,point+delta,0));
                end
            else
                center=position-[0 0 .72];fraction=app.traceMap(center,center+delta,1);
            end
            blocked=fraction<1;
            if blocked,fraction=max(0,fraction-.012/max(.012,norm(delta)));end
            position=position+fraction*delta;blocked=blocked || limit;
        end

        function moveOnMap(app,dt)
            for dimension = 1:2
                delta = zeros(1,3);
                delta(dimension) = dt*app.Velocity(dimension);
                if abs(delta(dimension)) < 0.0001
                    continue
                end
                [position,blocked] = app.moveHull(app.Position,delta);
                if blocked && app.Grounded
                    [up,ceiling] = app.moveHull(app.Position,[0 0 0.46]);
                    if ~ceiling
                        [over,wall] = app.moveHull(up,delta);
                        [down,support] = app.moveHull(over,[0 0 -0.51]);
                        if ~wall && support
                            position = down;
                            blocked = false;
                        end
                    end
                end
                app.Position = position;
                if blocked
                    app.Velocity(dimension) = 0;
                end
            end

            contact=[app.Position app.CrouchBlend>.75];
            if app.Grounded && app.RiseSpeed==0 && isequal(contact,app.GroundContact),return;end

            app.RiseSpeed = app.RiseSpeed-20*dt;
            [app.Position,blocked] = app.moveHull(app.Position,[0 0 dt*app.RiseSpeed]);
            if app.RiseSpeed <= 0 && ~blocked
                [nearGround,supported] = app.moveHull(app.Position,[0 0 -0.035]);
                if supported
                    app.Position = nearGround;
                    blocked = true;
                end
            end
            app.Grounded = blocked && app.RiseSpeed <= 0;
            app.GroundContact=[];
            if app.Grounded && isequal(app.Position,contact(1:3))
                app.GroundContact=contact;
            end
            if blocked
                app.RiseSpeed = 0;
            end
        end


        function startRound(app)
            if app.canRaidBuy(),return;end
            if app.LoadedMode<0,app.openHome();return;end
            if ~isempty(app.MenuTimer),stop(app.MenuTimer);end
            app.UIFigure.WindowButtonMotionFcn=[];app.UIFigure.WindowButtonUpFcn=[];
            if strcmp(app.State,'running'), return; end
            if strcmp(app.Session.Mode,'raid')
                if app.Session.RoundEnded,app.openRaidHub(app.RaidRecap);return;end
            end
            if app.Session.RoundEnded
                app.Session.nextRound();
                app.State='ready';
                app.prepareCombat();
                app.openShop();
                return
            end
            if ~strcmp(app.State,'paused')
                app.clearFeedback();app.CrouchBlend=0;app.ScopeLevel=0;app.KillStreak=0;app.TargetHealth(:)=100;
                set(app.Drones,'Visible','off');
                app.Position = app.Spawn(1:3);
                app.Yaw = app.Spawn(4);
                app.Grounded = true;
                app.Pitch = app.Spawn(5);
                app.RiseSpeed = 0;
                app.Elapsed = 0;app.GunEquipAt=-inf;app.PlayerStepDistance=0;app.BotStepDistances(:)=0;
                if ~isempty(app.Impacts),app.Impacts.clear();end
                app.RadarNextUpdate = 0;
                app.LastCamera = [];
                app.Shots = 0;
                app.Hits = 0;
                app.Score = 0;
                for k = 1:numel(app.Weapons), app.Weapons{k}.reset(); end
                app.TriggerHeld = false;
                app.SwitchUntil = 0;



                app.RespawnAt(:) = 0;
                app.ShotUntil = 0;


                app.Tracer.Visible = 'off';
                app.MuzzleFlash.Visible = 'off';
                app.Reticle.FontColor = [0.86 0.99 1];
                app.Reticle.Text = '+';
                app.updateDrones();
            end
            if ~strcmp(app.Session.Mode,'practice'), app.CombatLive=true; end
            app.ResumeButton.Text='继续游戏';
            if strcmp(app.LootPanel.Visible,'on'),app.LootReopenAt=app.Elapsed+.45;end
            app.LootPanel.Visible='off';app.FPSLabel.Visible='on';
            if ~isempty(app.GridLoot),app.GridLoot.stopInspect();end
            app.LootNextUpdate=0;
            app.ShopPanel.Visible = 'off';
            app.hideWorkbench();
            app.SettingsPanel.Visible = 'off';
            app.HomePanel.Visible='off';app.ArenaAxes.Visible='on';app.MapFrame.Visible='on';
            if ~isempty(app.RangeScene),app.RangeScene.Monitor.Visible='on';end
            app.Reticle.Visible = 'on';
            app.FrameCount = 0;
            app.FrameClock = tic;
            app.FPSLabel.Text = 'FPS --';
            app.State = 'running';
            app.AwaitingGameFocus=false;
            app.HudNextAt=0;app.SuppressFireUntilRelease=true;app.RightHeld=true;
            keepEscape=isfield(app.CommandLatch,'k_escape') && app.CommandLatch.k_escape;
            keepSearch=isfield(app.CommandLatch,'k_e') && app.CommandLatch.k_e;
            app.CommandLatch=struct('k_escape',keepEscape,'k_e',keepSearch);app.InputMask=uint32(0);
            if app.NativeInputReady
                snapshot=app.physicalMask();
                if snapshot>=0
                    app.InputMask=uint32(snapshot);
                    app.EscapeHeld=app.EscapeHeld || logical(bitget(app.InputMask,14));
                end
            end
            app.Keys = struct();
            app.Velocity = [0 0];

            app.DebugInfo.Visible=matlab.lang.OnOffSwitchState(app.DebugEnabled);
            if ~isempty(app.Vitals)
                app.Vitals.setVisible(true);app.Vitals.invalidate();app.updateVitals();
            end
            app.captureMouse();
            app.updateCamera();


            app.LastTick = tic;
            start(app.GameTimer)
        end
        function pauseRound(app,showSettings)
            app.SettingsTitle.Position=[24 423 572 32];
            if nargin<2,showSettings=true;end
            app.ExtractSite=0;
            app.FPSLabel.Visible='on';
            app.LootHint.Visible='off';
            app.State = 'paused';
            stop(app.GameTimer);
            if ~isempty(app.KnifeView)
                if strcmp(app.KnifeView.Mode,'Draw')
                    app.SwitchUntil=app.Elapsed;app.AutoNext=app.Elapsed;
                end
                app.KnifeView.suspend(app.Elapsed);app.LastScopeState=-1;
            end
            if ~isempty(app.Vitals),app.Vitals.setVisible(false);end
            app.clearFeedback();
            app.DebugInfo.Visible='off';
            if ~isempty(app.AmmoLabel),app.AmmoLabel.Visible='off';end
            app.ScopeLevel=0;app.RightHeld=false;app.Accessories.reset();app.updateScope();
            app.LaserRay.Visible='off';
            app.TriggerHeld = false;
            app.updateWeaponInfo();
            app.releaseMouse();
            app.AwaitingGameFocus=false;
            app.Keys = struct();
            app.Velocity = [0 0];
            app.FPSLabel.Text = 'FPS / PAUSED';
            app.Reticle.Visible = 'off';
            app.SettingsPanel.Visible=matlab.lang.OnOffSwitchState(showSettings);
            app.SettingsTitle.Text='暂停';
            app.ResumeButton.Text='继续游戏';app.ReturnHomeButton.Visible='on';
            app.ReturnHomeButton.Text='返回主菜单';
            if strcmp(app.Session.Mode,'raid'),app.ReturnHomeButton.Text='返回个人据点';end
            sandbox=matlab.lang.OnOffSwitchState(~strcmp(app.Session.Mode,'raid'));
            app.DebugCheck.Enable=sandbox;app.syncRangeControls();
            if ~isempty(app.RangeScene),app.RangeScene.Monitor.Visible='off';end
            app.FullscreenCheck.Value = strcmp(app.UIFigure.WindowState,'fullscreen');
            app.ensureMenuTimer();
        end
        function step(app)
            if ~strcmp(app.State,'running')
                return
            end
            dt = toc(app.LastTick);
            app.LastTick = tic;
            input=zeros(1,5);
            if app.MouseCaptured
                input=double(app.Cursor.Sample());
                if input(1)==0
                    app.waitForGameFocus();return
                end
            elseif app.AwaitingGameFocus
                if ~app.resumeGameFocus(app.physicalMask()),return;end
                dt=0;
            end
            if app.MouseCaptured && app.NativeInputReady
                mask=app.physicalMask();
                if mask<0,app.waitForGameFocus();return;end
                app.pollGameplayInput(mask);
            end
            app.Elapsed=app.Elapsed+dt;
            dt=min(dt,.18);
            app.Yaw=app.Yaw-app.Sensitivity*input(2)*app.scopeSensitivity();
            app.Pitch=app.Pitch-app.Sensitivity*input(3)*app.scopeSensitivity();
            if ~strcmp(app.State,'running'),return;end
            held=app.sampleButtons(logical(input(4)),logical(input(5)));


            if app.PlayerRespawnAt>0 && app.Elapsed>=app.PlayerRespawnAt,app.respawnPlayer();end
            if app.Session.Health>0,before=app.Position;app.updatePlayer(dt);app.updateFootsteps(before);end
            if ~strcmp(app.Session.Mode,'practice')
                app.updateCombat(dt);
                if app.Session.RoundEnded, return; end
            else
                app.updateDrones();
            end

            if ~strcmp(app.State,'running'),return;end
            % Service pending sound stages before advancing the magazine state.
            app.updateReloadAudio();
            if app.Session.Health>0,app.processTrigger(held,dt);else,app.TriggerHeld=false;end
            app.ActiveWeapon.update(app.Elapsed);
            if ~app.KnifeEquipped && app.ActiveWeapon.Magazine==0 && app.ActiveWeapon.ReloadEnds==0
                app.ScopeLevel=0;app.ActiveWeapon.reload(app.Elapsed);
            end
            app.updateCamera();app.Impacts.update(app.Elapsed);
            if app.Elapsed>=app.TracerUntil && strcmp(app.Tracer.Visible,'on'),app.Tracer.Visible='off';end


            if app.Elapsed >= app.ShotUntil && app.FeedbackPending
                app.FeedbackPending=false;
                app.Tracer.Visible = 'off';
                app.MuzzleFlash.Visible = 'off';
                app.Reticle.FontColor = [0.86 0.99 1];
                app.Reticle.Text = '+';
            end
            app.updateFeedback();app.updateWeaponEffects();
            app.updateAmmoHUD();app.updateVitals();
            if strcmp(app.Session.Mode,'raid'),app.updateLoot();end
            if ~strcmp(app.State,'running'),return;end
            % Return to the UI event loop so MATLAB can present the queued graphics updates.
            app.FrameCount = app.FrameCount+1;
            interval = toc(app.FrameClock);
            if interval >= 0.5
                app.LastFPS = app.FrameCount/interval;
                app.FPSLabel.Text = sprintf('FPS %5.1f', app.LastFPS);  
                app.FrameCount = 0;
                app.FrameClock = tic;
            end
        end
        function definition=movementDefinition(app)
            definition=app.ActiveWeapon.Definition;
            if app.KnifeEquipped
                definition.MaxSpeed=6.25;
                definition.WalkingSpeed=6.25*.52;
                definition.CrouchSpeed=6.25*.34;
                definition.ScopedSpeed=6.25;
            end
        end

        function updatePlayer(app,dt)
            definition=app.movementDefinition();
            steps=max(1,ceil(dt/.016));small=dt/steps;
            for iteration=1:steps
                turn=app.keyDown('leftarrow')-app.keyDown('rightarrow');tilt=app.keyDown('uparrow')-app.keyDown('downarrow');
                app.Yaw=app.Yaw+1.9*turn*small;app.Pitch=max(-1.3,min(1.3,app.Pitch+1.35*tilt*small));
                crouch=app.keyDown('shift');
                if ~crouch && app.CrouchBlend>.1
                    center=app.Position-[0 0 .72];
                    if app.traceMap(center,center+[0 0 .01],1)<.99,crouch=true;end
                end
                app.CrouchBlend=double(crouch)+(app.CrouchBlend-double(crouch))*exp(-small*14);
                forward=[cos(app.Yaw) sin(app.Yaw)];right=[forward(2) -forward(1)];
                wish=(app.keyDown('w')-app.keyDown('s'))*forward+(app.keyDown('d')-app.keyDown('a'))*right;
                app.Velocity=fps.Movement.velocity(app.Velocity,wish,small,app.Grounded,app.keyDown('control'), ...
                    app.CrouchBlend,definition,app.ScopeLevel>0 && ~app.KnifeEquipped);
                if app.Elapsed<app.HitSlowUntil,app.Velocity=app.Velocity*exp(-small*1.6);end
                app.moveOnMap(small);
            end
        end

        function updateCamera(app)
            if app.ActiveWeaponIndex==4 && (app.ActiveWeapon.ReloadEnds>0 || app.ActiveWeapon.Magazine==0)
                app.ScopeLevel=0;
            end
            if app.ActiveWeapon.ReloadEnds>0 || app.ActiveWeapon.Magazine==0
                app.Accessories.reset();
            end
            [direction,right,up] = app.aimDirection();
            ax = app.ArenaAxes;
            eye=app.eyePosition();fov=app.currentFov();
            camera = [eye direction fov];
            if isempty(app.LastCamera) || max(abs(camera-app.LastCamera)) > 1e-7
                set(ax,'CameraPosition',eye,'CameraTarget',eye+6*direction, ...
                    'CameraViewAngle',camera(7));
                app.LastCamera = camera;
            end
            if app.Elapsed >= app.RadarNextUpdate
            arrow = [2.55 0; -1.35 1.20; -1.35 -1.20];
            heading = [cos(app.Yaw) sin(app.Yaw); -sin(app.Yaw) cos(app.Yaw)];
            corners = arrow*heading+app.Position(1:2);
            set(app.FloorMapPlayer,'XData',corners(:,1),'YData',corners(:,2))
            app.RadarNextUpdate = app.Elapsed+0.1;
            end
            app.updateRifle(direction,right,up);

            app.updateScope();
        end

        function [direction,right,up] = aimDirection(app,when)
            if nargin<2,when=app.Elapsed;end
            recoil=app.ActiveWeapon.recoil(when);
            sway=fps.OpticSetup.sway(when,app.opticBlend(when),norm(app.Velocity),app.CrouchBlend);
            yaw=app.Yaw+recoil(2)+sway(2);pitch=min(1.4,max(-1.4,app.Pitch+recoil(1)+sway(1)));
            direction = [cos(yaw)*cos(pitch) sin(yaw)*cos(pitch) sin(pitch)];
            right = [sin(yaw) -cos(yaw) 0];
            up = cross(right,direction);
        end

        function updateDrones(app)
            if ~strcmp(app.Session.Mode,'practice'),app.renderBots();return;end
            targetCount=size(app.TargetPaths,1);
            moving=app.DebugMoving.Value;speed=app.RangeTargetSpeed.Value;
            reducedWalk=targetCount>=8;
            offset=moving*.45*sin(app.Elapsed*speed/.45);
            poseSpacing=app.Actors.Data.WalkStride/(4*max(1,targetCount));
            for k=1:targetCount
                center=app.TargetPaths(k,1:3)+[0 offset 0];
                if app.Elapsed<app.RespawnAt(k)
                    if app.Drones(k).Visible=='on',app.Drones(k).Visible='off';end
                    continue
                end
                if app.TargetHealth(k)<=0,app.TargetHealth(k)=100;end
                heading=atan2(app.Position(2)-center(2),app.Position(1)-center(1));
                app.setActorTransform(k,center,heading);
                if app.actorVisible(k,center+[0 0 .9])
                    distance=.64*speed*app.Elapsed;
                    if reducedWalk,distance=distance+(k-1)*poseSpacing;end
                    app.Actors.pose(k,distance,moving,false,norm(center-app.Position),reducedWalk);
                end
            end
        end

        function fire(app,when,heavy)
            if nargin<2,when=app.Elapsed;end
            if nargin<3,heavy=false;end
            if ~strcmp(app.State,'running') || app.Session.Health<=0 || when<app.SwitchUntil,return;end
            melee=app.KnifeEquipped;
            if melee
                if ~app.KnifeView.attack(when,heavy),return;end
                app.Sound.playKnife();
            else
                if ~app.ActiveWeapon.fire(when),return;end
                app.Sound.playShot(app.ActiveWeaponIndex);app.KnifeView.shoot(when);
            end
            app.Shots=app.Shots+1;
            [direction,right,up]=app.aimDirection(when);
            if melee,reach=2.2;
            else
                optic=app.opticBlend(when)>=.96;
                shot=app.ActiveWeapon.sampleShot(when,norm(app.Velocity),app.Grounded,app.CrouchBlend>.5,app.ScopeLevel>0 || optic);
                if ~optic
                    direction=direction+shot.Offset(1)*right+shot.Offset(2)*up;direction=direction/norm(direction);
                end
                reach=120;
            end
            origin=app.eyePosition();
            [fraction,normal]=app.traceMap(origin,origin+reach*direction,0);
            distance=reach*fraction;hit=0;region='';
            for index=1:numel(app.Drones)
                if ~strcmp(app.Session.Mode,'practice')
                    if index>numel(app.Bots) || app.Bots{index}.Health<=0 || app.Elapsed<app.Bots{index}.InvulnerableUntil,continue;end
                    bot=app.Bots{index};c=cos(bot.Heading);s=sin(bot.Heading);center=bot.Position-[0 0 1.62];
                    matrix=[c -s 0 center(1);s c 0 center(2);0 0 1 center(3);0 0 0 1];
                else
                    if index>size(app.TargetPaths,1) || app.Elapsed<app.RespawnAt(index),continue;end
                    matrix=app.Drones(index).Matrix;
                end
                % Immutable original mesh BVHs and the live rigid/leg transforms.
                [candidate,part]=app.Actors.trace(index,matrix,origin,direction,distance);
                if ~isempty(part),distance=candidate;hit=index;region=part;end
            end
            color=[1 .77 .36];
            if hit>0
                damage=ceil(app.ActiveWeapon.damage(region,distance,true));
                if melee
                    damage=40;if strcmp(region,'head'),damage=80;end
                    if heavy,damage=65;if strcmp(region,'head'),damage=100;end;end
                end
                killed=false;
                if ~strcmp(app.Session.Mode,'practice')
                    killed=app.Bots{hit}.damage(damage);health=app.Bots{hit}.Health;
                    if killed
                        app.Session.awardKill();
                        if strcmp(app.Session.Mode,'deathmatch'),app.Bots{hit}.RespawnAt=app.Elapsed+3;end
                    end
                else
                    app.TargetHealth(hit)=max(0,app.TargetHealth(hit)-damage);health=app.TargetHealth(hit);
                    killed=health<=0;
                    if killed,app.RespawnAt(hit)=app.Elapsed+3;end
                end
                app.Hits=app.Hits+1;app.LastHitRegion=region;app.LastHitDamage=damage;
                app.HitInfo.Text=sprintf('%s  -%d  |  HP %d',upper(region),damage,health);
                app.HitInfo.Visible='on';app.HitUntil=app.Elapsed+.85;
                app.Reticle.Text='×';color=[.42 1 .72];
                if strcmp(region,'head'),color=[1 .58 .38];app.Sound.playHeadshot();end
                if killed
                    app.Drones(hit).Visible='off';app.Score=app.Score+100;
                    app.registerKill(strcmp(region,'head'));
                end
            end
            if hit==0 && fraction<1 && ~melee
                point=origin+distance*direction;
                app.Impacts.add(point,normal,app.Elapsed);
                if ~isempty(app.RangeScene),app.RangeScene.record(point,normal);end
            end
            trace=[app.Muzzle;app.Muzzle+min(.75,distance)*direction];app.TracerUntil=app.Elapsed+.035;
            set(app.Tracer,'XData',trace(:,1),'YData',trace(:,2),'ZData',trace(:,3),'Visible','on');
            if app.ScopeLevel==0 && ~melee,app.MuzzleFlash.Visible='on';end
            if melee,app.Tracer.Visible='off';end
            if ~melee
                if app.ActiveWeaponIndex==4,app.ScopeLevel=0;app.LastCamera=[];end
                if app.ActiveWeapon.Magazine==0,app.ActiveWeapon.reload(when);end
            end
            app.Reticle.FontColor=color;app.ShotUntil=app.Elapsed+.075;app.FeedbackPending=true;

        end

        function reload(app)
            if strcmp(app.State,'running') && ~app.KnifeEquipped
                app.ScopeLevel=0;app.AutoNext=app.Elapsed;
                app.ActiveWeapon.reload(app.Elapsed);
            end
        end

        function updateFootsteps(app,before)
            travel=norm(app.Position(1:2)-before(1:2));
            if ~app.Grounded || app.CrouchBlend>.5 || app.keyDown('control') || travel>.8 || norm(app.Velocity)<2.2
                app.PlayerStepDistance=0;return
            end
            app.PlayerStepDistance=app.PlayerStepDistance+travel;
            if app.PlayerStepDistance>=1.6 && app.Elapsed-app.LastFootAt>=.26
                app.PlayerStepDistance=mod(app.PlayerStepDistance,1.6);app.FootIndex=app.FootIndex+1;app.LastFootAt=app.Elapsed;
                app.Sound.playStep(app.FootIndex,0);
            end
        end

        function down = keyDown(app,key)
            down = isfield(app.Keys,key) && app.Keys.(key);
        end
    end

    methods (Access = private)
        function pressKey(app,key)
            if ~isempty(app.ContainerLock),app.ContainerLock.key(key);return;end
            if ~isempty(app.TrialPanel) && strcmp(app.TrialPanel.Visible,'on')
                if strcmp(key,'escape'),app.closeTrialSummary();end
                return
            end
            if ~isempty(app.InventoryWorkshop) && strcmp(app.InventoryWorkshop.Panel.Visible,'on')
                if any(strcmp(key,{'escape','tab','b','f','r','f11'}))
                    field=['k_' key];
                    if isfield(app.CommandLatch,field) && app.CommandLatch.(field),return;end
                    app.CommandLatch.(field)=true;
                    if any(strcmp(key,{'escape','tab','b'})),app.closeInventoryWorkshop();
                    elseif strcmp(key,'f11'),app.toggleFullscreen();
                    else,app.InventoryWorkshop.View.key(key);end
                end
                return
            end
            if strcmp(key,'o'),return;end
            if strcmp(key,'escape') && ~isempty(app.RaidTransitionClock) && ...
                    toc(app.RaidTransitionClock)-app.RaidEscapeAt<.35,return;end
            if ~isempty(app.RaidHub) && strcmp(app.State,'hub')
                app.RaidHub.key(key);return
            end
            if any(strcmp(key,{'e','tab'})) && ~strcmp(app.Session.Mode,'raid'),return;end
            if ~isempty(app.GridLoot) && strcmp(app.LootPanel.Visible,'on') && strcmp(key,'escape')
                if isfield(app.CommandLatch,'k_escape') && app.CommandLatch.k_escape,return;end
                app.CommandLatch.k_escape=true;app.startRound();return
            end
            if app.LoadedMode<0 && ~any(strcmp(key,{'escape','f11'})),return;end
            if any(strcmp(key,{'f','r'})) && ~isempty(app.LootPanel) && strcmp(app.LootPanel.Visible,'on')
                if isfield(app.CommandLatch,['k_' key]) && app.CommandLatch.(['k_' key]),return;end
                app.CommandLatch.(['k_' key])=true;app.GridLoot.key(key);return
            end
            if any(strcmp(key,{'b','escape','f11','e','tab','o','f2','f6','v','q','r','space','1','2','3','4'}))
                if isfield(app.CommandLatch,['k_' key]) && app.CommandLatch.(['k_' key]), return; end
                app.CommandLatch.(['k_' key])=true;
            end
            if ~isempty(app.Workbench) && strcmp(app.Workbench.Panel.Visible,'on')
                if any(strcmp(key,{'escape','b'}))
                    if ~app.Workbench.closePopup(),app.closeWorkbench();end
                elseif strcmp(key,'f11'),app.toggleFullscreen();end
                return
            end
            if ~isempty(app.ShopPanel) && strcmp(app.ShopPanel.Visible,'on')
                if any(strcmp(key,{'escape','b'})),app.closeShop();
                elseif strcmp(key,'f11'),app.toggleFullscreen();end
                return
            end
            if strcmp(key,'f2') && ~strcmp(app.Session.Mode,'raid'),app.setDebugMode(~app.DebugEnabled);return;end
            if strcmp(key,'f6') && ~strcmp(app.Session.Mode,'raid'),app.refillDebug();return;end
            if strcmp(key,'q') && strcmp(app.State,'running'),app.toggleKnife();return;end
            if strcmp(key,'v'),app.cycleScope();return;end
            if strcmp(key,'tab')
                app.openLoot(0);return
            end
            if strcmp(key,'e')
                app.searchLoot();return
            end
            if strcmp(key,'b')
                app.openShop(); return
            end
            if strcmp(key,'f11')
                app.toggleFullscreen();
                return
            end
            if strcmp(key,'escape')
                if strcmp(app.State,'running')
                    app.pauseRound();
                elseif strcmp(app.State,'paused')
                    app.startRound();
                end
                return
            end
            if strcmp(key,'return') && ~strcmp(app.State,'running')
                app.startRound();
                return
            end
            if ~strcmp(app.State,'running')
                return
            end
            switch key
                case {'w','a','s','d','leftarrow','rightarrow','uparrow','downarrow','shift','control','c'}
                    app.Keys.(key) = true;
                case 'f'
                    if ~app.keyDown('f')
                        app.Keys.f = true;
                        if app.SuppressFireUntilRelease,return;end
                        app.fire();app.TriggerHeld=true;app.AutoNext=app.Elapsed+app.ActiveWeapon.Definition.Interval;
                    end
                case {'1','2','3'}
                    app.selectSlot(str2double(key));
                case 'r'
                    app.reload();
                case 'space'
                    if app.Grounded
                        app.Grounded = false;
                        app.RiseSpeed = 7.55;
                    end
                case {'comma','period'}
                    change = 1.15^(2*strcmp(key,'period')-1);
                    app.setSensitivity(app.Sensitivity*change/0.0025);

            end
        end
        function releaseKey(app,key)
            if isfield(app.CommandLatch,['k_' key]), app.CommandLatch.(['k_' key])=false; end
            if isfield(app.Keys,key)
                app.Keys.(key) = false;
            end
        end

        function mouseDown(app)
            if strcmp(app.State,'running') && strcmp(app.UIFigure.SelectionType,'alt')
                if ~app.MouseCaptured,app.secondaryAction();end
                return
            end
            if ~strcmp(app.State,'running') || ~any(strcmp(app.UIFigure.SelectionType,{'normal','open'}))
                return
            end
            if app.MouseCaptured
                % Captured gameplay buttons are handled by Cursor.Sample only.
                return
            end
            point = app.UIFigure.CurrentPoint;
            bounds = app.ArenaAxes.Position;
            if all(point >= bounds(1:2)) && all(point <= bounds(1:2)+bounds(3:4))
                app.captureMouse();
            end
        end

        function captureMouse(app)
            if isempty(app.Cursor)
                return
            end
            bounds = app.ArenaAxes.Position;
            sizeInPixels = app.UIFigure.Position(3:4);
            left = bounds(1)/sizeInPixels(1);
            right = (bounds(1)+bounds(3))/sizeInPixels(1);
            top = 1-(bounds(2)+bounds(4))/sizeInPixels(2);
            bottom = 1-bounds(2)/sizeInPixels(2);
            app.MouseCaptured = logical(app.Cursor.Capture(app.UIFigure.Name,left,top,right,bottom));
            if app.MouseCaptured
                app.SuppressFireUntilRelease=true;app.RightHeld=true;
                app.Keys = struct();
                app.UIFigure.Pointer = 'custom';

            end
        end

        function releaseMouse(app)
            if ~isempty(app.Cursor)
                app.Cursor.Release();
            end
            app.MouseCaptured = false;
            app.UIFigure.Pointer = 'arrow';
        end

        function closeGame(app)
            app.releaseMouse();
            delete(app)
        end









        function setSensitivity(app,value)
            value = min(4.8,max(0.01,value));
            app.Sensitivity = value*0.0025;
            app.SensitivityField.Value = value;
            app.SensitivitySlider.Value = value;
        end

        function layoutGame(app)
            bounds = app.UIFigure.Position(3:4);
            app.ArenaAxes.Position = [0 0 bounds];
            app.Reticle.Position = [(bounds(1)-34)/2 (bounds(2)-36)/2 34 36];
            app.FPSLabel.Position = [bounds(1)-165 bounds(2)-36 150 25];
            % Enlarged radar layout is set by layoutCombatUI below.
            app.SettingsPanel.Position = [(bounds(1)-620)/2 (bounds(2)-520)/2 620 520];
            app.HomePanel.Position=[0 0 bounds];
            app.layoutLocks();
            side=max(bounds);
            app.HomeNavigation.Position=[round((bounds-side)/2) side side];
            app.HomeCard.Position=[max(0,round((bounds(1)-408)/2)) max(0,round((bounds(2)-452)/2)) 408 452];
            if ~isempty(app.RaidHub),app.RaidHub.layout();end
            if ~isempty(app.LootPanel)
                app.LootPanel.Position=[max(0,(bounds(1)-1000)/2) max(0,(bounds(2)-610)/2) 1000 610];
                app.LootHint.Position=[(bounds(1)-560)/2 bounds(2)/2+40 560 30];
            end
            app.FullscreenCheck.Value = strcmp(app.UIFigure.WindowState,'fullscreen');
            app.layoutCombatUI();
            if ~isempty(app.ShopPanel)
                app.layoutShop(bounds);
            end
            if ~isempty(app.InventoryWorkshop),app.InventoryWorkshop.layout(bounds);end
            if strcmp(app.WorkbenchPanel.Visible,'on'),app.Workbench.layout(bounds);end
            if ~isempty(app.RangeScene),app.RangeScene.layout(bounds);end
            if app.MouseCaptured
                app.releaseMouse();
                app.captureMouse();
            end
        end

        function toggleFullscreen(app)
            recapture = app.MouseCaptured;
            app.releaseMouse();
            if strcmp(app.UIFigure.WindowState,'fullscreen')
                app.UIFigure.WindowState = 'normal';
            else
                app.UIFigure.WindowState = 'fullscreen';
            end
            drawnow nocallbacks
            app.layoutGame();
            if recapture && strcmp(app.State,'running')
                app.captureMouse();
            end
            app.FrameCount = 0;
            app.FrameClock = tic;
            app.savePreferences();
        end

        function initWeapons(app)
            app.Session = fps.Session('practice');app.Session.enableSlots();
            definitions = fps.weaponCatalog('models');
            for k=1:numel(definitions)
                definitions(k).ReloadTime=definitions(k).ReloadTime/app.ActionSpeed;
            end
            app.Weapons = cell(1,numel(definitions));
            for k = 1:numel(definitions)
                app.Weapons{k} = fps.Weapon(definitions(k));
                app.Weapons{k}.setInfiniteReserve(true);
            end
            app.ActiveWeapon = app.Weapons{1};
        end

        function equipWeapon(app,index)
            if ~app.Session.Owned(index),app.Session.setMessage('主武器空缺：B 选择武器');return;end
            if index==app.ActiveWeaponIndex && ~app.KnifeEquipped
                if ~isempty(app.KnifeView) && app.KnifeView.Kind~=index
                    app.KnifeView.select(index,app.Elapsed);
                    app.SwitchUntil=app.Elapsed+app.KnifeView.drawDuration(index);
                    app.AutoNext=app.SwitchUntil;
                end
                return
            end
            app.KnifeEquipped=false;app.ScopeLevel=0;app.Accessories.reset();app.ActiveWeapon.cancelReload();
            app.ActiveWeaponIndex=index;app.ActiveWeapon=app.Weapons{index};app.SwitchUntil=app.Elapsed+app.KnifeView.drawDuration(index);
            app.AutoNext=app.SwitchUntil;app.HudNextAt=0;app.ReloadAudioEnd=0;
            app.MuzzleFlash.Visible='off';app.Tracer.Visible='off';
            if ~isempty(app.KnifeView),app.KnifeView.select(index,app.Elapsed);end
            if ~isempty(app.Sound),app.Sound.playEquip(2+(index==1));end
            app.LastScopeState=-1;app.LastCamera=[];app.updateCamera();app.updateWeaponInfo();
        end

        function selectSlot(app,slot)
            if slot==3
                if ~app.KnifeEquipped,app.toggleKnife();end
            elseif slot==2
                app.equipWeapon(1);
            else
                index=app.Session.primary();
                if isempty(index),app.Session.setMessage('主武器空缺：按 B 购买，F2 可免费试枪');
                else,app.equipWeapon(index);end
            end
        end

        function updateWeaponInfo(app)
            if isempty(app.ActiveWeapon),return;end
            app.SettingsTitle.Text=sprintf('%s %d / ∞ | HP %d  甲 %d', ...
                app.ActiveWeapon.Definition.Name,app.ActiveWeapon.Magazine,app.Session.Health,round(app.Session.Armor));
        end
        function buildShop(app)
            ink=[21 35 48]/255;slate=[30 48 63]/255;gold=[242 193 113]/255;white=[.94 .95 .92];
            app.ShopPanel=fps.designControl(app.UIFigure,'EquipmentShopPanel',@uipanel,'Visible','off','Position',[60 62 888 520], ...
                'BackgroundColor',ink,'BorderType','none','AutoResizeChildren','off');
            fps.designControl(app.ShopPanel,'EquipmentShopTitle',@uilabel,'Position',[24 454 230 44],'Text','装备商店', ...
                'FontSize',26,'FontColor',white,'FontWeight','bold');
            app.ShopMoney=fps.designControl(app.ShopPanel,'EquipmentShopMoney',@uilabel,'Position',[492 454 242 44], ...
                'HorizontalAlignment','right','FontSize',18,'FontColor',gold,'FontWeight','bold');
            app.ShopBack=fps.designControl(app.ShopPanel,'EquipmentShopBack',@uibutton,'Position',[758 456 106 40],'Text','返回 [Esc]', ...
                'FontSize',14,'BackgroundColor',slate,'FontColor',white,'ButtonPushedFcn',@(~,~)app.closeShop());
            app.ShopCategory=fps.designControl(app.ShopPanel,'EquipmentShopCategory',@uidropdown,'Position',[24 407 164 36],'FontSize',14, ...
                'Items',{'全部装备','手枪','步枪','狙击枪'},'ItemsData',{'All','Pistol','Rifle','Sniper'}, ...
                'ValueChangedFcn',@(~,~)app.filterShop());
            app.ShopCompare=fps.designControl(app.ShopPanel,'EquipmentShopCompare',@uilabel,'Position',[212 405 652 40], ...
                'FontSize',14,'FontColor',white,'WordWrap','on');
            catalog=fps.weaponCatalog('models');
            app.ShopCards=gobjects(1,4);app.ShopButtons=gobjects(1,4);app.ShopDetails=gobjects(1,4);
            app.ShopPreviewAxes=gobjects(1,4);
            for k=1:4
                card=fps.designControl(app.ShopPanel,sprintf('EquipmentShopCard%d',k),@uipanel,'Position',[24+(k-1)*212 144 204 246], ...
                    'BackgroundColor',slate,'BorderColor',slate,'AutoResizeChildren','off');
                app.ShopCards(k)=card;
                fps.designControl(card,sprintf('EquipmentShopWeapon%d',k),@uilabel,'Position',[12 203 180 28],'Text',catalog(k).Name, ...
                    'FontSize',19,'FontWeight','bold','FontColor',white);
                plate=fps.designControl(card,sprintf('EquipmentShopPlate%d',k),@uipanel,'Position',[8 94 188 104],'BackgroundColor',[.75 .80 .77], ...
                    'BorderType','none');
                ax=fps.designControl(plate,sprintf('EquipmentShopPreview%d',k),@uiaxes,'Position',[0 0 188 104],'Color','none','PositionConstraint','innerposition');
                app.ShopPreviewAxes(k)=ax;
                axis(ax,'off');disableDefaultInteractivity(ax);ax.Toolbar.Visible='off';
                ax.PickableParts='none';ax.HitTest='off';
                mesh=app.MeshLibrary.(catalog(k).MeshKey);
                patch(ax,'Vertices',mesh.Vertices,'Faces',mesh.Faces,'FaceVertexCData',mesh.Colors, ...
                    'FaceColor','flat','EdgeColor','none','PickableParts','none','HitTest','off');
                axis(ax,'equal');axis(ax,'tight');view(ax,[18 12]);camzoom(ax,.82);
                app.ShopDetails(k)=fps.designControl(card,sprintf('EquipmentShopDetails%d',k),@uilabel,'Position',[12 49 180 42], ...
                    'FontSize',13,'FontColor',white);
                app.ShopButtons(k)=fps.designControl(card,sprintf('EquipmentShopSelect%d',k),@uibutton,'Position',[8 8 188 36],'Text','选择装备', ...
                    'FontSize',14,'BackgroundColor',ink,'FontColor',white, ...
                    'ButtonPushedFcn',@(~,~)app.inspectWeapon(k));
            end
            app.ShopPrize=fps.designControl(app.ShopPanel,'EquipmentShopPrize',@uiimage,'Position',[24 54 64 64],'ScaleMethod','fit','Visible','off');
            app.ShopSlots=fps.designControl(app.ShopPanel,'EquipmentShopSlots',@uilabel,'Position',[96 100 768 28], ...
                'FontSize',14,'FontColor',white);
            app.ShopMessage=fps.designControl(app.ShopPanel,'EquipmentShopMessage',@uilabel,'Position',[96 64 768 32], ...
                'FontSize',14,'FontColor',gold,'WordWrap','on');
            app.ShopArmor=fps.designControl(app.ShopPanel,'EquipmentShopArmor',@uibutton,'Position',[24 16 124 40],'Text','护甲 $650', ...
                'FontSize',14,'BackgroundColor',slate,'FontColor',white,'ButtonPushedFcn',@(~,~)app.purchaseArmor());
            app.ShopLabs(1)=fps.designControl(app.ShopPanel,'EquipmentShopInventory',@uibutton,'Position',[156 16 136 40],'Text','背包实验', ...
                'FontSize',14,'BackgroundColor',slate,'FontColor',white,'ButtonPushedFcn',@(~,~)app.openInventoryWorkshop());
            app.ShopLabs(2)=fps.designControl(app.ShopPanel,'EquipmentShopWorkbench',@uibutton,'Position',[300 16 136 40],'Text','打开军械库','Interruptible','off','BusyAction','cancel', ...
                'FontSize',14,'BackgroundColor',slate,'FontColor',white,'ButtonPushedFcn',@(~,~)app.openWorkbench());
            app.ShopPurchase=fps.designControl(app.ShopPanel,'EquipmentShopPurchase',@uibutton,'Position',[464 16 196 40],'Tag','shop-confirm', ...
                'FontSize',15,'FontWeight','bold','BackgroundColor',gold,'FontColor',ink, ...
                'ButtonPushedFcn',@(~,~)app.purchase(app.SelectedShopWeapon));
            app.DeployButton=fps.designControl(app.ShopPanel,'EquipmentShopDeploy',@uibutton,'Position',[668 16 196 40],'Text','开始行动', ...
                'FontSize',15,'FontWeight','bold','BackgroundColor',[.70 .84 .76],'FontColor',ink, ...
                'Visible','off','ButtonPushedFcn',@(~,~)app.deployRaid());
            app.ShopLayoutControls=app.ShopPanel.Children;
            app.ShopLayoutPositions=cell2mat(get(app.ShopLayoutControls,{'Position'}));
            app.ShopCardControls=cell(1,numel(app.ShopCards));
            app.ShopCardPositions=cell(1,numel(app.ShopCards));
            for k=1:numel(app.ShopCards)
                app.ShopCardControls{k}=app.ShopCards(k).Children;
                app.ShopCardPositions{k}=cell2mat(get(app.ShopCardControls{k},{'Position'}));
            end
            app.layoutShop(app.UIFigure.Position(3:4));
            app.refreshShop();
        end

        function layoutShop(app,bounds)
            size=[888 520];
            scale=min([1 bounds./size]);
            content=round(scale*size);
            app.ShopPanel.Position=[max([0 0],round((bounds-content)/2)) content];
            positions=round(scale*app.ShopLayoutPositions);
            set(app.ShopLayoutControls,{'Position'},num2cell(positions,2));
            for k=1:numel(app.ShopCards)
                positions=round(scale*app.ShopCardPositions{k});
                set(app.ShopCardControls{k},{'Position'},num2cell(positions,2));
                ax=app.ShopPreviewAxes(k);
                ax.InnerPosition=[5 5 max([1 1],ax.Parent.Position(3:4)-10)];
            end
        end

        function filterShop(app)
            catalog=fps.weaponCatalog();
            shown=find(strcmp(app.ShopCategory.Value,'All') | strcmp({catalog.Category},app.ShopCategory.Value));
            set(app.ShopCards,'Visible','off');
            for slot=1:numel(shown)
                card=app.ShopCards(shown(slot));
                row=app.ShopLayoutControls==card;
                app.ShopLayoutPositions(row,1)=24+212*(slot-1);
                card.Visible='on';
            end
            app.layoutShop(app.UIFigure.Position(3:4));
            index=app.SelectedShopWeapon;
            if ~ismember(index,shown),index=shown(1);end
            app.inspectWeapon(index);
        end

        function inspectWeapon(app,index)
            app.SelectedShopWeapon=index;
            selected=app.Weapons{index}.Definition;active=app.ActiveWeapon.Definition;
            if index==app.ActiveWeaponIndex && ~app.KnifeEquipped
                app.ShopCompare.Text=[selected.Name '  已装备'];
            else
                app.ShopCompare.Text=sprintf('%s 相对 %s   伤害 %+d   弹匣 %+d   换弹 %+.2fs', ...
                    selected.Name,active.Name,selected.BodyDamage-active.BodyDamage, ...
                    selected.Capacity-active.Capacity,selected.ReloadTime-active.ReloadTime);
            end
            gold=[242 193 113]/255;white=[.94 .95 .92];ink=[21 35 48]/255;slate=[30 48 63]/255;
            for k=1:numel(app.ShopCards)
                if k==index
                    app.ShopCards(k).BorderColor=gold;
                    set(app.ShopButtons(k),'Text','已选中','BackgroundColor',gold,'FontColor',ink);
                else
                    app.ShopCards(k).BorderColor=slate;
                    set(app.ShopButtons(k),'Text','选择装备','BackgroundColor',ink,'FontColor',white);
                end
            end
            free=app.Session.UnlimitedMoney || app.Session.Debug || any(strcmp(app.Session.Mode,{'deathmatch','practice'}));
            activeSlot=index==app.ActiveWeaponIndex && ~app.KnifeEquipped;
            if activeSlot,label='已装备';
            elseif app.Session.Owned(index),label='装备所选武器';
            elseif free,label='免费装备';
            elseif selected.Price>app.Session.Money,label=sprintf('还差 $%d',selected.Price-app.Session.Money);
            else,label=sprintf('购买并装备  $%d',selected.Price);end
            affordable=app.Session.Owned(index) || free || selected.Price<=app.Session.Money;
            set(app.ShopPurchase,'Text',label,'Enable',matlab.lang.OnOffSwitchState(~activeSlot && affordable));
        end

        function openShop(app)
            if app.LoadedMode<0 || app.Session.Health<=0,return;end
            if strcmp(app.Session.Mode,'raid') && ~app.canRaidBuy(),return;end
            if strcmp(app.ShopPanel.Visible,'on'),app.closeShop();return;end
            app.ShopReturnToGame=strcmp(app.State,'running');
            if app.ShopReturnToGame,app.pauseRound();end
            app.LootPanel.Visible='off';app.SettingsPanel.Visible='off';app.ShopPanel.Visible='on';
            app.ShopCategory.Value='All';app.SelectedShopWeapon=app.ActiveWeaponIndex;
            app.refreshShop();app.filterShop();app.ensureMenuTimer();
        end

        function closeShop(app)
            if app.canRaidBuy(),app.openRaidHub('');return;end
            app.ShopPanel.Visible='off';
            if app.ShopReturnToGame,app.startRound();
            else,app.SettingsPanel.Visible='on';end
        end

        function yes=canRaidBuy(app)
            yes=strcmp(app.Session.Mode,'raid') && strcmp(app.State,'raid-prep');
        end

        function openWorkbench(app)
            if app.LoadedMode<0 || strcmp(app.WorkbenchPanel.Visible,'on'),return;end
            if strcmp(app.Session.Mode,'raid') && ~app.canRaidBuy(),return;end
            app.WorkbenchReturnToShop=strcmp(app.ShopPanel.Visible,'on');
            if isempty(app.Workbench)
                app.Workbench=fps.InlineLoadoutPanel(app.UIFigure,app.MeshLibrary.AK, ...
                    @()app.closeWorkbench(),app.KitModel,app.Accessories,@()app.applyKit(), ...
                    @(trial)app.recordTrial(trial),@()app.openTrialSummary(),app,app.Armory);
            end
            if app.WorkbenchReturnToShop && app.SelectedShopWeapon<=3
                app.WorkbenchWeapon.Value=app.SelectedShopWeapon;
                app.WorkbenchWeapon.ValueChangedFcn(app.WorkbenchWeapon,[]);
            end
            if app.canRaidBuy()
                app.Workbench.setRaidInstall(@(index,config,quote)app.buyRaidKit(index,config,quote));
            else
                app.Workbench.setRaidInstall([]);
            end
            app.Workbench.layout(app.UIFigure.Position(3:4));
            app.WorkbenchBackdrop=[app.ArenaAxes.Children;app.ScopeAxes.Children;app.MapFrame;app.FPSLabel];
            app.WorkbenchVisibility=get(app.WorkbenchBackdrop,{'Visible'});
            set(app.WorkbenchBackdrop,'Visible','off');
            app.ShopPanel.Visible='off';app.SettingsPanel.Visible='off';
            children=app.UIFigure.Children;
            app.UIFigure.Children=[app.WorkbenchPanel;children(children~=app.WorkbenchPanel)];
            app.WorkbenchPanel.Visible='on';
        end

        function hideWorkbench(app)
            if isempty(app.Workbench),return;end
            while app.Workbench.closePopup(),end
            app.WorkbenchPanel.Visible='off';
            valid=isgraphics(app.WorkbenchBackdrop);
            if any(valid),set(app.WorkbenchBackdrop(valid),{'Visible'},app.WorkbenchVisibility(valid));end
            app.WorkbenchBackdrop=[];app.WorkbenchVisibility={};
        end

        function closeWorkbench(app)
            app.hideWorkbench();
            if app.WorkbenchReturnToShop,app.ShopPanel.Visible='on';app.refreshShop();
            else,app.SettingsPanel.Visible='on';end
            app.ensureMenuTimer();
        end

        function recordTrial(app,trial)
            app.LastTrial=trial;
            app.TrialSummaryTable.Data=fps.TrialReport.summary(trial);
            removeStyle(app.TrialSummaryTable);
            addStyle(app.TrialSummaryTable,uistyle('BackgroundColor',[1 .91 .72],'FontWeight','bold'),'row',1);
            stances={'站立','下蹲'};
            app.TrialSummaryInfo.Text=sprintf('靶距 %d m     发数 %d     姿态 %s\n静止腰射     随机种子 %d', ...
                trial.Distance,size(trial.A.Points,1),stances{trial.Crouched+1},trial.Seed);
            app.ExportTrialButton.Enable='on';
        end

        function openTrialSummary(app)
            children=app.UIFigure.Children;
            app.UIFigure.Children=[app.TrialPanel;children(children~=app.TrialPanel)];
            app.WorkbenchPanel.Visible='off';
            app.TrialPanel.Visible='on';
        end

        function closeTrialSummary(app)
            app.TrialPanel.Visible='off';
            app.WorkbenchPanel.Visible='on';
            app.Workbench.layout(app.UIFigure.Position(3:4));
        end

        function exportTrial(app)
            if isempty(app.LastTrial),return;end
            [name,folder]=uiputfile({'*.csv','CSV 数据文件'},'导出 A/B 实验弹着点','AK_AB.csv');
            if isequal(name,0),return;end
            try
                fps.TrialReport.writeCSV(app.LastTrial,fullfile(folder,name));
            catch err
                uialert(app.UIFigure,err.message,'导出失败');
            end
        end

        function openInventoryWorkshop(app)
            if app.LoadedMode~=5,return;end
            app.InventoryReturnToShop=strcmp(app.ShopPanel.Visible,'on');
            if isempty(app.InventoryWorkshop)
                root=fileparts(which(class(app)));
                app.InventoryWorkshop=fps.InventoryDemo(app.UIFigure,root,app.Navigation,app.Spawn(1:3), ...
                    @()app.closeInventoryWorkshop());
            end
            workshop=app.InventoryWorkshop;
            workshop.layout(app.UIFigure.Position(3:4));
            workshop.refresh();
            app.ShopPanel.Visible='off';app.SettingsPanel.Visible='off';workshop.Panel.Visible='on';
            app.UIFigure.WindowButtonMotionFcn=@(~,~)workshop.View.motion();
            app.UIFigure.WindowButtonUpFcn=@(~,~)workshop.View.finish();
        end

        function closeInventoryWorkshop(app)
            app.UIFigure.WindowButtonMotionFcn=[];
            app.UIFigure.WindowButtonUpFcn=[];
            app.InventoryWorkshop.Panel.Visible='off';
            if app.InventoryReturnToShop,app.ShopPanel.Visible='on';app.refreshShop();
            else,app.SettingsPanel.Visible='on';end
        end

        function purchase(app,index)
            catalog=fps.weaponCatalog();
            if strcmp(app.Session.Mode,'raid')
                if ~app.canRaidBuy(),return;end
                if ~app.Session.Owned(index)
                    gear=app.raidEquipment();gear.Primary=index;
                    [paid,message]=app.Profile.spend(catalog(index).Price,gear);
                    if ~paid,app.Session.setMessage(message);app.refreshShop();return;end
                    app.Session.grantRaidWeapon(index);
                    app.Session.setMessage(['已购入 ' catalog(index).Name]);
                end
                app.Session.setRaidWallet(app.Profile.Data.Wallet);
            else
                app.Session.buy(index,catalog);
            end
            if app.Session.Owned(index),app.equipWeapon(index);end
            app.refreshShop();
        end

        function purchaseArmor(app)
            if strcmp(app.Session.Mode,'raid'),return;end
            app.Session.buyArmor();app.refreshShop();
        end

        function refreshShop(app)
            raid=strcmp(app.Session.Mode,'raid');
            if raid,app.ShopMoney.Text=sprintf('行动余额  $%d',app.Session.Money);
            elseif strcmp(app.Session.Mode,'practice'),app.ShopMoney.Text='训练装备免费';
            elseif app.Session.UnlimitedMoney,app.ShopMoney.Text='无限金币';
            elseif strcmp(app.Session.Mode,'deathmatch'),app.ShopMoney.Text='免费换枪';
            else,app.ShopMoney.Text=sprintf('训练余额  $%d',app.Session.Money);end
            set(app.ShopLabs(1),'Visible',matlab.lang.OnOffSwitchState(app.LoadedMode==5));
            set(app.ShopLabs(2),'Visible','on');
            app.DeployButton.Visible=matlab.lang.OnOffSwitchState(app.canRaidBuy());
            app.ShopBack.Text='返回 [Esc]';
            if raid,app.ShopBack.Text='返回据点';end
            app.ShopArmor.Visible=matlab.lang.OnOffSwitchState(~raid);
            app.ShopArmor.Enable=matlab.lang.OnOffSwitchState(app.Session.Armor<100 && ...
                (app.Session.UnlimitedMoney || app.Session.Money>=650));
            app.ShopMessage.Text=app.Session.Message;
            app.ShopPrize.Visible='off';
            primary=app.Session.primary();label='空';
            if ~isempty(primary),label=app.Weapons{primary}.Definition.Name;end
            app.ShopSlots.Text=sprintf('主武器 %s    副武器 USP-S    护甲 %d',label,round(app.Session.Armor));
            if raid && ~isempty(app.RaidRecap)
                prefix=app.RaidRecap;
                if app.RaidBest>0
                    app.ShopPrize.ImageSource=app.LootIcons{app.RaidBest};app.ShopPrize.Visible='on';
                    prefix=[app.Loot.Catalog(app.RaidBest).Name '   ' prefix];
                end
                app.ShopSlots.Text=[app.ShopSlots.Text '     |     ' prefix];
            end
            for k=1:4
                spec=app.Weapons{k}.Definition;
                price=sprintf('$%d',spec.Price);
                if app.Session.Owned(k),price='已拥有';
                elseif app.Session.UnlimitedMoney || strcmp(app.Session.Mode,'deathmatch'),price='免费';end
                app.ShopDetails(k).Text=sprintf('%s   |   弹匣 %d 发\n伤害 %d   ·   射速 %.1f/s', ...
                    price,spec.Capacity,spec.BodyDamage,1/spec.Interval);
            end
            app.inspectWeapon(app.SelectedShopWeapon);
            app.updateWeaponInfo();
        end


        function changeMode(app,autostart)
            if nargin<2,autostart=true;end
            stop(app.GameTimer);stop(app.MenuTimer);app.releaseMouse();
            app.State='loading';app.clearRaidMarkers();
            if app.ModeSelect.Value~=105 && ~isempty(app.OutOfRaidKit)
                for index=1:3,app.setTemporaryKit(index,app.OutOfRaidKit{index});end
                app.OutOfRaidKit={};app.applyKit();
            end
            app.ensureRenderer();
            app.loadMatchMap(app.ModeSelect.Value);app.syncRangeControls();
            app.PlayerRespawnAt=0;app.PlayerGraceUntil=0;app.Deaths=0;
            app.HitSlowUntil=0;app.Deaths=0;app.Score=0;app.CombatLive=false;app.Vitals.invalidate();
            app.clearFeedback();app.State='ready';app.Elapsed=0;app.Impacts.clear();app.KnifeEquipped=false;
            app.Accessories.reset();
            app.Position=app.Spawn(1:3);app.Yaw=app.Spawn(4);app.Pitch=app.Spawn(5);
            app.RadarNextUpdate=0;app.NpcVisibilityAt(:)=0;app.NpcVisible(:)=false;
            app.LastFootAt=-inf;app.ReloadAudioEnd=0;app.ReloadAudioStage=0;app.BoltShot=-inf;app.BoltStage=0;
            app.TracerUntil=0;app.ShotUntil=0;app.FeedbackPending=false;app.AutoNext=0;
            app.LastKillAt=-inf;app.KillChainResetAt=inf;app.KillStreak=0;
            app.Tracer.Visible='off';app.MuzzleFlash.Visible='off';set(app.EnemyFlash,'Visible','off');app.EnemyFlashUntil(:)=0;
            app.Reticle.Text='+';app.Reticle.FontColor=[.86 .99 1];app.KnifeView.select(1,0);
            if app.ModeSelect.Value==0
                app.Session.switchMode('practice');app.Session.setUnlimitedMoney(true);
                app.Session.setDebug(app.DebugEnabled);app.Bots={};
                app.Session.respawn();app.Session.setDebug(app.DebugEnabled);
                app.Session.grantPracticeDefault();app.equipWeapon(2);
                app.setRangeTargetCount(app.RangeTargetCount.Value);
                app.syncRangeControls();
                app.Session.setMessage('靶场：B 免费换装备，Esc 的模式页调整靶场，F6 补弹和清靶。');
                if autostart,app.startRound();end
            elseif app.ModeSelect.Value==105
                app.prepareRaid();
            else
                app.DebugEnabled=false;app.DebugCheck.Value=false;app.Session.switchMode('deathmatch');
                app.Session.setUnlimitedMoney(app.UnlimitedMoneyCheck.Value);
                app.Session.respawn(60);app.Session.buy(2,fps.weaponCatalog());app.equipWeapon(2);
                app.prepareCombat();if autostart,app.startRound();end
            end
        end

        function prepareCombat(app)
            app.clearFeedback();app.CrouchBlend=0;app.ScopeLevel=0;app.KillStreak=0;app.AutoNext=0;
            app.Elapsed=0;app.Impacts.clear();app.SwitchUntil=0;app.PlayerStepDistance=0;app.BotStepDistances(:)=0;
            app.Position=double(app.Spawn(1:3));app.Yaw=app.Spawn(4);app.Pitch=app.Spawn(5);
            app.RiseSpeed=0;app.Velocity=[0 0];app.LastCamera=[];app.Grounded=true;
            app.PlayerRespawnAt=0;app.PlayerGraceUntil=1.4;app.NpcVisibilityAt(:)=0;
            for k=1:numel(app.Weapons),app.Weapons{k}.reset();end
            if strcmp(app.Session.Mode,'raid')
                counts=[6 8 10];app.Bots=cell(1,counts(app.RaidDifficulty));
                app.placeRaidGuards();
            else
                app.Bots=cell(1,5);
                for k=1:numel(app.Bots)
                    position=app.chooseSpawn(false,k);goal=app.patrolGoal(position);
                    app.Bots{k}=app.makeGuard(position,goal,k,'deathmatch');
                end
                app.setDeathmatchSpawn();
                app.Session.setMessage('死斗：B 免费换枪，3 秒后在另一固定点位复活。');
            end
            app.State='paused';app.CombatLive=true;app.ResumeButton.Text='继续游戏';
            app.renderBots();app.updateCamera();
        end

        function setupSpawns(app)
            nav=app.Navigation;at=nav.nearest(app.Spawn(1:3)-[0 0 1.62]);
            reachable=nav.Components==nav.Components(at);
            app.RespawnPoints=double(nav.Points(reachable,:))+[0 0 1.62];
            walkable=find(reachable(:) & cellfun(@numel,nav.Neighbors)>=2);
            app.FixedPlayerSpawns=fps.CombatSpawns.fixed(nav,walkable,at);
            app.LastPlayerSpawns=zeros(1,0);
        end

        function setDeathmatchSpawn(app)
            alive=app.Bots(~cellfun(@isempty,app.Bots));
            alive=alive(cellfun(@(bot)bot.Health>0,alive));
            positions=zeros(numel(alive),3);
            for k=1:numel(alive),positions(k,:)=alive{k}.Position;end
            [spawn,index]=fps.CombatSpawns.select(app.FixedPlayerSpawns,positions,app.LastPlayerSpawns, ...
                @(a,b)app.traceMap(a,b,0));
            app.LastPlayerSpawns=[index app.LastPlayerSpawns(1:min(2,numel(app.LastPlayerSpawns)))];
            app.Position=spawn(1:3);app.Yaw=spawn(4);app.Pitch=0;
        end

        function placeRaidGuards(app)
            sites=app.Loot.Points;
            safe=find(strcmp(app.Loot.Types,'保险箱') & vecnorm(sites-app.Spawn(1:3),2,2)'>18);
            [~,order]=sort(vecnorm(sites(safe,:)-app.ExtractPoints,2,2),'descend');
            secondary=safe(order(1:min(2,numel(order))));
            if isempty(secondary),secondary=size(sites,1);end
            points=app.RespawnPoints;
            points=points(vecnorm(points-app.Spawn(1:3),2,2)>=20,:);
            strengths={'raid-normal','raid','raid-hard'};difficulty=strengths{app.RaidDifficulty};
            bCount=app.RaidDifficulty+2;
            objectives=[repmat(app.ExtractPoints,floor(bCount/2),1);repmat(sites(end,:),ceil(bCount/2),1)];
            for k=1:(numel(app.Bots)-size(objectives,1))
                objectives(end+1,:)=sites(secondary(1+mod(floor((k-1)/2),numel(secondary))),:);
            end
            occupied=zeros(0,3);
            for k=1:size(objectives,1)
                open=points(~ismember(points,occupied,'rows'),:);
                [position,posts]=fps.CombatSpawns.posts(open,objectives(k,:),app.Spawn(1:3),occupied, ...
                    @(a,b)app.traceMap(a,b,0));
                bot=app.makeGuard(position,posts(1,:),k,difficulty);bot.GuardPosts=posts;
                app.Bots{k}=bot;occupied(end+1,:)=position;
            end
        end

        function bot=makeGuard(~,position,goal,index,difficulty)
            bot=fps.Guard(position,goal,1900+index);
            delta=goal-position;bot.Heading=atan2(delta(2),delta(1));bot.NextThink=.035*index;
            bot.Difficulty=difficulty;
        end

        function point=chooseSpawn(app,player,index)
            points=app.RespawnPoints;
            if ~player
                range=vecnorm(points-app.Position,2,2);ids=find(range>=12 & range<=38);
                if ~isempty(ids),points=points(ids,:);end
            end
            score=50*ones(size(points,1),1);
            if ~player,score=min(score,vecnorm(points-app.Position,2,2));end
            for k=1:numel(app.Bots)
                if k==index && ~player,continue;end
                if ~isempty(app.Bots{k}) && app.Bots{k}.Health>0,score=min(score,vecnorm(points-app.Bots{k}.Position,2,2));end
            end
            if player,score=min(score,22)-max(0,score-30);end
            % Stay separated without respawning at the deserted opposite map edge.
            [~,order]=sort(score,'descend');count=min(30,numel(order));order=order(randperm(count));point=points(order(1),:);
            for id=order(1:min(8,count))'
                candidate=points(id,:);
                if player || norm(candidate-app.Position)>20 || app.traceMap(app.eyePosition(),candidate,0)<.99
                    point=candidate;return
                end
            end
        end

        function goal=patrolGoal(app,position)
            points=app.RespawnPoints;distance=vecnorm(points-position,2,2);ids=find(distance>7 & distance<18);
            if isempty(ids),[~,id]=max(distance);else,id=ids(randi(numel(ids)));end
            goal=points(id,:);
        end

        function respawnPlayer(app)
            app.setDeathmatchSpawn();app.Session.respawn(60);
            app.PlayerRespawnAt=0;app.PlayerGraceUntil=app.Elapsed+1.4;
            app.RiseSpeed=0;app.Grounded=true;app.Velocity=[0 0];app.CrouchBlend=0;app.HitSlowUntil=0;app.ScopeLevel=0;
            app.clearFeedback();app.KillStreak=0;app.LastKillAt=-inf;app.KillChainResetAt=inf;
            for k=1:numel(app.Weapons),app.Weapons{k}.reset();end
            app.TriggerHeld=false;app.SuppressFireUntilRelease=true;app.Keys=struct();app.Vitals.invalidate();
            app.LastCamera=[];app.LastScopeState=-1;
        end

        function updateCombat(app,dt)
            for k=1:numel(app.Bots)
                bot=app.Bots{k};
                if bot.Health<=0
                    app.EnemyFlash(k).Visible='off';
                    if strcmp(app.Session.Mode,'deathmatch') && app.Elapsed>=bot.RespawnAt
                        position=app.chooseSpawn(false,k);goal=app.patrolGoal(position);
                        bot.reset(position,goal,app.Elapsed);
                        delta=goal-position;bot.Heading=atan2(delta(2),delta(1));app.NpcVisibilityAt(k)=0;
                    else,continue;end
                end
                if app.Elapsed>=bot.NextThink && app.Session.Health>0
                    [damage,fired]=bot.think(app.Elapsed,app.eyePosition(),app.Navigation,@(a,b)app.traceMap(a,b,0),app.Velocity);
                    bot.NextThink=app.Elapsed+.2;
                    if fired,app.enemyShot(k);end
                    if damage>0,app.healthDamage(damage,bot.Position);end
                    if app.Session.RoundEnded,return;end
                end
                before=bot.Position;position=before;
                moving=any(abs(bot.Velocity)>1e-9);
                if moving
                for axis=1:2
                    if abs(bot.Velocity(axis))<=1e-9,continue;end
                    delta=[0 0 0];delta(axis)=bot.Velocity(axis)*dt;
                    [next,blocked]=app.moveHull(position,delta,true);
                    if blocked
                        [up,ceiling]=app.moveHull(position,[0 0 .46],true);[over,wall]=app.moveHull(up,delta,true);[down,support]=app.moveHull(over,[0 0 -.51],true);
                        if ~ceiling && ~wall && support,next=down;end
                    end
                    position=next;
                end
                end
                if moving || ~bot.OnGround
                    [position,supported]=app.moveHull(position,[0 0 -max(.035,3*dt)],true);
                    bot.OnGround=supported;
                end
                bot.Position=position;
                travel=norm(position(1:2)-before(1:2));
                if travel<.8,bot.WalkDistance=bot.WalkDistance+travel;app.BotStepDistances(k)=app.BotStepDistances(k)+travel;end
                if app.BotStepDistances(k)>=.8
                    app.BotStepDistances(k)=mod(app.BotStepDistances(k),.8);range=norm(position-app.Position);
                    if range<18
                        if app.traceMap(app.eyePosition(),position,0)<.995,range=max(9,range);end
                        app.Sound.playStep(k+floor(bot.WalkDistance/.8),max(.1,range));
                    end
                end
                if app.Elapsed>=app.EnemyFlashUntil(k) && strcmp(app.EnemyFlash(k).Visible,'on'),app.EnemyFlash(k).Visible='off';end
            end
            app.renderBots();
        end

        function enemyShot(app,k)
            bot=app.Bots{k};app.Sound.playEnemyShot(norm(bot.Position-app.Position));
            if ~app.NpcVisible(k),return;end
            forward=[cos(bot.Heading) sin(bot.Heading) 0];origin=bot.Position-[0 0 .24]+.4*forward;
            points=[origin;origin+.16*forward];set(app.EnemyFlash(k),'XData',points(:,1),'YData',points(:,2),'ZData',points(:,3),'Visible','on');
            app.EnemyFlashUntil(k)=app.Elapsed+.055;
        end

        function renderBots(app)
            for k=1:numel(app.Drones)
                if k>numel(app.Bots) || isempty(app.Bots{k}) || app.Bots{k}.Health<=0
                    if strcmp(app.Drones(k).Visible,'on'),app.Drones(k).Visible='off';end
                    continue
                end
                bot=app.Bots{k};center=bot.Position-[0 0 1.62];
                if ~app.actorVisible(k,center+[0 0 .9]),continue;end
                app.setActorTransform(k,center,bot.Heading);
                app.Actors.pose(k,bot.WalkDistance,norm(bot.Velocity)>.15,app.Elapsed-bot.LastFiredAt<.13,norm(center-app.Position));
            end
        end

        function setActorTransform(app,index,center,heading)
            transform=[center heading];
            if isequal(app.ActorTransforms(index,:),transform),return;end
            c=cos(heading);s=sin(heading);
            app.Drones(index).Matrix=[c -s 0 center(1);s c 0 center(2);0 0 1 center(3);0 0 0 1];
            app.ActorTransforms(index,:)=transform;
        end

        function visible=actorVisible(app,k,point)
            if app.Elapsed>=app.NpcVisibilityAt(k)
                app.NpcVisibilityAt(k)=app.Elapsed+.16+.008*k;
                [forward,right,up]=app.aimDirection();delta=point-app.eyePosition();depth=dot(delta,forward);
                fov=app.currentFov();
                tangent=tan(fov*pi/360);aspect=app.UIFigure.Position(3)/max(1,app.UIFigure.Position(4));
                inside=depth>-.8 && depth<62 && abs(dot(delta,right))<max(0,depth)*tangent*aspect+.75 && abs(dot(delta,up))<max(0,depth)*tangent+1;
                visible=false;
                if inside
                    visible=app.traceMap(app.eyePosition(),point+[0 0 .6],0)>.995 || app.traceMap(app.eyePosition(),point,0)>.995;
                end
                app.NpcVisible(k)=visible;
            else,visible=app.NpcVisible(k);end
            desired=matlab.lang.OnOffSwitchState(visible);
            if ~strcmp(app.Drones(k).Visible,char(desired)),app.Drones(k).Visible=desired;end
        end

        function finishCombat(app,win)
            if strcmp(app.Session.Mode,'raid') && ~win,app.Loot.clearInventory();end
            if app.Session.RoundEnded, return; end
            app.Session.finish(win);app.CombatLive=false;
            app.pauseRound();
            app.ResumeButton.Text='下一回合';
            app.SettingsTitle.Text=sprintf('%s | 击杀 %d | $%d',app.Session.Result,app.Session.Kills,app.Session.Money);
            if win && app.KillStreak>0
                names={'一杀','二杀','三杀','四杀','五杀'};
                app.SettingsTitle.Text=[app.SettingsTitle.Text ' · ' names{min(5,app.KillStreak)}];app.ResultBadge.Visible='on';
            end
            if strcmp(app.Session.Mode,'raid') && ~win,app.SettingsTitle.Text='行动失败 · 本局背包遗失';end
        end

        function useGridItem(app,row)
            if row<1 || row>size(app.Loot.Inventory,1),return;end
            app.useLoot(row);
        end

        function buildLoot(app)
            app.loadLootArt();
            app.LootHint=fps.designControl(app.UIFigure,'RaidLootHint',@uilabel,'Visible','off','HorizontalAlignment','center', ...
                'FontColor',[1 .88 .5],'BackgroundColor',[.055 .075 .09],'FontSize',16,'FontWeight','bold');
            app.LootPanel=fps.designControl(app.UIFigure,'RaidLootPanel',@uipanel,'Visible','off','Position',[20 17 1000 610], ...
                'BackgroundColor',[.035 .045 .052],'BorderColor',[.2 .29 .3],'AutoResizeChildren','off');
            callbacks=struct('Refresh',@()app.refreshLoot(),'Use',@(row)app.useGridItem(row),'Close',@()app.startRound());
            app.GridLoot=fps.LootUI(app.LootPanel,app.LootIcons,callbacks);
            app.LootMessage=app.GridLoot.Message;
            app.layoutGame();
        end
        function loadLootArt(app)
            file=fullfile(fileparts(which(class(app))),'fps_loot_atlas.png');
            image=imread(file);height=size(image,1);width=size(image,2);
            rows=round(linspace(0,height,11));cols=round(linspace(0,width,11));
            app.LootIcons=cell(1,100);
            for id=1:100
                row=floor((id-1)/10)+1;col=mod(id-1,10)+1;
                app.LootIcons{id}=image(rows(row)+1:rows(row+1),cols(col)+1:cols(col+1),1:3);
            end
            art=imread(fullfile(fileparts(file),'fps_raid_icons.png'));
            h=floor(size(art,1)/2);w=floor(size(art,2)/2);
            for index=0:3
                row=floor(index/2);col=mod(index,2);
                app.LootIcons{101+index}=art(row*h+(1:h),col*w+(1:w),1:3);
            end
            art=imread(fullfile(fileparts(file),'fps_raid_rare_icons.png'));
            h=floor(size(art,1)/2);w=floor(size(art,2)/2);
            for index=0:3
                row=floor(index/2);col=mod(index,2);
                app.LootIcons{105+index}=art(row*h+(1:h),col*w+(1:w),1:3);
            end
        end

        function resetLoot(app)
            app.clearRaidMarkers();
            app.RaidToken=char(java.util.UUID.randomUUID());
            nav=app.Navigation;
            entry=nav.nearest(app.Spawn(1:3)-[0 0 1.62]);
            ids=find(nav.Components(:)==nav.Components(entry));
            points=nav.Points(ids,:);
            [~,safe]=min(vecnorm(points-[-40.6 67.2 0],2,2));
            % Older two-exit layout used this inner B platform.
            [~,exit]=min(vecnorm(points-[-51.8 77 .8],2,2));
            app.RaidExitPoint=points(exit,:);
            app.Loot=fps.LootRun(nav,app.Spawn(1:3),randi(2^30),true,'raid',points(safe,:));
            app.Loot.setSafeSlots(app.Profile.Data.CaseSlots);
            app.Loot.enableGrid();
            app.Loot.setRaidBag(0);app.Loot.concealContents();
            p=app.Loot.Points;
            colors=repmat([.93 .70 .28],size(p,1),1);
            app.LootMarkers=scatter3(app.ArenaAxes,p(:,1),p(:,2),p(:,3)+.62,40,colors,'s', ...
                'HitTest','off','PickableParts','none','Visible','off');
            app.LootMapMarkers=scatter(app.MapAxes,p(:,1),p(:,2),18,colors,'s', ...
                'HitTest','off','PickableParts','none');
            app.buildContainers();
            app.setupRaid();
        end

        function clearRaidMarkers(app)
            app.clearContainerLock();
            for group={app.ContainerHandles,app.ContainerLatches,app.LootMarkers,app.LootMapMarkers,app.ExtractMarkers,app.ExtractMap}
                handles=group{1};delete(handles(isgraphics(handles)));
            end
            app.ContainerHandles=[];app.ContainerLatches=[];app.LootMarkers=[];app.LootMapMarkers=[];
            app.ExtractMarkers=[];app.ExtractMap=[];app.ExtractPoints=zeros(0,3);
            app.NearLoot=0;app.ExtractSite=0;app.LootNextUpdate=0;
        end

        function ensureRaidProfile(app)
            if ~isempty(app.Profile),return;end
            app.Profile=fps.Profile(fullfile(app.PlayerHome,'玩家仓库.mat'));
            app.buildLoot();
            kinds={'保险箱','军需物资箱','急救箱'};
            app.LockViews=cellfun(@(kind)fps.ContainerLock(app.UIFigure,kind),kinds,'UniformOutput',false);
            % Reuse the designed controls. Avoid grid row drift in R2023a.
            cancel={app.SafeLockCancel,app.SupplyLockCancel,app.MedicalLockCancel};
            for k=1:numel(app.LockViews)
                view=app.LockViews{k};
                grid=view.Ax.Parent;
                grid.Visible='off';
                view.Panel.AutoResizeChildren='off';
                view.Title.Parent=view.Panel;
                view.Message.Parent=view.Panel;
                view.Ax.Parent=view.Panel;
                cancel{k}.Parent=view.Panel;
            end
            app.layoutLocks();
        end

        function layoutLocks(app)
            if isempty(app.LockViews),return;end
            sz=app.UIFigure.Position(3:4);
            w=sz(1);h=sz(2);width=min(720,max(1,w-48));left=round((w-width)/2);
            cancel={app.SafeLockCancel,app.SupplyLockCancel,app.MedicalLockCancel};
            for k=1:numel(app.LockViews)
                view=app.LockViews{k};
                view.Title.Position=[left h-62 width 44];
                view.Message.Position=[left h-96 width 30];
                view.Ax.OuterPosition=[left 76 width max(1,h-182)];
                cancel{k}.Position=[round((w-260)/2) 18 260 40];
            end
        end

        function openRaidHub(app,message)
            app.openHome();
            app.ensureRaidProfile();
            if isempty(app.RaidHub)
                app.RaidHub=fps.RaidHub(app.UIFigure,app.Profile,app.LootIcons, ...
                    @(difficulty)app.enterRaidPreparation(difficulty),@()app.openHome());
            end
            app.State='hub';app.HomePanel.Visible='off';
            children=app.UIFigure.Children;
            app.UIFigure.Children=[app.RaidHub.Panel;children(children~=app.RaidHub.Panel)];
            [~,starter]=app.Profile.raidStarter();
            if isempty(message),message=starter;end
            app.SearchKeyHeld=false;
            app.RaidHub.show(message);
        end

        function leaveMode(app)
            if app.LoadedMode>=0 && strcmp(app.Session.Mode,'raid')
                if ~isempty(app.Loot),app.Loot.clearInventory();end
                app.openRaidHub('已返回个人据点');
            else
                app.openHome();
            end
        end

        function enterRaidPreparation(app,difficulty)
            if app.Profile.ReadOnly,return;end
            if ~isempty(app.Profile.Data.Carry)
                [ok,note]=app.Profile.storeCarry();
                if ~ok,app.RaidHub.State.Text=note;return;end
            end
            app.RaidDifficulty=difficulty;
            app.UIFigure.WindowButtonMotionFcn=[];app.UIFigure.WindowButtonUpFcn=[];
            app.RaidHub.Panel.Visible='off';app.chooseMode(105);
        end

        function config=raidKitConfiguration(app)
            config={ [app.Armory.Magazine(1) app.Armory.Laser(1)], ...
                [app.KitModel.Equipped app.Accessories.Choices app.KitModel.InstalledPosition ...
                 app.Accessories.Tuning app.Armory.Magazine(2)], ...
                [app.Armory.Magazine(3) app.Armory.Laser(3)] };
        end

        function setTemporaryKit(app,index,config)
            if index==2
                app.KitModel.setRaidKit(config(1:3),config(6));
                app.Accessories.setRaidKit(config(4:5),config(7:10));
                app.Armory.setRaidKit(2,config(end),1);
            else
                app.Armory.setRaidKit(index,config(1),config(2));
            end
        end

        function prepareRaid(app)
            app.ensureRaidProfile();
            if ~isempty(app.Profile.Data.Carry) || app.Profile.ReadOnly
                app.openRaidHub('请先处理上局带回的背包物资。');return
            end
            if isempty(app.OutOfRaidKit),app.OutOfRaidKit=app.raidKitConfiguration();end
            app.setTemporaryKit(1,[1 1]);app.setTemporaryKit(2,[ones(1,5) zeros(1,5) 1]);
            app.setTemporaryKit(3,[1 1]);app.applyKit();
            app.RaidTransitionClock=tic;app.RaidEscapeAt=-inf;
            app.DebugEnabled=false;app.DebugCheck.Value=false;app.LootReopenAt=-inf;
            app.Session.switchMode('raid');app.Session.setUnlimitedMoney(false);
            app.Session.setRaidWallet(app.Profile.Data.Wallet);
            app.equipWeapon(1);
            app.resetLoot();
            held=app.Profile.Data.RaidGear;
            if isstruct(held)
                if ~isempty(held.Primary)
                    app.Session.grantRaidWeapon(held.Primary);
                    app.equipWeapon(held.Primary);
                end
                app.Session.grantRaidArmor(held.Armor);
                if isfield(held,'ArmorValue'),app.Session.grantRaidArmor(held.Armor,held.ArmorValue);end
                for index=1:3,app.setTemporaryKit(index,held.Kit{index});end
                app.applyKit();
            end
            data=app.Profile.Data;
            app.Loot.setRaidBag(data.SelectedBag);
            if data.RaidArmor>0,app.Session.grantRaidArmor(data.RaidArmor);end
            for row=1:size(data.Stage,1)
                item=data.Stage(row,:);
                [placed,note]=app.Loot.stageSupply(item(1),item(3:5),@()true,item(2)==2);
                if ~placed,app.openRaidHub(note);return;end
            end
            app.prepareCombat();
            % Place the HUD above the scene once, before the real-time loop starts.
            children=app.UIFigure.Children;
            lockPanels=cellfun(@(lock)lock.Panel,app.LockViews,'UniformOutput',false);
            heads=[vertcat(lockPanels{:});app.LootHint];
            keep=true(size(children));
            for k=1:numel(heads),keep=keep & children~=heads(k);end
            app.UIFigure.Children=[heads;children(keep)];
            app.State='raid-prep';app.CombatLive=false;
            app.Session.setMessage('选择本局武器和配件，准备好后开始行动。');
            app.openShop();
        end

        function deployRaid(app)
            if ~app.canRaidBuy() || ~strcmp(app.ShopPanel.Visible,'on'),return;end
            if ~app.Profile.checkOutGear()
                app.Session.setMessage('装备出库失败，请重试。');app.refreshShop();return
            end
            app.State='ready';
            app.RaidEscapeAt=toc(app.RaidTransitionClock);
            app.startRound();
        end

        function gear=raidEquipment(app)
            gear=struct('Primary',app.Session.primary(),'Armor',app.Session.ArmorTier, ...
                'ArmorValue',app.Session.Armor,'Bag',app.Loot.BagTier,'Kit',{app.raidKitConfiguration()});
        end

        function [ok,message]=buyRaidKit(app,index,config,quote)
            gear=app.raidEquipment();
            cost=fps.RaidGear.partFees(app.KitModel,index,config,gear.Kit{index});
            if quote,ok=true;message=cost;return;end
            ok=false;message='只能改装本局携带的武器。';
            if ~app.canRaidBuy() || ~app.Session.Owned(index),return;end
            if cost==0,message='请选择不同配件再安装。';return;end
            gear.Kit{index}=config;
            [ok,message]=app.Profile.spend(cost,gear);
            if ~ok,return;end
            app.setTemporaryKit(index,config);app.applyKit();
            app.Session.setRaidWallet(app.Profile.Data.Wallet);
            message=sprintf('已安装，本次扣除 $%d。',cost);
            app.Session.setMessage(message);
        end

        function updateLoot(app)
            if app.Elapsed<app.LootNextUpdate,return;end
            app.LootNextUpdate=app.Elapsed+.1;
            if app.updateExtraction(),return;end
            points=app.Loot.Points+[0 0 .62];
            distances=vecnorm(points-app.Position,2,2);
            candidates=find(distances<2.9);[~,order]=sort(distances(candidates));
            app.NearLoot=0;
            for site=candidates(order)'
                if app.canSearch(site),app.NearLoot=site;break;end
            end
            if app.NearLoot>0
                site=app.NearLoot;
                if isempty(app.Loot.Contents{site}),action='查看（已取空）';
                elseif app.Loot.Searched(site),action='查看';else,action='打开';end
                app.setLootHint(sprintf('[E] %s %s   |   [Tab] 背包',action,app.Loot.Types{site}));
            else,app.LootHint.Visible='off';end
        end

        function yes=canSearch(app,site)
            point=app.Loot.Points(site,:)+[0 0 .62];
            delta=point-app.eyePosition();distance=norm(delta);forward=app.aimDirection();
            yes=distance<2.9 && dot(delta,forward)>.45*distance && ...
                app.traceMap(app.eyePosition(),point,0)>.999;
        end

        function setLootHint(app,message)
            if ~strcmp(app.LootHint.Text,message),app.LootHint.Text=message;end
            if strcmp(app.LootHint.Visible,'off'),app.LootHint.Visible='on';end
        end

        function searchLoot(app)
            if strcmp(app.State,'running') && strcmp(app.Session.Mode,'raid')
                if app.ExtractSite>0,app.ExtractSite=0;return;end
                site=app.nearExit();
                if site>0
                    app.ExtractSite=site;app.ExtractEnds=app.Elapsed+5;
                    app.ExtractHealth=app.Session.Health;return
                end
            end
            if ~strcmp(app.State,'running') || ~strcmp(app.Session.Mode,'raid'),return;end
            app.LootNextUpdate=0;app.updateLoot();
            site=app.NearLoot;
            if site==0 || app.ExtractSite>0 || app.Elapsed<app.LootReopenAt,return;end
            if app.Loot.Searched(site),app.openLoot(site);return;end
            app.beginContainerLock(site);
        end

        function beginContainerLock(app,site)
            if ~isempty(app.ContainerLock) || ~strcmp(app.State,'running') || ...
                    strcmp(app.LootPanel.Visible,'on'),return;end
            app.pauseRound(false);app.LootHint.Visible='off';
            app.FPSLabel.Visible='off';
            kind=app.Loot.Types{site};
            whichLock=1;
            if strcmp(kind,'军需物资箱'),whichLock=2;elseif strcmp(kind,'急救箱'),whichLock=3;end
            app.ContainerLock=app.LockViews{whichLock};
            app.ContainerLock.open(kind,@()app.finishContainerLock(site),@()app.cancelContainerLock());
        end

        function clearContainerLock(app)
            if isempty(app.ContainerLock),return;end
            lock=app.ContainerLock;app.ContainerLock=[];
            if isvalid(lock),lock.release();end
        end

        function cancelContainerLock(app)
            app.clearContainerLock();
            app.LootReopenAt=app.Elapsed+.45;
            app.startRound();
        end

        function finishContainerLock(app,site)
            app.clearContainerLock();
            app.Loot.reveal(site);app.LootReopenAt=app.Elapsed+.45;
            if site<=numel(app.ContainerLatches) && isgraphics(app.ContainerLatches(site))
                delete(app.ContainerLatches(site));
            end
            colors=app.LootMarkers.CData;
            if size(colors,1)==1,colors=repmat(colors,size(app.Loot.Points,1),1);end
            colors(site,:)=[.25 .38 .40];app.LootMarkers.CData=colors;app.LootMapMarkers.CData=colors;
            app.openLoot(site,true);
        end

        function openLoot(app,site,unlocked)
            if nargin<3,unlocked=false;end
            if app.Session.RoundEnded || isempty(app.Loot),return;end
            if ~unlocked && ~strcmp(app.State,'running') && ~strcmp(app.LootPanel.Visible,'on'),return;end
            if strcmp(app.LootPanel.Visible,'on'),app.startRound();return;end
            if strcmp(app.State,'running'),app.pauseRound(false);end
            app.OpenLootSite=site;
            app.SettingsPanel.Visible='off';app.ShopPanel.Visible='off';app.LootHint.Visible='off';
            app.FPSLabel.Visible='off';
            children=app.UIFigure.Children;
            app.UIFigure.Children=[app.LootPanel;children(children~=app.LootPanel)];
            app.LootPanel.Visible='on';
            app.GridLoot.CaseView=site==0;
            app.refreshLoot();
            app.UIFigure.WindowButtonMotionFcn=@(~,~)app.GridLoot.motion();
            app.UIFigure.WindowButtonUpFcn=@(~,~)app.GridLoot.finish();
            if site==0
                app.LootMessage.Text='可在背包与随身安全箱之间拖放物品，R 旋转，F 快速转移。';
            else
                app.LootMessage.Text='点击斜纹格鉴定。已鉴定物品可拖动或按 F 收取。';
            end
        end

        function refreshLoot(app)
            app.GridLoot.refresh(app.Loot,app.Session,app.ActiveWeapon,app.OpenLootSite);
        end
        function useLoot(app,row)
            item=app.Loot.Catalog(app.Loot.Inventory(row,1));used=false;
            switch item.Effect
                case 'heal'
                    if app.Session.Health<100,app.Session.heal(item.Power);used=true;end
                case 'armor'
                    if app.Session.ArmorTier>0 && app.Session.Armor<app.Session.armorLimit(),app.Session.repairArmor(item.Power);used=true;end
                case 'ammo'
                    name=item.Name;weapon=app.ActiveWeapon;index=app.ActiveWeaponIndex;
                    compatible=(contains(name,'9mm') && index==1) || ...
                        (contains(name,'狙击') && index==4) || ...
                        (contains(name,'步枪') && any(index==[2 3]));
                    if compatible && app.Session.Owned(index)
                        old=weapon.Reserve;weapon.addReserve(item.Power);used=weapon.Reserve>old;
                    end
            end
            if used
                app.Loot.remove(row);app.LootMessage.Text=['已使用：' item.Name];
            else,app.LootMessage.Text='未消耗：收藏品、补给已满或弹药与当前武器不匹配。';end
            app.refreshLoot();
        end

        function setupRaid(app)
            app.ExtractSite=0;app.ExtractPoints=zeros(0,3);
            if ~strcmp(app.Session.Mode,'raid')
                if ~isempty(app.ExtractMarkers),app.ExtractMarkers.Visible='off';app.ExtractMap.Visible='off';end
                return
            end
            app.ExtractPoints=app.RaidExitPoint;
            p=app.ExtractPoints+[0 0 .7];
            if isempty(app.ExtractMarkers)
                app.ExtractMarkers=scatter3(app.ArenaAxes,p(:,1),p(:,2),p(:,3),150,[.2 1 .6], ...
                    's','LineWidth',2,'PickableParts','none','HitTest','off');
                app.ExtractMap=scatter(app.MapAxes,p(:,1),p(:,2),55,[.2 1 .6],'s', ...
                    'LineWidth',2,'PickableParts','none','HitTest','off');
            else
                set(app.ExtractMarkers,'XData',p(:,1),'YData',p(:,2),'ZData',p(:,3),'Visible','on');
                set(app.ExtractMap,'XData',p(:,1),'YData',p(:,2),'Visible','on');
            end
        end

        function site=nearExit(app)
            site=0;if isempty(app.ExtractPoints),return;end
            targets=app.ExtractPoints+[0 0 .7];
            distances=vecnorm(targets-app.Position,2,2);
            [distance,index]=min(distances);
            if distance<2.6 && app.traceMap(app.Position,targets(index,:),0)>.999,site=index;end
        end

        function handled=updateExtraction(app)
            handled=false;
            if ~strcmp(app.Session.Mode,'raid'),return;end
            site=app.nearExit();
            if app.ExtractSite>0
                handled=true;
                if site~=app.ExtractSite || app.Session.Health<app.ExtractHealth
                    app.ExtractSite=0;app.setLootHint('撤离已中断：离开区域或受到伤害');return
                end
                remaining=app.ExtractEnds-app.Elapsed;
                if remaining<=0,app.completeExtraction();return;end
                app.setLootHint(sprintf('撤离倒计时 %.1fs  ·  请留在绿框范围内',remaining));
            elseif site>0
                handled=true;app.setLootHint('[E] 开始撤离  ·  需要 5 秒');
            end
        end

        function completeExtraction(app)
            if app.Session.RoundEnded || ~strcmp(app.Session.Mode,'raid'),return;end
            [ok,message]=app.Profile.receiveRaid(app.RaidToken,app.Loot,app.raidEquipment());
            app.ExtractSite=0;
            if ~ok
                app.pauseRound();app.SettingsTitle.Text='结算失败，背包仍在';
                app.Session.setMessage(message);warning('fps:SaveFailed','%s',message);return
            end
            app.RaidBest=0;
            app.RaidRecap=message;
            app.Loot.clearInventory();app.Session.finishRaid('撤离成功');app.CombatLive=false;
            app.Session.setRaidWallet(app.Profile.Data.Wallet);
            app.pauseRound();app.ResumeButton.Text='返回个人据点';
            app.SettingsTitle.Text=['撤离成功   ' message];
            app.Session.setMessage(message);
        end

        function buildContainers(app)
            root=fileparts(which(class(app)));data=load(fullfile(root,'fps_container_models_v2.mat'),'ContainerMeshes');
            models=data.ContainerMeshes;
            for k=1:numel(app.ContainerHandles),if isgraphics(app.ContainerHandles(k)),delete(app.ContainerHandles(k));end;end
            app.ContainerHandles=gobjects(1,size(app.Loot.Points,1));
            app.ContainerLatches=gobjects(size(app.ContainerHandles));
            for k=1:numel(app.ContainerHandles)
                type=app.Loot.Types{k};
                switch type
                    case '急救箱',key='Medical';tone=[.97 .90 .89];stripe=[.87 .12 .14];
                    case '军需物资箱',key='Military';tone=[.75 .84 .62];stripe=[.55 .61 .31];
                    case '电子保险箱',key='Safe';tone=[.58 .68 .74];stripe=[.18 .75 .85];
                    otherwise,key='Safe';tone=[.60 .60 .63];stripe=[];
                end
                mesh=models.(key);position=app.Loot.Points(k,:);
                colors=double(mesh.Colors);if max(colors(:))>1,colors=colors/255;end
                colors=colors.*tone;
                if ~isempty(stripe)
                    center=mesh.Vertices(double(mesh.Faces(:,1)),:);
                    band=center(:,3)>.44*max(center(:,3)) & center(:,3)<.64*max(center(:,3));
                    if size(colors,1)==numel(band),colors(band,:)=repmat(stripe,nnz(band),1);end
                end
                group=hgtransform('Parent',app.ArenaAxes,'Matrix',makehgtform('translate',position));
                patch('Parent',group,'Vertices',mesh.Vertices,'Faces',mesh.Faces,'FaceVertexCData',colors, ...
                    'FaceColor','flat','EdgeColor','none','HitTest','off','PickableParts','none');
                app.ContainerHandles(k)=group;
                if strcmp(type,'军需物资箱')
                    z=.62*max(mesh.Vertices(:,3));front=min(mesh.Vertices(:,2))-.024;
                    latch=hgtransform('Parent',group);
                    corners=[-.07 front z-.055;.07 front z-.055;.07 front z+.025;-.07 front z+.025];
                    vertices=[corners;corners+[0 .033 0]];
                    faces=[1 2 3 4;5 8 7 6;1 5 6 2;2 6 7 3;3 7 8 4;4 8 5 1];
                    patch('Parent',latch,'Vertices',vertices,'Faces',faces, ...
                        'FaceColor',[.72 .60 .37],'EdgeColor',[.25 .21 .13],'HitTest','off','PickableParts','none');
                    line('Parent',latch,'XData',[-.045 -.045 -.025 .025 .045 .045], ...
                        'YData',front*ones(1,6),'ZData',z+[0 .068 .09 .09 .068 0], ...
                        'Color',[.67 .70 .68],'LineWidth',2.2,'HitTest','off','PickableParts','none');
                    app.ContainerLatches(k)=latch;
                end
            end
            app.LootMarkers.Visible='off';
        end


        function eye=eyePosition(app)
            eye=app.Position-[0 0 .57*app.CrouchBlend];
        end


        function scale=scopeSensitivity(app)
            scale=app.currentFov()/55;
        end

        function buildCombatUI(app)
            root=fileparts(which(class(app)));
            app.KnifeView=fps.ViewRig(app.ArenaAxes,fullfile(root,'fps_viewrig_v2.mat'),true,app.ActionSpeed);
            app.MuzzleFlash.Parent=app.ArenaAxes;
            app.Vitals=fps.VitalsHUD(app.UIFigure,true);
            app.EnemyFlash=gobjects(1,10);
            for k=1:10
                app.EnemyFlash(k)=line(app.ArenaAxes,nan,nan,nan,'Color',[1 .70 .25],'LineWidth',2,'Visible','off','HitTest','off','PickableParts','none');
            end
            app.Impacts=fps.Impacts(app.ArenaAxes,true,[.67 .72 .73]);
            app.KnifeView.enableWalkSway();
            app.ScopeAxes=fps.designControl(app.UIFigure,'ScopeOverlayAxes',@uiaxes,'Position',[0 0 app.UIFigure.Position(3:4)], ...
                'Color','none','Visible','off','PickableParts','none','HitTest','off');
            app.ScopeAxes.PositionConstraint='innerposition';app.ScopeAxes.DataAspectRatio=[1 1 1];view(app.ScopeAxes,2);
            disableDefaultInteractivity(app.ScopeAxes);app.ScopeAxes.Toolbar.Visible='off';
            app.ScopeGroup=hggroup('Parent',app.ScopeAxes,'Visible','off');
            app.ScopeMask=patch('Parent',app.ScopeGroup,'Vertices',zeros(1,3),'Faces',[1 1 1], ...
                'FaceColor',[0 0 0],'EdgeColor','none','PickableParts','none','HitTest','off');
            app.ScopeCross=line('Parent',app.ScopeGroup,'XData',nan,'YData',nan, ...
                'Color',[0 0 0],'LineWidth',.7,'PickableParts','none','HitTest','off');
            app.buildOpticOverlay();
            % The scope overlays the world and remains behind native HUD and menus.
            children=app.UIFigure.Children;
            app.UIFigure.Children=[children(children~=app.ScopeAxes & children~=app.ArenaAxes);app.ScopeAxes;app.ArenaAxes];
            app.KillBadge=fps.designControl(app.UIFigure,'KillBadgeImage',@uiimage,'ImageSource',fullfile(root,'fps_audio','kill_badge.png'),'Visible','off','ScaleMethod','fit');
            app.KillBanner=fps.designControl(app.UIFigure,'KillBannerLabel',@uilabel,'Text','','Visible','off','HorizontalAlignment','center', ...
                'FontWeight','bold','FontSize',24,'FontColor',[.64 1 .83]);
            app.ResultBadge=fps.designControl(app.SettingsPanel,'RoundResultBadge',@uiimage,'ImageSource',fullfile(root,'fps_audio','kill_badge.png'), ...
                'Visible','off','ScaleMethod','fit','Position',[548 454 48 60]);
            app.HitInfo=fps.designControl(app.UIFigure,'HitStatus',@uilabel,'Text','','Visible','off','HorizontalAlignment','center', ...
                'FontSize',16,'FontWeight','bold','FontColor',[1 .85 .55]);
            app.HurtInfo=fps.designControl(app.UIFigure,'DamageStatus',@uilabel,'Text','','Visible','off','HorizontalAlignment','center', ...
                'FontSize',17,'FontWeight','bold','FontColor',[1 .45 .42]);
            app.DebugInfo=fps.designControl(app.UIFigure,'DebugStatus',@uilabel,'Text','','Visible','off','FontName','Consolas', ...
                'FontSize',12,'FontColor',[.65 1 .78],'BackgroundColor',[.025 .055 .055]);
            app.AmmoLabel=fps.designControl(app.UIFigure,'AmmoDisplay',@uilabel,'Text','','HorizontalAlignment','right', ...
                'FontName','Consolas','FontSize',22,'FontWeight','bold', ...
                'FontColor',[.87 .94 .93]);
            app.MapFrame=fps.designControl(app.UIFigure,'MinimapPanel',@uipanel,'Title','FIELD MAP','FontName','Consolas','FontSize',11, ...
                'ForegroundColor',[.59 .75 .76],'BackgroundColor',[.025 .045 .06], ...
                'BorderType','line','BorderColor',[.24 .37 .40],'AutoResizeChildren','off');
            app.MapAxes.Parent=app.MapFrame;app.MapAxes.Color=[.025 .045 .06];
            for item=app.MapAxes.Children'
                if isa(item,'matlab.graphics.primitive.Patch') && item~=app.FloorMapPlayer
                    item.FaceColor=[.16 .28 .32];
                end
            end
            children=app.UIFigure.Children;
            app.UIFigure.Children=[children(children~=app.MapFrame & children~=app.ScopeAxes & children~=app.ArenaAxes);app.MapFrame;app.ScopeAxes;app.ArenaAxes];
            app.SettingsTitle.FontSize=17;
            app.SensitivityField.Limits=[.01 4.8];app.SensitivitySlider.Limits=[.01 4.8];
            app.SensitivitySlider.MajorTicks=[.01 1 2 3 4.8];
            app.layoutCombatUI();
        end

        function layoutCombatUI(app)
            if isempty(app.ScopeAxes),return;end
            bounds=app.UIFigure.Position(3:4);w=bounds(1);h=bounds(2);
            app.ScopeAxes.InnerPosition=[0 0 w h];set(app.ScopeAxes,'XLim',[-w/2 w/2],'YLim',[-h/2 h/2],'ZLim',[-1 1]);
            radius=.43*min(w,h);corner=atan2(h/2+1,w/2+1);
            angle=unique([linspace(0,2*pi,97)';corner;pi-corner;pi+corner;2*pi-corner]);c=cos(angle);s=sin(angle);
            outer=min((w/2+1)./max(abs(c),1e-12),(h/2+1)./max(abs(s),1e-12));
            vertices=[radius*c radius*s zeros(size(c));outer.*c outer.*s zeros(size(c))];n=numel(angle);
            faces=[(1:n-1)' (2:n)' (n+2:2*n)' (n+1:2*n-1)'];
            app.ScopeMask.Vertices=vertices;app.ScopeMask.Faces=faces;
            app.ScopeCross.XData=[-radius radius nan 0 0];app.ScopeCross.YData=[0 0 nan -radius radius];
            app.KillBadge.Position=[w/2-78 76 156 188];app.KillBanner.Position=[w/2-180 40 360 42];
            app.KillBanner.FontName='Microsoft YaHei';app.KillBanner.FontSize=29;
            app.LastKillPose=[];
            scale=1;if ~isempty(app.MapSizeMenu),scale=app.MapSizeMenu.Value;end
            side=max(80,floor(min([min(320,floor(min(w*.33,h*.5)))*scale w*.43 h*.6])));
            app.MapFrame.Position=[12 h-side-42 side+20 side+30];app.MapAxes.Position=[10 7 side side];
            app.AmmoLabel.Position=[w-306 18 286 44];
            app.HitInfo.Position=[w/2-150 h/2-80 300 28];app.HurtInfo.Position=[w/2-170 h*.78 340 28];
            app.DebugInfo.Position=[16 16 min(300,max(180,w/2-200)) 84];
            app.SettingsPanel.Position=[(w-620)/2 (h-520)/2 620 520];
            if ~isempty(app.TrialPanel),app.TrialPanel.Position=[(w-520)/2 (h-352)/2 520 352];end
            if ~isempty(app.Vitals),app.Vitals.layout([w h]);end
            app.DebugInfo.Position=[16 88 min(300,max(180,w/2-200)) 84];
        end

        function primary=sampleButtons(app,left,right)
            rightEdge=right && ~app.RightHeld;
            app.RightHeld=right;
            if rightEdge,app.secondaryAction();end
            primary=left || app.keyDown('f');
            if app.SuppressFireUntilRelease
                if ~primary,app.SuppressFireUntilRelease=false;end
                primary=false;
            end
        end

        function secondaryAction(app)
            if app.KnifeEquipped,app.fire(app.Elapsed,true);else,app.cycleScope();end
        end

        function cycleScope(app)
            if app.KnifeEquipped,return;end
            if ~strcmp(app.State,'running') || app.Session.Health<=0 || app.ActiveWeapon.ReloadEnds>0 || ...
                    app.ActiveWeapon.Magazine==0 || app.Elapsed<app.SwitchUntil,return;end
            if app.ActiveWeaponIndex==2 && app.Accessories.installed()
                app.Accessories.toggle(app.Elapsed,app.ActiveWeapon.Definition.EquipHandling);
            elseif app.ActiveWeaponIndex==4
                app.ScopeLevel=mod(app.ScopeLevel+1,3);
            else,return;end
            if ~isempty(app.Sound),app.Sound.playScope();end
        end

        function updateScope(app)
            if isempty(app.ScopeGroup),return;end
            alive=app.Session.Health>0;running=strcmp(app.State,'running');
            enabled=alive && running && ~app.KnifeEquipped && app.ScopeLevel>0 && app.ActiveWeaponIndex==4 && app.ActiveWeapon.ReloadEnds==0;
            optic=alive && running && app.opticBlend(app.Elapsed)>=.96;
            holographic=optic && app.Accessories.Choices(1)==3;
            state=double(enabled)+2*running+4*app.KnifeEquipped+8*alive+16*optic+32*holographic;
            if app.LastScopeState==state,return;end;app.LastScopeState=state;
            app.Rifle.Visible='off';
            showWeapon=running && alive && ~enabled;
            if ~isempty(app.KnifeView),app.KnifeView.Group.Visible=matlab.lang.OnOffSwitchState(showWeapon);end
            app.ScopeGroup.Visible=matlab.lang.OnOffSwitchState(enabled);
            app.OpticGroup.Visible=matlab.lang.OnOffSwitchState(optic);
            app.ReflexReticle.Visible=matlab.lang.OnOffSwitchState(optic && ~holographic);
            app.HoloReticle.Visible=matlab.lang.OnOffSwitchState(holographic);
            app.Reticle.Visible=matlab.lang.OnOffSwitchState(showWeapon && ~optic);
        end

        function setDebugMode(app,on)
            if strcmp(app.State,'running'),app.pauseRound();end
            app.DebugEnabled=logical(on);app.DebugCheck.Value=app.DebugEnabled;
            app.ModeSelect.Value=0;app.changeMode();
            app.Session.setDebug(app.DebugEnabled);
            if on,app.equipWeapon(2);else,app.equipWeapon(1);end
            app.DebugInfo.Visible=matlab.lang.OnOffSwitchState(on);
            app.refillDebug();
        end

        function refillDebug(app)
            if isempty(app.RangeScene) || ~strcmp(app.Session.Mode,'practice'),return;end
            for k=1:numel(app.Weapons),app.Weapons{k}.reset();end
            app.RangeScene.clearHits();app.Impacts.clear();
            app.TargetHealth(:)=100;app.RespawnAt(:)=0;app.ScopeLevel=0;app.KillStreak=0;
            app.clearFeedback();
            app.updateWeaponInfo();
        end

        function store=openPlayerStore(app)
            store=fps.MatPlayerStore(app.PlayerHome);
        end

        function styleSettings(app)
            ink=[21 35 48]/255;
            surface=[30 48 63]/255;
            slate=[43 65 82]/255;
            white=[238 243 246]/255;
            app.SettingsPanel.BackgroundColor=ink;
            app.SettingsPanel.BorderType='none';
            app.SettingsTitle.Position=[24 423 572 32];app.SettingsTitle.FontColor=white;
            app.ReturnHomeButton.Position=[24 468 272 34];
            app.ResumeButton.Position=[320 468 276 34];
            app.ExitButton.Position=[24 12 572 31];
            labels={'画面','音量','控制','模式'};
            for k=1:4
                page=fps.designControl(app.SettingsPanel,['SettingsPage' num2str(k)],@uipanel,'Position',[24 51 572 328],'AutoResizeChildren','off', ...
                    'BackgroundColor',surface,'BorderType','none','Visible','off');
                app.SettingsPages(k)=page;
                index=k;
                app.SettingsNav(k)=fps.designControl(app.SettingsPanel,['SettingsCategory' num2str(k)],@uibutton,'Text',labels{k},'Position',[24+(k-1)*144 387 140 29], ...
                    'ButtonPushedFcn',@(~,~)app.selectSettingsPage(index));
            end
            app.MapSizeMenu=fps.designControl(app.SettingsPages(1),'MapSizeDropdown',@uidropdown,'Items',{'小','中','大'}, ...
                'ItemsData',[.68 1 1.30],'Value',1,'Position',[316 86 197 28], ...
                'ValueChangedFcn',@(~,~)app.setMapSize());
            fps.designControl(app.SettingsPages(1),'MapSizeCaption',@uilabel,'Text','小地图大小','Position',[36 86 134 28]);
            app.MapQualityLabel.Position=[36 278 134 28];app.DetailCheck.Position=[316 278 197 28];
            app.AnimationLabel.Position=[36 230 134 28];app.AnimationMenu.Position=[316 230 197 28];
            app.BakedShade.Position=[36 182 197 28];app.FullscreenCheck.Position=[36 134 197 28];
            app.KeyTable.Visible='off';
            app.DarkKeyList=fps.designControl(app.SettingsPages(3),'KeyBindingsList',@uilistbox,'Position',app.KeyTable.Position, ...
                'FontColor',white,'BackgroundColor',ink, ...
                'ValueChangedFcn',@(~,~)app.selectKeyRow([app.DarkKeyList.Value 1]));
            controls=findall(app.SettingsPanel);
            for k=1:numel(controls)
                control=controls(k);
                if isa(control,'matlab.ui.control.Button') || isa(control,'matlab.ui.control.DropDown') || ...
                        isa(control,'matlab.ui.control.NumericEditField') || isa(control,'matlab.ui.control.Spinner')
                    set(control,'BackgroundColor',slate,'FontColor',white);
                elseif isprop(control,'FontColor')
                    control.FontColor=white;
                end
            end
            app.ResumeButton.BackgroundColor=[242 193 113]/255;
            app.ResumeButton.FontColor=ink;
            app.ResumeButton.FontWeight='bold';
            app.ExitButton.BackgroundColor=surface;
            app.ExitButton.FontColor=[255 192 179]/255;
            app.selectSettingsPage(1);
            app.TrialPanel=fps.designControl(app.UIFigure,'TrialResultsPanel',@uipanel,'Position',[260 146 520 352],'Visible','off', ...
                'BackgroundColor',ink,'BorderType','none','AutoResizeChildren','off');
            app.TrialSummaryTitle.Parent=app.TrialPanel;
            set(app.TrialSummaryTitle,'Position',[24 302 472 30],'FontSize',21,'FontColor',white);
            app.TrialSummaryInfo.Parent=app.TrialPanel;
            set(app.TrialSummaryInfo,'Position',[24 249 472 46],'FontSize',13,'FontColor',white);
            app.TrialSummaryTable.Parent=app.TrialPanel;
            set(app.TrialSummaryTable,'Position',[24 77 472 162],'FontSize',13, ...
                'ColumnWidth',{140 100 100 110},'BackgroundColor',[.97 .98 .99;.89 .93 .96], ...
                'ForegroundColor',ink);
            app.ExportTrialButton.Parent=app.TrialPanel;
            set(app.ExportTrialButton,'Position',[24 20 220 40],'FontSize',14, ...
                'BackgroundColor',[242 193 113]/255,'FontColor',ink,'FontWeight','bold');
            fps.designControl(app.TrialPanel,'TrialReturnButton',@uibutton,'Text','返回军械库','Position',[276 20 220 40], ...
                'FontSize',14,'BackgroundColor',slate,'FontColor',white, ...
                'ButtonPushedFcn',@(~,~)app.closeTrialSummary());
        end

        function selectSettingsPage(app,index)
            if isempty(app.SettingsPages),return;end
            set(app.SettingsPages,'Visible','off');set(app.SettingsNav,'FontColor',[239 245 248]/255,'BackgroundColor',[43 65 82]/255,'FontWeight','normal');
            set(app.SettingsPages(index),'Visible','on');
            set(app.SettingsNav(index),'BackgroundColor',[242 193 113]/255,'FontColor',[21 35 48]/255,'FontWeight','bold');
        end

        function setMapSize(app)
            app.layoutCombatUI();
            app.Store.write('minimap_size_v1',app.MapSizeMenu.Value);
        end

        function wireSettings(app)
            volumes=app.volumeControls();
            for k=1:numel(volumes)
                volumes(k).ValueChangingFcn=@(src,e)app.previewVolumes(src,e.Value);
                volumes(k).ValueChangedFcn=@(~,~)app.commitVolumes();
            end
            app.AnimationMenu.ValueChangedFcn=@(~,~)app.setQuality();
            app.ApplyMode.ButtonPushedFcn=@(~,~)app.applyMode();
            app.HomeRaid.ButtonPushedFcn=@(~,~)app.openRaidHub('');
            app.HomeTraining.ButtonPushedFcn=@(~,~)app.chooseMode(0);
            app.HomeDeathmatch.ButtonPushedFcn=@(~,~)app.chooseMode(5);
            app.HomeSettings.ButtonPushedFcn=@(~,~)app.openHomeSettings();
            app.HomeQuit.ButtonPushedFcn=@(~,~)app.closeGame();
            app.ReturnHomeButton.ButtonPushedFcn=@(~,~)app.leaveMode();
            app.RangeDistanceSlider.ValueChangedFcn=@(s,~)app.changeRangeDistance(s.Value);
            app.RangeTargetCount.ValueChangedFcn=@(s,~)app.changeRangeCount(s.Value);
            app.RangeTargetSpeed.ValueChangedFcn=@(~,~)app.storeRange();
            app.UnlimitedMoneyCheck.ValueChangedFcn=@(~,~)app.setUnlimitedMoney(true);
            app.DebugCheck.ValueChangedFcn=@(s,~)app.setDebugMode(s.Value);
            app.RefillButton.ButtonPushedFcn=@(~,~)app.refillDebug();
            app.DebugMoving.ValueChangedFcn=@(~,~)app.toggleRangeMotion();
            app.ExportTrialButton.ButtonPushedFcn=@(~,~)app.exportTrial();
        end

        function controls=volumeControls(app)
            controls=[app.MasterVolume app.WeaponVolume app.StepVolume app.FeedbackVolume app.OtherVolume];
        end

        function previewVolumes(app,source,value)
            controls=app.volumeControls();
            levels=[controls.Value];levels(controls==source)=value;
            app.Sound.setLevels(levels/100);
        end

        function commitVolumes(app)
            controls=app.volumeControls();
            app.Sound.setLevels([controls.Value]/100);
            app.savePreferences();
        end

        function applyMode(app)
            if app.ModeSelect.Value==105,app.openRaidHub('');return;end
            app.changeMode();
            app.savePreferences();
        end

        function commitSensitivity(app,value)
            app.setSensitivity(value);
            app.savePreferences();
        end

        function setQuality(app)
            if ~isempty(app.Quality),app.Quality.setQuality(app.DetailCheck.Value,app.BakedShade.Value);end
            if ~isempty(app.KnifeView),app.KnifeView.setAnimationDetail(app.AnimationMenu.Value);end
            app.savePreferences();
        end

        function restorePreferences(app)
            defaults=struct('Sensitivity',.2,'Map',3,'Animation',3,'Shading',true, ...
                'Fullscreen',false,'Mode',5,'Moving',false,'Volumes',ones(1,5)*100);
            p=app.Store.read('settings_v1',defaults);
            keys=fieldnames(defaults);
            if ~isstruct(p) || ~all(isfield(p,keys)) || ~all(cellfun(@(k) ...
                    isnumeric(p.(k)) || islogical(p.(k)),keys))
                p=defaults;
            end
            for k=1:numel(keys)
                key=keys{k};
                if numel(p.(key))~=numel(defaults.(key)) || ~isreal(p.(key)) || any(~isfinite(p.(key)),'all')
                    p.(key)=defaults.(key);
                end
            end
            app.setSensitivity(p.Sensitivity);
            app.DetailCheck.Value=max(1,min(3,round(p.Map)));
            app.AnimationMenu.Value=max(1,min(3,round(p.Animation)));
            app.BakedShade.Value=logical(p.Shading);
            if isscalar(p.Mode) && any(p.Mode==[0 5 105]),app.ModeSelect.Value=p.Mode;end
            app.DebugMoving.Value=logical(p.Moving);
            volumes=app.volumeControls();
            for k=1:numel(volumes),volumes(k).Value=max(0,min(100,p.Volumes(k)));end
            app.setQuality();
            app.commitVolumes();
            if p.Fullscreen,app.UIFigure.WindowState='fullscreen';end
            scale=app.Store.read('minimap_size_v1',1);
            if isscalar(scale) && isnumeric(scale) && ismember(scale,app.MapSizeMenu.ItemsData)
                app.MapSizeMenu.Value=scale;
            end
            app.LoadedPreferences=true;
            if ~app.Store.Available,app.SettingsTitle.Text='设置（本地存档不可用）';end
        end

        function savePreferences(app)
            if ~app.LoadedPreferences || ~app.Store.Available,return;end
            volumes=app.volumeControls();
            data=struct('Sensitivity',app.SensitivityField.Value,'Map',app.DetailCheck.Value, ...
                'Animation',app.AnimationMenu.Value,'Face',3, ...
                'Shading',app.BakedShade.Value,'Fullscreen',strcmp(app.UIFigure.WindowState,'fullscreen'), ...
                'Mode',app.ModeSelect.Value,'Moving',app.DebugMoving.Value,'Volumes',[volumes.Value]);
            if ~app.Store.write('settings_v1',data),app.SettingsTitle.Text='设置（保存失败）';end
        end

        function wireKeys(app)
            app.Bindings=fps.KeyBindings(app.Store.read('keybindings_v1',struct()));
            try
                root=fileparts(which(class(app)));
                NET.addAssembly(fullfile(root,'fps_keys_v3.dll'));
                app.KeyDevice=FpsKeysV3.Keyboard();
                app.NativeInputReady=true;app.syncKeys();
            catch err
                app.NativeInputReady=false;
                warning('fps:Keys','Keyboard polling unavailable: %s',err.message);
            end
            editable=app.Bindings.Editable;
            app.KeyAction.Items=app.Bindings.Labels(editable);app.KeyAction.ItemsData=editable;
            [keys,~]=app.Bindings.options();
            app.KeyChoice.Items=cellfun(@fps.KeyBindings.display,keys,'UniformOutput',false);
            app.KeyChoice.ItemsData=keys;
            app.KeyAction.ValueChangedFcn=@(~,~)app.refreshKeys();
            app.KeyTable.CellSelectionCallback=@(~,e)app.selectKeyRow(e.Indices);
            app.KeyAssign.ButtonPushedFcn=@(~,~)app.saveKeyChoice();
            app.KeyDefaults.ButtonPushedFcn=@(~,~)app.resetKeyChoices();
            app.refreshKeys();
        end

        function selectKeyRow(app,index)
            if isempty(index),return;end
            app.KeyAction.Value=app.Bindings.Editable(index(1,1));app.refreshKeys();
        end

        function refreshKeys(app)
            rows=app.Bindings.rows();app.KeyTable.Data=rows;
            labels=cellfun(@(name,key)[name '     ' key],rows(:,1),rows(:,2),'UniformOutput',false);
            app.DarkKeyList.Items=labels;
            app.DarkKeyList.ItemsData=1:size(rows,1);
            app.DarkKeyList.Value=find(app.Bindings.Editable==app.KeyAction.Value,1);
            app.KeyChoice.Value=app.Bindings.Keys{app.KeyAction.Value};
        end

        function saveKeyChoice(app)
            previous=app.Bindings.snapshot();
            [ok,note]=app.Bindings.bind(app.KeyAction.Value,app.KeyChoice.Value);
            if ok,app.commitKeys(previous);else,app.KeyStatus.Text=note;end
        end

        function resetKeyChoices(app)
            previous=app.Bindings.snapshot();
            app.Bindings.reset();app.commitKeys(previous);
        end

        function commitKeys(app,previous)
            if app.Store.Available
                if app.Store.write('keybindings_v1',app.Bindings.snapshot())
                    app.KeyStatus.Text='键位已保存。';
                else
                    app.Bindings=fps.KeyBindings(previous);
                    app.KeyStatus.Text='保存失败，继续使用原键位。';
                end
            else
                app.KeyStatus.Text='已应用，本次运行有效。';
            end
            app.syncKeys();app.refreshKeys();
        end

        function syncKeys(app)
            app.Keys=struct();app.InputMask=uint32(0);app.CommandLatch=struct();
            if app.NativeInputReady
                app.KeyDevice.Configure(char(app.Bindings.virtualKeyList()));
                snapshot=app.physicalMask();
                if snapshot>=0,app.InputMask=uint32(snapshot);end
            end
        end

        function mask=physicalMask(app)
            mask=-1;
            if app.NativeInputReady,mask=double(app.KeyDevice.Read(app.UIFigure.Name));end
        end

        function physicalDown(app,key)
            if strcmp(app.State,'hub'),app.pressKey(key);return;end
            if ~isempty(app.ContainerLock) && ~strcmp(key,'escape'),app.ContainerLock.press(key);return;end
            if strcmp(app.Bindings.resolve(key),'e')
                if app.SearchKeyHeld,return;end
                app.SearchKeyHeld=true;
            end
            polling=app.MouseCaptured || ((strcmp(app.State,'paused') || app.canRaidBuy()) && strcmp(app.MenuTimer.Running,'on'));
            if strcmp(key,'escape')
                if polling && app.NativeInputReady && double(app.KeyDevice.ReadEscape(app.UIFigure.Name))>=0
                    return
                end
                app.sampleEscape(true);return
            end
            if ~isempty(app.InventoryWorkshop) && strcmp(app.InventoryWorkshop.Panel.Visible,'on')
                app.pressKey(key);return
            end
            action=app.Bindings.resolve(key);
            if ~isempty(action)
                if app.MouseCaptured && app.NativeInputReady,return;end
                app.pressKey(action);
            elseif any(strcmp(key,{'return','comma','period'}))
                app.pressKey(key);
            end
        end

        function physicalUp(app,key)
            if strcmp(key,'escape'),app.sampleEscape(false);return;end
            if strcmp(app.Bindings.resolve(key),'e')
                app.SearchKeyHeld=false;app.releaseKey('e');
            end
            if ~isempty(app.ContainerLock),app.ContainerLock.unpress(key);return;end
            if ~isempty(app.InventoryWorkshop) && strcmp(app.InventoryWorkshop.Panel.Visible,'on')
                app.releaseKey(key);return
            end
            action=app.Bindings.resolve(key);
            if ~isempty(action)
                app.releaseKey(action);
            end
        end

        function ensureMenuTimer(app)
            if isempty(app.MenuTimer) || ~app.NativeInputReady || strcmp(app.MenuTimer.Running,'on'),return;end
            start(app.MenuTimer);
        end

        function pollMenuEscape(app,sample)
            if ~strcmp(app.State,'paused') && ~app.canRaidBuy(),return;end
            if nargin==1,sample=double(app.KeyDevice.ReadEscape(app.UIFigure.Name));end
            if sample>=0,app.sampleEscape(sample==1);end
        end

        function sampleEscape(app,held)
            previous=app.EscapeHeld;app.EscapeHeld=held;
            if previous==held,return;end
            if ~held
                app.releaseKey('escape');
            elseif ~previous
                app.pressKey('escape');
            end
        end

        function openRange(app)
            app.chooseMode(0);
        end

        function alpha=opticBlend(app,when)
            alpha=0;
            if app.ActiveWeaponIndex==2 && ~app.KnifeEquipped && app.Accessories.installed() && ...
                    app.ActiveWeapon.ReloadEnds==0 && strcmp(app.State,'running')
                alpha=app.Accessories.blend(when);
            end
        end

        function value=opticMagnification(app)
            alpha=app.opticBlend(app.Elapsed);
            value=1;
            if alpha>0,value=1+(app.ActiveWeapon.Definition.OpticZoom-1)*alpha;end
        end

        function fov=currentFov(app)
            fov=2*atand(tand(27.5)/app.opticMagnification());
            if app.ScopeLevel==1,fov=20;elseif app.ScopeLevel==2,fov=8;end
        end

        function buildOpticOverlay(app)
            app.OpticGroup=hggroup('Parent',app.ScopeAxes,'Visible','off');
            color=[1 .19 .13];
            app.ReflexReticle=line('Parent',app.OpticGroup,'XData',0,'YData',0,'Marker','.', ...
                'MarkerSize',18,'Color',color,'HitTest','off','PickableParts','none');
            app.HoloReticle=hggroup('Parent',app.OpticGroup,'Visible','off');
            angle=linspace(0,2*pi,73);
            line('Parent',app.HoloReticle,'XData',9*cos(angle),'YData',9*sin(angle), ...
                'Color',color,'LineWidth',1,'HitTest','off','PickableParts','none');
            line('Parent',app.HoloReticle,'XData',0,'YData',0,'Marker','.', ...
                'MarkerSize',9,'Color',color,'HitTest','off','PickableParts','none');
            app.LaserRay=line(app.ArenaAxes,nan,nan,nan,'Visible','off', ...
                'LineWidth',.7,'HitTest','off','PickableParts','none');
        end

        function restoreUnlimitedMoney(app)
            settings=app.Store.read('sandbox_options_v1',struct('UnlimitedMoney',true));
            if isstruct(settings) && isfield(settings,'UnlimitedMoney') && ...
                    isscalar(settings.UnlimitedMoney) && any(settings.UnlimitedMoney==[false true])
                app.UnlimitedMoneyCheck.Value=logical(settings.UnlimitedMoney);
            end
            app.setUnlimitedMoney(false);
        end

        function setUnlimitedMoney(app,persist)
            on=app.UnlimitedMoneyCheck.Value;
            app.Session.setUnlimitedMoney(strcmp(app.Session.Mode,'practice') || (on && ~strcmp(app.Session.Mode,'raid')));
            app.KitModel.setUnlimitedBudget(on);
            if ~isempty(app.ShopPanel),app.refreshShop();end
            if ~isempty(app.Workbench),app.Workbench.refreshBudget();end
            if persist,app.Store.write('sandbox_options_v1',struct('UnlimitedMoney',on));end
        end

        function applyKit(app)
            if isempty(app.KitModel),return;end
            ids=app.KitModel.Equipped;extras=app.Accessories.Choices;
            tuning=app.Accessories.Tuning;tuning(1)=app.KitModel.InstalledPosition;
            tuning=fps.KitCalibration.normalize(ids,extras,tuning);
            definition=fps.KitCalibration.configuration(app.KitModel,ids,extras,tuning);
            app.Weapons{2}.tune(definition);
            for index=1:3
                capacities=fps.Armory.capacities(index);
                app.Weapons{index}.setMagazineCapacity(capacities(app.Armory.Magazine(index)));
                if index~=2
                    app.Weapons{index}.setHipRecoilScale(fps.OpticSetup.hipFactor(app.Armory.Laser(index)));
                end
            end
            if ~isempty(app.KnifeView)
                app.KnifeView.setKit(ids,tuning(1),definition.EquipHandling,extras,tuning);
                app.KnifeView.setArmory(app.Armory.Magazine,app.Armory.Laser);
            end
        end


        function updateFeedback(app)
            if app.KillStreak>0 && (app.Elapsed>=app.KillChainResetAt || app.Elapsed-app.LastKillAt>=8)
                app.KillStreak=0;app.KillChainResetAt=inf;
            end
            app.updateKillAnimation();
            if app.Elapsed>app.HitUntil,app.HitInfo.Visible='off';end
            if app.Elapsed>app.HurtUntil,app.HurtInfo.Visible='off';end
            if app.DebugEnabled && app.Elapsed>=app.DebugNext
                app.DebugNext=app.Elapsed+.1;
                [cone,~]=app.ActiveWeapon.accuracy(app.Elapsed,norm(app.Velocity),app.Grounded,app.CrouchBlend>.5,app.ScopeLevel>0);
                app.DebugInfo.Text=sprintf('F2 DEBUG  B FREE SHOP  1 PRIMARY 2 USP 3 KNIFE  Q SWAP  F6 RESET\n%s  %d/∞ | %.2fm/s | %.2fmrad\nShift 蹲 %.0f%% | 命中 %s -%d', ...
                    app.ActiveWeapon.Definition.Name,app.ActiveWeapon.Magazine,norm(app.Velocity), ...
                    cone*1000,app.CrouchBlend*100,app.LastHitRegion,app.LastHitDamage);
            end
        end

        function registerKill(app,headshot)
            if app.Elapsed>=app.KillChainResetAt || app.Elapsed-app.LastKillAt>=8
                app.KillStreak=0;app.KillChainResetAt=inf;
            end
            app.LastKillAt=app.Elapsed;
            if app.KillStreak>=5,return;end
            app.KillStreak=app.KillStreak+1;
            if app.KillStreak==5,app.KillChainResetAt=app.Elapsed+8;end
            app.KillStartedAt=app.Elapsed;app.KillUntil=app.Elapsed+2.6;
            app.LastKillPose=[];app.NextKillPose=0;
            names={'一杀','二杀','三杀','四杀','五杀'};count=min(5,app.KillStreak);
            suffix='';if headshot,suffix=' · 爆头';end
            if count==5,app.KillBanner.FontColor=[1 .85 .48];else,app.KillBanner.FontColor=[.64 1 .83];end
            app.KillBanner.Text=[names{count} suffix];app.KillBanner.Visible='on';app.KillBadge.Visible='on';
            if ~isempty(app.Sound),app.Sound.playKill(count,headshot);end
        end

        function healthDamage(app,damage,attacker)
            if damage<=0 || app.Session.Health<=0 || app.Elapsed<app.PlayerGraceUntil,return;end
            before=app.Session.Health;app.Session.takeDamage(damage);lost=before-app.Session.Health;
            app.HurtUntil=app.Elapsed+.65;app.HitSlowUntil=app.Elapsed+.55;app.Velocity=.65*app.Velocity;app.Vitals.invalidate();
            delta=attacker-app.Position;angle=atan2(sin(atan2(delta(2),delta(1))-app.Yaw),cos(atan2(delta(2),delta(1))-app.Yaw));
            if abs(angle)<pi/4,side='前方';elseif abs(angle)>3*pi/4,side='后方';elseif angle>0,side='左侧';else,side='右侧';end
            app.HurtInfo.Text=sprintf('%s来袭  −%d',side,lost);app.HurtInfo.Visible='on';app.Sound.playHurt();
            if app.Session.Health<=0 && strcmp(app.Session.Mode,'raid')
                app.Loot.clearInventory();app.Loot.setRaidBag(0);app.Session.raidLoss();app.Session.finishRaid('行动失败');app.CombatLive=false;
                app.RaidRecap='行动失败，本局物资遗失';app.RaidBest=0;
                app.pauseRound();app.SettingsTitle.Text=app.RaidRecap;app.ResumeButton.Text='返回个人据点';
            elseif app.Session.Health<=0 && strcmp(app.Session.Mode,'deathmatch')
                app.Deaths=app.Deaths+1;app.PlayerRespawnAt=app.Elapsed+3;app.ScopeLevel=0;
                app.TriggerHeld=false;app.LastScopeState=-1;app.updateScope();
            end
        end

        function processTrigger(app,held,dt)
            weapon=app.ActiveWeapon;
            if app.KnifeEquipped
                if held && ~app.TriggerHeld,app.fire();end
                app.TriggerHeld=held;return
            end
            if ~held,weapon.update(app.Elapsed);app.AutoNext=app.Elapsed;app.TriggerHeld=false;return;end
            if weapon.ReloadEnds>0
                weapon.update(app.Elapsed);app.AutoNext=app.Elapsed;
                if weapon.ReloadEnds>0,app.TriggerHeld=true;return;end
            end
            if ~weapon.Definition.Automatic
                if ~app.TriggerHeld,app.fire();end
            else
                if ~app.TriggerHeld,app.AutoNext=app.Elapsed;end
                app.AutoNext=max(app.AutoNext,app.Elapsed-min(.18,dt));
                for k=1:4
                    when=max([app.AutoNext,weapon.LastShot+weapon.Definition.Interval,app.SwitchUntil]);
                    if when>app.Elapsed+1e-7,break;end
                    app.fire(when);app.AutoNext=when+weapon.Definition.Interval;
                    if weapon.ReloadEnds>0 || ~strcmp(app.State,'running'),break;end
                end
            end
            app.TriggerHeld=true;
        end

        function clearFeedback(app)
            app.KillUntil=0;app.HitUntil=0;app.HurtUntil=0;
            if ~isempty(app.KillBadge)
                app.KillBadge.Visible='off';app.KillBanner.Visible='off';app.HitInfo.Visible='off';app.HurtInfo.Visible='off';
                app.ResultBadge.Visible='off';
            end
        end

        function waitForGameFocus(app)
            app.releaseMouse();app.Keys=struct();app.Velocity=[0 0];
            app.TriggerHeld=false;app.AwaitingGameFocus=true;
        end

        function ready=resumeGameFocus(app,snapshot)
            ready=~app.NativeInputReady || snapshot>=0;
            if ~ready,return;end
            app.AwaitingGameFocus=false;
            if snapshot>=0
                app.InputMask=uint32(snapshot);
                app.EscapeHeld=logical(bitget(app.InputMask,14));
                if ~app.EscapeHeld,app.releaseKey('escape');end
            end
            app.captureMouse();
        end

        function pollGameplayInput(app,mask)
            if mask<0,app.waitForGameFocus();return;end
            mask=uint32(mask);previous=app.InputMask;app.InputMask=mask;
            actions=app.Bindings.Actions;
            for k=[1:6 8 24:27],app.Keys.(actions{k})=logical(bitget(mask,k));end
            app.sampleEscape(logical(bitget(mask,14)));
            if ~strcmp(app.State,'running'),return;end
            for k=[7 9:13 15:23]
                down=logical(bitget(mask,k));wasDown=logical(bitget(previous,k));
                if ~down,app.releaseKey(actions{k});
                elseif ~wasDown,app.pressKey(actions{k});end
                if ~strcmp(app.State,'running'),return;end
            end
        end

        function updateVitals(app)
            if isempty(app.Vitals),return;end
            remaining=0;if app.PlayerRespawnAt>0,remaining=max(0,app.PlayerRespawnAt-app.Elapsed);end
            kills=app.Session.Kills;if strcmp(app.Session.Mode,'practice'),kills=app.Score/100;end
            app.Vitals.update(app.Session.Health,app.Session.Armor,kills,app.Deaths,remaining, ...
                app.Elapsed<app.PlayerGraceUntil,strcmp(app.Session.Mode,'practice'),app.Elapsed,strcmp(app.Session.Mode,'raid'),app.Session.armorLimit());
        end

        function updateReloadAudio(app)
            if app.KnifeEquipped,return;end
            weapon=app.ActiveWeapon;
            if weapon.ReloadEnds<=0,return;end
            if app.ReloadAudioEnd~=weapon.ReloadEnds
                app.ReloadAudioEnd=weapon.ReloadEnds;app.ReloadAudioStage=0;
            end
            phase=1-(weapon.ReloadEnds-app.Elapsed)/weapon.Definition.ReloadTime;
            if app.ReloadAudioStage<1 && phase>=.10,app.Sound.playReload(app.ActiveWeaponIndex,1);app.ReloadAudioStage=1;end
            if app.ReloadAudioStage<2 && phase>=.58,app.Sound.playReload(app.ActiveWeaponIndex,2);app.ReloadAudioStage=2;end
        end

        function updateWeaponEffects(app)
            if app.KnifeEquipped,return;end
            weapon=app.ActiveWeapon;
            if app.ActiveWeaponIndex==4 && weapon.ReloadEnds==0 && isfinite(weapon.LastShot)
                if app.BoltShot~=weapon.LastShot,app.BoltShot=weapon.LastShot;app.BoltStage=0;end
                age=app.Elapsed-weapon.LastShot;
                if app.BoltStage<1 && age>=.30,app.Sound.playBolt(1);app.BoltStage=1;end
                if app.BoltStage<2 && age>=.78,app.Sound.playBolt(2);app.BoltStage=2;end
            end
        end

        function updateAmmoHUD(app)
            if isempty(app.AmmoLabel),return;end
            if ~strcmp(app.State,'running'),app.AmmoLabel.Visible='off';return;end
            if app.Elapsed<app.HudNextAt,return;end
            app.HudNextAt=app.Elapsed+.1;weapon=app.ActiveWeapon;
            if app.KnifeEquipped
                text='M9  ·  绿宝石';
                if ~strcmp(text,app.LastAmmoText),app.AmmoLabel.Text=text;app.LastAmmoText=text;end
                app.AmmoLabel.Visible='on';return
            end
            reserve=sprintf('%d',weapon.Reserve);if isinf(weapon.Reserve),reserve='∞';end
            suffix='';if weapon.ReloadEnds>0,suffix='   换弹中';end
            text=sprintf('%s   %02d / %s%s',weapon.Definition.Name,weapon.Magazine,reserve,suffix);
            if ~strcmp(text,app.LastAmmoText),app.AmmoLabel.Text=text;app.LastAmmoText=text;end
            app.AmmoLabel.Visible='on';
        end

        function updateKillAnimation(app)
            if app.KillUntil<=0 || app.Elapsed>app.KillUntil
                if app.KillUntil>0,app.KillUntil=0;app.KillBadge.Visible='off';app.KillBanner.Visible='off';end
                return
            end
            if app.Elapsed<app.NextKillPose,return;end
            app.NextKillPose=app.Elapsed+1/30;
            age=app.Elapsed-app.KillStartedAt;remaining=app.KillUntil-app.Elapsed;
            if age<.15
                u=max(0,age/.15);scale=.65+.50*(1-(1-u)^3);rise=18*(1-u);
            elseif age<.32
                u=(age-.15)/.17;scale=1.15-.15*u;rise=0;
            elseif remaining<.25
                u=max(0,remaining/.25);scale=.72+.28*u;rise=-20*(1-u);
            else,scale=1;rise=0;end
            bounds=app.UIFigure.Position(3:4);width=156*scale;height=188*scale;
            position=[bounds(1)/2-width/2 76+rise width height];
            if isempty(app.LastKillPose) || max(abs(position-app.LastKillPose))>.5
                app.KillBadge.Position=position;app.KillBanner.FontSize=round(29+4*(scale-1));app.LastKillPose=position;
            end
        end

        function toggleKnife(app)
            if app.KnifeEquipped,app.equipWeapon(app.ActiveWeaponIndex);return;end
            app.KnifeEquipped=true;app.ScopeLevel=0;app.Accessories.reset();
            app.ActiveWeapon.cancelReload();app.SwitchUntil=app.Elapsed+app.KnifeView.drawDuration(5);app.AutoNext=app.SwitchUntil;app.HudNextAt=0;
            app.MuzzleFlash.Visible='off';app.Tracer.Visible='off';app.KnifeView.equip(app.Elapsed);
            if ~isempty(app.Sound),app.Sound.playEquip(1);end
            app.LastScopeState=-1;app.LastCamera=[];app.updateCamera();
        end

        function makeRifle(app,mesh)
            vertices = mesh.Vertices; faces = mesh.Faces; colors = mesh.Colors;
            app.Rifle = hgtransform('Parent',app.ArenaAxes);
            app.RifleBody = patch('Parent',app.Rifle,'Vertices',vertices,'Faces',faces, ...
                'FaceVertexCData',colors,'FaceColor','flat','EdgeColor','none','HitTest','off','PickableParts','none');
            % Reused flash geometry follows the imported barrel tip.
            app.MuzzleFlash = patch('Parent',app.Rifle, ...
                'Vertices',[0.343 0 0.017; 0.48 0 0.017; 0.355 -0.050 0.017; ...
                    0.355 0.050 0.017; 0.355 0 -0.038; 0.355 0 0.072], ...
                'Faces',[1 3 2; 1 4 2; 1 5 2; 1 6 2], ...
                'FaceColor',[1 0.70 0.20],'EdgeColor','none','Visible','off','HitTest','off','PickableParts','none');
            app.MuzzleFlash.Vertices=app.MuzzleFlash.Vertices+app.RifleMuzzle-[.342 0 .017];
        end

        function updateRifle(app,direction,right,up)
            if isempty(app.KnifeView),return;end
            app.KnifeView.update(app.Elapsed,app.eyePosition(),direction,right,up, ...
                app.ActiveWeapon.ReloadEnds,app.ActiveWeapon.Definition.ReloadTime,norm(app.Velocity), ...
                app.opticBlend(app.Elapsed),app.opticMagnification());
            app.Muzzle=app.KnifeView.Muzzle;
            index=app.ActiveWeaponIndex;
            laser=1;
            if index==2,laser=app.Accessories.Choices(2);
            elseif index<=3,laser=app.Armory.Laser(index);end
            show=laser>1 && ~app.KnifeEquipped && ...
                app.Session.Health>0 && strcmp(app.State,'running') && app.opticBlend(app.Elapsed)<.60;
            if show && ~isempty(app.KnifeView.LaserOrigin)
                base=app.KnifeView.LaserOrigin;
                segment=[base;base+.44*direction];
                set(app.LaserRay,'XData',segment(:,1),'YData',segment(:,2),'ZData',segment(:,3), ...
                    'Color',fps.OpticSetup.color(laser),'Visible','on');
            elseif strcmp(app.LaserRay.Visible,'on'),app.LaserRay.Visible='off';end
            if strcmp(app.MuzzleFlash.Visible,'on')
                app.MuzzleFlash.Vertices=app.Muzzle+[zeros(1,3);.10*direction;.025*right;-.025*right;.025*up;-.025*up];
            end
        end

        function rig = createCursorRig(~)
            rig = [];
            if ~ispc || ~NET.isNETSupported
                return
            end
            persistent assemblyLoaded
            try
                if isempty(assemblyLoaded)
                    folder = tempname;
                    mkdir(folder)
                    file = fullfile(folder,'NeonRangeCursor26.dll');
                    payload = [ ...
                        'TVqQAAMAAAAEAAAA//8AALgAAAAAAAAAQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAgAAAAA4fug4AtAnN' ...
                        'IbgBTM0hVGhpcyBwcm9ncmFtIGNhbm5vdCBiZSBydW4gaW4gRE9TIG1vZGUuDQ0KJAAAAAAAAABQRQAATAEDAGcS62oAAAAA' ...
                        'AAAAAOAAAiELAQsAABAAAAAGAAAAAAAA7i4AAAAgAAAAQAAAAAAAEAAgAAAAAgAABAAAAAAAAAAEAAAAAAAAAACAAAAAAgAA' ...
                        'AAAAAAMAQIUAABAAABAAAAAAEAAAEAAAAAAAABAAAAAAAAAAAAAAAKAuAABLAAAAAEAAAMgCAAAAAAAAAAAAAAAAAAAAAAAA' ...
                        'AGAAAAwAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAIAAACAAAAAAAAAAAAAAA' ...
                        'CCAAAEgAAAAAAAAAAAAAAC50ZXh0AAAA9A4AAAAgAAAAEAAAAAIAAAAAAAAAAAAAAAAAACAAAGAucnNyYwAAAMgCAAAAQAAA' ...
                        'AAQAAAASAAAAAAAAAAAAAAAAAABAAABALnJlbG9jAAAMAAAAAGAAAAACAAAAFgAAAAAAAAAAAAAAAAAAQAAAQgAAAAAAAAAA' ...
                        'AAAAAAAAAADQLgAAAAAAAEgAAAACAAUAaCUAADgJAAABAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA' ...
                        'AAAAAAAAAAAAAAAAAAAAABswBQAXAgAAAQAAERYTCAJ7AQAABCUTChIIKAUAAAoCKA8AAAYoAQAABgogAAIAAHMGAAAKCwYH' ...
                        'B28HAAAKKAIAAAYmB28IAAAKDAgDKAkAAAosHAgDcgEAAHAoCgAAChpvCwAACi0IFhMJ3bABAAASBP4VAwAAAgYSAygDAAAG' ...
                        'LAoGEgQoBAAABi0IFhMJ3YwBAAASBv4VBAAAAhIGEgR7CAAABAQSA3sMAAAEbFooDAAACmlYfQoAAAQSBhIEewkAAAQFEgN7' ...
                        'DQAABGxaKAwAAAppWH0LAAAEEgYSBHsIAAAEDgQSA3sMAAAEbFooDAAACmlYfQwAAAQSBhIEewkAAAQOBRIDew0AAARsWigM' ...
                        'AAAKaVh9DQAABBEGEwUSBXsMAAAEEgV7CgAABFkfKDIpEgV7DQAABBIFewsAAARZHygyFigBAAAGBigNAAAKLQkSBSgIAAAG' ...
                        'LQgWEwndvgAAAAIRBX0EAAAEAgZ9AgAABAISB/4VAwAAAhIHEgV7CgAABBIFewwAAARYGFt9CAAABBIHEgV7CwAABBIFew0A' ...
                        'AARYGFt9CQAABBEHfQMAAAQCFygQAAAGFv4BfQUAAAQCKA4AAAp9BwAABAJ8AwAABHsIAAAEAnwDAAAEewkAAAQoBgAABi0L' ...
                        'AigPAAAGFhMJ3i0CAv4GDgAABnMPAAAKFB9QH1BzEAAACn0GAAAEFxMJ3gwRCCwHEQooEQAACtwRCSoAQRwAAAIAAAADAAAA' ...
                        'BQIAAAgCAAAMAAAAAAAAABswAwAlAQAAAgAAERYTBAJ7AQAABCUTBhIEKAUAAAoCewIAAAR+EgAACigTAAAKLRsoAQAABgJ7' ...
                        'AgAABCgNAAAKLQkSACgFAAAGLRMCKA8AAAYbjRAAAAETBd3PAAAAAigOAAAKfQcAAAQSAHsIAAAEAnwDAAAEewgAAARZCxIA' ...
                        'ewkAAAQCfAMAAAR7CQAABFkMBy0DCCwtAnwDAAAEewgAAAQCfAMAAAR7CQAABCgGAAAGLRACKA8AAAYbjRAAAAETBd5pFygQ' ...
                        'AAAGDQktBwIXfQUAAAQbjRAAAAETBxEHFiMAAAAAAADwP6ERBxcHbKERBxgIbKERBxkJLAgCewUAAAQtAxYrARdsoREHGhgo' ...
                        'EAAABi0DFisBF2yhEQcTBd4MEQQsBxEGKBEAAArcEQUqAAAAQRwAAAIAAAADAAAAEwEAABYBAAAMAAAAAAAAABswAgAkAAAA' ...
                        'AwAAERYKAnsBAAAEJQsSACgFAAAKAigPAAAG3goGLAYHKBEAAArcKgEQAAACAAIAFxkACgAAAAAbMAIAWwAAAAMAABEWCgJ7' ...
                        'AQAABCULEgAoBQAACgJ7AgAABH4SAAAKKA0AAAosKygBAAAGAnsCAAAEKA0AAAotEygOAAAKAnsHAAAEWX4UAAAKMQYCKA8A' ...
                        'AAbeCgYsBgcoEQAACtwqAAEQAAACAAIATlAACgAAAAATMAIAnAAAAAQAABECewYAAAQsEgJ7BgAABG8VAAAKAhR9BgAABAJ7' ...
                        'AgAABH4SAAAKKA0AAAosZBIAKAoAAAYsWxIAewoAAAQCfAQAAAR7CgAABDNHEgB7CwAABAJ8BAAABHsLAAAEMzMSAHsMAAAE' ...
                        'AnwEAAAEewwAAAQzHxIAew0AAAQCfAQAAAR7DQAABDMLfhIAAAooCQAABiYCfhIAAAp9AgAABCpOAigHAAAGIACAAABfFv4B' ...
                        'Fv4BKkoCcxYAAAp9AQAABAIoFgAACioAQlNKQgEAAQAAAAAADAAAAHY0LjAuMzAzMTkAAAAABQBsAAAA8AMAACN+AABcBAAA' ...
                        'nAMAACNTdHJpbmdzAAAAAPgHAAAMAAAAI1VTAAQIAAAQAAAAI0dVSUQAAAAUCAAAJAEAACNCbG9iAAAAAAAAAAIAAAFXFQIU' ...
                        'CQIAAAD6JTMAFgAAAQAAABIAAAAEAAAADQAAABEAAAAVAAAAFwAAAAIAAAAEAAAAAQAAAAoAAAABAAAAAgAAAAIAAAAAAAoA' ...
                        'AQAAAAAABgBXAFAABgBeAFAABgCIAHwABgA/AS4BBgDSAbMBBgA4AhgCBgBYAhgCBgCIArMBBgCmAi4BBgDKAlAABgDmAlAA' ...
                        'BgACA1AABgANA1AACgAnAxQDBgA+Ay4BBgBiA1AABgB7A7MBBgCRA7MBAAAAAAEAAAAAAAEAAQABARAAIAAqAAUAAQABAAsB' ...
                        'EAA8AAAACQAIABIACwEQAEIAAAAJAAoAEgAhAA8BRAABABQBRwABABsBSgABACIBTgABACgBUgABAEUBVQABAE4BWQAGAI8B' ...
                        'eAAGAJEBeAAGAJMBeAAGAJgBeAAGAJwBeAAGAKIBeAAAAAAAgACRIGgACgABAAAAAACAAJEglgAOAAEAAAAAAIAAkSCkABYA' ...
                        'BAAAAAAAgACRILIAHgAGAAAAAACAAJEgwQAmAAgAAAAAAIAAkSDOAC0ACQAAAAAAgACRINsAMwALAAAAAACAAJEg7AA4AAwA' ...
                        'AAAAAIAAkSD3AD8ADQAAAAAAgACRIAEBOAAOAFAgAAAAAIYAWQFcAA8AkCIAAAAAhgBhAWUAFADgIwAAAACGAGgBagAUACAk' ...
                        'AAAAAIEAcAFuABQAmCQAAAAAgQB2AWoAFQBAJQAAAACRAIQBcwAVAFQlAAAAAIYYiQFqABYAAAABABQBAAACAKkBAAADACIB' ...
                        'AAABABQBAgACAK4BAAABABQBAAACAN8BAgABAN8BAAABAOUBAAACAOcBAAABAOkBAAABAK4BAAABAK4BAgABAK4BAAABAO0B' ...
                        'AAACAPMBAAADAPgBAAAEAPwBAAAFAAICAAABAAkCAAABABECKQCJAWoAMQCJAXsAOQCJAWoAQQCJAYAASQCuAoUAGQCJAXsA' ...
                        'GQC0AowACQDBApAAUQDRApQAUQDfApoAUQD3AqAAYQAHA6cAaQDRAqwAcQAxA7IAeQCJAbYAIQCJAbwASQBMA8UAaQBRA0cA' ...
                        'aQBWA6wAcQBpA1kAIQBzA2oACQCJAWoAiQCJAfYALgATAPwALgAbAAUBygDeAOwA8QCbAgABAwBoAAEABAEFAJYAAQAAAQcA' ...
                        'pAABAAABCQCyAAEAAAELAMEAAQAAAQ0AzgABAAABDwDbAAEAAAERAOwAAQAAARMA7AABAAABFQABAQEABIAAAAAAAAAAAAAA' ...
                        'AAAAAAAAdgIAAAQAAAAAAAAAAAAAAAEARwAAAAAABAAAAAAAAAAAAAAAAQBQAAAAAAADAAIABAACAAAAADxNb2R1bGU+AE5l' ...
                        'b25SYW5nZUN1cnNvcjI2LmRsbABDdXJzb3JSaWcATmVvblJhbmdlVGFjdGljYWwAUG9pbnQAUmVjdABtc2NvcmxpYgBTeXN0' ...
                        'ZW0AT2JqZWN0AFZhbHVlVHlwZQBHZXRGb3JlZ3JvdW5kV2luZG93AFN5c3RlbS5UZXh0AFN0cmluZ0J1aWxkZXIAR2V0V2lu' ...
                        'ZG93VGV4dABHZXRDbGllbnRSZWN0AENsaWVudFRvU2NyZWVuAEdldEN1cnNvclBvcwBTZXRDdXJzb3JQb3MAR2V0QXN5bmNL' ...
                        'ZXlTdGF0ZQBDbGlwQ3Vyc29yAENsZWFyQ2xpcABHZXRDbGlwQ3Vyc29yAGdhdGUAd2luZG93AGFuY2hvcgBsaW1pdABhcm1l' ...
                        'ZABTeXN0ZW0uVGhyZWFkaW5nAFRpbWVyAHdhdGNoZG9nAGxhc3RTYW1wbGUAQ2FwdHVyZQBTYW1wbGUAUmVsZWFzZQBHdWFy' ...
                        'ZABSZWxlYXNlTG9ja2VkAERvd24ALmN0b3IAWABZAExlZnQAVG9wAFJpZ2h0AEJvdHRvbQB0ZXh0AHJlY3QAU3lzdGVtLlJ1' ...
                        'bnRpbWUuSW50ZXJvcFNlcnZpY2VzAE91dEF0dHJpYnV0ZQBwb2ludAB4AHkAa2V5AHRpdGxlAGxlZnQAdG9wAHJpZ2h0AGJv' ...
                        'dHRvbQBpZ25vcmVkAGJ1dHRvbgBTeXN0ZW0uUnVudGltZS5Db21waWxlclNlcnZpY2VzAENvbXBpbGF0aW9uUmVsYXhhdGlv' ...
                        'bnNBdHRyaWJ1dGUAUnVudGltZUNvbXBhdGliaWxpdHlBdHRyaWJ1dGUATmVvblJhbmdlQ3Vyc29yMjYARGxsSW1wb3J0QXR0' ...
                        'cmlidXRlAHVzZXIzMi5kbGwATW9uaXRvcgBFbnRlcgBnZXRfQ2FwYWNpdHkAVG9TdHJpbmcAU3RyaW5nAG9wX0luZXF1YWxp' ...
                        'dHkAQ29uY2F0AFN0cmluZ0NvbXBhcmlzb24AU3RhcnRzV2l0aABNYXRoAFJvdW5kAEludFB0cgBTeXN0ZW0uRGlhZ25vc3Rp' ...
                        'Y3MAU3RvcHdhdGNoAEdldFRpbWVzdGFtcABUaW1lckNhbGxiYWNrAEV4aXQAWmVybwBvcF9FcXVhbGl0eQBEb3VibGUARnJl' ...
                        'cXVlbmN5AERpc3Bvc2UAU3RydWN0TGF5b3V0QXR0cmlidXRlAExheW91dEtpbmQAAAcgAC0AIAABAAAAgj2j/YWVtkyhVVbB' ...
                        'g8vzZAAIt3pcVhk04IkDAAAYBwADCBgSDQgHAAICGBAREAcAAgIYEBEMBgABAhARDAUAAgIICAQAAQYIBgABAhAREAQAAQIY' ...
                        'AgYcAgYYAwYRDAMGERACBgIDBhIRAgYKCCAFAg4NDQ0NBCAAHQ0DIAABBCABARwEAAECCAIGCAQgAQEIBCABAQ4GAAIBHBAC' ...
                        'AyAACAMgAA4FAAICDg4FAAIODg4GIAICDhEtBAABDQ0FAAICGBgDAAAKBSACARwYCCAEARI9HAgIBAABARwTBwsYEg0OERAR' ...
                        'DBEQERARDAICHA0HCBEMCAgCAh0NHB0NBAcCAhwEBwEREAUgAQERSQgBAAgAAAAAAB4BAAEAVAIWV3JhcE5vbkV4Y2VwdGlv' ...
                        'blRocm93cwHILgAAAAAAAAAAAADeLgAAACAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA0C4AAAAAAAAAAF9Db3JEbGxNYWluAG1z' ...
                        'Y29yZWUuZGxsAAAAAAD/JQAgABAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA' ...
                        'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA' ...
                        'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA' ...
                        'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA' ...
                        'AAAAAAAAAAAAAAAAAAABABAAAAAYAACAAAAAAAAAAAAAAAAAAAABAAEAAAAwAACAAAAAAAAAAAAAAAAAAAABAAAAAABIAAAA' ...
                        'WEAAAGwCAAAAAAAAAAAAAGwCNAAAAFYAUwBfAFYARQBSAFMASQBPAE4AXwBJAE4ARgBPAAAAAAC9BO/+AAABAAAAAAAAAAAA' ...
                        'AAAAAAAAAAA/AAAAAAAAAAQAAAACAAAAAAAAAAAAAAAAAAAARAAAAAEAVgBhAHIARgBpAGwAZQBJAG4AZgBvAAAAAAAkAAQA' ...
                        'AABUAHIAYQBuAHMAbABhAHQAaQBvAG4AAAAAAAAAsATMAQAAAQBTAHQAcgBpAG4AZwBGAGkAbABlAEkAbgBmAG8AAACoAQAA' ...
                        'AQAwADAAMAAwADAANABiADAAAAAsAAIAAQBGAGkAbABlAEQAZQBzAGMAcgBpAHAAdABpAG8AbgAAAAAAIAAAADAACAABAEYA' ...
                        'aQBsAGUAVgBlAHIAcwBpAG8AbgAAAAAAMAAuADAALgAwAC4AMAAAAEwAFgABAEkAbgB0AGUAcgBuAGEAbABOAGEAbQBlAAAA' ...
                        'TgBlAG8AbgBSAGEAbgBnAGUAQwB1AHIAcwBvAHIAMgA2AC4AZABsAGwAAAAoAAIAAQBMAGUAZwBhAGwAQwBvAHAAeQByAGkA' ...
                        'ZwBoAHQAAAAgAAAAVAAWAAEATwByAGkAZwBpAG4AYQBsAEYAaQBsAGUAbgBhAG0AZQAAAE4AZQBvAG4AUgBhAG4AZwBlAEMA' ...
                        'dQByAHMAbwByADIANgAuAGQAbABsAAAANAAIAAEAUAByAG8AZAB1AGMAdABWAGUAcgBzAGkAbwBuAAAAMAAuADAALgAwAC4A' ...
                        'MAAAADgACAABAEEAcwBzAGUAbQBiAGwAeQAgAFYAZQByAHMAaQBvAG4AAAAwAC4AMAAuADAALgAwAAAAAAAAAAAAAAAAAAAA' ...
                        'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA' ...
                        'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA' ...
                        'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA' ...
                        'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA' ...
                        'AAAAAAAAAAAAAAAAAAAAAAAgAAAMAAAA8D4AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA' ...
                        'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA' ...
                        'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA' ...
                        'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA' ...
                        'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA' ...
                        'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA' ...
                        'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA' ...
                        'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA'];
                    fid = fopen(file,'wb');
                    if fid == -1
                        return
                    end
                    closeFile = onCleanup(@()fclose(fid));
                    fwrite(fid,matlab.net.base64decode(payload),'uint8');
                    clear closeFile
                    NET.addAssembly(file);
                    assemblyLoaded = true;
                end
                rig = NeonRangeTactical.CursorRig();
            catch err
                warning('NeonRange3D:MouseCapture','Mouse capture unavailable: %s',err.message);
            end
        end

    end







































    methods (Access = private)
        function fitAccount(app,view)
            if isvalid(view),view.Position=[1 1 max(1,app.UIFigure.Position(3:4))];end
        end
        function receiveAccount(app,view)
            if app.LoginBusy,return;end
            request=view.Data;
            if ~isstruct(request) || ~isfield(request,'action'),return;end
            if strcmp(request.action,'exit'),delete(app);return;end
            if ~all(isfield(request,{'name','password','seq'})),return;end
            app.LoginBusy=true;
            try
                base=fullfile(prefdir,'FPS课程项目','本地账号');
                if ~isfolder(base),mkdir(base);end
                [folder,note,account]=fps.verifyLocalPlayer(base,request.action,request.name,request.password);
                view.Data=struct('notice',note,'ready',~isempty(folder),'seq',request.seq);
            catch err
                app.LoginBusy=false;
                view.Data=struct('notice','无法读取账号资料，请检查本机存储。','ready',false,'seq',request.seq);
                warning('fps:Account','%s',err.message);
                return
            end
            if isempty(folder),app.LoginBusy=false;return;end
            app.PlayerHome=folder;
            app.UIFigure.SizeChangedFcn=[];
            try
                app.loadPlayerGame(account);
                delete(view);
            catch err
                warning('fps:OpenGame','%s',getReport(err,'extended','hyperlinks','off'));
                if isvalid(app.UIFigure)
                    view.Data=struct('notice','游戏初始化失败，请关闭窗口后重试。','ready',true,'seq',request.seq+1);
                    app.UIFigure.CloseRequestFcn=@(~,~)delete(app);
                end
            end
        end
        function loadPlayerGame(app,displayName)
controls=struct();
            controls.AmmoDisplay=app.AmmoDisplay;
            controls.CombatScore=app.CombatScore;
            controls.DamageStatus=app.DamageStatus;
            controls.DebugStatus=app.DebugStatus;
            controls.EquipmentShopPanel=app.EquipmentShopPanel;
            controls.HealthBar=app.HealthBar;
            controls.HealthHeart=app.HealthHeart;
            controls.HealthTitle=app.HealthTitle;
            controls.HealthTrack=app.HealthTrack;
            controls.HealthValue=app.HealthValue;
            controls.HitStatus=app.HitStatus;
            controls.InventoryDemoPanel=app.InventoryDemoPanel;
            controls.KillBadgeImage=app.KillBadgeImage;
            controls.KillBannerLabel=app.KillBannerLabel;
            controls.MedicalLockPanel=app.MedicalLockPanel;
            controls.MinimapPanel=app.MinimapPanel;
            controls.RaidHubPanel=app.RaidHubPanel;
            controls.RaidLootHint=app.RaidLootHint;
            controls.RaidLootPanel=app.RaidLootPanel;
            controls.RangeMonitor=app.RangeMonitor;
            controls.RespawnNotice=app.RespawnNotice;
            controls.RoundResultBadge=app.RoundResultBadge;
            controls.SafeLockPanel=app.SafeLockPanel;
            controls.ScopeOverlayAxes=app.ScopeOverlayAxes;
            controls.SettingsCategory1=app.SettingsCategory1;
            controls.SettingsCategory2=app.SettingsCategory2;
            controls.SettingsCategory3=app.SettingsCategory3;
            controls.SettingsCategory4=app.SettingsCategory4;
            controls.SettingsPage1=app.SettingsPage1;
            controls.SettingsPage2=app.SettingsPage2;
            controls.SettingsPage3=app.SettingsPage3;
            controls.SettingsPage4=app.SettingsPage4;
            controls.ShieldBar=app.ShieldBar;
            controls.ShieldIcon=app.ShieldIcon;
            controls.ShieldTitle=app.ShieldTitle;
            controls.ShieldTrack=app.ShieldTrack;
            controls.ShieldValue=app.ShieldValue;
            controls.SupplyLockPanel=app.SupplyLockPanel;
            controls.TrialResultsPanel=app.TrialResultsPanel;
            controls.WorkbenchBalance=app.WorkbenchBalance;
            controls.WorkbenchChoice1=app.WorkbenchChoice1;
            controls.WorkbenchChoice2=app.WorkbenchChoice2;
            controls.WorkbenchChoice3=app.WorkbenchChoice3;
            controls.WorkbenchChoice4=app.WorkbenchChoice4;
            controls.WorkbenchChoice5=app.WorkbenchChoice5;
            controls.WorkbenchExtras=app.WorkbenchExtras;
            controls.WorkbenchLabInput1=app.WorkbenchLabInput1;
            controls.WorkbenchLabInput2=app.WorkbenchLabInput2;
            controls.WorkbenchLabInput3=app.WorkbenchLabInput3;
            controls.WorkbenchLabInput4=app.WorkbenchLabInput4;
            controls.WorkbenchLabNote=app.WorkbenchLabNote;
            controls.WorkbenchLabTitle=app.WorkbenchLabTitle;
            controls.WorkbenchNote=app.WorkbenchNote;
            controls.WorkbenchPartsHeading=app.WorkbenchPartsHeading;
            controls.WorkbenchPlanPanel=app.WorkbenchPlanPanel;
            controls.WorkbenchPlans=app.WorkbenchPlans;
            controls.WorkbenchPreset=app.WorkbenchPreset;
            controls.WorkbenchPreviewPlate=app.WorkbenchPreviewPlate;
            controls.WorkbenchResults=app.WorkbenchResults;
            controls.WorkbenchSlot1=app.WorkbenchSlot1;
            controls.WorkbenchSlot2=app.WorkbenchSlot2;
            controls.WorkbenchSlot3=app.WorkbenchSlot3;
            controls.WorkbenchSlot4=app.WorkbenchSlot4;
            controls.WorkbenchSlot5=app.WorkbenchSlot5;
            controls.WorkbenchSlot6=app.WorkbenchSlot6;
            controls.WorkbenchStatTitle1=app.WorkbenchStatTitle1;
            controls.WorkbenchStatTitle2=app.WorkbenchStatTitle2;
            controls.WorkbenchStatTitle3=app.WorkbenchStatTitle3;
            controls.WorkbenchStatTitle4=app.WorkbenchStatTitle4;
            controls.WorkbenchStatTitle5=app.WorkbenchStatTitle5;
            controls.WorkbenchStatValue1=app.WorkbenchStatValue1;
            controls.WorkbenchStatValue2=app.WorkbenchStatValue2;
            controls.WorkbenchStatValue3=app.WorkbenchStatValue3;
            controls.WorkbenchStatValue4=app.WorkbenchStatValue4;
            controls.WorkbenchStatValue5=app.WorkbenchStatValue5;
            controls.WorkbenchTuneLabel=app.WorkbenchTuneLabel;
            controls.WorkbenchWeaponTitle=app.WorkbenchWeaponTitle;
            controls.DemoLootAction1=app.DemoLootAction1;
            controls.DemoLootAction2=app.DemoLootAction2;
            controls.DemoLootAction3=app.DemoLootAction3;
            controls.DemoLootAction4=app.DemoLootAction4;
            controls.DemoLootAction5=app.DemoLootAction5;
            controls.DemoLootBack=app.DemoLootBack;
            controls.DemoLootBagScroll=app.DemoLootBagScroll;
            controls.DemoLootBagTitle=app.DemoLootBagTitle;
            controls.DemoLootCaseButton=app.DemoLootCaseButton;
            controls.DemoLootCaseHint=app.DemoLootCaseHint;
            controls.DemoLootDetails=app.DemoLootDetails;
            controls.DemoLootEquipment=app.DemoLootEquipment;
            controls.DemoLootEquipmentTitle=app.DemoLootEquipmentTitle;
            controls.DemoLootHeading=app.DemoLootHeading;
            controls.DemoLootMessage=app.DemoLootMessage;
            controls.DemoLootPortrait=app.DemoLootPortrait;
            controls.DemoLootSourceScroll=app.DemoLootSourceScroll;
            controls.DemoLootSourceTitle=app.DemoLootSourceTitle;
            controls.DemoLootStatus=app.DemoLootStatus;
            controls.DemoLootTitle=app.DemoLootTitle;
            controls.EquipmentShopArmor=app.EquipmentShopArmor;
            controls.EquipmentShopBack=app.EquipmentShopBack;
            controls.EquipmentShopCard1=app.EquipmentShopCard1;
            controls.EquipmentShopCard2=app.EquipmentShopCard2;
            controls.EquipmentShopCard3=app.EquipmentShopCard3;
            controls.EquipmentShopCard4=app.EquipmentShopCard4;
            controls.EquipmentShopCategory=app.EquipmentShopCategory;
            controls.EquipmentShopCompare=app.EquipmentShopCompare;
            controls.EquipmentShopDeploy=app.EquipmentShopDeploy;
            controls.EquipmentShopInventory=app.EquipmentShopInventory;
            controls.EquipmentShopMessage=app.EquipmentShopMessage;
            controls.EquipmentShopMoney=app.EquipmentShopMoney;
            controls.EquipmentShopPrize=app.EquipmentShopPrize;
            controls.EquipmentShopPurchase=app.EquipmentShopPurchase;
            controls.EquipmentShopSlots=app.EquipmentShopSlots;
            controls.EquipmentShopTitle=app.EquipmentShopTitle;
            controls.EquipmentShopWorkbench=app.EquipmentShopWorkbench;
            controls.InventoryDemoSearch=app.InventoryDemoSearch;
            controls.InventoryDemoTitle=app.InventoryDemoTitle;
            controls.KeyBindingsList=app.KeyBindingsList;
            controls.MapSizeCaption=app.MapSizeCaption;
            controls.MapSizeDropdown=app.MapSizeDropdown;
            controls.MedicalLockLayout=app.MedicalLockLayout;
            controls.RaidHubBody=app.RaidHubBody;
            controls.RaidLootAction1=app.RaidLootAction1;
            controls.RaidLootAction2=app.RaidLootAction2;
            controls.RaidLootAction3=app.RaidLootAction3;
            controls.RaidLootAction4=app.RaidLootAction4;
            controls.RaidLootAction5=app.RaidLootAction5;
            controls.RaidLootBack=app.RaidLootBack;
            controls.RaidLootBagScroll=app.RaidLootBagScroll;
            controls.RaidLootBagTitle=app.RaidLootBagTitle;
            controls.RaidLootCaseButton=app.RaidLootCaseButton;
            controls.RaidLootCaseHint=app.RaidLootCaseHint;
            controls.RaidLootDetails=app.RaidLootDetails;
            controls.RaidLootEquipment=app.RaidLootEquipment;
            controls.RaidLootEquipmentTitle=app.RaidLootEquipmentTitle;
            controls.RaidLootHeading=app.RaidLootHeading;
            controls.RaidLootMessage=app.RaidLootMessage;
            controls.RaidLootPortrait=app.RaidLootPortrait;
            controls.RaidLootSourceScroll=app.RaidLootSourceScroll;
            controls.RaidLootSourceTitle=app.RaidLootSourceTitle;
            controls.RaidLootStatus=app.RaidLootStatus;
            controls.RaidLootTitle=app.RaidLootTitle;
            controls.RangeMonitorAxes=app.RangeMonitorAxes;
            controls.SafeLockLayout=app.SafeLockLayout;
            controls.SupplyLockLayout=app.SupplyLockLayout;
            controls.TrialReturnButton=app.TrialReturnButton;
            controls.WorkbenchCodePreview=app.WorkbenchCodePreview;
            controls.WorkbenchPlanClose=app.WorkbenchPlanClose;
            controls.WorkbenchPlanCode=app.WorkbenchPlanCode;
            controls.WorkbenchPlanList=app.WorkbenchPlanList;
            controls.WorkbenchPlanLoad=app.WorkbenchPlanLoad;
            controls.WorkbenchPlanName=app.WorkbenchPlanName;
            controls.WorkbenchPlanSave=app.WorkbenchPlanSave;
            controls.DemoLootBagAxes=app.DemoLootBagAxes;
            controls.DemoLootSourceAxes=app.DemoLootSourceAxes;
            controls.EquipmentShopDetails1=app.EquipmentShopDetails1;
            controls.EquipmentShopDetails2=app.EquipmentShopDetails2;
            controls.EquipmentShopDetails3=app.EquipmentShopDetails3;
            controls.EquipmentShopDetails4=app.EquipmentShopDetails4;
            controls.EquipmentShopPlate1=app.EquipmentShopPlate1;
            controls.EquipmentShopPlate2=app.EquipmentShopPlate2;
            controls.EquipmentShopPlate3=app.EquipmentShopPlate3;
            controls.EquipmentShopPlate4=app.EquipmentShopPlate4;
            controls.EquipmentShopSelect1=app.EquipmentShopSelect1;
            controls.EquipmentShopSelect2=app.EquipmentShopSelect2;
            controls.EquipmentShopSelect3=app.EquipmentShopSelect3;
            controls.EquipmentShopSelect4=app.EquipmentShopSelect4;
            controls.EquipmentShopWeapon1=app.EquipmentShopWeapon1;
            controls.EquipmentShopWeapon2=app.EquipmentShopWeapon2;
            controls.EquipmentShopWeapon3=app.EquipmentShopWeapon3;
            controls.EquipmentShopWeapon4=app.EquipmentShopWeapon4;
            controls.MedicalLockAxes=app.MedicalLockAxes;
            controls.MedicalLockCancel=app.MedicalLockCancel;
            controls.MedicalLockMessage=app.MedicalLockMessage;
            controls.MedicalLockTitle=app.MedicalLockTitle;
            controls.RaidHubAction=app.RaidHubAction;
            controls.RaidHubArmorMenu=app.RaidHubArmorMenu;
            controls.RaidHubBack=app.RaidHubBack;
            controls.RaidHubBagAxes=app.RaidHubBagAxes;
            controls.RaidHubBagButton=app.RaidHubBagButton;
            controls.RaidHubBagMenu=app.RaidHubBagMenu;
            controls.RaidHubBuyPage=app.RaidHubBuyPage;
            controls.RaidHubCarryButton=app.RaidHubCarryButton;
            controls.RaidHubCaseAxes=app.RaidHubCaseAxes;
            controls.RaidHubCaseButton=app.RaidHubCaseButton;
            controls.RaidHubCaseTitle=app.RaidHubCaseTitle;
            controls.RaidHubCollection=app.RaidHubCollection;
            controls.RaidHubCollectionAxes=app.RaidHubCollectionAxes;
            controls.RaidHubContact=app.RaidHubContact;
            controls.RaidHubHead=app.RaidHubHead;
            controls.RaidHubMode=app.RaidHubMode;
            controls.RaidHubNext=app.RaidHubNext;
            controls.RaidHubPortrait=app.RaidHubPortrait;
            controls.RaidHubPrev=app.RaidHubPrev;
            controls.RaidHubSellZone=app.RaidHubSellZone;
            controls.RaidHubShopAxes=app.RaidHubShopAxes;
            controls.RaidHubStashPage=app.RaidHubStashPage;
            controls.RaidHubState=app.RaidHubState;
            controls.RaidHubWallet=app.RaidHubWallet;
            controls.RaidHubWarehouse=app.RaidHubWarehouse;
            controls.RaidHubWarehouseAxes=app.RaidHubWarehouseAxes;
            controls.RaidLootBagAxes=app.RaidLootBagAxes;
            controls.RaidLootSourceAxes=app.RaidLootSourceAxes;
            controls.SafeLockAxes=app.SafeLockAxes;
            controls.SafeLockCancel=app.SafeLockCancel;
            controls.SafeLockMessage=app.SafeLockMessage;
            controls.SafeLockTitle=app.SafeLockTitle;
            controls.SupplyLockAxes=app.SupplyLockAxes;
            controls.SupplyLockCancel=app.SupplyLockCancel;
            controls.SupplyLockMessage=app.SupplyLockMessage;
            controls.SupplyLockTitle=app.SupplyLockTitle;
            controls.EquipmentShopPreview1=app.EquipmentShopPreview1;
            controls.EquipmentShopPreview2=app.EquipmentShopPreview2;
            controls.EquipmentShopPreview3=app.EquipmentShopPreview3;
            controls.EquipmentShopPreview4=app.EquipmentShopPreview4;
            setappdata(app.UIFigure,'FPSDesignControls',controls);
movegui(app.UIFigure,'center');
            app.UIFigure.PointerShapeCData = nan(16);
            app.UIFigure.PointerShapeHotSpot = [8 8];
            app.Cursor = app.createCursorRig();
            root=fileparts(which(class(app)));
            app.Store=app.openPlayerStore();
            app.KitModel=fps.LoadoutExperiment(app.Store,true);
            app.Armory=fps.Armory(app.Store);
            app.Accessories=fps.OpticSetup(app.Store);
            app.initWeapons();
            app.Sound=fps.AudioBank(root,true,2);app.Sound.IndependentHeadshots=true;
            app.SensitivityField.Limits=[.01 4.8];app.SensitivitySlider.Limits=[.01 4.8];
            app.SensitivitySlider.MajorTicks=[.01 1 2 3 4.8];

            app.RifleAudio=[];
            app.GameTimer = timer('Name','NeonRange3D game loop','ExecutionMode','fixedRate','BusyMode','drop', ...
                'Period',0.008,'TimerFcn',@(~,~)app.step());
            app.MenuTimer=timer('ExecutionMode','fixedSpacing','BusyMode','drop','Period',.025, ...
                'TimerFcn',@(~,~)app.pollMenuEscape());
            menuTimer=app.MenuTimer;
            app.UIFigure.WindowKeyPressFcn = @(~,event)app.physicalDown(event.Key);
            app.UIFigure.WindowKeyReleaseFcn = @(~,event)app.physicalUp(event.Key);
            app.UIFigure.WindowButtonDownFcn = @(~,~)app.mouseDown();
            gameTimer = app.GameTimer;
            cursorRig = app.Cursor;
            app.UIFigure.DeleteFcn = @disposeGame;
            app.UIFigure.CloseRequestFcn = @(~,~)app.closeGame();
            app.UIFigure.SizeChangedFcn = @(~,~)app.layoutGame();
            app.ResumeButton.ButtonPushedFcn = @(~,~)app.startRound();
            app.ExitButton.ButtonPushedFcn = @(~,~)app.closeGame();
            app.SensitivitySlider.ValueChangingFcn = @(~,event)app.setSensitivity(event.Value);
            app.SensitivitySlider.ValueChangedFcn = @(source,~)app.commitSensitivity(source.Value);
            app.SensitivityField.ValueChangedFcn = @(source,~)app.commitSensitivity(source.Value);
            app.FullscreenCheck.ValueChangedFcn = @(~,~)app.toggleFullscreen();
            app.DetailCheck.ValueChangedFcn = @(~,~)app.setQuality();
            app.BakedShade.ValueChangedFcn = @(~,~)app.setQuality();
            app.SettingsTitle.FontSize = 20;
            app.styleSettings();
            plotFile=fullfile(fileparts(which(class(app))),'fps_home_nav.png');
            if isfile(plotFile),app.HomeNavigation.ImageSource=plotFile;end
            app.updateWeaponInfo();
            app.setSensitivity(app.Sensitivity/0.0025);
            % Loot UI and player saves stay dormant while the focus is deathmatch.
            controls=getappdata(app.UIFigure,'FPSDesignControls');
            if isstruct(controls)
                app.LootPanel=controls.RaidLootPanel;app.LootHint=controls.RaidLootHint;
            else
                app.LootPanel=uipanel(app.UIFigure,'Visible','off');app.LootHint=uilabel(app.UIFigure,'Visible','off');
            end
            app.wireSettings();app.wireKeys();
            app.restorePreferences();app.restoreUnlimitedMoney();app.restoreRange();
            app.openHome();
            app.HomeLabel.Text=['本地账号   /   ' displayName];
            app.HomeLabel.Tooltip=displayName;
            if ~app.Store.Available,app.HomeLabel.Text='设置文件不可用，已停写';end

            function disposeGame(~,~)
                if ~isempty(cursorRig)
                    cursorRig.Release();
                end
                try
                    if isvalid(gameTimer),stop(gameTimer);delete(gameTimer);end
                catch
                end
                if isvalid(menuTimer),stop(menuTimer);delete(menuTimer);end
                if ~isempty(app.RangeScene) && isvalid(app.RangeScene),delete(app.RangeScene);end
                if ~isempty(app.Sound) && isvalid(app.Sound),delete(app.Sound);end
                if ~isempty(app.Store) && isvalid(app.Store),delete(app.Store);end
            end
        end
    end



    % Callbacks that handle component events
    methods (Access = private)

        % Code that executes after component creation
        function startupFcn(app)
app.HomePanel.Visible='off';
            movegui(app.UIFigure,'center');
            root=fileparts(which(class(app)));
            view=uihtml(app.UIFigure,'Tag','PlayerLogin');
            app.fitAccount(view);
            view.DataChangedFcn=@(src,~)app.receiveAccount(src);
            app.UIFigure.SizeChangedFcn=@(~,~)app.fitAccount(view);
            view.HTMLSource=fullfile(root,'fps_account.html');
        end
    end

    % Component initialization
    methods (Access = private)

        % Create UIFigure and components
        function createComponents(app)

            % Create UIFigure and hide until all components are created
            app.UIFigure = uifigure('Visible', 'off');
            app.UIFigure.AutoResizeChildren = 'off';
            app.UIFigure.Color = [0.04 0.06 0.07];
            app.UIFigure.Position = [100 100 1040 644];
            app.UIFigure.Name = 'FPS / Dust II / 0.41.0';

            % Create ArenaAxes
            app.ArenaAxes = uiaxes(app.UIFigure);
            app.ArenaAxes.Color = [0.61 0.73 0.79];
            app.ArenaAxes.PositionConstraint = 'innerposition';
            app.ArenaAxes.Position = [-4.87 -4.89 10.775 10.815];

            % Create ScopeOverlayAxes
            app.ScopeOverlayAxes = uiaxes(app.UIFigure);
            app.ScopeOverlayAxes.DataAspectRatio = [1 1 1];
            app.ScopeOverlayAxes.XLim = [-520 520];
            app.ScopeOverlayAxes.YLim = [-322 322];
            app.ScopeOverlayAxes.XColor = [0.15 0.15 0.15];
            app.ScopeOverlayAxes.YColor = [0.15 0.15 0.15];
            app.ScopeOverlayAxes.Color = 'none';
            app.ScopeOverlayAxes.PositionConstraint = 'innerposition';
            app.ScopeOverlayAxes.FontSize = 12;
            app.ScopeOverlayAxes.HitTest = 'off';
            app.ScopeOverlayAxes.PickableParts = 'none';
            app.ScopeOverlayAxes.Visible = 'off';
            app.ScopeOverlayAxes.Position = [-33.825906888716 -19.5461808176854 1074.65924022205 666.212847484352];

            % Create Reticle
            app.Reticle = uilabel(app.UIFigure);
            app.Reticle.HorizontalAlignment = 'center';
            app.Reticle.FontName = 'Consolas';
            app.Reticle.FontSize = 26;
            app.Reticle.FontColor = [0.86 0.99 1];
            app.Reticle.Position = [503 304 34 36];
            app.Reticle.Text = '+';

            % Create FPSLabel
            app.FPSLabel = uilabel(app.UIFigure);
            app.FPSLabel.BackgroundColor = [0.04 0.06 0.07];
            app.FPSLabel.HorizontalAlignment = 'right';
            app.FPSLabel.FontName = 'Consolas';
            app.FPSLabel.FontSize = 15;
            app.FPSLabel.FontWeight = 'bold';
            app.FPSLabel.FontColor = [0.65 1 0.72];
            app.FPSLabel.Tooltip = '每秒提交的场景更新数，实际画面可能合并多次更新';
            app.FPSLabel.Position = [875 608 150 25];
            app.FPSLabel.Text = 'FPS --';

            % Create SettingsPanel
            app.SettingsPanel = uipanel(app.UIFigure);
            app.SettingsPanel.AutoResizeChildren = 'off';
            app.SettingsPanel.BorderColor = [0.65 0.65 0.65];
            app.SettingsPanel.Visible = 'off';
            app.SettingsPanel.BackgroundColor = [0.0823529411764706 0.137254901960784 0.188235294117647];
            app.SettingsPanel.Position = [210 62 620 520];

            % Create SettingsTitle
            app.SettingsTitle = uilabel(app.SettingsPanel);
            app.SettingsTitle.FontName = 'Microsoft YaHei';
            app.SettingsTitle.FontSize = 25;
            app.SettingsTitle.FontWeight = 'bold';
            app.SettingsTitle.FontColor = [0.12 0.15 0.18];
            app.SettingsTitle.Position = [24 466 510 34];
            app.SettingsTitle.Text = '设置';

            % Create ResumeButton
            app.ResumeButton = uibutton(app.SettingsPanel, 'push');
            app.ResumeButton.BackgroundColor = [0.87 0.93 0.91];
            app.ResumeButton.FontName = 'Microsoft YaHei';
            app.ResumeButton.FontSize = 15;
            app.ResumeButton.FontColor = [0.12 0.15 0.18];
            app.ResumeButton.Position = [24 23 237 39];
            app.ResumeButton.Text = '继续游戏';

            % Create ExitButton
            app.ExitButton = uibutton(app.SettingsPanel, 'push');
            app.ExitButton.BackgroundColor = [0.94 0.94 0.94];
            app.ExitButton.FontName = 'Microsoft YaHei';
            app.ExitButton.FontSize = 15;
            app.ExitButton.FontColor = [0.12 0.15 0.18];
            app.ExitButton.Position = [442 23 154 39];
            app.ExitButton.Text = '退出游戏';

            % Create ReturnHomeButton
            app.ReturnHomeButton = uibutton(app.SettingsPanel, 'push');
            app.ReturnHomeButton.Position = [280 23 145 39];
            app.ReturnHomeButton.Text = '返回主菜单';

            % Create RoundResultBadge
            app.RoundResultBadge = uiimage(app.SettingsPanel);
            app.RoundResultBadge.Visible = 'off';
            app.RoundResultBadge.Position = [548 454 48 60];

            % Create SettingsCategory1
            app.SettingsCategory1 = uibutton(app.SettingsPanel, 'push');
            app.SettingsCategory1.BackgroundColor = [0.24 0.39 0.5];
            app.SettingsCategory1.FontName = 'Microsoft YaHei';
            app.SettingsCategory1.FontSize = 14;
            app.SettingsCategory1.FontWeight = 'bold';
            app.SettingsCategory1.FontColor = [0.933333333333333 0.952941176470588 0.964705882352941];
            app.SettingsCategory1.Position = [24 387 137 32];
            app.SettingsCategory1.Text = '画面';

            % Create SettingsCategory2
            app.SettingsCategory2 = uibutton(app.SettingsPanel, 'push');
            app.SettingsCategory2.BackgroundColor = [0.164705882352941 0.235294117647059 0.294117647058824];
            app.SettingsCategory2.FontName = 'Microsoft YaHei';
            app.SettingsCategory2.FontSize = 14;
            app.SettingsCategory2.FontColor = [0.933333333333333 0.952941176470588 0.964705882352941];
            app.SettingsCategory2.Position = [169 387 137 32];
            app.SettingsCategory2.Text = '音量';

            % Create SettingsCategory3
            app.SettingsCategory3 = uibutton(app.SettingsPanel, 'push');
            app.SettingsCategory3.BackgroundColor = [0.164705882352941 0.235294117647059 0.294117647058824];
            app.SettingsCategory3.FontName = 'Microsoft YaHei';
            app.SettingsCategory3.FontSize = 14;
            app.SettingsCategory3.FontColor = [0.933333333333333 0.952941176470588 0.964705882352941];
            app.SettingsCategory3.Position = [314 387 137 32];
            app.SettingsCategory3.Text = '控制';

            % Create SettingsCategory4
            app.SettingsCategory4 = uibutton(app.SettingsPanel, 'push');
            app.SettingsCategory4.BackgroundColor = [0.164705882352941 0.235294117647059 0.294117647058824];
            app.SettingsCategory4.FontName = 'Microsoft YaHei';
            app.SettingsCategory4.FontSize = 14;
            app.SettingsCategory4.FontColor = [0.933333333333333 0.952941176470588 0.964705882352941];
            app.SettingsCategory4.Position = [459 387 137 32];
            app.SettingsCategory4.Text = '模式';

            % Create SettingsPage1
            app.SettingsPage1 = uipanel(app.SettingsPanel);
            app.SettingsPage1.AutoResizeChildren = 'off';
            app.SettingsPage1.BorderType = 'none';
            app.SettingsPage1.BackgroundColor = [0.117647058823529 0.188235294117647 0.247058823529412];
            app.SettingsPage1.Position = [24 51 572 328];

            % Create MapSizeCaption
            app.MapSizeCaption = uilabel(app.SettingsPage1);
            app.MapSizeCaption.FontColor = [0.933333333333333 0.952941176470588 0.964705882352941];
            app.MapSizeCaption.Position = [36 86 134 28];
            app.MapSizeCaption.Text = '小地图大小';

            % Create MapSizeDropdown
            app.MapSizeDropdown = uidropdown(app.SettingsPage1);
            app.MapSizeDropdown.Items = {'小', '中', '大'};
            app.MapSizeDropdown.ItemsData = [0.68 1 1.3];
            app.MapSizeDropdown.FontColor = [0.933333333333333 0.952941176470588 0.964705882352941];
            app.MapSizeDropdown.BackgroundColor = [0.164705882352941 0.235294117647059 0.294117647058824];
            app.MapSizeDropdown.Position = [316 86 197 28];
            app.MapSizeDropdown.Value = 1;

            % Create FullscreenCheck
            app.FullscreenCheck = uicheckbox(app.SettingsPage1);
            app.FullscreenCheck.Text = '全屏（F11）';
            app.FullscreenCheck.FontName = 'Microsoft YaHei';
            app.FullscreenCheck.FontSize = 14;
            app.FullscreenCheck.FontColor = [0.12 0.15 0.18];
            app.FullscreenCheck.Position = [24 88 200 28];

            % Create BakedShade
            app.BakedShade = uicheckbox(app.SettingsPage1);
            app.BakedShade.Text = '光影';
            app.BakedShade.FontColor = [0.12 0.15 0.18];
            app.BakedShade.Position = [24 131 130 27];
            app.BakedShade.Value = true;

            % Create AnimationLabel
            app.AnimationLabel = uilabel(app.SettingsPage1);
            app.AnimationLabel.Position = [24 180 100 26];
            app.AnimationLabel.Text = '手部动画';

            % Create AnimationMenu
            app.AnimationMenu = uidropdown(app.SettingsPage1);
            app.AnimationMenu.Items = {'低', '中', '高'};
            app.AnimationMenu.ItemsData = [1 2 3];
            app.AnimationMenu.Position = [136 180 142 26];
            app.AnimationMenu.Value = 3;

            % Create MapQualityLabel
            app.MapQualityLabel = uilabel(app.SettingsPage1);
            app.MapQualityLabel.Position = [24 278 100 26];
            app.MapQualityLabel.Text = '地图画质';

            % Create DetailCheck
            app.DetailCheck = uidropdown(app.SettingsPage1);
            app.DetailCheck.Items = {'低', '中', '高'};
            app.DetailCheck.ItemsData = [1 2 3];
            app.DetailCheck.Position = [136 278 142 26];
            app.DetailCheck.Value = 3;

            % Create SettingsPage2
            app.SettingsPage2 = uipanel(app.SettingsPanel);
            app.SettingsPage2.AutoResizeChildren = 'off';
            app.SettingsPage2.BorderType = 'none';
            app.SettingsPage2.Visible = 'off';
            app.SettingsPage2.BackgroundColor = [0.117647058823529 0.188235294117647 0.247058823529412];
            app.SettingsPage2.Position = [24 51 572 328];

            % Create OtherVolume
            app.OtherVolume = uislider(app.SettingsPage2);
            app.OtherVolume.MajorTicks = [0 25 50 75 100];
            app.OtherVolume.Position = [139 79 388 3];
            app.OtherVolume.Value = 100;

            % Create FeedbackVolume
            app.FeedbackVolume = uislider(app.SettingsPage2);
            app.FeedbackVolume.MajorTicks = [0 25 50 75 100];
            app.FeedbackVolume.Position = [139 134 388 3];
            app.FeedbackVolume.Value = 100;

            % Create StepVolume
            app.StepVolume = uislider(app.SettingsPage2);
            app.StepVolume.MajorTicks = [0 25 50 75 100];
            app.StepVolume.Position = [139 189 388 3];
            app.StepVolume.Value = 100;

            % Create WeaponVolume
            app.WeaponVolume = uislider(app.SettingsPage2);
            app.WeaponVolume.MajorTicks = [0 25 50 75 100];
            app.WeaponVolume.Position = [139 244 388 3];
            app.WeaponVolume.Value = 100;

            % Create MasterVolume
            app.MasterVolume = uislider(app.SettingsPage2);
            app.MasterVolume.MajorTicks = [0 25 50 75 100];
            app.MasterVolume.Position = [139 299 388 3];
            app.MasterVolume.Value = 100;

            % Create OtherLabel
            app.OtherLabel = uilabel(app.SettingsPage2);
            app.OtherLabel.Position = [24 67 102 24];
            app.OtherLabel.Text = '换弹和其他';

            % Create FeedbackLabel
            app.FeedbackLabel = uilabel(app.SettingsPage2);
            app.FeedbackLabel.Position = [24 122 102 24];
            app.FeedbackLabel.Text = '命中和连杀';

            % Create StepLabel
            app.StepLabel = uilabel(app.SettingsPage2);
            app.StepLabel.Position = [24 177 102 24];
            app.StepLabel.Text = '脚步';

            % Create WeaponLabel
            app.WeaponLabel = uilabel(app.SettingsPage2);
            app.WeaponLabel.Position = [24 232 102 24];
            app.WeaponLabel.Text = '枪声';

            % Create MasterLabel
            app.MasterLabel = uilabel(app.SettingsPage2);
            app.MasterLabel.Position = [24 287 102 24];
            app.MasterLabel.Text = '总音量';

            % Create SettingsPage3
            app.SettingsPage3 = uipanel(app.SettingsPanel);
            app.SettingsPage3.AutoResizeChildren = 'off';
            app.SettingsPage3.BorderType = 'none';
            app.SettingsPage3.Visible = 'off';
            app.SettingsPage3.BackgroundColor = [0.117647058823529 0.188235294117647 0.247058823529412];
            app.SettingsPage3.Position = [24 51 572 328];

            % Create KeyBindingsList
            app.KeyBindingsList = uilistbox(app.SettingsPage3);
            app.KeyBindingsList.Items = {'前进     W', '左移     A', '后退     S', '右移     D', '下蹲     Shift', '慢走     Ctrl', '跳跃     Space', '键盘开火     F', '换弹     R', '主武器     1', '副武器     2', '刀     3', '商店     B', '切换开镜     V', '快速切刀     Q', '向左看     ←', '向右看     →', '向上看     ↑', '向下看     ↓'};
            app.KeyBindingsList.ItemsData = [1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19];
            app.KeyBindingsList.FontColor = [0.933333333333333 0.952941176470588 0.964705882352941];
            app.KeyBindingsList.BackgroundColor = [0.0901960784313725 0.141176470588235 0.188235294117647];
            app.KeyBindingsList.Position = [24 50 268 173];
            app.KeyBindingsList.Value = 1;

            % Create KeyStatus
            app.KeyStatus = uilabel(app.SettingsPage3);
            app.KeyStatus.WordWrap = 'on';
            app.KeyStatus.Position = [309 52 232 53];
            app.KeyStatus.Text = 'Esc、F11 保留为固定键。';

            % Create KeyDefaults
            app.KeyDefaults = uibutton(app.SettingsPage3, 'push');
            app.KeyDefaults.Position = [427 109 113 29];
            app.KeyDefaults.Text = '恢复默认';

            % Create KeyAssign
            app.KeyAssign = uibutton(app.SettingsPage3, 'push');
            app.KeyAssign.Position = [309 109 112 29];
            app.KeyAssign.Text = '保存键位';

            % Create KeyChoice
            app.KeyChoice = uidropdown(app.SettingsPage3);
            app.KeyChoice.Position = [309 150 231 30];

            % Create KeyAction
            app.KeyAction = uidropdown(app.SettingsPage3);
            app.KeyAction.Position = [309 190 231 30];

            % Create KeyTable
            app.KeyTable = uitable(app.SettingsPage3);
            app.KeyTable.ColumnName = {'动作'; '当前键位'};
            app.KeyTable.ColumnWidth = {154, 103};
            app.KeyTable.RowName = {};
            app.KeyTable.Position = [24 50 268 173];

            % Create ControlKeys
            app.ControlKeys = uilabel(app.SettingsPage3);
            app.ControlKeys.Visible = 'off';
            app.ControlKeys.Position = [26 93 520 99];
            app.ControlKeys.Text = ['移动 WASD    下蹲 Shift    慢走 Ctrl' newline '切换 1 / 2 / 3 或 Q    换弹 R    商店 B'];

            % Create SensitivitySlider
            app.SensitivitySlider = uislider(app.SettingsPage3);
            app.SensitivitySlider.Limits = [0.2 4.8];
            app.SensitivitySlider.MajorTicks = [0.2 1 2 3 4.8];
            app.SensitivitySlider.MinorTicks = [];
            app.SensitivitySlider.FontColor = [0.12 0.15 0.18];
            app.SensitivitySlider.Position = [29 268 505 3];
            app.SensitivitySlider.Value = 1;

            % Create SensitivityField
            app.SensitivityField = uieditfield(app.SettingsPage3, 'numeric');
            app.SensitivityField.Limits = [0.2 4.8];
            app.SensitivityField.ValueDisplayFormat = '%.2f';
            app.SensitivityField.Position = [425 301 116 28];
            app.SensitivityField.Value = 1;

            % Create SensitivityCaption
            app.SensitivityCaption = uilabel(app.SettingsPage3);
            app.SensitivityCaption.FontName = 'Microsoft YaHei';
            app.SensitivityCaption.FontSize = 14;
            app.SensitivityCaption.FontColor = [0.12 0.15 0.18];
            app.SensitivityCaption.Position = [26 304 270 24];
            app.SensitivityCaption.Text = '鼠标灵敏度';

            % Create SettingsPage4
            app.SettingsPage4 = uipanel(app.SettingsPanel);
            app.SettingsPage4.AutoResizeChildren = 'off';
            app.SettingsPage4.BorderType = 'none';
            app.SettingsPage4.Visible = 'off';
            app.SettingsPage4.BackgroundColor = [0.117647058823529 0.188235294117647 0.247058823529412];
            app.SettingsPage4.Position = [24 51 572 328];

            % Create RangeTargetSpeed
            app.RangeTargetSpeed = uispinner(app.SettingsPage4);
            app.RangeTargetSpeed.Step = 0.25;
            app.RangeTargetSpeed.Limits = [0.5 3];
            app.RangeTargetSpeed.FontSize = 14;
            app.RangeTargetSpeed.Tooltip = '移动靶的最大速度（m/s）';
            app.RangeTargetSpeed.Position = [410 175 124 34];
            app.RangeTargetSpeed.Value = 1;

            % Create RangeTargetSpeedLabel
            app.RangeTargetSpeedLabel = uilabel(app.SettingsPage4);
            app.RangeTargetSpeedLabel.FontSize = 14;
            app.RangeTargetSpeedLabel.Position = [289 180 114 24];
            app.RangeTargetSpeedLabel.Text = '移动速度';

            % Create RangeTargetCount
            app.RangeTargetCount = uispinner(app.SettingsPage4);
            app.RangeTargetCount.Limits = [1 10];
            app.RangeTargetCount.RoundFractionalValues = 'on';
            app.RangeTargetCount.FontSize = 14;
            app.RangeTargetCount.Position = [410 126 124 34];
            app.RangeTargetCount.Value = 5;

            % Create RangeTargetCountLabel
            app.RangeTargetCountLabel = uilabel(app.SettingsPage4);
            app.RangeTargetCountLabel.FontSize = 14;
            app.RangeTargetCountLabel.Position = [289 132 114 24];
            app.RangeTargetCountLabel.Text = '目标数量';

            % Create UnlimitedMoneyCheck
            app.UnlimitedMoneyCheck = uicheckbox(app.SettingsPage4);
            app.UnlimitedMoneyCheck.Text = '无限金币（不扣余额）';
            app.UnlimitedMoneyCheck.Position = [289 219 235 28];
            app.UnlimitedMoneyCheck.Value = true;

            % Create RangeDistanceSlider
            app.RangeDistanceSlider = uislider(app.SettingsPage4);
            app.RangeDistanceSlider.Limits = [5 25];
            app.RangeDistanceSlider.MajorTicks = [5 10 15 20 25];
            app.RangeDistanceSlider.Position = [28 56 491 3];
            app.RangeDistanceSlider.Value = 15;

            % Create RangeDistanceLabel
            app.RangeDistanceLabel = uilabel(app.SettingsPage4);
            app.RangeDistanceLabel.FontWeight = 'bold';
            app.RangeDistanceLabel.Position = [25 73 220 24];
            app.RangeDistanceLabel.Text = '距柜台 15 m';

            % Create RefillButton
            app.RefillButton = uibutton(app.SettingsPage4, 'push');
            app.RefillButton.Position = [25 126 240 32];
            app.RefillButton.Text = '补弹并重置靶 [F6]';

            % Create DebugMoving
            app.DebugMoving = uicheckbox(app.SettingsPage4);
            app.DebugMoving.Text = '移动靶';
            app.DebugMoving.Position = [25 179 238 28];

            % Create DebugCheck
            app.DebugCheck = uicheckbox(app.SettingsPage4);
            app.DebugCheck.Text = '免费调枪 [F2]';
            app.DebugCheck.Position = [25 219 238 28];

            % Create ApplyMode
            app.ApplyMode = uibutton(app.SettingsPage4, 'push');
            app.ApplyMode.Position = [364 275 170 33];
            app.ApplyMode.Text = '加载所选地图';

            % Create ModeSelect
            app.ModeSelect = uidropdown(app.SettingsPage4);
            app.ModeSelect.Items = {'独立射击靶场', '死斗 / 5 名敌人', '搜打撤'};
            app.ModeSelect.ItemsData = [0 5 105];
            app.ModeSelect.Position = [25 275 318 33];
            app.ModeSelect.Value = 5;

            % Create HomePanel
            app.HomePanel = uipanel(app.UIFigure);
            app.HomePanel.AutoResizeChildren = 'off';
            app.HomePanel.BorderType = 'none';
            app.HomePanel.BackgroundColor = [0.0627450980392157 0.109803921568627 0.149019607843137];
            app.HomePanel.Position = [0 0 1040 644];

            % Create HomeNavigation
            app.HomeNavigation = uiimage(app.HomePanel);
            app.HomeNavigation.Position = [0 -198 1040 1040];

            % Create HomeCard
            app.HomeCard = uipanel(app.HomePanel);
            app.HomeCard.AutoResizeChildren = 'off';
            app.HomeCard.BorderColor = [0.266666666666667 0.372549019607843 0.431372549019608];
            app.HomeCard.BackgroundColor = [0.0823529411764706 0.137254901960784 0.188235294117647];
            app.HomeCard.Position = [316 96 408 452];

            % Create HomeTitle
            app.HomeTitle = uilabel(app.HomeCard);
            app.HomeTitle.HorizontalAlignment = 'center';
            app.HomeTitle.FontName = 'Microsoft YaHei';
            app.HomeTitle.FontSize = 34;
            app.HomeTitle.FontWeight = 'bold';
            app.HomeTitle.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.HomeTitle.Position = [32 328 342 58];
            app.HomeTitle.Text = '战术训练';

            % Create HomeLabel
            app.HomeLabel = uilabel(app.HomeCard);
            app.HomeLabel.HorizontalAlignment = 'center';
            app.HomeLabel.FontName = 'Consolas';
            app.HomeLabel.FontSize = 14;
            app.HomeLabel.FontColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.HomeLabel.Position = [32 393 342 24];
            app.HomeLabel.Text = 'D U S T   I I     /     0.41.0';

            % Create HomeTraining
            app.HomeTraining = uibutton(app.HomeCard, 'push');
            app.HomeTraining.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.HomeTraining.FontName = 'Microsoft YaHei';
            app.HomeTraining.FontSize = 18;
            app.HomeTraining.FontWeight = 'bold';
            app.HomeTraining.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.HomeTraining.Position = [32 105 342 54];
            app.HomeTraining.Text = '靶场训练';

            % Create HomeDeathmatch
            app.HomeDeathmatch = uibutton(app.HomeCard, 'push');
            app.HomeDeathmatch.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.HomeDeathmatch.FontName = 'Microsoft YaHei';
            app.HomeDeathmatch.FontSize = 18;
            app.HomeDeathmatch.FontWeight = 'bold';
            app.HomeDeathmatch.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.HomeDeathmatch.Position = [32 171 342 54];
            app.HomeDeathmatch.Text = '死斗训练';

            % Create HomeTrainingHint
            app.HomeTrainingHint = uilabel(app.HomeCard);
            app.HomeTrainingHint.WordWrap = 'on';
            app.HomeTrainingHint.FontColor = [0.68 0.78 0.75];
            app.HomeTrainingHint.Visible = 'off';
            app.HomeTrainingHint.Position = [38 166 292 32];
            app.HomeTrainingHint.Text = '独立训练地图、可调靶距和落点监视器';

            % Create HomeDeathmatchHint
            app.HomeDeathmatchHint = uilabel(app.HomeCard);
            app.HomeDeathmatchHint.WordWrap = 'on';
            app.HomeDeathmatchHint.FontColor = [0.68 0.78 0.75];
            app.HomeDeathmatchHint.Visible = 'off';
            app.HomeDeathmatchHint.Position = [344 166 292 32];
            app.HomeDeathmatchHint.Text = '在原地图与 5 名敌人对战';

            % Create HomeSettings
            app.HomeSettings = uibutton(app.HomeCard, 'push');
            app.HomeSettings.BackgroundColor = [0.117647058823529 0.188235294117647 0.247058823529412];
            app.HomeSettings.FontName = 'Microsoft YaHei';
            app.HomeSettings.FontSize = 15;
            app.HomeSettings.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.HomeSettings.Position = [32 32 165 42];
            app.HomeSettings.Text = '设置';

            % Create HomeQuit
            app.HomeQuit = uibutton(app.HomeCard, 'push');
            app.HomeQuit.BackgroundColor = [0.117647058823529 0.188235294117647 0.247058823529412];
            app.HomeQuit.FontName = 'Microsoft YaHei';
            app.HomeQuit.FontSize = 15;
            app.HomeQuit.FontColor = [0.768627450980392 0.823529411764706 0.858823529411765];
            app.HomeQuit.Position = [209 32 165 42];
            app.HomeQuit.Text = '退出游戏';

            % Create HomeRaid
            app.HomeRaid = uibutton(app.HomeCard, 'push');
            app.HomeRaid.BackgroundColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.HomeRaid.FontName = 'Microsoft YaHei';
            app.HomeRaid.FontSize = 21;
            app.HomeRaid.FontWeight = 'bold';
            app.HomeRaid.FontColor = [0.0823529411764706 0.137254901960784 0.188235294117647];
            app.HomeRaid.Position = [32 237 342 62];
            app.HomeRaid.Text = '开始搜打撤';

            % Create WorkbenchPanel
            app.WorkbenchPanel = uipanel(app.UIFigure);
            app.WorkbenchPanel.AutoResizeChildren = 'off';
            app.WorkbenchPanel.Title = '军械库';
            app.WorkbenchPanel.Visible = 'off';
            app.WorkbenchPanel.BackgroundColor = [0.0823529411764706 0.137254901960784 0.188235294117647];
            app.WorkbenchPanel.Position = [0 0 1000 640];

            % Create WorkbenchTrialAxes
            app.WorkbenchTrialAxes = uiaxes(app.WorkbenchPanel);
            app.WorkbenchTrialAxes.Position = [616 304 400 228];

            % Create WorkbenchBackButton
            app.WorkbenchBackButton = uibutton(app.WorkbenchPanel, 'push');
            app.WorkbenchBackButton.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.WorkbenchBackButton.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchBackButton.Position = [896 580 120 40];
            app.WorkbenchBackButton.Text = '返回';

            % Create WorkbenchRunButton
            app.WorkbenchRunButton = uibutton(app.WorkbenchPanel, 'push');
            app.WorkbenchRunButton.BackgroundColor = [0.168627450980392 0.372549019607843 0.447058823529412];
            app.WorkbenchRunButton.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchRunButton.Position = [616 114 248 40];
            app.WorkbenchRunButton.Text = '运行 A/B';

            % Create WorkbenchInstallButton
            app.WorkbenchInstallButton = uibutton(app.WorkbenchPanel, 'push');
            app.WorkbenchInstallButton.BackgroundColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.WorkbenchInstallButton.FontColor = [0.0823529411764706 0.137254901960784 0.188235294117647];
            app.WorkbenchInstallButton.Position = [800 24 216 40];
            app.WorkbenchInstallButton.Text = '确认安装';

            % Create WorkbenchTuneSlider
            app.WorkbenchTuneSlider = uislider(app.WorkbenchPanel);
            app.WorkbenchTuneSlider.Limits = [-1 1];
            app.WorkbenchTuneSlider.MajorTicks = [-1 0 1];
            app.WorkbenchTuneSlider.Position = [32 180 544 3];

            % Create WorkbenchDistance
            app.WorkbenchDistance = uispinner(app.WorkbenchPanel);
            app.WorkbenchDistance.Limits = [5 25];
            app.WorkbenchDistance.Position = [616 238 192 36];
            app.WorkbenchDistance.Value = 15;

            % Create WorkbenchShots
            app.WorkbenchShots = uidropdown(app.WorkbenchPanel);
            app.WorkbenchShots.Items = {'5', '10', '20', '30'};
            app.WorkbenchShots.ItemsData = [5 10 20 30];
            app.WorkbenchShots.Position = [824 238 192 36];
            app.WorkbenchShots.Value = 10;

            % Create WorkbenchSeed
            app.WorkbenchSeed = uispinner(app.WorkbenchPanel);
            app.WorkbenchSeed.Limits = [0 9999];
            app.WorkbenchSeed.Position = [616 170 192 36];
            app.WorkbenchSeed.Value = 42;

            % Create WorkbenchStance
            app.WorkbenchStance = uidropdown(app.WorkbenchPanel);
            app.WorkbenchStance.Items = {'站立', '下蹲'};
            app.WorkbenchStance.ItemsData = [0 1];
            app.WorkbenchStance.Position = [824 170 192 36];
            app.WorkbenchStance.Value = 0;

            % Create WorkbenchWeapon
            app.WorkbenchWeapon = uidropdown(app.WorkbenchPanel);
            app.WorkbenchWeapon.Items = {'USP-S', 'AK-47', 'M4A1-S'};
            app.WorkbenchWeapon.ItemsData = [1 2 3];
            app.WorkbenchWeapon.Position = [184 580 176 40];
            app.WorkbenchWeapon.Value = 2;

            % Create WorkbenchBalance
            app.WorkbenchBalance = uilabel(app.WorkbenchPanel);
            app.WorkbenchBalance.FontSize = 14;
            app.WorkbenchBalance.FontColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.WorkbenchBalance.Position = [24 38 560 24];
            app.WorkbenchBalance.Text = '无限金币   ·   配件标价 $0';

            % Create WorkbenchChoice1
            app.WorkbenchChoice1 = uibutton(app.WorkbenchPanel, 'push');
            app.WorkbenchChoice1.Tag = 'kit-choice-1';
            app.WorkbenchChoice1.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.WorkbenchChoice1.FontName = 'Microsoft YaHei';
            app.WorkbenchChoice1.FontSize = 14;
            app.WorkbenchChoice1.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchChoice1.Enable = 'off';
            app.WorkbenchChoice1.Visible = 'off';
            app.WorkbenchChoice1.Position = [24 214 106 40];
            app.WorkbenchChoice1.Text = '';

            % Create WorkbenchChoice2
            app.WorkbenchChoice2 = uibutton(app.WorkbenchPanel, 'push');
            app.WorkbenchChoice2.Tag = 'kit-choice-2';
            app.WorkbenchChoice2.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.WorkbenchChoice2.FontName = 'Microsoft YaHei';
            app.WorkbenchChoice2.FontSize = 14;
            app.WorkbenchChoice2.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchChoice2.Enable = 'off';
            app.WorkbenchChoice2.Visible = 'off';
            app.WorkbenchChoice2.Position = [138 214 106 40];
            app.WorkbenchChoice2.Text = '';

            % Create WorkbenchChoice3
            app.WorkbenchChoice3 = uibutton(app.WorkbenchPanel, 'push');
            app.WorkbenchChoice3.Tag = 'kit-choice-3';
            app.WorkbenchChoice3.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.WorkbenchChoice3.FontName = 'Microsoft YaHei';
            app.WorkbenchChoice3.FontSize = 14;
            app.WorkbenchChoice3.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchChoice3.Enable = 'off';
            app.WorkbenchChoice3.Visible = 'off';
            app.WorkbenchChoice3.Position = [251 214 106 40];
            app.WorkbenchChoice3.Text = '';

            % Create WorkbenchChoice4
            app.WorkbenchChoice4 = uibutton(app.WorkbenchPanel, 'push');
            app.WorkbenchChoice4.Tag = 'kit-choice-4';
            app.WorkbenchChoice4.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.WorkbenchChoice4.FontName = 'Microsoft YaHei';
            app.WorkbenchChoice4.FontSize = 14;
            app.WorkbenchChoice4.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchChoice4.Enable = 'off';
            app.WorkbenchChoice4.Visible = 'off';
            app.WorkbenchChoice4.Position = [365 214 106 40];
            app.WorkbenchChoice4.Text = '';

            % Create WorkbenchChoice5
            app.WorkbenchChoice5 = uibutton(app.WorkbenchPanel, 'push');
            app.WorkbenchChoice5.Tag = 'kit-choice-5';
            app.WorkbenchChoice5.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.WorkbenchChoice5.FontName = 'Microsoft YaHei';
            app.WorkbenchChoice5.FontSize = 14;
            app.WorkbenchChoice5.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchChoice5.Enable = 'off';
            app.WorkbenchChoice5.Visible = 'off';
            app.WorkbenchChoice5.Position = [478 214 106 40];
            app.WorkbenchChoice5.Text = '';

            % Create WorkbenchExtras
            app.WorkbenchExtras = uibutton(app.WorkbenchPanel, 'push');
            app.WorkbenchExtras.Tag = 'kit-fit-extras';
            app.WorkbenchExtras.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.WorkbenchExtras.FontName = 'Microsoft YaHei';
            app.WorkbenchExtras.FontSize = 14;
            app.WorkbenchExtras.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchExtras.Position = [616 26 176 40];
            app.WorkbenchExtras.Text = '只装瞄具和镭射';

            % Create WorkbenchLabInput1
            app.WorkbenchLabInput1 = uilabel(app.WorkbenchPanel);
            app.WorkbenchLabInput1.FontSize = 14;
            app.WorkbenchLabInput1.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchLabInput1.Position = [616 280 192 20];
            app.WorkbenchLabInput1.Text = '靶距 (m)';

            % Create WorkbenchLabInput2
            app.WorkbenchLabInput2 = uilabel(app.WorkbenchPanel);
            app.WorkbenchLabInput2.FontSize = 14;
            app.WorkbenchLabInput2.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchLabInput2.Position = [824 280 192 20];
            app.WorkbenchLabInput2.Text = '发数';

            % Create WorkbenchLabInput3
            app.WorkbenchLabInput3 = uilabel(app.WorkbenchPanel);
            app.WorkbenchLabInput3.FontSize = 14;
            app.WorkbenchLabInput3.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchLabInput3.Position = [616 212 192 20];
            app.WorkbenchLabInput3.Text = '随机种子';

            % Create WorkbenchLabInput4
            app.WorkbenchLabInput4 = uilabel(app.WorkbenchPanel);
            app.WorkbenchLabInput4.FontSize = 14;
            app.WorkbenchLabInput4.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchLabInput4.Position = [824 212 192 20];
            app.WorkbenchLabInput4.Text = '姿态';

            % Create WorkbenchLabNote
            app.WorkbenchLabNote = uilabel(app.WorkbenchPanel);
            app.WorkbenchLabNote.FontColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.WorkbenchLabNote.Position = [616 83 400 24];
            app.WorkbenchLabNote.Text = '运行一次实验后显示靶纸。';

            % Create WorkbenchLabTitle
            app.WorkbenchLabTitle = uilabel(app.WorkbenchPanel);
            app.WorkbenchLabTitle.FontSize = 16;
            app.WorkbenchLabTitle.FontWeight = 'bold';
            app.WorkbenchLabTitle.FontColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.WorkbenchLabTitle.Position = [616 538 400 24];
            app.WorkbenchLabTitle.Text = 'A/B 腰射实验';

            % Create WorkbenchNote
            app.WorkbenchNote = uilabel(app.WorkbenchPanel);
            app.WorkbenchNote.FontColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.WorkbenchNote.Position = [24 14 560 24];
            app.WorkbenchNote.Text = '悬停配件可预览数值变化。';

            % Create WorkbenchPartsHeading
            app.WorkbenchPartsHeading = uilabel(app.WorkbenchPanel);
            app.WorkbenchPartsHeading.FontSize = 16;
            app.WorkbenchPartsHeading.FontWeight = 'bold';
            app.WorkbenchPartsHeading.FontColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.WorkbenchPartsHeading.Position = [24 309 560 24];
            app.WorkbenchPartsHeading.Text = 'AK-47 配件';

            % Create WorkbenchPlanPanel
            app.WorkbenchPlanPanel = uipanel(app.WorkbenchPanel);
            app.WorkbenchPlanPanel.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.WorkbenchPlanPanel.Title = 'AK 方案';
            app.WorkbenchPlanPanel.Visible = 'off';
            app.WorkbenchPlanPanel.BackgroundColor = [0.117647058823529 0.188235294117647 0.247058823529412];
            app.WorkbenchPlanPanel.Position = [296 130 448 248];

            % Create WorkbenchCodePreview
            app.WorkbenchCodePreview = uibutton(app.WorkbenchPlanPanel, 'push');
            app.WorkbenchCodePreview.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.WorkbenchCodePreview.FontName = 'Microsoft YaHei';
            app.WorkbenchCodePreview.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchCodePreview.Position = [239 72 189 28];
            app.WorkbenchCodePreview.Text = '预览此改装码';

            % Create WorkbenchPlanClose
            app.WorkbenchPlanClose = uibutton(app.WorkbenchPlanPanel, 'push');
            app.WorkbenchPlanClose.BackgroundColor = [0.117647058823529 0.188235294117647 0.247058823529412];
            app.WorkbenchPlanClose.FontName = 'Microsoft YaHei';
            app.WorkbenchPlanClose.FontColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.WorkbenchPlanClose.Position = [312 19 116 27];
            app.WorkbenchPlanClose.Text = '关闭';

            % Create WorkbenchPlanCode
            app.WorkbenchPlanCode = uieditfield(app.WorkbenchPlanPanel, 'text');
            app.WorkbenchPlanCode.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchPlanCode.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.WorkbenchPlanCode.Position = [16 72 210 28];
            app.WorkbenchPlanCode.Value = 'AK1-111-100';

            % Create WorkbenchPlanList
            app.WorkbenchPlanList = uidropdown(app.WorkbenchPlanPanel);
            app.WorkbenchPlanList.Items = {'选择方案'};
            app.WorkbenchPlanList.ItemsData = 0;
            app.WorkbenchPlanList.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchPlanList.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.WorkbenchPlanList.Position = [16 123 210 28];
            app.WorkbenchPlanList.Value = 0;

            % Create WorkbenchPlanLoad
            app.WorkbenchPlanLoad = uibutton(app.WorkbenchPlanPanel, 'push');
            app.WorkbenchPlanLoad.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.WorkbenchPlanLoad.FontName = 'Microsoft YaHei';
            app.WorkbenchPlanLoad.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchPlanLoad.Position = [239 123 189 28];
            app.WorkbenchPlanLoad.Text = '读取方案';

            % Create WorkbenchPlanName
            app.WorkbenchPlanName = uieditfield(app.WorkbenchPlanPanel, 'text');
            app.WorkbenchPlanName.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchPlanName.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.WorkbenchPlanName.Placeholder = '方案名称';
            app.WorkbenchPlanName.Position = [16 174 210 29];

            % Create WorkbenchPlanSave
            app.WorkbenchPlanSave = uibutton(app.WorkbenchPlanPanel, 'push');
            app.WorkbenchPlanSave.BackgroundColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.WorkbenchPlanSave.FontName = 'Microsoft YaHei';
            app.WorkbenchPlanSave.FontWeight = 'bold';
            app.WorkbenchPlanSave.FontColor = [0.0823529411764706 0.137254901960784 0.188235294117647];
            app.WorkbenchPlanSave.Position = [239 174 189 29];
            app.WorkbenchPlanSave.Text = '保存方案';

            % Create WorkbenchPlans
            app.WorkbenchPlans = uibutton(app.WorkbenchPanel, 'push');
            app.WorkbenchPlans.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.WorkbenchPlans.FontName = 'Microsoft YaHei';
            app.WorkbenchPlans.FontSize = 14;
            app.WorkbenchPlans.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchPlans.Position = [768 582 120 40];
            app.WorkbenchPlans.Text = '我的方案';

            % Create WorkbenchPreset
            app.WorkbenchPreset = uibutton(app.WorkbenchPanel, 'push');
            app.WorkbenchPreset.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.WorkbenchPreset.FontName = 'Microsoft YaHei';
            app.WorkbenchPreset.FontSize = 14;
            app.WorkbenchPreset.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchPreset.Position = [640 582 120 40];
            app.WorkbenchPreset.Text = '推荐方案';

            % Create WorkbenchPreviewPlate
            app.WorkbenchPreviewPlate = uipanel(app.WorkbenchPanel);
            app.WorkbenchPreviewPlate.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.WorkbenchPreviewPlate.BorderType = 'none';
            app.WorkbenchPreviewPlate.BackgroundColor = [0.756862745098039 0.815686274509804 0.847058823529412];
            app.WorkbenchPreviewPlate.Position = [24 338 560 224];

            % Create WorkbenchPreviewAxes
            app.WorkbenchPreviewAxes = uiaxes(app.WorkbenchPreviewPlate);
            app.WorkbenchPreviewAxes.Position = [24 336 560 224];

            % Create WorkbenchResults
            app.WorkbenchResults = uibutton(app.WorkbenchPanel, 'push');
            app.WorkbenchResults.BackgroundColor = [0.117647058823529 0.337254901960784 0.341176470588235];
            app.WorkbenchResults.FontName = 'Microsoft YaHei';
            app.WorkbenchResults.FontSize = 14;
            app.WorkbenchResults.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchResults.Position = [872 116 144 40];
            app.WorkbenchResults.Text = '查看结果';

            % Create WorkbenchSlot1
            app.WorkbenchSlot1 = uibutton(app.WorkbenchPanel, 'push');
            app.WorkbenchSlot1.Tag = 'kit-slot-1';
            app.WorkbenchSlot1.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.WorkbenchSlot1.FontName = 'Microsoft YaHei';
            app.WorkbenchSlot1.FontSize = 14;
            app.WorkbenchSlot1.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchSlot1.Tooltip = '更换握把：原装';
            app.WorkbenchSlot1.Position = [24 262 87 40];
            app.WorkbenchSlot1.Text = '握把';

            % Create WorkbenchSlot2
            app.WorkbenchSlot2 = uibutton(app.WorkbenchPanel, 'push');
            app.WorkbenchSlot2.Tag = 'kit-slot-2';
            app.WorkbenchSlot2.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.WorkbenchSlot2.FontName = 'Microsoft YaHei';
            app.WorkbenchSlot2.FontSize = 14;
            app.WorkbenchSlot2.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchSlot2.Tooltip = '更换枪托：原装';
            app.WorkbenchSlot2.Position = [119 262 87 40];
            app.WorkbenchSlot2.Text = '枪托';

            % Create WorkbenchSlot3
            app.WorkbenchSlot3 = uibutton(app.WorkbenchPanel, 'push');
            app.WorkbenchSlot3.Tag = 'kit-slot-3';
            app.WorkbenchSlot3.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.WorkbenchSlot3.FontName = 'Microsoft YaHei';
            app.WorkbenchSlot3.FontSize = 14;
            app.WorkbenchSlot3.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchSlot3.Tooltip = '更换枪口：原装';
            app.WorkbenchSlot3.Position = [213 262 87 40];
            app.WorkbenchSlot3.Text = '枪口';

            % Create WorkbenchSlot4
            app.WorkbenchSlot4 = uibutton(app.WorkbenchPanel, 'push');
            app.WorkbenchSlot4.Tag = 'kit-slot-4';
            app.WorkbenchSlot4.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.WorkbenchSlot4.FontName = 'Microsoft YaHei';
            app.WorkbenchSlot4.FontSize = 14;
            app.WorkbenchSlot4.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchSlot4.Tooltip = '更换瞄具：原装';
            app.WorkbenchSlot4.Position = [308 262 87 40];
            app.WorkbenchSlot4.Text = '瞄具';

            % Create WorkbenchSlot5
            app.WorkbenchSlot5 = uibutton(app.WorkbenchPanel, 'push');
            app.WorkbenchSlot5.Tag = 'kit-slot-5';
            app.WorkbenchSlot5.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.WorkbenchSlot5.FontName = 'Microsoft YaHei';
            app.WorkbenchSlot5.FontSize = 14;
            app.WorkbenchSlot5.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchSlot5.Tooltip = '更换镭射：关闭';
            app.WorkbenchSlot5.Position = [403 262 87 40];
            app.WorkbenchSlot5.Text = '镭射';

            % Create WorkbenchSlot6
            app.WorkbenchSlot6 = uibutton(app.WorkbenchPanel, 'push');
            app.WorkbenchSlot6.Tag = 'kit-slot-6';
            app.WorkbenchSlot6.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.WorkbenchSlot6.FontName = 'Microsoft YaHei';
            app.WorkbenchSlot6.FontSize = 14;
            app.WorkbenchSlot6.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchSlot6.Tooltip = '更换弹匣：原装 / 30 发';
            app.WorkbenchSlot6.Position = [497 262 87 40];
            app.WorkbenchSlot6.Text = '弹匣';

            % Create WorkbenchStatTitle1
            app.WorkbenchStatTitle1 = uilabel(app.WorkbenchPanel);
            app.WorkbenchStatTitle1.FontColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.WorkbenchStatTitle1.Position = [24 142 84 22];
            app.WorkbenchStatTitle1.Text = '垂直控制';

            % Create WorkbenchStatTitle2
            app.WorkbenchStatTitle2 = uilabel(app.WorkbenchPanel);
            app.WorkbenchStatTitle2.FontColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.WorkbenchStatTitle2.Position = [308 142 84 22];
            app.WorkbenchStatTitle2.Text = '水平控制';

            % Create WorkbenchStatTitle3
            app.WorkbenchStatTitle3 = uilabel(app.WorkbenchPanel);
            app.WorkbenchStatTitle3.FontColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.WorkbenchStatTitle3.Position = [24 118 84 22];
            app.WorkbenchStatTitle3.Text = '人机工效';

            % Create WorkbenchStatTitle4
            app.WorkbenchStatTitle4 = uilabel(app.WorkbenchPanel);
            app.WorkbenchStatTitle4.FontColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.WorkbenchStatTitle4.Position = [308 118 84 22];
            app.WorkbenchStatTitle4.Text = '稳定性';

            % Create WorkbenchStatTitle5
            app.WorkbenchStatTitle5 = uilabel(app.WorkbenchPanel);
            app.WorkbenchStatTitle5.FontColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.WorkbenchStatTitle5.Position = [24 94 84 22];
            app.WorkbenchStatTitle5.Text = '腰射稳定度';

            % Create WorkbenchStatValue1
            app.WorkbenchStatValue1 = uilabel(app.WorkbenchPanel);
            app.WorkbenchStatValue1.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchStatValue1.Position = [111 142 178 22];
            app.WorkbenchStatValue1.Text = '100 → 100  (+0)';

            % Create WorkbenchStatValue2
            app.WorkbenchStatValue2 = uilabel(app.WorkbenchPanel);
            app.WorkbenchStatValue2.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchStatValue2.Position = [395 142 178 22];
            app.WorkbenchStatValue2.Text = '100 → 100  (+0)';

            % Create WorkbenchStatValue3
            app.WorkbenchStatValue3 = uilabel(app.WorkbenchPanel);
            app.WorkbenchStatValue3.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchStatValue3.Position = [111 118 178 22];
            app.WorkbenchStatValue3.Text = '100 → 100  (+0)';

            % Create WorkbenchStatValue4
            app.WorkbenchStatValue4 = uilabel(app.WorkbenchPanel);
            app.WorkbenchStatValue4.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchStatValue4.Position = [395 118 178 22];
            app.WorkbenchStatValue4.Text = '100 → 100  (+0)';

            % Create WorkbenchStatValue5
            app.WorkbenchStatValue5 = uilabel(app.WorkbenchPanel);
            app.WorkbenchStatValue5.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchStatValue5.Position = [111 94 178 22];
            app.WorkbenchStatValue5.Text = '100 → 100  (+0)';

            % Create WorkbenchTuneLabel
            app.WorkbenchTuneLabel = uilabel(app.WorkbenchPanel);
            app.WorkbenchTuneLabel.FontSize = 14;
            app.WorkbenchTuneLabel.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchTuneLabel.Position = [24 188 560 20];
            app.WorkbenchTuneLabel.Text = '选择部位以更换配件';

            % Create WorkbenchWeaponTitle
            app.WorkbenchWeaponTitle = uilabel(app.WorkbenchPanel);
            app.WorkbenchWeaponTitle.FontSize = 26;
            app.WorkbenchWeaponTitle.FontWeight = 'bold';
            app.WorkbenchWeaponTitle.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.WorkbenchWeaponTitle.Position = [24 578 144 44];
            app.WorkbenchWeaponTitle.Text = '军械库';

            % Create AmmoDisplay
            app.AmmoDisplay = uilabel(app.UIFigure);
            app.AmmoDisplay.HorizontalAlignment = 'right';
            app.AmmoDisplay.FontName = 'Consolas';
            app.AmmoDisplay.FontSize = 22;
            app.AmmoDisplay.FontWeight = 'bold';
            app.AmmoDisplay.FontColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.AmmoDisplay.Visible = 'off';
            app.AmmoDisplay.Position = [734 18 286 44];
            app.AmmoDisplay.Text = 'AK-47   30 / ∞';

            % Create CombatScore
            app.CombatScore = uilabel(app.UIFigure);
            app.CombatScore.HorizontalAlignment = 'center';
            app.CombatScore.FontName = 'Microsoft YaHei';
            app.CombatScore.FontSize = 15;
            app.CombatScore.FontWeight = 'bold';
            app.CombatScore.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.CombatScore.Visible = 'off';
            app.CombatScore.Position = [360 600 320 28];
            app.CombatScore.Text = '训练   0 击杀   /   0 死亡';

            % Create DamageStatus
            app.DamageStatus = uilabel(app.UIFigure);
            app.DamageStatus.HorizontalAlignment = 'center';
            app.DamageStatus.FontSize = 17;
            app.DamageStatus.FontWeight = 'bold';
            app.DamageStatus.FontColor = [1 0.45 0.42];
            app.DamageStatus.Visible = 'off';
            app.DamageStatus.Position = [350 502.32 340 27.9999999999999];
            app.DamageStatus.Text = '';

            % Create DebugStatus
            app.DebugStatus = uilabel(app.UIFigure);
            app.DebugStatus.BackgroundColor = [0.025 0.055 0.055];
            app.DebugStatus.FontName = 'Consolas';
            app.DebugStatus.FontColor = [0.65 1 0.78];
            app.DebugStatus.Visible = 'off';
            app.DebugStatus.Position = [16 88 300 84];
            app.DebugStatus.Text = '';

            % Create EquipmentShopPanel
            app.EquipmentShopPanel = uipanel(app.UIFigure);
            app.EquipmentShopPanel.AutoResizeChildren = 'off';
            app.EquipmentShopPanel.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.EquipmentShopPanel.BorderType = 'none';
            app.EquipmentShopPanel.Visible = 'off';
            app.EquipmentShopPanel.BackgroundColor = [0.0823529411764706 0.137254901960784 0.188235294117647];
            app.EquipmentShopPanel.Position = [76 62 888 520];

            % Create EquipmentShopArmor
            app.EquipmentShopArmor = uibutton(app.EquipmentShopPanel, 'push');
            app.EquipmentShopArmor.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.EquipmentShopArmor.FontName = 'Microsoft YaHei';
            app.EquipmentShopArmor.FontSize = 14;
            app.EquipmentShopArmor.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.EquipmentShopArmor.Position = [24 16 124 40];
            app.EquipmentShopArmor.Text = '护甲 $650';

            % Create EquipmentShopBack
            app.EquipmentShopBack = uibutton(app.EquipmentShopPanel, 'push');
            app.EquipmentShopBack.BackgroundColor = [0.117647058823529 0.188235294117647 0.247058823529412];
            app.EquipmentShopBack.FontName = 'Microsoft YaHei';
            app.EquipmentShopBack.FontSize = 14;
            app.EquipmentShopBack.FontColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.EquipmentShopBack.Position = [758 456 106 40];
            app.EquipmentShopBack.Text = '返回 [Esc]';

            % Create EquipmentShopCard1
            app.EquipmentShopCard1 = uipanel(app.EquipmentShopPanel);
            app.EquipmentShopCard1.AutoResizeChildren = 'off';
            app.EquipmentShopCard1.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.EquipmentShopCard1.BackgroundColor = [0.117647058823529 0.188235294117647 0.247058823529412];
            app.EquipmentShopCard1.Position = [24 144 204 246];

            % Create EquipmentShopDetails1
            app.EquipmentShopDetails1 = uilabel(app.EquipmentShopCard1);
            app.EquipmentShopDetails1.FontSize = 13;
            app.EquipmentShopDetails1.FontColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.EquipmentShopDetails1.Position = [12 49 180 42];
            app.EquipmentShopDetails1.Text = ['已拥有   |   弹匣 12 发' newline '伤害 35   ·   射速 5.9/s'];

            % Create EquipmentShopPlate1
            app.EquipmentShopPlate1 = uipanel(app.EquipmentShopCard1);
            app.EquipmentShopPlate1.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.EquipmentShopPlate1.BorderType = 'none';
            app.EquipmentShopPlate1.BackgroundColor = [0.756862745098039 0.815686274509804 0.847058823529412];
            app.EquipmentShopPlate1.Position = [8 94 188 104];

            % Create EquipmentShopPreview1
            app.EquipmentShopPreview1 = uiaxes(app.EquipmentShopPlate1);
            app.EquipmentShopPreview1.DataAspectRatio = [1 1 1];
            app.EquipmentShopPreview1.XLim = [-0.034817557 0.284979651];
            app.EquipmentShopPreview1.YLim = [-0.015509624 0.018647246];
            app.EquipmentShopPreview1.XColor = [0.15 0.15 0.15];
            app.EquipmentShopPreview1.YColor = [0.15 0.15 0.15];
            app.EquipmentShopPreview1.Color = 'none';
            app.EquipmentShopPreview1.PositionConstraint = 'innerposition';
            app.EquipmentShopPreview1.FontSize = 12;
            app.EquipmentShopPreview1.HitTest = 'off';
            app.EquipmentShopPreview1.PickableParts = 'none';
            app.EquipmentShopPreview1.Visible = 'off';
            app.EquipmentShopPreview1.Position = [-10.3333339204869 12.7333333333333 198.333333920487 89.2666666666667];

            % Create EquipmentShopSelect1
            app.EquipmentShopSelect1 = uibutton(app.EquipmentShopCard1, 'push');
            app.EquipmentShopSelect1.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.EquipmentShopSelect1.FontName = 'Microsoft YaHei';
            app.EquipmentShopSelect1.FontSize = 14;
            app.EquipmentShopSelect1.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.EquipmentShopSelect1.Position = [8 8 188 36];
            app.EquipmentShopSelect1.Text = '选择装备';

            % Create EquipmentShopWeapon1
            app.EquipmentShopWeapon1 = uilabel(app.EquipmentShopCard1);
            app.EquipmentShopWeapon1.FontSize = 19;
            app.EquipmentShopWeapon1.FontWeight = 'bold';
            app.EquipmentShopWeapon1.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.EquipmentShopWeapon1.Position = [12 203 180 28];
            app.EquipmentShopWeapon1.Text = 'USP-S';

            % Create EquipmentShopCard2
            app.EquipmentShopCard2 = uipanel(app.EquipmentShopPanel);
            app.EquipmentShopCard2.AutoResizeChildren = 'off';
            app.EquipmentShopCard2.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.EquipmentShopCard2.BackgroundColor = [0.117647058823529 0.188235294117647 0.247058823529412];
            app.EquipmentShopCard2.Position = [236 144 204 246];

            % Create EquipmentShopDetails2
            app.EquipmentShopDetails2 = uilabel(app.EquipmentShopCard2);
            app.EquipmentShopDetails2.FontSize = 13;
            app.EquipmentShopDetails2.FontColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.EquipmentShopDetails2.Position = [12 49 180 42];
            app.EquipmentShopDetails2.Text = ['已拥有   |   弹匣 30 发' newline '伤害 36   ·   射速 10.0/s'];

            % Create EquipmentShopPlate2
            app.EquipmentShopPlate2 = uipanel(app.EquipmentShopCard2);
            app.EquipmentShopPlate2.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.EquipmentShopPlate2.BorderType = 'none';
            app.EquipmentShopPlate2.BackgroundColor = [0.756862745098039 0.815686274509804 0.847058823529412];
            app.EquipmentShopPlate2.Position = [8 94 188 104];

            % Create EquipmentShopPreview2
            app.EquipmentShopPreview2 = uiaxes(app.EquipmentShopPlate2);
            app.EquipmentShopPreview2.DataAspectRatio = [1 1 1];
            app.EquipmentShopPreview2.XLim = [-0.216139136 0.492309418];
            app.EquipmentShopPreview2.YLim = [-0.033764748 0.019241091];
            app.EquipmentShopPreview2.XColor = [0.15 0.15 0.15];
            app.EquipmentShopPreview2.YColor = [0.15 0.15 0.15];
            app.EquipmentShopPreview2.Color = 'none';
            app.EquipmentShopPreview2.PositionConstraint = 'innerposition';
            app.EquipmentShopPreview2.FontSize = 12;
            app.EquipmentShopPreview2.HitTest = 'off';
            app.EquipmentShopPreview2.PickableParts = 'none';
            app.EquipmentShopPreview2.Visible = 'off';
            app.EquipmentShopPreview2.Position = [-10.3333328923474 12.7333333333333 198.333332892347 89.2666666666667];

            % Create EquipmentShopSelect2
            app.EquipmentShopSelect2 = uibutton(app.EquipmentShopCard2, 'push');
            app.EquipmentShopSelect2.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.EquipmentShopSelect2.FontName = 'Microsoft YaHei';
            app.EquipmentShopSelect2.FontSize = 14;
            app.EquipmentShopSelect2.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.EquipmentShopSelect2.Position = [8 8 188 36];
            app.EquipmentShopSelect2.Text = '已选中';

            % Create EquipmentShopWeapon2
            app.EquipmentShopWeapon2 = uilabel(app.EquipmentShopCard2);
            app.EquipmentShopWeapon2.FontSize = 19;
            app.EquipmentShopWeapon2.FontWeight = 'bold';
            app.EquipmentShopWeapon2.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.EquipmentShopWeapon2.Position = [12 203 180 28];
            app.EquipmentShopWeapon2.Text = 'AK-47';

            % Create EquipmentShopCard3
            app.EquipmentShopCard3 = uipanel(app.EquipmentShopPanel);
            app.EquipmentShopCard3.AutoResizeChildren = 'off';
            app.EquipmentShopCard3.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.EquipmentShopCard3.BackgroundColor = [0.117647058823529 0.188235294117647 0.247058823529412];
            app.EquipmentShopCard3.Position = [448 144 204 246];

            % Create EquipmentShopDetails3
            app.EquipmentShopDetails3 = uilabel(app.EquipmentShopCard3);
            app.EquipmentShopDetails3.FontSize = 13;
            app.EquipmentShopDetails3.FontColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.EquipmentShopDetails3.Position = [12 49 180 42];
            app.EquipmentShopDetails3.Text = ['免费   |   弹匣 20 发' newline '伤害 38   ·   射速 10.0/s'];

            % Create EquipmentShopPlate3
            app.EquipmentShopPlate3 = uipanel(app.EquipmentShopCard3);
            app.EquipmentShopPlate3.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.EquipmentShopPlate3.BorderType = 'none';
            app.EquipmentShopPlate3.BackgroundColor = [0.756862745098039 0.815686274509804 0.847058823529412];
            app.EquipmentShopPlate3.Position = [8 94 188 104];

            % Create EquipmentShopPreview3
            app.EquipmentShopPreview3 = uiaxes(app.EquipmentShopPlate3);
            app.EquipmentShopPreview3.DataAspectRatio = [1 1 1];
            app.EquipmentShopPreview3.XLim = [-0.256308746 0.624071188];
            app.EquipmentShopPreview3.YLim = [-0.035526561 0.021481476];
            app.EquipmentShopPreview3.XColor = [0.15 0.15 0.15];
            app.EquipmentShopPreview3.YColor = [0.15 0.15 0.15];
            app.EquipmentShopPreview3.Color = 'none';
            app.EquipmentShopPreview3.PositionConstraint = 'innerposition';
            app.EquipmentShopPreview3.FontSize = 12;
            app.EquipmentShopPreview3.HitTest = 'off';
            app.EquipmentShopPreview3.PickableParts = 'none';
            app.EquipmentShopPreview3.Visible = 'off';
            app.EquipmentShopPreview3.Position = [10.6666696178659 12.7333333333333 177.333330382134 89.2666666666667];

            % Create EquipmentShopSelect3
            app.EquipmentShopSelect3 = uibutton(app.EquipmentShopCard3, 'push');
            app.EquipmentShopSelect3.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.EquipmentShopSelect3.FontName = 'Microsoft YaHei';
            app.EquipmentShopSelect3.FontSize = 14;
            app.EquipmentShopSelect3.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.EquipmentShopSelect3.Position = [8 8 188 36];
            app.EquipmentShopSelect3.Text = '选择装备';

            % Create EquipmentShopWeapon3
            app.EquipmentShopWeapon3 = uilabel(app.EquipmentShopCard3);
            app.EquipmentShopWeapon3.FontSize = 19;
            app.EquipmentShopWeapon3.FontWeight = 'bold';
            app.EquipmentShopWeapon3.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.EquipmentShopWeapon3.Position = [12 203 180 28];
            app.EquipmentShopWeapon3.Text = 'M4A1-S';

            % Create EquipmentShopCard4
            app.EquipmentShopCard4 = uipanel(app.EquipmentShopPanel);
            app.EquipmentShopCard4.AutoResizeChildren = 'off';
            app.EquipmentShopCard4.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.EquipmentShopCard4.BackgroundColor = [0.117647058823529 0.188235294117647 0.247058823529412];
            app.EquipmentShopCard4.Position = [660 144 204 246];

            % Create EquipmentShopDetails4
            app.EquipmentShopDetails4 = uilabel(app.EquipmentShopCard4);
            app.EquipmentShopDetails4.FontSize = 13;
            app.EquipmentShopDetails4.FontColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.EquipmentShopDetails4.Position = [12 49 180 42];
            app.EquipmentShopDetails4.Text = ['免费   |   弹匣 5 发' newline '伤害 115   ·   射速 0.7/s'];

            % Create EquipmentShopPlate4
            app.EquipmentShopPlate4 = uipanel(app.EquipmentShopCard4);
            app.EquipmentShopPlate4.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.EquipmentShopPlate4.BorderType = 'none';
            app.EquipmentShopPlate4.BackgroundColor = [0.756862745098039 0.815686274509804 0.847058823529412];
            app.EquipmentShopPlate4.Position = [8 94 188 104];

            % Create EquipmentShopPreview4
            app.EquipmentShopPreview4 = uiaxes(app.EquipmentShopPlate4);
            app.EquipmentShopPreview4.DataAspectRatio = [1 1 1];
            app.EquipmentShopPreview4.XLim = [-0.24484179 0.774580942];
            app.EquipmentShopPreview4.YLim = [-0.052859824 0.031701519];
            app.EquipmentShopPreview4.XColor = [0.15 0.15 0.15];
            app.EquipmentShopPreview4.YColor = [0.15 0.15 0.15];
            app.EquipmentShopPreview4.Color = 'none';
            app.EquipmentShopPreview4.PositionConstraint = 'innerposition';
            app.EquipmentShopPreview4.FontSize = 12;
            app.EquipmentShopPreview4.HitTest = 'off';
            app.EquipmentShopPreview4.PickableParts = 'none';
            app.EquipmentShopPreview4.Visible = 'off';
            app.EquipmentShopPreview4.Position = [-10.3333329217123 12.7333333333333 198.333332921712 89.2666666666667];

            % Create EquipmentShopSelect4
            app.EquipmentShopSelect4 = uibutton(app.EquipmentShopCard4, 'push');
            app.EquipmentShopSelect4.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.EquipmentShopSelect4.FontName = 'Microsoft YaHei';
            app.EquipmentShopSelect4.FontSize = 14;
            app.EquipmentShopSelect4.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.EquipmentShopSelect4.Position = [8 8 188 36];
            app.EquipmentShopSelect4.Text = '选择装备';

            % Create EquipmentShopWeapon4
            app.EquipmentShopWeapon4 = uilabel(app.EquipmentShopCard4);
            app.EquipmentShopWeapon4.FontSize = 19;
            app.EquipmentShopWeapon4.FontWeight = 'bold';
            app.EquipmentShopWeapon4.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.EquipmentShopWeapon4.Position = [12 203 180 28];
            app.EquipmentShopWeapon4.Text = 'AWP';

            % Create EquipmentShopCategory
            app.EquipmentShopCategory = uidropdown(app.EquipmentShopPanel);
            app.EquipmentShopCategory.Items = {'全部装备', '手枪', '步枪', '狙击枪'};
            app.EquipmentShopCategory.ItemsData = {'All', 'Pistol', 'Rifle', 'Sniper'};
            app.EquipmentShopCategory.FontSize = 14;
            app.EquipmentShopCategory.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.EquipmentShopCategory.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.EquipmentShopCategory.Position = [24 407 164 36];
            app.EquipmentShopCategory.Value = 'All';

            % Create EquipmentShopCompare
            app.EquipmentShopCompare = uilabel(app.EquipmentShopPanel);
            app.EquipmentShopCompare.WordWrap = 'on';
            app.EquipmentShopCompare.FontSize = 14;
            app.EquipmentShopCompare.FontColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.EquipmentShopCompare.Position = [212 405 652 40];
            app.EquipmentShopCompare.Text = 'AK-47  已装备';

            % Create EquipmentShopDeploy
            app.EquipmentShopDeploy = uibutton(app.EquipmentShopPanel, 'push');
            app.EquipmentShopDeploy.BackgroundColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.EquipmentShopDeploy.FontName = 'Microsoft YaHei';
            app.EquipmentShopDeploy.FontSize = 15;
            app.EquipmentShopDeploy.FontWeight = 'bold';
            app.EquipmentShopDeploy.FontColor = [0.0823529411764706 0.137254901960784 0.188235294117647];
            app.EquipmentShopDeploy.Visible = 'off';
            app.EquipmentShopDeploy.Position = [668 16 196 40];
            app.EquipmentShopDeploy.Text = '开始行动';

            % Create EquipmentShopInventory
            app.EquipmentShopInventory = uibutton(app.EquipmentShopPanel, 'push');
            app.EquipmentShopInventory.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.EquipmentShopInventory.FontName = 'Microsoft YaHei';
            app.EquipmentShopInventory.FontSize = 14;
            app.EquipmentShopInventory.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.EquipmentShopInventory.Position = [156 16 136 40];
            app.EquipmentShopInventory.Text = '背包实验';

            % Create EquipmentShopMessage
            app.EquipmentShopMessage = uilabel(app.EquipmentShopPanel);
            app.EquipmentShopMessage.WordWrap = 'on';
            app.EquipmentShopMessage.FontSize = 14;
            app.EquipmentShopMessage.FontColor = [0.572549019607843 0.890196078431372 0.8];
            app.EquipmentShopMessage.Position = [24 64 840 32];
            app.EquipmentShopMessage.Text = '死斗：B 免费换枪，3 秒后在另一固定点位复活。';

            % Create EquipmentShopMoney
            app.EquipmentShopMoney = uilabel(app.EquipmentShopPanel);
            app.EquipmentShopMoney.HorizontalAlignment = 'right';
            app.EquipmentShopMoney.FontSize = 18;
            app.EquipmentShopMoney.FontWeight = 'bold';
            app.EquipmentShopMoney.FontColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.EquipmentShopMoney.Position = [492 454 242 44];
            app.EquipmentShopMoney.Text = '无限金币';

            % Create EquipmentShopPrize
            app.EquipmentShopPrize = uiimage(app.EquipmentShopPanel);
            app.EquipmentShopPrize.Visible = 'off';
            app.EquipmentShopPrize.Position = [24 54 64 64];

            % Create EquipmentShopPurchase
            app.EquipmentShopPurchase = uibutton(app.EquipmentShopPanel, 'push');
            app.EquipmentShopPurchase.Tag = 'shop-confirm';
            app.EquipmentShopPurchase.BackgroundColor = [0.117647058823529 0.337254901960784 0.341176470588235];
            app.EquipmentShopPurchase.FontName = 'Microsoft YaHei';
            app.EquipmentShopPurchase.FontSize = 15;
            app.EquipmentShopPurchase.FontWeight = 'bold';
            app.EquipmentShopPurchase.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.EquipmentShopPurchase.Enable = 'off';
            app.EquipmentShopPurchase.Position = [464 16 196 40];
            app.EquipmentShopPurchase.Text = '已装备';

            % Create EquipmentShopSlots
            app.EquipmentShopSlots = uilabel(app.EquipmentShopPanel);
            app.EquipmentShopSlots.FontSize = 14;
            app.EquipmentShopSlots.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.EquipmentShopSlots.Position = [24 100 840 28];
            app.EquipmentShopSlots.Text = '主武器 AK-47    副武器 USP-S    护甲 60';

            % Create EquipmentShopTitle
            app.EquipmentShopTitle = uilabel(app.EquipmentShopPanel);
            app.EquipmentShopTitle.FontSize = 26;
            app.EquipmentShopTitle.FontWeight = 'bold';
            app.EquipmentShopTitle.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.EquipmentShopTitle.Position = [24 454 230 44];
            app.EquipmentShopTitle.Text = '装备商店';

            % Create EquipmentShopWorkbench
            app.EquipmentShopWorkbench = uibutton(app.EquipmentShopPanel, 'push');
            app.EquipmentShopWorkbench.BusyAction = 'cancel';
            app.EquipmentShopWorkbench.Interruptible = 'off';
            app.EquipmentShopWorkbench.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.EquipmentShopWorkbench.FontName = 'Microsoft YaHei';
            app.EquipmentShopWorkbench.FontSize = 14;
            app.EquipmentShopWorkbench.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.EquipmentShopWorkbench.Position = [300 16 136 40];
            app.EquipmentShopWorkbench.Text = '打开军械库';

            % Create HealthBar
            app.HealthBar = uilabel(app.UIFigure);
            app.HealthBar.BackgroundColor = [0.43 0.96 0.57];
            app.HealthBar.Visible = 'off';
            app.HealthBar.Position = [25 25 120 4];
            app.HealthBar.Text = '';

            % Create HealthHeart
            app.HealthHeart = uilabel(app.UIFigure);
            app.HealthHeart.FontName = 'Segoe UI Symbol';
            app.HealthHeart.FontSize = 28;
            app.HealthHeart.FontColor = [0.43 0.96 0.57];
            app.HealthHeart.Visible = 'off';
            app.HealthHeart.Position = [25 31 31 35];
            app.HealthHeart.Text = '♥';

            % Create HealthTitle
            app.HealthTitle = uilabel(app.UIFigure);
            app.HealthTitle.FontName = 'Microsoft YaHei';
            app.HealthTitle.FontSize = 13;
            app.HealthTitle.FontWeight = 'bold';
            app.HealthTitle.FontColor = [0.43 0.96 0.57];
            app.HealthTitle.Visible = 'off';
            app.HealthTitle.Position = [59 56 86 18];
            app.HealthTitle.Text = '生命值';

            % Create HealthTrack
            app.HealthTrack = uilabel(app.UIFigure);
            app.HealthTrack.BackgroundColor = [0.117647058823529 0.188235294117647 0.247058823529412];
            app.HealthTrack.Visible = 'off';
            app.HealthTrack.Position = [25 25 120 4];
            app.HealthTrack.Text = '';

            % Create HealthValue
            app.HealthValue = uilabel(app.UIFigure);
            app.HealthValue.FontName = 'Consolas';
            app.HealthValue.FontSize = 26;
            app.HealthValue.FontWeight = 'bold';
            app.HealthValue.FontColor = [0.43 0.96 0.57];
            app.HealthValue.Visible = 'off';
            app.HealthValue.Position = [59 30 86 27];
            app.HealthValue.Text = '100';

            % Create HitStatus
            app.HitStatus = uilabel(app.UIFigure);
            app.HitStatus.HorizontalAlignment = 'center';
            app.HitStatus.FontSize = 16;
            app.HitStatus.FontWeight = 'bold';
            app.HitStatus.FontColor = [1 0.85 0.55];
            app.HitStatus.Visible = 'off';
            app.HitStatus.Position = [370 242 300 28];
            app.HitStatus.Text = '';

            % Create InventoryDemoPanel
            app.InventoryDemoPanel = uipanel(app.UIFigure);
            app.InventoryDemoPanel.AutoResizeChildren = 'off';
            app.InventoryDemoPanel.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.InventoryDemoPanel.Visible = 'off';
            app.InventoryDemoPanel.BackgroundColor = [0.0823529411764706 0.137254901960784 0.188235294117647];
            app.InventoryDemoPanel.Position = [20 17 1000 610];

            % Create DemoLootAction1
            app.DemoLootAction1 = uibutton(app.InventoryDemoPanel, 'push');
            app.DemoLootAction1.BackgroundColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.DemoLootAction1.FontName = 'Microsoft YaHei';
            app.DemoLootAction1.FontWeight = 'bold';
            app.DemoLootAction1.FontColor = [0.0823529411764706 0.137254901960784 0.188235294117647];
            app.DemoLootAction1.Position = [232 78 135 34];
            app.DemoLootAction1.Text = '快速转移 [F]';

            % Create DemoLootAction2
            app.DemoLootAction2 = uibutton(app.InventoryDemoPanel, 'push');
            app.DemoLootAction2.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.DemoLootAction2.FontName = 'Microsoft YaHei';
            app.DemoLootAction2.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.DemoLootAction2.Position = [377 78 135 34];
            app.DemoLootAction2.Text = '旋转 [R]';

            % Create DemoLootAction3
            app.DemoLootAction3 = uibutton(app.InventoryDemoPanel, 'push');
            app.DemoLootAction3.BackgroundColor = [0.117647058823529 0.337254901960784 0.341176470588235];
            app.DemoLootAction3.FontName = 'Microsoft YaHei';
            app.DemoLootAction3.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.DemoLootAction3.Position = [522 78 135 34];
            app.DemoLootAction3.Text = '全部收取';

            % Create DemoLootAction4
            app.DemoLootAction4 = uibutton(app.InventoryDemoPanel, 'push');
            app.DemoLootAction4.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.DemoLootAction4.FontName = 'Microsoft YaHei';
            app.DemoLootAction4.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.DemoLootAction4.Position = [667 78 135 34];
            app.DemoLootAction4.Text = '使用';

            % Create DemoLootAction5
            app.DemoLootAction5 = uibutton(app.InventoryDemoPanel, 'push');
            app.DemoLootAction5.BackgroundColor = [0.286274509803922 0.184313725490196 0.207843137254902];
            app.DemoLootAction5.FontName = 'Microsoft YaHei';
            app.DemoLootAction5.FontColor = [1 0.807843137254902 0.764705882352941];
            app.DemoLootAction5.Position = [812 78 135 34];
            app.DemoLootAction5.Text = '丢弃';

            % Create DemoLootBack
            app.DemoLootBack = uibutton(app.InventoryDemoPanel, 'push');
            app.DemoLootBack.BackgroundColor = [0.117647058823529 0.188235294117647 0.247058823529412];
            app.DemoLootBack.FontName = 'Microsoft YaHei';
            app.DemoLootBack.FontColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.DemoLootBack.Position = [22 78 188 34];
            app.DemoLootBack.Text = '返回商店 [Tab/Esc]';

            % Create DemoLootBagScroll
            app.DemoLootBagScroll = uipanel(app.InventoryDemoPanel);
            app.DemoLootBagScroll.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.DemoLootBagScroll.BorderType = 'none';
            app.DemoLootBagScroll.BackgroundColor = [0.0549019607843137 0.0980392156862745 0.137254901960784];
            app.DemoLootBagScroll.Scrollable = 'on';
            app.DemoLootBagScroll.Position = [232 280 324 221];

            % Create DemoLootBagAxes
            app.DemoLootBagAxes = uiaxes(app.DemoLootBagScroll);
            app.DemoLootBagAxes.DataAspectRatio = [1 1 1];
            app.DemoLootBagAxes.XLim = [0 6];
            app.DemoLootBagAxes.YLim = [0 4];
            app.DemoLootBagAxes.YDir = 'reverse';
            app.DemoLootBagAxes.XColor = [0.15 0.15 0.15];
            app.DemoLootBagAxes.YColor = [0.15 0.15 0.15];
            app.DemoLootBagAxes.Color = [0.045 0.055 0.06];
            app.DemoLootBagAxes.FontSize = 12;
            app.DemoLootBagAxes.Visible = 'off';
            app.DemoLootBagAxes.Position = [0 0 300 200];

            % Create DemoLootBagTitle
            app.DemoLootBagTitle = uilabel(app.InventoryDemoPanel);
            app.DemoLootBagTitle.FontWeight = 'bold';
            app.DemoLootBagTitle.FontColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.DemoLootBagTitle.Position = [232 510 325 24];
            app.DemoLootBagTitle.Text = '随身背包';

            % Create DemoLootCaseButton
            app.DemoLootCaseButton = uibutton(app.InventoryDemoPanel, 'push');
            app.DemoLootCaseButton.BackgroundColor = [0.117647058823529 0.337254901960784 0.341176470588235];
            app.DemoLootCaseButton.FontName = 'Microsoft YaHei';
            app.DemoLootCaseButton.FontWeight = 'bold';
            app.DemoLootCaseButton.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.DemoLootCaseButton.Enable = 'off';
            app.DemoLootCaseButton.Tooltip = '未装备安全箱。可在个人据点购买普通安全箱。';
            app.DemoLootCaseButton.Position = [463 510 93 24];
            app.DemoLootCaseButton.Text = '无安全箱';

            % Create DemoLootCaseHint
            app.DemoLootCaseHint = uilabel(app.InventoryDemoPanel);
            app.DemoLootCaseHint.WordWrap = 'on';
            app.DemoLootCaseHint.FontSize = 13;
            app.DemoLootCaseHint.FontColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.DemoLootCaseHint.Position = [618 438 305 54];
            app.DemoLootCaseHint.Text = '未装备安全箱。可在个人据点购买普通安全箱。';

            % Create DemoLootDetails
            app.DemoLootDetails = uilabel(app.InventoryDemoPanel);
            app.DemoLootDetails.WordWrap = 'on';
            app.DemoLootDetails.FontColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.DemoLootDetails.Position = [232 160 324 112];
            app.DemoLootDetails.Text = ['选择物品查看详情。' newline '1 / 2 / 4 / 6 格真实占位，旋转和拖放均检查边界与重叠。'];

            % Create DemoLootEquipment
            app.DemoLootEquipment = uilabel(app.InventoryDemoPanel);
            app.DemoLootEquipment.WordWrap = 'on';
            app.DemoLootEquipment.FontColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.DemoLootEquipment.Position = [22 132 190 122];
            app.DemoLootEquipment.Text = ['01  现金   $16000' newline '02  武器   AK-47' newline '03  护甲   0 / 100' newline '     生命   100 / 100'];

            % Create DemoLootEquipmentTitle
            app.DemoLootEquipmentTitle = uilabel(app.InventoryDemoPanel);
            app.DemoLootEquipmentTitle.FontWeight = 'bold';
            app.DemoLootEquipmentTitle.FontColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.DemoLootEquipmentTitle.Position = [22 510 190 22];
            app.DemoLootEquipmentTitle.Text = '行动装备';

            % Create DemoLootHeading
            app.DemoLootHeading = uilabel(app.InventoryDemoPanel);
            app.DemoLootHeading.FontName = 'Microsoft YaHei';
            app.DemoLootHeading.FontWeight = 'bold';
            app.DemoLootHeading.FontColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.DemoLootHeading.Visible = 'off';
            app.DemoLootHeading.Position = [22 576 700 18];
            app.DemoLootHeading.Text = 'FIELD EQUIPMENT  /  搜索与收纳';

            % Create DemoLootMessage
            app.DemoLootMessage = uilabel(app.InventoryDemoPanel);
            app.DemoLootMessage.WordWrap = 'on';
            app.DemoLootMessage.FontColor = [0.572549019607843 0.890196078431372 0.8];
            app.DemoLootMessage.Position = [22 18 934 44];
            app.DemoLootMessage.Text = '先搜索右侧样本容器，再拖入中间背包。F 快速转移，R 旋转。';

            % Create DemoLootPortrait
            app.DemoLootPortrait = uiimage(app.InventoryDemoPanel);
            app.DemoLootPortrait.Position = [22 260 188 242];

            % Create DemoLootSourceScroll
            app.DemoLootSourceScroll = uipanel(app.InventoryDemoPanel);
            app.DemoLootSourceScroll.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.DemoLootSourceScroll.BorderType = 'none';
            app.DemoLootSourceScroll.Visible = 'off';
            app.DemoLootSourceScroll.BackgroundColor = [0.0549019607843137 0.0980392156862745 0.137254901960784];
            app.DemoLootSourceScroll.Scrollable = 'on';
            app.DemoLootSourceScroll.Position = [618 165 338 336];

            % Create DemoLootSourceAxes
            app.DemoLootSourceAxes = uiaxes(app.DemoLootSourceScroll);
            app.DemoLootSourceAxes.DataAspectRatio = [1 1 1];
            app.DemoLootSourceAxes.XLim = [0 1];
            app.DemoLootSourceAxes.YLim = [0 1];
            app.DemoLootSourceAxes.YDir = 'reverse';
            app.DemoLootSourceAxes.XColor = [0.15 0.15 0.15];
            app.DemoLootSourceAxes.YColor = [0.15 0.15 0.15];
            app.DemoLootSourceAxes.Color = [0.045 0.055 0.06];
            app.DemoLootSourceAxes.PositionConstraint = 'innerposition';
            app.DemoLootSourceAxes.FontSize = 12;
            app.DemoLootSourceAxes.Visible = 'off';
            app.DemoLootSourceAxes.Position = [24.4133332968254 27.4533640416463 290.700000036508 287.979969291687];

            % Create DemoLootSourceTitle
            app.DemoLootSourceTitle = uilabel(app.InventoryDemoPanel);
            app.DemoLootSourceTitle.FontWeight = 'bold';
            app.DemoLootSourceTitle.FontColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.DemoLootSourceTitle.Position = [618 510 338 24];
            app.DemoLootSourceTitle.Text = '随身安全箱';

            % Create DemoLootStatus
            app.DemoLootStatus = uilabel(app.InventoryDemoPanel);
            app.DemoLootStatus.FontName = 'Consolas';
            app.DemoLootStatus.FontColor = [0.572549019607843 0.890196078431372 0.8];
            app.DemoLootStatus.Position = [232 124 724 28];
            app.DemoLootStatus.Text = '负重 0.00 / 25 kg    占格 0 / 24    估值 $0';

            % Create DemoLootTitle
            app.DemoLootTitle = uilabel(app.InventoryDemoPanel);
            app.DemoLootTitle.FontSize = 23;
            app.DemoLootTitle.FontWeight = 'bold';
            app.DemoLootTitle.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.DemoLootTitle.Position = [22 540 850 32];
            app.DemoLootTitle.Text = '随身装备与物资整理';

            % Create InventoryDemoSearch
            app.InventoryDemoSearch = uibutton(app.InventoryDemoPanel, 'push');
            app.InventoryDemoSearch.BackgroundColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.InventoryDemoSearch.FontName = 'Microsoft YaHei';
            app.InventoryDemoSearch.FontWeight = 'bold';
            app.InventoryDemoSearch.FontColor = [0.0823529411764706 0.137254901960784 0.188235294117647];
            app.InventoryDemoSearch.Position = [773 541 181 32];
            app.InventoryDemoSearch.Text = '搜索样本容器';

            % Create InventoryDemoTitle
            app.InventoryDemoTitle = uilabel(app.InventoryDemoPanel);
            app.InventoryDemoTitle.FontWeight = 'bold';
            app.InventoryDemoTitle.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.InventoryDemoTitle.Position = [22 574 165 23];
            app.InventoryDemoTitle.Text = '背包实验';

            % Create KillBadgeImage
            app.KillBadgeImage = uiimage(app.UIFigure);
            app.KillBadgeImage.Visible = 'off';
            app.KillBadgeImage.Position = [442 76 156 188];

            % Create KillBannerLabel
            app.KillBannerLabel = uilabel(app.UIFigure);
            app.KillBannerLabel.HorizontalAlignment = 'center';
            app.KillBannerLabel.FontName = 'Microsoft YaHei';
            app.KillBannerLabel.FontSize = 29;
            app.KillBannerLabel.FontWeight = 'bold';
            app.KillBannerLabel.FontColor = [0.64 1 0.83];
            app.KillBannerLabel.Visible = 'off';
            app.KillBannerLabel.Position = [340 40 360 42];
            app.KillBannerLabel.Text = '';

            % Create MedicalLockPanel
            app.MedicalLockPanel = uipanel(app.UIFigure);
            app.MedicalLockPanel.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.MedicalLockPanel.BorderType = 'none';
            app.MedicalLockPanel.Visible = 'off';
            app.MedicalLockPanel.BackgroundColor = [0.0823529411764706 0.137254901960784 0.188235294117647];
            app.MedicalLockPanel.Position = [1 1 1040 644];

            % Create MedicalLockLayout
            app.MedicalLockLayout = uigridlayout(app.MedicalLockPanel);
            app.MedicalLockLayout.ColumnWidth = {'1x', '3x', '1x'};
            app.MedicalLockLayout.RowHeight = {48, 30, '1x', 42};
            app.MedicalLockLayout.Padding = [24 16 24 16];
            app.MedicalLockLayout.BackgroundColor = [0.0823529411764706 0.137254901960784 0.188235294117647];

            % Create MedicalLockAxes
            app.MedicalLockAxes = uiaxes(app.MedicalLockLayout);
            app.MedicalLockAxes.DataAspectRatio = [1 1 1];
            app.MedicalLockAxes.XLim = [0 1];
            app.MedicalLockAxes.YLim = [0 1];
            app.MedicalLockAxes.XColor = [0.15 0.15 0.15];
            app.MedicalLockAxes.YColor = [0.15 0.15 0.15];
            app.MedicalLockAxes.Color = [0.06 0.087 0.1];
            app.MedicalLockAxes.FontSize = 12;
            app.MedicalLockAxes.Layout.Row = 3;
            app.MedicalLockAxes.Layout.Column = 2;
            app.MedicalLockAxes.Visible = 'off';

            % Create MedicalLockTitle
            app.MedicalLockTitle = uilabel(app.MedicalLockLayout);
            app.MedicalLockTitle.HorizontalAlignment = 'center';
            app.MedicalLockTitle.FontSize = 27;
            app.MedicalLockTitle.FontWeight = 'bold';
            app.MedicalLockTitle.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.MedicalLockTitle.Layout.Row = 1;
            app.MedicalLockTitle.Layout.Column = 2;
            app.MedicalLockTitle.Text = '急救箱';

            % Create MedicalLockMessage
            app.MedicalLockMessage = uilabel(app.MedicalLockLayout);
            app.MedicalLockMessage.HorizontalAlignment = 'center';
            app.MedicalLockMessage.FontSize = 15;
            app.MedicalLockMessage.FontColor = [0.572549019607843 0.890196078431372 0.8];
            app.MedicalLockMessage.Layout.Row = 2;
            app.MedicalLockMessage.Layout.Column = 2;
            app.MedicalLockMessage.Text = '按住黄色拉头，沿着弧线拖动到底。';

            % Create MedicalLockCancel
            app.MedicalLockCancel = uibutton(app.MedicalLockLayout, 'push');
            app.MedicalLockCancel.BackgroundColor = [0.286274509803922 0.184313725490196 0.207843137254902];
            app.MedicalLockCancel.FontName = 'Microsoft YaHei';
            app.MedicalLockCancel.FontColor = [1 0.807843137254902 0.764705882352941];
            app.MedicalLockCancel.Layout.Row = 4;
            app.MedicalLockCancel.Layout.Column = 2;
            app.MedicalLockCancel.Text = '取消 [Esc]';

            % Create MinimapPanel
            app.MinimapPanel = uipanel(app.UIFigure);
            app.MinimapPanel.AutoResizeChildren = 'off';
            app.MinimapPanel.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.MinimapPanel.ForegroundColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.MinimapPanel.Title = 'FIELD MAP';
            app.MinimapPanel.Visible = 'off';
            app.MinimapPanel.BackgroundColor = [0.0549019607843137 0.0980392156862745 0.137254901960784];
            app.MinimapPanel.FontName = 'Consolas';
            app.MinimapPanel.FontSize = 11;
            app.MinimapPanel.Position = [12 282 340 350];

            % Create MapAxes
            app.MapAxes = uiaxes(app.MinimapPanel);
            app.MapAxes.Color = [0.04 0.07 0.09];
            app.MapAxes.Position = [-5 -5 10.775 10.815];

            % Create RaidHubPanel
            app.RaidHubPanel = uipanel(app.UIFigure);
            app.RaidHubPanel.AutoResizeChildren = 'off';
            app.RaidHubPanel.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.RaidHubPanel.BorderType = 'none';
            app.RaidHubPanel.Visible = 'off';
            app.RaidHubPanel.BackgroundColor = [0.0549019607843137 0.0980392156862745 0.137254901960784];
            app.RaidHubPanel.Position = [1 1 1040 644];

            % Create RaidHubBody
            app.RaidHubBody = uipanel(app.RaidHubPanel);
            app.RaidHubBody.AutoResizeChildren = 'off';
            app.RaidHubBody.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.RaidHubBody.BorderType = 'none';
            app.RaidHubBody.BackgroundColor = [0.0823529411764706 0.137254901960784 0.188235294117647];
            app.RaidHubBody.Position = [51 35 940 575];

            % Create RaidHubBagAxes
            app.RaidHubBagAxes = uiaxes(app.RaidHubBody);
            app.RaidHubBagAxes.DataAspectRatio = [1 1 1];
            app.RaidHubBagAxes.XLim = [0 3];
            app.RaidHubBagAxes.YLim = [0 3];
            app.RaidHubBagAxes.YDir = 'reverse';
            app.RaidHubBagAxes.XColor = [0.15 0.15 0.15];
            app.RaidHubBagAxes.YColor = [0.15 0.15 0.15];
            app.RaidHubBagAxes.Color = 'none';
            app.RaidHubBagAxes.PositionConstraint = 'innerposition';
            app.RaidHubBagAxes.FontSize = 12;
            app.RaidHubBagAxes.Visible = 'off';
            app.RaidHubBagAxes.Position = [177.066666854918 317.033329153061 112.933333145082 126.300004180272];

            % Create RaidHubCaseAxes
            app.RaidHubCaseAxes = uiaxes(app.RaidHubBody);
            app.RaidHubCaseAxes.DataAspectRatio = [1 1 1];
            app.RaidHubCaseAxes.XLim = [0 1];
            app.RaidHubCaseAxes.YLim = [0 1];
            app.RaidHubCaseAxes.YDir = 'reverse';
            app.RaidHubCaseAxes.XColor = [0.15 0.15 0.15];
            app.RaidHubCaseAxes.YColor = [0.15 0.15 0.15];
            app.RaidHubCaseAxes.Color = 'none';
            app.RaidHubCaseAxes.PositionConstraint = 'innerposition';
            app.RaidHubCaseAxes.FontSize = 12;
            app.RaidHubCaseAxes.Visible = 'off';
            app.RaidHubCaseAxes.Position = [280.266666797797 419.533329709371 61.9333332022031 61.6333369572957];

            % Create RaidHubCollectionAxes
            app.RaidHubCollectionAxes = uiaxes(app.RaidHubBody);
            app.RaidHubCollectionAxes.DataAspectRatio = [1 1 1];
            app.RaidHubCollectionAxes.XLim = [0 6];
            app.RaidHubCollectionAxes.YLim = [0 8];
            app.RaidHubCollectionAxes.YDir = 'reverse';
            app.RaidHubCollectionAxes.XColor = [0.15 0.15 0.15];
            app.RaidHubCollectionAxes.YColor = [0.15 0.15 0.15];
            app.RaidHubCollectionAxes.Color = 'none';
            app.RaidHubCollectionAxes.PositionConstraint = 'innerposition';
            app.RaidHubCollectionAxes.FontSize = 12;
            app.RaidHubCollectionAxes.Visible = 'off';
            app.RaidHubCollectionAxes.Position = [451.066666626434 95.5333406766256 259.100000040233 357.133325990041];

            % Create RaidHubShopAxes
            app.RaidHubShopAxes = uiaxes(app.RaidHubBody);
            app.RaidHubShopAxes.DataAspectRatio = [1 1 1];
            app.RaidHubShopAxes.XLim = [0 6];
            app.RaidHubShopAxes.YLim = [0 6];
            app.RaidHubShopAxes.YDir = 'reverse';
            app.RaidHubShopAxes.XColor = [0.15 0.15 0.15];
            app.RaidHubShopAxes.YColor = [0.15 0.15 0.15];
            app.RaidHubShopAxes.Color = 'none';
            app.RaidHubShopAxes.PositionConstraint = 'innerposition';
            app.RaidHubShopAxes.FontSize = 12;
            app.RaidHubShopAxes.Visible = 'off';
            app.RaidHubShopAxes.Position = [451.066666353246 99.0333270072936 184.933333646754 197.633339659373];

            % Create RaidHubWarehouseAxes
            app.RaidHubWarehouseAxes = uiaxes(app.RaidHubBody);
            app.RaidHubWarehouseAxes.DataAspectRatio = [1 1 1];
            app.RaidHubWarehouseAxes.XLim = [0 8];
            app.RaidHubWarehouseAxes.YLim = [0 6];
            app.RaidHubWarehouseAxes.YDir = 'reverse';
            app.RaidHubWarehouseAxes.XColor = [0.15 0.15 0.15];
            app.RaidHubWarehouseAxes.YColor = [0.15 0.15 0.15];
            app.RaidHubWarehouseAxes.Color = 'none';
            app.RaidHubWarehouseAxes.PositionConstraint = 'innerposition';
            app.RaidHubWarehouseAxes.FontSize = 12;
            app.RaidHubWarehouseAxes.Visible = 'off';
            app.RaidHubWarehouseAxes.Position = [451.066667152631 131.15834329923 393.099999514036 312.174990034103];

            % Create RaidHubAction
            app.RaidHubAction = uibutton(app.RaidHubBody, 'push');
            app.RaidHubAction.BackgroundColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.RaidHubAction.FontName = 'Microsoft YaHei';
            app.RaidHubAction.FontWeight = 'bold';
            app.RaidHubAction.FontColor = [0.0823529411764706 0.137254901960784 0.188235294117647];
            app.RaidHubAction.Position = [760 14 154 35];
            app.RaidHubAction.Text = '进入战局';

            % Create RaidHubArmorMenu
            app.RaidHubArmorMenu = uidropdown(app.RaidHubBody);
            app.RaidHubArmorMenu.Items = {'购置护甲', 'I  $650', 'II  $2500', 'III  $7500'};
            app.RaidHubArmorMenu.ItemsData = [0 1 2 3];
            app.RaidHubArmorMenu.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.RaidHubArmorMenu.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.RaidHubArmorMenu.Position = [20 444 135 30];
            app.RaidHubArmorMenu.Value = 0;

            % Create RaidHubBack
            app.RaidHubBack = uibutton(app.RaidHubBody, 'push');
            app.RaidHubBack.BackgroundColor = [0.117647058823529 0.188235294117647 0.247058823529412];
            app.RaidHubBack.FontName = 'Microsoft YaHei';
            app.RaidHubBack.FontColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.RaidHubBack.Position = [20 14 110 35];
            app.RaidHubBack.Text = '主菜单';

            % Create RaidHubBagButton
            app.RaidHubBagButton = uibutton(app.RaidHubBody, 'push');
            app.RaidHubBagButton.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.RaidHubBagButton.FontName = 'Microsoft YaHei';
            app.RaidHubBagButton.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.RaidHubBagButton.Enable = 'off';
            app.RaidHubBagButton.Position = [247 482 90 32];
            app.RaidHubBagButton.Text = '已装备';

            % Create RaidHubBagMenu
            app.RaidHubBagMenu = uidropdown(app.RaidHubBody);
            app.RaidHubBagMenu.Items = {'免费背包 3×3 · 已拥有', '中型登山包 4×4  $1000', '大型登山包 1×4 + 7×4  $10000', '野战登山包 5×10  $50000'};
            app.RaidHubBagMenu.ItemsData = [0 1 2 3];
            app.RaidHubBagMenu.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.RaidHubBagMenu.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.RaidHubBagMenu.Position = [20 482 213 32];
            app.RaidHubBagMenu.Value = 0;

            % Create RaidHubBuyPage
            app.RaidHubBuyPage = uibutton(app.RaidHubBody, 'push');
            app.RaidHubBuyPage.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.RaidHubBuyPage.FontName = 'Microsoft YaHei';
            app.RaidHubBuyPage.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.RaidHubBuyPage.Position = [601 441 100 26];
            app.RaidHubBuyPage.Text = '+ 页  $8000';

            % Create RaidHubCarryButton
            app.RaidHubCarryButton = uibutton(app.RaidHubBody, 'push');
            app.RaidHubCarryButton.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.RaidHubCarryButton.FontName = 'Microsoft YaHei';
            app.RaidHubCarryButton.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.RaidHubCarryButton.Enable = 'off';
            app.RaidHubCarryButton.Position = [20 406 135 28];
            app.RaidHubCarryButton.Text = '上局物资';

            % Create RaidHubCaseButton
            app.RaidHubCaseButton = uibutton(app.RaidHubBody, 'push');
            app.RaidHubCaseButton.BackgroundColor = [0.117647058823529 0.337254901960784 0.341176470588235];
            app.RaidHubCaseButton.FontName = 'Microsoft YaHei';
            app.RaidHubCaseButton.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.RaidHubCaseButton.Tooltip = '无安全箱 → 普通安全箱 1×2';
            app.RaidHubCaseButton.Position = [20 88 180 30];
            app.RaidHubCaseButton.Text = '购买安全箱 $1000';

            % Create RaidHubCaseTitle
            app.RaidHubCaseTitle = uilabel(app.RaidHubBody);
            app.RaidHubCaseTitle.FontWeight = 'bold';
            app.RaidHubCaseTitle.FontColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.RaidHubCaseTitle.Position = [20 118 180 24];
            app.RaidHubCaseTitle.Text = '无安全箱';

            % Create RaidHubCollection
            app.RaidHubCollection = uibutton(app.RaidHubBody, 'push');
            app.RaidHubCollection.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.RaidHubCollection.FontName = 'Microsoft YaHei';
            app.RaidHubCollection.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.RaidHubCollection.Position = [631 482 86 32];
            app.RaidHubCollection.Text = '陈列架';

            % Create RaidHubContact
            app.RaidHubContact = uibutton(app.RaidHubBody, 'push');
            app.RaidHubContact.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.RaidHubContact.FontName = 'Microsoft YaHei';
            app.RaidHubContact.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.RaidHubContact.Position = [541 482 86 32];
            app.RaidHubContact.Text = '联络人';

            % Create RaidHubHead
            app.RaidHubHead = uilabel(app.RaidHubBody);
            app.RaidHubHead.FontSize = 26;
            app.RaidHubHead.FontWeight = 'bold';
            app.RaidHubHead.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.RaidHubHead.Position = [20 524 280 40];
            app.RaidHubHead.Text = '个人据点';

            % Create RaidHubMode
            app.RaidHubMode = uidropdown(app.RaidHubBody);
            app.RaidHubMode.Items = {'普通模式', '封锁区模式', '强化封锁区模式'};
            app.RaidHubMode.ItemsData = [1 2 3];
            app.RaidHubMode.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.RaidHubMode.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.RaidHubMode.Position = [582 14 167 35];
            app.RaidHubMode.Value = 1;

            % Create RaidHubNext
            app.RaidHubNext = uibutton(app.RaidHubBody, 'push');
            app.RaidHubNext.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.RaidHubNext.FontName = 'Microsoft YaHei';
            app.RaidHubNext.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.RaidHubNext.Position = [569 441 28 26];
            app.RaidHubNext.Text = '>';

            % Create RaidHubPortrait
            app.RaidHubPortrait = uiimage(app.RaidHubBody);
            app.RaidHubPortrait.Position = [20 148 119 240];

            % Create RaidHubPrev
            app.RaidHubPrev = uibutton(app.RaidHubBody, 'push');
            app.RaidHubPrev.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.RaidHubPrev.FontName = 'Microsoft YaHei';
            app.RaidHubPrev.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.RaidHubPrev.Position = [538 441 28 26];
            app.RaidHubPrev.Text = '<';

            % Create RaidHubSellZone
            app.RaidHubSellZone = uilabel(app.RaidHubBody);
            app.RaidHubSellZone.BackgroundColor = [0.19 0.27 0.25];
            app.RaidHubSellZone.HorizontalAlignment = 'center';
            app.RaidHubSellZone.FontSize = 16;
            app.RaidHubSellZone.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.RaidHubSellZone.Visible = 'off';
            app.RaidHubSellZone.Position = [451 72 463 32];
            app.RaidHubSellZone.Text = '拖到这里出售';

            % Create RaidHubStashPage
            app.RaidHubStashPage = uilabel(app.RaidHubBody);
            app.RaidHubStashPage.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.RaidHubStashPage.Position = [451 441 84 26];
            app.RaidHubStashPage.Text = '仓库 1/1';

            % Create RaidHubState
            app.RaidHubState = uilabel(app.RaidHubBody);
            app.RaidHubState.FontColor = [0.572549019607843 0.890196078431372 0.8];
            app.RaidHubState.Position = [20 55 888 27];
            app.RaidHubState.Text = '首次整备补贴 $1000';

            % Create RaidHubWallet
            app.RaidHubWallet = uilabel(app.RaidHubBody);
            app.RaidHubWallet.HorizontalAlignment = 'right';
            app.RaidHubWallet.FontSize = 18;
            app.RaidHubWallet.FontWeight = 'bold';
            app.RaidHubWallet.FontColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.RaidHubWallet.Position = [720 524 194 40];
            app.RaidHubWallet.Text = '$1000';

            % Create RaidHubWarehouse
            app.RaidHubWarehouse = uibutton(app.RaidHubBody, 'push');
            app.RaidHubWarehouse.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.RaidHubWarehouse.FontName = 'Microsoft YaHei';
            app.RaidHubWarehouse.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.RaidHubWarehouse.Position = [451 482 86 32];
            app.RaidHubWarehouse.Text = '仓库';

            % Create RaidLootHint
            app.RaidLootHint = uilabel(app.UIFigure);
            app.RaidLootHint.BackgroundColor = [0.0823529411764706 0.137254901960784 0.188235294117647];
            app.RaidLootHint.HorizontalAlignment = 'center';
            app.RaidLootHint.FontSize = 16;
            app.RaidLootHint.FontWeight = 'bold';
            app.RaidLootHint.FontColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.RaidLootHint.Visible = 'off';
            app.RaidLootHint.Position = [240 362 560 30];

            % Create RaidLootPanel
            app.RaidLootPanel = uipanel(app.UIFigure);
            app.RaidLootPanel.AutoResizeChildren = 'off';
            app.RaidLootPanel.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.RaidLootPanel.Visible = 'off';
            app.RaidLootPanel.BackgroundColor = [0.0823529411764706 0.137254901960784 0.188235294117647];
            app.RaidLootPanel.Position = [20 17 1000 610];

            % Create RaidLootAction1
            app.RaidLootAction1 = uibutton(app.RaidLootPanel, 'push');
            app.RaidLootAction1.BackgroundColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.RaidLootAction1.FontName = 'Microsoft YaHei';
            app.RaidLootAction1.FontWeight = 'bold';
            app.RaidLootAction1.FontColor = [0.0823529411764706 0.137254901960784 0.188235294117647];
            app.RaidLootAction1.Position = [232 78 135 34];
            app.RaidLootAction1.Text = '快速转移 [F]';

            % Create RaidLootAction2
            app.RaidLootAction2 = uibutton(app.RaidLootPanel, 'push');
            app.RaidLootAction2.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.RaidLootAction2.FontName = 'Microsoft YaHei';
            app.RaidLootAction2.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.RaidLootAction2.Position = [377 78 135 34];
            app.RaidLootAction2.Text = '旋转 [R]';

            % Create RaidLootAction3
            app.RaidLootAction3 = uibutton(app.RaidLootPanel, 'push');
            app.RaidLootAction3.BackgroundColor = [0.117647058823529 0.337254901960784 0.341176470588235];
            app.RaidLootAction3.FontName = 'Microsoft YaHei';
            app.RaidLootAction3.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.RaidLootAction3.Position = [522 78 135 34];
            app.RaidLootAction3.Text = '全部收取';

            % Create RaidLootAction4
            app.RaidLootAction4 = uibutton(app.RaidLootPanel, 'push');
            app.RaidLootAction4.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.RaidLootAction4.FontName = 'Microsoft YaHei';
            app.RaidLootAction4.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.RaidLootAction4.Position = [667 78 135 34];
            app.RaidLootAction4.Text = '使用';

            % Create RaidLootAction5
            app.RaidLootAction5 = uibutton(app.RaidLootPanel, 'push');
            app.RaidLootAction5.BackgroundColor = [0.286274509803922 0.184313725490196 0.207843137254902];
            app.RaidLootAction5.FontName = 'Microsoft YaHei';
            app.RaidLootAction5.FontColor = [1 0.807843137254902 0.764705882352941];
            app.RaidLootAction5.Position = [812 78 135 34];
            app.RaidLootAction5.Text = '丢弃';

            % Create RaidLootBack
            app.RaidLootBack = uibutton(app.RaidLootPanel, 'push');
            app.RaidLootBack.BackgroundColor = [0.117647058823529 0.188235294117647 0.247058823529412];
            app.RaidLootBack.FontName = 'Microsoft YaHei';
            app.RaidLootBack.FontColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.RaidLootBack.Position = [22 78 188 34];
            app.RaidLootBack.Text = '返回行动 [Tab/Esc]';

            % Create RaidLootBagScroll
            app.RaidLootBagScroll = uipanel(app.RaidLootPanel);
            app.RaidLootBagScroll.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.RaidLootBagScroll.BorderType = 'none';
            app.RaidLootBagScroll.BackgroundColor = [0.0549019607843137 0.0980392156862745 0.137254901960784];
            app.RaidLootBagScroll.Scrollable = 'on';
            app.RaidLootBagScroll.Position = [232 280 324 221];

            % Create RaidLootBagAxes
            app.RaidLootBagAxes = uiaxes(app.RaidLootBagScroll);
            app.RaidLootBagAxes.DataAspectRatio = [1 1 1];
            app.RaidLootBagAxes.XLim = [0 1];
            app.RaidLootBagAxes.YLim = [0 1];
            app.RaidLootBagAxes.YDir = 'reverse';
            app.RaidLootBagAxes.XColor = [0.15 0.15 0.15];
            app.RaidLootBagAxes.YColor = [0.15 0.15 0.15];
            app.RaidLootBagAxes.Color = [0.045 0.055 0.06];
            app.RaidLootBagAxes.PositionConstraint = 'innerposition';
            app.RaidLootBagAxes.FontSize = 12;
            app.RaidLootBagAxes.Visible = 'off';
            app.RaidLootBagAxes.Position = [54.64 6.74666304270426 240.633333333333 205.986670290629];

            % Create RaidLootBagTitle
            app.RaidLootBagTitle = uilabel(app.RaidLootPanel);
            app.RaidLootBagTitle.FontWeight = 'bold';
            app.RaidLootBagTitle.FontColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.RaidLootBagTitle.Position = [232 510 325 24];
            app.RaidLootBagTitle.Text = '随身背包';

            % Create RaidLootCaseButton
            app.RaidLootCaseButton = uibutton(app.RaidLootPanel, 'push');
            app.RaidLootCaseButton.BackgroundColor = [0.117647058823529 0.337254901960784 0.341176470588235];
            app.RaidLootCaseButton.FontName = 'Microsoft YaHei';
            app.RaidLootCaseButton.FontWeight = 'bold';
            app.RaidLootCaseButton.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.RaidLootCaseButton.Position = [463 510 93 24];
            app.RaidLootCaseButton.Text = '安全箱';

            % Create RaidLootCaseHint
            app.RaidLootCaseHint = uilabel(app.RaidLootPanel);
            app.RaidLootCaseHint.WordWrap = 'on';
            app.RaidLootCaseHint.FontSize = 13;
            app.RaidLootCaseHint.FontColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.RaidLootCaseHint.Visible = 'off';
            app.RaidLootCaseHint.Position = [618 438 305 54];
            app.RaidLootCaseHint.Text = '未装备安全箱。可在个人据点购买普通安全箱。';

            % Create RaidLootDetails
            app.RaidLootDetails = uilabel(app.RaidLootPanel);
            app.RaidLootDetails.WordWrap = 'on';
            app.RaidLootDetails.FontColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.RaidLootDetails.Position = [232 160 324 112];

            % Create RaidLootEquipment
            app.RaidLootEquipment = uilabel(app.RaidLootPanel);
            app.RaidLootEquipment.WordWrap = 'on';
            app.RaidLootEquipment.FontColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.RaidLootEquipment.Position = [22 132 190 122];

            % Create RaidLootEquipmentTitle
            app.RaidLootEquipmentTitle = uilabel(app.RaidLootPanel);
            app.RaidLootEquipmentTitle.FontWeight = 'bold';
            app.RaidLootEquipmentTitle.FontColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.RaidLootEquipmentTitle.Position = [22 510 190 22];
            app.RaidLootEquipmentTitle.Text = '行动装备';

            % Create RaidLootHeading
            app.RaidLootHeading = uilabel(app.RaidLootPanel);
            app.RaidLootHeading.FontName = 'Microsoft YaHei';
            app.RaidLootHeading.FontWeight = 'bold';
            app.RaidLootHeading.FontColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.RaidLootHeading.Position = [22 576 700 18];
            app.RaidLootHeading.Text = '搜索与收纳';

            % Create RaidLootMessage
            app.RaidLootMessage = uilabel(app.RaidLootPanel);
            app.RaidLootMessage.WordWrap = 'on';
            app.RaidLootMessage.FontColor = [0.572549019607843 0.890196078431372 0.8];
            app.RaidLootMessage.Position = [22 18 934 44];
            app.RaidLootMessage.Text = '拖动放置 · R 旋转 · F 或双击快速转移 · 绿色可放 / 红色受阻';

            % Create RaidLootPortrait
            app.RaidLootPortrait = uiimage(app.RaidLootPanel);
            app.RaidLootPortrait.Position = [22 260 188 242];

            % Create RaidLootSourceScroll
            app.RaidLootSourceScroll = uipanel(app.RaidLootPanel);
            app.RaidLootSourceScroll.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.RaidLootSourceScroll.BorderType = 'none';
            app.RaidLootSourceScroll.BackgroundColor = [0.0549019607843137 0.0980392156862745 0.137254901960784];
            app.RaidLootSourceScroll.Scrollable = 'on';
            app.RaidLootSourceScroll.Position = [618 165 338 336];

            % Create RaidLootSourceAxes
            app.RaidLootSourceAxes = uiaxes(app.RaidLootSourceScroll);
            app.RaidLootSourceAxes.DataAspectRatio = [1 1 1];
            app.RaidLootSourceAxes.XLim = [0 1];
            app.RaidLootSourceAxes.YLim = [0 1];
            app.RaidLootSourceAxes.YDir = 'reverse';
            app.RaidLootSourceAxes.XColor = [0.15 0.15 0.15];
            app.RaidLootSourceAxes.YColor = [0.15 0.15 0.15];
            app.RaidLootSourceAxes.Color = [0.045 0.055 0.06];
            app.RaidLootSourceAxes.PositionConstraint = 'innerposition';
            app.RaidLootSourceAxes.FontSize = 12;
            app.RaidLootSourceAxes.Visible = 'off';
            app.RaidLootSourceAxes.Position = [24.4133332968254 27.4533640416463 290.700000036508 287.979969291687];

            % Create RaidLootSourceTitle
            app.RaidLootSourceTitle = uilabel(app.RaidLootPanel);
            app.RaidLootSourceTitle.FontWeight = 'bold';
            app.RaidLootSourceTitle.FontColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.RaidLootSourceTitle.Position = [618 510 338 24];

            % Create RaidLootStatus
            app.RaidLootStatus = uilabel(app.RaidLootPanel);
            app.RaidLootStatus.FontName = 'Consolas';
            app.RaidLootStatus.FontColor = [0.572549019607843 0.890196078431372 0.8];
            app.RaidLootStatus.Position = [232 124 724 28];

            % Create RaidLootTitle
            app.RaidLootTitle = uilabel(app.RaidLootPanel);
            app.RaidLootTitle.FontSize = 23;
            app.RaidLootTitle.FontWeight = 'bold';
            app.RaidLootTitle.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.RaidLootTitle.Position = [22 540 850 32];

            % Create RangeMonitor
            app.RangeMonitor = uipanel(app.UIFigure);
            app.RangeMonitor.AutoResizeChildren = 'off';
            app.RangeMonitor.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.RangeMonitor.ForegroundColor = [0.725490196078431 0.811764705882353 0.870588235294118];
            app.RangeMonitor.Title = '落点监视器  ·  15 m';
            app.RangeMonitor.Visible = 'off';
            app.RangeMonitor.BackgroundColor = [0.0549019607843137 0.0980392156862745 0.137254901960784];
            app.RangeMonitor.Position = [836 398 190 201];

            % Create RangeMonitorAxes
            app.RangeMonitorAxes = uiaxes(app.RangeMonitor);
            app.RangeMonitorAxes.DataAspectRatio = [1 1 1];
            app.RangeMonitorAxes.XLim = [-0.78 0.78];
            app.RangeMonitorAxes.YLim = [-0.78 0.78];
            app.RangeMonitorAxes.XColor = [0.15 0.15 0.15];
            app.RangeMonitorAxes.YColor = [0.15 0.15 0.15];
            app.RangeMonitorAxes.Color = [0.12 0.16 0.16];
            app.RangeMonitorAxes.FontSize = 12;
            app.RangeMonitorAxes.HitTest = 'off';
            app.RangeMonitorAxes.PickableParts = 'none';
            app.RangeMonitorAxes.Visible = 'off';
            app.RangeMonitorAxes.Position = [10 10 170 163];

            % Create RespawnNotice
            app.RespawnNotice = uilabel(app.UIFigure);
            app.RespawnNotice.HorizontalAlignment = 'center';
            app.RespawnNotice.FontName = 'Microsoft YaHei';
            app.RespawnNotice.FontSize = 24;
            app.RespawnNotice.FontWeight = 'bold';
            app.RespawnNotice.FontColor = [1 0.83 0.6];
            app.RespawnNotice.Visible = 'off';
            app.RespawnNotice.Position = [280 377 480 46];
            app.RespawnNotice.Text = '';

            % Create SafeLockPanel
            app.SafeLockPanel = uipanel(app.UIFigure);
            app.SafeLockPanel.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.SafeLockPanel.BorderType = 'none';
            app.SafeLockPanel.Visible = 'off';
            app.SafeLockPanel.BackgroundColor = [0.0823529411764706 0.137254901960784 0.188235294117647];
            app.SafeLockPanel.Position = [1 1 1040 644];

            % Create SafeLockLayout
            app.SafeLockLayout = uigridlayout(app.SafeLockPanel);
            app.SafeLockLayout.ColumnWidth = {'1x', '3x', '1x'};
            app.SafeLockLayout.RowHeight = {48, 30, '1x', 42};
            app.SafeLockLayout.Padding = [24 16 24 16];
            app.SafeLockLayout.BackgroundColor = [0.0823529411764706 0.137254901960784 0.188235294117647];

            % Create SafeLockAxes
            app.SafeLockAxes = uiaxes(app.SafeLockLayout);
            app.SafeLockAxes.DataAspectRatio = [2.62 2.5 1];
            app.SafeLockAxes.XLim = [0.38 5.62];
            app.SafeLockAxes.YLim = [0.5 5.5];
            app.SafeLockAxes.XColor = [0.15 0.15 0.15];
            app.SafeLockAxes.YColor = [0.15 0.15 0.15];
            app.SafeLockAxes.Color = [0.06 0.087 0.1];
            app.SafeLockAxes.FontSize = 12;
            app.SafeLockAxes.Layout.Row = 3;
            app.SafeLockAxes.Layout.Column = 2;
            app.SafeLockAxes.Visible = 'off';

            % Create SafeLockTitle
            app.SafeLockTitle = uilabel(app.SafeLockLayout);
            app.SafeLockTitle.HorizontalAlignment = 'center';
            app.SafeLockTitle.FontSize = 27;
            app.SafeLockTitle.FontWeight = 'bold';
            app.SafeLockTitle.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.SafeLockTitle.Layout.Row = 1;
            app.SafeLockTitle.Layout.Column = 2;
            app.SafeLockTitle.Text = '保险箱';

            % Create SafeLockMessage
            app.SafeLockMessage = uilabel(app.SafeLockLayout);
            app.SafeLockMessage.HorizontalAlignment = 'center';
            app.SafeLockMessage.FontSize = 15;
            app.SafeLockMessage.FontColor = [0.572549019607843 0.890196078431372 0.8];
            app.SafeLockMessage.Layout.Row = 2;
            app.SafeLockMessage.Layout.Column = 2;
            app.SafeLockMessage.Text = '绿色字符进入中框时按空格。';

            % Create SafeLockCancel
            app.SafeLockCancel = uibutton(app.SafeLockLayout, 'push');
            app.SafeLockCancel.BackgroundColor = [0.286274509803922 0.184313725490196 0.207843137254902];
            app.SafeLockCancel.FontName = 'Microsoft YaHei';
            app.SafeLockCancel.FontColor = [1 0.807843137254902 0.764705882352941];
            app.SafeLockCancel.Layout.Row = 4;
            app.SafeLockCancel.Layout.Column = 2;
            app.SafeLockCancel.Text = '取消 [Esc]';

            % Create ShieldBar
            app.ShieldBar = uilabel(app.UIFigure);
            app.ShieldBar.BackgroundColor = [0.37 0.73 1];
            app.ShieldBar.Visible = 'off';
            app.ShieldBar.Position = [186 25 120 4];
            app.ShieldBar.Text = '';

            % Create ShieldIcon
            app.ShieldIcon = uilabel(app.UIFigure);
            app.ShieldIcon.FontName = 'Segoe UI Symbol';
            app.ShieldIcon.FontSize = 27;
            app.ShieldIcon.FontColor = [0.37 0.73 1];
            app.ShieldIcon.Visible = 'off';
            app.ShieldIcon.Position = [186 31 31 35];
            app.ShieldIcon.Text = '⛨';

            % Create ShieldTitle
            app.ShieldTitle = uilabel(app.UIFigure);
            app.ShieldTitle.FontName = 'Microsoft YaHei';
            app.ShieldTitle.FontSize = 13;
            app.ShieldTitle.FontWeight = 'bold';
            app.ShieldTitle.FontColor = [0.37 0.73 1];
            app.ShieldTitle.Visible = 'off';
            app.ShieldTitle.Position = [220 56 86 18];
            app.ShieldTitle.Text = '护盾值';

            % Create ShieldTrack
            app.ShieldTrack = uilabel(app.UIFigure);
            app.ShieldTrack.BackgroundColor = [0.117647058823529 0.188235294117647 0.247058823529412];
            app.ShieldTrack.Visible = 'off';
            app.ShieldTrack.Position = [186 25 120 4];
            app.ShieldTrack.Text = '';

            % Create ShieldValue
            app.ShieldValue = uilabel(app.UIFigure);
            app.ShieldValue.FontName = 'Consolas';
            app.ShieldValue.FontSize = 26;
            app.ShieldValue.FontWeight = 'bold';
            app.ShieldValue.FontColor = [0.37 0.73 1];
            app.ShieldValue.Visible = 'off';
            app.ShieldValue.Position = [220 30 86 27];
            app.ShieldValue.Text = '100';

            % Create SupplyLockPanel
            app.SupplyLockPanel = uipanel(app.UIFigure);
            app.SupplyLockPanel.BorderColor = [0.254901960784314 0.368627450980392 0.43921568627451];
            app.SupplyLockPanel.BorderType = 'none';
            app.SupplyLockPanel.Visible = 'off';
            app.SupplyLockPanel.BackgroundColor = [0.0823529411764706 0.137254901960784 0.188235294117647];
            app.SupplyLockPanel.Position = [1 1 1040 644];

            % Create SupplyLockLayout
            app.SupplyLockLayout = uigridlayout(app.SupplyLockPanel);
            app.SupplyLockLayout.ColumnWidth = {'1x', '3x', '1x'};
            app.SupplyLockLayout.RowHeight = {48, 30, '1x', 42};
            app.SupplyLockLayout.Padding = [24 16 24 16];
            app.SupplyLockLayout.BackgroundColor = [0.0823529411764706 0.137254901960784 0.188235294117647];

            % Create SupplyLockAxes
            app.SupplyLockAxes = uiaxes(app.SupplyLockLayout);
            app.SupplyLockAxes.DataAspectRatio = [1 1 2];
            app.SupplyLockAxes.XLim = [0 1];
            app.SupplyLockAxes.YLim = [0 1];
            app.SupplyLockAxes.XColor = [0.15 0.15 0.15];
            app.SupplyLockAxes.YColor = [0.15 0.15 0.15];
            app.SupplyLockAxes.Color = [0.06 0.087 0.1];
            app.SupplyLockAxes.FontSize = 12;
            app.SupplyLockAxes.Layout.Row = 3;
            app.SupplyLockAxes.Layout.Column = 2;
            app.SupplyLockAxes.Visible = 'off';

            % Create SupplyLockTitle
            app.SupplyLockTitle = uilabel(app.SupplyLockLayout);
            app.SupplyLockTitle.HorizontalAlignment = 'center';
            app.SupplyLockTitle.FontSize = 27;
            app.SupplyLockTitle.FontWeight = 'bold';
            app.SupplyLockTitle.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.SupplyLockTitle.Layout.Row = 1;
            app.SupplyLockTitle.Layout.Column = 2;
            app.SupplyLockTitle.Text = '军需物资箱';

            % Create SupplyLockMessage
            app.SupplyLockMessage = uilabel(app.SupplyLockLayout);
            app.SupplyLockMessage.HorizontalAlignment = 'center';
            app.SupplyLockMessage.FontSize = 15;
            app.SupplyLockMessage.FontColor = [0.572549019607843 0.890196078431372 0.8];
            app.SupplyLockMessage.Layout.Row = 2;
            app.SupplyLockMessage.Layout.Column = 2;
            app.SupplyLockMessage.Text = '按屏幕提示的键。按错或等待时，进度会回落。';

            % Create SupplyLockCancel
            app.SupplyLockCancel = uibutton(app.SupplyLockLayout, 'push');
            app.SupplyLockCancel.BackgroundColor = [0.286274509803922 0.184313725490196 0.207843137254902];
            app.SupplyLockCancel.FontName = 'Microsoft YaHei';
            app.SupplyLockCancel.FontColor = [1 0.807843137254902 0.764705882352941];
            app.SupplyLockCancel.Layout.Row = 4;
            app.SupplyLockCancel.Layout.Column = 2;
            app.SupplyLockCancel.Text = '取消 [Esc]';

            % Create TrialResultsPanel
            app.TrialResultsPanel = uipanel(app.UIFigure);
            app.TrialResultsPanel.AutoResizeChildren = 'off';
            app.TrialResultsPanel.BorderType = 'none';
            app.TrialResultsPanel.Visible = 'off';
            app.TrialResultsPanel.BackgroundColor = [0.0823529411764706 0.137254901960784 0.188235294117647];
            app.TrialResultsPanel.Position = [260 146 520 352];

            % Create TrialReturnButton
            app.TrialReturnButton = uibutton(app.TrialResultsPanel, 'push');
            app.TrialReturnButton.BackgroundColor = [0.168627450980392 0.254901960784314 0.32156862745098];
            app.TrialReturnButton.FontSize = 14;
            app.TrialReturnButton.FontColor = [0.933333333333333 0.952941176470588 0.964705882352941];
            app.TrialReturnButton.Position = [276 20 220 40];
            app.TrialReturnButton.Text = '返回军械库';

            % Create ExportTrialButton
            app.ExportTrialButton = uibutton(app.TrialResultsPanel, 'push');
            app.ExportTrialButton.BackgroundColor = [0.949019607843137 0.756862745098039 0.443137254901961];
            app.ExportTrialButton.FontColor = [0.0823529411764706 0.137254901960784 0.188235294117647];
            app.ExportTrialButton.Enable = 'off';
            app.ExportTrialButton.Position = [24 20 220 40];
            app.ExportTrialButton.Text = '导出弹着点 CSV';

            % Create TrialSummaryInfo
            app.TrialSummaryInfo = uilabel(app.TrialResultsPanel);
            app.TrialSummaryInfo.WordWrap = 'on';
            app.TrialSummaryInfo.FontSize = 13;
            app.TrialSummaryInfo.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.TrialSummaryInfo.Position = [24 249 472 46];
            app.TrialSummaryInfo.Text = '在改装台运行一次 A/B 实验后查看。';

            % Create TrialSummaryTable
            app.TrialSummaryTable = uitable(app.TrialResultsPanel);
            app.TrialSummaryTable.ColumnName = {'指标（cm）'; 'A 原装'; 'B 当前草案'; '变化 B − A'};
            app.TrialSummaryTable.ColumnWidth = {140, 100, 100, 110};
            app.TrialSummaryTable.RowName = {};
            app.TrialSummaryTable.ColumnEditable = [false false false false];
            app.TrialSummaryTable.FontSize = 13;
            app.TrialSummaryTable.Position = [24 77 472 162];

            % Create TrialSummaryTitle
            app.TrialSummaryTitle = uilabel(app.TrialResultsPanel);
            app.TrialSummaryTitle.FontSize = 21;
            app.TrialSummaryTitle.FontWeight = 'bold';
            app.TrialSummaryTitle.FontColor = [0.937254901960784 0.96078431372549 0.972549019607843];
            app.TrialSummaryTitle.Position = [24 302 472 30];
            app.TrialSummaryTitle.Text = 'A/B 实验结果';

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = fps_v_0_41_0

            % Create UIFigure and components
            createComponents(app)

            % Register the app with App Designer
            registerApp(app, app.UIFigure)

            % Execute the startup function
            runStartupFcn(app, @startupFcn)

            if nargout == 0
                clear app
            end
        end

        % Code that executes before app deletion
        function delete(app)

            % Delete UIFigure when app is deleted
            delete(app.UIFigure)
        end
    end
end