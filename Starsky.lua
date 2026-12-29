-- Starsky v4.9 | starss0911 | Android 10+ | compact
local Players,RS,UIS,TS,L,VU,HS=game:GetService("Players"),game:GetService("RunService"),game:GetService("UserInputService"),game:GetService("TeleportService"),game:GetService("Lighting"),game:GetService("VirtualUser"),game:GetService("HttpService")
local FB,FM,FR=Enum.Font.GothamBold,Enum.Font.GothamMedium,Enum.Font.Gotham
local LP=Players.LocalPlayer
if not LP then local t=tick(); while not LP and tick()-t<10 do task.wait(0.1); LP=Players.LocalPlayer end end
if not LP then warn("[Starsky] no LP"); return end
local Camera=workspace.CurrentCamera
if not Camera then local t=tick(); while not Camera and tick()-t<5 do task.wait(0.1); Camera=workspace.CurrentCamera end end
if not Camera then Camera=workspace:FindFirstChildOfClass("Camera") end
if not Camera then warn("[Starsky] no Camera"); return end
local PlaceId=game.PlaceId

local C={espMaster=false,boxOutline=true,boxFill=false,healthBar=true,healthText=true,nameTag=true,distanceTag=true,tracer=false,chams=false,espColor={R=255,G=30,B=250},boxThickness=1,tracerThickness=1,textSize=10,chamsTransparency=25,espOffscreen=false,espMaxDist=0,speedHack=false,speed=100,jumpPower=false,jump=80,infiniteJump=false,fly=false,flySpeed=700,noclip=false,fullbright=false,noFog=false,aimbot=false,showFov=true,aimFov=150,aimSmooth=10,aimPart="Head",teamCheck=true,aimUnlimited=false,hitbox=false,hitboxSize=10,antiFreeze=false,antiRagdoll=false,antiVoid=false,antiTpBack=false,autoRespawn=false,antiAfk=false,autoSave=true,autoSaveMap=true,tpSlots={},autoPlay=false,tpDelay=2500,unlimitedRounds=true,rounds=1,waitStart=0,tpBack=15,tpUp=8,specMaxZoom=5000,followTarget=false,themeIndex=1}
local Themes={{"Midnight Star",{8,14,40},{255,255,255}},{"Neon Ocean",{4,18,38},{0,225,255}},{"Royal Violet",{18,8,44},{190,90,255}},{"Ember Flame",{24,8,4},{255,150,0}},{"Toxic Lime",{6,22,8},{150,255,0}},{"Blood Moon",{26,4,8},{255,50,70}},{"Cyber Gold",{14,14,26},{255,210,0}},{"Arctic Spark",{8,18,30},{110,230,255}}}
local TIdx=C.themeIndex; local PINK=Color3.fromRGB(255,65,120)

-- KEY SETS: global vs map vs always-skip
local MAP_KEYS={"tpSlots","tpBack","tpUp","specMaxZoom","tpDelay","unlimitedRounds","rounds","waitStart","espMaxDist","espOffscreen","followTarget"}
local SKIP_SAVE={"tpSlots","autoPlay"}
local function mkset(list) local s={} for _,k in ipairs(list) do s[k]=true end return s end
local MAP_SET,SKIP_SET=mkset(MAP_KEYS),mkset(SKIP_SAVE)

local function new(cl,t,p) local i=Instance.new(cl); for k,v in pairs(t) do i[k]=v end; if p then i.Parent=p end; return i end
local function co(i,r) return new("UICorner",{CornerRadius=UDim.new(0,r)},i) end
local function st(i,c,w,tr) return new("UIStroke",{Color=c or Color3.fromRGB(8,12,30),Thickness=w or 2,Transparency=tr or 0,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},i) end
local function cl(v,l,h) return v<l and l or v>h and h or v end
local function ct(c) return (0.299*c.R+0.587*c.G+0.114*c.B)>0.55 and Color3.fromRGB(10,12,30) or Color3.new(1,1,1) end
local function gp(t,p) local c=t; for k in string.gmatch(p,"[^.]+") do if type(c)~="table" then return nil end; c=c[k] end; return c end
local function sp(t,p,v) local ps={}; for k in string.gmatch(p,"[^.]+") do table.insert(ps,k) end; local c=t; for i=1,#ps-1 do if type(c[ps[i]])~="table" then c[ps[i]]={} end; c=c[ps[i]] end; c[ps[#ps]]=v end
local function A() local p=Themes[TIdx] or Themes[1]; return Color3.fromRGB(p[3][1],p[3][2],p[3][3]) end
local function BG() local p=Themes[TIdx] or Themes[1]; return Color3.fromRGB(p[2][1],p[2][2],p[2][3]) end
local function fmt(v) return v==math.floor(v) and tostring(math.floor(v)) or tostring(v) end
local function getTpOffset() return CFrame.new(0,C.tpUp or 8,C.tpBack or 15) end

local gui=Instance.new("ScreenGui"); gui.Name="StarskyUI"; gui.ResetOnSpawn=false; gui.IgnoreGuiInset=true; gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling; gui.DisplayOrder=2147483647; gui.Enabled=true
local function tryP(c) if not c then return false end; local ok=pcall(function() gui.Parent=c end); return ok and gui.Parent==c end
local parented,pname=false,"?"
local pg=LP:FindFirstChild("PlayerGui"); if not pg then local ok,r=pcall(function() return LP:WaitForChild("PlayerGui",5) end); if ok then pg=r end end
if tryP(pg) then parented=true; pname="PlayerGui" end
if not parented and type(gethui)=="function" then local ok,h=pcall(gethui); if ok and tryP(h) then parented=true; pname="gethui" end end
if not parented then local ok,cg=pcall(function() return game:GetService("CoreGui") end); if ok and tryP(cg) then parented=true; pname="CoreGui" end end
if not parented then warn("[Starsky] cannot parent"); return end
print("[Starsky] parented: "..pname)

local function showToast(msg,color)
    local t=new("TextLabel",{AnchorPoint=Vector2.new(0.5,0),Size=UDim2.fromOffset(280,36),Position=UDim2.new(0.5,0,0,50),BackgroundColor3=color or Color3.fromRGB(0,180,80),BorderSizePixel=0,Text=msg,Font=FB,TextSize=14,TextColor3=Color3.new(1,1,1),ZIndex=2147483647},gui)
    co(t,12); task.spawn(function() task.wait(2.2); for i=1,20 do t.TextTransparency=i/20; t.BackgroundTransparency=i/20; task.wait(0.03) end; t:Destroy() end)
end

local alive,espObjs=true,{}
local origLight,lightTouched=nil,false
local accentBinds,bgBinds,stateRefresh,selectors={},{},{},{}
local activeTab,defWalk,defJump=1,16,50
local scriptTPUntil,lastSafe,lastPos=0,nil,nil
local specActive,specSelected,tpTarget=false,nil,nil
local specOrigMax,specOrigMin=nil,nil
local specPendingUntil,specLastEnsure=0,0
local autoPlayRun,respawnPending=false,false
local slotContainer,slotNameBox
local refreshSlots=function() end; local refreshSelectors=function() end; local updateFov=function() end
local saveGlobal,loadGlobal,saveMap,loadMap; local touchConfig=function() end; local flushSave=function() end
local hitboxStore,hitboxActive={},false
local specHud,specAvatar,specName,specCountLbl,specAvatarStroke

local function refreshAccent() for _,f in ipairs(accentBinds) do pcall(f) end end
local function refreshBg() for _,b in ipairs(bgBinds) do pcall(function() local i=b.inst; if b.mode=="panel" or b.mode=="mini" then i.BackgroundColor3=BG() elseif b.mode=="section" then i.BackgroundColor3=BG():Lerp(Color3.new(1,1,1),0.06) elseif b.mode=="row" then i.BackgroundColor3=BG():Lerp(Color3.new(1,1,1),0.11) elseif b.mode=="trackOff" then i.BackgroundColor3=BG():Lerp(Color3.new(1,1,1),0.22) end end) end end
local function bindBg(i,m) table.insert(bgBinds,{inst=i,mode=m}) end
local function refreshAll() for _,f in ipairs(stateRefresh) do pcall(f) end end

local FOLDER="Starsky"; local globalPath=FOLDER.."/settings_global.json"; local mapPath=FOLDER.."/map_"..tostring(PlaceId)..".json"
local execName="unknown"; if type(identifyexecutor)=="function" then local ok,n=pcall(identifyexecutor); if ok and type(n)=="string" then execName=n end end
local function fsOK() return type(writefile)=="function" and type(readfile)=="function" end
local function saveJSON(p,t) if not fsOK() then return false end; local ok=pcall(function() if type(makefolder)=="function" and type(isfolder)=="function" and not isfolder(FOLDER) then makefolder(FOLDER) end; writefile(p,HS:JSONEncode(t)) end); return ok end
local function loadJSON(p,d) if not fsOK() then return d end; if type(isfile)=="function" then local ok2,ex=pcall(function() return isfile(p) end); if not ok2 or not ex then return d end end; local ok,r=pcall(function() return HS:JSONDecode(readfile(p)) end); if ok and type(r)=="table" then return r end; return d end

-- STREAMING HELPER
local function ensureStream(pos,waitSec)
    if not pos then return end
    if workspace.StreamingEnabled then
        pcall(function() workspace:RequestStreamAroundAsync(pos,5) end)
        if waitSec and waitSec>0 then task.wait(waitSec) end
    end
end
local function getChar() local ch=LP.Character; if not ch then return nil,nil,nil end; return ch,ch:FindFirstChildOfClass("Humanoid"),ch:FindFirstChild("HumanoidRootPart") end
local function getCharPos(ch)
    if not ch then return nil end
    local hrp=ch:FindFirstChild("HumanoidRootPart"); if hrp then return hrp.Position end
    local ok,pv=pcall(function() return ch:GetPivot().Position end); if ok and pv and pv.Magnitude>0 then return pv end
    local b=ch:FindFirstChildWhichIsA("BasePart"); if b then return b.Position end
    return nil
end

