classdef CTPortrait
    methods (Static)
        function img=frame(bag,armor)
            persistent portraits
            if isempty(portraits)
                root=fileparts(fileparts(mfilename('fullpath')));
                sheet=imread(fullfile(root,'fps_ct_portraits.png'));
                rows=round(linspace(0,size(sheet,1),5));cols=round(linspace(0,size(sheet,2),5));
                portraits=cell(4,4);
                for row=1:4
                    for col=1:4
                        cellWidth=cols(col+1)-cols(col);
                        left=cols(col)+floor(.26*cellWidth)+1;right=cols(col+1)-floor(.21*cellWidth);
                        portraits{row,col}=sheet(rows(row)+1:rows(row+1),left:right,1:3);
                    end
                end
            end
            img=portraits{armor+1,bag+1};
        end
    end
end
