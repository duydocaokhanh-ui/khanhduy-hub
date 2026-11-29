-- KHÁNH DUY HUB — FPS EDITION v4 (WALLBANG + LAG 100%)
if not game:IsLoaded() then game.Loaded:Wait() end
repeat task.wait() until game.Players.LocalPlayer and game.CoreGui

local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local UIS=game:GetService("UserInputService")
local Tween=game:GetService("TweenService")
local Lighting=game:GetService("Lighting")
local WS=game:GetService("Workspace")
local VIM=game:GetService("VirtualInputManager")
local LP=Players.LocalPlayer
local Cam=WS.CurrentCamera

local T={
    Bg=Color3.fromRGB(15,0,25), Panel=Color3.fromRGB(25,0,40),
    Stroke=Color3.fromRGB(160,0,255), Glow=Color3.fromRGB(200,80,255),
    Text=Color3.fromRGB(230,200,255), Dim=Color3.fromRGB(160,130,190),
    Accent=Color3.fromRGB(180,0,255), Off=Color3.fromRGB(60,30,80),
    Font=Enum.Font.GothamBold, Light=Enum.Font.Gotham,
}

if game.CoreGui:FindFirstChild("KhanhDuyHubFPS") then game.CoreGui.KhanhDuyHubFPS:Destroy() end

local SG=Instance.new("ScreenGui")
SG.Name="KhanhDuyHubFPS"; SG.ResetOnSpawn=false
SG.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
pcall(function() SG.Parent=game.CoreGui end)
if not SG.Parent then SG.Parent=LP:WaitForChild("PlayerGui") end

-- ============================================================
-- MAIN FRAME
-- ============================================================
local Main=Instance.new("Frame")
Main.Size=UDim2.new(0,560,0,420)
Main.Position=UDim2.new(0.5,-280,0.5,-210)
Main.BackgroundColor3=T.Bg; Main.BorderSizePixel=0
Main.Active=true; Main.Draggable=true; Main.Parent=SG
Instance.new("UICorner",Main).CornerRadius=UDim.new(0,12)
local mS=Instance.new("UIStroke",Main); mS.Color=T.Stroke; mS.Thickness=2
local mG=Instance.new("UIStroke",Main); mG.Color=T.Glow; mG.Thickness=6; mG.Transparency=0.8

local TB=Instance.new("Frame")
TB.Size=UDim2.new(1,0,0,44); TB.BackgroundColor3=T.Panel
TB.BorderSizePixel=0; TB.Parent=Main
Instance.new("UICorner",TB).CornerRadius=UDim.new(0,12)
local tf=Instance.new("Frame")
tf.Size=UDim2.new(1,0,0,12); tf.Position=UDim2.new(0,0,1,-12)
tf.BackgroundColor3=T.Panel; tf.BorderSizePixel=0; tf.Parent=TB

local Title=Instance.new("TextLabel")
Title.Size=UDim2.new(1,-130,1,0); Title.Position=UDim2.new(0,16,0,0)
Title.BackgroundTransparency=1; Title.Text="KHÁNH DUY HUB — FPS"
Title.TextColor3=T.Glow; Title.Font=T.Font; Title.TextSize=18
Title.TextXAlignment=Enum.TextXAlignment.Left; Title.Parent=TB
local tS=Instance.new("UIStroke",Title); tS.Color=T.Stroke; tS.Thickness=1; tS.Transparency=0.3

local function mkBtn(txt,xoff)
    local b=Instance.new("TextButton")
    b.Size=UDim2.new(0,28,0,28); b.Position=UDim2.new(1,xoff,0,8)
    b.BackgroundColor3=T.Panel; b.Text=txt; b.TextColor3=T.Accent
    b.Font=T.Font; b.TextSize=16; b.Parent=TB
    Instance.new("UICorner",b).CornerRadius=UDim.new(0,6)
    local s=Instance.new("UIStroke",b); s.Color=T.Stroke; s.Thickness=1
    return b
end
local BClose=mkBtn("✕",-36); local BMin=mkBtn("−",-70)

