task.spawn(function()
    pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/scriptpastebin/Blox-Fruits/refs/heads/main/core.luau"))()
    end)
end)

local okRayfield, pj = pcall(function()
    return loadstring(game:HttpGet("https://sirius.menu/rayfield"))()
end)
if not okRayfield or type(pj) ~= "table" then
    okRayfield, pj = pcall(function()
        return loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Rayfield/main/source"))()
    end)
end
if not okRayfield or type(pj) ~= "table" then
    warn("Không tải được thư viện Rayfield!")
    return
end

local sd = game:GetService("Players")
local Ng = game:GetService("RunService")
local Xi = game:GetService("Lighting")
local Ug = sd.LocalPlayer
local ce = workspace.CurrentCamera
local hd = nil
local Pg = false
local Mg = nil
local Eg = nil
local Ad = false
local Bd = nil
local Le = false
local Je = nil
local vf = nil
local Ye = nil
local af = nil
local xf = nil
local Ef = false
local Ff = nil
local Of = {}

_G.WalkWater_Part = true
task.spawn(function()
    while task.wait(1) do
        pcall(function()
            if _G.WalkWater_Part then
                local y = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("WaterBase-Plane")
                if y then
                    y.Size = Vector3.new(1000, 112, 1000)
                end
            end
        end)
    end
end)

local function ud()
    local I = {}
    for _, F in ipairs(sd:GetPlayers()) do
        if F ~= Ug then
            table.insert(I, F.Name)
        end
    end
    if #I == 0 then
        table.insert(I, "Không có người chơi khác")
    end
    return I
end

local function Sg()
    if not hd or hd == "" or hd == "Không có người chơi khác" then
        return nil, nil
    end
    local Y = sd:FindFirstChild(hd)
    if Y and Y.Character and Y.Character:FindFirstChild("HumanoidRootPart") then
        local W = Y.Character:FindFirstChild("Humanoid")
        if W and W.Health > 0 then
            return Y, Y.Character.HumanoidRootPart
        end
    end
    return nil, nil
end

local function ee()
    Ad = false
    if Bd then
        Bd:Disconnect()
        Bd = nil
    end
    local ia = Ug.Character
    local ka = ia and ia:FindFirstChild("Humanoid")
    if ka then
        ka.AutoRotate = true
    end
end

local function Kh()
    Pg = false
    if Mg then
        Mg:Disconnect()
        Mg = nil
    end
    if Eg then
        Eg:Disconnect()
        Eg = nil
    end
    local Ca = Ug.Character
    if Ca then
        local Aa = Ca:FindFirstChild("Humanoid")
        if Aa then
            Aa.PlatformStand = false
            Aa:ChangeState(Enum.HumanoidStateType.GettingUp)
        end
        local Ka = Ca:FindFirstChild("HumanoidRootPart")
        if Ka then
            Ka.AssemblyLinearVelocity = Vector3.zero
            Ka.AssemblyAngularVelocity = Vector3.zero
            Ka.Velocity = Vector3.zero
            local Ma = Ka:FindFirstChild("HydradatFlyAttachment")
            local Oa = Ka:FindFirstChild("HydradatFlyVelocity")
            if Ma then
                Ma:Destroy()
            end
            if Oa then
                Oa:Destroy()
            end
        end
    end
end

local function yf()
    if Je then
        Je:Disconnect()
        Je = nil
    end
    if vf then
        vf:Destroy()
        vf = nil
    end
    if Ye then
        Ye:Destroy()
        Ye = nil
    end
    if af then
        af:Destroy()
        af = nil
    end
    if xf then
        xf:Destroy()
        xf = nil
    end
end

local function Wf()
    if Ff then
        Ff:Disconnect()
        Ff = nil
    end
    for _, ub in ipairs(sd:GetPlayers()) do
        if ub ~= Ug and ub.Character then
            local wb = ub.Character:FindFirstChild("HumanoidRootPart")
            if wb and Of[ub] then
                wb.Size = Of[ub]
                wb.Transparency = 1
                wb.CanCollide = false
            end
        end
    end
    Of = {}
end

