
local M7m3bQ=LibStub("AceAddon-3.0"):GetAddon("HonziLoot",true)if not M7m3bQ then return end
local ZV=LibStub("AceAddon-3.0"):GetAddon("HonziLootMaster")local gvJ={}gvJ.__index=gvJ;ZV.Master=gvJ
LibStub("AceHook-3.0"):Embed(gvJ)local JSD,x76zX2it,t0hRh=pairs,math,setmetatable;local i8,rpku0s,pLAiP=string,table,tonumber
local SYkzU0aR,kyDq,C5Fno,JJC=C_Timer,CreateFrame,GetUnitName,InCombatLockdown;local Tn2BkH,EjR=SendChatMessage,SendSystemMessage
local jmH=
C_Container and C_Container.UseContainerItem or UseContainerItem
function gvJ:Create()
local eh={filter=M7m3bQ.Filter:CreateComposite(),pendingAutoAddedItems={},tradingItems={},tradingPrice=0}t0hRh(eh,gvJ)eh.session=eh:CreateSession()
M7m3bQ:RegisterCallback(M7m3bQ.MESSAGE.BID_ITEM,function(Qv,Qv,TZMZf7mn,bhE,nWJ6)
eh:OnBidRequest(TZMZf7mn,pLAiP(bhE),pLAiP(nWJ6))end)
M7m3bQ:RegisterCallback(M7m3bQ.MESSAGE.OS_ITEM,function(X,X,rD9qq,A)
eh:OnOSRequest(rD9qq,pLAiP(A))end)
M7m3bQ:RegisterCallback(M7m3bQ.MESSAGE.SYNC_REQUEST,function(iErn7SFl,iErn7SFl,i0lPsi)eh:OnSyncRequest(i0lPsi)end)eh:SecureHook("ClickTradeButton")
eh:SecureHook("ContainerFrameItemButton_OnClick")
eh:SecureHook("ContainerFrameItemButton_OnModifiedClick")
if C_Container then
eh:SecureHook(C_Container,"PickupContainerItem")else eh:SecureHook("PickupContainerItem")end
ZV:RegisterEvent("ITEM_UNLOCKED",function(S82E5tOn,hVSL,pFrq_FJ6)eh:OnItemUnlocked(hVSL,pFrq_FJ6)end)
ZV:RegisterEvent("TRADE_SHOW",function()eh:OnTradeOpened()end)
ZV:RegisterEvent("TRADE_PLAYER_ITEM_CHANGED",function(X3V,HftOomE)eh:OnTradeItemChanged(HftOomE)end)
ZV:RegisterEvent("TRADE_CLOSED",function()eh:OnTradeClosed()end)
ZV:RegisterEvent("BAG_UPDATE_DELAYED",function()eh:OnInventoryUpdate()end)
ZV:RegisterEvent("CHAT_MSG_LOOT",function(a1yRLLhz,...)eh:OnLootMessage(...)end)
SYkzU0aR.NewTicker(1,function()eh:AssignExpiredItems()end)return eh end
function gvJ:CreateWindow()
local M6IzPAL2=M7m3bQ.GUI:CreateWindow("HonziLootMaster","HonziLoot Master - v"..ZV.version)M6IzPAL2.content.yOffset=-20
local zd=kyDq("Button",nil,M6IzPAL2.frame,"UIPanelButtonTemplate")zd:SetText("Clear All")
zd:SetPoint("TOPRIGHT",-16,-16)zd:SetSize(90,22)
zd:SetScript("OnClick",function()
self:OnClearButtonClicked()end)M6IzPAL2.clearButton=zd
local hpdk=kyDq("Button",nil,M6IzPAL2.frame,"UIPanelButtonTemplate")hpdk:SetText("Payout")
hpdk:SetPoint("RIGHT",zd,"LEFT",-4,0)hpdk:SetSize(90,22)
hpdk:SetScript("OnClick",function()
self:OnPayoutButtonClicked()end)
local L=kyDq("Button",nil,M6IzPAL2.frame,"UIPanelButtonTemplate")L:SetText("Start Bids")
L:SetPoint("TOPLEFT",16,-16)L:SetSize(90,22)
L:SetScript("OnClick",function()self:StartBidding()end)
local _B=kyDq("Button",nil,M6IzPAL2.frame,"UIPanelButtonTemplate")_B:SetText("Add Item")
_B:SetPoint("LEFT",L,"RIGHT",4,0)_B:SetSize(90,22)
_B:SetScript("OnClick",function()
ZV.GUI:ShowAddItemDialog(function(qGGe)
local OxOwTy=M7m3bQ.Item:CreateForLink(qGGe)
if OxOwTy then self.session:AddPendingItem(OxOwTy)end end)end)
local AX=M7m3bQ.SearchField:Create(M6IzPAL2.frame)AX:SetPlaceholderText("Search items")
AX:SetPoint("TOP",5,-20)AX:SetWidth(220)
AX:HookScript("OnTextChanged",function()self:ReloadTable()
self:UpdateStatusText()end)M6IzPAL2.searchField=AX
self.filter:AddFilter(AX:GetFilter())local cO=kyDq("Frame",nil,M6IzPAL2.frame)
cO:SetAllPoints(M6IzPAL2.content)M6IzPAL2.instructions=cO
local u=cO:CreateFontString(nil,"OVERLAY","GameFontNormalMed1")
u:SetText("Alt + Left-Click items in your inventory\nto add them to the loot session.")u:SetSize(300,100)u:SetJustifyH("CENTER")
u:SetPoint("CENTER",0,20)M6IzPAL2:DoLayout()return M6IzPAL2 end
function gvJ:Show()
if not self.window then self.window=self:CreateWindow()end;self.window:Show()self:ReloadTable()
self:UpdateStatusText()self:UpdateInstructions()end
function gvJ:Toggle()if self.window and self.window:IsShown()then
self:Hide()else self:Show()end end
function gvJ:Hide()if self.window then self.window:Hide()end end
function gvJ:UpdateStatusText()local RcsP5lq=self.window;if
not RcsP5lq or not RcsP5lq:IsShown()then return end;local BJw=self.session
local OHzq6p=BJw:GetItemCount(true)local pzo8uw0=BJw:GetPendingItemCount()
local NaH0es=RcsP5lq.table:GetRowCount()
RcsP5lq:SetStatusText("Total Items: "..OHzq6p)local pXpiLDd=nil;if pzo8uw0 >0 then
pXpiLDd=i8.format("(%d pending) ",pzo8uw0)end;if NaH0es<OHzq6p then local r=OHzq6p-NaH0es
pXpiLDd=(pXpiLDd or
"")..i8.format("(%d filtered) ",r)end
RcsP5lq.statustext2:SetText(pXpiLDd)
RcsP5lq.tipText:SetText("Total Pot: "..BJw:GetPotTotal())
RcsP5lq.tipText2:SetText("Total Due: "..BJw:GetBidTotal())end
function gvJ:UpdateInstructions()if
not self.window or not self.window:IsShown()then return end;if
self.session:GetItemCount(true)>0 then self.window.instructions:Hide()else
self.window.instructions:Show()end end
function gvJ:ReloadTable()if
not self.window or not self.window:IsShown()then return end;local rpku0s=self.window.table
local L=(rpku0s.status or
rpku0s.localstatus).scrollvalue;rpku0s:Clear()
for N,MXzQn in JSD(self.session.items)do
if
self.filter:Evaluate(MXzQn)then
rpku0s:CreateRow("HonziLootMasterItemRow",N,MXzQn,function(axEpXo,hvdk_S)
self:ConfigureItemRow(axEpXo,hvdk_S)end)end end;rpku0s:SetScroll(L)end
function gvJ:ConfigureItemRow(r,dZ0)r.image:SetTexture(dZ0.texture)
r.ilvlText:SetText(dZ0.ilvl)r.linkText:SetText(dZ0.link)local D=self.session
local twGWiU2,U8y,D0R9m=dZ0:GetWinner(),dZ0:GetSalePrice(),dZ0:GetMinPrice()local C,d4jqyfK=D:GetCurrentBidForItem(dZ0)
r:SetBids(D0R9m,U8y or d4jqyfK,twGWiU2 or C)
r:RegisterCallback(M7m3bQ.MESSAGE.COUNTDOWN_ITEM,function()
self:StartCountdownForItem(dZ0)end)
r:RegisterCallback(M7m3bQ.MESSAGE.ASSIGN_ITEM,function()self:AssignItem(dZ0)end)
r:RegisterCallback(M7m3bQ.MESSAGE.OPEN_BIDS,function()self:ReopenItem(dZ0)end)
r:RegisterCallback(M7m3bQ.MESSAGE.DELETE_ITEM,function()self:RemoveItem(dZ0)end)end
function gvJ:CreateSession()local QpS=M7m3bQ.Session:Create()
QpS.log=M7m3bQ.SessionLog:Create()QpS.bidLog=M7m3bQ.BidLog:Create()
self:SyncSessionPrefs(QpS)
QpS:RegisterCallback(M7m3bQ.MESSAGE.ADD_ITEM,function(tPOIE,tPOIE,ZmsSLEeB,O8)self:OnAddItem(ZmsSLEeB,O8)end)
QpS:RegisterCallback(M7m3bQ.MESSAGE.BID_ITEM,function(EWo_PW,EWo_PW,dvdi3Uc,q_,SY)
self:OnBidItemAccepted(dvdi3Uc,q_,SY)end)
QpS:RegisterCallback(M7m3bQ.MESSAGE.ASSIGN_ITEM,function(K0Y,K0Y,r,bp7L,A)self:OnAssignItem(r,bp7L,A)end)
QpS:RegisterCallback(M7m3bQ.MESSAGE.DELETE_ITEM,function(NbA,NbA,s,rM)self:OnDeleteItem(s,rM)end)
QpS:RegisterCallback(M7m3bQ.MESSAGE.ON_CHANGE,function(Z7z,Z7z,...)self:OnSessionChanged(...)end)return QpS end
function gvJ:SyncSessionPrefs(wAh0iKEM)
wAh0iKEM.minIncrement=ZV:GetPref("MinIncrement",100)wAh0iKEM.bidDuration=ZV:GetPref("BidDuration",300)
wAh0iKEM.countdown=ZV:GetPref("CountdownDuration",30)wAh0iKEM.name=ZV:GetPref("SessionName","HonziLoot")
wAh0iKEM.allowOS=ZV:GetPref("AllowOS",true)end
function gvJ:StartBidding(q458q1R8)local UJer=self.session
local wVZ1tTC,n6Nc0AR=UJer:StartBidding(q458q1R8)if not wVZ1tTC or n6Nc0AR==0 then return end
local sQ2B0gMA=UJer:EncodeItems(wVZ1tTC)self:SyncSessionPrefs(UJer)
M7m3bQ:Broadcast(M7m3bQ.MESSAGE.OPEN_BIDS,{sQ2B0gMA,UJer.minIncrement,UJer.bidDuration,UJer.countdown,UJer.name,
UJer.allowOS and 1 or 0})
M7m3bQ.client:OnOpenBids(M7m3bQ.player,sQ2B0gMA,UJer.minIncrement,UJer.bidDuration,UJer.countdown,UJer.name,UJer.allowOS)end
function gvJ:StartCountdownForItem(DxbBIP)if not DxbBIP or
DxbBIP:GetStatus()~=M7m3bQ.STATUS.BIDDING then return end
local cKSE2OWo=self.session:GetIndexOfItem(DxbBIP)if not cKSE2OWo then return end
local E1=M7m3bQ:GetTimeRounded()+self.session.countdown;DxbBIP:SetExpiration(E1)
M7m3bQ:Broadcast(M7m3bQ.MESSAGE.COUNTDOWN_ITEM,{cKSE2OWo,E1})
M7m3bQ.client:OnCountdownItem(M7m3bQ.player,cKSE2OWo,E1)end
function gvJ:AssignItem(RvkHH8NJ)local USBVDb=self.session
local srmui,SqbK=USBVDb:GetCurrentBidForItem(RvkHH8NJ)USBVDb:SellItem(RvkHH8NJ,srmui,SqbK)end
function gvJ:AssignExpiredItems()local bnb5rzxy=self.session;local T=M7m3bQ:GetTime()
for NZ,KMT_D7PT in
JSD(bnb5rzxy.items)do local dbh93OU=KMT_D7PT:GetExpiration()
if
dbh93OU and dbh93OU<=T and
KMT_D7PT:GetStatus()==M7m3bQ.STATUS.BIDDING then self:AssignItem(KMT_D7PT)end end end
function gvJ:ReloadItem(lxr)local SGHJ2sR0=self.session:GetIndexOfItem(lxr)if SGHJ2sR0 and
self.window and self.window:IsShown()then
self.window.table:ReloadRowAtIndex(SGHJ2sR0,lxr)end end
function gvJ:ReopenItem(L)local XAv_eIc=self.session:GetIndexOfItem(L)if
not XAv_eIc then return end;self.session:UnassignItem(L)
self:StartBidding({[XAv_eIc]=L})end
function gvJ:RemoveItem(rNlb)local Pxwf=self.session
if
rNlb:GetStatus()==M7m3bQ.STATUS.ASSIGNED then
ZV.GUI:ShowRemoveItemDialog(rNlb,function()Pxwf:DeductItem(rNlb)
Pxwf:RemoveItem(rNlb)end,function()Pxwf:RemoveItem(rNlb)end)else Pxwf:RemoveItem(rNlb)end end
function gvJ:ProcessAutoAddedItems()local JOK3,JXEXK=1,#self.pendingAutoAddedItems
for OMI=1,JXEXK do
local ZAonFphd=self.pendingAutoAddedItems[OMI]local mcuBTvu=false
if ZAonFphd then
M7m3bQ.Item:LocationInInventory(function(t)
local tZ=M7m3bQ.Item:CreateFromLocation(t)
if
tZ.id==ZAonFphd.id and self.session:AddPendingItem(tZ,true)then
M7m3bQ:Info("Added",tZ.link,"to the loot session")mcuBTvu=true;return true end;return false end)else mcuBTvu=true end
if mcuBTvu then self.pendingAutoAddedItems[OMI]=nil else
if OMI~=JOK3 then
self.pendingAutoAddedItems[JOK3]=ZAonFphd;self.pendingAutoAddedItems[OMI]=nil end;JOK3=JOK3+1 end end end
function gvJ:OnAddItem(h3ihD,PV)
if self.window and self.window:IsShown()then
self.window.table:CreateRow("HonziLootMasterItemRow",h3ihD,PV,function(mN1Psto,fM08d)
self:ConfigureItemRow(mN1Psto,fM08d)end)end end
function gvJ:OnDeleteItem(R9ti6,U_6tyN8)
if U_6tyN8 and
U_6tyN8:GetStatus()~=M7m3bQ.STATUS.PENDING then
M7m3bQ:Broadcast(M7m3bQ.MESSAGE.DELETE_ITEM,R9ti6)
M7m3bQ.client:OnDeleteItem(M7m3bQ.player,R9ti6)end;if self.window and self.window:IsShown()then
self.window.table:DeleteRowAtIndex(R9ti6)end end
function gvJ:OnBidItemAccepted(P,JN7D7,L)local UdiO=self.session:GetIndexOfItem(P)if
not UdiO then return end
self.session.bidLog:Write(P,JN7D7,L)
M7m3bQ:Broadcast(M7m3bQ.MESSAGE.BID_ITEM_ACCEPTED,{UdiO,JN7D7,L})
M7m3bQ.client:OnBidItemRemote(M7m3bQ.player,UdiO,JN7D7,L)self:ReloadItem(P)self:UpdateStatusText()end
function gvJ:OnAssignItem(O0ojaM,_Qq,ND)local w=self.session:GetIndexOfItem(O0ojaM)if
not w then return end
M7m3bQ:Broadcast(M7m3bQ.MESSAGE.ASSIGN_ITEM,{w,_Qq,ND})
M7m3bQ.client:OnAssignItem(M7m3bQ.player,w,_Qq,ND)self:ReloadItem(O0ojaM)
local U4OQ=_Qq and
i8.format("%s to %s for %dg",O0ojaM.link,_Qq,ND)or i8.format("%s went unsold",O0ojaM.link)local BzZGaoe=true
if _Qq and ZV:GetPref("AnnounceAssign")then
local hzW_=ZV:GetPref("AnnounceChannel")
if
(
hzW_=="GUILD"or hzW_=="OFFICER"or hzW_=="RAID"or hzW_=="RAID_WARNING")then Tn2BkH(U4OQ,hzW_)BzZGaoe=false elseif hzW_ and hzW_:len()>0 then Tn2BkH(U4OQ,"CHANNEL",
nil,GetChannelName(hzW_))
BzZGaoe=false end end;if BzZGaoe then EjR(U4OQ)end end
function gvJ:OnBidRequest(gnhXLZ,e4X,P)local Sj=self.session:GetItemAtIndex(e4X)if not Sj then
return end
if
self.session:RegisterBid(Sj,gnhXLZ,P)and Sj:GetExpiration()<
M7m3bQ:GetTime()+self.session.countdown then self:StartCountdownForItem(Sj)end end
function gvJ:OnOSRequest(JIIeQqY,fmUvSrh,YOMVN60Q)local Z4b9=self.session
local Qcf=Z4b9:GetItemAtIndex(fmUvSrh)if not Qcf then return end
if not Z4b9:AllowOSForItem(Qcf)then return end;if
Qcf.os or Qcf:GetStatus()~=M7m3bQ.STATUS.ASSIGNED or Z4b9:GetCurrentBidForItem(Qcf)then
return end;local uqSwjw=x76zX2it.ceil(
Qcf:GetMinPrice()/2)Qcf.os=true
Qcf.info.status=M7m3bQ.STATUS.PENDING;Qcf.info.minPrice=uqSwjw
self:StartBidding({[fmUvSrh]=Qcf})self:OnBidRequest(JIIeQqY,fmUvSrh,uqSwjw)end
function gvJ:OnSyncRequest(G3WPFU2)local WNFeLwD=self.session
if WNFeLwD:GetItemCount()==0 then return end
M7m3bQ:Whisper(M7m3bQ.MESSAGE.SYNC_RESPONSE,{WNFeLwD:EncodeItems(),WNFeLwD:EncodeBids(),WNFeLwD.minIncrement,WNFeLwD.bidDuration,WNFeLwD.countdown,WNFeLwD.name,
WNFeLwD.allowOS and 1 or 0},G3WPFU2)end
function gvJ:OnClearButtonClicked()
self.window.searchField:SetText("")local _=self.session;_.totalSales=0;_:Clear()
M7m3bQ:Broadcast(M7m3bQ.MESSAGE.DELETE_ALL_ITEMS)
M7m3bQ.client:OnDeleteAllItems(M7m3bQ.player)if(_.log and _.log:Count()>0)or(_.bidLog and
_.bidLog:Count()>0)then
ZV.GUI:ShowRemoveItemDialog(
nil,function()_.log:Clear()_.bidLog:Clear()end)end end
function gvJ:OnPayoutButtonClicked()if not self.payouts then
self.payouts=ZV.Payouts:Create(self.session)end;self.payouts:Show()end
function gvJ:OnSessionChanged(m6WP)if not m6WP then self:ReloadTable()end
self:UpdateStatusText()self:UpdateInstructions()end
function gvJ:OnLootMessage(Rq,...)if not ZV:GetPref("AutoAdd")then return end
local XinMH=select(4,...)if XinMH~=M7m3bQ.player then return end
local MVuxrW=Rq:match(
LOOT_ITEM_SELF:sub(1,-4)..".*(|c%x+|Hitem:.+|r)")if not MVuxrW then return end
local N9VL1G0=M7m3bQ.Item:CreateForLink(MVuxrW)if N9VL1G0.quality>=4 then
rpku0s.insert(self.pendingAutoAddedItems,N9VL1G0)end end
function gvJ:OnInventoryUpdate()if ZV:GetPref("AutoAdd")then
self:ProcessAutoAddedItems()end;if ZV:GetPref("AutoRemove",true)then
self.session:RemoveItemsWithoutLocation()end end;function gvJ:OnItemUnlocked(DZMxp,xN4)local x33kr7Z=self.cursor
if x33kr7Z and x33kr7Z.bag==DZMxp and
x33kr7Z.slot==xN4 then self.cursor=nil end end
function gvJ:ContainerFrameItemButton_OnModifiedClick(Bp,gY9)if
ACTIVE_CHAT_EDIT_BOX then return end;if
not IsAltKeyDown()or gY9 ~="LeftButton"then return end
local s6TSMEu,VicEk=Bp:GetParent():GetID(),Bp:GetID()
local z=M7m3bQ.Item:CreateFromContainer(s6TSMEu,VicEk)self.session:AddPendingItem(z)end
function gvJ:PickupContainerItem(a0WSMeEz,W)
local HaW4uZ=M7m3bQ.Item:CreateFromContainer(a0WSMeEz,W)HaW4uZ=self.session:Contains(HaW4uZ)
if not HaW4uZ then return end;self.cursor={bag=a0WSMeEz,slot=W,item=HaW4uZ}end
function gvJ:OnTradeOpened()if
not self.window or not TradeFrame:IsShown()then return end;local Nl=C5Fno("npc",true)
local ns=self.session:GetItemsAssignedToPlayer(Nl)local nTVxRaMs=#ns;if self.payouts and
(nTVxRaMs==0 or ZV:GetPref("ForcePayout"))then
self.payouts:OnTradeOpened(Nl)end
if nTVxRaMs==0 then return end;if JJC()then
M7m3bQ:Info("Auto-trading is disabled during combat.")return end;local DBpb,bJq=1,1
while DBpb<=nTVxRaMs and
bJq<=MAX_TRADABLE_ITEMS do local aq=ns[DBpb]DBpb=DBpb+1
aq:UpdateLocation()
if aq.location and aq.guid then self.tradingItems[bJq]=aq
self.tradingPrice=
self.tradingPrice+ (aq:GetSalePrice()or 0)local mEr,wibm_=aq.location:GetBagAndSlot()SYkzU0aR.After((bJq-1)*0.05,function()
jmH(mEr,wibm_)end)
bJq=bJq+1 end end;self:SendTradeAmountDue()end
function gvJ:OnTradeItemChanged(aWfxV)
local XT=_G["TradePlayerItem"..aWfxV.."ItemButton"]if not XT or not XT.hasItem then self.tradingItems[aWfxV]=nil elseif not
self.tradingItems[aWfxV]then
self.tradingItems[aWfxV]={time=GetTime()}end
local zp=0;for NbcLW5X,PjxT in JSD(self.tradingItems)do
zp=zp+ (
PjxT.GetSalePrice and PjxT:GetSalePrice()or 0)end
local H0=TradeFrame.honziLootPriceText
if not H0 then
H0=TradeFrame:CreateFontString(nil,"OVERLAY","GameFontNormal")H0:SetPoint("RIGHT",TradeRecipientMoneyInset,-8,0)
H0:SetPoint("BOTTOM",TradeRecipientMoneyInset,"TOP",0,2)TradeFrame.honziLootPriceText=H0 end
if zp>0 then H0:SetText("Owed: "..zp)H0:Show()else H0:Hide()end;self.tradingPrice=zp;if self.tradingItems[aWfxV]==nil then
self:SendTradeAmountDue()end end
function gvJ:OnTradeClosed()for G1ezgQm8,k_O9Nida in JSD(self.tradingItems)do
self.tradingItems[G1ezgQm8]=nil end;self.tradingPrice=0
local e8i=TradeFrame.honziLootPriceText;if e8i then e8i:Hide()end end
function gvJ:ClickTradeButton(Rs636)if self.cursor then
self:ReconcileTradedItem(self.cursor.item,Rs636)self.cursor=nil end end
function gvJ:ContainerFrameItemButton_OnClick(E6i69,vd2)if
vd2 =="LeftButton"or not TradeFrame:IsShown()then return end
local FFQlaOrq,y=E6i69:GetParent():GetID(),E6i69:GetID()
local HomddC4p=M7m3bQ.Item:CreateFromContainer(FFQlaOrq,y)HomddC4p=self.session:Contains(HomddC4p)
if not HomddC4p then return end;self:ReconcileTradedItem(HomddC4p)end
function gvJ:ReconcileTradedItem(kS,WGYPLh)
if not WGYPLh then for hMrJUq,uu in JSD(self.tradingItems)do
if uu.time and
x76zX2it.abs(GetTime()-uu.time)<0.1 then WGYPLh=hMrJUq;break end end end;if not WGYPLh then return end;local kor3zlh=self.tradingItems[WGYPLh]if
not kor3zlh then return end
if kor3zlh.time and
x76zX2it.abs(GetTime()-kor3zlh.time)<0.1 then
self.tradingItems[WGYPLh]=kS;self:OnTradeItemChanged(WGYPLh)
self:SendTradeAmountDue()end end
function gvJ:SendTradeAmountDue()if not TradeFrame:IsShown()or
not M7m3bQ.MESSAGE.GOLD_DUE then return end
M7m3bQ:Whisper(M7m3bQ.MESSAGE.GOLD_DUE,{self.tradingPrice},C5Fno("npc",true))end