local TabBar=Instance.new("Frame")
TabBar.Size=UDim2.new(0,130,1,-56); TabBar.Position=UDim2.new(0,10,0,50)
TabBar.BackgroundColor3=T.Panel; TabBar.BorderSizePixel=0; TabBar.Parent=Main
Instance.new("UICorner",TabBar).CornerRadius=UDim.new(0,8)
local tsb=Instance.new("UIStroke",TabBar); tsb.Color=T.Stroke; tsb.Thickness=1; tsb.Transparency=0.3
local tl=Instance.new("UIListLayout",TabBar); tl.Padding=UDim.new(0,5); tl.SortOrder=Enum.SortOrder.LayoutOrder
local tpad=Instance.new("UIPadding",TabBar); tpad.PaddingTop=UDim.new(0,8); tpad.PaddingLeft=UDim.new(0,6); tpad.PaddingRight=UDim.new(0,6)

local Content=Instance.new("Frame")
Content.Size=UDim2.new(1,-150,1,-56); Content.Position=UDim2.new(0,148,0,50)
Content.BackgroundColor3=T.Panel; Content.BorderSizePixel=0; Content.Parent=Main
Instance.new("UICorner",Content).CornerRadius=UDim.new(0,8)
local cs=Instance.new("UIStroke",Content); cs.Color=T.Stroke; cs.Thickness=1; cs.Transparency=0.3

local Scroll=Instance.new("ScrollingFrame")
Scroll.Size=UDim2.new(1,-16,1,-16); Scroll.Position=UDim2.new(0,8,0,8)
Scroll.BackgroundTransparency=1; Scroll.BorderSizePixel=0
Scroll.ScrollBarThickness=4; Scroll.ScrollBarImageColor3=T.Accent
Scroll.CanvasSize=UDim2.new(0,0,0,0)
Scroll.AutomaticCanvasSize=Enum.AutomaticSize.Y
Scroll.Parent=Content
local sl=Instance.new("UIListLayout",Scroll); sl.Padding=UDim.new(0,5); sl.SortOrder=Enum.SortOrder.LayoutOrder

local Tabs={}
local function MakeTab(name,order)
    local b=Instance.new("TextButton")
    b.Size=UDim2.new(1,0,0,32); b.BackgroundColor3=T.Panel
    b.Text=name; b.TextColor3=T.Dim; b.Font=T.Font; b.TextSize=12
    b.LayoutOrder=order; b.Parent=TabBar
    Instance.new("UICorner",b).CornerRadius=UDim.new(0,6)
    local st=Instance.new("UIStroke",b); st.Color=T.Stroke; st.Thickness=1; st.Transparency=1
    local page=Instance.new("Frame")
    page.Size=UDim2.new(1,0,0,0); page.BackgroundTransparency=1
    page.LayoutOrder=order; page.Visible=false; page.Parent=Scroll
    Instance.new("UIListLayout",page).Padding=UDim.new(0,5)
    page.AutomaticSize=Enum.AutomaticSize.Y
    Tabs[name]={btn=b,page=page,stroke=st}
    b.MouseButton1Click:Connect(function()
        for _,t in pairs(Tabs) do
            t.btn.TextColor3=T.Dim; t.btn.BackgroundColor3=T.Panel
            t.stroke.Transparency=1; t.page.Visible=false
        end
        b.TextColor3=T.Glow; b.BackgroundColor3=T.Bg
        st.Transparency=0; page.Visible=true
    end)
    return page
end

local function Section(p,txt)
    local l=Instance.new("TextLabel")
    l.Size=UDim2.new(1,0,0,20); l.BackgroundTransparency=1
    l.Text="▸ "..txt; l.TextColor3=T.Glow; l.Font=T.Font; l.TextSize=11
    l.TextXAlignment=Enum.TextXAlignment.Left; l.Parent=p
end

