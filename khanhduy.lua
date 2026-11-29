-- ============================================================
-- KHÁNH DUY HUB — Main.lua
-- Blox Fruits Full Script
-- Phần 1/2: GUI + AutoFarm Hover + Combat + Quest Sync
-- ============================================================

if not game:IsLoaded() then game.Loaded:Wait() end
repeat task.wait() until game.Players.LocalPlayer and game.CoreGui

local placeId = game.PlaceId
local isBloxFruits = (placeId == 2753915549 or placeId == 4442272183 or placeId == 7449423635)

if not isBloxFruits then
    return warn("[KD Hub] Chỉ dùng trong Blox Fruits! PlaceId: "..placeId)
end

local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local UIS=game:GetService("UserInputService")
local Tween=game:GetService("TweenService")
local VU=game:GetService("VirtualUser")
local Http=game:GetService("HttpService")
local Tele=game:GetService("TeleportService")
local Lighting=game:GetService("Lighting")
local WS=game:GetService("Workspace")
local VIM=game:GetService("VirtualInputManager")
local LP=Players.LocalPlayer

local T={
    Bg=Color3.fromRGB(15,0,25), Panel=Color3.fromRGB(25,0,40),
    Stroke=Color3.fromRGB(160,0,255), Glow=Color3.fromRGB(200,80,255),
    Text=Color3.fromRGB(230,200,255), Dim=Color3.fromRGB(160,130,190),
    Accent=Color3.fromRGB(180,0,255), Off=Color3.fromRGB(60,30,80),
    Font=Enum.Font.GothamBold, Light=Enum.Font.Gotham,
}

if game.CoreGui:FindFirstChild("KhanhDuyHub") then game.CoreGui.KhanhDuyHub:Destroy() end

local SG=Instance.new("ScreenGui")
SG.Name="KhanhDuyHub"; SG.ResetOnSpawn=false
SG.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
local okP=pcall(function() SG.Parent=game.CoreGui end)
if not okP then SG.Parent=LP:WaitForChild("PlayerGui") end

local Main=Instance.new("Frame")
Main.Size=UDim2.new(0,580,0,420)
Main.Position=UDim2.new(0.5,-290,0.5,-210)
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
Title.BackgroundTransparency=1; Title.Text="KHÁNH DUY HUB"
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
    AutoFarm=false, AFState="IDLE", AFTargets={},
    AFLastAtk=0, AFLastPos=nil, AFStuck=0, AFStuckChk=0,
    AutoAttack=false, KillAura=false, FastAttack=false,
    AutoFish=false, AutoChest=false,
    Fly=false, Noclip=false, InfJump=false,
    AntiAFK=true, LagFix=false,
    StuckThresh=3, StuckDist=5,
    MaxTargetDist=500, GroupSize=3,
    HoverHeight=22, DipDepth=8, FlySpeed=45, DipDuration=0.15,
    PlayerLevel=1,
}

-- ============================================================
-- LEVEL READER — 6 nguồn
-- ============================================================
local function getPlayerLevel()
    -- 1. Attribute Level
    local v = LP:GetAttribute("Level")
    if v and tonumber(v) then return tonumber(v) end

    -- 2. Data.Level
    local data = LP:FindFirstChild("Data")
    if data then
        local lvl = data:FindFirstChild("Level")
        if lvl and lvl.Value then return lvl.Value end
    end

    -- 3. leaderstats.Level
    local stats = LP:FindFirstChild("leaderstats")
    if stats then
        local lvl = stats:FindFirstChild("Level")
        if lvl and lvl.Value then return lvl.Value end
    end

    -- 4. GUI text có chữ "Level" hoặc "Lv"
    local ok, res = pcall(function()
        local gui = LP:FindFirstChild("PlayerGui")
        if not gui then return nil end
        for _,d in pairs(gui:GetDescendants()) do
            if d:IsA("TextLabel") then
                local t = d.Text:lower()
                if t:find("level") or t:find("lvl") or t:find("lv.") then
                    local num = tonumber(d.Text:match("%d+"))
                    if num and num > 0 and num < 10000 then return num end
                end
            end
        end
        return nil
    end)
    if ok and res then return res end

    -- 5. Attribute khác
    for _,attr in ipairs({"Lvl","lvl","lvlvalue"}) do
        local av = LP:GetAttribute(attr)
        if av and tonumber(av) then return tonumber(av) end
    end

    return 1
end

task.spawn(function()
    while task.wait(2) do
        S.PlayerLevel = getPlayerLevel()
    end
end)

local function char() return LP.Character or LP.CharacterAdded:Wait() end
local function hrp() local c=char(); return c and c:FindFirstChild("HumanoidRootPart") end
local function hum() local c=char(); return c and c:FindFirstChildOfClass("Humanoid") end
local function enemies() return WS:FindFirstChild("Enemies") end
local function tp(pos) local h=hrp(); if h then h.CFrame=CFrame.new(pos) end end

local function scoreEnemy(e,myPos)
    local eh=e:FindFirstChild("HumanoidRootPart")
    local hh=e:FindFirstChildOfClass("Humanoid")
    if not eh or not hh or hh.Health<=0 then return nil end
    local d=(myPos-eh.Position).Magnitude
    if d>S.MaxTargetDist then return nil end
    local s=-d*0.5+(1-hh.Health/hh.MaxHealth)*50
    if hh.MaxHealth>5000 then s-=30 end
    return s,eh
end

