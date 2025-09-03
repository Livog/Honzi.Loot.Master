
local GiMT=LibStub("AceAddon-3.0"):GetAddon("HonziLoot",true)if not GiMT then return end
local c=LibStub("AceAddon-3.0"):GetAddon("HonziLootMaster")local OYyN=GiMT.Session;local x4uU,Z8OkBzjm=pairs,table
function OYyN:Contains(srOcpZF9)if not srOcpZF9 or
not srOcpZF9.guid then return false end
for aD,GI in x4uU(self.items)do if
GI.guid==srOcpZF9.guid then return GI end end;return false end
function OYyN:GetPotTotal()local RetXBDoR=(self.totalSales or 0)
for fi6No,o2JH7 in
x4uU(self.bids)do if not fi6No:GetSalePrice()then
RetXBDoR=RetXBDoR+ (o2JH7.price or 0)end end;return RetXBDoR end
function OYyN:StartBidding(W0E)local XbsJ={}local bod6Pr=GiMT:GetTimeRounded()local DzRPk=0
for fa4d,MuJXe2b in
x4uU(W0E or self.items)do
if MuJXe2b:GetStatus()==GiMT.STATUS.PENDING then
local pX0mAegC=MuJXe2b.os and
self.countdown or self.bidDuration;MuJXe2b:SetExpiration(bod6Pr+pX0mAegC)
MuJXe2b:SetStatus(GiMT.STATUS.BIDDING)XbsJ[fa4d]=MuJXe2b;DzRPk=DzRPk+1 end end;if DzRPk>0 then
self:FireMessage(GiMT.MESSAGE.ON_CHANGE)end;return XbsJ,DzRPk end
function OYyN:AddPendingItem(gWU,X3)if not gWU then return false end
if gWU.isBound and
not gWU:IsTradeable()then if not X3 then
GiMT:Error("Soulbound items can't be added to the loot session")end;return false end
if self:Contains(gWU)then if not X3 then
GiMT:Error("That item is already in the loot session!")end;return false end;local tjX=self:GetNextIndex()self.items[tjX]=gWU
gWU.session=self;gWU:SetMinPrice(c:GetDefaultMinBid(gWU))
gWU:SetStatus(GiMT.STATUS.PENDING)
self:FireMessage(GiMT.MESSAGE.ADD_ITEM,tjX,gWU)self:FireMessage(GiMT.MESSAGE.ON_CHANGE,tjX)return
true end
function OYyN:SellItem(wNnlftR2,p6TTneK,_hQlVTy)
if wNnlftR2:GetSalePrice()then self.totalSales=(self.totalSales or 0)-
wNnlftR2:GetSalePrice()end
self.totalSales=(self.totalSales or 0)+ (_hQlVTy or 0)self:AssignItem(wNnlftR2,p6TTneK,_hQlVTy)if(not p6TTneK or
not _hQlVTy)and self.log then
self.log:Write(wNnlftR2)end end
function OYyN:DeductItem(IA)self.totalSales=(self.totalSales or 0)-
(IA:GetSalePrice()or 0)if self.log then
self.log:Strike(IA)end end
function OYyN:UnassignItem(JD8u)self:DeductItem(JD8u)
JD8u.info.status=GiMT.STATUS.PENDING;JD8u.info.winner=nil;JD8u.info.salePrice=nil;self.assignments[JD8u]=
nil end
function OYyN:RemoveItemsWithoutLocation()local LmrW={}
for vSqtqE,hBu in x4uU(self.items)do
if hBu then hBu:UpdateLocation()end
if
not hBu or(hBu.guid and not hBu.location)then Z8OkBzjm.insert(LmrW,hBu)end end
for ELCuH=1,#LmrW do self:RemoveItem(LmrW[ELCuH])end end
function OYyN:EncodeItems(i68Z,NDSgNZ)local ES={}
for q4,DmC in x4uU(i68Z or self.items)do
if NDSgNZ or(DmC:GetStatus()~=
GiMT.STATUS.PENDING)then
Z8OkBzjm.insert(ES,q4)Z8OkBzjm.insert(ES,DmC:Encode())end end
if#ES>0 then
return Z8OkBzjm.concat(ES,GiMT.SEPARATOR.LIST_ELEMENT)else return GiMT.SEPARATOR.LIST_ELEMENT end end
function OYyN:EncodeBids()local r={}for ya6,uSIOO1c in x4uU(self.bids)do
Z8OkBzjm.insert(r,self:GetIndexOfItem(ya6))Z8OkBzjm.insert(r,uSIOO1c.player)
Z8OkBzjm.insert(r,uSIOO1c.price)end
if
#r>0 then
return Z8OkBzjm.concat(r,GiMT.SEPARATOR.LIST_ELEMENT)else return GiMT.SEPARATOR.LIST_ELEMENT end end