local function Toggle(p,txt,def,cb)
    local s=def or false
    local f=Instance.new("Frame")
    f.Size=UDim2.new(1,0,0,30); f.BackgroundColor3=T.Bg; f.Parent=p
    Instance.new("UICorner",f).CornerRadius=UDim.new(0,6)
    local fs=Instance.new("UIStroke",f); fs.Color=T.Stroke; fs.Thickness=1; fs.Transparency=0.5
    local l=Instance.new("TextLabel")
    l.Size=UDim2.new(1,-70,1,0); l.Position=UDim2.new(0,10,0,0)
    l.BackgroundTransparency=1; l.Text=txt; l.TextColor3=T.Text
    l.Font=T.Light; l.TextSize=12; l.TextXAlignment=Enum.TextXAlignment.Left; l.Parent=f
    local bg=Instance.new("Frame")
    bg.Size=UDim2.new(0,42,0,20); bg.Position=UDim2.new(1,-52,0.5,-10)
    bg.BackgroundColor3=s and T.Accent or T.Off; bg.Parent=f
    Instance.new("UICorner",bg).CornerRadius=UDim.new(1,0)
    local bs=Instance.new("UIStroke",bg); bs.Color=T.Stroke; bs.Thickness=1
    local k=Instance.new("Frame")
    k.Size=UDim2.new(0,16,0,16)
    k.Position=s and UDim2.new(1,-18,0.5,-8) or UDim2.new(0,2,0.5,-8)
    k.BackgroundColor3=T.Text; k.Parent=bg
    Instance.new("UICorner",k).CornerRadius=UDim.new(1,0)
    local click=Instance.new("TextButton",f)
    click.Size=UDim2.new(1,0,1,0); click.BackgroundTransparency=1; click.Text=""
    click.MouseButton1Click:Connect(function()
        s=not s
        Tween:Create(bg,TweenInfo.new(0.15),{BackgroundColor3=s and T.Accent or T.Off}):Play()
        Tween:Create(k,TweenInfo.new(0.15),{Position=s and UDim2.new(1,-18,0.5,-8) or UDim2.new(0,2,0.5,-8)}):Play()
        if cb then pcall(cb,s) end
    end)
end

local function Button(p,txt,cb)
    local b=Instance.new("TextButton")
    b.Size=UDim2.new(1,0,0,30); b.BackgroundColor3=T.Bg
    b.Text=txt; b.TextColor3=T.Text; b.Font=T.Font; b.TextSize=12; b.Parent=p
    Instance.new("UICorner",b).CornerRadius=UDim.new(0,6)
    local bs=Instance.new("UIStroke",b); bs.Color=T.Stroke; bs.Thickness=1; bs.Transparency=0.5
    b.MouseEnter:Connect(function() Tween:Create(b,TweenInfo.new(0.1),{BackgroundColor3=T.Panel}):Play(); bs.Transparency=0 end)
    b.MouseLeave:Connect(function() Tween:Create(b,TweenInfo.new(0.1),{BackgroundColor3=T.Bg}):Play(); bs.Transparency=0.5 end)
    b.MouseButton1Click:Connect(function() if cb then pcall(cb) end end)
end