local di = pj:CreateWindow({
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

pj:Notify({
    Title = "tiktok: hydradat",
    Content = "Đã tạo menu thành công!",
    Duration = 5,
    Image = 4483362458
})

local Bc = di:CreateTab("Main", 4483362458)
Bc:CreateSection("Chọn vũ khí cày")
Bc:CreateDropdown({
    Name = "Chọn vũ khí",
    Options = {"Melee", "Sword", "Blox Fruit", "Gun"},
    CurrentOption = {"Melee"},
    MultipleOptions = false,
    Flag = "DropdownChooseWP",
    Callback = function(Gb)
        _G.ChooseWP = Gb[1]
    end
})

Bc:CreateSection("Cài đặt Auto Farm")
Bc:CreateToggle({
    Name = "Farm lv",
    CurrentValue = false,
    Flag = "ToggleAutoFarmLevel",
    Callback = function(Kb)
        _G.Level = Kb
    end
})
Bc:CreateToggle({
    Name = "Đánh quái ở gần",
    CurrentValue = false,
    Flag = "ToggleAutoFarmNear",
    Callback = function(Nb)
        _G.AutoFarmNear = Nb
    end
})

Bc:CreateSection("Cài đặt Cày Xương")
Bc:CreateToggle({
    Name = "Fram xương",
    CurrentValue = false,
    Flag = "ToggleAutoFarmBone",
    Callback = function(Rb)
        _G.AutoFarm_Bone = Rb
    end
})
Bc:CreateToggle({
    Name = "Random xương",
    CurrentValue = false,
    Flag = "ToggleAutoRandomBone",
    Callback = function(Ub)
        _G.Auto_Random_Bone = Ub
    end
})

Bc:CreateSection("Đánh kata")
Bc:CreateToggle({
    Name = "Fram quái triệu hồi kata",
    CurrentValue = false,
    Flag = "ToggleAutoKata",
    Callback = function(_c)
        _G.AutoSpawnCP = _c
        _G.Auto_Cake_Prince = _c
    end
})

Bc:CreateSection("Đánh rip_indra")
Bc:CreateToggle({
    Name = "Đánh rip_indra",
    CurrentValue = false,
    Flag = "ToggleAutoRipIndra",
    Callback = function(dc)
        _G.AutoRipIngay = dc
    end
})

Bc:CreateSection("Elite")
local wc = Bc:CreateParagraph({
    Title = "Elite Spawn",
    Content = "Status: "
})

spawn(function()
    local zc = ""
    while task.wait(1) do
        pcall(function()
            local kc = game:GetService("ReplicatedStorage"):FindFirstChild("Diablo")
            local Ac = (kc or game:GetService("ReplicatedStorage"):FindFirstChild("Deandre") or game:GetService("ReplicatedStorage"):FindFirstChild("Urban") or game:GetService("Workspace").Enemies:FindFirstChild("Diablo") or game:GetService("Workspace").Enemies:FindFirstChild("Deandre") or game:GetService("Workspace").Enemies:FindFirstChild("Urban")) and "✅" or "❌"
            local pc, qc = pcall(function()
                return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter", "Progress")
            end)
            local sc = tostring
            local tc = pc and qc or 0
            local yc = sc(tc)
            if Ac ~= zc then
                wc:Set({
                    Title = "Elite Spawn",
                    Content = "Status: " .. Ac .. " | Killed: " .. yc
                })
                zc = Ac
            end
        end)
    end
end)

Bc:CreateToggle({
    Name = "Đánh Elite",
    CurrentValue = false,
    Flag = "ToggleFarmEliteHunt",
    Callback = function(Dc)
        _G.FarmEliteHunt = Dc
    end
})

Bc:CreateLabel(" ")
Bc:CreateSection("Nhặt rương")
Bc:CreateToggle({
    Name = "Nhặt rương bình thường",
    CurrentValue = false,
    Flag = "ToggleAutoFarmChest",
    Callback = function(Value)
        _G.AutoFarmChest = Value
    end
})
local Xc = di:CreateTab("Lấy Item", 4483362458)
Xc:CreateLabel(" ")
Xc:CreateSection("Lấy sang đao⚔️")

Xc:CreateToggle({
    Name = "Tự lấy Tushita",
    CurrentValue = false,
    Flag = "ToggleZenAutoTushita",
    Callback = function(Jc)
        _G.ZenAutoTushita = Jc
    end
})

Xc:CreateToggle({
    Name = "Tự lấy Yama",
    CurrentValue = false,
    Flag = "ToggleZenAutoYama",
    Callback = function(Nc)
        _G.ZenAutoYama = Nc
    end
})

Xc:CreateToggle({
    Name = "Nhiệm vụ Yama",
    CurrentValue = false,
    Flag = "ToggleZenCDKYM",
    Callback = function(Rc)
        _G.ZenCDK_YM = Rc
    end
})

Xc:CreateToggle({
    Name = "Nhiệm vụ Tushita",
    CurrentValue = false,
    Flag = "ToggleZenCDKTS",
    Callback = function(Vc)
        _G.ZenCDK_TS = Vc
    end
})

Xc:CreateToggle({
    Name = "Nhiệm vụ cuối cùng (CDK)",
    CurrentValue = false,
    Flag = "ToggleZenCDK",
    Callback = function(_d)
        _G.ZenCDK = _d
    end
})

local _g = di:CreateTab("PvP⚔️", 4483362458)
_g:CreateSection("Chọn người chơi (Dùng chung cho Aim, ESP, Hitbox & Bay)")

local td = _g:CreateDropdown({
    Name = "Chọn người chơi mục tiêu",
    Options = ud(),
    CurrentOption = {""},
    MultipleOptions = false,
    Flag = "GlobalTargetDropdown",
    Callback = function(id)
        hd = id[1]
        if Ef then
            Wf()
        end
    end
})

_g:CreateButton({
    Name = "Làm mới danh sách người chơi",
    Callback = function()
        td:Refresh(ud())
        pj:Notify({
            Title = "tiktok: hydradat",
            Content = "Đã cập nhật danh sách người chơi!",
            Duration = 2
        })
    end
})

sd.PlayerAdded:Connect(function()
    td:Refresh(ud())
end)
sd.PlayerRemoving:Connect(function()
    task.wait(0.1)
    td:Refresh(ud())
end)

_g:CreateSection("Aim Chiêu, ESP & Hitbox")
local wd = _g:CreateToggle({
    Name = "Bật Aim Chiêu (Khoá thẳng mục tiêu không lệch)",
    CurrentValue = false,
    Flag = "ToggleAimSkill",
    Callback = function(zd)
        if zd then
            Ad = true
            Bd = Ng.RenderStepped:Connect(function()
                local Dd, de = Sg()
                local Nd = Ug.Character
                local _e = Nd and Nd:FindFirstChild("HumanoidRootPart")
                local Rd = Nd and Nd:FindFirstChild("Humanoid")
                if de and _e and Rd then
                    Rd.AutoRotate = false
                    local ae = Vector3.new(de.Position.X, _e.Position.Y, de.Position.Z)
                    if (ae - _e.Position).Magnitude > 0.1 then
                        _e.CFrame = CFrame.lookAt(_e.Position, ae)
                    end
                    ce.CFrame = CFrame.lookAt(ce.CFrame.Position, de.Position)
                end
            end)
        else
            ee()
        end
    end
})

local fe = _g:CreateToggle({
    Name = "Bật ESP Tia (Kèm % Màu và Khoảng cách)",
    CurrentValue = false,
    Flag = "ToggleBeamESP",
    Callback = function(je)
        Le = je
        if Le then
            Ye = Instance.new("Attachment")
            af = Instance.new("Attachment")
            vf = Instance.new("Beam")
            vf.Attachment0 = Ye
            vf.Attachment1 = af
            vf.Color = ColorSequence.new(Color3.fromRGB(0, 255, 0))
            vf.FaceCamera = true
            vf.Width0 = 0.8
            vf.Width1 = 0.8
            xf = Instance.new("BillboardGui")
            xf.Name = "HydradatEspInfo"
            xf.Size = UDim2.new(0, 200, 0, 50)
            xf.StudsOffset = Vector3.new(0, 3, 0)
            xf.AlwaysOnTop = true

            local qf = Instance.new("TextLabel", xf)
            qf.Size = UDim2.new(1, 0, 1, 0)
            qf.BackgroundTransparency = 1
            qf.TextColor3 = Color3.fromRGB(0, 255, 0)
            qf.TextStrokeTransparency = 0
            qf.TextSize = 14
            qf.Font = Enum.Font.SourceSansBold

            Je = Ng.RenderStepped:Connect(function()
                if not Le then
                    yf()
                    return
                end
                local Re = Ug.Character
                local of = Re and Re:FindFirstChild("HumanoidRootPart")
                local rf, pf = Sg()
                if of and rf and pf then
                    Ye.Parent = of
                    af.Parent = pf
                    vf.Parent = of
                    vf.Enabled = true
                    xf.Parent = pf
                    local mf = rf.Character:FindFirstChild("Humanoid")
                    if mf then
                        local sf = math.clamp(math.floor((mf.Health / mf.MaxHealth) * 100), 0, 100)
                        local tf = math.floor((of.Position - pf.Position).Magnitude)
                        qf.Text = string.format("%s\nHP: %d%% | Cách: %dm", rf.Name, sf, tf)
                    end
                else
                    if vf then
                        vf.Enabled = false
                    end
                    if xf then
                        xf.Parent = nil
                    end
                end
            end)
        else
            yf()
        end
    end
})

local zf = _g:CreateToggle({
    Name = "Tăng Hitbox mục tiêu to gấp 3 (Xanh mát)",
    CurrentValue = false,
    Flag = "ToggleExpandHitbox",
    Callback = function(Df)
        Ef = Df
        if Ef then
            Ff = Ng.RenderStepped:Connect(function()
                local Pf, Vf = Sg()
                if Pf and Vf then
                    if not Of[Pf] then
                        Of[Pf] = Vf.Size
                    end
                    Vf.Size = Vector3.new(10, 10, 10)
                    Vf.Color = Color3.fromRGB(0, 150, 255)
                    Vf.Transparency = 0.5
                    Vf.Material = Enum.Material.Neon
                    Vf.CanCollide = false
                end
            end)
        else
            Wf()
        end
    end
})

_g:CreateSection("Bay theo người chơi (Tốc độ: 179)")
local Yf = _g:CreateToggle({
    Name = "Bật bay theo người chơi",
    CurrentValue = false,
    Flag = "ToggleRainbowSurf",
    Callback = function(bg)
        if bg then
            local eg = Sg()
            if not eg then
                pj:Notify({
                    Title = "tiktok: hydradat",
                    Content = "Vui lòng chọn người chơi mục tiêu trên trước!",
                    Duration = 3
                })
                return
            end
            local ah = Ug.Character
            local Ih = ah and ah:FindFirstChild("HumanoidRootPart")
            local gh = ah and ah:FindFirstChild("Humanoid")
            if not Ih or not gh then
                return
            end
            Pg = true
            local yg = Instance.new("Attachment")
            yg.Name = "HydradatFlyAttachment"
            yg.Parent = Ih
            local yh = Instance.new("LinearVelocity")
            yh.Name = "HydradatFlyVelocity"
            yh.Attachment0 = yg
            yh.MaxForce = 1 / 0
            yh.VectorVelocity = Vector3.zero
            yh.RelativeTo = Enum.ActuatorRelativeTo.World
            yh.Parent = Ih

            Eg = Ng.Stepped:Connect(function()
                local Jg = Ug.Character
                if Jg then
                    for _, Lg in ipairs(Jg:GetDescendants()) do
                        if Lg:IsA("BasePart") then
                            Lg.CanCollide = false
                        end
                    end
                end
            end)

            Mg = Ng.RenderStepped:Connect(function(Og)
                if not Pg then
                    return
                end
                local Qg, xh = Sg()
                ah = Ug.Character
                Ih = ah and ah:FindFirstChild("HumanoidRootPart")
                gh = ah and ah:FindFirstChild("Humanoid")
                if not xh or not Ih or not gh or not yh.Parent then
                    Kh()
                    return
                end
                gh.PlatformStand = true
                local Jh = xh.Position + Vector3.new(0, 3, 0)
                local nh = Ih.Position
                local sh = Jh - nh
                local Eh = sh.Magnitude
                if Eh > 4 then
                    local uh = sh.Unit
                    yh.VectorVelocity = uh * 179
                else
                    local Ch = Jh - (xh.CFrame.LookVector * 3)
                    yh.VectorVelocity = Vector3.zero
                    Ih.CFrame = CFrame.lookAt(Ch, Vector3.new(Jh.X, Ch.Y, Jh.Z))
                end
                if Eh > 1 then
                    Ih.CFrame = CFrame.lookAt(Ih.Position, Vector3.new(Jh.X, Ih.Position.Y, Jh.Z))
                end
            end)
        else
            Kh()
        end
    end
})

local _i = di:CreateTab("Đảo Bóng 🏝️", 4483362458)
_i:CreateSection("Trạng thái quét Đảo Bóng (Mirage Island)")
local Rh = _i:CreateParagraph({
    Title = "Quét Mirage Island",
    Content = "Mirage Island : False ❌"
})

spawn(function()
    while task.wait(0.2) do
        pcall(function()
            if not workspace.Map:FindFirstChild("MysticIsland") and not workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") then
                Rh:Set({
                    Title = "Quét Mirage Island",
                    Content = "Mirage Island : False ❌"
                })
            else
                Rh:Set({
                    Title = "Quét Mirage Island",
                    Content = "Mirage Island : True ✅"
                })
            end
        end)
    end
end)

_i:CreateSection("Tính năng di chuyển Đảo Bóng")
_i:CreateToggle({
    Name = "Bay đến đảo",
    CurrentValue = false,
    Flag = "ToggleFindMirage",
    Callback = function(Vh)
        _G.ZenSea_FindMirage = Vh
    end
})
_i:CreateToggle({
    Name = "Bay lên trên cao nhất",
    CurrentValue = false,
    Flag = "ToggleHighestMirage",
    Callback = function(Yh)
        _G.HighestMirage = Yh
    end
})
_i:CreateToggle({
    Name = "Nhìn trăng",
    CurrentValue = false,
    Flag = "ToggleLookMoon",
    Callback = function(bi)
        _G.LookM = bi
    end
})

local Ii = di:CreateTab("Fix Lag", 4483362458)
Ii:CreateSection("Tùy chọn tiêu diệt hiệu ứng")
Ii:CreateButton({
    Name = "Fix Lag Nhẹ (Xóa hiệu ứng game)",
    Callback = function()
        pcall(function()
            Xi.GlobalShadows = false
            Xi.FogEnd = 999999
        end)
        for _, ni in ipairs(workspace:GetDescendants()) do
            pcall(function()
                if ni:IsA("ParticleEmitter") or ni:IsA("Trail") or ni:IsA("Fire") or ni:IsA("Smoke") or ni:IsA("Sparkles") then
                    ni.Enabled = false
                end
            end)
        end
        pj:Notify({
            Title = "tiktok: hydradat",
            Content = "Đã bật Fix Lag Nhẹ!",
            Duration = 3
        })
    end
})

Ii:CreateButton({
    Name = "Fix Lag Bình Thường (Giảm hiệu ứng)",
    Callback = function()
        pcall(function()
            Xi.GlobalShadows = false
            Xi.Brightness = 2
            Xi.FogEnd = 999999
            local wi = workspace:FindFirstChildOfClass("Terrain")
            if wi then
                wi.WaterWaveSize = 0
                wi.WaterReflectance = 0
            end
        end)
        for _, Gi in ipairs(workspace:GetDescendants()) do
            pcall(function()
                if Gi:IsA("BasePart") then
                    Gi.Material = Enum.Material.SmoothPlastic
                    Gi.Reflectance = 0
                elseif Gi:IsA("ParticleEmitter") or Gi:IsA("Trail") or Gi:IsA("Fire") or Gi:IsA("Smoke") or Gi:IsA("Sparkles") or Gi:IsA("Explosion") then
                    Gi:Destroy()
                end
            end)
        end
        pj:Notify({
            Title = "tiktok: hydradat",
            Content = "Đã bật Fix Lag Bình Thường!",
            Duration = 3
        })
    end
})

Ii:CreateButton({
    Name = "Fix Lag Mạnh (Giảm hiệu ứng + Xóa màu game)",
    Callback = function()
        pcall(function()
            Xi.GlobalShadows = false
            Xi.Brightness = 1
            Xi.FogEnd = 999999
            local Pi = workspace:FindFirstChildOfClass("Terrain")
            if Pi then
                Pi.WaterWaveSize = 0
                Pi.WaterReflectance = 0
            end
            local Wi = Xi:FindFirstChild("HydradatFixLagColor")
            if not Wi then
                Wi = Instance.new("ColorCorrectionEffect")
                Wi.Name = "HydradatFixLagColor"
                Wi.Saturation = -1
                Wi.Parent = Xi
            end
        end)
        for _, oj in ipairs(workspace:GetDescendants()) do
            pcall(function()
                if oj:IsA("BasePart") then
                    oj.Material = Enum.Material.SmoothPlastic
                    oj.Reflectance = 0
                    oj.CastShadow = false
                    oj.Color = Color3.fromRGB(160, 160, 160)
                elseif oj:IsA("Decal") or oj:IsA("Texture") then
                    oj.Transparency = 1
                elseif oj:IsA("ParticleEmitter") or oj:IsA("Trail") or oj:IsA("Fire") or oj:IsA("Smoke") or oj:IsA("Sparkles") or oj:IsA("Explosion") or oj:IsA("PointLight") or oj:IsA("SurfaceLight") then
                    oj:Destroy()
                end
            end)
        end
        pj:Notify({
            Title = "tiktok: hydradat",
            Content = "Đã bật Fix Lag Mạnh (Giảm hiệu ứng + Xóa màu)!",
            Duration = 3
        })
    end
})
