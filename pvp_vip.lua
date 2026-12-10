-- PHẦN 1: INTRO POPUP 7 MÀU GIỮA MÀN HÌNH

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local playerGui = LocalPlayer:WaitForChild("PlayerGui")

local BANNER_TEXT = "ｔｉｋｔｏｋ:ｈｙｄｒａｄａｔ"
local POP_IN_TIME = 0.35    -- Thời gian phóng to vừa đủ
local HOLD_TIME = 2.0       -- Thời gian giữ trên màn hình (giây)
local POP_OUT_TIME = 0.3    -- Thời gian thu nhỏ để biến mất
local RAINBOW_SPEED = 0.65  -- Tốc độ dải 7 màu chạy từ trái sang phải

local function createRainbowSequence(shift: number): ColorSequence
	local colors = {
		Color3.fromRGB(255, 45, 45),   -- Đỏ
		Color3.fromRGB(255, 145, 30),  -- Cam
		Color3.fromRGB(255, 235, 45),  -- Vàng
		Color3.fromRGB(55, 235, 95),   -- Lục
		Color3.fromRGB(45, 220, 255),  -- Lam
		Color3.fromRGB(85, 105, 255),  -- Chàm
		Color3.fromRGB(205, 70, 255),  -- Tím
	}

	local keypoints = {}
	local steps = 14
	for i = 0, steps do
		local t = i / steps
		local huePos = (t - shift) % 1
		local scaled = huePos * #colors
		local idx1 = math.floor(scaled) % #colors + 1
		local idx2 = idx1 % #colors + 1
		local alpha = scaled - math.floor(scaled)

		local c = colors[idx1]:Lerp(colors[idx2], alpha)
		table.insert(keypoints, ColorSequenceKeypoint.new(t, c))
	end

	return ColorSequence.new(keypoints)
end