-- TP streaming-aware retry
local function tpToPos(pos)
    if not pos then return false end
    local _,_,hrp0=getChar(); if not hrp0 then return false end
    ensureStream(pos,0.5); scriptTPUntil=tick()+2.0
    for attempt=1,4 do
        local _,_,hrp=getChar(); if not hrp then return false end
        pcall(function() hrp.Anchored=true end); pcall(function() hrp.AssemblyLinearVelocity=Vector3.zero end); pcall(function() hrp.Velocity=Vector3.zero end)
        pcall(function() hrp.CFrame=CFrame.new(pos) end); task.wait(0.06); pcall(function() hrp.Anchored=false end); lastPos=pos; task.wait(0.28)
        local _,_,hrp2=getChar(); if hrp2 and (hrp2.Position-pos).Magnitude<50 then return true end
    end
    return false
end
local function tpToPlayer(p,quick)
    if not p or not p.Character then return false end
    local _,_,hrp0=getChar(); if not hrp0 then return false end
    local offset=getTpOffset(); local maxAttempts=quick and 2 or 5
    local basePos=getCharPos(p.Character); local far=basePos and (basePos-hrp0.Position).Magnitude>150
    scriptTPUntil=tick()+6.0
    for attempt=1,maxAttempts do
        if not p or not p.Character then return false end
        local curPos=getCharPos(p.Character); if curPos then ensureStream(curPos, far and 0.9 or 0.15) end
        local thrp=p.Character:FindFirstChild("HumanoidRootPart")
        if not thrp then local waited=0; while not thrp and waited<2.5 do task.wait(0.15); waited=waited+0.15; local cp=getCharPos(p.Character); if cp then ensureStream(cp,0) end; thrp=p.Character and p.Character:FindFirstChild("HumanoidRootPart") end end
        if thrp then
            local dest=thrp.CFrame*offset; local _,_,hrp=getChar(); if not hrp then return false end
            pcall(function() hrp.Anchored=true end); pcall(function() hrp.AssemblyLinearVelocity=Vector3.zero end); pcall(function() hrp.Velocity=Vector3.zero end)
            pcall(function() hrp.CFrame=dest end); task.wait(0.07); pcall(function() hrp.Anchored=false end); lastPos=dest.Position; task.wait(0.32)
            local _,_,hrp2=getChar(); if hrp2 and (hrp2.Position-dest.Position).Magnitude<80 then return true end
        end
        task.wait(0.1)
    end
    return false
end
local function tpAll() task.spawn(function() for _,p in ipairs(Players:GetPlayers()) do if p~=LP then tpToPlayer(p,true); task.wait(0.55) end end end) end
local function tpToFurthest()
    local _,_,hrp=getChar(); if not hrp then return end
    local best,bestD=nil,-1
    for _,p in ipairs(Players:GetPlayers()) do if p~=LP and p.Character then local h=p.Character:FindFirstChild("HumanoidRootPart"); local hu=p.Character:FindFirstChildOfClass("Humanoid"); if h and hu and hu.Health>0 then local d=(h.Position-hrp.Position).Magnitude; if d>bestD then bestD=d; best=p end end end end
    if best then tpToPlayer(best) end
end
local function tpToRandom()
    local list={}
    for _,p in ipairs(Players:GetPlayers()) do if p~=LP and p.Character then local h=p.Character:FindFirstChild("HumanoidRootPart"); local hu=p.Character:FindFirstChildOfClass("Humanoid"); if h and hu and hu.Health>0 then table.insert(list,p) end end end
    if #list>0 then tpToPlayer(list[math.random(1,#list)]) end
end
local function natSort(a,b) local an,bn=tonumber(string.match(a,"%d+") or ""),tonumber(string.match(b,"%d+") or ""); if an and bn and an~=bn then return an<bn end; return a<b end
local function slotNames() local n={}; for k in pairs(C.tpSlots) do table.insert(n,k) end; table.sort(n,natSort); return n end
local function startAutoPlay()
    if autoPlayRun then return end; autoPlayRun=true
    task.spawn(function()
        if C.waitStart>0 then task.wait(C.waitStart/1000) end
        local round=0
        while autoPlayRun and alive and gui.Parent do
            local names=slotNames(); if #names==0 then break end
            for _,nm in ipairs(names) do
                if not autoPlayRun or not alive then break end
                local p=C.tpSlots[nm]; if p and type(p.x)=="number" then tpToPos(Vector3.new(p.x,p.y,p.z)) end
                task.wait(math.max(C.tpDelay,100)/1000)
            end
            round=round+1; if not C.unlimitedRounds and round>=C.rounds then break end
            task.wait(math.max(C.tpDelay,100)/1000)
        end
        autoPlayRun=false; C.autoPlay=false; refreshAll()
    end)
end
local function findAimTarget()
    local best,bestPos=nil,nil; local vp=Camera.ViewportSize; local cx,cy=vp.X/2,vp.Y/2
    if C.aimUnlimited then
        local bestD=math.huge
        for _,p in ipairs(Players:GetPlayers()) do if p~=LP then local same=p.Team and LP.Team and p.Team==LP.Team
            if not (C.teamCheck and same) then local ch=p.Character; local hum=ch and ch:FindFirstChildOfClass("Humanoid"); local hrp=ch and ch:FindFirstChild("HumanoidRootPart"); local head=ch and ch:FindFirstChild("Head")
                if ch and hum and hum.Health>0 and hrp then local part=(C.aimPart=="Torso") and hrp or (head or hrp); local d=(part.Position-Camera.CFrame.Position).Magnitude; if d<bestD then bestD=d; best=p; bestPos=part.Position end end
            end
        end end
    else
        local bestD=C.aimFov
        for _,p in ipairs(Players:GetPlayers()) do if p~=LP then local same=p.Team and LP.Team and p.Team==LP.Team
            if not (C.teamCheck and same) then local ch=p.Character; local hum=ch and ch:FindFirstChildOfClass("Humanoid"); local hrp=ch and ch:FindFirstChild("HumanoidRootPart"); local head=ch and ch:FindFirstChild("Head")
                if ch and hum and hum.Health>0 and hrp then local part=(C.aimPart=="Torso") and hrp or (head or hrp); local sp2,on=Camera:WorldToViewportPoint(part.Position)
                    if on and sp2.Z>0 then local d=math.sqrt((sp2.X-cx)^2+(sp2.Y-cy)^2); if d<=bestD then bestD=d; best=p; bestPos=part.Position end end
                end
            end
        end end
    end
    return best,bestPos
end
local function restoreCam() if specActive then return end; if Camera.CameraType~=Enum.CameraType.Custom then Camera.CameraType=Enum.CameraType.Custom end; local _,hum=getChar(); if hum and Camera.CameraSubject~=hum then Camera.CameraSubject=hum end end
local function captureLight() if not origLight then origLight={B=L.Brightness,A=L.Ambient,O=L.OutdoorAmbient,S=L.GlobalShadows,F=L.FogEnd} end end
local function restoreLight() if origLight then L.Brightness=origLight.B; L.Ambient=origLight.A; L.OutdoorAmbient=origLight.O; L.GlobalShadows=origLight.S; L.FogEnd=origLight.F end end
local function updateLighting()
    if C.fullbright or C.noFog then captureLight(); lightTouched=true
        if C.fullbright then L.Brightness=2; L.Ambient=Color3.new(1,1,1); L.OutdoorAmbient=Color3.new(1,1,1); L.GlobalShadows=false
        else L.Brightness=origLight.B; L.Ambient=origLight.A; L.OutdoorAmbient=origLight.O; L.GlobalShadows=origLight.S end
        L.FogEnd=C.noFog and 1000000 or origLight.F
    elseif lightTouched then restoreLight(); lightTouched=false end
end

local function hitboxApply()
    local sz=Vector3.new(C.hitboxSize,C.hitboxSize,C.hitboxSize)
    for _,plr in ipairs(Players:GetPlayers()) do if plr~=LP and plr.Character then for _,pt in ipairs(plr.Character:GetChildren()) do if pt:IsA("BasePart") then
        if not hitboxStore[pt] then hitboxStore[pt]={size=pt.Size,cancollide=pt.CanCollide,massless=pt.Massless} end
        pcall(function() pt.Size=sz; pt.CanCollide=false; pt.Massless=true end)
    end end end end
end
local function hitboxRestore() for pt,d in pairs(hitboxStore) do if pt and pt.Parent then pcall(function() pt.Size=d.size; pt.CanCollide=d.cancollide; pt.Massless=d.massless end) end end; hitboxStore={} end

local flyBV,flyBG,flyVert=nil,nil,0
local function startFly()
    local _,hum,hrp=getChar(); if not hrp or not hum or (flyBV and flyBV.Parent) then return end
    flyBV=new("BodyVelocity",{Name="StarskyFly",MaxForce=Vector3.new(1e5,1e5,1e5),Velocity=Vector3.zero},hrp)
    flyBG=new("BodyGyro",{Name="StarskyGyro",MaxTorque=Vector3.new(1e5,1e5,1e5),P=1e4},hrp); flyVert=0; hum.PlatformStand=true
end
local function stopFly() if flyBV then pcall(function() flyBV:Destroy() end); flyBV=nil end; if flyBG then pcall(function() flyBG:Destroy() end); flyBG=nil end; local _,hum=getChar(); if hum then hum.PlatformStand=false end; flyVert=0 end
local function updateFly()
    if not flyBV then return end
    if not flyBV.Parent then flyBV=nil; if flyBG then flyBG=nil end; return end
    local _,hum,hrp=getChar(); if not hrp then return end
    local look=Camera.CFrame.LookVector; local right=Camera.CFrame.RightVector; local hs=Vector2.zero
    local ok,pad=pcall(function() return UIS:GetGamepadState(Enum.UserInputType.Gamepad1) end)
    if ok and pad and pad[Enum.KeyCode.Thumbstick1] then local p=pad[Enum.KeyCode.Thumbstick1].Position; hs=Vector2.new(p.X,p.Y) end
    if hs.Magnitude<0.05 and hum then local md=hum.MoveDirection; if md.Magnitude>0.01 then hs=Vector2.new(md:Dot(right),-md:Dot(look)) end end
    local vert=flyVert
    if ok and pad and pad[Enum.KeyCode.Thumbstick2] then vert=-pad[Enum.KeyCode.Thumbstick2].Position.Y end
    if UIS:IsKeyDown(Enum.KeyCode.Space) then vert=1 end; if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then vert=-1 end
    local dir=Vector3.zero; if hs.Magnitude>0.05 then dir=look*(-hs.Y)*C.flySpeed+right*hs.X*C.flySpeed end; dir+=Vector3.new(0,vert*C.flySpeed,0)
    flyBV.Velocity=dir; flyBG.CFrame=CFrame.new(hrp.Position,hrp.Position+look)
