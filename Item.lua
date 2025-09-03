
local r=LibStub("AceAddon-3.0"):GetAddon("HonziLoot",true)if not r then return end;local H1Usb,ekSiBX=string,table;local oHa0sL,Iyf=CreateFrame,ItemLocation
local oZMqvxf=
C_Container and C_Container.GetContainerItemLink or GetContainerItemLink
local _3=C_Container and C_Container.GetContainerNumSlots or GetContainerNumSlots;local xC=r.Item
local A3ghOT=oHa0sL("GameTooltip","HonziLootItemTooltip",nil,"GameTooltipTemplate")A3ghOT:SetOwner(UIParent,"ANCHOR_NONE")
function xC:CreateFromContainer(Nuw,W)
local _OrzSuqJ=oZMqvxf(Nuw,W)if not _OrzSuqJ then return nil end
local N=xC:CreateForLink(_OrzSuqJ)N.location=Iyf:CreateFromBagAndSlot(Nuw,W)
N.guid=C_Item.GetItemGUID(N.location)N.isBound=C_Item.IsBound(N.location)return N end
function xC:CreateFromLocation(DGtFBz)if not DGtFBz.bagID or not DGtFBz.slotIndex then
return nil end;return
xC:CreateFromContainer(DGtFBz.bagID,DGtFBz.slotIndex)end
function xC:IsTradeable()if not self.location then return false end
A3ghOT:ClearLines()
A3ghOT:SetBagItem(self.location:GetBagAndSlot())
for H1h=1,A3ghOT:NumLines()do
local FPO5E=_G["HonziLootItemTooltipTextLeft"..H1h]:GetText()if
(H1Usb.find(FPO5E,H1Usb.format(BIND_TRADE_TIME_REMAINING,".*")))then return true end end;return false end
function xC:UpdateLocation()if not self.guid then return end;local S9=self.location;if
S9 and
C_Item.DoesItemExist(S9)and C_Item.GetItemGUID(S9)==self.guid then return end
self.location=self:LocationInInventory(function(S9)return
C_Item.GetItemGUID(S9)==self.guid end)end
function xC:LocationInInventory(oiEbCjEp)
local H5imU1Y=self.location or Iyf:CreateEmpty()
for E0=0,NUM_BAG_SLOTS do for ttC1Oy=1,_3(E0)do H5imU1Y:SetBagAndSlot(E0,ttC1Oy)
if
C_Item.DoesItemExist(H5imU1Y)and oiEbCjEp(H5imU1Y)then return H5imU1Y end end end;return nil end
function xC:Encode()return
ekSiBX.concat({self.link,self.info.status,self.info.minPrice,self.info.exp,self.info.winner,self.info.salePrice},r.SEPARATOR.ELEMENT)end