local k6FPDU,kGF_,CZ=math,select,table;local gj46plV,QN,OgabrEp=C_Timer,GetUnitName,SendChatMessage
local woYKcn,szaqL4K2=GetRaidRosterInfo,UnitInRaid;local APJK,Q_TNN=IsActiveBattlefieldArena,UnitInBattleground;local y=
C_AddOns and C_AddOns.GetAddOnMetadata or GetAddOnMetadata
local xVh1=LibStub("AceGUI-3.0")
local tZK8=LibStub("AceAddon-3.0"):GetAddon("HonziLoot",true)
local O1ZNyze=LibStub("AceAddon-3.0"):NewAddon("HonziLootMaster","AceEvent-3.0")O1ZNyze.version=y("HonziLootMaster","Version")
O1ZNyze.defaultVersionCheckMessage="We use a bidding addon HonziLoot in this community. You must download it or update to the latest version to be eligible for bids and payout (https://www.curseforge.com/wow/addons/honziloot) or #rules"
function O1ZNyze:OnInitialize()SLASH_HONZILOOTMASTER1="/hlm"SlashCmdList["HONZILOOTMASTER"]=function(...)
self:ProcessCommand("hlm",...)end;if
self:GetPref("DebugLog")then tZK8.enableDebugLog=true end
self:RegisterOptionsTable()self:UpdateAutoVersionChecker()
tZK8:RegisterCallback(tZK8.MESSAGE.VERSION_CHECK_RESPONSE,function(sDWpzoe1,sDWpzoe1,_,zxWh)
self:OnVersionCheckReceved(_,zxWh)end)self.master=O1ZNyze.Master:Create()end
function O1ZNyze:ProcessCommand(pao,...)if pao~="hlm"then return end;local SiYV=kGF_(1,...)
if SiYV=="opt"then
if Settings and
Settings.OpenToCategory then
Settings.OpenToCategory("HonziLootMaster")else InterfaceOptionsFrame_Show()
InterfaceOptionsFrame_OpenToCategory("HonziLootMaster")end elseif tZK8.initializing then
tZK8:Info("Initializing... one moment please!")tZK8.commandQueue[pao]=self elseif SiYV=="check"then
tZK8:Info("Starting version check...")self:StartVersionCheck(true,false)elseif SiYV=="dlog"then
self:ShowLogWindow(tZK8.debugLog)elseif SiYV=="export"then
self:ShowLogWindow(self.master.session.log)elseif SiYV=="export bids"then
self:ShowLogWindow(self.master.session.bidLog)else self.master:Toggle()end end
function O1ZNyze:SetPref(R,HQkV9H9E)
if not self.prefs then self.prefs=HonziLootMasterPrefs or{}end;local x07p=false;if
(R=="AutoVersionCheck"or R=="AutoVersionCheckInterval")and HQkV9H9E~=self.prefs[R]then
x07p=true end;if R=="DebugLog"then
tZK8.enableDebugLog=HQkV9H9E end;self.prefs[R]=HQkV9H9E
HonziLootMasterPrefs=self.prefs;if x07p then self:UpdateAutoVersionChecker()end end
function O1ZNyze:GetPref(RF5i,ITW4Q7)
if not self.prefs then self.prefs=HonziLootMasterPrefs or{}end;if self.prefs[RF5i]==nil then return ITW4Q7 end
local nCZKW9=self.prefs[RF5i]
if type(ITW4Q7)=='number'then return tonumber(nCZKW9)else return nCZKW9 end end
function O1ZNyze:GetDefaultMinBid(xJhC4ux)local een2Bghx=self:GetPref("MinBids",{})
return
een2Bghx[xJhC4ux.id]or self:GetPref("DefaultMinBid",1000)end
function O1ZNyze:SaveMinBid(GXe1,d1h1IP)local _ig=self:GetPref("MinBids",{})
_ig[GXe1.id]=d1h1IP;self:SetPref("MinBids",_ig)end
function O1ZNyze:ShowLogWindow(rmvJ)if not rmvJ then return end
local TkZW=rmvJ.name:gsub("%s+","")
local QUU=O1ZNyze.GUI:CreateTextWindow(TkZW,rmvJ.name)QUU.editBox:SetText(rmvJ:Dump())
QUU:Show()QUU.editBox:SetFocus()
QUU.editBox:HighlightText(0,-1)end
function O1ZNyze:UpdateAutoVersionChecker()local KzkgZ=self:GetPref("AutoVersionCheck")
local qoZTKbx=self.autoCheckTimer
if qoZTKbx then qoZTKbx:Cancel()self.autoCheckTimer=nil end;self.autoVersionCheckResults={}if not KzkgZ then return end
local pF3x8xeP=k6FPDU.max(10,self:GetPref("AutoVersionCheckInterval",600))
self.autoCheckTimer=gj46plV.NewTicker(pF3x8xeP,function()local EgOy=szaqL4K2("player")
if not EgOy then return end;local ja,weKzLXG=woYKcn(EgOy)if weKzLXG~=2 then return end
if Q_TNN("player")then return end;if APJK()then return end;self:StartVersionCheck(false,true)end)end
function O1ZNyze:StartVersionCheck(okGR,qffm)
if self.checkTimer then self.checkTimer:Cancel()end;self.versionCheckResults={}
self.checkTimer=gj46plV.NewTimer(3,function()self.checkTimer=nil
self:ProcessVersionCheckResults(okGR,qffm)end)tZK8:Broadcast(tZK8.MESSAGE.VERSION_CHECK)end
function O1ZNyze:OnVersionCheckReceved(P48MA8Pv,OZFm)if self.versionCheckResults then
self.versionCheckResults[P48MA8Pv]=OZFm end end
function O1ZNyze:ProcessVersionCheckResults(hK0et,TniQ)local DK=self.versionCheckResults;if not DK then return end
local Kii1qL={}local MzAp9={}local EaI=IsInRaid()and'raid'or'party'
for g6s0=1,GetNumGroupMembers()
do local n2ULm_t=EaI..g6s0;local BDe3O=QN(n2ULm_t,true)
if
BDe3O and BDe3O~=tZK8.player then local hF_=DK[BDe3O]
if not hF_ then CZ.insert(Kii1qL,BDe3O)if TniQ then
self:SendVersionCheckWhisper(BDe3O,
0.5* (#Kii1qL+#MzAp9))end elseif
self:CompareVersion(hF_,tZK8.version)>0 then CZ.insert(MzAp9,BDe3O)if TniQ then
self:SendVersionCheckWhisper(BDe3O,0.5* (#
Kii1qL+#MzAp9))end end end end;local tBzI=#Kii1qL;local o7sge3BD=#MzAp9;if hK0et and tBzI>0 then
tZK8:Info(tBzI,"without addon:",CZ.concat(Kii1qL,", "))end;if hK0et and o7sge3BD>0 then
tZK8:Info(o7sge3BD,"with outdated version:",CZ.concat(MzAp9,", "))end
if
hK0et and tBzI+o7sge3BD==0 then tZK8:Info("Everyone has up-to-date addon")end;self.versionCheckResults=nil end
function O1ZNyze:SendVersionCheckWhisper(zis,wrR)
gj46plV.After(wrR,function()
local XCVO7=self:GetPref("AutoVersionCheckMessage",self.defaultVersionCheckMessage)OgabrEp(XCVO7,"WHISPER",nil,zis)end)end
function O1ZNyze:CompareVersion(ISSX,JukFfp)local QAJvAG="([^.]*).([^.]*).([^.]*)"
local _VlAxP,YmL,_aFFbH=ISSX:match(QAJvAG)local fJVoOnmC,u,CXYAAr=JukFfp:match(QAJvAG)
if fJVoOnmC>_VlAxP then return 1 end;if fJVoOnmC<_VlAxP then return-1 end;if u>YmL then return 1 end
if u<YmL then return-1 end;if CXYAAr>_aFFbH then return 1 end;if CXYAAr<_aFFbH then return-1 end;return 0 end