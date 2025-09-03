
local RQ3kxBf=LibStub("AceAddon-3.0"):GetAddon("HonziLoot",true)if not RQ3kxBf then return end
local JDEtm=LibStub("AceAddon-3.0"):GetAddon("HonziLootMaster")local mi=LibStub("LibTextureNames-1.0",true)
local QJ,UxEZB,ZliuMhg,wq0HiIQw=math,setmetatable,string,table;local IwuIjThs=date;local z0Z78Wy={}function z0Z78Wy:_Create(WN1)WN1=WN1 or{}UxEZB(WN1,self)
self.__index=self;return WN1 end;function z0Z78Wy:Write()end;function z0Z78Wy:Strike()
end;function z0Z78Wy:Dump()end;function z0Z78Wy:Clear()end
local ar1=z0Z78Wy:_Create()RQ3kxBf.DebugLog=ar1;function ar1:Create()return
ar1:_Create({name="Debug Log",lines={}})end
function ar1:Write(...)
local rNZw=ZliuMhg.format("%s %s",IwuIjThs("%H:%M:%S"),wq0HiIQw.concat({...}," "))wq0HiIQw.insert(self.lines,rNZw)end
function ar1:Dump()local n="HonziLoot "..RQ3kxBf.version.."\n"return n..
wq0HiIQw.concat(self.lines,"\n")end;function ar1:Clear()self.lines={}end
RQ3kxBf.debugLog=ar1:Create()local zJ=z0Z78Wy:_Create()RQ3kxBf.SessionLog=zJ
function zJ:Create()return
zJ:_Create({name="Session Log",assignments={},indexes={}})end;function zJ:Count()return#self.assignments end
function zJ:Write(wBkgLnG)
if not wBkgLnG then return end;self:Strike(wBkgLnG)
local Tnk={id=wBkgLnG.id or 0,texture=wBkgLnG.texture or 0,name=
wBkgLnG.name or"",winner=wBkgLnG:GetWinner()or"No Buyer",price=
wBkgLnG:GetSalePrice()or"Unsold"}wq0HiIQw.insert(self.assignments,Tnk)self.indexes[wBkgLnG]=
#self.assignments end
function zJ:Strike(QtX2)local VWuef3Xz=self.indexes[QtX2]
if VWuef3Xz then
wq0HiIQw.remove(self.assignments,VWuef3Xz)self.indexes[QtX2]=nil
for QtX2,JFNd99Q in pairs(self.indexes)do if JFNd99Q>VWuef3Xz then self.indexes[QtX2]=
JFNd99Q-1 end end end end
function zJ:Dump()local nF6m_E0a=#self.assignments;if nF6m_E0a==0 then return""end
local WBeaGxto={}
for TY=1,nF6m_E0a do local ts=self.assignments[TY]local ROTweI=""
if ts.price~="Unsold"or
JDEtm:GetPref("ExportUnsold")then if JDEtm:GetPref("ExportItemID")then
ROTweI=ROTweI..ts.id..";"end;if JDEtm:GetPref("ExportIconID")then ROTweI=ROTweI..ts.texture..
";"end
if
JDEtm:GetPref("ExportIconName")and mi then
local aZFuVrwW=mi:Lookup(ts.texture)or""
local D0tWgtJ=(aZFuVrwW:match(".*/(.+)$")or""):lower()ROTweI=ROTweI..D0tWgtJ..";"end
ROTweI=ZliuMhg.format("%s%s;%s;%s",ROTweI,ts.name,ts.winner,ts.price)wq0HiIQw.insert(WBeaGxto,ROTweI)end end;return wq0HiIQw.concat(WBeaGxto,"\n")end;function zJ:Clear()self.assignments={}self.indexes={}end
local Cfp9=z0Z78Wy:_Create()RQ3kxBf.BidLog=Cfp9;function Cfp9:Create()return
Cfp9:_Create({name="Bid Log",bidsByPlayer={},count=0})end;function Cfp9:Count()return
self.count end
function Cfp9:Write(f5jNLNnB,zO0sMwKZ,NTo6AnF)
if not zO0sMwKZ or not NTo6AnF then return end;local CEMPg8K=self.bidsByPlayer[zO0sMwKZ]
if not CEMPg8K then CEMPg8K={count=0}
self.bidsByPlayer[zO0sMwKZ]=CEMPg8K;self.count=self.count+1 end
if not CEMPg8K[f5jNLNnB]then CEMPg8K.count=CEMPg8K.count+1 end;CEMPg8K[f5jNLNnB]=NTo6AnF end
function Cfp9:Strike(Pwyrz0Yp,Aaqyfq)
for fxTBu,B40zIteV in pairs(self.bidsByPlayer)do
if
(not Aaqyfq or fxTBu==Aaqyfq)and B40zIteV[Pwyrz0Yp]then
B40zIteV.count=B40zIteV.count-1;B40zIteV[Pwyrz0Yp]=nil end end end
function Cfp9:Dump()if self.count==0 then return""end;local PpTlXVSZ={}
for QZzfTQf_,WCZlzVD in
pairs(self.bidsByPlayer)do wq0HiIQw.insert(PpTlXVSZ,QZzfTQf_)end;wq0HiIQw.sort(PpTlXVSZ)local HfT6={}
for RyMWI,POwZeF in ipairs(PpTlXVSZ)do
local WFS=self.bidsByPlayer[POwZeF]local v=0;for RyMWI,JVNep9 in pairs(WFS)do v=QJ.max(v,JVNep9)end
local I_G2uk=ZliuMhg.format("%s;%s;%s",POwZeF,WFS.count,v)wq0HiIQw.insert(HfT6,I_G2uk)end;return wq0HiIQw.concat(HfT6,"\n")end;function Cfp9:Clear()self.bids={}self.count=0 end