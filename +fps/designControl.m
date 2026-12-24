function control=designControl(parent,name,constructor,varargin)
% Use the App Designer component when present. Older app versions create it.
fig=ancestor(parent,'figure');
if isa(parent,'matlab.ui.Figure'),fig=parent;end
controls=getappdata(fig,'FPSDesignControls');
if isstruct(controls) && isfield(controls,name)
    control=controls.(name);
    setappdata(control,'FPSDesigned',true);
    % App Designer may regenerate normalized panel bounds as fractions of a pixel.
    % Restore the unit first, then the full-window rectangle at binding time.
    if isa(control,'matlab.ui.container.Panel') && any(strcmp(name, ...
            {'RaidHubPanel','SafeLockPanel','SupplyLockPanel','MedicalLockPanel'}))
        control.Units='normalized';
        control.Position=[0 0 1 1];
    end
    firstProperty=1+mod(numel(varargin),2);
    for k=firstProperty:2:numel(varargin)
        property=varargin{k};
        if endsWith(property,'Fcn') || endsWith(property,'Callback') || strcmp(property,'ImageSource')
            control.(property)=varargin{k+1};
        end
    end
else
    control=constructor(parent,varargin{:});
    if isappdata(fig,'FPSCaptureDesign')
        setappdata(control,'FPSComponentName',name);
    end
end
end
