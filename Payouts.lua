
local hv=LibStub("AceAddon-3.0"):GetAddon("HonziLoot",true)if not hv then return end
local c=LibStub("AceAddon-3.0"):GetAddon("HonziLootMaster")local kURL6AWD={}kURL6AWD.__index=kURL6AWD;c.Payouts=kURL6AWD
local ggB="(([^%d%s%c%p]+)[,; \t]+(%d+[,.]?%d*))"local xlBAEaOH,Vim,sl,BX0wR=ipairs,pairs,math,setmetatable
local p,iALU6aBB,WJrK8wUT=string,table,tonumber;local xOyLXXO,gKGYo,tL7n1b=GetNumGroupMembers,IsInRaid,UnitName
local YhGykWh,F,dIz=AcceptTrade,MoneyInputFrame_SetCopper,SetTradeMoney;local WRLHvLL1,cSubdH,qj=GetMoney,PlaySound,SendSystemMessage
local function lOYAsSGG(BW,Z,MFx9)local cun8K=Z;if not MFx9 then
cun8K=cun8K-1 end;if cun8K<=0 then return 0 end;return
sl.min(sl.max(0,100-BW)/cun8K,100)end
function kURL6AWD:Create(XlJdvs_)
local zc6IbB={session=XlJdvs_,totalPot=0,totalRemaining=0,numRemaining=0,cuts={},sortedNames={},isStarted=false}BX0wR(zc6IbB,kURL6AWD)
c:RegisterEvent("UI_INFO_MESSAGE",function(vJDb4,iuILX4,bNd)
zc6IbB:OnUIInfoMessage(iuILX4,bNd)end)return zc6IbB end
function kURL6AWD:CreateWindow()
local wdyxv=hv.GUI:CreateWindow("HonziLootPayouts","HonziLootMaster Payouts",435)wdyxv.frame:SetFrameStrata("DIALOG")
wdyxv.frame:SetFrameLevel(0)wdyxv.content.yOffset=-60
local OBj=CreateFrame("Button",nil,wdyxv.frame,"UIPanelButtonTemplate")OBj:SetText("Start")
OBj:SetPoint("TOPLEFT",14,-14)OBj:SetSize(80,22)
OBj:SetScript("OnClick",function()if self.isStarted then self:Reset()else
self:Start()end end)wdyxv.startButton=OBj
local UoJ=CreateFrame("Button",nil,wdyxv.frame,"UIPanelButtonTemplate")UoJ:SetText("Import")
UoJ:SetPoint("TOPRIGHT",-14,-14)UoJ:SetSize(80,22)
UoJ:SetScript("OnClick",function()self:ShowImport()end)wdyxv.importButton=UoJ
local Kd=wdyxv.frame:CreateFontString(nil,"OVERLAY","GameFontNormalSmall")Kd:SetText("Player Name")
Kd:SetPoint("BOTTOM",wdyxv.table.frame,"TOP",0,4)
Kd:SetPoint("LEFT",wdyxv.table.content,"LEFT",8,0)
local Rd8KHF8C=wdyxv.frame:CreateFontString(nil,"OVERLAY","GameFontNormalSmall")Rd8KHF8C:SetText("Cut")
Rd8KHF8C:SetPoint("BOTTOM",wdyxv.table.frame,"TOP",0,4)
Rd8KHF8C:SetPoint("LEFT",wdyxv.table.content,"RIGHT",-180,0)
local x=wdyxv.frame:CreateFontString(nil,"OVERLAY","GameFontNormalSmall")x:SetText("Total Share")
x:SetPoint("BOTTOM",wdyxv.table.frame,"TOP",0,4)
x:SetPoint("RIGHT",wdyxv.table.content,"RIGHT",-25,0)
local km=CreateFrame("EditBox",nil,wdyxv.frame,"InputBoxTemplate")km:SetAutoFocus(false)km:SetNumeric(true)
km:SetMaxLetters(12)km:SetTextInsets(0,13,0,0)km:SetJustifyH("CENTER")
km:SetPoint("BOTTOMRIGHT",wdyxv.table.frame,"TOPRIGHT",0,24)km:SetSize(100,22)
km:SetScript("OnEscapePressed",function(Q)Q:ClearFocus()end)
km:SetScript("OnEnterPressed",function(kV)self:OnPotBoxEnterPressed()end)
km:SetScript("OnEditFocusGained",function(r2H)r2H:HighlightText()end)
km:SetScript("OnEditFocusLost",function(DYkHJr8e)self:OnPotBoxFocusLost()end)wdyxv.potBox=km;local w=km:CreateTexture(nil,"OVERLAY")
w:SetTexture("Interface\\MoneyFrame\\UI-GoldIcon")w:SetPoint("RIGHT",-6,0)w:SetSize(13,13)
local uFQsz=wdyxv.frame:CreateFontString(
nil,"OVERLAY","GameFontNormal")uFQsz:SetText("Total Pot:")
uFQsz:SetPoint("RIGHT",km,"LEFT",-8,0)wdyxv:DoLayout()return wdyxv end
function kURL6AWD:Show()
if not self.window then self.window=self:CreateWindow()end;self.window:Show()if self.isStarted then
self:ReloadTable(true)else self:Recalculate(true)end end
function kURL6AWD:Toggle()if self.window and self.window:IsShown()then
self:Hide()else self:Show()end end
function kURL6AWD:Hide()if self.window then self.window:Hide()end end
function kURL6AWD:ShowImport()
local Dg=c.GUI:CreateTextWindow("PayoutsImportWindow","Import Cuts")if Dg:IsShown()then return end
if not Dg.importButton then Dg:SetWidth(550)
Dg:SetHeight(600)
local T8o=CreateFrame("Button",nil,Dg.frame,"UIPanelButtonTemplate")T8o:SetText("Import")
T8o:SetPoint("BOTTOMRIGHT",-27,45)T8o:SetHeight(20)T8o:SetWidth(100)
T8o:SetScript("OnClick",function()
self:ImportCuts(Dg.editBox:GetText())end)Dg.importButton=T8o
Dg.editBox:SetCallback("OnTextChanged",function()
local yyQ,bsdTO=self:ValidateImport(Dg.editBox:GetText())if yyQ or bsdTO then Dg.statustext:SetText(nil)
T8o:SetEnabled(not bsdTO)else Dg.statustext:SetText("Invalid format")
T8o:SetEnabled(false)end end)end;Dg.editBox:SetText("")
Dg.statustext:SetText(nil)Dg.importButton:SetEnabled(false)Dg:Show()end
function kURL6AWD:ReloadTable(S)if
not self.window or not self.window:IsShown()then return end;self:ReloadStatusText()
local xFjGE9e=self.window.table
local E=(xFjGE9e.status or xFjGE9e.localstatus).scrollvalue;if S then xFjGE9e:Clear()end
for lVRiy5,em6kxduj in xlBAEaOH(self.sortedNames)do
local PnUTmw0c=self.cuts[em6kxduj]
if S then
xFjGE9e:CreateRow("HonziLootMasterPayoutRow",lVRiy5,PnUTmw0c,function(TycQNgvX,d)
self:ConfigurePayoutRow(TycQNgvX,d)end)else xFjGE9e:ReloadRowAtIndex(lVRiy5,PnUTmw0c)end end;xFjGE9e:SetScroll(E)end
function kURL6AWD:ReloadRowForCut(emuKyzA)if
not self.window or not self.window:IsShown()then return end
for vclc,gk3PwI8I in xlBAEaOH(self.sortedNames)do if
gk3PwI8I==emuKyzA.name then
self.window.table:ReloadRowAtIndex(vclc,emuKyzA)return end end end;function kURL6AWD:ConfigurePayoutRow(n_,y9)n_:Configure(y9)
n_:RegisterCallback(hv.MESSAGE.ON_CHANGE,function()
self:Recalculate()end)end
function kURL6AWD:ReloadStatusText()if

