-- Khánh Duy Hub v5 | Full Optimized | Strong AntiBan | Smooth Move | Quest Table
-- Delta 2.747 Android ready

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local TeleportService = game:GetService("TeleportService")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local HRP = Character:WaitForChild("HumanoidRootPart")

-- Quest Table
local QuestTable = {
    {Min=1,Max=9,Quest="BanditQuest1",Tier=1,Mob="Bandit"},
    {Min=10,Max=14,Quest="JungleQuest",Tier=1,Mob="Monkey"},
    {Min=15,Max=29,Quest="JungleQuest",Tier=2,Mob="Gorilla"},
    {Min=30,Max=39,Quest="BuggyQuest1",Tier=1,Mob="Pirate"},
    {Min=40,Max=59,Quest="BuggyQuest1",Tier=2,Mob="Brute"},
    {Min=60,Max=74,Quest="DesertQuest",Tier=1,Mob="Desert Bandit"},
    {Min=75,Max=89,Quest="DesertQuest",Tier=2,Mob="Desert Officer"},
    {Min=90,Max=99,Quest="SnowQuest",Tier=1,Mob="Snow Bandit"},
    {Min=100,Max=119,Quest="SnowQuest",Tier=2,Mob="Snowman"},
    {Min=120,Max=149,Quest="MarineQuest2",Tier=1,Mob="Chief Petty Officer"},
    {Min=150,Max=174,Quest="SkyQuest",Tier=1,Mob="Sky Bandit"},
    {Min=175,Max=189,Quest="SkyQuest",Tier=2,Mob="Dark Master"},
    {Min=190,Max=209,Quest="PrisonerQuest",Tier=1,Mob="Prisoner"},
    {Min=210,Max=249,Quest="PrisonerQuest",Tier=2,Mob="Dangerous Prisoner"},
    {Min=250,Max=274,Quest="ColosseumQuest",Tier=1,Mob="Toga Warrior"},
    {Min=275,Max=299,Quest="ColosseumQuest",Tier=2,Mob="Gladiator"},
    {Min=300,Max=374,Quest="MagmaQuest",Tier=1,Mob="Military Soldier"},
    {Min=375,Max=449,Quest="FishmanQuest",Tier=1,Mob="Fishman Warrior"},
    {Min=450,Max=624,Quest="SkyQuest2",Tier=1,Mob="Sky Bandit"},
    {Min=625,Max=699,Quest="FountainQuest",Tier=1,Mob="Galley Pirate"},
    {Min=700,Max=724,Quest="Area1Quest",Tier=1,Mob="Raider"},
    {Min=725,Max=774,Quest="Area1Quest",Tier=2,Mob="Mercenary"},
    {Min=775,Max=799,Quest="Area2Quest",Tier=1,Mob="Swan Pirate"},
    {Min=800,Max=1499,Quest="Area2Quest",Tier=1,Mob="Swan Pirate"},
    {Min=1500,Max=3000,Quest="PiratePortQuest",Tier=1,Mob="Pirate Millionaire"},
}

getgenv().KD = {
    AutoFarm = {Enabled=false,SelectWeapon="Melee",FastAttack=true,AutoBuso=true,BringMob=true,Distance=28,AutoQuest=true},
    Melee = {AutoEquip=true},
    SeaEvent = {SeaBeast=false},
    Volcano = {Enabled=false},
    Raid = {Auto=false,Chip="Flame"},
    Chest = {Auto=false},
    Berry = {Auto=false},
    Boss = {Auto=false},
    AutoStats = {Enabled=false,Melee=true,Defense=false,Sword=false,Fruit=false},
    Fruit = {ESP=false,AutoCollect=false},
    ESP = {Player=false},
    Misc = {AntiAFK=true,AntiBan=true,FPSBoost=true,WhiteScreen=false,ServerHop=false}
}

-- Strong AntiBan
local function SafeInvoke(...)
    if getgenv().KD.Misc.AntiBan then
        task.wait(math.random(7,18)/100)
    end
    local ok, res = pcall(function(...)
        return ReplicatedStorage.Remotes.CommF_:InvokeServer(...)
    end, ...)
    return ok and res or nil
end