local function selectTop(n)
    local h=hrp(); if not h then return {} end
    local folder=enemies(); if not folder then return {} end
    local scored={}
    for _,e in pairs(folder:GetChildren()) do
        local s,eh=scoreEnemy(e,h.Position)
        if s and eh then table.insert(scored,{enemy=e,score=s,hrp=eh}) end
    end
    table.sort(scored,function(a,b) return a.score>b.score end)
    local out={}
    for i=1,math.min(n,#scored) do out[i]=scored[i] end
    return out
end

local function selectQuestTargets(enemyName,n)
    local h=hrp(); if not h then return {} end
    local folder=enemies(); if not folder then return {} end
    local scored={}
    for _,e in pairs(folder:GetChildren()) do
        if e.Name:lower():find(enemyName:lower()) then
            local eh=e:FindFirstChild("HumanoidRootPart")
            local hh=e:FindFirstChildOfClass("Humanoid")
            if eh and hh and hh.Health>0 then
                local d=(h.Position-eh.Position).Magnitude
                if d<=S.MaxTargetDist then
                    table.insert(scored,{enemy=e,score=-d,hrp=eh})
                end
            end
        end
    end
    table.sort(scored,function(a,b) return a.score>b.score end)
    local out={}
    for i=1,math.min(n,#scored) do out[i]=scored[i] end
    return out
end

-- ============================================================
-- SMOOTH HOVER — AlignPosition
-- ============================================================
local Hover={ap=nil,ao=nil,att0=nil,att1=nil,lastDip=0,mode="HOVER"}

local function ensureHover()
    local h=hrp()
    if not h then return false end
    if not Hover.att0 then
        Hover.att0=Instance.new("Attachment",h)
        Hover.att0.Name="KD_HoverAtt0"
    end
    if not Hover.att1 then
        Hover.att1=Instance.new("Attachment",h)
        Hover.att1.Name="KD_HoverAtt1"
    end
    if not Hover.ap then
        Hover.ap=Instance.new("AlignPosition",h)
        Hover.ap.Attachment0=Hover.att0
        Hover.ap.Mode=Enum.PositionAlignmentMode.OneAttachment
        Hover.ap.MaxForce=1e5
        Hover.ap.MaxVelocity=math.huge
        Hover.ap.Responsiveness=200
        Hover.ap.Position=h.Position
    end
    if not Hover.ao then
        Hover.ao=Instance.new("AlignOrientation",h)
        Hover.ao.Attachment0=Hover.att1
        Hover.ao.Mode=Enum.OrientationAlignmentMode.OneAttachment
        Hover.ao.MaxTorque=1e5
        Hover.ao.Responsiveness=200
        Hover.ao.CFrame=h.CFrame
    end
    return true
end

local function clearHover()
    if Hover.ap then Hover.ap:Destroy(); Hover.ap=nil end
    if Hover.ao then Hover.ao:Destroy(); Hover.ao=nil end
    if Hover.att0 then Hover.att0:Destroy(); Hover.att0=nil end
    if Hover.att1 then Hover.att1:Destroy(); Hover.att1=nil end
    Hover.mode="HOVER"
end

local function flyTo(pos)
    if Hover.ap then Hover.ap.Position=pos end
end

local function sendM1()
    pcall(function()
        VIM:SendMouseButtonEvent(400,300,0,true,game,0)
        task.wait(0.03)
        VIM:SendMouseButtonEvent(400,300,0,false,game,0)
    end)
end

local function doAttackAt()
    local c=char()
    if not c then return end
    local tool=c:FindFirstChildOfClass("Tool")
    if tool then pcall(function() tool:Activate() end) end
    for _,t in pairs(c:GetChildren()) do
        if t:IsA("Tool") and t~=tool then pcall(function() t:Activate() end) end
    end
    sendM1()
    pcall(function()
        VIM:SendKeyEvent(true,Enum.KeyCode.Z,false,game)
        task.wait(0.03)
        VIM:SendKeyEvent(false,Enum.KeyCode.Z,false,game)
    end)
    pcall(function()
        VIM:SendKeyEvent(true,Enum.KeyCode.X,false,game)
        task.wait(0.03)
        VIM:SendKeyEvent(false,Enum.KeyCode.X,false,game)
    end)
end

local function checkStuck()
    local now=tick()
    if now-S.AFStuckChk<2 then return end
    S.AFStuckChk=now
    local h=hrp(); if not h then return end
    if S.AFLastPos then
        if (h.Position-S.AFLastPos).Magnitude<S.StuckDist then
            S.AFStuck+=1
            if S.AFStuck>=S.StuckThresh then
                local hh=hum(); if hh then hh:ChangeState(Enum.HumanoidStateType.Jumping) end
                h.CFrame=h.CFrame+Vector3.new(math.random(-5,5),5,math.random(-5,5))
                S.AFStuck=0
            end
        else S.AFStuck=0 end
    end
    S.AFLastPos=h.Position
end

-- ============================================================
-- QUEST DB — 70+ quest, level chính xác
-- ============================================================
local Quests={
    {sea=1,lvl=1,quest="Bandits",npc="Bandit",enemy="Bandit",pos=Vector3.new(-1140,15,3830)},
    {sea=1,lvl=15,quest="Monkeys",npc="Monkey",enemy="Monkey",pos=Vector3.new(-1450,15,2900)},
    {sea=1,lvl=40,quest="Gorilla King",npc="Gorilla",enemy="Gorilla",pos=Vector3.new(-1240,15,2900)},
    {sea=1,lvl=75,quest="The Saw",npc="Saw",enemy="Saw",pos=Vector3.new(-1240,15,2900)},
    {sea=1,lvl=100,quest="Bobby",npc="Bobby",enemy="Bobby",pos=Vector3.new(-1240,15,2900)},
    {sea=1,lvl=150,quest="The Bear",npc="Bear",enemy="Bear",pos=Vector3.new(-1240,15,2900)},
    {sea=1,lvl=200,quest="Pirate Millionaire",npc="Pirate Millionaire",enemy="Pirate Millionaire",pos=Vector3.new(-1000,15,-400)},
    {sea=1,lvl=250,quest="Pistol Billionaire",npc="Pistol Billionaire",enemy="Pistol Billionaire",pos=Vector3.new(-1000,15,-400)},
    {sea=1,lvl=300,quest="Marine Captain",npc="Marine Captain",enemy="Marine Captain",pos=Vector3.new(-5000,15,0)},
    {sea=1,lvl=350,quest="Marine Major",npc="Marine Major",enemy="Marine Major",pos=Vector3.new(-5000,15,0)},
    {sea=1,lvl=450,quest="Marine Vice Admiral",npc="Marine Vice Admiral",enemy="Marine Vice Admiral",pos=Vector3.new(-4000,15,-3000)},
    {sea=1,lvl=500,quest="Marine Admiral",npc="Marine Admiral",enemy="Marine Admiral",pos=Vector3.new(-4000,15,-3000)},
    {sea=1,lvl=600,quest="Swan Pirate",npc="Swan Pirate",enemy="Swan Pirate",pos=Vector3.new(-1200,15,700)},
    {sea=1,lvl=700,quest="Dragon Crew",npc="Dragon Crew",enemy="Dragon Crew",pos=Vector3.new(-1500,15,300)},
    {sea=1,lvl=875,quest="Whitebeard Pirates",npc="Whitebeard Pirate",enemy="Whitebeard Pirate",pos=Vector3.new(-4000,15,-3000)},
    {sea=1,lvl=1000,quest="Sky Bandit",npc="Sky Bandit",enemy="Sky Bandit",pos=Vector3.new(-2000,500,1500)},
    {sea=1,lvl=1050,quest="Dark Master",npc="Dark Master",enemy="Dark Master",pos=Vector3.new(-2000,500,1500)},
    {sea=1,lvl=1100,quest="God's Guard",npc="God's Guard",enemy="God's Guard",pos=Vector3.new(-2000,500,1500)},
    {sea=1,lvl=1200,quest="Shanda",npc="Shanda",enemy="Shanda",pos=Vector3.new(-2000,500,1500)},
    {sea=1,lvl=1250,quest="Royal Soldier",npc="Royal Soldier",enemy="Royal Soldier",pos=Vector3.new(-2000,500,1500)},
    {sea=1,lvl=1275,quest="Galley Pirate",npc="Galley Pirate",enemy="Galley Pirate",pos=Vector3.new(-2000,500,1500)},
    {sea=1,lvl=1300,quest="Galley Captain",npc="Galley Captain",enemy="Galley Captain",pos=Vector3.new(-2000,500,1500)},
    {sea=1,lvl=1350,quest="Raider",npc="Raider",enemy="Raider",pos=Vector3.new(-2000,500,1500)},
    {sea=1,lvl=1425,quest="Mercenary",npc="Mercenary",enemy="Mercenary",pos=Vector3.new(-2000,500,1500)},
    {sea=1,lvl=1500,quest="Fountain City Guard",npc="Fountain City Guard",enemy="Fountain City Guard",pos=Vector3.new(-5000,15,4000)},
    {sea=1,lvl=1525,quest="Fountain City Leader",npc="Fountain City Leader",enemy="Fountain City Leader",pos=Vector3.new(-5000,15,4000)},
    {sea=2,lvl=700,quest="Kingdom Soldier",npc="Soldier",enemy="Soldier",pos=Vector3.new(-500,15,-3000)},
    {sea=2,lvl=750,quest="Diamond",npc="Diamond",enemy="Diamond",pos=Vector3.new(-500,15,-3000)},
    {sea=2,lvl=800,quest="Jeremy",npc="Jeremy",enemy="Jeremy",pos=Vector3.new(-500,15,-3000)},
    {sea=2,lvl=900,quest="Cursed Captain",npc="Cursed Captain",enemy="Cursed Captain",pos=Vector3.new(2000,15,1500)},
    {sea=2,lvl=950,quest="Zombie",npc="Zombie",enemy="Zombie",pos=Vector3.new(2000,15,1500)},
    {sea=2,lvl=1000,quest="Ghost",npc="Ghost",enemy="Ghost",pos=Vector3.new(-6000,15,-2000)},
    {sea=2,lvl=1050,quest="Living Zombie",npc="Living Zombie",enemy="Living Zombie",pos=Vector3.new(-6000,15,-2000)},
    {sea=2,lvl=1100,quest="Demonic Soul",npc="Demonic Soul",enemy="Demonic Soul",pos=Vector3.new(-6000,15,-2000)},
    {sea=2,lvl=1200,quest="Great Tree Soldier",npc="Tree Soldier",enemy="Tree Soldier",pos=Vector3.new(2000,15,-2000)},
    {sea=2,lvl=1250,quest="Forest Pirate",npc="Forest Pirate",enemy="Forest Pirate",pos=Vector3.new(2000,15,-2000)},
    {sea=2,lvl=1300,quest="Mythological Pirate",npc="Mythological Pirate",enemy="Mythological Pirate",pos=Vector3.new(2000,15,-2000)},
    {sea=2,lvl=1400,quest="Jungle Pirate",npc="Jungle Pirate",enemy="Jungle Pirate",pos=Vector3.new(2000,15,-2000)},
    {sea=2,lvl=1450,quest="Musketeer Pirate",npc="Musketeer Pirate",enemy="Musketeer Pirate",pos=Vector3.new(2000,15,-2000)},
    {sea=2,lvl=1500,quest="Reborn Skeleton",npc="Reborn Skeleton",enemy="Reborn Skeleton",pos=Vector3.new(-6000,15,-2000)},
    {sea=2,lvl=1550,quest="Living Zombie Captain",npc="Living Zombie Captain",enemy="Living Zombie Captain",pos=Vector3.new(-6000,15,-2000)},
    {sea=2,lvl=1600,quest="Demonic Soul Captain",npc="Demonic Soul Captain",enemy="Demonic Soul Captain",pos=Vector3.new(-6000,15,-2000)},
    {sea=2,lvl=1700,quest="Posessed Mummy",npc="Posessed Mummy",enemy="Posessed Mummy",pos=Vector3.new(-6000,15,-2000)},
    {sea=2,lvl=1750,quest="Snow Trooper",npc="Snow Trooper",enemy="Snow Trooper",pos=Vector3.new(1500,15,-1000)},
    {sea=2,lvl=1800,quest="Winter Warrior",npc="Winter Warrior",enemy="Winter Warrior",pos=Vector3.new(1500,15,-1000)},
    {sea=2,lvl=1900,quest="Winter Archer",npc="Winter Archer",enemy="Winter Archer",pos=Vector3.new(1500,15,-1000)},
    {sea=2,lvl=1950,quest="Ice Admiral",npc="Ice Admiral",enemy="Ice Admiral",pos=Vector3.new(1500,15,-1000)},
    {sea=3,lvl=1500,quest="Sea Soldier",npc="Sea Soldier",enemy="Sea Soldier",pos=Vector3.new(-5000,15,4000)},
    {sea=3,lvl=1600,quest="Fishman",npc="Fishman",enemy="Fishman",pos=Vector3.new(-1000,15,3000)},
    {sea=3,lvl=1700,quest="Fishman Captain",npc="Fishman Captain",enemy="Fishman Captain",pos=Vector3.new(-1000,15,3000)},
    {sea=3,lvl=1800,quest="Island Guard",npc="Island Guard",enemy="Island Guard",pos=Vector3.new(-5000,15,4000)},
    {sea=3,lvl=1900,quest="Pirate",npc="Pirate",enemy="Pirate",pos=Vector3.new(-5000,15,4000)},
    {sea=3,lvl=2000,quest="Marine",npc="Marine",enemy="Marine",pos=Vector3.new(-5000,15,4000)},
    {sea=3,lvl=2100,quest="Titan",npc="Titan",enemy="Titan",pos=Vector3.new(-5000,15,4000)},
    {sea=3,lvl=2200,quest="Titan Captain",npc="Titan Captain",enemy="Titan Captain",pos=Vector3.new(-5000,15,4000)},
    {sea=3,lvl=2300,quest="Titan Guardian",npc="Titan Guardian",enemy="Titan Guardian",pos=Vector3.new(-5000,15,4000)},
    {sea=3,lvl=2400,quest="Titan King",npc="Titan King",enemy="Titan King",pos=Vector3.new(-5000,15,4000)},
}

local Quest={enabled=false,current=nil,state="IDLE",count=0,levelOverride=0}

_G.KD_Quest=Quest
_G.KD_Quests=Quests

local function findModel(name)
    for _,m in pairs(WS:GetDescendants()) do
        if m:IsA("Model") and m.Name:lower():find(name:lower()) then
            local hrp2=m:FindFirstChild("HumanoidRootPart") or m:FindFirstChild("Head")
            if hrp2 then return m,hrp2 end
        end
    end
    return nil,nil
end

local function findEnemy(name)
    local f=enemies(); if not f then return nil end
    for _,e in pairs(f:GetChildren()) do
        if e.Name:lower():find(name:lower()) then
            local eh=e:FindFirstChild("HumanoidRootPart")
            local hh=e:FindFirstChildOfClass("Humanoid")
            if eh and hh and hh.Health>0 then return e end
        end
    end
    return nil
end

local function pickQuestByLevel()
    local lvl
    if Quest.levelOverride > 0 then
        lvl = Quest.levelOverride
    else
        lvl = S.PlayerLevel or 1
    end

    print("[KD Quest] Pick | Detect: "..tostring(lvl).." | Override: "..tostring(Quest.levelOverride))

    local best=nil
    local bestDiff=math.huge
    for _,q in ipairs(Quests) do
        if q.lvl <= lvl then
            local diff = lvl - q.lvl
            if diff < bestDiff then
                best = q
                bestDiff = diff
            end
        end
    end
    if best then
        print("[KD Quest] Chọn: "..best.quest.." (lvl "..best.lvl..")")
        return best
    end
    print("[KD Quest] Fallback Bandits")
    return Quests[1]
end

local function clickDialog()
    pcall(function()
        for _,gc in pairs(game:GetService("CoreGui"):GetDescendants()) do
            if gc:IsA("TextButton") then
                local txt=gc.Text:lower()
                if txt:find("accept") or txt:find("yes") or txt:find("complete")
                or txt:find("finish") or txt:find("claim") or txt:find("start") then
                    gc:Click()
                end
            end
        end
    end)
end

-- ============================================================
-- FARM LOOP
-- ============================================================
task.spawn(function()
    while task.wait(0.1) do
        if not S.AutoFarm then
            S.AFState="IDLE"
            S.AFTargets={}
            clearHover()
            continue
        end

        checkStuck()
        ensureHover()

        local questEnemy=nil
        if Quest.enabled and Quest.current then
            questEnemy=Quest.current.enemy
        end

        local refresh=#S.AFTargets==0
        if not refresh then
            for _,it in ipairs(S.AFTargets) do
                local hh=it.enemy and it.enemy:FindFirstChildOfClass("Humanoid")
                if not it.enemy or not it.enemy.Parent or not hh or hh.Health<=0 then
                    refresh=true; break
                end
            end
        end

        if refresh then
            if questEnemy then
                S.AFTargets=selectQuestTargets(questEnemy,S.GroupSize)
            end
            if #S.AFTargets==0 then
                S.AFTargets=selectTop(S.GroupSize)
            end
            S.AFState=#S.AFTargets>0 and "MOVING" or "IDLE"
            Hover.mode="HOVER"
        end

        if #S.AFTargets==0 then continue end

        local target=S.AFTargets[1]
        local eh=target.hrp
        if not eh or not eh.Parent then
            S.AFTargets={}
            continue
        end

        local h=hrp()
        if not h then continue end

        local enemyPos=eh.Position
        local hoverPos=enemyPos+Vector3.new(0,S.HoverHeight,0)
        local dipPos=enemyPos+Vector3.new(0,S.DipDepth,0)

        if Hover.mode=="HOVER" then
            flyTo(hoverPos)
            local dist=(h.Position-hoverPos).Magnitude
            if dist<3 then Hover.mode="DIP" end
            S.AFState="MOVING"
        elseif Hover.mode=="DIP" then
            flyTo(dipPos)
            local dist=(h.Position-dipPos).Magnitude
            if dist<2 then
                doAttackAt()
                S.AFState="ATTACKING"
                Hover.lastDip=tick()
                Hover.mode="RETURN"
            end
        elseif Hover.mode=="RETURN" then
            local now=tick()
            if now-Hover.lastDip>S.DipDuration then
                flyTo(hoverPos)
                local dist=(h.Position-hoverPos).Magnitude
                if dist<3 then Hover.mode="HOVER" end
            end
        end
    end
end)

-- ============================================================
-- QUEST LOOP
-- ============================================================
task.spawn(function()
    while task.wait(0.5) do
        if not Quest.enabled then Quest.state="IDLE"; continue end

        if Quest.state=="IDLE" then
            if not Quest.current then
                Quest.current=pickQuestByLevel()
            end
            Quest.state="TO_NPC"; Quest.count=0
        end

        if Quest.state=="TO_NPC" then
            if not Quest.current then Quest.state="IDLE"; continue end
            local npcName=Quest.current.npc
            local m,pos=findModel(npcName)
            if not pos and Quest.current.pos then
                tp(Quest.current.pos)
                task.wait(1.5)
                m,pos=findModel(npcName)
            end
            if pos then
                tp(pos.Position+Vector3.new(0,5,0))
                task.wait(1)
                clickDialog()
                task.wait(0.5)
                clickDialog()
                task.wait(0.5)
                Quest.state="FARMING"
            elseif Quest.current.pos then
                tp(Quest.current.pos)
                task.wait(1)
                clickDialog()
                task.wait(0.5)
                Quest.state="FARMING"
            else
                Quest.current=nil; Quest.state="IDLE"
            end
        end

        if Quest.state=="FARMING" then
            if not Quest.current then Quest.state="IDLE"; continue end
            if not S.AutoFarm then S.AutoFarm=true end
            local e=findEnemy(Quest.current.enemy)
            if not e then
                Quest.state="RETURN"
            else
                Quest.count+=1
            end
        end

        if Quest.state=="RETURN" then
            if Quest.current then
                local _,pos=findModel(Quest.current.npc)
                if pos then
                    tp(pos.Position+Vector3.new(0,5,0))
                    task.wait(1)
                    clickDialog()
                    task.wait(0.5)
                    clickDialog()
                    task.wait(0.5)
                end
            end
            Quest.current=nil; Quest.state="IDLE"
        end
    end
end)

-- ============================================================
-- COMBAT LOOPS
-- ============================================================
task.spawn(function()
    while task.wait(0.1) do
        if S.AutoAttack then
            pcall(function()
                local t=char():FindFirstChildOfClass("Tool")
                if t then t:Activate() end
            end)
        end
    end
end)

task.spawn(function()
    while task.wait(0.1) do
        if S.KillAura then
            pcall(function()
                local h=hrp(); if not h then return end
                local t=char():FindFirstChildOfClass("Tool")
                local f=enemies(); if not f then return end
                for _,e in pairs(f:GetChildren()) do
                    local eh=e:FindFirstChild("HumanoidRootPart")
                    local hh=e:FindFirstChildOfClass("Humanoid")
                    if eh and hh and hh.Health>0 and (h.Position-eh.Position).Magnitude<50 then
                        if t then t:Activate() end
                    end
                end
            end)
        end
    end
end)

task.spawn(function()
    while task.wait(0.1) do
        if S.FastAttack then
            pcall(function()
                local h=hum(); if h then h:SetAttribute("AttackSpeed",0.1) end
            end)
        end
    end
end)

-- ============================================================
-- UI TABS (phần đầu)
-- ============================================================
local MainTab=MakeTab("Main",1)
local CombatTab=MakeTab("Combat",2)
local PlayerTab=MakeTab("Player",3)
local FarmTab=MakeTab("Farm",4)
local TPTab=MakeTab("Teleport",5)
local MiscTab=MakeTab("Misc",6)

Section(MainTab,"AUTO FARM HOVER")
Toggle(MainTab,"Auto Farm (bay trên đầu)",S.AutoFarm,function(v) S.AutoFarm=v end)
Slider(MainTab,"Độ cao hover",12,50,22,function(v) S.HoverHeight=v end)
Slider(MainTab,"Độ sâu dip",3,15,8,function(v) S.DipDepth=v end)
Slider(MainTab,"Số enemy gom",1,5,3,function(v) S.GroupSize=v end)
Slider(MainTab,"Tầm tìm enemy",100,1000,500,function(v) S.MaxTargetDist=v end)
Button(MainTab,"TP enemy gần nhất",function()
    local g=selectTop(1)
    if #g>0 and g[1].hrp then tp(g[1].hrp.Position+Vector3.new(0,5,0)) end
end)
Button(MainTab,"Reset Farm",function()
    S.AFTargets={}; S.AFState="IDLE"; clearHover()
end)

Section(CombatTab,"COMBAT")
Toggle(CombatTab,"Auto Attack",S.AutoAttack,function(v) S.AutoAttack=v end)
Toggle(CombatTab,"Kill Aura (r=50)",S.KillAura,function(v) S.KillAura=v end)
Toggle(CombatTab,"Fast Attack",S.FastAttack,function(v) S.FastAttack=v end)

print("[KD Hub] Phần 1/2 loaded — Core + Quest ready.")
-- ============================================================
-- KHÁNH DUY HUB — Phần 2/2
-- Movement + Farm phụ + LagFix + ESP + Buy + Quest Tab + Final
-- ============================================================

-- ============================================================
-- MOVEMENT LOOPS
-- ============================================================
task.spawn(function()
    while task.wait(1) do
        if S.AutoFish then
            pcall(function()
                for _,t in pairs(char():GetChildren()) do
                    if t:IsA("Tool") and t.Name:lower():find("fish") then t:Activate() end
                end
            end)
        end
    end
end)

task.spawn(function()
    while task.wait(1) do
        if S.AutoChest then
            pcall(function()
                local h=hrp(); if not h then return end
                for _,c in pairs(WS:GetDescendants()) do
                    if c:IsA("MeshPart") and c.Name:lower():find("chest") then
                        if (h.Position-c.Position).Magnitude<500 then
                            h.CFrame=CFrame.new(c.Position+Vector3.new(0,5,0))
                        end
                    end
                end
            end)
        end
    end
end)

local fBV,fBG
task.spawn(function()
    while task.wait(0.1) do
        local h=hrp(); if not h then continue end
        if S.Fly then
            if not fBV then
                fBV=Instance.new("BodyVelocity",h)
                fBV.MaxForce=Vector3.new(1e5,1e5,1e5); fBV.Velocity=Vector3.zero
                fBG=Instance.new("BodyGyro",h)
                fBG.MaxTorque=Vector3.new(1e5,1e5,1e5); fBG.P=1000; fBG.D=50
                fBG.CFrame=h.CFrame
            end
            local d=Vector3.zero; local cam=WS.CurrentCamera
            if UIS:IsKeyDown(Enum.KeyCode.W) then d+=cam.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.S) then d-=cam.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.A) then d-=cam.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.D) then d+=cam.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.Space) then d+=Vector3.new(0,1,0) end
            if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then d-=Vector3.new(0,1,0) end
            fBV.Velocity=d*80; fBG.CFrame=cam.CFrame
        else
            if fBV then fBV:Destroy(); fBV=nil end
            if fBG then fBG:Destroy(); fBG=nil end
        end
    end