local function Slider(p,txt,mn,mx,def,cb)
    local v=def or mn
    local f=Instance.new("Frame")
    f.Size=UDim2.new(1,0,0,48); f.BackgroundColor3=T.Bg; f.Parent=p
    Instance.new("UICorner",f).CornerRadius=UDim.new(0,6)
    local fs=Instance.new("UIStroke",f); fs.Color=T.Stroke; fs.Thickness=1; fs.Transparency=0.5
    local l=Instance.new("TextLabel")
    l.Size=UDim2.new(1,-20,0,18); l.Position=UDim2.new(0,10,0,3)
    l.BackgroundTransparency=1; l.Text=txt; l.TextColor3=T.Text
    l.Font=T.Light; l.TextSize=12; l.TextXAlignment=Enum.TextXAlignment.Left; l.Parent=f
    local vl=Instance.new("TextLabel")
    vl.Size=UDim2.new(0,60,0,18); vl.Position=UDim2.new(1,-70,0,3)
    vl.BackgroundTransparency=1; vl.Text=tostring(v); vl.TextColor3=T.Glow
    vl.Font=T.Font; vl.TextSize=12; vl.TextXAlignment=Enum.TextXAlignment.Right; vl.Parent=f
    local tr=Instance.new("Frame")
    tr.Size=UDim2.new(1,-20,0,5); tr.Position=UDim2.new(0,10,0,32)
    tr.BackgroundColor3=T.Off; tr.Parent=f
    Instance.new("UICorner",tr).CornerRadius=UDim.new(1,0)
    local fill=Instance.new("Frame")
    fill.Size=UDim2.new((v-mn)/(mx-mn),0,1,0); fill.BackgroundColor3=T.Accent; fill.Parent=tr
    Instance.new("UICorner",fill).CornerRadius=UDim.new(1,0)
    local k=Instance.new("Frame")
    k.Size=UDim2.new(0,12,0,12)
    k.Position=UDim2.new((v-mn)/(mx-mn),-6,0.5,-6)
    k.BackgroundColor3=T.Text; k.Parent=tr
    Instance.new("UICorner",k).CornerRadius=UDim.new(1,0)
    local dragging=false
    local function upd(i)
        local rel=math.clamp((i.Position.X-tr.AbsolutePosition.X)/tr.AbsoluteSize.X,0,1)
        v=math.floor(mn+(mx-mn)*rel+0.5)
        fill.Size=UDim2.new(rel,0,1,0); k.Position=UDim2.new(rel,-6,0.5,-6)
        vl.Text=tostring(v); if cb then pcall(cb,v) end
    end
    tr.InputBegan:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=true; upd(i) end
    end)
    UIS.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then upd(i) end
    end)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=false end
    end)
end

-- ============================================================
-- STATE
-- ============================================================
local S={
    Aimbot=false, AimbotFOV=300,
    AimbotPartIndex=1,
    AutoShoot=false, ShootDelay=0.05,
    Wallbang=true,
    ESP=false, ESPPlayer=true, ESPNPC=true, ESPTeam=false,
    LagFix=false, Target=nil, LastShoot=0,
}

local AimbotParts={"Head","UpperTorso","HumanoidRootPart"}

local function getAimbotPart(model)
    local pn=AimbotParts[S.AimbotPartIndex]
    if pn=="Head" then return model:FindFirstChild("Head") end
    if pn=="UpperTorso" then return model:FindFirstChild("UpperTorso") or model:FindFirstChild("Torso") or model:FindFirstChild("Head") end
    return model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Head")
end

local function isPlayerChar(model)
    for _,p in pairs(Players:GetPlayers()) do
        if p.Character==model then return true end
    end
    return false
end

local function collectNPCs()
    local list={}
    for _,m in pairs(WS:GetDescendants()) do
        if m:IsA("Model") and m:FindFirstChildOfClass("Humanoid") and m~=LP.Character and not isPlayerChar(m) then
            local h=m:FindFirstChildOfClass("Humanoid")
            if h and h.Health>0 then table.insert(list,m) end
        end
    end
    return list
end

-- ============================================================
-- ESP
-- ============================================================
local espCache={}

local function makeESP(model,color,label)
    if not model or not model:IsA("Model") then return end
    if espCache[model] then return end
    local root=model:FindFirstChild("Head") or model:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local bg=Instance.new("BillboardGui")
    bg.Name="KD_ESP"
    bg.Size=UDim2.new(0,140,0,40)
    bg.StudsOffset=Vector3.new(0,3,0)
    bg.AlwaysOnTop=true
    bg.Parent=root
    local nameLbl=Instance.new("TextLabel",bg)
    nameLbl.Size=UDim2.new(1,0,0,20)
    nameLbl.BackgroundTransparency=1
    nameLbl.Text=label.." "..model.Name
    nameLbl.TextColor3=color
    nameLbl.Font=Enum.Font.GothamBold
    nameLbl.TextSize=12
    nameLbl.TextStrokeTransparency=0
    local distLbl=Instance.new("TextLabel",bg)
    distLbl.Size=UDim2.new(1,0,0,18)
    distLbl.Position=UDim2.new(0,0,0,20)
    distLbl.BackgroundTransparency=1
    distLbl.Text="?"
    distLbl.TextColor3=color
    distLbl.Font=Enum.Font.Gotham
    distLbl.TextSize=11
    distLbl.TextStrokeTransparency=0
    espCache[model]=bg
    task.spawn(function()
        while bg.Parent and S.ESP do
            local h=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
            local mh=model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Head")
            if h and mh then
                distLbl.Text=math.floor((h.Position-mh.Position).Magnitude).."m"
            end
            task.wait(0.3)
        end
        espCache[model]=nil
        bg:Destroy()
    end)