local function playIntroBanner()
	local existing = playerGui:FindFirstChild("HydradatPopupGui")
	if existing then
		existing:Destroy()
	end

	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "HydradatPopupGui"
	screenGui.ResetOnSpawn = false
	screenGui.IgnoreGuiInset = true
	screenGui.DisplayOrder = 999999
	screenGui.Parent = playerGui

	local label = Instance.new("TextLabel")
	label.Name = "BannerLabel"
	label.Text = BANNER_TEXT
	label.Size = UDim2.fromScale(0.65, 0.13)
	label.Position = UDim2.fromScale(0.5, 0.5)
	label.AnchorPoint = Vector2.new(0.5, 0.5)
	label.BackgroundTransparency = 1
	label.TextColor3 = Color3.fromRGB(255, 255, 255)
	label.TextScaled = true
	label.Font = Enum.Font.GothamBold
	label.Parent = screenGui

	local gradient = Instance.new("UIGradient")
	gradient.Color = createRainbowSequence(0)
	gradient.Parent = label

	local stroke = Instance.new("UIStroke")
	stroke.Thickness = 2
	stroke.Color = Color3.fromRGB(0, 0, 0)
	stroke.Transparency = 0.2
	stroke.Parent = label

	local uiScale = Instance.new("UIScale")
	uiScale.Scale = 0
	uiScale.Parent = label

	local shift = 0
	local rainbowConn = RunService.RenderStepped:Connect(function(dt: number)
		shift = (shift + dt * RAINBOW_SPEED) % 1
		gradient.Color = createRainbowSequence(shift)
	end)

	-- 1. Nhỏ -> to lên tầm vừa đủ
	local tweenIn = TweenService:Create(
		uiScale,
		TweenInfo.new(POP_IN_TIME, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
		{ Scale = 1 }
	)
	tweenIn:Play()
	tweenIn.Completed:Wait()

	-- 2. Giữ hiển thị 2 giây
	task.wait(HOLD_TIME)

	-- 3. Thu nhỏ về 0 rồi mất luôn
	local tweenOut = TweenService:Create(
		uiScale,
		TweenInfo.new(POP_OUT_TIME, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
		{ Scale = 0 }
	)
	tweenOut:Play()
	tweenOut.Completed:Wait()

	rainbowConn:Disconnect()
	screenGui:Destroy()
end

playIntroBanner()
-- PHẦN 2: CORE LOADER, RAYFIELD UI & HÀM HỖ TRỢ

local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Camera = workspace.CurrentCamera

-- Core loader
task.spawn(function()
    pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/scriptpastebin/Blox-Fruits/refs/heads/main/core.luau"))()
    end)
end)

-- Rayfield UI loader (kèm link dự phòng)
local okRayfield, Rayfield = pcall(function()
    return loadstring(game:HttpGet("https://sirius.menu/rayfield"))()
end)
if not okRayfield or type(Rayfield) ~= "table" then
    okRayfield, Rayfield = pcall(function()
        return loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Rayfield/main/source"))()
    end)
end
if not okRayfield or type(Rayfield) ~= "table" then
    warn("[Hydradat] Không tải được Rayfield UI!")
    return
end

-- State dùng chung
local targetName = nil
local isFlying = false
local flyConn = nil
local noclipConn = nil

local aimEnabled = false
local aimConn = nil

local espEnabled = false
local espConn = nil
local beamObj, att0, att1, espGui, espLabel = nil, nil, nil, nil, nil

local hitboxEnabled = false
local hitboxConn = nil
local originalSizes = {}

-- Walk on water
_G.WalkWater_Part = true
task.spawn(function()
    while task.wait(1) do
        pcall(function()
            if _G.WalkWater_Part then
                local mapFolder = workspace:FindFirstChild("Map")
                local waterPlane = mapFolder and mapFolder:FindFirstChild("WaterBase-Plane")
                if waterPlane then
                    waterPlane.Size = Vector3.new(1000, 112, 1000)
                end
            end
        end)
    end
end)

-- Helper functions
local function getPlayerList()
    local list = {}
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            table.insert(list, plr.Name)
        end
    end
    if #list == 0 then
        table.insert(list, "Không có người chơi khác")
    end
    return list
end

local function getTarget()
    if not targetName or targetName == "" or targetName == "Không có người chơi khác" then
        return nil, nil
    end
    local plr = Players:FindFirstChild(targetName)
    local char = plr and plr.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChild("Humanoid")
    if plr and hrp and hum and hum.Health > 0 then
        return plr, hrp
    end
    return nil, nil
end

local function stopAim()
    aimEnabled = false
    if aimConn then
        aimConn:Disconnect()
        aimConn = nil
    end
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChild("Humanoid")
    if hum then
        hum.AutoRotate = true
    end
end

local function stopFollowFly()
    isFlying = false
    if flyConn then
        flyConn:Disconnect()
        flyConn = nil
    end
    if noclipConn then
        noclipConn:Disconnect()
        noclipConn = nil
    end
    local char = LocalPlayer.Character
    if char then
        local hum = char:FindFirstChild("Humanoid")
        if hum then
            hum.PlatformStand = false
            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hrp then
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.AssemblyAngularVelocity = Vector3.zero
            hrp.Velocity = Vector3.zero
            local att = hrp:FindFirstChild("HydradatFlyAttachment")
            local lv = hrp:FindFirstChild("HydradatFlyVelocity")
            if att then att:Destroy() end
            if lv then lv:Destroy() end
        end
    end
end

local function clearBeamESP()
    if espConn then
        espConn:Disconnect()
        espConn = nil
    end
    if beamObj then beamObj:Destroy() beamObj = nil end
    if att0 then att0:Destroy() att0 = nil end
    if att1 then att1:Destroy() att1 = nil end
    if espGui then espGui:Destroy() espGui = nil end
    espLabel = nil
end

local function resetHitbox()
    if hitboxConn then
        hitboxConn:Disconnect()
        hitboxConn = nil
    end
    for plr, oldSize in pairs(originalSizes) do
        local hrp = plr and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            hrp.Size = oldSize
            hrp.Transparency = 1
            hrp.CanCollide = false
        end
    end
    table.clear(originalSizes)
end

-- Create Window
local Window = Rayfield:CreateWindow({
    Name = "tiktok: hydradat",
    Icon = 0,
    LoadingTitle = "tiktok: hydradat",
    LoadingSubtitle = "Đang tạo menu...",
    Theme = "Default",
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "HydradatConfig",
        FileName = "HydradatHub"
    },
    KeySystem = false
})

