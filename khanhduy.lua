-- Khánh Duy Hub | Neon | Delta 2.747 | Anti-Ban + FPS Boost
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local HRP = Character:WaitForChild("HumanoidRootPart")

getgenv().Banana = {
    AutoFarm = {Enabled = false, Mode = "Quest", SelectWeapon = "Melee", FastAttack = true, AutoBuso = true, BringMob = true, Distance = 28},
    AutoStats = {Enabled = false, Melee = false, Defense = false, Sword = false, Fruit = false},
    Fruit = {ESP = false, AutoCollect = false},
    Raid = {Auto = false, SelectChip = "Flame"},
    ESP = {Player = false, Fruit = false, Chest = false},
    Misc = {AntiAFK = true, WhiteScreen = false, FPSBoost = true, AntiBan = true}
}

-- ================= ANTI BAN + STABLE =================
local function SafeInvoke(remote, ...)
    if not getgenv().Banana.Misc.AntiBan then
        return remote:InvokeServer(...)
    end
    task.wait(math.random(8, 18) / 100) -- random delay nhẹ
    local ok, result = pcall(function(...)
        return remote:InvokeServer(...)
    end, ...)
    return ok and result or nil
end

-- Anti AFK mạnh
spawn(function()
    while task.wait(45 + math.random(5, 15)) do
        if getgenv().Banana.Misc.AntiAFK then
            pcall(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new())
                -- giả lập di chuyển nhẹ
                if HRP then
                    HRP.CFrame = HRP.CFrame * CFrame.new(0, 0, 0.1)
                    task.wait(0.1)
                    HRP.CFrame = HRP.CFrame * CFrame.new(0, 0, -0.1)
                end
            end)
        end
    end
end)
LocalPlayer.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new())
end)

-- ================= FPS BOOST + GIẢM ĐỒ HỌA =================
local function ApplyFPSBoost()
    if not getgenv().Banana.Misc.FPSBoost then return end
    pcall(function()
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        UserSettings():GetService("UserGameSettings").SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
        
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 9e9
        Lighting.Brightness = 0
        Lighting.ClockTime = 14
        Lighting.Ambient = Color3.fromRGB(80, 80, 80)
        
        for _, v in pairs(Lighting:GetChildren()) do
            if v:IsA("BlurEffect") or v:IsA("SunRaysEffect") or v:IsA("ColorCorrectionEffect") or v:IsA("BloomEffect") or v:IsA("DepthOfFieldEffect") then
                v.Enabled = false
            end
        end
        
        -- tắt particle + trail
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") then
                v.Enabled = false
            elseif v:IsA("Explosion") then
                v:Destroy()
            end
        end
    end)
end

spawn(function()
    while task.wait(8) do
        if getgenv().Banana.Misc.FPSBoost then
            ApplyFPSBoost()
        end
        if getgenv().Banana.Misc.WhiteScreen then
            pcall(function()
                Lighting.Brightness = 0
                Lighting.FogEnd = 0
                for _, obj in pairs(workspace:GetDescendants()) do
                    if obj:IsA("BasePart") and obj.Transparency < 1 then
                        obj.LocalTransparencyModifier = 0.85
                    end
                end
            end)
        end
    end
end)
ApplyFPSBoost()

-- ================= UTILS =================
local function GetHRP()
    Character = LocalPlayer.Character
    if not Character then return nil end
    HRP = Character:FindFirstChild("HumanoidRootPart")
    Humanoid = Character:FindFirstChild("Humanoid")
    return HRP
end

local function EquipWeapon(name)
    pcall(function()
        local tool = LocalPlayer.Backpack:FindFirstChild(name) or Character:FindFirstChild(name)
        if tool then Humanoid:EquipTool(tool) end
    end)
end

local function EnableHaki()
    if getgenv().Banana.AutoFarm.AutoBuso then
        SafeInvoke(ReplicatedStorage.Remotes.CommF_, "Buso")
    end
end

local function FastAttack()
    if not getgenv().Banana.AutoFarm.FastAttack then return end
    pcall(function()
        local VIM = game:GetService("VirtualInputManager")
        VIM:SendMouseButtonEvent(0, 0, 0, true, game, 1)
        task.wait(0.06)
        VIM:SendMouseButtonEvent(0, 0, 0, false, game, 1)
    end)
end