end

local function clearESP()
    for model,bg in pairs(espCache) do
        if bg and bg.Parent then bg:Destroy() end
    end
    espCache={}
    for _,d in pairs(SG:GetDescendants()) do
        if d.Name=="KD_ESP" then d:Destroy() end
    end
end

local function refreshESP()
    clearESP()
    if not S.ESP then return end
    if S.ESPPlayer then
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LP and p.Character then
                local tc=true
                if not S.ESPTeam and p.Team and LP.Team and p.Team==LP.Team then tc=false end
                if tc then makeESP(p.Character, Color3.fromRGB(255,80,80), "[P]") end
            end
        end
    end
    if S.ESPNPC then
        for _,m in pairs(collectNPCs()) do
            makeESP(m, Color3.fromRGB(255,200,0), "[NPC]")
        end
    end
end

task.spawn(function()
    while task.wait(2) do
        if S.ESP then refreshESP() end
    end
end)

-- ============================================================
-- AIMBOT — LOCK CỨNG + WALLBANG
-- ============================================================
local function checkLOS(targetPart)
    if S.Wallbang then return true end
    local origin=Cam.CFrame.Position
    local dir=targetPart.Position-origin
    local params=RaycastParams.new()
    params.FilterType=Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances={LP.Character, Cam}
    local result=WS:Raycast(origin, dir, params)
    if not result then return true end
    if result.Instance==targetPart or result.Instance:IsDescendantOf(targetPart.Parent) then return true end
    return false
end

local function worldToScreen(pos)
    local vec, onScreen = Cam:WorldToViewportPoint(pos)
    if not onScreen then return nil end
    return Vector2.new(vec.X, vec.Y)
end

local function getFOVTarget()
    local closest=nil
    local closestDist=S.AimbotFOV
    local center=Vector2.new(Cam.ViewportSize.X/2, Cam.ViewportSize.Y/2)
    for _,p in pairs(Players:GetPlayers()) do
        if p~=LP and p.Character then
            local h=p.Character:FindFirstChildOfClass("Humanoid")
            if h and h.Health>0 then
                local tc=true
                if not S.ESPTeam and p.Team and LP.Team and p.Team==LP.Team then tc=false end
                if tc then
                    local part=getAimbotPart(p.Character)
                    if part then
                        local sp=worldToScreen(part.Position)
                        if sp then
                            local d=(sp-center).Magnitude
                            if d<closestDist then closestDist=d; closest=p.Character end
                        end
                    end
                end
            end
        end
    end
    if S.ESPNPC then
        for _,m in pairs(collectNPCs()) do
            local part=getAimbotPart(m)
            if part then
                local sp=worldToScreen(part.Position)
                if sp then
                    local d=(sp-center).Magnitude
                    if d<closestDist then closestDist=d; closest=m end
                end
            end
        end
    end
    return closest
end