Rayfield:Notify({
    Title = "tiktok: hydradat",
    Content = "Đã tạo menu thành công!",
    Duration = 5,
    Image = 4483362458
})
-- PHẦN 3: CÁC TAB CHỨC NĂNG (MAIN, LẤY ITEM, PVP, ĐẢO BÍ ẨN, FIX LAG)

local Lighting = game:GetService("Lighting")

-- ==========================================
-- TAB 1: MAIN
-- ==========================================
local MainTab = Window:CreateTab("Main", 4483362458)

MainTab:CreateSection("Chọn vũ khí cày")
MainTab:CreateDropdown({
    Name = "Chọn vũ khí",
    Options = {"Melee", "Sword", "Blox Fruit", "Gun"},
    CurrentOption = {"Melee"},
    MultipleOptions = false,
    Flag = "DropdownChooseWP",
    Callback = function(selected)
        _G.ChooseWP = selected[1]
    end
})

MainTab:CreateSection("Cài đặt Auto Farm")
MainTab:CreateToggle({
    Name = "Farm lv",
    CurrentValue = false,
    Flag = "ToggleAutoFarmLevel",
    Callback = function(val)
        _G.Level = val
    end
})
MainTab:CreateToggle({
    Name = "Đánh quái ở gần",
    CurrentValue = false,
    Flag = "ToggleAutoFarmNear",
    Callback = function(val)
        _G.AutoFarmNear = val
    end
})

MainTab:CreateSection("Cài đặt Cày Xương")
MainTab:CreateToggle({
    Name = "Fram xương",
    CurrentValue = false,
    Flag = "ToggleAutoFarmBone",
    Callback = function(val)
        _G.AutoFarm_Bone = val
    end
})
MainTab:CreateToggle({
    Name = "Random xương",
    CurrentValue = false,
    Flag = "ToggleAutoRandomBone",
    Callback = function(val)
        _G.Auto_Random_Bone = val
    end
})

MainTab:CreateSection("Đánh kata")
MainTab:CreateToggle({
    Name = "Fram quái triệu hồi kata",
    CurrentValue = false,
    Flag = "ToggleAutoKata",
    Callback = function(val)
        _G.AutoSpawnCP = val
        _G.Auto_Cake_Prince = val
    end
})

MainTab:CreateSection("Đánh rip_indra")
MainTab:CreateToggle({
    Name = "Đánh rip_indra",
    CurrentValue = false,
    Flag = "ToggleAutoRipIndra",
    Callback = function(val)
        _G.AutoRipIngay = val
    end
})

MainTab:CreateSection("Elite")
local EliteStatusParagraph = MainTab:CreateParagraph({
    Title = "Elite Spawn",
    Content = "Status: ❌"
})

task.spawn(function()
    local lastStatus = ""
    while task.wait(0.5) do
        pcall(function()
            local enemies = workspace:FindFirstChild("Enemies")
            local hasElite = (
                ReplicatedStorage:FindFirstChild("Diablo")
                or ReplicatedStorage:FindFirstChild("Deandre")
                or ReplicatedStorage:FindFirstChild("Urban")
                or (enemies and (
                    enemies:FindFirstChild("Diablo")
                    or enemies:FindFirstChild("Deandre")
                    or enemies:FindFirstChild("Urban")
                ))
            ) and true or false

            local icon = hasElite and "✅" or "❌"
            if icon ~= lastStatus then
                EliteStatusParagraph:Set({
                    Title = "Elite Spawn",
                    Content = "Status: " .. icon
                })
                lastStatus = icon
            end
        end)
    end
end)