-- Anti AFK
spawn(function()
    while task.wait(35 + math.random(8,20)) do
        if getgenv().KD.Misc.AntiAFK then
            pcall(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new())
                if HRP then
                    HRP.CFrame = HRP.CFrame * CFrame.new(0.03,0,0)
                    task.wait(0.1)
                    HRP.CFrame = HRP.CFrame * CFrame.new(-0.03,0,0)
                end
            end)
        end
    end
end)
LocalPlayer.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new())
end)

-- FPS Boost
local function ApplyFPS()
    if not getgenv().KD.Misc.FPSBoost then return end
    pcall(function()
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 9e9
        Lighting.Brightness = 0
        for _,v in pairs(Lighting:GetChildren()) do
            if v:IsA("BlurEffect") or v:IsA("BloomEffect") or v:IsA("SunRaysEffect") or v:IsA("DepthOfFieldEffect") then
                v.Enabled = false
            end
        end
    end)
end
spawn(function() while task.wait(12) do if getgenv().KD.Misc.FPSBoost then ApplyFPS() end end end)
ApplyFPS()

-- Utils
local function GetHRP()
    Character = LocalPlayer.Character
    if not Character then return nil end
    HRP = Character:FindFirstChild("HumanoidRootPart")
    Humanoid = Character:FindFirstChild("Humanoid")
    return HRP
end

local function GetLevel()
    local ok, lv = pcall(function() return LocalPlayer.Data.Level.Value end)
    return ok and lv or 1
end

