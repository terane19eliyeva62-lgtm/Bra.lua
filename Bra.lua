--[[
    ╔══════════════════════════════════════════════════════════╗
    ║      Battlefields of Legends - Script Hub                ║
    ║      Key: zrx2gkv78jo                                    ║
    ║      Target: Roblox - Arts of Vermillion                 ║
    ║      Executor: Delta / Mobile Ready                      ║
    ╚══════════════════════════════════════════════════════════╝
]]

-- Services
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

-- Safe GUI parent
local function getGuiParent()
    local ok, res = pcall(function()
        return (gethui and gethui()) or CoreGui
    end)
    if ok and res then return res end
    return CoreGui
end

-- Remove old GUIs
pcall(function()
    local parent = getGuiParent()
    for _, name in ipairs({"BOL_MainGui", "BOL_KeyGui", "BOL_FloatGui"}) do
        local old = parent:FindFirstChild(name)
        if old then old:Destroy() end
    end
end)

local SCRIPT_KEY = "zrx2gkv78jo"

-- ============ KEY SYSTEM ============
local KeyGui = Instance.new("ScreenGui")
KeyGui.Name = "BOL_KeyGui"
KeyGui.ResetOnSpawn = false
KeyGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
KeyGui.Parent = getGuiParent()

local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.new(0, 320, 0, 220)
KeyFrame.Position = UDim2.new(0.5, -160, 0.5, -110)
KeyFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
KeyFrame.BorderSizePixel = 0
KeyFrame.Parent = KeyGui
Instance.new("UICorner", KeyFrame).CornerRadius = UDim.new(0, 14)

local KeyHeader = Instance.new("Frame")
KeyHeader.Size = UDim2.new(1, 0, 0, 60)
KeyHeader.BackgroundColor3 = Color3.fromRGB(140, 60, 220)
KeyHeader.BorderSizePixel = 0
KeyHeader.Parent = KeyFrame
Instance.new("UICorner", KeyHeader).CornerRadius = UDim.new(0, 14)

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Size = UDim2.new(1, 0, 1, 0)
KeyTitle.BackgroundTransparency = 1
KeyTitle.Text = "⚔ Battlefields of Legends ⚔"
KeyTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyTitle.Font = Enum.Font.GothamBold
KeyTitle.TextSize = 18
KeyTitle.Parent = KeyHeader

local KeyDesc = Instance.new("TextLabel")
KeyDesc.Size = UDim2.new(1, -20, 0, 30)
KeyDesc.Position = UDim2.new(0, 10, 0, 72)
KeyDesc.BackgroundTransparency = 1
KeyDesc.Text = "Enter Key"
KeyDesc.TextColor3 = Color3.fromRGB(200, 200, 220)
KeyDesc.Font = Enum.Font.Gotham
KeyDesc.TextSize = 14
KeyDesc.Parent = KeyFrame

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(1, -40, 0, 40)
KeyBox.Position = UDim2.new(0, 20, 0, 108)
KeyBox.BackgroundColor3 = Color3.fromRGB(30, 30, 42)
KeyBox.BorderSizePixel = 0
KeyBox.PlaceholderText = "Key..."
KeyBox.Text = ""
KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBox.PlaceholderColor3 = Color3.fromRGB(120, 120, 140)
KeyBox.Font = Enum.Font.Gotham
KeyBox.TextSize = 15
KeyBox.Parent = KeyFrame
Instance.new("UICorner", KeyBox).CornerRadius = UDim.new(0, 8)

local KeyBtn = Instance.new("TextButton")
KeyBtn.Size = UDim2.new(1, -40, 0, 40)
KeyBtn.Position = UDim2.new(0, 20, 0, 160)
KeyBtn.BackgroundColor3 = Color3.fromRGB(140, 60, 220)
KeyBtn.Text = "Submit"
KeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBtn.Font = Enum.Font.GothamBold
KeyBtn.TextSize = 15
KeyBtn.BorderSizePixel = 0
KeyBtn.Parent = KeyFrame
Instance.new("UICorner", KeyBtn).CornerRadius = UDim.new(0, 8)

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, -20, 0, 20)
StatusLabel.Position = UDim2.new(0, 10, 0, 200)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = ""
StatusLabel.TextColor3 = Color3.fromRGB(255, 80, 80)
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.TextSize = 12
StatusLabel.Parent = KeyFrame