MainTab:CreateToggle({
    Name = "Đánh Elite",
    CurrentValue = false,
    Flag = "ToggleFarmEliteHunt",
    Callback = function(val)
        _G.FarmEliteHunt = val
    end
})

MainTab:CreateLabel(" ")
MainTab:CreateSection("Nhặt rương")
MainTab:CreateToggle({
    Name = "Nhặt rương bình thường",
    CurrentValue = false,
    Flag = "ToggleAutoFarmChest",
    Callback = function(val)
        _G.AutoFarmChest = val
    end
})

-- ==========================================
-- TAB 2: LẤY ITEM
-- ==========================================
local ItemTab = Window:CreateTab("Lấy Item", 4483362458)
ItemTab:CreateLabel(" ")
ItemTab:CreateSection("Lấy sang đao⚔️")

ItemTab:CreateToggle({
    Name = "Tự lấy Tushita",
    CurrentValue = false,
    Flag = "ToggleZenAutoTushita",
    Callback = function(val)
        _G.ZenAutoTushita = val
    end
})
ItemTab:CreateToggle({
    Name = "Tự lấy Yama",
    CurrentValue = false,
    Flag = "ToggleZenAutoYama",
    Callback = function(val)
        _G.ZenAutoYama = val
    end
})
ItemTab:CreateToggle({
    Name = "Nhiệm vụ Yama",
    CurrentValue = false,
    Flag = "ToggleZenCDKYM",
    Callback = function(val)
        _G.ZenCDK_YM = val
    end
})
ItemTab:CreateToggle({
    Name = "Nhiệm vụ Tushita",
    CurrentValue = false,
    Flag = "ToggleZenCDKTS",
    Callback = function(val)
        _G.ZenCDK_TS = val
    end
})
ItemTab:CreateToggle({
    Name = "Nhiệm vụ cuối cùng (CDK)",
    CurrentValue = false,
    Flag = "ToggleZenCDK",
    Callback = function(val)
        _G.ZenCDK = val
    end
})

-- ==========================================
-- TAB 3: PVP
-- ==========================================
local PvPTab = Window:CreateTab("PvP⚔️", 4483362458)
PvPTab:CreateSection("Chọn người chơi (Dùng chung cho Aim, ESP, Hitbox & Bay)")

local TargetDropdown = PvPTab:CreateDropdown({
    Name = "Chọn người chơi mục tiêu",
    Options = getPlayerList(),
    CurrentOption = {""},
    MultipleOptions = false,
    Flag = "GlobalTargetDropdown",
    Callback = function(selected)
        targetName = selected[1]
        if hitboxEnabled then
            resetHitbox()
        end
    end
})

PvPTab:CreateButton({
    Name = "Làm mới danh sách người chơi",
    Callback = function()
        TargetDropdown:Refresh(getPlayerList())
        Rayfield:Notify({
            Title = "tiktok: hydradat",
            Content = "Đã cập nhật danh sách người chơi!",
            Duration = 2
        })
    end
})

Players.PlayerAdded:Connect(function()
    TargetDropdown:Refresh(getPlayerList())
end)
Players.PlayerRemoving:Connect(function()
    task.wait(0.1)
    TargetDropdown:Refresh(getPlayerList())
end)

PvPTab:CreateSection("Aim Chiêu, ESP & Hitbox")
PvPTab:CreateToggle({
    Name = "Bật Aim Chiêu (Khoá thẳng mục tiêu không lệch)",
    CurrentValue = false,
    Flag = "ToggleAimSkill",
    Callback = function(enabled)
        if enabled then
            aimEnabled = true
            aimConn = RunService.RenderStepped:Connect(function()
                local _, targetHRP = getTarget()
                local char = LocalPlayer.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                local hum = char and char:FindFirstChild("Humanoid")
                if targetHRP and hrp and hum then
                    hum.AutoRotate = false
                    local flatLook = Vector3.new(targetHRP.Position.X, hrp.Position.Y, targetHRP.Position.Z)
                    if (flatLook - hrp.Position).Magnitude > 0.1 then
                        hrp.CFrame = CFrame.lookAt(hrp.Position, flatLook)
                    end
                    Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, targetHRP.Position)
                end
            end)
        else
            stopAim()
        end
    end
})