-- ================= AUTO FARM =================
spawn(function()
    while task.wait(0.4 + math.random(0, 8) / 100) do
        if not getgenv().Banana.AutoFarm.Enabled then continue end
        local hrp = GetHRP()
        if not hrp or not Humanoid or Humanoid.Health <= 0 then continue end
        
        EnableHaki()
        
        if getgenv().Banana.AutoFarm.SelectWeapon == "Melee" then
            for _, v in pairs(LocalPlayer.Backpack:GetChildren()) do
                if v:IsA("Tool") and (v.ToolTip == "Melee" or v.Name:find("Combat")) then
                    EquipWeapon(v.Name)
                    break
                end
            end
        end
        
        local closest, dist = nil, math.huge
        for _, v in pairs(workspace.Enemies:GetChildren()) do
            if v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
                local d = (hrp.Position - v.HumanoidRootPart.Position).Magnitude
                if d < dist and d < 380 then
                    closest = v
                    dist = d
                end
            end
        end
        
        if closest then
            pcall(function()
                if getgenv().Banana.AutoFarm.BringMob then
                    closest.HumanoidRootPart.CFrame = hrp.CFrame * CFrame.new(0, 0, -getgenv().Banana.AutoFarm.Distance)
                end
                hrp.CFrame = closest.HumanoidRootPart.CFrame * CFrame.new(0, 0, getgenv().Banana.AutoFarm.Distance)
                FastAttack()
            end)
        end
    end
end)

-- ================= AUTO STATS =================
spawn(function()
    while task.wait(4 + math.random(0, 2)) do
        if not getgenv().Banana.AutoStats.Enabled then continue end
        pcall(function()
            local s = getgenv().Banana.AutoStats
            if s.Melee then SafeInvoke(ReplicatedStorage.Remotes.CommF_, "AddPoint", "Melee", 1) end
            if s.Defense then SafeInvoke(ReplicatedStorage.Remotes.CommF_, "AddPoint", "Defense", 1) end
            if s.Sword then SafeInvoke(ReplicatedStorage.Remotes.CommF_, "AddPoint", "Sword", 1) end
            if s.Fruit then SafeInvoke(ReplicatedStorage.Remotes.CommF_, "AddPoint", "Demon Fruit", 1) end
        end)
    end
end)

-- ================= ESP =================
local function CreateESP(obj, text, color)
    pcall(function()
        if obj:FindFirstChild("KD") then return end
        local bill = Instance.new("BillboardGui")
        bill.Name = "KD"
        bill.Size = UDim2.new(0, 110, 0, 36)
        bill.AlwaysOnTop = true
        bill.Adornee = obj
        local label = Instance.new("TextLabel", bill)
        label.Size = UDim2.new(1, 0, 1, 0)
        label.BackgroundTransparency = 1
        label.Text = text
        label.TextColor3 = color or Color3.fromRGB(0, 255, 255)
        label.TextStrokeTransparency = 0.3
        label.Font = Enum.Font.GothamBold
        label.TextSize = 13
        bill.Parent = obj
    end)
end

spawn(function()
    while task.wait(2) do
        if getgenv().Banana.Fruit.ESP or getgenv().Banana.ESP.Fruit then
            for _, v in pairs(workspace:GetChildren()) do
                if v:IsA("Tool") and v:FindFirstChild("Handle") and v.Name:find("Fruit") then
                    CreateESP(v.Handle, v.Name, Color3.fromRGB(0, 255, 180))
                    if getgenv().Banana.Fruit.AutoCollect then
                        local hrp = GetHRP()
                        if hrp then hrp.CFrame = v.Handle.CFrame end
                    end
                end
            end
        end
    end
end)

spawn(function()
    while task.wait(2.5) do
        if not getgenv().Banana.ESP.Player then continue end
        for _, plr in pairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                CreateESP(plr.Character.HumanoidRootPart, plr.Name, Color3.fromRGB(255, 60, 160))
            end
        end
    end
end)

spawn(function()
    while task.wait(4) do
        if not getgenv().Banana.ESP.Chest then continue end
        for _, v in pairs(workspace:GetDescendants()) do
            if v.Name == "Chest" or v.Name:find("Chest") then
                if v:IsA("Part") or v:IsA("Model") then
                    local part = v:IsA("Model") and v.PrimaryPart or v
                    if part then CreateESP(part, "Chest", Color3.fromRGB(255, 220, 0)) end
                end
            end
        end
    end
end)

-- ================= AUTO RAID =================
spawn(function()
    while task.wait(6 + math.random(0, 3)) do
        if not getgenv().Banana.Raid.Auto then continue end
        SafeInvoke(ReplicatedStorage.Remotes.CommF_, "RaidsNpc", "Set", getgenv().Banana.Raid.SelectChip)
        task.wait(0.4)
        SafeInvoke(ReplicatedStorage.Remotes.CommF_, "RaidsNpc", "Start")
    end
end)

-- ================= UI NEON =================
local success, Rayfield = pcall(function()
    return loadstring(game:HttpGet("https://sirius.menu/rayfield"))()
end)