-- ============ MAIN GUI ============
local MainGui = Instance.new("ScreenGui")
MainGui.Name = "BOL_MainGui"
MainGui.ResetOnSpawn = false
MainGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
MainGui.Parent = getGuiParent()

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 320, 0, 460)
MainFrame.Position = UDim2.new(0, 15, 0.5, -230)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Parent = MainGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 12)

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 55)
Header.BackgroundColor3 = Color3.fromRGB(140, 60, 220)
Header.BorderSizePixel = 0
Header.Parent = MainFrame
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 12)

local HeaderTitle = Instance.new("TextLabel")
HeaderTitle.Size = UDim2.new(1, -50, 1, 0)
HeaderTitle.Position = UDim2.new(0, 12, 0, 0)
HeaderTitle.BackgroundTransparency = 1
HeaderTitle.Text = "🏛 Battlefields of Legends 🏛"
HeaderTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
HeaderTitle.Font = Enum.Font.GothamBold
HeaderTitle.TextSize = 16
HeaderTitle.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle.Parent = Header

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 34, 0, 34)
CloseBtn.Position = UDim2.new(1, -42, 0.5, -17)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 80)
CloseBtn.Text = "×"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 20
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = Header
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 8)

local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Size = UDim2.new(1, -16, 1, -70)
ScrollFrame.Position = UDim2.new(0, 8, 0, 62)
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.BorderSizePixel = 0
ScrollFrame.ScrollBarThickness = 4
ScrollBarImageColor3 = Color3.fromRGB(140, 60, 220)
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ScrollFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollFrame.Parent = MainFrame

local ListLayout = Instance.new("UIListLayout")
ListLayout.Padding = UDim.new(0, 6)
ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
ListLayout.Parent = ScrollFrame

-- ============ STATE ============
local State = {
    Fly = false,
    Speed = false,
    Aimbot = false,
    ESP = false,
    GodMode = false,
    NoClip = false,
    ShadowDash = false,
    SprintAssist = false,
    InfiniteJump = false,
    BrightVision = false,
    AutoKill = false,
    SpeedValue = 80,
    FlySpeed = 100,
    AimbotTarget = nil,
}

-- ============ HELPERS ============
local function getChar()
    return LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
end

local function getHRP()
    local char = LocalPlayer.Character
    if char then
        return char:FindFirstChild("HumanoidRootPart")
    end
    return nil
end

-- ============ FEATURES ============
local flyConnection
local function toggleFly(enable)
    if enable then
        local hrp = getHRP()
        if not hrp then return end
        local bv = hrp:FindFirstChild("BOL_FlyBV") or Instance.new("BodyVelocity")
        bv.Name = "BOL_FlyBV"
        bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
        bv.Velocity = Vector3.zero
        bv.Parent = hrp
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.PlatformStand = true end
        if flyConnection then flyConnection:Disconnect() end
        flyConnection = RunService.RenderStepped:Connect(function()
            local cam = Workspace.CurrentCamera
            local move = Vector3.zero
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= cam.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += cam.CFrame.RightVector end
            local curBv = hrp:FindFirstChild("BOL_FlyBV")
            if curBv then
                curBv.Velocity = move * State.FlySpeed + Vector3.new(0, (UserInputService:IsKeyDown(Enum.KeyCode.Space) and State.FlySpeed) or 0, 0)
            end
        end)
    else
        if flyConnection then flyConnection:Disconnect(); flyConnection = nil end
        local hrp = getHRP()
        if hrp then
            local bv = hrp:FindFirstChild("BOL_FlyBV")
            if bv then bv:Destroy() end
        end
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.PlatformStand = false end
        end
    end
end

local speedConnection
local function toggleSpeed(enable)
    if enable then
        if speedConnection then speedConnection:Disconnect() end
        speedConnection = RunService.Heartbeat:Connect(function()
            local char = LocalPlayer.Character
            if char then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then hum.WalkSpeed = State.SpeedValue end
            end
        end)
    else
        if speedConnection then speedConnection:Disconnect(); speedConnection = nil end
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = 16 end
        end
    end
