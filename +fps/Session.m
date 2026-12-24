classdef Session < handle
    properties (SetAccess = private)
        Mode = 'practice'
        Money = 16000
        Owned = [true false false false]
        Health = 100
        Armor = 0
        ArmorTier = 0
        Kills = 0
        Round = 1
        RoundEnded = false
        Result = ''
        LossStreak = 0
        Debug = false
        SlotRules = false
        Message = ''
        UnlimitedMoney = false
    end
    methods
        function obj = Session(mode)
            if nargin>0, obj.switchMode(mode); end
        end
        function switchMode(obj,mode)
            obj.Mode=mode;obj.Debug=false;
            obj.Money=16000;
            if any(strcmp(mode,{'combat','raid'})), obj.Money=800; end
            obj.Owned=[true false false false];
            obj.Health=100; obj.Armor=0; obj.ArmorTier=0; obj.Kills=0;
            obj.Round=1; obj.RoundEnded=false; obj.Result='';
            obj.LossStreak=0; obj.Message='';
        end
        function [ok,message] = buy(obj,index,catalog)
            ok=false;
            if obj.Owned(index)
                message='已拥有，已为你装备';
            elseif ~obj.UnlimitedMoney && ~obj.Debug && ~strcmp(obj.Mode,'deathmatch') && obj.Money<catalog(index).Price
                message='余额不足';
            else
                if ~obj.UnlimitedMoney && ~obj.Debug && ~strcmp(obj.Mode,'deathmatch')
                    obj.Money=obj.Money-catalog(index).Price;
                end
                if (obj.SlotRules || any(strcmp(obj.Mode,{'combat','raid'}))) && index>1, obj.Owned(2:4)=false; end
                obj.Owned(index)=true;
                message=['购买成功：' catalog(index).Name];
                ok=true;
            end
            obj.Message=message;
        end
        function buyArmor(obj)
            if obj.Armor==100
                obj.Message='护甲已满';
            elseif ~obj.UnlimitedMoney && obj.Money<650
                obj.Message='余额不足';
            else
                if ~obj.UnlimitedMoney,obj.Money=obj.Money-650;end
                obj.Armor=100;
                obj.Message='已购买护甲';
            end
        end
        function setUnlimitedMoney(obj,on)
            obj.UnlimitedMoney=logical(on);
        end
        function setRaidWallet(obj,value)
            if strcmp(obj.Mode,'raid'),obj.Money=value;end
        end
        function grantPracticeDefault(obj)
            if strcmp(obj.Mode,'practice') && obj.SlotRules,obj.Owned=[true true false false];end
        end
        function setDebug(obj,on)
            obj.Debug=logical(on);
            if on && obj.SlotRules,obj.Owned=[true true false false];
            elseif on,obj.Owned=true(1,4);else,obj.Owned=[true false false false];end
        end
        function enableSlots(obj)
            obj.SlotRules=true;
            primary=find(obj.Owned(2:4),1)+1;obj.Owned=[true false false false];
            if ~isempty(primary),obj.Owned(primary)=true;end
        end
        function index=primary(obj)
            index=find(obj.Owned(2:4),1)+1;
        end
        function setMessage(obj,message)
            obj.Message=message;
        end
        function heal(obj,amount)
            obj.Health=min(100,obj.Health+amount);
        end
        function grantRaidArmor(obj,tier,condition)
            obj.ArmorTier=tier;obj.Armor=100*tier;
            if nargin>2,obj.Armor=max(0,min(obj.Armor,condition));end
        end
        function maximum=armorLimit(obj)
            maximum=100*max(1,obj.ArmorTier);
        end
        function grantRaidWeapon(obj,index)
            obj.Owned(2:4)=false;obj.Owned(index)=true;
        end
        function raidLoss(obj)
            obj.Owned(:)=false;obj.Armor=0;obj.ArmorTier=0;
        end
        function repairArmor(obj,amount)
            obj.Armor=min(obj.armorLimit(),obj.Armor+amount);
        end
        function respawn(obj,armor)
            if nargin<2,armor=100;end
            obj.Health=100;obj.Armor=armor;obj.ArmorTier=0;obj.RoundEnded=false;obj.Result='';
        end
        function takeDamage(obj,damage)
            absorbed=min(obj.Armor,damage*0.5);
            obj.Armor=obj.Armor-absorbed;
            obj.Health=max(0,obj.Health-ceil(damage-absorbed));
        end
        function awardKill(obj)
            obj.Kills=obj.Kills+1;
            if ~any(strcmp(obj.Mode,{'deathmatch','raid'})),obj.Money=min(16000,obj.Money+300);end
        end
        function finishRaid(obj,result)
            obj.RoundEnded=true;
            obj.Result=result;
        end
        function finish(obj,win)
            if obj.RoundEnded, return; end
            obj.RoundEnded=true;
            if win
                obj.Result='胜利'; obj.LossStreak=0;
                reward=3250;
            else
                obj.Result='失败';
                reward=min(3400,1900+500*obj.LossStreak);
                obj.LossStreak=obj.LossStreak+1;
                obj.Owned=[true false false false]; obj.Armor=0;
            end
            obj.Money=min(16000,obj.Money+reward);
            obj.Message=sprintf('%s / 击杀 %d / 回合收入 $%d',obj.Result,obj.Kills,reward);
        end
        function nextRound(obj)
            obj.Round=obj.Round+1; obj.Health=100; obj.Kills=0;
            obj.RoundEnded=false; obj.Result=''; obj.Message='';
        end
    end
end