if success and Rayfield then
    local Window = Rayfield:CreateWindow({
        Name = "💜 Khánh Duy Hub | Neon",
        LoadingTitle = "Khánh Duy",
        LoadingSubtitle = "Anti-Ban • FPS Boost • Delta 2.747",
        ConfigurationSaving = {Enabled = false},
        KeySystem = false
    })

    local TabFarm = Window:CreateTab("Auto Farm", 4483362458)
    TabFarm:CreateToggle({Name = "Bật Auto Farm", CurrentValue = false, Callback = function(v) getgenv().Banana.AutoFarm.Enabled = v end})
    TabFarm:CreateDropdown({Name = "Mode", Options = {"Quest","Nearest","Boss"}, CurrentOption = "Quest", Callback = function(v) getgenv().Banana.AutoFarm.Mode = v end})
    TabFarm:CreateDropdown({Name = "Weapon", Options = {"Melee","Sword","Fruit"}, CurrentOption = "Melee", Callback = function(v) getgenv().Banana.AutoFarm.SelectWeapon = v end})
    TabFarm:CreateToggle({Name = "Fast Attack", CurrentValue = true, Callback = function(v) getgenv().Banana.AutoFarm.FastAttack = v end})
    TabFarm:CreateToggle({Name = "Bring Mob", CurrentValue = true, Callback = function(v) getgenv().Banana.AutoFarm.BringMob = v end})
    TabFarm:CreateToggle({Name = "Auto Buso", CurrentValue = true, Callback = function(v) getgenv().Banana.AutoFarm.AutoBuso = v end})

    local TabStats = Window:CreateTab("Stats", 4483362458)
    TabStats:CreateToggle({Name = "Auto Stats", CurrentValue = false, Callback = function(v) getgenv().Banana.AutoStats.Enabled = v end})
    TabStats:CreateToggle({Name = "Melee", CurrentValue = false, Callback = function(v) getgenv().Banana.AutoStats.Melee = v end})
    TabStats:CreateToggle({Name = "Defense", CurrentValue = false, Callback = function(v) getgenv().Banana.AutoStats.Defense = v end})
    TabStats:CreateToggle({Name = "Sword", CurrentValue = false, Callback = function(v) getgenv().Banana.AutoStats.Sword = v end})
    TabStats:CreateToggle({Name = "Fruit", CurrentValue = false, Callback = function(v) getgenv().Banana.AutoStats.Fruit = v end})

    local TabESP = Window:CreateTab("ESP", 4483362458)
    TabESP:CreateToggle({Name = "Player ESP", CurrentValue = false, Callback = function(v) getgenv().Banana.ESP.Player = v end})
    TabESP:CreateToggle({Name = "Fruit ESP", CurrentValue = false, Callback = function(v) getgenv().Banana.Fruit.ESP = v getgenv().Banana.ESP.Fruit = v end})
    TabESP:CreateToggle({Name = "Chest ESP", CurrentValue = false, Callback = function(v) getgenv().Banana.ESP.Chest = v end})
    TabESP:CreateToggle({Name = "Auto Collect Fruit", CurrentValue = false, Callback = function(v) getgenv().Banana.Fruit.AutoCollect = v end})

    local TabRaid = Window:CreateTab("Raid", 4483362458)
    TabRaid:CreateToggle({Name = "Auto Raid", CurrentValue = false, Callback = function(v) getgenv().Banana.Raid.Auto = v end})
    TabRaid:CreateDropdown({Name = "Chip", Options = {"Flame","Ice","Quake","Light","Dark","String","Rumble","Magma","Human: Buddha"}, CurrentOption = "Flame", Callback = function(v) getgenv().Banana.Raid.SelectChip = v end})

    local TabMisc = Window:CreateTab("Misc / AntiBan", 4483362458)
    TabMisc:CreateToggle({Name = "Anti AFK", CurrentValue = true, Callback = function(v) getgenv().Banana.Misc.AntiAFK = v end})
    TabMisc:CreateToggle({Name = "Anti Ban (random delay)", CurrentValue = true, Callback = function(v) getgenv().Banana.Misc.AntiBan = v end})
    TabMisc:CreateToggle({Name = "FPS Boost (giảm đồ họa)", CurrentValue = true, Callback = function(v) getgenv().Banana.Misc.FPSBoost = v if v then ApplyFPSBoost() end end})
    TabMisc:CreateToggle({Name = "White Screen (siêu nhẹ)", CurrentValue = false, Callback = function(v) getgenv().Banana.Misc.WhiteScreen = v end})
else
    print("[Khánh Duy] Rayfield load fail")
end

print("[Khánh Duy Hub] Neon + AntiBan + FPS Boost loaded")
