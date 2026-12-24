classdef KitCalibration
    % This is a game balance model. Sliders use normalized game units.
    methods (Static)
        function values=normalize(ids,extras,values)
            if ~isnumeric(values) || numel(values)~=4 || any(~isfinite(values),'all')
                values=zeros(1,4);
            end
            values=max(-1,min(1,reshape(values,1,4)));
            values([ids extras(1)]==1)=0;
        end
        function [d,stats]=configuration(model,ids,extras,tune)
            tune=fps.KitCalibration.normalize(ids,extras,tune);
            [d,stats]=model.configuration(ids,tune(1));
            vertical=(1-.14*tune(2))*(1-.13*tune(3));
            horizontal=1+.13*tune(3);
            stats(1:2)=stats(1:2).*[vertical horizontal];
            stats(3)=stats(3)*(1-.12*tune(2))*(1-.12*tune(4));
            d.RecoilPattern=d.RecoilPattern.*[vertical horizontal];
            d.SimRecoilScales=stats(1:2);
            d.EquipHandling=stats(3);
            d.SimOptic=extras(1)>1;
            d.HipRecoilScale=fps.OpticSetup.hipFactor(extras(2));
            d.OpticZoom=fps.KitCalibration.zoom(extras(1),tune(4));
        end
        function value=zoom(optic,tune)
            base=[1 1.5 1.55];
            value=base(optic);
            if optic>1,value=value+.25*max(-1,min(1,tune));end
        end
    end
end
