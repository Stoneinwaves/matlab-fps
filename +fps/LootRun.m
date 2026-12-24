classdef LootRun < handle
 properties (SetAccess=private)
  Catalog
  ActiveIds
  Compact = false
  Points
  Types
  Contents
  Searched
  Concealed={}
  Inventory=zeros(0,2)
  GridEnabled=false
  GridPositions=zeros(0,3)
  SourcePositions={}
  SourceRows=[]
  GridCols=6
  GridRows=4
  BagTier=0
  BagMask=[]
  MaxSlots=24
  MaxWeight=25
  RaidV2=false
  SafeSlots=0
  SafeInventory=zeros(0,2)
  SafePositions=zeros(0,3)
 end
 methods
  function obj=LootRun(nav,spawn,seed,fullMap,compact,bSafe)
   raid=nargin>4 && isequal(compact,'raid');
   obj.RaidV2=raid && nargin>5;
   obj.Catalog=fps.lootCatalog(raid);rngLocal=RandStream('mt19937ar','Seed',seed);
   obj.ActiveIds=1:numel(obj.Catalog);
   if raid
    obj.ActiveIds=[27 28 29 30 31 32 58 59 60 61 69 70 71 72 73 74 87 88 94 98:104];
    if obj.RaidV2
     obj.ActiveIds=[27 28 31 32 69 70 71 72 73 87 88 93 94 98:108];
     for id=obj.ActiveIds,obj.Catalog(id).Stack=1;end
    end
   elseif nargin>4 && compact
    obj.Compact=true;
    % Preserve original catalog IDs, image cells and names in older saves.
    % Medical 5 / armor 3 / electronics 7 / valuables 7 / documents 2.
    obj.ActiveIds=[1 4 87 88 89 48 93 94 24 25 27 28 30 31 98 66 67 69 70 71 72 99 59 100];
   end
   start=nav.nearest(spawn-[0 0 1.62]);component=nav.Components;
   candidates=find(component'==component(start));p=nav.Points(candidates,:);
   distances=vecnorm(p-(spawn-[0 0 1.62]),2,2);
   if obj.RaidV2
    [~,first]=min(abs(distances-3.8));selected=first;
   else
    [~,first]=min(abs(distances-2.8));selected=first;
   end
   % Spread fixed markers across reachable floor points, not random walls.
   limit=36;spacing=3.5;
   if nargin>3 && fullMap,limit=72;spacing=6;end
   if raid,limit=16;spacing=9;end
   while numel(selected)<limit
    nearest=inf(size(p,1),1);
    for j=selected, nearest=min(nearest,vecnorm(p-p(j,:),2,2));end
    if obj.RaidV2,nearest(distances<12)=-inf;end
    [distance,next]=max(nearest);
    if distance<spacing, break;end
    selected(end+1)=next; %#ok<AGROW>
   end
   obj.Points=p(selected,:);n=numel(selected);
   if obj.RaidV2
    clear=vecnorm(obj.Points-bSafe,2,2)>=8;
    obj.Points=[obj.Points(clear,:);bSafe];
    n=size(obj.Points,1);
   end
   names={'工具箱','军需箱','医疗箱','电子柜','保险柜','食品箱','文件柜','旅行包'};
   categories={'工具','军需','医疗','电子','贵重','食品','文件','杂物'};
   if raid
    names={'保险柜','电子柜','文件柜','医疗箱'};
    categories={'贵重','电子','文件','医疗'};
   end
   if obj.RaidV2,names={'保险箱','急救箱','军需物资箱'};end
   if obj.Compact
    names={'医疗箱','军需箱','电子柜','保险柜','文件柜'};
    categories={'医疗','军需','电子','贵重','文件'};
   end
   obj.Types=names(1+mod(0:n-1,numel(names)));obj.Searched=false(1,n);obj.Contents=cell(1,n);
   if obj.RaidV2,obj.Types{n}='电子保险箱';end
   tiers=[.50 .26 .14 .065 .028 .007];
   for site=1:n
    if obj.RaidV2
     kind=obj.Types{site};
     if strcmp(kind,'急救箱'),pool=[87 88];
     elseif strcmp(kind,'军需物资箱'),pool=[93 94];
     elseif strcmp(kind,'电子保险箱'),pool=[100 102:104];
     else
      rate=rand(rngLocal);
      if rate<.10,tier=6;
      elseif rate<.30,tier=5;
      else,tier=4;end
      valuables=setdiff(obj.ActiveIds,[87 88 93 94]);
      pool=valuables([obj.Catalog(valuables).Tier]==tier);
     end
     if any(strcmp(kind,{'保险箱','电子保险箱'})) && numel(pool)>=2 && all(ismember([105 106],pool))
      if rand(rngLocal)<.20,pool=[105 106];else,pool=setdiff(pool,[105 106]);end
     end
     obj.Contents{site}=[pool(randi(rngLocal,numel(pool))) 1];
     continue
    end
    if raid
     category=categories{1+mod(site-1,numel(categories))};
     pool=obj.ActiveIds(strcmp({obj.Catalog(obj.ActiveIds).Category},category));
     if strcmp(category,'医疗'),pool=[pool 94];end
     rare=pool([obj.Catalog(pool).Tier]==6);
     regular=setdiff(pool,rare,'stable');
     if isempty(rare),rare=regular;end
     if rand(rngLocal)<.23 || site==5,first=rare(randi(rngLocal,numel(rare)));
     else,first=regular(randi(rngLocal,numel(regular)));end
     second=setdiff(pool,first,'stable');
     items=[first 1];
     if ~isempty(second) && rand(rngLocal)<.66
      items(end+1,:)=[second(randi(rngLocal,numel(second))) 1];
     end
     obj.Contents{site}=items;
     continue
    end
    if obj.Compact,count=randi(rngLocal,[3 4]);else,count=randi(rngLocal,[3 7]);end
    items=zeros(count,2);category=categories{1+mod(site-1,numel(categories))};
    for k=1:count
     if obj.Compact
      pool=obj.ActiveIds(strcmp({obj.Catalog(obj.ActiveIds).Category},category));
      if isempty(pool) || rand(rngLocal)<.18,pool=obj.ActiveIds;end
      available=unique([obj.Catalog(pool).Tier]);weights=tiers(available);weights=weights/sum(weights);
      tier=available(find(rand(rngLocal)<=cumsum(weights),1));
      eligible=pool([obj.Catalog(pool).Tier]==tier);
     else
      tier=find(rand(rngLocal)<=cumsum(tiers),1);
      eligible=find([obj.Catalog.Tier]==tier & strcmp({obj.Catalog.Category},category));
      if isempty(eligible) || rand(rngLocal)<.18,eligible=find([obj.Catalog.Tier]==tier);end
     end
     id=eligible(randi(rngLocal,numel(eligible)));
     qty=1;if tier<=2,qty=randi(rngLocal,[1 min(3,obj.Catalog(id).Stack)]);end
     items(k,:)=[id qty];
    end
    if obj.Compact
     ids=unique(items(:,1));contents=zeros(numel(ids),2);
     for k=1:numel(ids),contents(k,:)=[ids(k) sum(items(items(:,1)==ids(k),2))];end
     items=contents;
    end
    obj.Contents{site}=items;
   end
  end
  function reveal(obj,site),obj.Searched(site)=true;end
  function concealContents(obj)
   obj.Concealed=cellfun(@(contents)true(size(contents,1),1),obj.Contents,'UniformOutput',false);
  end
  function yes=isConcealed(obj,site,row)
   yes=~isempty(obj.Concealed) && site>0 && obj.Concealed{site}(row);
  end
  function identify(obj,site,row)
   if obj.Searched(site) && obj.isConcealed(site,row),obj.Concealed{site}(row)=false;end
  end
  function [weight,value]=totals(obj)
   weight=0;value=0;
   for k=1:size(obj.Inventory,1)
    item=obj.Catalog(obj.Inventory(k,1));quantity=obj.Inventory(k,2);
    weight=weight+item.Weight*quantity;value=value+item.Value*quantity;
   end
  end
  function [count,message]=take(obj,site,row,placement)
   if nargin<4,placement=[];end
   count=0;message='物资已取空';
   if ~obj.Searched(site),message='请先完成搜索';return;end
   items=obj.Contents{site};
   if row<1 || row>size(items,1),return;end
   if obj.isConcealed(site,row),message='请先点击斜纹格鉴定物品';return;end
   id=items(row,1);quantity=items(row,2);item=obj.Catalog(id);
   [weight,~]=obj.totals();
   for k=1:quantity
    if weight+item.Weight>obj.MaxWeight+1e-9,break;end
    slot=find(obj.Inventory(:,1)==id & obj.Inventory(:,2)<item.Stack,1);
    if obj.GridEnabled && ~isempty(placement)
     slot=[];
     for j=1:size(obj.Inventory,1)
      if isequal(obj.GridPositions(j,1:2),placement(1:2)) && obj.Inventory(j,1)==id && obj.Inventory(j,2)<item.Stack,slot=j;break;end
     end
    end
    if isempty(slot)
     if size(obj.Inventory,1)>=obj.MaxSlots,break;end
     if obj.GridEnabled
      p=placement;if isempty(p),p=obj.freeBagSlot(id);end
      if isempty(p) || ~obj.bagFits(id,p),message='背包网格放不下';break;end
      obj.GridPositions(end+1,:)=p;
     end
     obj.Inventory(end+1,:)=[id 0];slot=size(obj.Inventory,1);
    end
    obj.Inventory(slot,2)=obj.Inventory(slot,2)+1;count=count+1;weight=weight+item.Weight;
   end
   if count>0
    items(row,2)=quantity-count;
    if items(row,2)==0
     items(row,:)=[];if obj.GridEnabled,obj.SourcePositions{site}(row,:)=[];end
     if ~isempty(obj.Concealed),obj.Concealed{site}(row)=[];end
    end
    obj.Contents{site}=items;message=sprintf('已收取 %s ×%d',item.Name,count);
   else,message='背包格数或负重已满';end
  end
  function [count,message]=takeAll(obj,site,prioritize)
   count=0;row=1;message='没有可收取的物资';
   if ~obj.Searched(site),message='请先完成搜索';return;end
   if nargin>2 && prioritize && isempty(obj.Concealed) && ~isempty(obj.Contents{site})
    items=obj.Contents{site};ids=items(:,1);
    score=[obj.Catalog(ids).Value]./max(.01,[obj.Catalog(ids).Weight]);
    [~,order]=sort(score,'descend');obj.Contents{site}=items(order,:);
    if obj.GridEnabled,obj.SourcePositions{site}=obj.SourcePositions{site}(order,:);end
   end
   while row<=size(obj.Contents{site},1)
    [taken,info]=obj.take(site,row);count=count+taken;message=info;
    if taken==0,row=row+1;end
   end
   if count>0,message=sprintf('已收取 %d 件；剩余物品保留在搜索点',count);
   elseif ~isempty(obj.Concealed) && any(obj.Concealed{site}),message='请逐件点击斜纹格完成鉴定';end
  end
  function sortInventory(obj,mode)
   if isempty(obj.Inventory),return;end
   ids=obj.Inventory(:,1);catalog=obj.Catalog;
   switch mode
    case 'value',[~,order]=sort([catalog(ids).Value].*obj.Inventory(:,2)','descend');
    case 'tier',[~,order]=sort([catalog(ids).Tier],'descend');
    case 'weight',[~,order]=sort([catalog(ids).Weight].*obj.Inventory(:,2)','descend');
    otherwise,[~,order]=sort({catalog(ids).Name});
   end
   obj.Inventory=obj.Inventory(order,:);
   if obj.GridEnabled,obj.GridPositions=obj.GridPositions(order,:);end
  end
  function message=putBack(obj,site,row,placement)
   message='请先选择物品并打开容器';
   if site<1 || site>numel(obj.Contents) || ~obj.Searched(site) || row<1 || row>size(obj.Inventory,1),return;end
   if nargin<4,placement=[];end
   item=obj.Inventory(row,:);contents=obj.Contents{site};existing=find(contents(:,1)==item(1),1);
   if obj.GridEnabled
    positions=obj.SourcePositions{site};
    if ~isempty(placement)
     existing=[];
     for j=1:size(contents,1)
      if isequal(positions(j,1:2),placement(1:2)) && contents(j,1)==item(1),existing=j;break;end
     end
    end
    if obj.RaidV2,existing=[];end
    if isempty(existing)
     p=placement;
     if isempty(p)
      p=fps.Grid.find(contents(:,1),positions,6,obj.SourceRows(site),item(1));
      while isempty(p) && obj.SourceRows(site)<48
       obj.SourceRows(site)=obj.SourceRows(site)+2;p=fps.Grid.find(contents(:,1),positions,6,obj.SourceRows(site),item(1));
      end
     end
     if isempty(p) || ~fps.Grid.fits(contents(:,1),positions,6,obj.SourceRows(site),item(1),p),message='容器目标格放不下，物品保留原位';return;end
     positions(end+1,:)=p;
    end
    obj.SourcePositions{site}=positions;
   end
   if obj.RaidV2 || isempty(existing),contents(end+1,:)=item;else,contents(existing,2)=contents(existing,2)+item(2);end
   obj.Contents{site}=contents;obj.Inventory(row,:)=[];
   if ~isempty(obj.Concealed),obj.Concealed{site}(end+1,1)=false;end
   if obj.GridEnabled,obj.GridPositions(row,:)=[];end
   message='已放入容器';
  end
  function enableGrid(obj)
   obj.GridEnabled=true;obj.GridCols=6;if obj.MaxSlots==32,obj.GridCols=8;end
   obj.GridPositions=fps.Grid.pack(obj.Inventory(:,1),obj.GridCols,4);
   obj.SourcePositions=cell(size(obj.Contents));obj.SourceRows=6*ones(size(obj.Contents));
   for site=1:numel(obj.Contents)
    obj.SourcePositions{site}=fps.Grid.pack(obj.Contents{site}(:,1),6,6);
    while isempty(obj.SourcePositions{site}) && ~isempty(obj.Contents{site})
     obj.SourceRows(site)=obj.SourceRows(site)+2;
     obj.SourcePositions{site}=fps.Grid.pack(obj.Contents{site}(:,1),6,obj.SourceRows(site));
    end
   end
  end
  function yes=moveGrid(obj,inventory,site,row,p)
   if inventory,items=obj.Inventory;positions=obj.GridPositions;cols=obj.GridCols;rows=obj.GridRows;
   else,items=obj.Contents{site};positions=obj.SourcePositions{site};cols=6;rows=obj.SourceRows(site);end
   yes=row>=1 && row<=size(items,1) && fps.Grid.fits(items(:,1),positions,cols,rows,items(row,1),p,row);
   if ~inventory && yes,yes=~obj.isConcealed(site,row);end
   if inventory && yes,yes=obj.bagFits(items(row,1),p,row);end
   if ~yes,return;end
   positions(row,:)=p;
   if inventory,obj.GridPositions=positions;else,obj.SourcePositions{site}=positions;end
  end
  function setCapacity(obj,slots,weight)
   assert(slots>=24 && slots<=48 && weight>=25 && weight<=60);
   obj.MaxSlots=slots;obj.MaxWeight=weight;
  end
  function yes=setRaidBag(obj,tier)
   mask=fps.RaidGear.bag(tier);
   yes=all(arrayfun(@(row)fps.RaidGear.fits(mask,obj.Inventory(row,1),obj.GridPositions(row,:)),1:size(obj.Inventory,1)));
   if ~yes,return;end
   obj.BagTier=tier;obj.BagMask=mask;obj.GridCols=size(mask,2);obj.GridRows=size(mask,1);
   obj.MaxSlots=nnz(mask);limits=[12 25 45 65];obj.MaxWeight=limits(tier+1);
  end
  function yes=bagFits(obj,id,pos,ignore)
   if nargin<4,ignore=0;end
   yes=fps.Grid.fits(obj.Inventory(:,1),obj.GridPositions,obj.GridCols,obj.GridRows,id,pos,ignore);
   if yes && ~isempty(obj.BagMask),yes=fps.RaidGear.fits(obj.BagMask,id,pos);end
  end
  function pos=freeBagSlot(obj,id)
   if isempty(obj.BagMask)
    pos=fps.Grid.find(obj.Inventory(:,1),obj.GridPositions,obj.GridCols,obj.GridRows,id);return
   end
   pos=[];
   for rotation=0:1
    for row=1:obj.GridRows
     for col=1:obj.GridCols
      trial=[col row rotation];
      if obj.bagFits(id,trial),pos=trial;return;end
     end
    end
   end
  end
  function [yes,message]=stageSupply(obj,id,position,authorize,toSafe)
   yes=false;message='只能携带急救和修甲消耗品';
   item=obj.Catalog(id);
   if ~ismember(item.Effect,{'heal','armor'}),return;end
   if nargin<5,toSafe=false;end
   if toSafe
    dims=fps.RaidGear.caseSize(obj.SafeSlots);
    if isempty(position) || ~fps.Grid.fits(obj.SafeInventory(:,1),obj.SafePositions,dims(1),dims(2),id,position)
     message='保险箱没有可用格子';return
    end
    if ~authorize(),message='余额不足或存档写入失败';return;end
    obj.SafeInventory(end+1,:)=[id 1];obj.SafePositions(end+1,:)=position;
    yes=true;message=['已装入保险箱：' item.Name];return
   end
   if isempty(position),position=obj.freeBagSlot(id);end
   if isempty(position) || ~obj.bagFits(id,position) || obj.totals()+item.Weight>obj.MaxWeight
    message='没有可用格子或背包超重';return
   end
   if ~authorize(),message='余额不足或存档写入失败';return;end
   obj.Inventory(end+1,:)=[id 1];obj.GridPositions(end+1,:)=position;
   yes=true;message=['已装入 ' item.Name];
  end
  function setSafeSlots(obj,slots)
   assert(ismember(slots,[0 2 4 6 9]));obj.SafeSlots=slots;
  end
  function [ok,message]=placeSafe(obj,row,fromBag,toBag,position)
   if ~fromBag && ~toBag
    dims=fps.RaidGear.caseSize(obj.SafeSlots);
    ok=fps.Grid.fits(obj.SafeInventory(:,1),obj.SafePositions,dims(1),dims(2), ...
     obj.SafeInventory(row,1),position,row);
    message='目标越界或重叠';
    if ok,obj.SafePositions(row,:)=position;message='已移动物品';end
   else
    [ok,message]=obj.transferSafe(row,toBag==false,position);
   end
  end
  function [ok,message]=transferSafe(obj,row,toSafe,position)
   ok=false;message='没有可转移的物品';
   if toSafe
    source=obj.Inventory;target=obj.SafeInventory;positions=obj.SafePositions;
    dims=fps.RaidGear.caseSize(obj.SafeSlots);columns=dims(1);rows=dims(2);
   else
    source=obj.SafeInventory;target=obj.Inventory;positions=obj.GridPositions;
    columns=obj.GridCols;rows=obj.GridRows;
   end
   if row<1 || row>size(source,1),return;end
   item=source(row,:);
   if ~toSafe
    weight=obj.totals();
    if weight+obj.Catalog(item(1)).Weight>obj.MaxWeight,message='背包超重';return;end
   end
   if nargin<4 && ~toSafe
    place=obj.freeBagSlot(item(1));
   elseif nargin<4
    place=fps.Grid.find(target(:,1),positions,columns,rows,item(1));
   else
    place=[];
    if fps.Grid.fits(target(:,1),positions,columns,rows,item(1),position),place=position;end
   end
   if ~toSafe && ~isempty(place) && ~obj.bagFits(item(1),place)
    if nargin<4,place=obj.freeBagSlot(item(1));else,place=[];end
   end
   if isempty(place),message='目标空间不足';return;end
   if toSafe
    obj.SafeInventory(end+1,:)=item;obj.SafePositions(end+1,:)=place;obj.drop(row);
   else
    obj.Inventory(end+1,:)=item;obj.GridPositions(end+1,:)=place;
    obj.SafeInventory(row,:)=[];obj.SafePositions(row,:)=[];
   end
   ok=true;message='物品已转移';
  end
  function clearInventory(obj)
   obj.Inventory=zeros(0,2);obj.GridPositions=zeros(0,3);
   obj.SafeInventory=zeros(0,2);obj.SafePositions=zeros(0,3);
  end
  function remove(obj,row)
   if row<1 || row>size(obj.Inventory,1),return;end
   obj.Inventory(row,2)=obj.Inventory(row,2)-1;
   if obj.Inventory(row,2)<=0
    obj.Inventory(row,:)=[];if obj.GridEnabled,obj.GridPositions(row,:)=[];end
   end
  end
  function drop(obj,row)
   if row>=1 && row<=size(obj.Inventory,1)
    obj.Inventory(row,:)=[];if obj.GridEnabled,obj.GridPositions(row,:)=[];end
   end
  end
 end
end
