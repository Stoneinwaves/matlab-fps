classdef TrialReport
    methods (Static)
        function rows=summary(trial)
            names={'偏靶 RMS';'横向离散';'纵向离散';'横向偏移';'纵向偏移'};
            a=[trial.A.RMS trial.A.SD trial.A.Center]';
            b=[trial.B.RMS trial.B.SD trial.B.Center]';
            rows=[names num2cell(round([a b b-a],2))];
        end
        function writeCSV(trial,file)
            a=trial.A.Points;b=trial.B.Points;
            n=size(a,1);
            settings=table((1:n)',repmat(trial.Distance,n,1),repmat(trial.Seed,n,1), ...
                repmat(trial.Crouched,n,1),repmat(string(trial.LoadoutCode),n,1), ...
                'VariableNames',{'Shot','DistanceM','Seed','Crouched','LoadoutCode'});
            impacts=array2table([a b], ...
                'VariableNames',{'A_X_cm','A_Y_cm','B_X_cm','B_Y_cm'});
            writetable([settings impacts],file);
        end
    end
end