end

local function clearAfkFlags() for _,n in ipairs({"Idled","Idle","AFK","AFKValue","IsIdle"}) do local v=LP:FindFirstChild(n); if v and v:IsA("BoolValue") and v.Value then v.Value=false end end end
local function antiAfkTick()
    pcall(function() VU:CaptureController() end); pcall(function() VU:ClickButton1(Vector2.new(0,0)) end)
    pcall(function() VU:Button1Down(Vector2.new(0,0)) end); pcall(function() VU:Button1Up(Vector2.new(0,0)) end)
    pcall(function() if type(mousemoverel)=="function" then mousemoverel(1,0); mousemoverel(-1,0) end end)
    clearAfkFlags()
    local _,hum,hrp=getChar()
    if hum and hrp and hum.Health>0 then pcall(function() hum:ChangeState(Enum.HumanoidStateType.Jumping) end); pcall(function() hrp.AssemblyLinearVelocity=hrp.AssemblyLinearVelocity+Vector3.new(0,0.15,0) end) end
end

task.spawn(function() local ch=LP.Character or LP.CharacterAdded:Wait(); local h=ch and ch:WaitForChild("Humanoid",10); if h then defWalk=h.WalkSpeed; defJump=h.JumpPower end end)
LP.CharacterAdded:Connect(function(ch) task.wait(0.5); local h=ch:FindFirstChildOfClass("Humanoid"); if h then defWalk=h.WalkSpeed; defJump=h.JumpPower end; lastPos=nil; lastSafe=nil; flyBV=nil; flyBG=nil; flyVert=0; clearAfkFlags(); if C.fly then task.wait(0.3); startFly() end end)

local espLayer=new("Frame",{Name="ESPLayer",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Active=false,ClipsDescendants=false,ZIndex=1},gui)
local fovCircle=new("Frame",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,0),Size=UDim2.fromOffset(300,300),BackgroundTransparency=1,BorderSizePixel=0,Visible=false,ZIndex=40},gui)
co(fovCircle,999999); local fovStroke=st(fovCircle,Color3.new(1,1,1),1.5,0.4)
updateFov=function() local d=C.aimFov*2; fovCircle.Size=UDim2.fromOffset(d,d); fovCircle.Visible=C.aimbot and C.showFov and not C.aimUnlimited; fovStroke.Color=A() end

local vp=Camera.ViewportSize; if vp.X<100 or vp.Y<100 then vp=Vector2.new(400,800) end
local panelW=cl(vp.X-30,280,360); local panelH=cl(vp.Y-110,260,620)
local panel=new("Frame",{Name="Panel",Size=UDim2.fromOffset(panelW,panelH),Position=UDim2.new(0.5,-panelW/2,0.5,-panelH/2),BackgroundColor3=Color3.fromRGB(12,18,48),BorderSizePixel=0,ClipsDescendants=true,ZIndex=50,Visible=true},gui)
co(panel,18); st(panel,Color3.fromRGB(8,12,30),3,0); bindBg(panel,"panel")
local header=new("Frame",{Size=UDim2.new(1,0,0,58),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=51},panel); co(header,18)
local grad=new("UIGradient",{Rotation=0,Color=ColorSequence.new(Color3.fromRGB(20,30,80),Color3.fromRGB(30,45,110))},header)
table.insert(accentBinds,function() grad.Color=ColorSequence.new(BG():Lerp(A(),0.30),BG():Lerp(A(),0.10)) end)
local dragArea=new("Frame",{Size=UDim2.new(1,-94,1,0),BackgroundTransparency=1,ZIndex=52},header)
new("TextLabel",{Size=UDim2.new(1,-16,0,30),Position=UDim2.new(0,12,0,4),BackgroundTransparency=1,RichText=true,Text='<font color="#FFD23F">★</font> STARSKY',Font=FB,TextSize=21,TextColor3=Color3.new(1,1,1),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=53},dragArea)
new("TextLabel",{Size=UDim2.new(1,-16,0,16),Position=UDim2.new(0,12,0,33),BackgroundTransparency=1,Text="v4.9 • by starss0911",Font=FM,TextSize=11,TextColor3=Color3.fromRGB(235,235,255),TextTransparency=0.15,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=53},dragArea)
local minBtn=new("TextButton",{Size=UDim2.fromOffset(32,32),Position=UDim2.new(1,-80,0,13),BackgroundColor3=Color3.fromRGB(20,26,70),Text="—",Font=FB,TextSize=17,TextColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=55,AutoButtonColor=false},header); co(minBtn,10); st(minBtn,Color3.fromRGB(8,12,30),1.5,0.4)
local closeBtn=new("TextButton",{Size=UDim2.fromOffset(32,32),Position=UDim2.new(1,-42,0,13),BackgroundColor3=PINK,Text="×",Font=FB,TextSize=19,TextColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=55,AutoButtonColor=false},header); co(closeBtn,10); st(closeBtn,Color3.fromRGB(8,12,30),1.5,0.4)

local mini=new("TextButton",{Size=UDim2.fromOffset(56,56),Position=UDim2.new(0,12,0,70),BackgroundColor3=Color3.fromRGB(8,14,40),Text="",BorderSizePixel=0,Visible=false,ZIndex=60,AutoButtonColor=false},gui)
co(mini,28); st(mini,Color3.new(1,1,1),2,0.1); bindBg(mini,"mini")
local starImg=new("ImageLabel",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,0),Size=UDim2.fromOffset(34,34),BackgroundTransparency=1,BorderSizePixel=0,Image="rbxassetid://6023426926",ImageColor3=Color3.new(1,1,1),ScaleType=Enum.ScaleType.Fit,ZIndex=61,Active=false},mini)
local starFallback=new("TextLabel",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,2),Size=UDim2.fromOffset(34,34),BackgroundTransparency=1,Text="★",Font=FB,TextSize=28,TextColor3=Color3.new(1,1,1),TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.Center,Visible=false,ZIndex=62,Active=false},mini)
task.spawn(function()
    local t0=tick(); while not starImg.IsLoaded and tick()-t0<1.5 do task.wait(0.1) end
    if not starImg.IsLoaded then pcall(function() starImg.Image="rbxassetid://6031075937" end); t0=tick(); while not starImg.IsLoaded and tick()-t0<1.5 do task.wait(0.1) end end
    if not starImg.IsLoaded then starImg.Visible=false; starFallback.Visible=true end
end)
mini.MouseButton1Click:Connect(function() panel.Visible=true; mini.Visible=false end)
minBtn.MouseButton1Click:Connect(function() panel.Visible=false; mini.Visible=true end)

local function makeDrag(frame,area)
    local drag,start,sp2=false,nil,nil
    area.InputBegan:Connect(function(inp) if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then drag=true; start=inp.Position; sp2=frame.Position; inp.Changed:Connect(function() if inp.UserInputState==Enum.UserInputState.End then drag=false end end) end end)
    UIS.InputChanged:Connect(function(inp) if drag and (inp.UserInputType==Enum.UserInputType.MouseMovement or inp.UserInputType==Enum.UserInputType.Touch) then local d=inp.Position-start; frame.Position=UDim2.new(sp2.X.Scale,sp2.X.Offset+d.X,sp2.Y.Scale,sp2.Y.Offset+d.Y) end end)
end
makeDrag(panel,dragArea); makeDrag(mini,mini)

local resizeBtn=new("TextButton",{Size=UDim2.fromOffset(26,26),Position=UDim2.new(1,-28,1,-28),BackgroundColor3=Color3.fromRGB(30,40,90),Text="•",Font=FB,TextSize=19,TextColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=70,AutoButtonColor=false},panel); co(resizeBtn,8); st(resizeBtn,Color3.fromRGB(8,12,30),1.5,0.4)
local resizing,resStart,resSize=false,nil,nil
resizeBtn.InputBegan:Connect(function(inp) if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then resizing=true; resStart=inp.Position; resSize=panel.AbsoluteSize end end)
UIS.InputChanged:Connect(function(inp) if resizing and (inp.UserInputType==Enum.UserInputType.MouseMovement or inp.UserInputType==Enum.UserInputType.Touch) then local d=inp.Position-resStart; panel.Size=UDim2.fromOffset(cl(resSize.X+d.X,280,Camera.ViewportSize.X-20),cl(resSize.Y+d.Y,260,Camera.ViewportSize.Y-20)) end end)
UIS.InputEnded:Connect(function(inp) if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then resizing=false end end)

local function specAllPlayers()
    local out={}
    for _,p in ipairs(Players:GetPlayers()) do if p~=LP then table.insert(out,p) end end
    table.sort(out,function(a,b) return tostring(a.Name):lower()<tostring(b.Name):lower() end)
    return out
end
local function stopSpec()
    if not specActive then return end
    specActive=false; specPendingUntil=0
    if specOrigMax then pcall(function() LP.CameraMaxZoomDistance=specOrigMax; LP.CameraMinZoomDistance=specOrigMin or 0.5 end); specOrigMax=nil; specOrigMin=nil end
    restoreCam(); if specHud and specHud.Visible then specHud.Visible=false end
end
local function closeAll()
    flushSave(true)
    stopFly(); stopSpec(); alive=false; hitboxRestore()
    for _,e in pairs(espObjs) do
        if e.highlight then pcall(function() e.highlight:Destroy() end) end
        for _,k in ipairs({"box","fill","hpBg","hpFl","name","dist","hpTx","tracer","arrow","arrowLabel"}) do if e[k] then pcall(function() e[k]:Destroy() end) end end
    end
    if origLight then restoreLight() end
    local ch,hum=getChar(); if hum then hum.PlatformStand=false end
    if ch and C.noclip then for _,pt in ipairs(ch:GetDescendants()) do if pt:IsA("BasePart") then pt.CanCollide=true end end end
    gui:Destroy()
