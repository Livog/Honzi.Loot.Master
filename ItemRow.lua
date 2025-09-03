local C,g3="HonziLootMasterItemRow",20
local _Q62xn=LibStub and LibStub("AceGUI-3.0",true)
local HUkTr8Y=LibStub("AceAddon-3.0"):GetAddon("HonziLoot",true)if not HUkTr8Y then return end
local ngUteXcC=LibStub("AceAddon-3.0"):GetAddon("HonziLootMaster")local HRIToTo8,lLox=math,pairs;local fMDDH,U4QLxfj7,a3GjH5yo=CreateFrame,GameTooltip,UIParent
local meJ={["OnAcquire"]=function(A3M2EB)
A3M2EB:SetFullWidth(true)A3M2EB:SetHeight(50)
A3M2EB.image:SetTexture(nil)A3M2EB.linkText:SetText(nil)
A3M2EB:SetBids(nil,nil,nil)end,["OnRelease"]=function(p6pq)
p6pq:UnregisterAllCallbacks()end,["OnWidthSet"]=function(cqez7,L1F2)local nEhAH161=cqez7.content
local sK9=HRIToTo8.max(0,L1F2)nEhAH161:SetWidth(sK9)nEhAH161.width=sK9 end,["OnHeightSet"]=function(oyU,QnUXD)
local wUMya=oyU.content;local wtW0aM=HRIToTo8.max(0,QnUXD)
wUMya:SetHeight(wtW0aM)wUMya.height=wtW0aM end,["GetCurrentItem"]=function(K)return
K:GetUserDataTable().data end,["SetBids"]=function(g,sBEx,Lx,U_v)
local Uqw=g:GetCurrentItem()
local t=Uqw and Uqw:GetStatus()or HUkTr8Y.STATUS.PENDING;local czj=(t==HUkTr8Y.STATUS.ASSIGNED)
local MkUJx=Uqw and Uqw.os;g.countdownBar:CountdownItem(Uqw)
if t==
HUkTr8Y.STATUS.PENDING then g.minText:SetText("Set Min Bid")
g.minBox:SetTextColor(1,1,1,1)g.minBox:Enable()g.pendingText:Show()else
g.minText:SetText(
MkUJx and"Min Bid (OS)"or"Min Bid")g.minBox:SetTextColor(1,1,1,0.4)
g.minBox:Disable()g.pendingText:Hide()end;g.minBox:SetText(sBEx or"")if
t==HUkTr8Y.STATUS.BIDDING then g.countdownButton:Show()
g.closeButton:Show()else g.countdownButton:Hide()
g.closeButton:Hide()end;if czj then
g.openButton:Show()else g.openButton:Hide()end
if U_v then
g.topBidText:SetText(
czj and"SOLD"or"Top Bid: "..U_v)g.topBidText:Show()
g.topBidAmountText:SetText(czj and string.format("%s for %d",U_v or
"?",Lx or"?")or Lx)
if czj then
g.topBidAmountText:SetTextColor(g.topBidText:GetTextColor())else g.topBidAmountText:SetTextColor(1,1,1,1)end else g.topBidText:SetText(nil)
g.topBidText:Hide()
g.topBidAmountText:SetText(czj and"Unsold"or nil)
g.topBidAmountText:SetTextColor(g.pendingText:GetTextColor())end;if g.topBidAmountText:GetText()then
g.linkText:SetPoint("RIGHT",g.topBidText,"LEFT",-8,0)else
g.linkText:SetPoint("RIGHT",g.countdownButton,"LEFT")end end,["ShowTooltip"]=function(LM)
local E=LM:GetCurrentItem()if not E or not E.link then return end
U4QLxfj7:SetOwner(LM.image,"ANCHOR_CURSOR")U4QLxfj7:SetHyperlink(E.link)end,["HideTooltip"]=function(x)
U4QLxfj7:Hide()end,["OnTooltipClicked"]=function(TF,bERBOR)if not IsModifiedClick()then return end
local qdIOCKOm=TF:GetCurrentItem()if not qdIOCKOm or not qdIOCKOm.link then return end
SetItemRef(qdIOCKOm.link,qdIOCKOm.link,bERBOR)end,["OnCountdownPressed"]=function(IrDO235)
IrDO235:FireMessage(HUkTr8Y.MESSAGE.COUNTDOWN_ITEM)end,["OnClosePressed"]=function(eTCGCp)
eTCGCp:FireMessage(HUkTr8Y.MESSAGE.ASSIGN_ITEM)end,["OnOpenPressed"]=function(H5w)
H5w:FireMessage(HUkTr8Y.MESSAGE.OPEN_BIDS)end,["OnDeletePressed"]=function(Y)
Y:FireMessage(HUkTr8Y.MESSAGE.DELETE_ITEM)end,["EditBox_OnEditFocusGained"]=function(q)q.minBox.isFocused=true
q.minBox:HighlightText()end,["EditBox_OnTextChanged"]=function(d3hLb)if not d3hLb.minBox.isFocused then
return end
local pwmlL9,CsDcyczA=d3hLb:GetCurrentItem(),d3hLb.minBox:GetNumber()if pwmlL9 and CsDcyczA then pwmlL9:SetMinPrice(CsDcyczA)
ngUteXcC:SaveMinBid(pwmlL9,CsDcyczA)end end,["EditBox_OnEditFocusLost"]=function(zr6Jny3)
zr6Jny3.minBox.isFocused=false end}
local uR={bgFile="Interface\\ChatFrame\\ChatFrameBackground",tile=true,tileSize=16}
local function MSCnb2l()local CjT0AaBf=_Q62xn:GetNextWidgetNum(C)
local cmQVYY=fMDDH("Frame",nil,a3GjH5yo,"BackdropTemplate")cmQVYY:SetBackdrop(uR)
cmQVYY:SetBackdropColor(0,0,0)local QY3=HUkTr8Y.CountdownBar:Create(cmQVYY)
QY3:SetAllPoints()local kaGusl_=fMDDH("Frame",nil,cmQVYY)
kaGusl_:SetPoint("TOPLEFT")kaGusl_:SetPoint("BOTTOMRIGHT")
local dP=kaGusl_:CreateTexture(nil,"OVERLAY")dP:SetPoint("LEFT",8,0)dP:SetSize(32,32)
local Sy=kaGusl_:CreateFontString(nil,"OVERLAY","GameFontNormalSmall")Sy:SetTextColor(1,1,1)
Sy:SetPoint("BOTTOMLEFT",dP,1,1)Sy:SetPoint("BOTTOMRIGHT",dP,-1,1)
Sy:SetJustifyH("CENTER")
local k76y6sO=kaGusl_:CreateFontString(nil,"OVERLAY","GameFontNormal")k76y6sO:SetPoint("TOPLEFT",dP,"TOPRIGHT",8,0)
k76y6sO:SetPoint("BOTTOMLEFT",dP,"BOTTOMRIGHT",8,0)k76y6sO:SetJustifyH("LEFT")
local EKeyeK8d=fMDDH("Button",nil,kaGusl_)EKeyeK8d:SetPoint("TOPLEFT",dP)
EKeyeK8d:SetPoint("BOTTOMRIGHT",k76y6sO)
local Z2BgR=fMDDH("Button",nil,kaGusl_,"UIPanelCloseButtonNoScripts")Z2BgR:SetPoint("RIGHT",-4,0)Z2BgR:SetSize(28,28)
local eECRmiWx=fMDDH("EditBox",
C.."MinBox"..CjT0AaBf,kaGusl_,"InputBoxTemplate")eECRmiWx:SetAutoFocus(false)
eECRmiWx:SetNumeric(true)eECRmiWx:SetMaxLetters(6)
eECRmiWx:SetTextInsets(0,13,0,0)eECRmiWx:SetJustifyH("CENTER")
eECRmiWx:SetPoint("RIGHT",Z2BgR,"LEFT",-4,0)eECRmiWx:SetSize(60,25)
local H133=eECRmiWx:CreateTexture(nil,"OVERLAY")
H133:SetTexture("Interface\\MoneyFrame\\UI-GoldIcon")H133:SetPoint("RIGHT",-6,0)H133:SetSize(13,13)
local uUmf7=eECRmiWx:CreateFontString(
nil,"OVERLAY","GameFontNormalSmall")
uUmf7:SetPoint("BOTTOMLEFT",eECRmiWx,"TOPLEFT",-2,-3)uUmf7:SetJustifyH("LEFT")uUmf7:SetHeight(14)local H=fMDDH("Button",
nil,kaGusl_,"UIPanelButtonTemplate")
H:SetText("Countdown")H:SetNormalFontObject("GameFontNormalSmall")
H:SetHighlightFontObject("GameFontNormalSmall")H:SetPoint("TOP",0,-5)
H:SetPoint("RIGHT",eECRmiWx,"LEFT",-16,0)H:SetSize(80,20)
local PWK3DLmC=fMDDH("Button",nil,kaGusl_,"UIPanelButtonTemplate")PWK3DLmC:SetText("Close")
PWK3DLmC:SetNormalFontObject("GameFontNormalSmall")
PWK3DLmC:SetHighlightFontObject("GameFontNormalSmall")PWK3DLmC:SetPoint("RIGHT",H)
PWK3DLmC:SetPoint("BOTTOM",0,5)PWK3DLmC:SetSize(80,20)
local Bc=fMDDH("Button",nil,kaGusl_,"UIPanelButtonTemplate")Bc:SetText("Re-Open")
Bc:SetNormalFontObject("GameFontNormalSmall")Bc:SetHighlightFontObject("GameFontNormalSmall")
Bc:SetPoint("CENTER")Bc:SetPoint("RIGHT",H)Bc:SetSize(70,20)
local U3DGW=kaGusl_:CreateFontString(nil,"OVERLAY","GameFontNormalLarge")U3DGW:SetText("Pending")
U3DGW:SetTextColor(1,1,1,0.4)U3DGW:SetPoint("TOP")U3DGW:SetPoint("BOTTOM")
U3DGW:SetPoint("RIGHT",H)
local FSxgQ=kaGusl_:CreateFontString(nil,"OVERLAY","GameFontNormalSmall")FSxgQ:SetJustifyH("LEFT")
FSxgQ:SetPoint("TOP",uUmf7)FSxgQ:SetPoint("LEFT",H,"LEFT",-200,0)
FSxgQ:SetPoint("RIGHT",Bc,"LEFT")FSxgQ:SetHeight(14)
local mLYz09J=kaGusl_:CreateFontString(nil,"OVERLAY","GameFontNormalLarge")mLYz09J:SetJustifyH("LEFT")
mLYz09J:SetPoint("LEFT",FSxgQ)mLYz09J:SetPoint("RIGHT",FSxgQ)
mLYz09J:SetPoint("TOP",FSxgQ,"BOTTOM")mLYz09J:SetHeight(22)
local R1={frame=cmQVYY,content=kaGusl_,countdownBar=QY3,image=dP,ilvlText=Sy,linkText=k76y6sO,minText=uUmf7,minBox=eECRmiWx,pendingText=U3DGW,topBidText=FSxgQ,topBidAmountText=mLYz09J,countdownButton=H,closeButton=PWK3DLmC,openButton=Bc,deleteButton=Z2BgR,type=C}for FgmStIw,l in lLox(meJ)do R1[FgmStIw]=l end
EKeyeK8d:HookScript("OnEnter",function()
R1:ShowTooltip()end)
EKeyeK8d:HookScript("OnLeave",function()R1:HideTooltip()end)
EKeyeK8d:HookScript("OnClick",function(ffUxA5OX,oilawhD)R1:OnTooltipClicked(oilawhD)end)
eECRmiWx:SetScript("OnEscapePressed",function(cmQVYY)cmQVYY:ClearFocus()end)
eECRmiWx:SetScript("OnEnterPressed",function(cmQVYY)cmQVYY:ClearFocus()end)
eECRmiWx:SetScript("OnEditFocusGained",function(cmQVYY)R1:EditBox_OnEditFocusGained()end)
eECRmiWx:SetScript("OnTextChanged",function(cmQVYY)R1:EditBox_OnTextChanged()end)
eECRmiWx:SetScript("OnEditFocusLost",function(cmQVYY)R1:EditBox_OnEditFocusLost()end)
H:HookScript("OnClick",function()R1:OnCountdownPressed()end)
PWK3DLmC:HookScript("OnClick",function()R1:OnClosePressed()end)
Bc:HookScript("OnClick",function()R1:OnOpenPressed()end)
Z2BgR:HookScript("OnClick",function()R1:OnDeletePressed()end)HUkTr8Y:AddMessageSystem(R1)return
_Q62xn:RegisterAsContainer(R1)end;_Q62xn:RegisterWidgetType(C,MSCnb2l,g3)