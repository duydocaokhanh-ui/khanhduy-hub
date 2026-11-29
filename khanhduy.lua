-- ============================================================
-- KHÁNH DUY HUB — FPS EDITION (FIXED)
-- Fix Lag + Aimbot + ESP (Player/NPC) + Auto Shoot
-- ============================================================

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
local okP=pcall(function() SG.Parent=game.CoreGui end)
if not okP then SG.Parent=LP:WaitForChild("PlayerGui") end

-- ============================================================
-- MAIN FRAME
-- ============================================================
local Main=Instance.new("Frame")
Main.Size=UDim2.new(0,560,0,400)
Main.Position=UDim2.new(0.5,-280,0.5,-200)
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

local function Dropdown(p,txt,options,def,cb)
    local opened=false
    local selected=def or options[1]
    local f=Instance.new("Frame")
    f.Size=UDim2.new(1,0,0,30); f.BackgroundColor3=T.Bg; f.Parent=p
    Instance.new("UICorner",f).CornerRadius=UDim.new(0,6)
    local fs=Instance.new("UIStroke",f); fs.Color=T.Stroke; fs.Thickness=1; fs.Transparency=0.5
    local lbl=Instance.new("TextLabel")
    lbl.Size=UDim2.new(1,-30,1,0); lbl.Position=UDim2.new(0,10,0,0)
    lbl.BackgroundTransparency=1; lbl.Text=txt..": "..selected; lbl.TextColor3=T.Text
    lbl.Font=T.Light; lbl.TextSize=12; lbl.TextXAlignment=Enum.TextXAlignment.Left; lbl.Parent=f
    local arr=Instance.new("TextLabel")
    arr.Size=UDim2.new(0,20,1,0); arr.Position=UDim2.new(1,-25,0,0)
    arr.BackgroundTransparency=1; arr.Text="▼"; arr.TextColor3=T.Accent
    arr.Font=T.Font; arr.TextSize=10; arr.Parent=f
    local click=Instance.new("TextButton",f)
    click.Size=UDim2.new(1,0,1,0); click.BackgroundTransparency=1; click.Text=""
    local list=Instance.new("Frame")
    list.Size=UDim2.new(1,0,0,0); list.BackgroundColor3=T.Panel
    list.BorderSizePixel=0; list.Visible=false; list.Parent=f
    Instance.new("UICorner",list).CornerRadius=UDim.new(0,6)
    local ls=Instance.new("UIStroke",list); ls.Color=T.Stroke; ls.Thickness=1
    local lay=Instance.new("UIListLayout",list); lay.Padding=UDim.new(0,2); lay.SortOrder=Enum.SortOrder.LayoutOrder
    for i,opt in ipairs(options) do
        local ob=Instance.new("TextButton")
        ob.Size=UDim2.new(1,0,0,24); ob.BackgroundColor3=T.Bg
        ob.Text=opt; ob.TextColor3=T.Text; ob.Font=T.Light; ob.TextSize=12
        ob.LayoutOrder=i; ob.Parent=list
        Instance.new("UICorner",ob).CornerRadius=UDim.new(0,4)
        ob.MouseButton1Click:Connect(function()
            selected=opt; lbl.Text=txt..": "..selected
            list.Visible=false; opened=false; f.Size=UDim2.new(1,0,0,30)
            if cb then pcall(cb,opt) end
        end)
    end
    click.MouseButton1Click:Connect(function()
        opened=not opened; list.Visible=opened
        if opened then f.Size=UDim2.new(1,0,0,30+(#options*26)+10)
        else f.Size=UDim2.new(1,0,0,30) end
    end)
end

-- ============================================================
-- STATE
-- ============================================================
local S={
    Aimbot=false,
    AimbotFOV=150,
    AimbotSmooth=0.25,
    AimbotPart="Head",
    AutoShoot=false,
    ShootDelay=0.1,
    ESP=false,
    ESPPlayer=true,
    ESPNPC=true,
    ESPTeam=false,
    LagFix=false,
    Target=nil,
    LastShoot=0,
    NPCFolder=nil,
}

-- ============================================================
-- NPC COLLECTOR — quét toàn bộ workspace + folder con
-- ============================================================
local function isPlayerCharacter(model)
    for _,p in pairs(Players:GetPlayers()) do
        if p.Character==model then return true end
    end
    return false
end

local function collectAllNPCs()
    local list={}
    for _,m in pairs(WS:GetDescendants()) do
        if m:IsA("Model") and m:FindFirstChildOfClass("Humanoid") and m:FindFirstChild("Head") then
            if not isPlayerCharacter(m) and m~=LP.Character then
                local h=m:FindFirstChildOfClass("Humanoid")
                if h and h.Health>0 then
                    table.insert(list, m)
                end
            end
        end
    end
    return list
end

-- Debug: in ra cấu trúc workspace để Freddy biết NPC nằm đâu
local function debugWorkspace()
    print("[KD] === WORKSPACE STRUCTURE ===")
    for _,v in pairs(WS:GetChildren()) do
        local childCount = #v:GetChildren()
        print(string.format("  %s | %s | %d children", v.Name, v.ClassName, childCount))
    end
end

-- ============================================================
-- ESP
-- ============================================================
local espFolder=Instance.new("Folder",SG)
espFolder.Name="ESP"

local espCache={}

local function createESPForModel(model, color, label)
    if not model or not model:IsA("Model") then return end
    if espCache[model] then return end
    local head=model:FindFirstChild("Head")
    local hrp=model:FindFirstChild("HumanoidRootPart")
    local root=head or hrp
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

local function clearAllESP()
    for _,bg in pairs(espCache) do
        if bg and bg.Parent then bg:Destroy() end
    end
    espCache={}
    for _,d in pairs(SG:GetDescendants()) do
        if d.Name=="KD_ESP" then d:Destroy() end
    end
end

local function refreshESP()
    clearAllESP()
    if not S.ESP then return end

    if S.ESPPlayer then
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LP and p.Character then
                local teamCheck=true
                if not S.ESPTeam and p.Team and LP.Team and p.Team==LP.Team then
                    teamCheck=false
                end
                if teamCheck then
                    createESPForModel(p.Character, Color3.fromRGB(255,80,80), "[P]")
                end
            end
        end
    end

    if S.ESPNPC then
        local npcs=collectAllNPCs()
        for _,m in pairs(npcs) do
            createESPForModel(m, Color3.fromRGB(255,200,0), "[NPC]")
        end
    end
end

task.spawn(function()
    while task.wait(2) do
        if S.ESP then refreshESP() end
    end
end)

Players.PlayerAdded:Connect(function(p)
    p.CharacterAdded:Connect(function()
        if S.ESP and S.ESPPlayer then
            task.wait(1)
            if p~=LP and p.Character then
                createESPForModel(p.Character, Color3.fromRGB(255,80,80), "[P]")
            end
        end
    end)
end)

-- ============================================================
-- AIMBOT — bao gồm cả NPC
-- ============================================================
local function getTargetPart(model)
    if S.AimbotPart=="Head" then return model:FindFirstChild("Head") end
    if S.AimbotPart=="UpperTorso" then
        return model:FindFirstChild("UpperTorso") or model:FindFirstChild("Torso") or model:FindFirstChild("Head")
    end
    return model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Head")
end

local function isValidTarget(model)
    if not model or model==LP.Character then return false end
    if isPlayerCharacter(model) then
        local p=Players:GetPlayerFromCharacter(model)
        if p and not S.ESPTeam and p.Team and LP.Team and p.Team==LP.Team then
            return false
        end
    end
    local h=model:FindFirstChildOfClass("Humanoid")
    if not h or h.Health<=0 then return false end
    local part=getTargetPart(model)
    if not part then return false end
    return true
end

local function checkLOS(targetPart)
    local origin=Cam.CFrame.Position
    local targetPos=targetPart.Position
    local dir=(targetPos-origin)
    local params=RaycastParams.new()
    params.FilterType=Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances={LP.Character, Cam}
    local result=WS:Raycast(origin, dir, params)
    if result then
        if result.Instance==targetPart then return true end
        if result.Instance:IsDescendantOf(targetPart.Parent) then return true end
        return false
    end
    return true
end

local function worldToScreen(pos)
    local vec, onScreen = Cam:WorldToViewportPoint(pos)
    if not onScreen then return nil end
    return Vector2.new(vec.X, vec.Y)
end

local function getFOVTarget()
    local closest=nil
    local closestDist=S.AimbotFOV
    local screenCenter=Vector2.new(Cam.ViewportSize.X/2, Cam.ViewportSize.Y/2)

    -- Players
    for _,p in pairs(Players:GetPlayers()) do
        if p~=LP and p.Character and isValidTarget(p.Character) then
            local part=getTargetPart(p.Character)
            if part then
                local screenPos=worldToScreen(part.Position)
                if screenPos then
                    local dist=(screenPos-screenCenter).Magnitude
                    if dist<closestDist then
                        closestDist=dist
                        closest=p.Character
                    end
                end
            end
        end
    end

    -- NPCs
    if S.ESPNPC then
        local npcs=collectAllNPCs()
        for _,m in pairs(npcs) do
            if isValidTarget(m) then
                local part=getTargetPart(m)
                if part then
                    local screenPos=worldToScreen(part.Position)
                    if screenPos then
                        local dist=(screenPos-screenCenter).Magnitude
                        if dist<closestDist then
                            closestDist=dist
                            closest=m
                        end
                    end
                end
            end
        end
    end

    return closest
end

RunService.RenderStepped:Connect(function()
    if not S.Aimbot then return end

    local target=getFOVTarget()
    S.Target=target
    if not target then return end

    local part=getTargetPart(target)
    if not part then return end

    local targetPos=part.Position
    local currentCF=Cam.CFrame
    local desiredCF=CFrame.new(currentCF.Position, targetPos)

    if S.AimbotSmooth <= 0 then
        Cam.CFrame=desiredCF
    else
        local alpha=1 - S.AimbotSmooth
        Cam.CFrame=currentCF:Lerp(desiredCF, alpha)
    end

    if S.AutoShoot then
        local now=tick()
        if now - S.LastShoot >= S.ShootDelay then
            if checkLOS(part) then
                S.LastShoot=now
                pcall(function()
                    VIM:SendMouseButtonEvent(
                        math.floor(Cam.ViewportSize.X/2),
                        math.floor(Cam.ViewportSize.Y/2),
                        0, true, game, 0
                    )
                    task.wait(0.02)
                    VIM:SendMouseButtonEvent(
                        math.floor(Cam.ViewportSize.X/2),
                        math.floor(Cam.ViewportSize.Y/2),
                        0, false, game, 0
                    )
                end)
                local tool=LP.Character and LP.Character:FindFirstChildOfClass("Tool")
                if tool then pcall(function() tool:Activate() end) end
            end
        end
    end
end)

-- ============================================================
-- FOV CIRCLE
-- ============================================================
local FOVCircle=Instance.new("Frame")
FOVCircle.Size=UDim2.new(0, S.AimbotFOV*2, 0, S.AimbotFOV*2)
FOVCircle.Position=UDim2.new(0.5, -S.AimbotFOV, 0.5, -S.AimbotFOV)
FOVCircle.BackgroundTransparency=1
FOVCircle.BorderSizePixel=0
FOVCircle.Parent=SG
Instance.new("UICorner",FOVCircle).CornerRadius=UDim.new(1,0)
local fovStroke=Instance.new("UIStroke",FOVCircle)
fovStroke.Color=Color3.fromRGB(200,80,255)
fovStroke.Thickness=2
fovStroke.Transparency=0.5
FOVCircle.Visible=false

task.spawn(function()
    while task.wait(0.1) do
        FOVCircle.Visible=S.Aimbot
        if S.Aimbot then
            FOVCircle.Size=UDim2.new(0, S.AimbotFOV*2, 0, S.AimbotFOV*2)
            FOVCircle.Position=UDim2.new(0.5, -S.AimbotFOV, 0.5, -S.AimbotFOV)
            if S.Target then
                fovStroke.Color=Color3.fromRGB(255,80,80)
                fovStroke.Transparency=0.2
            else
                fovStroke.Color=Color3.fromRGB(200,80,255)
                fovStroke.Transparency=0.5
            end
        end
    end
end)

-- ============================================================
-- LAG FIX
-- ============================================================
local lagOn=false
local function lagFixOn()
    if lagOn then return end
    lagOn=true
    pcall(function()
        Lighting.GlobalShadows=false
        Lighting.EnvironmentDiffuseScale=0
        Lighting.EnvironmentSpecularScale=0
        Lighting.Outlines=false
        Lighting.ShadowSoftness=0
        if Lighting:FindFirstChild("Atmosphere") then
            Lighting.Atmosphere.Density=0
            Lighting.Atmosphere.Haze=0
        end
        for _,e in pairs(Lighting:GetChildren()) do
            if e:IsA("PostEffect") then e:Destroy() end
        end
        pcall(function() settings().Rendering.QualityLevel=Enum.QualityLevel.Level01 end)
        for _,d in pairs(WS:GetDescendants()) do
            if d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Smoke")
            or d:IsA("Fire") or d:IsA("Sparkles") or d:IsA("Beam") then
                d.Enabled=false
            elseif d:IsA("Decal") or d:IsA("Texture") then
                d.Transparency=1
            end
        end
    end)
    print("[KD] LagFix ON")
end
local function lagFixOff()
    lagOn=false
    pcall(function()
        Lighting.GlobalShadows=true
        Lighting.EnvironmentDiffuseScale=1
        Lighting.EnvironmentSpecularScale=1
        Lighting.Outlines=true
        pcall(function() settings().Rendering.QualityLevel=Enum.QualityLevel.Level08 end)
    end)
    print("[KD] LagFix OFF")
end

-- ============================================================
-- UI TABS
-- ============================================================
local AimbotTab=MakeTab("Aimbot",1)
local ESPTab=MakeTab("ESP",2)
local MiscTab=MakeTab("Misc",3)

Section(AimbotTab,"AIMBOT")
Toggle(AimbotTab,"Aimbot (lock vào địch/NPC)",S.Aimbot,function(v) S.Aimbot=v end)
Slider(AimbotTab,"FOV bán kính (px)",50,500,150,function(v) S.AimbotFOV=v end)
Slider(AimbotTab,"Smooth (0=tức thời, 100=mượt)",0,100,25,function(v) S.AimbotSmooth=v/100 end)
Dropdown(AimbotTab,"Target Part",{"Head","UpperTorso","HumanoidRootPart"},"Head",function(v) S.AimbotPart=v end)

Section(AimbotTab,"AUTO SHOOT")
Toggle(AimbotTab,"Auto Shoot (khi clear LOS)",S.AutoShoot,function(v) S.AutoShoot=v end)
Slider(AimbotTab,"Shoot Delay (ms)",10,500,100,function(v) S.ShootDelay=v/1000 end)

Section(ESPTab,"ESP")
Toggle(ESPTab,"ESP (tổng)",S.ESP,function(v)
    S.ESP=v
    if v then refreshESP() else clearAllESP() end
end)
Toggle(ESPTab,"ESP Player",S.ESPPlayer,function(v) S.ESPPlayer=v; if S.ESP then refreshESP() end end)
Toggle(ESPTab,"ESP NPC",S.ESPNPC,function(v) S.ESPNPC=v; if S.ESP then refreshESP() end end)
Toggle(ESPTab,"Hiển thị đồng đội",S.ESPTeam,function(v) S.ESPTeam=v; if S.ESP then refreshESP() end end)
Button(ESPTab,"Refresh ESP",function() if S.ESP then refreshESP() end end)
Button(ESPTab,"Debug Workspace (xem log)",function() debugWorkspace() end)
Button(ESPTab,"Đếm NPC hiện có",function()
    local npcs=collectAllNPCs()
    print("[KD] Tìm thấy "..#npcs.." NPC:")
    for i,m in ipairs(npcs) do
        if i<=20 then print("  "..i..". "..m.Name) end
    end
end)

Section(MiscTab,"FIX LAG")
Toggle(MiscTab,"Fix Lag -70%",false,function(v)
    S.LagFix=v
    if v then lagFixOn() else lagFixOff() end
end)

Section(MiscTab,"INFO")
local info=Instance.new("TextLabel")
info.Size=UDim2.new(1,0,0,60); info.BackgroundColor3=T.Bg
info.TextColor3=T.Dim; info.Font=T.Light; info.TextSize=11
info.TextXAlignment=Enum.TextXAlignment.Left; info.TextYAlignment=Enum.TextYAlignment.Top
info.Text="Target: none\nFOV: 150"
info.Parent=MiscTab
Instance.new("UICorner",info).CornerRadius=UDim.new(0,6)
local infoS=Instance.new("UIStroke",info); infoS.Color=T.Stroke; infoS.Thickness=1; infoS.Transparency=0.5

task.spawn(function()
    while task.wait(0.3) do
        if info.Parent then
            local tn=S.Target and S.Target.Name or "none"
            local type="?"
            if S.Target then
                if isPlayerCharacter(S.Target) then type="Player" else type="NPC" end
            end
            info.Text="Target: "..tn.." ("..type..")\nFOV: "..S.AimbotFOV.."px\nSmooth: "..math.floor(S.AimbotSmooth*100).."%"
        else break end
    end
end)

-- ============================================================
-- ACTIVATE + MINIMIZE (FIXED — chỉ 1 connect)
-- ============================================================
for _,t in pairs(Tabs) do
    t.btn.TextColor3=T.Dim; t.btn.BackgroundColor3=T.Panel
    t.stroke.Transparency=1; t.page.Visible=false
end
Tabs["Aimbot"].btn.TextColor3=T.Glow
Tabs["Aimbot"].btn.BackgroundColor3=T.Bg
Tabs["Aimbot"].stroke.Transparency=0
Tabs["Aimbot"].page.Visible=true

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

-- CHỈ 1 connect cho mỗi nút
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

print("[KD Hub] FPS FIXED loaded — NPC ESP + Aimbot NPC + Minimize OK.")