RunService.RenderStepped:Connect(function()
    if not S.Aimbot then return end
    local t=getFOVTarget()
    S.Target=t
    if not t then return end
    local part=getAimbotPart(t)
    if not part then return end
    -- LOCK CỨNG vào head
    Cam.CFrame=CFrame.new(Cam.CFrame.Position, part.Position)
    -- Auto shoot
    if S.AutoShoot then
        local now=tick()
        if now-S.LastShoot>=S.ShootDelay then
            if checkLOS(part) then
                S.LastShoot=now
                pcall(function()
                    VIM:SendMouseButtonEvent(math.floor(Cam.ViewportSize.X/2),math.floor(Cam.ViewportSize.Y/2),0,true,game,0)
                    task.wait(0.01)
                    VIM:SendMouseButtonEvent(math.floor(Cam.ViewportSize.X/2),math.floor(Cam.ViewportSize.Y/2),0,false,game,0)
                end)
                local tool=LP.Character and LP.Character:FindFirstChildOfClass("Tool")
                if tool then pcall(function() tool:Activate() end) end
            end
        end
    end
end)

-- FOV circle
local FOVCircle=Instance.new("Frame")
FOVCircle.Size=UDim2.new(0,S.AimbotFOV*2,0,S.AimbotFOV*2)
FOVCircle.Position=UDim2.new(0.5,-S.AimbotFOV,0.5,-S.AimbotFOV)
FOVCircle.BackgroundTransparency=1
FOVCircle.BorderSizePixel=0
FOVCircle.Visible=false
FOVCircle.Parent=SG
Instance.new("UICorner",FOVCircle).CornerRadius=UDim.new(1,0)
local fovStroke=Instance.new("UIStroke",FOVCircle)
fovStroke.Color=T.Glow; fovStroke.Thickness=2; fovStroke.Transparency=0.5

task.spawn(function()
    while task.wait(0.1) do
        FOVCircle.Visible=S.Aimbot
        if S.Aimbot then
            FOVCircle.Size=UDim2.new(0,S.AimbotFOV*2,0,S.AimbotFOV*2)
            FOVCircle.Position=UDim2.new(0.5,-S.AimbotFOV,0.5,-S.AimbotFOV)
            if S.Target then
                fovStroke.Color=Color3.fromRGB(255,80,80); fovStroke.Transparency=0.2
            else
                fovStroke.Color=T.Glow; fovStroke.Transparency=0.5
            end
        end
    end
end)

-- ============================================================
-- LAG FIX 100%
-- ============================================================
local lagOn=false
local function lagFixOn()
    if lagOn then return end
    lagOn=true
    pcall(function()
        pcall(function() settings().Rendering.QualityLevel=Enum.QualityLevel.Level01 end)
        pcall(function() settings().Rendering.MeshPartDetail=Enum.RenderDetailLevel.Low end)
        Lighting.GlobalShadows=false
        Lighting.EnvironmentDiffuseScale=0
        Lighting.EnvironmentSpecularScale=0
        Lighting.Outlines=false
        Lighting.ShadowSoftness=0
        Lighting.Brightness=1
        Lighting.ClockTime=12
        Lighting.FogEnd=500
        if Lighting:FindFirstChild("Atmosphere") then
            Lighting.Atmosphere.Density=0
            Lighting.Atmosphere.Haze=0
            Lighting.Atmosphere.Glare=0
        end
        for _,e in pairs(Lighting:GetChildren()) do
            if e:IsA("PostEffect") then e:Destroy() end
        end
        for _,d in pairs(WS:GetDescendants()) do
            if d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Smoke")
            or d:IsA("Fire") or d:IsA("Sparkles") or d:IsA("Beam") then
                d.Enabled=false
            elseif d:IsA("Decal") or d:IsA("Texture") then
                d.Transparency=1
            elseif d:IsA("Sound") and d.Playing then
                d:Stop()
            elseif d:IsA("PointLight") or d:IsA("SpotLight") or d:IsA("SurfaceLight") then
                d.Enabled=false
            end
        end
        pcall(function()
            WS.Terrain.WaterWaveSize=0
            WS.Terrain.WaterWaveSpeed=0
            WS.Terrain.WaterReflectance=0
            WS.Terrain.WaterTransparency=1
        end)
    end)
    print("[KD] LagFix 100% ON")