local function GetCurrentQuest()
    local level = GetLevel()
    for _,q in ipairs(QuestTable) do
        if level >= q.Min and level <= q.Max then return q end
    end
    return QuestTable[#QuestTable]
end

local function EquipTool(name)
    pcall(function()
        local tool = LocalPlayer.Backpack:FindFirstChild(name) or Character:FindFirstChild(name)
        if tool then Humanoid:EquipTool(tool) end
    end)
end

local function EnableBuso()
    if getgenv().KD.AutoFarm.AutoBuso then SafeInvoke("Buso") end
end

local function FastAttack()
    if not getgenv().KD.AutoFarm.FastAttack then return end
    pcall(function()
        local VIM = game:GetService("VirtualInputManager")
        VIM:SendMouseButtonEvent(0,0,0,true,game,1)
        task.wait(0.05)
        VIM:SendMouseButtonEvent(0,0,0,false,game,1)
    end)
end

-- Smooth Move + Anti Stuck
local lastPos = Vector3.zero
local stuckCount = 0

local function SmoothMove(cf, speed)
    local hrp = GetHRP()
    if not hrp then return end
    speed = speed or 190
    local dist = (hrp.Position - cf.Position).Magnitude
    local t = math.clamp(dist / speed, 0.07, 0.5)
    local tw = TweenService:Create(hrp, TweenInfo.new(t, Enum.EasingStyle.Linear), {CFrame = cf})
    tw:Play()
    tw.Completed:Wait()
end

local function CheckStuck()
    local hrp = GetHRP()
    if not hrp then return end
    local pos = hrp.Position
    if (pos - lastPos).Magnitude < 1.2 then
        stuckCount += 1
    else
        stuckCount = 0
    end
    lastPos = pos
    if stuckCount >= 5 then
        pcall(function()
            hrp.CFrame = hrp.CFrame + Vector3.new(0,9,0)
            task.wait(0.12)
            hrp.CFrame = hrp.CFrame + Vector3.new(math.random(-10,10),0,math.random(-10,10))
        end)
        stuckCount = 0
    end
end

-- Melee
local MeleeList = {"Combat","Black Leg","Electro","Fishman Karate","Dragon Claw","Superhuman","Death Step","Sharkman Karate","Electric Claw","Dragon Talon","Godhuman","Sanguine Art"}
spawn(function()
    while task.wait(6) do
        if getgenv().KD.Melee.AutoEquip then
            for _,name in ipairs(MeleeList) do
                if LocalPlayer.Backpack:FindFirstChild(name) or (Character and Character:FindFirstChild(name)) then
                    EquipTool(name) break
                end
            end
        end
    end
end)


-- ================= AUTO FARM - GOM MOB + HITBOX =================
local MagnetPos = nil
local lastQuest = 0
local currentQ = nil

spawn(function()
    while task.wait(0.28) do
        if not getgenv().KD.AutoFarm.Enabled then 
            task.wait(0.4) 
            continue 
        end

        local hrp = GetHRP()
        if not hrp or not Humanoid or Humanoid.Health <= 0 then 
            task.wait(0.3) 
            continue 
        end

        EnableBuso()

        -- Equip melee
        if getgenv().KD.AutoFarm.SelectWeapon == "Melee" then
            for _, v in pairs(LocalPlayer.Backpack:GetChildren()) do
                if v:IsA("Tool") and (v.ToolTip == "Melee" or table.find(MeleeList, v.Name)) then
                    EquipTool(v.Name)
                    break
                end
            end
        end

        -- Nhận quest mỗi 5 giây
        if tick() - lastQuest > 5 then
            lastQuest = tick()
            currentQ = GetCurrentQuest()
            if currentQ and getgenv().KD.AutoFarm.AutoQuest then
                SafeInvoke("StartQuest", currentQ.Quest, currentQ.Tier)
            end
        end

        local mobName = currentQ and currentQ.Mob
        local mobs = {}

        -- Thu thập mob
        for _, v in pairs(workspace.Enemies:GetChildren()) do
            if v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
                if not mobName or v.Name == mobName or true then -- ưu tiên đúng tên, vẫn lấy hết nếu cần
                    table.insert(mobs, v)
                end
            end
        end

        if #mobs == 0 then
            task.wait(0.6)
            continue
        end

        -- Chọn vị trí magnet (lấy mob gần nhất làm tâm)
        local nearest = nil
        local nearestDist = math.huge
        for _, v in pairs(mobs) do
            local d = (hrp.Position - v.HumanoidRootPart.Position).Magnitude
            if d < nearestDist then
                nearest = v
                nearestDist = d
            end
        end

        if nearest then
            MagnetPos = nearest.HumanoidRootPart.CFrame
        end

        if MagnetPos then
            -- Bay đến vị trí magnet
            SmoothMove(MagnetPos * CFrame.new(0, 0, 25), 200)

            -- GOM MOB + TĂNG HITBOX
            for _, v in pairs(mobs) do
                pcall(function()
                    local root = v.HumanoidRootPart
                    root.CanCollide = false
                    root.Size = Vector3.new(8, 8, 8) -- tăng hitbox mạnh
                    root.CFrame = MagnetPos * CFrame.new(
                        math.random(-6, 6),
                        0,
                        math.random(-6, 6)
                    )
                end)
            end

            -- Đứng 1 chỗ đánh
            hrp.CFrame = MagnetPos * CFrame.new(0, 0, 18)
            FastAttack()
            CheckStuck()
        end
    end
end)
-- Sea Beast
spawn(function()
    while task.wait(1.9) do
        if not getgenv().KD.SeaEvent.SeaBeast then continue end
        pcall(function()
            for _,v in pairs(workspace.Enemies:GetChildren()) do
                if (v.Name:find("Sea Beast") or v.Name:find("SeaBeast")) and v:FindFirstChild("HumanoidRootPart") then
                    local hrp = GetHRP()
                    if hrp then
                        SmoothMove(v.HumanoidRootPart.CFrame * CFrame.new(0,22,32), 180)
                        EnableBuso() FastAttack()
                    end
                end
            end
        end)
    end
end)

-- Volcano
spawn(function()
    while task.wait(2.2) do
        if not getgenv().KD.Volcano.Enabled then continue end
        pcall(function()
            for _,v in pairs(workspace.Enemies:GetChildren()) do
                if (v.Name:find("Lava") or v.Name:find("Golem") or v.Name:find("Dinosaur")) and v:FindFirstChild("HumanoidRootPart") then
                    local hrp = GetHRP()
                    if hrp then
                        SmoothMove(v.HumanoidRootPart.CFrame * CFrame.new(0,11,26), 180)
                        EnableBuso() FastAttack()
                    end
                end
            end
        end)
    end
end)

-- Raid
spawn(function()
    while task.wait(5.5) do
        if not getgenv().KD.Raid.Auto then continue end
        SafeInvoke("RaidsNpc","Set",getgenv().KD.Raid.Chip)
        task.wait(0.35)
        SafeInvoke("RaidsNpc","Start")
    end
end)

-- Chest
spawn(function()
    while task.wait(3.2) do
        if not getgenv().KD.Chest.Auto then continue end
        pcall(function()
            for _,v in pairs(workspace:GetDescendants()) do
                if v.Name=="Chest" or v.Name:find("Chest") then
                    local part = v:IsA("Model") and v.PrimaryPart or v
                    if part and part:IsA("BasePart") then
                        local hrp = GetHRP()
                        if hrp then SmoothMove(part.CFrame, 160) end
                    end
                end
            end
        end)
    end
end)

-- Berry
spawn(function()
    while task.wait(4) do
        if not getgenv().KD.Berry.Auto then continue end
        pcall(function()
            for _,v in pairs(workspace:GetDescendants()) do
                if v.Name:find("Berry") and v:IsA("BasePart") then
                    local hrp = GetHRP()
                    if hrp then SmoothMove(v.CFrame, 160) end
                end
            end
        end)
    end
end)

-- Boss
spawn(function()
    while task.wait(2.1) do
        if not getgenv().KD.Boss.Auto then continue end
        pcall(function()
            for _,v in pairs(workspace.Enemies:GetChildren()) do
                if v:FindFirstChild("Humanoid") and v.Humanoid.MaxHealth > 60000 and v.Humanoid.Health > 0 and v:FindFirstChild("HumanoidRootPart") then
                    local hrp = GetHRP()
                    if hrp then
                        SmoothMove(v.HumanoidRootPart.CFrame * CFrame.new(0,14,28), 175)
                        EnableBuso() FastAttack()
                    end
                end
            end
        end)
    end
end)

-- Stats
spawn(function()
    while task.wait(3.8) do
        if not getgenv().KD.AutoStats.Enabled then continue end
        pcall(function()
            local s = getgenv().KD.AutoStats
            if s.Melee then SafeInvoke("AddPoint","Melee",1) end
            if s.Defense then SafeInvoke("AddPoint","Defense",1) end
            if s.Sword then SafeInvoke("AddPoint","Sword",1) end
            if s.Fruit then SafeInvoke("AddPoint","Demon Fruit",1) end
        end)
    end
end)

-- ESP
local function CreateESP(obj,text,color)
    pcall(function()
        if obj:FindFirstChild("KD") then return end
        local bill = Instance.new("BillboardGui")
        bill.Name="KD" bill.Size=UDim2.new(0,115,0,34) bill.AlwaysOnTop=true bill.Adornee=obj
        local label = Instance.new("TextLabel",bill)
        label.Size=UDim2.new(1,0,1,0) label.BackgroundTransparency=1 label.Text=text
        label.TextColor3=color or Color3.fromRGB(0,255,255)
        label.TextStrokeTransparency=0.25 label.Font=Enum.Font.GothamBold label.TextSize=13
        bill.Parent=obj
    end)
end

spawn(function()
    while task.wait(2.1) do
        if getgenv().KD.Fruit.ESP then
            for _,v in pairs(workspace:GetChildren()) do
                if v:IsA("Tool") and v:FindFirstChild("Handle") and v.Name:find("Fruit") then
                    CreateESP(v.Handle,v.Name,Color3.fromRGB(0,255,160))
                    if getgenv().KD.Fruit.AutoCollect then
                        local hrp=GetHRP() if hrp then SmoothMove(v.Handle.CFrame,170) end
                    end
                end
            end
        end
    end
end)

spawn(function()
    while task.wait(2.6) do
        if getgenv().KD.ESP.Player then
            for _,plr in pairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    CreateESP(plr.Character.HumanoidRootPart,plr.Name,Color3.fromRGB(255,55,150))
                end
            end
        end
    end
end)

-- Server Hop
spawn(function()
    while task.wait(28) do
        if getgenv().KD.Misc.ServerHop then
            pcall(function() TeleportService:Teleport(game.PlaceId,LocalPlayer) end)
        end
    end
end)

-- UI
local ok, Rayfield = pcall(function() return loadstring(game:HttpGet("https://sirius.menu/rayfield"))() end)
if ok and Rayfield then
    local Window = Rayfield:CreateWindow({
        Name = "💜 Khánh Duy Hub v5 | Optimized",
        LoadingTitle = "Khánh Duy v5",
        LoadingSubtitle = "Strong AntiBan • Smooth • Quest Table",
        ConfigurationSaving = {Enabled=false}
    })

    local Tab1 = Window:CreateTab("Auto Farm",4483362458)
    Tab1:CreateToggle({Name="Bật Auto Farm Level",CurrentValue=false,Callback=function(v) getgenv().KD.AutoFarm.Enabled=v end})
    Tab1:CreateDropdown({Name="Weapon",Options={"Melee","Sword","Fruit"},CurrentOption="Melee",Callback=function(v) getgenv().KD.AutoFarm.SelectWeapon=v end})
    Tab1:CreateToggle({Name="Auto Quest",CurrentValue=true,Callback=function(v) getgenv().KD.AutoFarm.AutoQuest=v end})
    Tab1:CreateToggle({Name="Fast Attack",CurrentValue=true,Callback=function(v) getgenv().KD.AutoFarm.FastAttack=v end})
    Tab1:CreateToggle({Name="Bring Mob",CurrentValue=true,Callback=function(v) getgenv().KD.AutoFarm.BringMob=v end})
    Tab1:CreateToggle({Name="Auto Buso",CurrentValue=true,Callback=function(v) getgenv().KD.AutoFarm.AutoBuso=v end})

    local Tab2 = Window:CreateTab("Melee / Event",4483362458)
    Tab2:CreateToggle({Name="Auto Equip Melee",CurrentValue=true,Callback=function(v) getgenv().KD.Melee.AutoEquip=v end})
    Tab2:CreateToggle({Name="Auto Sea Beast",CurrentValue=false,Callback=function(v) getgenv().KD.SeaEvent.SeaBeast=v end})
    Tab2:CreateToggle({Name="Auto Volcano",CurrentValue=false,Callback=function(v) getgenv().KD.Volcano.Enabled=v end})
    Tab2:CreateToggle({Name="Auto Raid",CurrentValue=false,Callback=function(v) getgenv().KD.Raid.Auto=v end})
    Tab2:CreateDropdown({Name="Raid Chip",Options={"Flame","Ice","Quake","Light","Dark","String","Rumble","Magma","Human: Buddha"},CurrentOption="Flame",Callback=function(v) getgenv().KD.Raid.Chip=v end})

    local Tab3 = Window:CreateTab("Collect / Boss",4483362458)
    Tab3:CreateToggle({Name="Auto Chest",CurrentValue=false,Callback=function(v) getgenv().KD.Chest.Auto=v end})
    Tab3:CreateToggle({Name="Auto Berry",CurrentValue=false,Callback=function(v) getgenv().KD.Berry.Auto=v end})
    Tab3:CreateToggle({Name="Auto Boss",CurrentValue=false,Callback=function(v) getgenv().KD.Boss.Auto=v end})

    local Tab4 = Window:CreateTab("Stats / ESP",4483362458)
    Tab4:CreateToggle({Name="Auto Stats",CurrentValue=false,Callback=function(v) getgenv().KD.AutoStats.Enabled=v end})
    Tab4:CreateToggle({Name="Melee Stat",CurrentValue=true,Callback=function(v) getgenv().KD.AutoStats.Melee=v end})
    Tab4:CreateToggle({Name="Defense Stat",CurrentValue=false,Callback=function(v) getgenv().KD.AutoStats.Defense=v end})
    Tab4:CreateToggle({Name="Fruit ESP",CurrentValue=false,Callback=function(v) getgenv().KD.Fruit.ESP=v end})
    Tab4:CreateToggle({Name="Auto Collect Fruit",CurrentValue=false,Callback=function(v) getgenv().KD.Fruit.AutoCollect=v end})
    Tab4:CreateToggle({Name="Player ESP",CurrentValue=false,Callback=function(v) getgenv().KD.ESP.Player=v end})

    local Tab5 = Window:CreateTab("Misc",4483362458)
    Tab5:CreateToggle({Name="Anti AFK",CurrentValue=true,Callback=function(v) getgenv().KD.Misc.AntiAFK=v end})
    Tab5:CreateToggle({Name="Anti Ban (Strong)",CurrentValue=true,Callback=function(v) getgenv().KD.Misc.AntiBan=v end})
    Tab5:CreateToggle({Name="FPS Boost",CurrentValue=true,Callback=function(v) getgenv().KD.Misc.FPSBoost=v if v then ApplyFPS() end end})
    Tab5:CreateToggle({Name="White Screen",CurrentValue=false,Callback=function(v) getgenv().KD.Misc.WhiteScreen=v end})
    Tab5:CreateToggle({Name="Server Hop",CurrentValue=false,Callback=function(v) getgenv().KD.Misc.ServerHop=v end})
else
    print("[Khánh Duy v5] Rayfield fail")
end

print("[Khánh Duy Hub v5] Fully Optimized + Strong AntiBan loaded")