PvPTab:CreateToggle({
    Name = "Bật ESP Tia (Kèm % Màu và Khoảng cách)",
    CurrentValue = false,
    Flag = "ToggleBeamESP",
    Callback = function(enabled)
        espEnabled = enabled
        if espEnabled then
            att0 = Instance.new("Attachment")
            att1 = Instance.new("Attachment")

            beamObj = Instance.new("Beam")
            beamObj.Attachment0 = att0
            beamObj.Attachment1 = att1
            beamObj.Color = ColorSequence.new(Color3.fromRGB(0, 255, 0))
            beamObj.FaceCamera = true
            beamObj.Width0 = 0.8
            beamObj.Width1 = 0.8

            espGui = Instance.new("BillboardGui")
            espGui.Name = "HydradatEspInfo"
            espGui.Size = UDim2.new(0, 200, 0, 50)
            espGui.StudsOffset = Vector3.new(0, 3, 0)
            espGui.AlwaysOnTop = true

            espLabel = Instance.new("TextLabel", espGui)
            espLabel.Size = UDim2.new(1, 0, 1, 0)
            espLabel.BackgroundTransparency = 1
            espLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
            espLabel.TextStrokeTransparency = 0
            espLabel.TextSize = 14
            espLabel.Font = Enum.Font.SourceSansBold

            espConn = RunService.RenderStepped:Connect(function()
                if not espEnabled then
                    clearBeamESP()
                    return
                end
                local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                local targetPlr, targetHRP = getTarget()
                if myHRP and targetPlr and targetHRP then
                    att0.Parent = myHRP
                    att1.Parent = targetHRP
                    beamObj.Parent = myHRP
                    beamObj.Enabled = true
                    espGui.Parent = targetHRP

                    local targetHum = targetPlr.Character and targetPlr.Character:FindFirstChild("Humanoid")
                    if targetHum and targetHum.MaxHealth > 0 then
                        local hpPercent = math.clamp(math.floor((targetHum.Health / targetHum.MaxHealth) * 100), 0, 100)
                        local dist = math.floor((myHRP.Position - targetHRP.Position).Magnitude)
                        espLabel.Text = string.format("%s\nHP: %d%% | Cách: %dm", targetPlr.Name, hpPercent, dist)
                    end
                else
                    if beamObj then beamObj.Enabled = false end
                    if espGui then espGui.Parent = nil end
                end
            end)
        else
            clearBeamESP()
        end
    end
})

PvPTab:CreateToggle({
    Name = "Tăng Hitbox mục tiêu to gấp 3 (Xanh mát)",
    CurrentValue = false,
    Flag = "ToggleExpandHitbox",
    Callback = function(enabled)
        hitboxEnabled = enabled
        if hitboxEnabled then
            hitboxConn = RunService.RenderStepped:Connect(function()
                local targetPlr, targetHRP = getTarget()
                if targetPlr and targetHRP then
                    if not originalSizes[targetPlr] then
                        originalSizes[targetPlr] = targetHRP.Size
                    end
                    targetHRP.Size = Vector3.new(10, 10, 10)
                    targetHRP.Color = Color3.fromRGB(0, 150, 255)
                    targetHRP.Transparency = 0.5
                    targetHRP.Material = Enum.Material.Neon
                    targetHRP.CanCollide = false
                end
            end)
        else
            resetHitbox()
        end
    end
})