end

local aimConnection
local function toggleAimbot(enable)
    if enable then
        if aimConnection then aimConnection:Disconnect() end
        aimConnection = RunService.RenderStepped:Connect(function()
            if not State.Aimbot then return end
            local root = getHRP()
            if not root then return end
            local closest, bestDist = nil, math.huge
            local target = State.AimbotTarget

            if target and target.Character then
                local h = target.Character:FindFirstChild("HumanoidRootPart")
                local hum = target.Character:FindFirstChildOfClass("Humanoid")
                if h and hum and hum.Health > 0 then
                    closest = target
                end
            end

            if not closest then
                for _, p in ipairs(Players:GetPlayers()) do
                    if p ~= LocalPlayer and p.Character then
                        local h = p.Character:FindFirstChild("HumanoidRootPart")
                        local hum = p.Character:FindFirstChildOfClass("Humanoid")
                        if h and hum and hum.Health > 0 then
                            local d = (h.Position - root.Position).Magnitude
                            if d < bestDist and d < 500 then
                                bestDist = d
                                closest = p
                            end
                        end
                    end
                end
            end

            if closest and closest.Character then
                local h = closest.Character:FindFirstChild("HumanoidRootPart")
                    or closest.Character:FindFirstChild("Head")
                if h then
                    Camera.CFrame = CFrame.new(Camera.CFrame.Position, h.Position)
                end
            end
        end)
    else
        if aimConnection then aimConnection:Disconnect(); aimConnection = nil end
    end
end

local espFolder
local function toggleESP(enable)
    if enable then
        if espFolder then espFolder:Destroy() end
        espFolder = Instance.new("Folder")
        espFolder.Name = "BOL_ESP"
        espFolder.Parent = getGuiParent()
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local h = p.Character:FindFirstChild("HumanoidRootPart")
                if h then
                    local bill = Instance.new("BillboardGui")
                    bill.Name = "ESP_"..p.Name
                    bill.Size = UDim2.new(0, 100, 0, 30)
                    bill.AlwaysOnTop = true
                    bill.Adornee = h
                    bill.Parent = espFolder
                    local lbl = Instance.new("TextLabel")
                    lbl.Size = UDim2.new(1, 0, 1, 0)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = p.Name
                    lbl.TextColor3 = Color3.fromRGB(255, 80, 80)
                    lbl.TextStrokeTransparency = 0
                    lbl.Font = Enum.Font.GothamBold
                    lbl.TextSize = 12
                    lbl.Parent = bill
                end
            end
        end
    else
        if espFolder then espFolder:Destroy(); espFolder = nil end
    end
end

local godConnection
local function toggleGod(enable)
    if enable then
        if godConnection then godConnection:Disconnect() end
        godConnection = RunService.Heartbeat:Connect(function()
            local char = LocalPlayer.Character
            if char then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then hum.MaxHealth = math.huge; hum.Health = math.huge end
            end
        end)
    else
        if godConnection then godConnection:Disconnect(); godConnection = nil end
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.MaxHealth = 100; hum.Health = 100 end
        end
    end
end