end
closeBtn.MouseButton1Click:Connect(closeAll)

-- SPECTATE HUD (bar horizontal tengah bawah)
specHud=new("Frame",{AnchorPoint=Vector2.new(0.5,1),Size=UDim2.fromOffset(300,58),Position=UDim2.new(0.5,0,1,-18),BackgroundColor3=Color3.fromRGB(12,18,48),BorderSizePixel=0,Visible=false,ZIndex=45},gui)
co(specHud,14); st(specHud,Color3.fromRGB(139,92,246),1.5,0.2); bindBg(specHud,"panel")
new("UIPadding",{PaddingTop=UDim.new(0,8),PaddingBottom=UDim.new(0,8),PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,10)},specHud)
new("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center},specHud)
specAvatar=new("ImageLabel",{Size=UDim2.fromOffset(42,42),BackgroundColor3=Color3.fromRGB(30,40,90),BorderSizePixel=0,Image="",ScaleType=Enum.ScaleType.Crop,LayoutOrder=1,ZIndex=46},specHud); co(specAvatar,21)
specAvatarStroke=new("UIStroke",{Color=Color3.fromRGB(139,92,246),Thickness=1.5,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},specAvatar)
table.insert(accentBinds,function() specAvatarStroke.Color=A() end)
local specInfo=new("Frame",{Size=UDim2.fromOffset(104,36),BackgroundTransparency=1,LayoutOrder=2,ZIndex=46},specHud)
new("UIListLayout",{Padding=UDim.new(0,1),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center},specInfo)
specName=new("TextLabel",{Size=UDim2.new(1,0,0,18),BackgroundTransparency=1,Text="-",Font=FB,TextSize=13,TextColor3=Color3.new(1,1,1),TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,LayoutOrder=1,ZIndex=46},specInfo)
specCountLbl=new("TextLabel",{Size=UDim2.new(1,0,0,14),BackgroundTransparency=1,Text="0 / 0",Font=FM,TextSize=11,TextColor3=Color3.fromRGB(170,180,215),TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=2,ZIndex=46},specInfo)
local specPrevBtn=new("TextButton",{Size=UDim2.fromOffset(30,30),BackgroundColor3=Color3.fromRGB(45,60,120),Text="<",Font=FB,TextSize=14,TextColor3=Color3.new(1,1,1),BorderSizePixel=0,AutoButtonColor=false,LayoutOrder=3,ZIndex=47},specHud); co(specPrevBtn,8); st(specPrevBtn,Color3.fromRGB(70,95,170),1,0.5)
local specNextBtn=new("TextButton",{Size=UDim2.fromOffset(30,30),BackgroundColor3=Color3.fromRGB(45,60,120),Text=">",Font=FB,TextSize=14,TextColor3=Color3.new(1,1,1),BorderSizePixel=0,AutoButtonColor=false,LayoutOrder=4,ZIndex=47},specHud); co(specNextBtn,8); st(specNextBtn,Color3.fromRGB(70,95,170),1,0.5)
local specStopBtn=new("TextButton",{Size=UDim2.fromOffset(48,30),BackgroundColor3=PINK,Text="STOP",Font=FB,TextSize=10,TextColor3=Color3.new(1,1,1),BorderSizePixel=0,AutoButtonColor=false,LayoutOrder=5,ZIndex=47},specHud); co(specStopBtn,8); st(specStopBtn,Color3.fromRGB(8,12,30),1.5,0.4)
makeDrag(specHud,specAvatar); makeDrag(specHud,specName)

local function startSpec()
    if not specSelected then local list=specAllPlayers(); if #list==0 then return end; specSelected=list[1] end
    if not specSelected.Character then return end
    specOrigMax=LP.CameraMaxZoomDistance; specOrigMin=LP.CameraMinZoomDistance
    pcall(function() LP.CameraMaxZoomDistance=math.max(C.specMaxZoom or 5000,1); LP.CameraMinZoomDistance=0.5 end)
    specActive=true; specPendingUntil=tick()+8; specLastEnsure=0
    local pos=getCharPos(specSelected.Character); if pos then ensureStream(pos,0) end
end
local function specCycle(dir)
    local list=specAllPlayers(); if #list==0 then stopSpec(); return end
    local idx=1; for i,p in ipairs(list) do if p==specSelected then idx=i break end end
    idx=((idx-1+dir)%#list)+1; specSelected=list[idx]; specPendingUntil=tick()+8; specLastEnsure=0
    if specSelected.Character then local pos=getCharPos(specSelected.Character); if pos then ensureStream(pos,0) end end
end
local specLastTarget=nil
local function updateSpecHud()
    if not specActive or not specSelected then if specHud.Visible then specHud.Visible=false end; specLastTarget=nil; return end
    specHud.Visible=true
    local list=specAllPlayers(); local idx=0; for i,p in ipairs(list) do if p==specSelected then idx=i break end end
    specCountLbl.Text=string.format("%d / %d",idx,#list)
    if specLastTarget~=specSelected then
        specLastTarget=specSelected; specName.Text=specSelected.Name; local uid=specSelected.UserId
        task.spawn(function() local ok,thumb=pcall(function() return Players:GetUserThumbnailAsync(uid,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size150x150) end); if ok and thumb and specSelected and specSelected.UserId==uid then specAvatar.Image=thumb end end)
    end
end
specPrevBtn.MouseButton1Click:Connect(function() specCycle(-1) end)
specNextBtn.MouseButton1Click:Connect(function() specCycle(1) end)
specStopBtn.MouseButton1Click:Connect(function() stopSpec() end)

local tabBar=new("Frame",{Size=UDim2.new(1,-20,0,40),Position=UDim2.new(0,10,0,62),BackgroundTransparency=1,ZIndex=56},panel)
new("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center},tabBar)
local tabNames={"PEMAIN","MOVE","COMBAT","SETTING"}
local tabBtns,tabCts={},{}
local function makeTabCt()
    local sf=new("ScrollingFrame",{Size=UDim2.new(1,0,1,-114),Position=UDim2.new(0,0,0,108),BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=4,ScrollBarImageColor3=Color3.new(1,1,1),ScrollBarImageTransparency=0.6,Visible=false,ZIndex=55},panel)
    new("UIPadding",{PaddingTop=UDim.new(0,8),PaddingBottom=UDim.new(0,16),PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)},sf)
    new("UIListLayout",{Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder},sf); return sf
end
for i=1,4 do tabCts[i]=makeTabCt() end
local function applyTabState() for j,b in ipairs(tabBtns) do if j==activeTab then b.BackgroundColor3=A(); b.TextColor3=ct(A()) else b.BackgroundColor3=BG():Lerp(Color3.new(1,1,1),0.14); b.TextColor3=Color3.fromRGB(235,240,255) end end end
for i,nm in ipairs(tabNames) do
    local b=new("TextButton",{Size=UDim2.new(0.25,-6,1,0),BackgroundColor3=Color3.fromRGB(30,40,90),Text=nm,Font=FB,TextSize=12,TextColor3=Color3.new(1,1,1),BorderSizePixel=0,LayoutOrder=i,ZIndex=57,AutoButtonColor=false},tabBar)
    co(b,10); st(b,Color3.fromRGB(70,95,170),1,0.5); tabBtns[i]=b
    b.MouseButton1Click:Connect(function() activeTab=i; for j,c in ipairs(tabCts) do c.Visible=(j==i) end; applyTabState() end)
end
tabCts[1].Visible=true; applyTabState()

local function mRow(parent,h,order) local r=new("Frame",{Size=UDim2.new(1,0,0,h),BackgroundColor3=Color3.fromRGB(24,33,74),BorderSizePixel=0,LayoutOrder=order or 1},parent); co(r,10); st(r,Color3.fromRGB(70,95,170),1,0.5); bindBg(r,"row"); return r end
local function makeSection(parent,title,order)
    local sec=new("Frame",{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=Color3.fromRGB(18,26,60),BorderSizePixel=0,LayoutOrder=order or 1},parent)
    co(sec,12); st(sec,Color3.fromRGB(70,95,170),1,0.5); bindBg(sec,"section")
    new("UIPadding",{PaddingTop=UDim.new(0,8),PaddingBottom=UDim.new(0,8),PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)},sec)
    new("UIListLayout",{Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder},sec)
    local hl=new("TextLabel",{Size=UDim2.new(1,0,0,18),BackgroundTransparency=1,RichText=true,Text=title,Font=FB,TextSize=12,TextColor3=Color3.new(1,1,1),TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=0,ZIndex=2},sec)
    local function setT() local c=A(); hl.Text=string.format('<font color="#%02X%02X%02X">▍</font> %s',math.floor(c.R*255+0.5),math.floor(c.G*255+0.5),math.floor(c.B*255+0.5),title) end
    setT(); table.insert(accentBinds,setT)
end
local function makeNote(parent,text,order) new("TextLabel",{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Text=text,Font=FR,TextSize=11,TextColor3=Color3.fromRGB(180,190,225),TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=order or 1,ZIndex=2},parent) end
local function makeToggle(parent,label,key,order,cb)
    local row=mRow(parent,40,order)
    new("TextLabel",{Size=UDim2.new(1,-70,1,0),Position=UDim2.new(0,10,0,0),BackgroundTransparency=1,Text=label,Font=FM,TextSize=13,TextColor3=Color3.fromRGB(235,240,255),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=2},row)
    local tr=new("Frame",{Size=UDim2.fromOffset(46,24),Position=UDim2.new(1,-56,0.5,-12),BackgroundColor3=Color3.fromRGB(60,70,110),BorderSizePixel=0,ZIndex=2},row); co(tr,12)
    local kn=new("Frame",{Size=UDim2.fromOffset(20,20),Position=UDim2.new(0,2,0,2),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=3},tr); co(kn,10)
    local function apply() local on=gp(C,key) and true or false; tr.BackgroundColor3=on and A() or BG():Lerp(Color3.new(1,1,1),0.22); kn.BackgroundColor3=on and ct(A()) or Color3.new(1,1,1); kn.Position=on and UDim2.new(1,-22,0,2) or UDim2.new(0,2,0,2) end
    apply(); table.insert(stateRefresh,apply); table.insert(accentBinds,apply)
    local btn=new("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="",ZIndex=5},row)
    btn.MouseButton1Click:Connect(function() local cur=gp(C,key) and true or false; sp(C,key,not cur); apply(); if cb then pcall(cb,not cur) end; touchConfig() end)
end
local function makeSlider(parent,label,key,mn,mx,suf,order,cb)
    local row=mRow(parent,58,order)
    new("TextLabel",{Size=UDim2.new(1,-90,0,18),Position=UDim2.new(0,10,0,6),BackgroundTransparency=1,Text=label,Font=FM,TextSize=12,TextColor3=Color3.fromRGB(225,232,255),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=2},row)
    local val=new("TextLabel",{Size=UDim2.fromOffset(70,18),Position=UDim2.new(1,-80,0,6),BackgroundTransparency=1,Font=FB,TextSize=13,TextColor3=Color3.new(1,1,1),TextXAlignment=Enum.TextXAlignment.Right,ZIndex=2},row)
    local mnB=new("TextButton",{Size=UDim2.fromOffset(28,22),Position=UDim2.new(0,10,0,30),BackgroundColor3=Color3.fromRGB(45,60,120),Text="-",Font=FB,TextSize=16,TextColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=3,AutoButtonColor=false},row); co(mnB,6)
    local plB=new("TextButton",{Size=UDim2.fromOffset(28,22),Position=UDim2.new(1,-38,0,30),BackgroundColor3=Color3.fromRGB(45,60,120),Text="+",Font=FB,TextSize=16,TextColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=3,AutoButtonColor=false},row); co(plB,6)
    local tr=new("Frame",{Size=UDim2.new(1,-90,0,8),Position=UDim2.new(0,44,0,37),BackgroundColor3=Color3.fromRGB(50,65,120),BorderSizePixel=0,ZIndex=3},row); co(tr,4); bindBg(tr,"trackOff")
    local fi=new("Frame",{Size=UDim2.new(0,0,1,0),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=4},tr); co(fi,4)
    local kn=new("Frame",{Size=UDim2.fromOffset(16,16),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,0,0.5,0),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=5},tr); co(kn,8); st(kn,Color3.fromRGB(8,12,30),1.5,0.2)
    local function apply() local v=gp(C,key); if type(v)~="number" then v=mn end; local rel=cl((v-mn)/(mx-mn),0,1); fi.Size=UDim2.new(rel,0,1,0); kn.Position=UDim2.new(rel,0,0.5,0); val.Text=fmt(v)..(suf or ""); val.TextColor3=A(); fi.BackgroundColor3=A() end
    local function commit(v) v=cl(math.floor(v+0.5),mn,mx); sp(C,key,v); apply(); if cb then pcall(cb,v) end; touchConfig() end
    local function setX(x) local rel=cl((x-tr.AbsolutePosition.X)/math.max(tr.AbsoluteSize.X,1),0,1); commit(mn+(mx-mn)*rel) end
    local drag=false
    local function startSl(inp) if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then drag=true; setX(inp.Position.X) end end
    tr.InputBegan:Connect(startSl); kn.InputBegan:Connect(startSl)
    UIS.InputChanged:Connect(function(inp) if drag and (inp.UserInputType==Enum.UserInputType.MouseMovement or inp.UserInputType==Enum.UserInputType.Touch) then setX(inp.Position.X) end end)
    UIS.InputEnded:Connect(function(inp) if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then drag=false end end)
    mnB.MouseButton1Click:Connect(function() commit((gp(C,key) or mn)-1) end)
    plB.MouseButton1Click:Connect(function() commit((gp(C,key) or mn)+1) end)
    apply(); table.insert(stateRefresh,apply); table.insert(accentBinds,apply)
end
local function makeButton(parent,text,isDanger,order,cb)
    local b=new("TextButton",{Size=UDim2.new(1,0,0,38),BackgroundColor3=isDanger and PINK or Color3.new(1,1,1),Text=text,Font=FB,TextSize=12,TextColor3=isDanger and Color3.new(1,1,1) or Color3.fromRGB(10,12,30),BorderSizePixel=0,LayoutOrder=order or 1,AutoButtonColor=false},parent)
    co(b,10); st(b,Color3.fromRGB(8,12,30),2,0.2)
    if not isDanger then table.insert(accentBinds,function() b.BackgroundColor3=A(); b.TextColor3=ct(A()) end) end
    b.MouseButton1Click:Connect(function() if cb then pcall(cb) end end); return b
end
local function makeTextBox(parent,ph,order)
    local tb=new("TextBox",{Size=UDim2.new(1,0,0,34),BackgroundColor3=Color3.fromRGB(28,38,86),PlaceholderText=ph,Text="",Font=FR,TextSize=13,TextColor3=Color3.new(1,1,1),PlaceholderColor3=Color3.fromRGB(120,130,170),BorderSizePixel=0,LayoutOrder=order or 1,ClearTextOnFocus=false},parent)
    co(tb,8); st(tb,Color3.fromRGB(70,95,170),1,0.5); new("UIPadding",{PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)},tb); tb.TextXAlignment=Enum.TextXAlignment.Left; return tb
end
local function makeListBox(parent,h,order)
    local sf=new("ScrollingFrame",{Size=UDim2.new(1,0,0,h),BackgroundColor3=Color3.fromRGB(18,26,60),BorderSizePixel=0,CanvasSize=UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,ScrollBarImageColor3=Color3.new(1,1,1),ScrollBarImageTransparency=0.5,LayoutOrder=order or 1},parent)
    co(sf,10); st(sf,Color3.fromRGB(70,95,170),1,0.5)
    new("UIPadding",{PaddingTop=UDim.new(0,4),PaddingBottom=UDim.new(0,4),PaddingLeft=UDim.new(0,4),PaddingRight=UDim.new(0,4)},sf)
    new("UIListLayout",{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder},sf); return sf
end
local function makeSelector(parent,order,cb)
    local holder=mRow(parent,130,order)
    local sf=new("ScrollingFrame",{Size=UDim2.new(1,-12,1,-12),Position=UDim2.new(0,6,0,6),BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,ScrollBarImageColor3=Color3.new(1,1,1),ScrollBarImageTransparency=0.5},holder)
    new("UIListLayout",{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder},sf)
    local selected,rows=nil,{}
    local function colorRow(b,sel) b.BackgroundColor3=sel and A() or Color3.fromRGB(40,52,105); b.TextColor3=sel and ct(A()) or Color3.new(1,1,1) end
    local function applyC() for _,b in ipairs(rows) do colorRow(b,b:GetAttribute("Sel")==true) end end
    local function refresh()
        for _,r in ipairs(rows) do pcall(function() r:Destroy() end) end; rows={}
        if selected and selected.Parent~=Players then selected=nil end
        local idx=0
        for _,plr in ipairs(Players:GetPlayers()) do if plr~=LP then idx=idx+1
            local b=new("TextButton",{Size=UDim2.new(1,-4,0,26),BackgroundColor3=Color3.fromRGB(40,52,105),Text=plr.Name,Font=FM,TextSize=12,TextColor3=Color3.new(1,1,1),BorderSizePixel=0,LayoutOrder=idx,AutoButtonColor=false},sf)
            co(b,6); b:SetAttribute("Sel",selected==plr); colorRow(b,selected==plr); table.insert(rows,b)
            b.MouseButton1Click:Connect(function() selected=plr; for _,x in ipairs(rows) do x:SetAttribute("Sel",false) end; b:SetAttribute("Sel",true); applyC(); if cb then pcall(cb,plr) end end)
        end end
        if idx==0 then local l=new("TextLabel",{Size=UDim2.new(1,0,0,24),BackgroundTransparency=1,Text="(tidak ada pemain lain)",Font=FR,TextSize=11,TextColor3=Color3.fromRGB(160,170,210),LayoutOrder=1},sf); table.insert(rows,l) end
    end
    refresh(); table.insert(selectors,{refresh=refresh}); table.insert(accentBinds,applyC)
end
refreshSelectors=function() for _,s in ipairs(selectors) do pcall(s.refresh) end end
Players.PlayerAdded:Connect(function() task.wait(0.3); refreshSelectors() end)
Players.PlayerRemoving:Connect(function() task.wait(0.3); refreshSelectors() end)
local function makeChoice(parent,label,key,opts,order)
    local n=#opts; local h=30+n*32+6; local row=mRow(parent,h,order)
    new("TextLabel",{Size=UDim2.new(1,-16,0,22),Position=UDim2.new(0,10,0,6),BackgroundTransparency=1,Text=label,Font=FM,TextSize=12,TextColor3=Color3.fromRGB(225,232,255),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=2},row)
    local btns={}
    local function apply() for i,opt in ipairs(opts) do local sel=gp(C,key)==opt; btns[i].BackgroundColor3=sel and A() or BG():Lerp(Color3.new(1,1,1),0.18); btns[i].TextColor3=sel and ct(A()) or Color3.fromRGB(235,240,255) end end
    for i,opt in ipairs(opts) do
        local b=new("TextButton",{Size=UDim2.new(1,-16,0,28),Position=UDim2.new(0,8,0,30+(i-1)*32),BackgroundColor3=Color3.fromRGB(45,60,120),Text=opt,Font=FB,TextSize=11,TextColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=3,AutoButtonColor=false},row)
        co(b,8); btns[i]=b; b.MouseButton1Click:Connect(function() sp(C,key,opt); apply(); touchConfig() end)
    end
    apply(); table.insert(stateRefresh,apply); table.insert(accentBinds,apply)
end

-- SAVE / LOAD — GLOBAL = semua kecuali SKIP_SAVE. MAP = hanya MAP_KEYS. Load order: global dulu, map override.
local function snapshot(keys)
    local out={}
    for k,v in pairs(C) do
        if not SKIP_SET[k] and (not keys or keys[k]) then
            if type(v)=="table" then local inner={}; for k2,v2 in pairs(v) do inner[k2]=v2 end; out[k]=inner
            else out[k]=v end
        end
    end
    return out
end
local function applySaved(d,keys)
    if type(d)~="table" then return false end
    local changed=false
    for k,v in pairs(d) do
        if C[k]~=nil and not SKIP_SET[k] and (not keys or keys[k]) then
            if type(C[k])=="table" and type(v)=="table" then for k2,v2 in pairs(v) do C[k][k2]=v2 end
            else C[k]=v end
            changed=true
        end
    end
    return changed
end
saveGlobal=function() return saveJSON(globalPath,{v=4.9,data=snapshot(nil)}) end
loadGlobal=function()
    local d=loadJSON(globalPath,nil); if type(d)~="table" then return false end
    local data=type(d.data)=="table" and d.data or d
    local ok=applySaved(data,nil); if not ok then return false end
    C.autoPlay=false; TIdx=C.themeIndex or 1; return true
end
saveMap=function()
    local out={v=4.9,data=snapshot(MAP_SET)}
    out.data.tpSlots=C.tpSlots or {}
    return saveJSON(mapPath,out)
end
loadMap=function()
    local d=loadJSON(mapPath,nil); if type(d)~="table" then return false end
    local data=type(d.data)=="table" and d.data or d
    if type(data.tpSlots)=="table" then C.tpSlots=data.tpSlots end
    return applySaved(data,MAP_SET)
end
refreshAll(); refreshAccent(); refreshBg(); applyTabState(); updateFov()
local function applyLoadedLiveState()
    local _,hum=getChar(); if hum and not C.fly then hum.PlatformStand=false end
    refreshAll(); refreshAccent(); refreshBg(); applyTabState(); updateFov(); refreshSlots()
end

-- DEBOUNCE TRAILING 0.4s — kumpulin perubahan cepat, satu save di ujung
local pendG,pendM,timG,timM=false,false,nil,nil
touchConfig=function()
    if C.autoSave and saveGlobal then
        pendG=true
        if timG then pcall(function() task.cancel(timG) end) end
        timG=task.delay(0.4,function() pendG=false; timG=nil; if C.autoSave then pcall(saveGlobal) end end)
    end
    if C.autoSaveMap and saveMap then
        pendM=true
        if timM then pcall(function() task.cancel(timM) end) end
        timM=task.delay(0.4,function() pendM=false; timM=nil; if C.autoSaveMap then pcall(saveMap) end end)
    end
end
flushSave=function(force)
    if timG then pcall(function() task.cancel(timG) end); timG=nil; pendG=false end
    if timM then pcall(function() task.cancel(timM) end); timM=nil; pendM=false end
    local ag=force or (C.autoSave and saveGlobal); local am=force or (C.autoSaveMap and saveMap)
    if ag then pcall(saveGlobal) end
    if am then pcall(saveMap) end
end

local LAYOUT={
[1]={
  {"S","ESP — MASTER & ELEMENT"},
  {"T","ESP Master","espMaster"},{"T","Box Outline","boxOutline"},{"T","Box Fill (semi)","boxFill"},
  {"T","Health Bar","healthBar"},{"T","Health Text","healthText"},{"T","Nama","nameTag"},{"T","Jarak (m)","distanceTag"},
  {"T","Tracer Snapline","tracer"},{"T","Chams","chams"},
  {"T","Offscreen Indicator","espOffscreen"},{"SL","ESP Max Distance (0 = ∞)","espMaxDist",0,5000," m"},
  {"S","ESP — STYLE & CUSTOM COLOR"},{"N","RGB custom 0–255. Berlaku untuk seluruh elemen ESP."},
  {"SL","R","espColor.R",0,255},{"SL","G","espColor.G",0,255},{"SL","B","espColor.B",0,255},
  {"SL","Box Thickness","boxThickness",1,10},{"SL","Tracer Thickness","tracerThickness",1,10},
  {"SL","Text Size","textSize",6,24},{"SL","Chams Transparency %","chamsTransparency",0,100},
  {"S","TELEPORT PEMAIN"},{"N","Jarak TP tak terbatas: streaming area target dulu + anchor-set-unanchor + retry 5x."},
  {"SEL",function(p) tpTarget=p end},
  {"B","TP ke Target",function() if tpTarget then tpToPlayer(tpTarget) end end},
  {"B","TP ke Semua Berurutan",tpAll},
  {"B","TP ke Pemain Terjauh",tpToFurthest},
  {"B","TP ke Pemain Acak",tpToRandom},
  {"SL","TP Jarak Belakang","tpBack",0,500," stud"},{"SL","TP Jarak Atas","tpUp",0,200," stud"},
  {"T","Follow Target","followTarget"},
  {"S","SPEC PLAYER"},{"N","Kamera bebas drag + pinch sampai Spec Max Zoom. Target jauh di-stream otomatis. Count = seluruh pemain."},
  {"SEL",function(p) specSelected=p end},
  {"B","Start Spectate",function() startSpec() end},
  {"B","Stop Spectate",function() stopSpec() end,true},
  {"B","TP ke Spec Target",function() if specSelected then tpToPlayer(specSelected) end end},
  {"SL","Spec Max Zoom","specMaxZoom",100,100000," stud"},
  {"S","PROTECTION"},
  {"T","Anti-Freeze","antiFreeze"},{"T","Anti-Ragdoll","antiRagdoll"},{"T","Anti-Void","antiVoid"},
  {"T","Anti-TP-Back","antiTpBack"},{"T","Auto-Respawn","autoRespawn"},
  {"T","Anti-AFK (kuat)","antiAfk"},
  {"N","Anti-AFK lima lapis: klik VU, mouse nudge, reset BoolValue, lompat, dorongan vertikal."},
  {"B","Rejoin Server (paksa)",function() local ok=pcall(function() TS:TeleportToPlaceInstance(game.PlaceId,game.JobId,LP) end); if not ok then pcall(function() TS:Teleport(game.PlaceId,LP) end) end end,true},
},
[2]={
  {"S","KECEPATAN"},{"T","Speed Hack","speedHack"},{"SL","Speed","speed",1,1000},
  {"T","Jump Power","jumpPower"},{"SL","Jump","jump",1,1000},{"T","Infinite Jump","infiniteJump"},
  {"S","FLY — ANALOG & KAMERA 3D"},{"N","Analog kiri = horizontal relatif kamera. Kamera atas = naik, bawah = turun. Analog mundur = fly mundur. Vertikal: Thumbstick2 kanan / Space / Ctrl."},
  {"T","Fly","fly",function(v) if v then startFly() else stopFly() end end},
  {"SL","Fly Speed","flySpeed",1,1000},
  {"S","LINGKUNGAN"},
  {"T","Noclip","noclip",function(v) if not v then local ch=LP.Character; if ch then for _,pt in ipairs(ch:GetDescendants()) do if pt:IsA("BasePart") then pt.CanCollide=true end end end end end},
  {"T","Fullbright","fullbright"},{"T","No Fog","noFog"},
  {"S","SAVE TELEPORT — UNLIMITED"},{"N","Nama custom. Urutan natural. Tersimpan di file Map."},
  {"TB","ketik nama slot..."},
  {"B","Simpan Posisi",function() local nm=slotNameBox and slotNameBox.Text or ""; if nm=="" then nm="slot"..tostring(#slotNames()+1) end; local _,_,hrp=getChar(); if hrp then local p=hrp.Position; C.tpSlots[nm]={x=p.X,y=p.Y,z=p.Z}; refreshSlots(); pcall(saveMap); touchConfig() end end},
  {"B","Refresh Daftar Slot",function() refreshSlots() end},
  {"LB",130},
  {"T","Auto Play Save Teleport","autoPlay",function(v) if v then startAutoPlay() else autoPlayRun=false end end},
  {"SL","Jeda TP (ms)","tpDelay",200,10000," ms"},
  {"T","Unlimited Putaran","unlimitedRounds"},{"SL","Putaran","rounds",1,50},{"SL","Tunggu Awal (ms)","waitStart",0,10000," ms"},
  {"B","Stop Auto Play",function() autoPlayRun=false; C.autoPlay=false; refreshAll(); touchConfig() end,true},
},
[3]={
  {"S","AIMBOT"},
  {"T","Aimbot","aimbot",updateFov},{"T","Show FOV Circle","showFov",updateFov},{"T","Aimbot Unlimited FOV","aimUnlimited",updateFov},
  {"SL","FOV","aimFov",10,5000," px",updateFov},{"SL","Smoothness","aimSmooth",1,20},
  {"CH","Target Part","aimPart",{"Head","Torso"}},
  {"T","Team Check","teamCheck"},
  {"N","Unlimited FOV = lock target terdekat di seluruh map, termasuk di luar layar."},
  {"S","HITBOX EXPANDER"},{"T","Hitbox","hitbox"},{"SL","Hitbox Size","hitboxSize",1,100},
  {"N","Memperbesar hitbox pemain lain (client-side)."},
},
[4]={
  {"S","DIAGNOSA FILESYSTEM"},
  {"N","Filesystem: "..(fsOK() and "TERSEDIA" or "TIDAK TERSEDIA").." ("..execName..")"},
  {"N","Global: "..globalPath},{"N","Map: "..mapPath},{"N","PlaceId: "..tostring(PlaceId)},{"N","StreamingEnabled: "..tostring(workspace.StreamingEnabled)},
  {"B","Force Save All",function() flushSave(true); showToast("Saved (global + map)",Color3.fromRGB(0,180,80)) end},
  {"S","PANEL SAVE — GLOBAL"},{"N","Semua setting global kecuali yang map-spesifik (tpSlots, tpBack, tpUp, specMaxZoom, tpDelay, rounds, waitStart, espMaxDist, espOffscreen, followTarget). Debounce 0.4s."},
  {"T","Auto-Save","autoSave",function(v) if v then pcall(saveGlobal); showToast("Auto-save ON") end end},
  {"B","Save Global",function() local ok=saveGlobal(); showToast(ok and "Global saved" or "Global save failed",ok and Color3.fromRGB(0,180,80) or PINK) end},
  {"B","Load Global",function() local ok=loadGlobal(); if ok then applyLoadedLiveState() end; showToast(ok and "Global loaded" or "No global save",ok and Color3.fromRGB(60,140,255) or PINK) end},
  {"S","PANEL SAVE — MAP INI"},{"N","Hanya key map-spesifik. Load map meng-override global, bukan menimpa setting global."},
  {"T","Auto-Save Map","autoSaveMap",function(v) if v then pcall(saveMap); showToast("Auto-save Map ON") end end},
  {"B","Save Map",function() local ok=saveMap(); showToast(ok and "Map saved" or "Map save failed",ok and Color3.fromRGB(0,180,80) or PINK) end},
  {"B","Load Map",function() local ok=loadMap(); if ok then applyLoadedLiveState() end; showToast(ok and "Map loaded" or "No map save",ok and Color3.fromRGB(60,140,255) or PINK) end},
  {"S","TEMA PANEL"},{"N","Latar gelap, aksen cerah."},
},
}

local function renderLayout()
    for ti,items in ipairs(LAYOUT) do
        local tab=tabCts[ti]
        for order,it in ipairs(items) do
            local k=it[1]
            if k=="S" then makeSection(tab,it[2],order)
            elseif k=="N" then makeNote(tab,it[2],order)
            elseif k=="T" then makeToggle(tab,it[2],it[3],order,it[4])
            elseif k=="SL" then makeSlider(tab,it[2],it[3],it[4],it[5],it[6],order,it[7])
            elseif k=="B" then makeButton(tab,it[2],it[4],order,it[3])
            elseif k=="SEL" then makeSelector(tab,order,it[2])
            elseif k=="CH" then makeChoice(tab,it[2],it[3],it[4],order)
            elseif k=="TB" then slotNameBox=makeTextBox(tab,it[2],order)
            elseif k=="LB" then slotContainer=makeListBox(tab,it[2],order)
            end
        end
    end
    local tab4=tabCts[4]; local ob=#LAYOUT[4]+1
    for i,preset in ipairs(Themes) do
        local row=mRow(tab4,42,ob+i)
        local sw=new("Frame",{Size=UDim2.fromOffset(26,26),Position=UDim2.new(0,10,0.5,-13),BackgroundColor3=Color3.fromRGB(preset[3][1],preset[3][2],preset[3][3]),BorderSizePixel=0,ZIndex=3},row); co(sw,8); st(sw,Color3.fromRGB(8,12,30),1.5,0.2)
        new("TextLabel",{Size=UDim2.new(1,-60,1,0),Position=UDim2.new(0,44,0,0),BackgroundTransparency=1,Text=preset[1],Font=FM,TextSize=13,TextColor3=Color3.fromRGB(235,240,255),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=2},row)
        local dot=new("TextLabel",{Size=UDim2.fromOffset(22,22),Position=UDim2.new(1,-32,0.5,-11),BackgroundTransparency=1,Text="✓",Font=FB,TextSize=16,TextColor3=Color3.new(1,1,1),ZIndex=3},row)
        local function applyD() dot.Visible=(TIdx==i); dot.TextColor3=A() end
        applyD(); table.insert(stateRefresh,applyD); table.insert(accentBinds,applyD)
        local btn=new("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="",ZIndex=5},row)
        btn.MouseButton1Click:Connect(function() TIdx=i; C.themeIndex=i; refreshAccent(); refreshBg(); applyTabState(); updateFov(); touchConfig() end)
    end
end
renderLayout()

refreshSlots=function()
    if not slotContainer then return end
    for _,ch in ipairs(slotContainer:GetChildren()) do if ch:IsA("GuiObject") then ch:Destroy() end end
    local names=slotNames()
    if #names==0 then new("TextLabel",{Size=UDim2.new(1,0,0,26),BackgroundTransparency=1,Text="(belum ada slot)",Font=FR,TextSize=11,TextColor3=Color3.fromRGB(160,170,210),LayoutOrder=1},slotContainer); return end
    for order,name in ipairs(names) do
        local row=new("Frame",{Size=UDim2.new(1,-4,0,28),BackgroundTransparency=1,LayoutOrder=order},slotContainer)
        new("TextLabel",{Size=UDim2.new(1,-92,1,0),BackgroundTransparency=1,Text=name,Font=FM,TextSize=12,TextColor3=Color3.new(1,1,1),TextXAlignment=Enum.TextXAlignment.Left},row)
        local tpB=new("TextButton",{Size=UDim2.fromOffset(40,24),Position=UDim2.new(1,-88,0,2),BackgroundColor3=A(),Text="TP",Font=FB,TextSize=10,TextColor3=ct(A()),BorderSizePixel=0,AutoButtonColor=false},row); co(tpB,6)
        table.insert(accentBinds,function() tpB.BackgroundColor3=A(); tpB.TextColor3=ct(A()) end)
        local delB=new("TextButton",{Size=UDim2.fromOffset(44,24),Position=UDim2.new(1,-44,0,2),BackgroundColor3=PINK,Text="Hapus",Font=FB,TextSize=10,TextColor3=Color3.new(1,1,1),BorderSizePixel=0,AutoButtonColor=false},row); co(delB,6)
        tpB.MouseButton1Click:Connect(function() local p=C.tpSlots[name]; if p and type(p.x)=="number" then tpToPos(Vector3.new(p.x,p.y,p.z)) end end)
        delB.MouseButton1Click:Connect(function() C.tpSlots[name]=nil; refreshSlots(); pcall(saveMap); touchConfig() end)
    end
end

local function createEsp(plr)
    local e={}
    e.box=new("Frame",{BackgroundTransparency=1,BorderSizePixel=0,Visible=false,ZIndex=2},espLayer); st(e.box,Color3.new(1,1,1),1,0)
    e.fill=new("Frame",{BackgroundTransparency=0.75,BorderSizePixel=0,Visible=false,ZIndex=1},espLayer)
    e.hpBg=new("Frame",{BackgroundColor3=Color3.fromRGB(20,20,20),BorderSizePixel=0,Visible=false,ZIndex=3},espLayer)
    e.hpFl=new("Frame",{BackgroundColor3=Color3.fromRGB(0,255,90),BorderSizePixel=0,Visible=false,ZIndex=4},espLayer)
    e.name=new("TextLabel",{BackgroundTransparency=1,Font=FB,TextSize=C.textSize,TextColor3=Color3.new(1,1,1),TextStrokeTransparency=0,TextStrokeColor3=Color3.new(0,0,0),Visible=false,ZIndex=5,TextXAlignment=Enum.TextXAlignment.Center},espLayer)
    e.dist=new("TextLabel",{BackgroundTransparency=1,Font=FM,TextSize=math.max(C.textSize-1,8),TextColor3=Color3.new(1,1,1),TextStrokeTransparency=0,TextStrokeColor3=Color3.new(0,0,0),Visible=false,ZIndex=5,TextXAlignment=Enum.TextXAlignment.Center},espLayer)
    e.hpTx=new("TextLabel",{BackgroundTransparency=1,Font=FM,TextSize=math.max(C.textSize-1,8),TextColor3=Color3.new(1,1,1),TextStrokeTransparency=0,TextStrokeColor3=Color3.new(0,0,0),Visible=false,ZIndex=5,TextXAlignment=Enum.TextXAlignment.Left},espLayer)
    e.tracer=new("Frame",{BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Visible=false,ZIndex=1,AnchorPoint=Vector2.new(0.5,0.5)},espLayer)
    e.arrow=new("TextLabel",{BackgroundTransparency=1,Font=FB,TextSize=14,TextColor3=Color3.new(1,1,1),TextStrokeTransparency=0,TextStrokeColor3=Color3.new(0,0,0),Visible=false,ZIndex=6,AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(22,22),Text="▲",TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.Center},espLayer)
    e.arrowLabel=new("TextLabel",{BackgroundTransparency=1,Font=FB,TextSize=math.max(C.textSize,8),TextColor3=Color3.new(1,1,1),TextStrokeTransparency=0,TextStrokeColor3=Color3.new(0,0,0),Visible=false,ZIndex=6,AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(160,16),TextXAlignment=Enum.TextXAlignment.Center},espLayer)
    espObjs[plr]=e; return e
end
local function hideEsp(e) for _,k in ipairs({"box","fill","hpBg","hpFl","name","dist","hpTx","tracer","arrow","arrowLabel"}) do if e[k] then e[k].Visible=false end end; if e.highlight then pcall(function() e.highlight.Enabled=false end) end end
local function destroyEsp(plr) local e=espObjs[plr]; if not e then return end; for _,k in ipairs({"box","fill","hpBg","hpFl","name","dist","hpTx","tracer","arrow","arrowLabel"}) do if e[k] then pcall(function() e[k]:Destroy() end) end end; if e.highlight then pcall(function() e.highlight:Destroy() end) end; espObjs[plr]=nil end
Players.PlayerRemoving:Connect(destroyEsp)

RS.RenderStepped:Connect(function(dt)
    if not alive or not gui.Parent then return end
    if not C.espMaster then for _,e in pairs(espObjs) do hideEsp(e) end
    else
        local ec=Color3.fromRGB(C.espColor.R,C.espColor.G,C.espColor.B); local vp2=Camera.ViewportSize
        local localCh=LP.Character; local localHrp=localCh and localCh:FindFirstChild("HumanoidRootPart")
        for _,plr in ipairs(Players:GetPlayers()) do if plr~=LP then
            local e=espObjs[plr] or createEsp(plr)
            local ch=plr.Character; local hum=ch and ch:FindFirstChildOfClass("Humanoid"); local hrp=ch and ch:FindFirstChild("HumanoidRootPart"); local head=ch and (ch:FindFirstChild("Head") or hrp)
            local dist=localHrp and hrp and (hrp.Position-localHrp.Position).Magnitude or 0
            local withinRange=(C.espMaxDist<=0) or (dist<=C.espMaxDist)
            if ch and hum and hrp and hum.Health>0 and head and withinRange then
                local topP,on1=Camera:WorldToViewportPoint(head.Position+Vector3.new(0,0.8,0))
                local botP,on2=Camera:WorldToViewportPoint(hrp.Position-Vector3.new(0,3,0))
                if on1 and on2 and topP.Z>0 then
                    local h=math.max(botP.Y-topP.Y,10); local w=h*0.62; local x,y=topP.X-w/2,topP.Y
                    e.box.Visible=C.boxOutline; e.box.Position=UDim2.fromOffset(x,y); e.box.Size=UDim2.fromOffset(w,h)
                    local bs=e.box:FindFirstChildOfClass("UIStroke"); if bs then bs.Thickness=C.boxThickness; bs.Color=ec end
                    e.fill.Visible=C.boxFill; e.fill.Position=UDim2.fromOffset(x,y); e.fill.Size=UDim2.fromOffset(w,h); e.fill.BackgroundColor3=ec; e.fill.BackgroundTransparency=0.75
                    local hpp=cl(hum.Health/math.max(hum.MaxHealth,1),0,1)
                    e.hpBg.Visible=C.healthBar; e.hpBg.Position=UDim2.fromOffset(x-7,y); e.hpBg.Size=UDim2.fromOffset(4,h)
                    e.hpFl.Visible=C.healthBar; e.hpFl.Position=UDim2.fromOffset(x-7,y+h*(1-hpp)); e.hpFl.Size=UDim2.fromOffset(4,h*hpp); e.hpFl.BackgroundColor3=Color3.fromRGB(0,255,90)
                    e.hpTx.Visible=C.healthText; e.hpTx.Position=UDim2.fromOffset(x+w+4,y+h/2-6); e.hpTx.TextSize=math.max(C.textSize-1,8); e.hpTx.Text="HP "..tostring(math.floor(hum.Health)); e.hpTx.TextColor3=ec
                    e.name.Visible=C.nameTag; e.name.Position=UDim2.fromOffset(x-20,y-C.textSize-8); e.name.Size=UDim2.fromOffset(w+40,C.textSize+6); e.name.TextSize=C.textSize; e.name.Text=plr.Name; e.name.TextColor3=ec
                    e.dist.Visible=C.distanceTag; e.dist.Position=UDim2.fromOffset(x-10,y+h+2); e.dist.Size=UDim2.fromOffset(w+20,C.textSize+2); e.dist.TextSize=math.max(C.textSize-1,8); e.dist.Text=string.format("%.0fm",dist); e.dist.TextColor3=ec
                    if C.tracer then
                        local sx,sy=vp2.X/2,vp2.Y; local dx,dy=topP.X-sx,topP.Y-sy; local len=math.sqrt(dx*dx+dy*dy); local ang=math.deg(math.atan2(dy,dx))
                        e.tracer.Visible=true; e.tracer.BackgroundColor3=ec; e.tracer.Size=UDim2.fromOffset(len,C.tracerThickness); e.tracer.Position=UDim2.fromOffset((sx+topP.X)/2,(sy+topP.Y)/2); e.tracer.Rotation=ang
                    else e.tracer.Visible=false end
                    if C.chams then
                        if e.hlChar~=ch then if e.highlight then pcall(function() e.highlight:Destroy() end) end; local hl=Instance.new("Highlight"); hl.Parent=ch; e.highlight=hl; e.hlChar=ch end
                        e.highlight.Enabled=true; e.highlight.FillColor=ec; e.highlight.OutlineColor=ec; e.highlight.FillTransparency=cl(C.chamsTransparency/100,0,1); e.highlight.OutlineTransparency=0
                    elseif e.highlight then pcall(function() e.highlight.Enabled=false end) end
                    if e.arrow then e.arrow.Visible=false end; if e.arrowLabel then e.arrowLabel.Visible=false end
                else
                    hideEsp(e)
                    if C.espOffscreen then
                        local rel=Camera.CFrame:PointToObjectSpace(head.Position); local dx,dy=rel.X,-rel.Y; local mag=math.sqrt(dx*dx+dy*dy)
                        if mag<1e-3 then dx,dy=0,1; mag=1 end; dx/=mag; dy/=mag
                        local hx,hy=vp2.X/2-30,vp2.Y/2-30
                        local sxn=math.abs(dx)>1e-4 and hx/math.abs(dx) or math.huge; local syn=math.abs(dy)>1e-4 and hy/math.abs(dy) or math.huge
                        local s=math.min(sxn,syn); local ex,ey=vp2.X/2+dx*s,vp2.Y/2+dy*s; local ang=math.deg(math.atan2(dy,dx))+90
                        if e.arrow then e.arrow.Visible=true; e.arrow.Position=UDim2.fromOffset(ex,ey); e.arrow.Rotation=ang; e.arrow.TextColor3=ec end
                        if e.arrowLabel then e.arrowLabel.Visible=true; e.arrowLabel.Position=UDim2.fromOffset(ex-dx*32,ey-dy*32); e.arrowLabel.TextColor3=ec; e.arrowLabel.Text=string.format("%s  %dm",plr.Name,math.floor(dist)) end
                    end
                end
            else hideEsp(e) end
        end end
    end
    if specActive then
        local target=specSelected; local thum=target and target.Character and target.Character:FindFirstChildOfClass("Humanoid")
        if thum and thum.Health>0 then
            if Camera.CameraType~=Enum.CameraType.Custom then Camera.CameraType=Enum.CameraType.Custom end
            if Camera.CameraSubject~=thum then
                Camera.CameraSubject=thum
                local hrp=target.Character:FindFirstChild("HumanoidRootPart")
                if hrp then Camera.CFrame=CFrame.lookAt(hrp.Position+Vector3.new(0,5,15),hrp.Position+Vector3.new(0,1.5,0)) end
            end
            specPendingUntil=0
        elseif tick()<specPendingUntil then
            if tick()-specLastEnsure>1 then specLastEnsure=tick(); if target and target.Character then local pos=getCharPos(target.Character); if pos then ensureStream(pos,0) end end end
        else
            local list=specAllPlayers(); local found=false
            for _,p in ipairs(list) do if p~=target then local h=p.Character and p.Character:FindFirstChildOfClass("Humanoid"); if h and h.Health>0 then specSelected=p; specPendingUntil=tick()+8; specLastEnsure=0; local pos=getCharPos(p.Character); if pos then ensureStream(pos,0) end; found=true; break end end end
            if not found then stopSpec() end
        end
    end
    updateSpecHud()
    if not specActive then
        if C.aimbot then
            local t,pos=findAimTarget()
            if t and pos then Camera.CameraType=Enum.CameraType.Scriptable; local desired=CFrame.lookAt(Camera.CFrame.Position,pos); local alpha=cl(C.aimSmooth/20,0.02,1); Camera.CFrame=Camera.CFrame:Lerp(desired,alpha)
            else restoreCam() end
        else restoreCam() end
    end
    if C.fly then updateFly() end
    if C.followTarget and tpTarget and tpTarget.Character then
        local thrp=tpTarget.Character:FindFirstChild("HumanoidRootPart"); local _,_,hrp=getChar()
        if thrp and hrp then scriptTPUntil=tick()+0.2; hrp.CFrame=thrp.CFrame*getTpOffset() end
    end
end)

task.spawn(function()
    local frame=0
    while alive and gui.Parent do
        task.wait(0.15); frame=frame+1
        local ch,hum,hrp=getChar()
        if hum and hum.Health>0 then
            if C.speedHack then hum.WalkSpeed=C.speed elseif hum.WalkSpeed~=defWalk and hum.WalkSpeed==0 then hum.WalkSpeed=defWalk end
            if C.jumpPower then hum.UseJumpPower=true; hum.JumpPower=C.jump end
        end
        if C.noclip then local c=LP.Character; if c then for _,pt in ipairs(c:GetDescendants()) do if pt:IsA("BasePart") then pt.CanCollide=false end end end end
        if ch and hum and hrp and hum.Health>0 then
            if C.antiFreeze then if hrp.Anchored then hrp.Anchored=false end; if hum.WalkSpeed==0 then hum.WalkSpeed=C.speedHack and C.speed or defWalk end end
            if C.antiRagdoll then if hum.PlatformStand then hum.PlatformStand=false end; local s=hum:GetState(); if s==Enum.HumanoidStateType.Ragdoll or s==Enum.HumanoidStateType.Physics then hum:ChangeState(Enum.HumanoidStateType.GettingUp) end end
            if C.antiVoid then if hrp.Position.Y>-10 then lastSafe=hrp.CFrame end; if hrp.Position.Y<-50 and lastSafe then scriptTPUntil=tick()+0.3; hrp.CFrame=lastSafe end end
            if C.antiTpBack then if tick()>scriptTPUntil and not C.fly then if lastPos and (hrp.Position-lastPos).Magnitude>200 then hrp.CFrame=CFrame.new(lastPos) else lastPos=hrp.Position end else lastPos=hrp.Position end else lastPos=hrp.Position end
        elseif C.autoRespawn and not respawnPending then
            respawnPending=true; task.spawn(function() task.wait(1); if alive and C.autoRespawn then pcall(function() LP:LoadCharacter() end) end; respawnPending=false end)
        end
        if C.hitbox then for pt in pairs(hitboxStore) do if not pt or not pt.Parent then hitboxStore[pt]=nil end end; hitboxApply(); hitboxActive=true
        elseif hitboxActive then hitboxRestore(); hitboxActive=false end
        if frame%4==0 then updateLighting() end
        if frame%13==0 and panel.Visible then refreshSelectors() end
        if frame%130==0 and C.antiAfk then antiAfkTick() end
    end
end)

UIS.JumpRequest:Connect(function() if not alive then return end; if C.infiniteJump then local _,hum=getChar(); if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end end end)
LP.Idled:Connect(function() if C.antiAfk then antiAfkTick() end end)

-- INIT: load global -> load map -> apply
local gLoaded=loadGlobal and loadGlobal() or false
local mLoaded=loadMap and loadMap() or false
applyLoadedLiveState()
showToast(string.format("Starsky v4.9 • %s%s",gLoaded and "G" or "-",mLoaded and "M" or "-"))
print("[Starsky] v4.9 ready (G:"..(gLoaded and "ok" or "def").." M:"..(mLoaded and "ok" or "def")..")")