PvPTab:CreateSection("Bay theo người chơi (Tốc độ: 179)")
PvPTab:CreateToggle({
    Name = "Bật bay theo người chơi",
    CurrentValue = false,
    Flag = "ToggleRainbowSurf",
    Callback = function(enabled)
        if enabled then
            local targetPlr = getTarget()
            if not targetPlr then
                Rayfield:Notify({
                    Title = "tiktok: hydradat",
                    Content = "Vui lòng chọn người chơi mục tiêu trên trước!",
                    Duration = 3
                })
                return
            end

            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChild("Humanoid")
            if not hrp or not hum then
                return
            end

            isFlying = true
            local att = Instance.new("Attachment")
            att.Name = "HydradatFlyAttachment"
            att.Parent = hrp

            local lv = Instance.new("LinearVelocity")
            lv.Name = "HydradatFlyVelocity"
            lv.Attachment0 = att
            lv.MaxForce = math.huge
            lv.VectorVelocity = Vector3.zero
            lv.RelativeTo = Enum.ActuatorRelativeTo.World
            lv.Parent = hrp

            noclipConn = RunService.Stepped:Connect(function()
                local curChar = LocalPlayer.Character
                if curChar then
                    for _, part in ipairs(curChar:GetDescendants()) do
                        if part:IsA("BasePart") then
                            part.CanCollide = false
                        end
                    end
                end
            end)

            flyConn = RunService.RenderStepped:Connect(function()
                if not isFlying then
                    return
                end
                local _, targetHRP = getTarget()
                char = LocalPlayer.Character
                hrp = char and char:FindFirstChild("HumanoidRootPart")
                hum = char and char:FindFirstChild("Humanoid")
                if not targetHRP or not hrp or not hum or not lv.Parent then
                    stopFollowFly()
                    return
                end

                hum.PlatformStand = true
                local goalPos = targetHRP.Position + Vector3.new(0, 3, 0)
                local delta = goalPos - hrp.Position
                local dist = delta.Magnitude

                if dist > 4 then
                    lv.VectorVelocity = delta.Unit * 179
                else
                    local hoverPos = goalPos - (targetHRP.CFrame.LookVector * 3)
                    lv.VectorVelocity = Vector3.zero
                    hrp.CFrame = CFrame.lookAt(hoverPos, Vector3.new(goalPos.X, hoverPos.Y, goalPos.Z))
                end

                if dist > 1 then
                    hrp.CFrame = CFrame.lookAt(hrp.Position, Vector3.new(goalPos.X, hrp.Position.Y, goalPos.Z))
                end
            end)
        else
            stopFollowFly()
        end
    end
})

-- ==========================================
-- TAB 4: ĐẢO BÍ ẨN
-- ==========================================
local MirageTab = Window:CreateTab("Đảo Bí Ẩn 🏝️", 4483362458)
MirageTab:CreateSection("Trạng thái quét Đảo Bí Ẩn (Mirage Island)")

local MirageParagraph = MirageTab:CreateParagraph({
    Title = "Quét Mirage Island",
    Content = "Mirage Island : False ❌"
})

task.spawn(function()
    local lastMirage = ""
    while task.wait(0.2) do
        pcall(function()
            local mapFolder = workspace:FindFirstChild("Map")
            local worldOrigin = workspace:FindFirstChild("_WorldOrigin")
            local locations = worldOrigin and worldOrigin:FindFirstChild("Locations")
            local found = (mapFolder and mapFolder:FindFirstChild("MysticIsland"))
                or (locations and locations:FindFirstChild("Mirage Island"))

            local text = found and "Mirage Island : True ✅" or "Mirage Island : False ❌"
            if text ~= lastMirage then
                MirageParagraph:Set({
                    Title = "Quét Mirage Island",
                    Content = text
                })
                lastMirage = text
            end
        end)
    end
end)

MirageTab:CreateSection("Tính năng di chuyển Đảo Bí Ẩn")
MirageTab:CreateToggle({
    Name = "Bay đến đảo",
    CurrentValue = false,
    Flag = "ToggleFindMirage",
    Callback = function(val)
        _G.ZenSea_FindMirage = val
    end
})
MirageTab:CreateToggle({
    Name = "Bay lên trên cao nhất",
    CurrentValue = false,
    Flag = "ToggleHighestMirage",
    Callback = function(val)
        _G.HighestMirage = val
    end
})
MirageTab:CreateToggle({
    Name = "Nhìn trăng",
    CurrentValue = false,
    Flag = "ToggleLookMoon",
    Callback = function(val)
        _G.LookM = val
    end
})

