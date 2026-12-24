classdef RaidGear
    methods (Static)
        function cells=bag(tier)
            % Each paid backpack replaces the free 3-by-3 backpack.
            switch tier
                case 0
                    cells=ones(3,3);
                case 1
                    cells=ones(4,4);
                case 2
                    cells=[ones(1,4);2*ones(7,4)];
                case 3
                    cells=ones(10,5);
            end
        end
        function yes=fits(cells,id,pos)
            dim=fps.Grid.footprint(id,pos(3));
            x=pos(1)+(0:dim(1)-1);y=pos(2)+(0:dim(2)-1);
            yes=x(1)>=1 && y(1)>=1 && x(end)<=size(cells,2) && y(end)<=size(cells,1);
            if yes
                region=cells(y,x);yes=region(1)>0 && all(region(:)==region(1));
            end
        end
        function dims=caseSize(slots)
            ids=[0 2 4 6 9];sizes=[0 0;2 1;2 2;2 3;3 3];
            dims=sizes(ids==slots,:);
        end
        function names=caseNames()
            names={'无安全箱','普通安全箱 1×2','进阶安全箱 2×2','高强度安全箱 2×3','钛金安全箱 3×3'};
        end
        function prices=casePrices()
            prices=[0 1000 10000 50000 200000];
        end
        function yes=consumable(item)
            yes=ismember(item.Effect,{'heal','armor'});
        end
        function choices=bagNames()
            choices={'免费背包 3×3','中型登山包 4×4  $1000', ...
                '大型登山包 1×4 + 7×4  $10000','野战登山包 5×10  $50000'};
        end
        function prices=bagPrices()
            prices=[0 1000 10000 50000];
        end
        function prices=armorPrices()
            prices=[0 650 2500 7500];
        end
        function fees=partFees(model,index,config,current)
            % Charge for each changed part at its list price, including labor for a stock swap.
            if index==2
                costs=[arrayfun(@(k)model.Parts{k}(config(k)).Price,1:3) ...
                    fps.RaidGear.optionPrice([0 440 720],config(4)) ...
                    fps.RaidGear.optionPrice([0 260 390 520 720],config(5)) ...
                    fps.RaidGear.optionPrice([0 340 960],config(end))];
                changed=config([1:5 end])~=current([1:5 end]);
                changed(1:4)=changed(1:4) | (config(7:10)~=current(7:10));
                fees=sum(max(100,costs(changed)));
                return
            else
                magazine=[0 180 400 750];
                if index==3,magazine=[0 320 780 1250];end
                costs=[magazine(config(1)) fps.RaidGear.optionPrice([0 260 390 520 720],config(2))];
            end
            fees=sum(max(100,costs(config~=current)));
        end
        function value=optionPrice(prices,index)
            value=prices(min(index,end));
        end
    end
end
