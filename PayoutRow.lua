local caoGkq,CRB5tm0="HonziLootMasterPayoutRow",20
local pyq=LibStub and LibStub("AceGUI-3.0",true)
local okyGUEx=LibStub("AceAddon-3.0"):GetAddon("HonziLoot",true)if not okyGUEx then return end
local D75awy=LibStub("AceAddon-3.0"):GetAddon("HonziLootMaster")local RO,v6YiKy=math,pairs;local Xza,knz,Y=CreateFrame,C_Timer,UnitClass;local function rMCemVr(x5rkGbq)return
RO.floor(x5rkGbq*100+0.5)/100 end
local function B2Uaos8(FI)
local FI=FI:gsub("[^0-9.,]+","")
if FI:len()==0 then FI="0"elseif FI:sub(1,1):match("[^0-9]")then FI="0"..FI end;local N,tusf=FI:match("^([0-9]+)[,.]*([0-9]*)")return FI,tonumber(RO.min(N,99)..
"."..tusf)end
local Qx={["OnAcquire"]=function(veZj)veZj:SetFullWidth(true)veZj:SetHeight(40)veZj:Configure(
nil,nil)end,["OnRelease"]=function(dHgtsxy)
dHgtsxy.cutBox:ClearFocus()dHgtsxy:UnregisterAllCallbacks()end,["OnWidthSet"]=function(jI1K,zsk1c3X)
local zberBAa=jI1K.content;local X1=RO.max(0,zsk1c3X)zberBAa:SetWidth(X1)
zberBAa.width=X1 end,["OnHeightSet"]=function(y4,ZBqr)
local K=y4.content;local hUACN=RO.max(0,ZBqr)K:SetHeight(hUACN)K.height=hUACN end,["Configure"]=function(DAaBCMpr,dJ3)local ia3=
dJ3 and dJ3.paid or false
local WK6Jk=dJ3 and dJ3.name or nil
local WsNS=dJ3 and(dJ3.percent or dJ3.basePercent)or 0;if WK6Jk then local MJ907Z,qn=Y(WK6Jk)
local _DWbt=CLASS_ICON_TCOORDS[qn or"WARRIOR"]
DAaBCMpr.image:SetTexCoord(unpack(_DWbt))end;if
WK6Jk and dJ3.isOrg then WK6Jk=WK6Jk.." (ORG)"end
DAaBCMpr.nameText:SetText(WK6Jk)
DAaBCMpr.amountText:SetText(dJ3 and dJ3.amount or 0)DAaBCMpr.cutBox:SetText(rMCemVr(WsNS))
if ia3 then
DAaBCMpr.cutBox:SetEnabled(false)DAaBCMpr.cutBox:SetTextColor(0.6,0.6,0.6,1)
DAaBCMpr.nameText:SetTextColor(0,1,0,0.5)else DAaBCMpr.cutBox:SetEnabled(true)
DAaBCMpr.cutBox:SetTextColor(1,1,1,1)
if WK6Jk and dJ3.isOrg then
DAaBCMpr.nameText:SetTextColor(1,0.8196,0,1)else DAaBCMpr.nameText:SetTextColor(1,1,1,1)end end
DAaBCMpr.amountText:SetTextColor(DAaBCMpr.nameText:GetTextColor())end,["EditBox_OnEditFocusGained"]=function(ZiNNU)
ZiNNU.cutBox.isFocused=true;local uSWhK6e=ZiNNU:GetUserDataTable().data
if
uSWhK6e and uSWhK6e.isOrg then
ZiNNU.cutBox:SetText(rMCemVr(uSWhK6e.basePercent or 0))
knz.After(0.01,function()ZiNNU.cutBox:HighlightText()end)else ZiNNU.cutBox:HighlightText()end end,["EditBox_OnTextChanged"]=function(qdle)
local pKici=B2Uaos8(qdle.cutBox:GetText())qdle.cutBox:SetText(pKici)end,["EditBox_OnEnterPressed"]=function(maiok6V)if
not maiok6V.cutBox.isFocused then return end
local b=maiok6V:GetUserDataTable().data;if not b then return end
local J,x6wN_Vp=B2Uaos8(maiok6V.cutBox:GetText())if b.isOrg then b.basePercent=x6wN_Vp else b.percent=x6wN_Vp end;b.importedPercent=
nil;maiok6V.cutBox:ClearFocus()
maiok6V:FireMessage(okyGUEx.MESSAGE.ON_CHANGE)end,["EditBox_OnEditFocusLost"]=function(x7hT9uP)
x7hT9uP.cutBox.isFocused=false;local B0UL3=x7hT9uP:GetUserDataTable().data;if not B0UL3 then
return end;x7hT9uP:Configure(B0UL3)end}
local h={bgFile="Interface\\ChatFrame\\ChatFrameBackground",tile=true,tileSize=16}
local function jpiuL()local QZQ=pyq:GetNextWidgetNum(caoGkq)
local zAy=Xza("Frame",nil,UIParent,"BackdropTemplate")zAy:SetBackdrop(h)zAy:SetBackdropColor(0,0,0)
local VtfgE=Xza("Frame",nil,zAy)VtfgE:SetPoint("TOPLEFT")
VtfgE:SetPoint("BOTTOMRIGHT")local rQAru=VtfgE:CreateTexture(nil,"OVERLAY")
rQAru:SetTexture("Interface\\GLUES\\CHARACTERCREATE\\UI-CHARACTERCREATE-CLASSES")rQAru:SetPoint("LEFT",8,0)rQAru:SetSize(24,24)
local SHh_=VtfgE:CreateFontString(
nil,"OVERLAY","GameFontNormalLarge")SHh_:SetJustifyH("LEFT")
SHh_:SetPoint("LEFT",rQAru,"RIGHT",8,0)local ileFiN_p=VtfgE:CreateTexture(nil,"OVERLAY")
ileFiN_p:SetTexture("Interface\\MoneyFrame\\UI-GoldIcon")ileFiN_p:SetPoint("RIGHT",-8,0)
ileFiN_p:SetSize(13,13)
local VCo=VtfgE:CreateFontString(nil,"OVERLAY","GameFontNormalLarge")VCo:SetJustifyH("RIGHT")
VCo:SetPoint("RIGHT",ileFiN_p,"LEFT",-4,0)VCo:SetWidth(100)
local pek=Xza("EditBox",caoGkq.."CutBox"..QZQ,VtfgE,"InputBoxTemplate")pek:SetAutoFocus(false)pek:SetMaxLetters(5)
pek:SetTextInsets(0,13,0,0)pek:SetJustifyH("CENTER")
pek:SetPoint("RIGHT",VCo,"LEFT")pek:SetSize(50,25)
local TA=pek:CreateFontString(nil,"OVERLAY","GameFontNormalSmall")TA:SetText("%")TA:SetPoint("RIGHT",-6,0)SHh_:SetPoint("RIGHT",pek,"LEFT",
-8,0)
local UHfFp7OA={frame=zAy,content=VtfgE,image=rQAru,nameText=SHh_,cutBox=pek,amountText=VCo,type=caoGkq}for fa,b0Ni4 in v6YiKy(Qx)do UHfFp7OA[fa]=b0Ni4 end
pek:SetScript("OnEscapePressed",function(zAy)
zAy:ClearFocus()end)
pek:SetScript("OnEnterPressed",function(zAy)UHfFp7OA:EditBox_OnEnterPressed()end)
pek:SetScript("OnEditFocusGained",function(zAy)UHfFp7OA:EditBox_OnEditFocusGained()end)
pek:SetScript("OnTextChanged",function(zAy)UHfFp7OA:EditBox_OnTextChanged()end)
pek:SetScript("OnEditFocusLost",function(zAy)UHfFp7OA:EditBox_OnEditFocusLost()end)okyGUEx:AddMessageSystem(UHfFp7OA)return
pyq:RegisterAsContainer(UHfFp7OA)end;pyq:RegisterWidgetType(caoGkq,jpiuL,CRB5tm0)