-- ==========================================
-- TAB 5: FIX LAG
-- ==========================================
local FixLagTab = Window:CreateTab("Fix Lag", 4483362458)
FixLagTab:CreateSection("Tùy chọn tiêu diệt hiệu ứng")

FixLagTab:CreateButton({
    Name = "Fix Lag Nhẹ (Xóa hiệu ứng game)",
    Callback = function()
        pcall(function()
            Lighting.GlobalShadows = false
            Lighting.FogEnd = 999999
        end)
        for _, obj in ipairs(workspace:GetDescendants()) do
            pcall(function()
                if obj:IsA("ParticleEmitter")
                    or obj:IsA("Trail")
                    or obj:IsA("Fire")
                    or obj:IsA("Smoke")
                    or obj:IsA("Sparkles")
                then
                    obj.Enabled = false
                end
            end)
        end
        Rayfield:Notify({
            Title = "tiktok: hydradat",
            Content = "Đã bật Fix Lag Nhẹ!",
            Duration = 3
        })
    end
})

FixLagTab:CreateButton({
    Name = "Fix Lag Bình Thường (Giảm hiệu ứng)",
    Callback = function()
        pcall(function()
            Lighting.GlobalShadows = false
            Lighting.Brightness = 2
            Lighting.FogEnd = 999999
            local terrain = workspace:FindFirstChildOfClass("Terrain")
            if terrain then
                terrain.WaterWaveSize = 0
                terrain.WaterReflectance = 0
            end
        end)
        for _, obj in ipairs(workspace:GetDescendants()) do
            pcall(function()
                if obj:IsA("BasePart") then
                    obj.Material = Enum.Material.SmoothPlastic
                    obj.Reflectance = 0
                elseif obj:IsA("ParticleEmitter")
                    or obj:IsA("Trail")
                    or obj:IsA("Fire")
                    or obj:IsA("Smoke")
                    or obj:IsA("Sparkles")
                    or obj:IsA("Explosion")
                then
                    obj:Destroy()
                end
            end)
        end
        Rayfield:Notify({
            Title = "tiktok: hydradat",
            Content = "Đã bật Fix Lag Bình Thường!",
            Duration = 3
        })
    end
})

FixLagTab:CreateButton({
    Name = "Fix Lag Mạnh (Giảm hiệu ứng + Xóa màu game)",
    Callback = function()
        pcall(function()
            Lighting.GlobalShadows = false
            Lighting.Brightness = 1
            Lighting.FogEnd = 999999
            local terrain = workspace:FindFirstChildOfClass("Terrain")
            if terrain then
                terrain.WaterWaveSize = 0
                terrain.WaterReflectance = 0
            end
            local cc = Lighting:FindFirstChild("HydradatFixLagColor")
            if not cc then
                cc = Instance.new("ColorCorrectionEffect")
                cc.Name = "HydradatFixLagColor"
                cc.Saturation = -1
                cc.Parent = Lighting
            end
        end)
        for _, obj in ipairs(workspace:GetDescendants()) do
            pcall(function()
                if obj:IsA("BasePart") then
                    obj.Material = Enum.Material.SmoothPlastic
                    obj.Reflectance = 0
                    obj.CastShadow = false
                    obj.Color = Color3.fromRGB(160, 160, 160)
                elseif obj:IsA("Decal") or obj:IsA("Texture") then
                    obj.Transparency = 1
                elseif obj:IsA("ParticleEmitter")
                    or obj:IsA("Trail")
                    or obj:IsA("Fire")
                    or obj:IsA("Smoke")
                    or obj:IsA("Sparkles")
                    or obj:IsA("Explosion")
                    or obj:IsA("PointLight")
                    or obj:IsA("SurfaceLight")
                then
                    obj:Destroy()
                end
            end)
        end
        Rayfield:Notify({
            Title = "tiktok: hydradat",
            Content = "Đã bật Fix Lag Mạnh (Giảm hiệu ứng + Xóa màu)!",
            Duration = 3
        })
    end
})