not self.window or not self.window:IsShown()then return end
self.window.potBox:SetText(self.totalPot)
if self.isStarted then
self.window.statustext:SetText("Unpaid: "..self.numRemaining)
self.window.tipText:SetText("Amount: "..self.totalRemaining)else self.window.statustext:SetText(nil)self.window.tipText:SetText(
nil)end end
function kURL6AWD:Start()if
not self.window or not self.window:IsShown()then return end;self.isStarted=true
self.window.startButton:SetText("Reset")
self.window.importButton:SetEnabled(false)self.window.potBox:SetEnabled(false)
self.window.potBox:SetTextColor(0.6,0.6,0.6,1)local zLZwsA=0;for ozql in Vim(self.cuts)do zLZwsA=zLZwsA+1 end
if
zLZwsA%5 ~=0 then
local ED=p.format("Heads Up!\nNumber of cuts (%i) isn't a standard raid size",zLZwsA)hv:NotifyLocal(ED,1,0,0,8)cSubdH(8959)end;self:ReloadStatusText()end
function kURL6AWD:Reset()if
not self.window or not self.window:IsShown()then return end;self.isStarted=false
self.window.startButton:SetText("Start")
self.window.importButton:SetEnabled(true)self.window.potBox:SetEnabled(true)
self.window.potBox:SetTextColor(1,1,1,1)self:Recalculate(true)end
function kURL6AWD:Recalculate(TcMz,jr6Khu)if TcMz then
self.totalPot=self.session:GetPotTotal()end;local jr6Khu=TcMz or jr6Khu;local wvli3P=gKGYo()local oKM=wvli3P and
"raid"or"party"
local IXi8u=wvli3P and 0 or 1
if TcMz then
for zbYtdA,BQQ in xlBAEaOH(self.sortedNames)do
if

