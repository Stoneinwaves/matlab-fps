classdef VitalsHUD < handle
    % CS-style status built entirely from App Designer UI components.
    properties (SetAccess=private)
        Panel;HealthLabel;ArmorLabel;HealthBar;ArmorBar;ScoreLabel;Notice
    end
    properties (Access=private)
        Last=[]
        Next=0
        Elements
    end
    methods
        function obj=VitalsHUD(fig,transparent)
            if nargin<2,transparent=false;end
            if transparent
                parent=fig;
            else
                obj.Panel=uipanel(fig,'BorderType','none','BackgroundColor',[.055 .065 .07], ...
                    'Position',[16 18 304 58],'AutoResizeChildren','off');
                parent=obj.Panel;
            end
            green=[.43 .96 .57];blue=[.37 .73 1];
            healthIcon=fps.designControl(parent,'HealthHeart',@uilabel,'Text',char(9829),'FontName','Segoe UI Symbol','FontSize',28, ...
                'FontColor',green,'Position',[9 13 31 35]);
            healthTitle=fps.designControl(parent,'HealthTitle',@uilabel,'Text','生命值','FontName','Microsoft YaHei','FontSize',13, ...
                'FontWeight','bold','FontColor',green,'Position',[43 38 86 18]);
            obj.HealthLabel=fps.designControl(parent,'HealthValue',@uilabel,'Text','100','FontName','Arial','FontSize',26,'FontWeight','bold', ...
                'FontColor',green,'Position',[43 12 86 27]);
            armorIcon=fps.designControl(parent,'ShieldIcon',@uilabel,'Text',char(9960),'FontName','Segoe UI Symbol','FontSize',27, ...
                'FontColor',blue,'Position',[170 13 31 35]);
            armorTitle=fps.designControl(parent,'ShieldTitle',@uilabel,'Text','护盾值','FontName','Microsoft YaHei','FontSize',13, ...
                'FontWeight','bold','FontColor',blue,'Position',[204 38 86 18]);
            obj.ArmorLabel=fps.designControl(parent,'ShieldValue',@uilabel,'Text','100','FontName','Arial','FontSize',26,'FontWeight','bold', ...
                'FontColor',blue,'Position',[204 12 86 27]);
            healthTrack=fps.designControl(parent,'HealthTrack',@uilabel,'Text','','BackgroundColor',green*.28,'Position',[9 7 120 4]);
            armorTrack=fps.designControl(parent,'ShieldTrack',@uilabel,'Text','','BackgroundColor',blue*.28,'Position',[170 7 120 4]);
            obj.HealthBar=fps.designControl(parent,'HealthBar',@uilabel,'Text','','BackgroundColor',green,'Position',[9 7 120 4]);
            obj.ArmorBar=fps.designControl(parent,'ShieldBar',@uilabel,'Text','','BackgroundColor',blue,'Position',[170 7 120 4]);
            obj.Elements=[healthIcon,healthTitle,armorIcon,armorTitle,obj.HealthLabel,obj.ArmorLabel, ...
                healthTrack,armorTrack,obj.HealthBar,obj.ArmorBar];
            if transparent && ~isappdata(healthIcon,'FPSDesigned')
                for k=1:numel(obj.Elements)
                    obj.Elements(k).Position(1:2)=obj.Elements(k).Position(1:2)+[16 18];
                end
            end
            obj.ScoreLabel=fps.designControl(fig,'CombatScore',@uilabel,'Text','死斗   0 击杀   /   0 死亡','FontName','Microsoft YaHei','FontSize',15, ...
                'FontWeight','bold','HorizontalAlignment','center','FontColor',[.9 .91 .87]);
            obj.Notice=fps.designControl(fig,'RespawnNotice',@uilabel,'Text','','Visible','off','FontName','Microsoft YaHei','FontSize',24, ...
                'FontWeight','bold','HorizontalAlignment','center','FontColor',[1 .83 .60]);
            obj.layout(fig.Position(3:4));
        end
        function layout(obj,size)
            if ~isempty(obj.Panel),obj.Panel.Position=[16 18 304 58];end
            obj.ScoreLabel.Position=[size(1)/2-160 size(2)-44 320 28];
            obj.Notice.Position=[size(1)/2-240 size(2)/2+55 480 46];
        end
        function update(obj,health,armor,kills,deaths,remaining,grace,practice,now,raid,armorLimit)
            if nargin<10,raid=false;end
            if nargin<11,armorLimit=100;end
            if now<obj.Next,return;end;obj.Next=now+.1;
            values=[health round(armor) kills deaths ceil(remaining) grace practice raid armorLimit];
            if isequal(values,obj.Last),return;end;obj.Last=values;
            obj.HealthLabel.Text=sprintf('%d',health);obj.ArmorLabel.Text=sprintf('%d',round(armor));
            obj.HealthBar.Position(3)=max(1,1.2*health);obj.ArmorBar.Position(3)=max(1,120*min(armor/armorLimit,1));
            mode='死斗';if practice,mode='训练';end
            obj.ScoreLabel.Text=sprintf('%s   %d 击杀   /   %d 死亡',mode,kills,deaths);
            if raid,obj.ScoreLabel.Text=sprintf('搜打撤   %d 击杀',kills);end
            text='';if remaining>0,text=sprintf('阵亡  ·  %d 秒后重生',ceil(remaining));elseif grace,text='重生保护';end
            obj.Notice.Text=text;obj.Notice.Visible=matlab.lang.OnOffSwitchState(~isempty(text));
        end
        function invalidate(obj),obj.Next=0;obj.Last=[];end
        function setVisible(obj,on)
            visible=matlab.lang.OnOffSwitchState(on);
            if isempty(obj.Panel),set(obj.Elements,'Visible',visible);
            else,obj.Panel.Visible=visible;end
            obj.ScoreLabel.Visible=visible;
            if ~on,obj.Notice.Visible='off';end
        end
    end
end
