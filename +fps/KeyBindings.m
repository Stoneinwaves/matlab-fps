classdef KeyBindings < handle
    % Slot order is the existing native mask protocol. Store physical keys
    % separately from each action's internal name.
    properties (Constant)
        Actions={'w','a','s','d','shift','control','space','f','r','1','2','3','4','escape', ...
            'tab','b','e','f11','v','f2','f6','o','q','leftarrow','rightarrow','uparrow','downarrow'}
        Editable=[1:12 16 19 23:27]
        Labels={'前进','左移','后退','右移','下蹲','慢走','跳跃','键盘开火','换弹', ...
            '主武器','副武器','刀','保留','返回','物品栏','商店','搜索','全屏', ...
            '切换开镜','训练调试','训练补弹','仓库','快速切刀','向左看','向右看','向上看','向下看'}
    end
    properties (SetAccess=private)
        Keys
    end
    methods
        function obj=KeyBindings(saved)
            obj.reset();
            if nargin<1 || ~isstruct(saved) || ~isfield(saved,'Keys'),return;end
            values=saved.Keys;
            if ~iscell(values) || numel(values)~=numel(obj.Actions) || ~all(cellfun(@ischar,values)),return;end
            values=reshape(values,1,[]);
            [supported,~]=obj.options();
            fixed=setdiff(1:numel(obj.Actions),obj.Editable);
            if all(ismember(values,supported)) && numel(unique(values))==numel(values) && ...
                    isequal(values(fixed),obj.Actions(fixed))
                obj.Keys=values;
            end
        end
        function reset(obj),obj.Keys=obj.Actions;end
        function [ok,message]=bind(obj,row,key)
            ok=false;message='';
            if ~isscalar(row) || ~ismember(row,obj.Editable),message='请先选择可修改的动作。';return;end
            [supported,~]=obj.options();
            if ~ismember(key,supported),message='请选择支持的键。';return;end
            j=find(strcmp(obj.Keys,key),1);
            if ~isempty(j) && j~=row
                message=['此键已用于「' obj.Labels{j} '」。请先给该动作换键。'];return
            end
            obj.Keys{row}=key;ok=true;
        end
        function action=resolve(obj,key)
            j=find(strcmp(obj.Keys,key),1);action='';
            if ~isempty(j),action=obj.Actions{j};end
        end
        function data=rows(obj)
            data=[obj.Labels(obj.Editable)' cellfun(@fps.KeyBindings.display,obj.Keys(obj.Editable),'UniformOutput',false)'];
        end
        function code=virtualKeyList(obj)
            [keys,codes]=obj.options();
            [~,index]=ismember(obj.Keys,keys);
            code=strjoin(compose('%d',codes(index)),',');
        end
        function data=snapshot(obj),data=struct('Keys',{obj.Keys});end
    end
    methods (Static)
        function [keys,codes]=options()
            keys=[cellstr(('a':'z')')' cellstr(('0':'9')')' ...
                {'shift','control','space','escape','tab','f11','f2','f6','leftarrow','rightarrow','uparrow','downarrow'}];
            codes=[65:90 48:57 16 17 32 27 9 122 113 117 37 39 38 40];
        end
        function label=display(key)
            switch key
                case 'space',label='Space';
                case 'escape',label='Esc';
                case 'control',label='Ctrl';
                case 'shift',label='Shift';
                case 'leftarrow',label='←';
                case 'rightarrow',label='→';
                case 'uparrow',label='↑';
                case 'downarrow',label='↓';
                otherwise,label=upper(key);
            end
        end
    end
end
