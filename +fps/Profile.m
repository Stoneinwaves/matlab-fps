classdef Profile < handle
 properties (SetAccess=private)
  File
  Data
  Notice=''
  ReadOnly=false
 end
 methods
  function obj=Profile(file)
   obj.File=file;obj.Data=struct('Version',1,'Items',{cell(0,2)},'Wallet',0, ...
    'Upgraded',false,'Claims',{{}},'Raids',0,'Collected',0,'Categories',zeros(1,8),'Rewards',false(1,4), ...
    'Carry',zeros(0,5),'Stash',zeros(0,5),'Pages',1,'CaseSlots',0,'DisplayIds',[], ...
    'CarryBag',-1,'CarrySafe',0,'RaidGear',[],'RaidStarter',false, ...
    'Stage',zeros(0,5),'RaidBags',[0 0 0],'SelectedBag',0,'RaidArmor',0,'BagLayout',2);
   if isfile(file)
    try,obj.read(file);
    catch
     try,obj.read([file '.bak']);obj.Notice='主存档损坏，已读取备份。';
     catch,obj.ReadOnly=true;obj.Notice='存档和备份无法读取，已停止写入，原文件保留。';end
    end
   end
  end
  function read(obj,file)
   loaded=load(file,'-mat','profile');p=loaded.profile;
   assert(isstruct(p) && p.Version==1 && iscell(p.Items) && size(p.Items,2)==2);
   assert(isscalar(p.Wallet) && isfinite(p.Wallet) && p.Wallet>=0 && p.Wallet<=1e12);
   assert(iscell(p.Claims) && numel(p.Categories)==8 && numel(p.Rewards)==4);
   assert(isscalar(p.Upgraded) && isscalar(p.Raids) && p.Raids>=0 && isscalar(p.Collected) && p.Collected>=0);
   assert(all(isfinite(p.Categories)) && all(p.Categories>=0));
   for k=1:size(p.Items,1)
    assert(ischar(p.Items{k,1}) && isnumeric(p.Items{k,2}) && isscalar(p.Items{k,2}));
    q=p.Items{k,2};assert(isfinite(q) && q>=0 && q==floor(q) && q<=1e9);
   end
   defaults=struct('Carry',zeros(0,5),'Stash',zeros(0,5),'Pages',1,'CaseSlots',0,'DisplayIds',[], ...
    'CarryBag',-1,'CarrySafe',0,'RaidGear',[],'RaidStarter',false, ...
    'Stage',zeros(0,5),'RaidBags',[0 0 0],'SelectedBag',0,'RaidArmor',0,'BagLayout',2);
   migrateBag=~isfield(p,'RaidBags');
   migrateLayout=~isfield(p,'BagLayout');
   for field=fieldnames(defaults)'
    name=field{1};
    if ~isfield(p,name),p.(name)=defaults.(name);end
   end
   if migrateBag && isstruct(p.RaidGear) && isfield(p.RaidGear,'Bag') && ismember(p.RaidGear.Bag,1:3)
    p.RaidBags(p.RaidGear.Bag)=1;p.SelectedBag=p.RaidGear.Bag;
   end
   assert(numel(p.RaidBags)==3 && all(p.RaidBags>=0) && all(p.RaidBags==fix(p.RaidBags)));
   assert(isscalar(p.SelectedBag) && ismember(p.SelectedBag,0:3));
   assert(isscalar(p.RaidArmor) && ismember(p.RaidArmor,0:3));
   assert(isscalar(p.Pages) && p.Pages==fix(p.Pages) && p.Pages>=1 && p.Pages<=66);
   assert(isscalar(p.CaseSlots) && ismember(p.CaseSlots,[0 2 4 6 9]));
   catalog=fps.lootCatalog(true);
   assert(all(ismember(p.DisplayIds(:),1:numel(catalog))));
   if migrateLayout
    p=obj.migrateBackpacks(p);
   end
   for key={'Carry','Stash','Stage'}
    items=p.(key{1});
    assert(isnumeric(items) && size(items,2)==5 && all(isfinite(items(:))) && all(items(:)==fix(items(:))));
    assert(all(ismember(items(:,1),1:numel(catalog))) && all(ismember(items(:,5),[0 1])));
    if strcmp(key{1},'Carry')
     limit=1;cols=6;rows=7;
     if p.CarryBag>=0,cols=5;rows=17;end
    elseif strcmp(key{1},'Stage')
     limit=2;cols=5;rows=14;
     assert(all(arrayfun(@(id)fps.RaidGear.consumable(catalog(id)),items(:,1))));
    else,limit=p.Pages;cols=8;rows=6;end
    assert(all(ismember(items(:,2),1:limit)));
    for row=1:size(items,1)
     if strcmp(key{1},'Stage')
      if items(row,2)==1
       assert(fps.RaidGear.fits(fps.RaidGear.bag(p.SelectedBag),items(row,1),items(row,3:5)));
      else
       dims=fps.RaidGear.caseSize(p.CaseSlots);d=fps.Grid.footprint(items(row,1),items(row,5));
       assert(all(items(row,3:4)>=1) && all(items(row,3:4)+d-1<=dims));
      end
     end
     page=items(:,2)==items(row,2);page(row)=false;
     assert(fps.Grid.fits(items(page,1),items(page,3:5),cols,rows,items(row,1),items(row,3:5)));
    end
   end
   obj.Data=p;
  end
  function data=migrateBackpacks(obj,data)
   % The old layout placed paid rows after the free pocket, at row 5.
   for source={'Stage','Carry'}
    name=source{1};items=data.(name);
    assert(isnumeric(items) && size(items,2)==5 && all(isfinite(items(:))) && all(items(:)==fix(items(:))));
    if strcmp(name,'Stage')
     tier=data.SelectedBag;mask=items(:,2)==1;
    else
     tier=data.CarryBag;mask=items(:,4)<=14;
    end
    if tier<=0 || ~any(mask),continue;end
    bag=fps.RaidGear.bag(tier);[rows,cols]=size(bag);
    moved=zeros(0,5);
    toPack=items(mask,:);
    [~,order]=sort(toPack(:,4)<5);
    for k=order'
     item=toPack(k,:);id=item(1);pos=item(3:5);pos(2)=pos(2)-4;
     if ~fps.RaidGear.fits(bag,id,pos) || ~fps.Grid.fits(moved(:,1),moved(:,3:5),cols,rows,id,pos)
      pos=[];
      for rotation=0:1
       for y=1:rows
        for x=1:cols
         test=[x y rotation];
         if fps.RaidGear.fits(bag,id,test) && fps.Grid.fits(moved(:,1),moved(:,3:5),cols,rows,id,test)
          pos=test;break
         end
        end
        if ~isempty(pos),break;end
       end
       if ~isempty(pos),break;end
      end
     end
     if isempty(pos)
      data=obj.storeLegacyOverflow(data,id);
     else
      moved(end+1,:)=[id item(2) pos];
     end
    end
    data.(name)=[moved;items(~mask,:)];
   end
  end

  function data=storeLegacyOverflow(~,data,id)
   for page=1:data.Pages
    onPage=data.Stash(:,2)==page;
    pos=fps.Grid.find(data.Stash(onPage,1),data.Stash(onPage,3:5),8,6,id);
    if ~isempty(pos),break;end
   end
   if isempty(pos)
    data.Pages=data.Pages+1;page=data.Pages;pos=[1 1 0];
   end
   data.Stash(end+1,:)=[id page pos];
  end

  function [ok,message]=commit(obj,candidate)
   ok=false;message='';
   if obj.ReadOnly,message=obj.Notice;return;end
   folder=fileparts(obj.File);temporary='';
   try
    if ~isfolder(folder),mkdir(folder);end
    temporary=[tempname(folder) '.mat'];profile=candidate;save(temporary,'profile','-v7');
    % Preserve the last valid file. Never replace a healthy backup with a corrupt main file.
    if isfile(obj.File)
     current=obj.Data;
     try,obj.read(obj.File);valid=true;catch,valid=false;end
     obj.Data=current;
     if valid,copyfile(obj.File,[obj.File '.bak'],'f');end
    end
    movefile(temporary,obj.File,'f');obj.Data=candidate;ok=true;
   catch err
    if ~isempty(temporary) && isfile(temporary),delete(temporary);end
    message=['存档未写入，物品保留：' err.message];
   end
  end
  function [ok,message]=bank(obj,token,inventory,catalog)
   if any(strcmp(obj.Data.Claims,token)),ok=true;message='这次撤离已入库';return;end
   candidate=obj.Data;
   categories={'医疗','食品','电子','工具','军需','文件','贵重','杂物'};
   for k=1:size(inventory,1)
    id=inventory(k,1);q=inventory(k,2);
    assert(id>=1 && id<=numel(catalog) && id==floor(id) && q>0 && q==floor(q));
    item=catalog(id);row=find(strcmp(candidate.Items(:,1),item.Name),1);
    if isempty(row),candidate.Items(end+1,:)={item.Name,q};
    else,candidate.Items{row,2}=candidate.Items{row,2}+q;end
    category=find(strcmp(categories,item.Category),1);candidate.Categories(category)=candidate.Categories(category)+q;
    candidate.Collected=candidate.Collected+q;
   end
   candidate.Raids=candidate.Raids+1;candidate.Claims{end+1}=token;
   if numel(candidate.Claims)>128,candidate.Claims=candidate.Claims(end-127:end);end
   counts=candidate.Categories([1 5 3 7]);thresholds=[5 5 3 1];new=~candidate.Rewards & counts>=thresholds;
   candidate.Wallet=candidate.Wallet+sum([800 1200 1800 2000].*new);candidate.Rewards=candidate.Rewards|new;
   [ok,message]=obj.commit(candidate);
   if ok,message=sprintf('已安全入库 %d 件，完成 %d 项新委托',sum(inventory(:,2)),sum(new));end
  end
  function rows=rows(obj,catalog)
   rows=zeros(0,2);
   for k=1:size(obj.Data.Items,1)
    id=find(strcmp({catalog.Name},obj.Data.Items{k,1}),1);
    if ~isempty(id) && obj.Data.Items{k,2}>0,rows(end+1,:)=[id obj.Data.Items{k,2}];end %#ok<AGROW>
   end
  end
  function [ok,message,amount]=cashOut(obj,token,inventory,catalog)
   amount=0;
   if any(strcmp(obj.Data.Claims,token)),ok=true;message='本次撤离已结算';return;end
   candidate=obj.Data;
   if ~isempty(inventory)
    amount=sum([catalog(inventory(:,1)).Value]'.*inventory(:,2));
   end
   candidate.Wallet=candidate.Wallet+amount;
   candidate.Collected=candidate.Collected+sum(inventory(:,2));
   candidate.Raids=candidate.Raids+1;
   candidate.Claims{end+1}=token;
   if numel(candidate.Claims)>128,candidate.Claims=candidate.Claims(end-127:end);end
   [ok,message]=obj.commit(candidate);
   if ok,message=sprintf('已结算 %d 件物资，收入 $%d',sum(inventory(:,2)),amount);end
  end
  function [ok,message]=receiveRaid(obj,token,loot,gear)
   if any(strcmp(obj.Data.Claims,token)),ok=true;message='物资已带回据点';return;end
   candidate=obj.Data;
   ok=false;message='请先处理之前的背包物资';
   if ~isempty(candidate.Carry),return;end
   bag=loot.Inventory(:,1);packed=loot.GridPositions;
   secure=loot.SafeInventory(:,1);securePositions=loot.SafePositions+[0 4 0];
   candidate.CarryBag=-1;candidate.CarrySafe=loot.SafeSlots;
   if ~isempty(loot.BagMask)
    candidate.CarryBag=loot.BagTier;
    securePositions=loot.SafePositions+[0 14 0];
   end
   if nargin>3
    candidate.RaidGear=gear;
    if gear.Bag>0
     candidate.RaidBags(gear.Bag)=1;
     candidate.SelectedBag=gear.Bag;
    end
   end
   ids=[bag;secure];
   candidate.Carry=[ids ones(numel(ids),1) [packed;securePositions]];
   candidate.DisplayIds=unique([candidate.DisplayIds(:);ids([loot.Catalog(ids).Tier]>=5)]);
   candidate.Raids=candidate.Raids+1;candidate.Collected=candidate.Collected+numel(ids);
   candidate.Claims{end+1}=token;
   if numel(candidate.Claims)>128,candidate.Claims=candidate.Claims(end-127:end);end
   [ok,message]=obj.commit(candidate);
   if ok,message=sprintf('带回 %d 件物资',numel(ids));end
  end
  function [ok,message]=raidStarter(obj)
   candidate=obj.Data;ok=true;message='';
   if ~candidate.RaidStarter
    candidate.RaidStarter=true;
    candidate.Wallet=candidate.Wallet+1000;
    notice='首次整备补贴 $1000';
   else,return;end
   [ok,message]=obj.commit(candidate);
   if ok,message=notice;end
  end
  function ok=checkOutGear(obj)
   candidate=obj.Data;
   if candidate.SelectedBag>0
    if candidate.RaidBags(candidate.SelectedBag)==0,ok=false;return;end
    candidate.RaidBags(candidate.SelectedBag)=0;
   end
   candidate.RaidGear=[];candidate.Stage=zeros(0,5);candidate.SelectedBag=0;candidate.RaidArmor=0;
   ok=obj.commit(candidate);
  end
  function [ok,note]=selectRaidBag(obj,tier,buy)
   candidate=obj.Data;ok=false;note='背包位置无法容纳已摆放的消耗品';
   rows=candidate.Stage(candidate.Stage(:,2)==1,:);mask=fps.RaidGear.bag(tier);
   for row=1:size(rows,1)
    if ~fps.RaidGear.fits(mask,rows(row,1),rows(row,3:5)),return;end
   end
   catalog=fps.lootCatalog(true);limits=[12 25 45 65];
   if sum([catalog(rows(:,1)).Weight])>limits(tier+1),note='背包超重';return;end
   if tier>0 && candidate.RaidBags(tier)==0
    prices=fps.RaidGear.bagPrices();price=prices(tier+1);
    note='尚未拥有此背包';if ~buy,return;end
    note='余额不足';if candidate.Wallet<price,return;end
    candidate.Wallet=candidate.Wallet-price;candidate.RaidBags(tier)=1;
   end
   candidate.SelectedBag=tier;
   [ok,note]=obj.commit(candidate);
   if ok,note='已选择背包';end
  end
  function [ok,note]=buyHubArmor(obj,tier)
   candidate=obj.Data;ok=false;note='已配置同级或更高等级护甲';
   previous=candidate.RaidArmor;
   if isstruct(candidate.RaidGear),previous=max(previous,candidate.RaidGear.Armor);end
   if previous>=tier,return;end
   prices=fps.RaidGear.armorPrices();price=prices(tier+1);
   note='余额不足';if candidate.Wallet<price,return;end
   candidate.Wallet=candidate.Wallet-price;candidate.RaidArmor=tier;[ok,note]=obj.commit(candidate);
   if ok,note='已配置护甲';end
  end
  function [ok,note]=storeCarry(obj)
   candidate=obj.Data;ok=false;note='仓库空间不足';
   for k=1:size(candidate.Carry,1)
    id=candidate.Carry(k,1);pos=[];
    for page=1:candidate.Pages
     used=candidate.Stash(:,2)==page;
     pos=fps.Grid.find(candidate.Stash(used,1),candidate.Stash(used,3:5),8,6,id);
     if ~isempty(pos),break;end
    end
    if isempty(pos),return;end
    candidate.Stash(end+1,:)=[id page pos];
   end
   candidate.Carry=zeros(0,5);
   [ok,note]=obj.commit(candidate);
  end
  function [ok,note]=moveHubItem(obj,from,row,to,page,position,catalog,preview)
   if nargin<8,preview=false;end
   candidate=obj.Data;ok=false;note='这里放不下';
   if strcmp(from,'Shop'),id=row;
   else
    source=candidate.(from);
    if row<1 || row>size(source,1),return;end
    id=source(row,1);
   end
   if strcmp(to,'Sell')
    if strcmp(from,'Shop'),return;end
    if preview,ok=true;note='';return;end
    candidate.(from)(row,:)=[];
    candidate.Wallet=candidate.Wallet+catalog(id).Value;
    [ok,note]=obj.commit(candidate);
    if ok,note=sprintf('售出 +$%d',catalog(id).Value);end
    return
   end
   if strcmp(to,'Stage') && ~fps.RaidGear.consumable(catalog(id))
    note='只有医疗和甲修用品可以带入';return;
   end
   records=candidate.(to);
   onPage=records(:,2)==page;
   if strcmp(from,to),onPage(row)=false;end
   if strcmp(to,'Stash')
    dims=[8 6];
   elseif page==1
    dims=[5 14];
    if ~fps.RaidGear.fits(fps.RaidGear.bag(candidate.SelectedBag),id,position),return;end
   else
    dims=fps.RaidGear.caseSize(candidate.CaseSlots);
   end
   if ~fps.Grid.fits(records(onPage,1),records(onPage,3:5),dims(1),dims(2),id,position),return;end
   if strcmp(to,'Stage') && page==1
    weight=sum([catalog(records(onPage,1)).Weight])+catalog(id).Weight;
    limits=[12 25 45 65];
    if weight>limits(candidate.SelectedBag+1),note='背包超重';return;end
   end
   if strcmp(from,'Shop')
    price=catalog(id).Value;note='余额不足';if price>candidate.Wallet,return;end
   end
   if preview,ok=true;note='';return;end
   if strcmp(from,'Shop')
    candidate.Wallet=candidate.Wallet-price;
   else
    candidate.(from)(row,:)=[];
   end
   candidate.(to)(end+1,:)=[id page position];
   [ok,note]=obj.commit(candidate);
   if ok && strcmp(from,'Shop'),note=sprintf('购买 −$%d',price);end
  end
  function ok=useStashSupply(obj,row)
   candidate=obj.Data;
   candidate.Stash(row,:)=[];
   ok=obj.commit(candidate);
  end
  function [ok,message]=placeStash(obj,from,row,page,position)
   candidate=obj.Data;
   item=candidate.(from)(row,:);
   target=candidate.Stash(:,2)==page;
   if strcmp(from,'Stash'),target(row)=false;end
   storage=candidate.Stash(target,:);
   ok=false;message='空间不足，物品保留原位';
   if ~fps.Grid.fits(storage(:,1),storage(:,3:5),8,6,item(1),position),return;end
   candidate.(from)(row,:)=[];
   candidate.Stash(end+1,:)=[item(1) page position];
   [ok,message]=obj.commit(candidate);
   if ok,message='已存入仓库';end
  end
  function [ok,message]=sellRaidItem(obj,from,row,catalog)
   candidate=obj.Data;
   item=candidate.(from)(row,:);
   value=catalog(item(1)).Value;
   candidate.(from)(row,:)=[];
   candidate.Wallet=candidate.Wallet+value;
   [ok,message]=obj.commit(candidate);
   if ok,message=sprintf('已出售 %s，到账 $%d',catalog(item(1)).Name,value);end
  end
  function [ok,message]=buyRaidStorage(obj,slots)
   candidate=obj.Data;
   ok=false;message='已拥有该保险箱或更大的型号';
   if slots==0
    if candidate.Pages>=64,message='仓库已达到页数上限';return;end
    amount=8000;candidate.Pages=candidate.Pages+1;
   else
    sizes=[0 2 4 6 9];prices=fps.RaidGear.casePrices();
    current=find(sizes==candidate.CaseSlots);
    if current==numel(sizes) || slots~=sizes(current+1)
     message='请逐级升级安全箱';return
    end
    amount=prices(current+1);candidate.CaseSlots=slots;
   end
   if amount>candidate.Wallet,message='余额不足';return;end
   candidate.Wallet=candidate.Wallet-amount;
   [ok,message]=obj.commit(candidate);
   if ok,message='购买成功';end
  end
  function [ok,message]=spend(obj,amount,raidGear)
   ok=false;message='余额不足';
   validateattributes(amount,{'numeric'},{'scalar','integer','nonnegative','finite'});
   if amount>obj.Data.Wallet,return;end
   candidate=obj.Data;candidate.Wallet=candidate.Wallet-amount;
   if nargin>2,candidate.RaidGear=raidGear;end
   [ok,message]=obj.commit(candidate);
  end
  function [ok,message]=sell(obj,id,quantity,catalog)
   candidate=obj.Data;name=catalog(id).Name;row=find(strcmp(candidate.Items(:,1),name),1);
   ok=false;message='物品不足，请重新选择';
   if isempty(row) || quantity<1 || quantity~=floor(quantity) || candidate.Items{row,2}<quantity,return;end
   amount=floor(catalog(id).Value*.65)*quantity;
   candidate.Items{row,2}=candidate.Items{row,2}-quantity;
   if candidate.Items{row,2}==0,candidate.Items(row,:)=[];end
   candidate.Wallet=candidate.Wallet+amount;[ok,message]=obj.commit(candidate);
   if ok,message=sprintf('已出售 %s ×%d，获得 $%d',name,quantity,amount);end
  end
  function [ok,message]=upgrade(obj)
   ok=false;message='仓库资金不足 $2000，或已经扩容';
   if obj.Data.Upgraded || obj.Data.Wallet<2000,return;end
   candidate=obj.Data;candidate.Wallet=candidate.Wallet-2000;candidate.Upgraded=true;
   [ok,message]=obj.commit(candidate);
   if ok,message='已永久升级背包至 32 格 / 35kg，下一次行动生效';end
  end
 end
end