end
local function lagFixOff()
    lagOn=false
    pcall(function()
        Lighting.GlobalShadows=true
        Lighting.EnvironmentDiffuseScale=1
        Lighting.EnvironmentSpecularScale=1
        Lighting.Outlines=true
        pcall(function() settings().Rendering.QualityLevel=Enum.QualityLevel.Level08 end)
        pcall(function() settings().Rendering.MeshPartDetail=Enum.RenderDetailLevel.High end)
    end)
    print("[KD] LagFix OFF")
end

local lagConn
local function hookNew()
    if lagConn then lagConn:Disconnect() end
    lagConn=WS.DescendantAdded:Connect(function(d)
        if not lagOn then return end
        pcall(function()
            if d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Beam") then d.Enabled=false
            elseif d:IsA("Decal") or d:IsA("Texture") then d.Transparency=1
            elseif d:IsA("PointLight") or d:IsA("SpotLight") or d:IsA("SurfaceLight") then d.Enabled=false end
        end)
    end)
end

-- ============================================================
-- BUILD TABS
-- ============================================================
local AimbotTab=MakeTab("Aimbot",1)
local ESPTab=MakeTab("ESP",2)
local MiscTab=MakeTab("Misc",3)

pcall(function()
    Section(AimbotTab,"AIMBOT — LOCK CỨNG")
    Toggle(AimbotTab,"Aimbot (ghim đầu)",S.Aimbot,function(v) S.Aimbot=v end)
    Slider(AimbotTab,"FOV (px)",50,800,300,function(v) S.AimbotFOV=v end)
    Toggle(AimbotTab,"Bắn xuyên tường (Wallbang)",S.Wallbang,function(v) S.Wallbang=v end)
    local cycleBtn=Instance.new("TextButton")
    cycleBtn.Size=UDim2.new(1,0,0,28); cycleBtn.BackgroundColor3=T.Bg
    cycleBtn.Text="Đổi Target Part → "..AimbotParts[S.AimbotPartIndex]
    cycleBtn.TextColor3=T.Accent; cycleBtn.Font=T.Font; cycleBtn.TextSize=11
    cycleBtn.Parent=AimbotTab
    Instance.new("UICorner",cycleBtn).CornerRadius=UDim.new(0,6)
    local cbs=Instance.new("UIStroke",cycleBtn); cbs.Color=T.Stroke; cbs.Thickness=1
    cycleBtn.MouseButton1Click:Connect(function()
        S.AimbotPartIndex=(S.AimbotPartIndex%#AimbotParts)+1
        cycleBtn.Text="Đổi Target Part → "..AimbotParts[S.AimbotPartIndex]
        print("[KD] Target Part: "..AimbotParts[S.AimbotPartIndex])
    end)
    Section(AimbotTab,"AUTO SHOOT")
    Toggle(AimbotTab,"Auto Shoot",S.AutoShoot,function(v) S.AutoShoot=v end)
    Slider(AimbotTab,"Shoot Delay (ms)",5,500,50,function(v) S.ShootDelay=v/1000 end)
end)

pcall(function()
    Section(ESPTab,"ESP")
    Toggle(ESPTab,"ESP tổng",S.ESP,function(v) S.ESP=v; if v then refreshESP() else clearESP() end end)
    Toggle(ESPTab,"ESP Player",S.ESPPlayer,function(v) S.ESPPlayer=v; if S.ESP then refreshESP() end end)
    Toggle(ESPTab,"ESP NPC",S.ESPNPC,function(v) S.ESPNPC=v; if S.ESP then refreshESP() end end)
    Toggle(ESPTab,"Hiện đồng đội",S.ESPTeam,function(v) S.ESPTeam=v; if S.ESP then refreshESP() end end)
    Button(ESPTab,"Refresh ESP",function() if S.ESP then refreshESP() end end)
    Button(ESPTab,"Đếm NPC",function()
        local npcs=collectNPCs()
        print("[KD] NPC: "..#npcs)
        for i,m in ipairs(npcs) do if i<=20 then print("  "..i..". "..m.Name) end end
    end)
    Button(ESPTab,"Debug Workspace",function()
        print("[KD] === WORKSPACE ===")
        for _,v in pairs(WS:GetChildren()) do
            print(string.format("  %s | %s | %d",v.Name,v.ClassName,#v:GetChildren()))
        end
    end)
end)

pcall(function()
    Section(MiscTab,"FIX LAG")
    Toggle(MiscTab,"Fix Lag 100%",false,function(v)
        S.LagFix=v
        if v then lagFixOn(); hookNew() else lagFixOff() end
    end)
    Section(MiscTab,"INFO")
    local info=Instance.new("TextLabel")
    info.Size=UDim2.new(1,0,0,60); info.BackgroundColor3=T.Bg
    info.TextColor3=T.Dim; info.Font=T.Light; info.TextSize=11
    info.TextXAlignment=Enum.TextXAlignment.Left; info.TextYAlignment=Enum.TextYAlignment.Top
    info.Text="Target: none"
    info.Parent=MiscTab
    Instance.new("UICorner",info).CornerRadius=UDim.new(0,6)
    local infoS=Instance.new("UIStroke",info); infoS.Color=T.Stroke; infoS.Thickness=1; infoS.Transparency=0.5
    task.spawn(function()
        while task.wait(0.3) do
            if info.Parent then
                local tn=S.Target and S.Target.Name or "none"
                local tp="?"
                if S.Target then tp=isPlayerChar(S.Target) and "Player" or "NPC" end
                info.Text="Target: "..tn.." ("..tp..")\nFOV: "..S.AimbotFOV.."px\nWallbang: "..(S.Wallbang and "ON" or "OFF")
            else break end
        end
    end)
end)

-- Activate
for _,t in pairs(Tabs) do
    t.btn.TextColor3=T.Dim; t.btn.BackgroundColor3=T.Panel
    t.stroke.Transparency=1; t.page.Visible=false
end
Tabs["Aimbot"].btn.TextColor3=T.Glow
Tabs["Aimbot"].btn.BackgroundColor3=T.Bg
Tabs["Aimbot"].stroke.Transparency=0
Tabs["Aimbot"].page.Visible=true

-- ============================================================
-- MINIMIZE — 1 connect duy nhất
-- ============================================================
local MiniBtn=Instance.new("TextButton")
MiniBtn.Size=UDim2.new(0,48,0,48)
MiniBtn.Position=UDim2.new(0,20,0.5,-24)
MiniBtn.BackgroundColor3=T.Panel
MiniBtn.Text="KD"; MiniBtn.TextColor3=T.Glow
MiniBtn.Font=T.Font; MiniBtn.TextSize=14
MiniBtn.Visible=false; MiniBtn.Active=true
MiniBtn.Parent=SG
Instance.new("UICorner",MiniBtn).CornerRadius=UDim.new(1,0)
local miniS=Instance.new("UIStroke",MiniBtn); miniS.Color=T.Stroke; miniS.Thickness=2

local miniDrag=false; local miniDS=nil; local miniSP=nil
MiniBtn.InputBegan:Connect(function(input)
    if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
        miniDrag=true; miniDS=input.Position; miniSP=MiniBtn.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if miniDrag and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then
        local d=input.Position-miniDS
        MiniBtn.Position=UDim2.new(miniSP.X.Scale,miniSP.X.Offset+d.X,miniSP.Y.Scale,miniSP.Y.Offset+d.Y)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then miniDrag=false end
end)

MiniBtn.MouseButton1Click:Connect(function()
    Main.Visible=true
    MiniBtn.Visible=false
end)

BMin.MouseButton1Click:Connect(function()
    Main.Visible=false
    MiniBtn.Visible=true
end)

BClose.MouseButton1Click:Connect(function()
    SG:Destroy()
end)

task.spawn(function()
    while SG.Parent do
        local t=tick()
        local v=0.6+math.sin(t*2)*0.2
        mG.Transparency=v; tS.Transparency=v*0.8
        task.wait(0.05)
    end
end)

print("[KD Hub] FPS v4 loaded — Lock cứng + Wallbang + Lag 100%.")
