local lk=LibStub("AceGUI-3.0")
local lDkOkqyI=LibStub("AceAddon-3.0"):GetAddon("HonziLootMaster")local Fka_B7dp={}Fka_B7dp.__index=Fka_B7dp;lDkOkqyI.GUI=Fka_B7dp
local S,yfU,p=string,table,tonumber;local O1_e,hy=StaticPopupDialogs,StaticPopup_Show
function Fka_B7dp:CreateTextWindow(qj5c92,ch65pue)local Qkwmtx=_G[qj5c92]or
lk:Create("Frame")
Qkwmtx:SetTitle(ch65pue or qj5c92)Qkwmtx:SetLayout("Fill")Qkwmtx:SetWidth(800)
Qkwmtx:SetHeight(400)
local kv70ljOS={bgFile="Interface\\Tooltips\\UI-Tooltip-Background",edgeFile="Interface\\DialogFrame\\UI-DialogBox-Border",tile=true,tileSize=32,edgeSize=32,insets={left=8,right=8,top=8,bottom=8}}Qkwmtx.frame:SetBackdrop(kv70ljOS)
Qkwmtx.frame:SetBackdropColor(0,0,0,1)
if not Qkwmtx.editBox then local t3dk=lk:Create("MultiLineEditBox")t3dk:SetLabel(
nil)t3dk.button:Hide()
Qkwmtx:AddChild(t3dk)Qkwmtx.editBox=t3dk end;yfU.insert(UISpecialFrames,qj5c92)_G[qj5c92]=Qkwmtx
Qkwmtx:Hide()return Qkwmtx end;local function mx(NZNL2,aX)local t2M=aX:match("(|c%x+|Hitem:.+|r)")
if NZNL2 and t2M then NZNL2(t2M)end end;local oyDp6dZE=nil
O1_e["HLM_ADD_ITEM_DIALOG"]={text="[HonziLootMaster]\nShift + Click an item to add to the session.\nThe item doesn't need to be in your inventory, and will NOT be auto-traded.",button1=ADD,button2=CANCEL,OnAccept=function(Gc9tVR,PDmh3j)
mx(PDmh3j,Gc9tVR.editBox:GetText())end,EditBoxOnEnterPressed=function(VSIpUfF,tl)
mx(tl,VSIpUfF:GetText())VSIpUfF:GetParent():Hide()end,EditBoxOnEscapePressed=function(oOd3XqV)
oOd3XqV:GetParent():Hide()end,OnHide=function(Ggo7)if Ggo7 ==oyDp6dZE then oyDp6dZE=nil end end,exclusive=true,hasEditBox=true,editBoxWidth=260,whileDead=true,timeout=0}local function flCLNx2(W4)
if
oyDp6dZE and oyDp6dZE.editBox and oyDp6dZE.editBox:HasFocus()then oyDp6dZE.editBox:SetText(W4)end end
hooksecurefunc("ChatEdit_InsertLink",function(...)return
flCLNx2(...)end)function Fka_B7dp:ShowAddItemDialog(kOs4kakZ)
oyDp6dZE=oyDp6dZE or hy("HLM_ADD_ITEM_DIALOG",nil,nil,kOs4kakZ)end
function Fka_B7dp:HideAddItemDialog()if
oyDp6dZE then oyDp6dZE:Hide()end end
O1_e["HLM_REMOVE_ITEM_DIALOG"]={text="[HonziLootMaster]\n%s",button1=YES,button2=NO,OnAccept=function(R,r)
if r.onAccept then r.onAccept()end end,OnCancel=function(hC,wo_H9,Eozl4uI4)if wo_H9.onCancel and Eozl4uI4 ~="override"then
wo_H9.onCancel()end end,enterClicksFirstButton=true,hideOnEscape=true,whileDead=true,isExclusive=true,timeout=0}
function Fka_B7dp:ShowRemoveItemDialog(W,PYJ4n5R,o)local SgjsiE
if not W then
SgjsiE=S.format("Do you also want to clear the export logs?")elseif W:GetSalePrice()then
SgjsiE=S.format("%s sold for %sg. Do you want to also deduct it from the pot?",W.link,W:GetSalePrice())else
SgjsiE=S.format("%s was unsold. Do you want to also remove it from the export log?",W.link)end
hy("HLM_REMOVE_ITEM_DIALOG",SgjsiE,nil,{onAccept=PYJ4n5R,onCancel=o})end