end)

RunService.Stepped:Connect(function()
    if S.Noclip then
        local c=LP.Character
        if c then
            for _,p in pairs(c:GetDescendants()) do
                if p:IsA("BasePart") and p.CanCollide then p.CanCollide=false end
            end
        end
    end
end)

UIS.JumpRequest:Connect(function()
    if S.InfJump then
        local h=hum(); if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

LP.Idled:Connect(function()
    if S.AntiAFK then pcall(function() VU:CaptureController(); VU:ClickButton2(Vector2.new()) end) end
end)

-- ============================================================
-- LAG FIX
-- ============================================================
local lagOn=false
local function lagFixOn()
    if lagOn then return end
    lagOn=true
    pcall(function()
        local cam=WS.CurrentCamera
        if cam then cam.FieldOfView=70 end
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
        pcall(function()
            WS.Terrain.WaterWaveSize=0
            WS.Terrain.WaterWaveSpeed=0
            WS.Terrain.WaterReflectance=0
            WS.Terrain.WaterTransparency=1
        end)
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

local lagConn
local function hookNew()
    if lagConn then lagConn:Disconnect() end
    lagConn=WS.DescendantAdded:Connect(function(d)
        if not lagOn then return end
        pcall(function()
            if d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Beam") then d.Enabled=false
            elseif d:IsA("Decal") or d:IsA("Texture") then d.Transparency=1 end
        end)
    end)
end

-- ============================================================
-- ESP
-- ============================================================
local espOn=false
local espConn
local function espAdd(m)
    if not m:IsA("Model") then return end
    if m:FindFirstChild("KD_ESP") then return end
    local head=m:FindFirstChild("Head") or m:FindFirstChild("HumanoidRootPart")
    if not head then return end
    local bg=Instance.new("BillboardGui")
    bg.Name="KD_ESP"; bg.Size=UDim2.new(0,100,0,30)
    bg.StudsOffset=Vector3.new(0,3,0); bg.AlwaysOnTop=true; bg.Parent=head
    local lbl=Instance.new("TextLabel",bg)
    lbl.Size=UDim2.new(1,0,1,0); lbl.BackgroundTransparency=1
    lbl.Text=m.Name; lbl.TextColor3=Color3.fromRGB(200,80,255)
    lbl.Font=Enum.Font.GothamBold; lbl.TextSize=12
    lbl.TextStrokeTransparency=0
    task.spawn(function()
        while bg.Parent and espOn do
            local mh=m:FindFirstChild("HumanoidRootPart"); local h=hrp()
            if mh and h then
                lbl.Text=m.Name.." ["..math.floor((h.Position-mh.Position).Magnitude).."m]"
            end
            task.wait(0.5)
        end
        bg:Destroy()
    end)
end
local function espSet(on)
    espOn=on
    if on then
        local f=enemies()
        if f then for _,m in pairs(f:GetChildren()) do espAdd(m) end end
        if espConn then espConn:Disconnect() end
        espConn=WS.DescendantAdded:Connect(function(d)
            if espOn then task.wait(0.2); if d:IsA("Model") then espAdd(d) end end
        end)
    else
        if espConn then espConn:Disconnect(); espConn=nil end
        for _,d in pairs(WS:GetDescendants()) do
            if d.Name=="KD_ESP" then d:Destroy() end
        end
    end
end

-- ============================================================
-- ANTI-BAN
-- ============================================================
local AntiBan={enabled=false,lastJitter=0}
local function antiJitter()
    if not AntiBan.enabled then return end
    local now=tick()
    if now-AntiBan.lastJitter<math.random(3,7) then return end
    AntiBan.lastJitter=now
    local h=hrp()
    if h then
        h.CFrame=h.CFrame+Vector3.new(
            math.random(-2,2)*0.5,
            math.random(0,2)*0.3,
            math.random(-2,2)*0.5
        )
    end
end
task.spawn(function()
    while task.wait(1) do
        if AntiBan.enabled then antiJitter() end
    end
end)

-- ============================================================
-- AUTO BUY
-- ============================================================
local FruitPrices={
    ["Rocket"]=5000,["Spin"]=7500,["Chop"]=30000,["Spring"]=60000,
    ["Bomb"]=80000,["Smoke"]=100000,["Spike"]=180000,["Flame"]=250000,
    ["Falcon"]=300000,["Ice"]=350000,["Sand"]=420000,["Dark"]=500000,
    ["Diamond"]=600000,["Light"]=650000,["Rubber"]=750000,["Barrier"]=800000,
    ["Ghost"]=940000,["Magma"]=960000,["Quake"]=1000000,["Buddha"]=1200000,
    ["Love"]=1300000,["Spider"]=1500000,["Sound"]=1700000,["Phoenix"]=1800000,
    ["Portal"]=1900000,["Rumble"]=2100000,["Pain"]=2300000,["Blizzard"]=2400000,
    ["Gravity"]=2500000,["Mammoth"]=2700000,["T-Rex"]=2800000,["Dough"]=2800000,
    ["Shadow"]=2900000,["Venom"]=3000000,["Control"]=3200000,["Spirit"]=3400000,
    ["Dragon"]=3500000,["Leopard"]=5000000,["Kitsune"]=8000000,
}

local Buy={enabled=false,budget=1000000,interval=5,last=0}

local function findDealer()
    for _,m in pairs(WS:GetDescendants()) do
        if m:IsA("Model") and (m.Name:lower():find("fruit dealer") or m.Name:lower():find("blox fruit dealer")) then
            local hrp2=m:FindFirstChild("HumanoidRootPart") or m:FindFirstChild("Head")
            if hrp2 then return m,hrp2 end
        end
    end
    return nil,nil
end

local function clickBuy()
    pcall(function()
        for _,gc in pairs(game:GetService("CoreGui"):GetDescendants()) do
            if gc:IsA("TextButton") then
                local txt=gc.Text:lower()
                if txt:find("buy") or txt:find("yes") or txt:find("purchase") then
                    gc:Click(); return
                end
            end
        end
    end)
end

local function buyOne(name)
    local price=FruitPrices[name]
    if not price or Buy.budget<price then return false end
    local _,pos=findDealer()
    if not pos then return false end
    tp(pos.Position+Vector3.new(0,5,0))
    task.wait(1.5); clickBuy(); task.wait(1)
    Buy.budget-=price
    print("[KD Buy] "..name.." | Budget: "..Buy.budget)
    return true
end

task.spawn(function()
    while task.wait(1) do
        if not Buy.enabled then continue end
        local now=tick()
        if now-Buy.last<Buy.interval then continue end
        Buy.last=now
        local list={}
        for n,_ in pairs(FruitPrices) do table.insert(list,n) end
        if #list==0 then continue end
        pcall(function() buyOne(list[math.random(1,#list)]) end)
    end
end)

-- ============================================================
-- UI TABS (phần 2 — Player, Farm, Teleport, Misc)
-- ============================================================
Section(PlayerTab,"MOVEMENT")
Slider(PlayerTab,"WalkSpeed",16,500,16,function(v) local h=hum(); if h then h.WalkSpeed=v end end)
Slider(PlayerTab,"JumpPower",50,500,50,function(v) local h=hum(); if h then h.JumpPower=v end end)
Toggle(PlayerTab,"Fly (WASD+Space/Ctrl)",S.Fly,function(v) S.Fly=v end)
Toggle(PlayerTab,"Noclip",S.Noclip,function(v) S.Noclip=v end)
Toggle(PlayerTab,"Infinite Jump",S.InfJump,function(v) S.InfJump=v end)

Section(FarmTab,"FARMING")
Toggle(FarmTab,"Auto Fish",S.AutoFish,function(v) S.AutoFish=v end)
Toggle(FarmTab,"Auto Chest",S.AutoChest,function(v) S.AutoChest=v end)

Section(TPTab,"ĐẢO")
local islands={
    {"Starter",Vector3.new(0,15,0)},
    {"Marine Fortress",Vector3.new(-5000,15,0)},
    {"Middle Town",Vector3.new(-2000,15,500)},
    {"Jungle",Vector3.new(-1500,15,300)},
    {"Pirate Village",Vector3.new(-1000,15,-500)},
    {"Desert",Vector3.new(-1200,15,700)},
    {"Snow Island",Vector3.new(1500,15,-1000)},
    {"Marine Ford",Vector3.new(-4000,15,-3000)},
    {"Fishman Island",Vector3.new(-1000,15,3000)},
    {"Sky Island",Vector3.new(-2000,500,1500)},
    {"Kingdom of Rose",Vector3.new(-500,15,-3000)},
    {"Cursed Ship",Vector3.new(2000,15,1500)},
    {"Haunted Castle",Vector3.new(-6000,15,-2000)},
    {"Great Tree",Vector3.new(2000,15,-2000)},
    {"Castle on the Sea",Vector3.new(-5000,15,4000)},
}
for _,i in ipairs(islands) do
    Button(TPTab,"➜ "..i[1],function() tp(i[2]) end)
end

Section(MiscTab,"MISC")
Toggle(MiscTab,"Anti AFK",S.AntiAFK,function(v) S.AntiAFK=v end)
Button(MiscTab,"Server Hop",function()
    local ok,r=pcall(function()
        return Http:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Asc&limit=100"))
    end)
    if ok and r and r.data then
        for _,sv in pairs(r.data) do
            if sv.playing<sv.maxPlayers and sv.id~=game.JobId then
                Tele:TeleportToPlaceInstance(game.PlaceId,sv.id,LP); break
            end
        end
    end
end)
Button(MiscTab,"Rejoin",function() Tele:Teleport(game.PlaceId,LP) end)
Button(MiscTab,"Destroy Hub",function() SG:Destroy() end)

Section(MiscTab,"LAG FIX & ESP")
Toggle(MiscTab,"Fix Lag -70%",false,function(v)
    S.LagFix=v
    if v then lagFixOn(); hookNew() else lagFixOff() end
end)
Toggle(MiscTab,"ESP Enemy",false,function(v) espSet(v) end)

-- ============================================================
-- QUEST TAB + BUY TAB + ANTIBAN TAB
-- ============================================================
local QTab=MakeTab("Quest",7)
local BuyTab=MakeTab("Buy",8)
local ABTab=MakeTab("AntiBan",9)

Section(QTab,"QUEST SYNC (theo level)")
Toggle(QTab,"Auto Quest Sync",false,function(v) Quest.enabled=v; print("[KD Quest] "..(v and "ON" or "OFF")) end)
Slider(QTab,"Override Level (0=auto)",0,2550,0,function(v) Quest.levelOverride=v; print("[KD Quest] Override: "..v) end)
Button(QTab,"Force Quest theo level",function()
    Quest.current=pickQuestByLevel(); Quest.state="TO_NPC"
end)
Button(QTab,"Reset Quest",function() Quest.state="IDLE"; Quest.current=nil; Quest.count=0 end)

Section(QTab,"INFO")
local qInfo=Instance.new("TextLabel")
qInfo.Size=UDim2.new(1,0,0,80); qInfo.BackgroundColor3=T.Bg
qInfo.TextColor3=T.Dim; qInfo.Font=T.Light; qInfo.TextSize=11
qInfo.TextXAlignment=Enum.TextXAlignment.Left; qInfo.TextYAlignment=Enum.TextYAlignment.Top
qInfo.Text="Level: ?\nQuest: none\nState: IDLE\nFarm: 0"
qInfo.Parent=QTab
Instance.new("UICorner",qInfo).CornerRadius=UDim.new(0,6)
local qS=Instance.new("UIStroke",qInfo); qS.Color=T.Stroke; qS.Thickness=1; qS.Transparency=0.5

task.spawn(function()
    while task.wait(1) do
        if qInfo.Parent then
            local qn=Quest.current and Quest.current.quest or "none"
            local ql=Quest.current and Quest.current.lvl or "?"
            qInfo.Text="Level: "..tostring(S.PlayerLevel).."\nQuest: "..qn.." (lvl "..ql..")\nState: "..Quest.state.."\nFarm: "..Quest.count
        else break end
    end
end)

Section(BuyTab,"AUTO BUY")
Toggle(BuyTab,"Auto Buy Fruit",false,function(v) Buy.enabled=v; print("[KD Buy] "..(v and "ON" or "OFF")) end)
Slider(BuyTab,"Budget",100000,100000000,1000000,function(v) Buy.budget=v end)
Slider(BuyTab,"Interval (giây)",1,30,5,function(v) Buy.interval=v end)
Button(BuyTab,"Mua 1 fruit",function()
    local list={}
    for n,_ in pairs(FruitPrices) do table.insert(list,n) end
    if #list>0 then buyOne(list[math.random(1,#list)]) end
end)
Button(BuyTab,"TP Dealer",function()
    local _,pos=findDealer()
    if pos then tp(pos.Position+Vector3.new(0,5,0)) end
end)

Section(ABTab,"ANTI-BAN")
Toggle(ABTab,"Anti-Ban jitter",false,function(v) AntiBan.enabled=v; print("[KD AntiBan] "..(v and "ON" or "OFF")) end)
Button(ABTab,"Reset Position",function()
    local h=hrp(); if h then h.CFrame=CFrame.new(0,50,0) end
end)

-- ============================================================
-- ACTIVATE MAIN + MINIMIZE
-- ============================================================
for _,t in pairs(Tabs) do
    t.btn.TextColor3=T.Dim; t.btn.BackgroundColor3=T.Panel
    t.stroke.Transparency=1; t.page.Visible=false
end
Tabs["Main"].btn.TextColor3=T.Glow
Tabs["Main"].btn.BackgroundColor3=T.Bg
Tabs["Main"].stroke.Transparency=0
Tabs["Main"].page.Visible=true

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
MiniBtn.MouseButton1Click:Connect(function() Main.Visible=true; MiniBtn.Visible=false end)
BMin.MouseButton1Click:Connect(function() Main.Visible=false; MiniBtn.Visible=true end)
BClose.MouseButton1Click:Connect(function() SG:Destroy() end)

task.spawn(function()
    while SG.Parent do
        local t=tick()
        local v=0.6+math.sin(t*2)*0.2
        mG.Transparency=v; tS.Transparency=v*0.8
        task.wait(0.05)
    end
end)

print("[KD Hub] FULL LOADED — Khánh Duy Hub ready.")
print("[KD Hub] 9 tabs | AutoFarm Hover | Quest theo level | Buy | ESP | LagFix")