local noclipConn
local function toggleNoclip(enable)
    if enable then
        if noclipConn then noclipConn:Disconnect() end
        noclipConn = RunService.Stepped:Connect(function()
            local char = LocalPlayer.Character
            if char then
                for _, p in ipairs(char:GetDescendants()) do
                    if p:IsA("BasePart") then p.CanCollide = false end
                end
            end
        end)
    else
        if noclipConn then noclipConn:Disconnect(); noclipConn = nil end
        local char = LocalPlayer.Character
        if char then
            for _, p in ipairs(char:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = true end
            end
        end
    end
end

local infJumpConn
local function toggleInfJump(enable)
    if enable then
        if infJumpConn then infJumpConn:Disconnect() end
        infJumpConn = UserInputService.JumpRequest:Connect(function()
            local char = LocalPlayer.Character
            if char then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
            end
        end)
    else
        if infJumpConn then infJumpConn:Disconnect(); infJumpConn = nil end
    end
end

local function toggleBright(enable)
    if enable then
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = false
    else
        Lighting.Brightness = 1
        Lighting.ClockTime = 14
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = true
    end
end

local dashCooldown = false
local function shadowDash()
    if dashCooldown then return end
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end
    dashCooldown = true
    local dir = hum.MoveDirection
    if dir.Magnitude < 0.1 then dir = hrp.CFrame.LookVector end
    local bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(1e5, 0, 1e5)
    bv.Velocity = dir * 250
    bv.Parent = hrp
    task.delay(0.15, function()
        if bv and bv.Parent then bv:Destroy() end
    end)
    task.delay(1.5, function() dashCooldown = false end)
end

local sprintConn
local function toggleSprint(enable)
    if enable then
        if sprintConn then sprintConn:Disconnect() end
        sprintConn = RunService.Heartbeat:Connect(function()
            local char = LocalPlayer.Character
            if char then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum and hum.MoveDirection.Magnitude > 0.1 then
                    hum.WalkSpeed = 32
                end
            end
        end)
    else
        if sprintConn then sprintConn:Disconnect(); sprintConn = nil end
    end
end

local autoKillConn
local function toggleAutoKill(enable)
    if enable then
        if autoKillConn then autoKillConn:Disconnect() end
        autoKillConn = RunService.Heartbeat:Connect(function()
            local root = getHRP()
            if not root then return end
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character then
                    local h = p.Character:FindFirstChild("HumanoidRootPart")
                    local hum = p.Character:FindFirstChildOfClass("Humanoid")
                    if h and hum and hum.Health > 0 then
                        if (h.Position - root.Position).Magnitude < 30 then
                            hum.Health = 0
                        end
                    end
                end
            end
        end)
    else
        if autoKillConn then autoKillConn:Disconnect(); autoKillConn = nil end
    end
end

-- ============ UI BUILDER ============
local function createRow(name, callback)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 44)
    row.BackgroundColor3 = Color3.fromRGB(28, 28, 40)
    row.BorderSizePixel = 0
    row.Parent = ScrollFrame
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -90, 1, 0)
    lbl.Position = UDim2.new(0, 12, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = name
    lbl.TextColor3 = Color3.fromRGB(230, 230, 240)
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 14
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 70, 0, 30)
    btn.Position = UDim2.new(1, -78, 0.5, -15)
    btn.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
    btn.Text = "OFF"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 12
    btn.BorderSizePixel = 0
    btn.Parent = row
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

    local on = false
    btn.MouseButton1Click:Connect(function()
        on = not on
        btn.Text = on and "ON" or "OFF"
        btn.BackgroundColor3 = on and Color3.fromRGB(140, 60, 220) or Color3.fromRGB(60, 60, 80)
        callback(on)
    end)
    return row
end

-- ============ POPULATE MENU ============
createRow("Fly", function(on) State.Fly = on; toggleFly(on) end)
createRow("Speed Boost", function(on) State.Speed = on; toggleSpeed(on) end)
createRow("Aimbot", function(on) State.Aimbot = on; toggleAimbot(on) end)
createRow("ESP", function(on) State.ESP = on; toggleESP(on) end)
createRow("God Mode", function(on) State.GodMode = on; toggleGod(on) end)
createRow("NoClip", function(on) State.NoClip = on; toggleNoclip(on) end)
createRow("Infinite Jump", function(on) State.InfiniteJump = on; toggleInfJump(on) end)
createRow("Bright Vision", function(on) State.BrightVision = on; toggleBright(on) end)
createRow("Sprint Assist", function(on) State.SprintAssist = on; toggleSprint(on) end)
createRow("Auto Kill", function(on) State.AutoKill = on; toggleAutoKill(on) end)

-- ============ FLOATING DASH BUTTON ============
local FloatGui = Instance.new("ScreenGui")
FloatGui.Name = "BOL_FloatGui"
FloatGui.ResetOnSpawn = false
FloatGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
FloatGui.Parent = getGuiParent()

local DashBtn = Instance.new("TextButton")
DashBtn.Size = UDim2.new(0, 65, 0, 65)
DashBtn.Po