(wvli3P and not UnitInRaid(BQQ))or(not wvli3P and not UnitInParty(BQQ))then self.cuts[BQQ]=nil end end end;local Dx1=c:GetPref("DefaultOrgCut",20)local d=nil
local ARM9kPg=max(1,xOyLXXO())
for SX=1,ARM9kPg do local gicn5=(SX-IXi8u)local Tqe9om=
tL7n1b(gicn5 >0 and oKM..gicn5 or"player")or"Player"..SX
local sp=self.cuts[Tqe9om]
if not sp then
sp={name=Tqe9om,paid=false,isOrg=(Tqe9om==hv.player)}self.cuts[Tqe9om]=sp;jr6Khu=true end end;local obI=0;local a1VbM=0;local RTIodo=0
for iUDmh9,U in Vim(self.cuts)do RTIodo=RTIodo+1;if TcMz then U.basePercent=nil
U.paid=false;U.percent=nil end
if
U.isOrg and U.basePercent~=nil then Dx1=U.basePercent;d=U.importedPercent elseif not U.isOrg and
(U.percent~=nil or U.paid)then
obI=obI+ (U.percent or U.basePercent)a1VbM=a1VbM+1 end end
local Ft9tq=c:GetPref("OrgMemberCut",true)and(d==nil)local ZJ=lOYAsSGG(Dx1+obI,RTIodo-a1VbM,Ft9tq)local IVvS1yY=Ft9tq and
(Dx1+ZJ)or Dx1;local g_bv=0;local XT=0;local XYNwIXQt=0;local vrfD1hA={}
for mR1l,PickcWYm in
Vim(self.cuts)do iALU6aBB.insert(vrfD1hA,mR1l)
if not PickcWYm.isOrg then if not
PickcWYm.paid then PickcWYm.basePercent=ZJ
PickcWYm.amount=sl.floor(self.totalPot*0.01* (
PickcWYm.percent or PickcWYm.basePercent))end;g_bv=g_bv+
PickcWYm.amount;if not PickcWYm.paid then
XT=XT+PickcWYm.amount;XYNwIXQt=XYNwIXQt+1 end end end;local drB=self.cuts[hv.player]
drB.amount=sl.max(0,self.totalPot-g_bv)local KA=
self.totalPot>0 and drB.amount/self.totalPot*100 or IVvS1yY
IVvS1yY=sl.min(IVvS1yY,KA)drB.basePercent=Dx1;drB.percent=IVvS1yY;self.totalRemaining=XT
self.numRemaining=XYNwIXQt;iALU6aBB.sort(vrfD1hA)self.sortedNames=vrfD1hA
self:ReloadTable(jr6Khu)end
function kURL6AWD:ValidateImport(bEru0dN)if not bEru0dN then return false end;local gjvxXM,xEVQRw=0,0;for f7iO in
bEru0dN:gmatch("([^\n\r]+)")do gjvxXM=gjvxXM+1 end;for TZuV in bEru0dN:gmatch(ggB)do xEVQRw=
xEVQRw+1 end
return(gjvxXM==xEVQRw), (gjvxXM==0)end
function kURL6AWD:ImportCuts(I_Ty8GcN)
if PayoutsImportWindow then PayoutsImportWindow:Hide()end;if self.isStarted then
hv:Error("Import failed because payout is already started")return end;if not I_Ty8GcN or not
self:ValidateImport(I_Ty8GcN)then
hv:Error("Import failed because format is invalid")return end
for o_yYftY in
I_Ty8GcN:gmatch(ggB)do local _vUva5,n_NX2F,Qi6jz=o_yYftY:match(ggB)
if
n_NX2F and n_NX2F:len()>0 and Qi6jz and Qi6jz:len()>0 then
Qi6jz=Qi6jz:gsub(",",".")Qi6jz=WJrK8wUT(Qi6jz)or 0
local k={name=n_NX2F,paid=false,importedPercent=Qi6jz,isOrg=(n_NX2F==hv.player)}if k.isOrg then k.basePercent=Qi6jz else k.percent=Qi6jz end
self.cuts[n_NX2F]=k end end;self:Recalculate(false,true)
hv:Info("Successfully imported payouts")end
function kURL6AWD:OnPotBoxEnterPressed()
local e0x=self.window.potBox:GetNumber()
if e0x~=self.totalPot then self.totalPot=e0x;self:Recalculate()end;self.window.potBox:ClearFocus()end;function kURL6AWD:OnPotBoxFocusLost()
self.window.potBox:SetText(self.totalPot)end
function kURL6AWD:OnTradeOpened(LwPm4iO)
LwPm4iO=strsplit("-",LwPm4iO,2)self.tradeTarget=LwPm4iO;if not self.isStarted then return end;if not LwPm4iO or not
self.cuts[LwPm4iO]then return end
local aVGV=self.cuts[LwPm4iO]if not aVGV or aVGV.paid then return end
if aVGV.amount>0 then local Q=
aVGV.amount*100*100;if WRLHvLL1()<Q then
hv:NotifyLocal("You don't have enough gold to complete this payout",1,0,0)return end
F(TradePlayerInputMoneyFrame,Q);dIz(Q)if c:GetPref("AutoAcceptPayout",true)then
C_Timer.After(0.75,function()YhGykWh()end)end end end
function kURL6AWD:OnUIInfoMessage(IBZzN,y)
if y==ERR_TRADE_CANCELLED then self.tradeTarget=nil elseif
y==ERR_TRADE_COMPLETE then
local xzm5gZu=self.tradeTarget and self.cuts[self.tradeTarget]or nil;self.tradeTarget=nil
if xzm5gZu and self.isStarted then xzm5gZu.paid=true;self.numRemaining=
self.numRemaining-1
self.totalRemaining=self.totalRemaining-xzm5gZu.amount;self:ReloadRowForCut(xzm5gZu)
self:ReloadStatusText()end end end