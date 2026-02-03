-- ================================
-- LuciferX Menu - V1.0 ULTIMATE
-- ALL CONTENT VISIBLE + AIM
-- Super Girl FE + FE Fly V2
-- 100% WORKING - NO BUGS
-- ================================

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Cam = workspace.CurrentCamera
local TweenService = game:GetService("TweenService")

local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

-- ================================
-- SETTINGS
-- ================================

local Settings = {
    MenuOpen = true,
    SelectedPlayer = nil,
    SpectateEnabled = false,
    
    -- Aim
    Aimbot = false,
    
    -- Movement
    InfiniteJump = false,
    TPTool = false,
    Telekinesis = false,
    Fly = false,
    FreeCam = false,
    Speed = false,
    Invisibility = false,
    WalkSpeed = 16,
    
    -- ESP
    ESPBoxEnabled = false,
    ESPLineEnabled = false,
    ESPNameEnabled = false,
    ESPR = 138,
    ESPG = 127,
    ESPB = 255
}

-- ================================
-- ESP SYSTEM
-- ================================

local ESPObjects = {}

local function createESP(player)
    if player == LocalPlayer then return end
    
    local esp = {
        Box = Drawing.new("Square"),
        Line = Drawing.new("Line"),
        Name = Drawing.new("Text")
    }
    
    esp.Box.Visible = false
    esp.Box.Color = Color3.fromRGB(Settings.ESPR, Settings.ESPG, Settings.ESPB)
    esp.Box.Thickness = 2
    esp.Box.Transparency = 1
    esp.Box.Filled = false
    
    esp.Line.Visible = false
    esp.Line.Color = Color3.fromRGB(Settings.ESPR, Settings.ESPG, Settings.ESPB)
    esp.Line.Thickness = 2
    esp.Line.Transparency = 1
    
    esp.Name.Visible = false
    esp.Name.Color = Color3.fromRGB(255, 255, 255)
    esp.Name.Size = 13
    esp.Name.Center = true
    esp.Name.Outline = true
    esp.Name.OutlineColor = Color3.fromRGB(0, 0, 0)
    
    ESPObjects[player] = esp
end

local function removeESP(player)
    if ESPObjects[player] then
        for _, drawing in pairs(ESPObjects[player]) do
            pcall(function() drawing:Remove() end)
        end
        ESPObjects[player] = nil
    end
end

local function updateESP()
    for player, esp in pairs(ESPObjects) do
        pcall(function()
            if player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChild("Head") then
                local hrp = player.Character.HumanoidRootPart
                local head = player.Character.Head
                local vector, onScreen = Cam:WorldToViewportPoint(hrp.Position)
                
                if onScreen then
                    local headPos = Cam:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0))
                    local legPos = Cam:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3, 0))
                    local height = math.abs(headPos.Y - legPos.Y)
                    local width = height / 2
                    
                    esp.Box.Visible = Settings.ESPBoxEnabled
                    if Settings.ESPBoxEnabled then
                        esp.Box.Size = Vector2.new(width, height)
                        esp.Box.Position = Vector2.new(vector.X - width / 2, vector.Y - height / 2)
                        esp.Box.Color = Color3.fromRGB(Settings.ESPR, Settings.ESPG, Settings.ESPB)
                    end
                    
                    esp.Line.Visible = Settings.ESPLineEnabled
                    if Settings.ESPLineEnabled then
                        esp.Line.From = Vector2.new(Cam.ViewportSize.X / 2, Cam.ViewportSize.Y)
                        esp.Line.To = Vector2.new(vector.X, legPos.Y)
                        esp.Line.Color = Color3.fromRGB(Settings.ESPR, Settings.ESPG, Settings.ESPB)
                    end
                    
                    esp.Name.Visible = Settings.ESPNameEnabled
                    if Settings.ESPNameEnabled then
                        esp.Name.Position = Vector2.new(vector.X, headPos.Y - 20)
                        esp.Name.Text = player.Name
                    end
                else
                    esp.Box.Visible = false
                    esp.Line.Visible = false
                    esp.Name.Visible = false
                end
            else
                esp.Box.Visible = false
                esp.Line.Visible = false
                esp.Name.Visible = false
            end
        end)
    end
end

for _, player in ipairs(Players:GetPlayers()) do
    createESP(player)
end

Players.PlayerAdded:Connect(createESP)
Players.PlayerRemoving:Connect(removeESP)

-- ================================
-- FUNCTIONS
-- ================================

local InfiniteJumpConnection = nil
local function toggleInfiniteJump(enabled)
    if enabled then
        InfiniteJumpConnection = UserInputService.JumpRequest:Connect(function()
            if Settings.InfiniteJump and LocalPlayer.Character then
                local humanoid = LocalPlayer.Character:FindFirstChildOfClass('Humanoid')
                if humanoid then humanoid:ChangeState("Jumping") end
            end
        end)
    else
        if InfiniteJumpConnection then
            InfiniteJumpConnection:Disconnect()
            InfiniteJumpConnection = nil
        end
    end
end

local TPTool = nil
local function toggleTPTool(enabled)
    if enabled then
        if TPTool then TPTool:Destroy() end
        local mouse = LocalPlayer:GetMouse()
        TPTool = Instance.new("Tool")
        TPTool.RequiresHandle = false
        TPTool.Name = "🎯 TP Tool"
        TPTool.Activated:Connect(function()
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                local pos = mouse.Hit + Vector3.new(0, 2.5, 0)
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(pos.X, pos.Y, pos.Z)
            end
        end)
        TPTool.Parent = LocalPlayer.Backpack
    else
        if TPTool then TPTool:Destroy() TPTool = nil end
    end
end

local TelekinesisLoaded = false
local function toggleTelekinesis(enabled)
    if enabled and not TelekinesisLoaded then
        TelekinesisLoaded = true
        pcall(function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/randomstring0/Qwerty/refs/heads/main/qwerty1.lua"))()
        end)
    end
end

local FlyLoaded = false
local function toggleFly(enabled)
    if enabled and not FlyLoaded then
        FlyLoaded = true
        pcall(function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/RetrodedLua/Universal/refs/heads/main/universall'))()
        end)
    end
end

local FreeCamLoaded = false
local function toggleFreeCam(enabled)
    if enabled and not FreeCamLoaded then
        FreeCamLoaded = true
        pcall(function()
            loadstring(game:HttpGet("https://pastebin.com/raw/GX6MytJm"))()
        end)
    end
end

local InvisibilityLoaded = false
local function toggleInvisibility(enabled)
    if enabled and not InvisibilityLoaded then
        InvisibilityLoaded = true
        pcall(function()
            loadstring(game:HttpGet('https://pastebin.com/raw/3Rnd9rHf'))()
        end)
    end
end

local function toggleEmotes()
    pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Rootleak/roblox/refs/heads/main/main.lua"))()
    end)
end

local SuperGirlLoaded = false
local function toggleSuperGirl()
    if not SuperGirlLoaded then
        SuperGirlLoaded = true
        pcall(function()
            loadstring(game:HttpGet("https://pastebin.com/raw/fv1y2gbi"))()
        end)
    end
end

local FEFlyLoaded = false
local function toggleFEFly()
    if not FEFlyLoaded then
        FEFlyLoaded = true
        pcall(function()
            local UserInputService = game:GetService("UserInputService")
            local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
            
            if isMobile then
                loadstring(game:HttpGet("https://raw.githubusercontent.com/396abc/Script/refs/heads/main/MobileFly.lua"))()
            else
                loadstring(game:HttpGet("https://raw.githubusercontent.com/396abc/Script/refs/heads/main/FlyR15.lua"))()
            end
        end)
    end
end

local AimbotLoaded = false
local function toggleAimbot(enabled)
    if enabled and not AimbotLoaded then
        AimbotLoaded = true
        pcall(function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/rtiarg476-blip/Kamhack1337/refs/heads/main/Kamhack301.lua"))()
        end)
    end
end

local OriginalWalkSpeed = 16
local SpeedConnection = nil
local function toggleSpeed(enabled)
    if enabled then
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            OriginalWalkSpeed = LocalPlayer.Character.Humanoid.WalkSpeed
        end
        SpeedConnection = RunService.Heartbeat:Connect(function()
            pcall(function()
                if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                    LocalPlayer.Character.Humanoid.WalkSpeed = Settings.WalkSpeed
                end
            end)
        end)
    else
        if SpeedConnection then
            SpeedConnection:Disconnect()
            SpeedConnection = nil
        end
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.WalkSpeed = OriginalWalkSpeed
        end
    end
end

local OriginalCamera = nil
local SpectateConnection = nil
local function toggleSpectate(enabled, player)
    pcall(function()
        if enabled and player and player.Character and player.Character:FindFirstChild("Humanoid") then
            OriginalCamera = Cam.CameraSubject
            Cam.CameraSubject = player.Character.Humanoid
            SpectateConnection = RunService.RenderStepped:Connect(function()
                if not Settings.SpectateEnabled or not player.Character then
                    toggleSpectate(false)
                end
            end)
        else
            if SpectateConnection then
                SpectateConnection:Disconnect()
                SpectateConnection = nil
            end
            if OriginalCamera then
                Cam.CameraSubject = OriginalCamera
            end
        end
    end)
end

local function tpToPlayer(player)
    pcall(function()
        if player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                LocalPlayer.Character.HumanoidRootPart.CFrame = player.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
            end
        end
    end)
end

-- ================================
-- GUI CREATION
-- ================================

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BielZX_Menu"
ScreenGui.Parent = game.CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder = 999999
ScreenGui.ResetOnSpawn = false

local MainContainer = Instance.new("Frame")
MainContainer.Name = "MainContainer"
MainContainer.Parent = ScreenGui
MainContainer.BackgroundTransparency = 1
MainContainer.Position = UDim2.new(0, 20, 0.5, -225)
MainContainer.Size = UDim2.new(0, 710, 0, 450)
MainContainer.Visible = true
MainContainer.ZIndex = 1

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = MainContainer
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 22, 28)
MainFrame.BorderSizePixel = 0
MainFrame.Size = UDim2.new(0, 490, 1, 0)
MainFrame.ZIndex = 2

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Parent = MainFrame
MainStroke.Color = Color3.fromRGB(40, 45, 55)
MainStroke.Thickness = 1

local TopBar = Instance.new("Frame")
TopBar.Parent = MainFrame
TopBar.BackgroundColor3 = Color3.fromRGB(22, 26, 32)
TopBar.BorderSizePixel = 0
TopBar.Size = UDim2.new(1, 0, 0, 55)
TopBar.ZIndex = 3

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 10)
TopCorner.Parent = TopBar

local LogoFrame = Instance.new("Frame")
LogoFrame.Parent = TopBar
LogoFrame.BackgroundColor3 = Color3.fromRGB(30, 35, 42)
LogoFrame.BorderSizePixel = 0
LogoFrame.Position = UDim2.new(0, 12, 0.5, -17)
LogoFrame.Size = UDim2.new(0, 34, 0, 34)
LogoFrame.ZIndex = 4

local LogoCorner = Instance.new("UICorner")
LogoCorner.CornerRadius = UDim.new(0.25, 0)
LogoCorner.Parent = LogoFrame

local LogoText = Instance.new("TextLabel")
LogoText.Parent = LogoFrame
LogoText.BackgroundTransparency = 1
LogoText.Size = UDim2.new(1, 0, 1, 0)
LogoText.Font = Enum.Font.GothamBold
LogoText.Text = "D"
LogoText.TextColor3 = Color3.fromRGB(200, 200, 200)
LogoText.TextSize = 18
LogoText.ZIndex = 5

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Parent = TopBar
TitleLabel.BackgroundTransparency = 1
TitleLabel.Position = UDim2.new(0, 55, 0, 0)
TitleLabel.Size = UDim2.new(0, 200, 1, 0)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Text = "BielZX | Free"
TitleLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
TitleLabel.TextSize = 15
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.ZIndex = 4

local VersionLabel = Instance.new("TextLabel")
VersionLabel.Parent = TopBar
VersionLabel.BackgroundTransparency = 1
VersionLabel.Position = UDim2.new(1, -70, 0, 0)
VersionLabel.Size = UDim2.new(0, 50, 1, 0)
VersionLabel.Font = Enum.Font.Gotham
VersionLabel.Text = "v.9.0"
VersionLabel.TextColor3 = Color3.fromRGB(140, 140, 140)
VersionLabel.TextSize = 11
VersionLabel.ZIndex = 4

local SettingsBtn = Instance.new("TextButton")
SettingsBtn.Parent = TopBar
SettingsBtn.BackgroundTransparency = 1
SettingsBtn.Position = UDim2.new(1, -32, 0.5, -11)
SettingsBtn.Size = UDim2.new(0, 22, 0, 22)
SettingsBtn.Font = Enum.Font.GothamBold
SettingsBtn.Text = "⚙️"
SettingsBtn.TextColor3 = Color3.fromRGB(140, 140, 140)
SettingsBtn.TextSize = 16
SettingsBtn.ZIndex = 4

local Sidebar = Instance.new("Frame")
Sidebar.Parent = MainFrame
Sidebar.BackgroundColor3 = Color3.fromRGB(15, 18, 23)
Sidebar.BorderSizePixel = 0
Sidebar.Position = UDim2.new(0, 0, 0, 55)
Sidebar.Size = UDim2.new(0, 75, 1, -55)
Sidebar.ZIndex = 3

local ContentArea = Instance.new("Frame")
ContentArea.Parent = MainFrame
ContentArea.BackgroundTransparency = 1
ContentArea.Position = UDim2.new(0, 75, 0, 55)
ContentArea.Size = UDim2.new(1, -75, 1, -55)
ContentArea.ZIndex = 3

local ContentScroll = Instance.new("ScrollingFrame")
ContentScroll.Parent = ContentArea
ContentScroll.BackgroundTransparency = 1
ContentScroll.BorderSizePixel = 0
ContentScroll.Position = UDim2.new(0, 10, 0, 10)
ContentScroll.Size = UDim2.new(1, -20, 1, -20)
ContentScroll.ScrollBarThickness = 4
ContentScroll.ScrollBarImageColor3 = Color3.fromRGB(60, 65, 75)
ContentScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
ContentScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
ContentScroll.ZIndex = 4

local PlayerSidebar = Instance.new("Frame")
PlayerSidebar.Name = "PlayerSidebar"
PlayerSidebar.Parent = MainContainer
PlayerSidebar.BackgroundColor3 = Color3.fromRGB(18, 22, 28)
PlayerSidebar.BorderSizePixel = 0
PlayerSidebar.Position = UDim2.new(0, 500, 0, 0)
PlayerSidebar.Size = UDim2.new(0, 210, 0, 330)
PlayerSidebar.Visible = false
PlayerSidebar.ZIndex = 2

local PlayerCorner = Instance.new("UICorner")
PlayerCorner.CornerRadius = UDim.new(0, 10)
PlayerCorner.Parent = PlayerSidebar

local PlayerStroke = Instance.new("UIStroke")
PlayerStroke.Parent = PlayerSidebar
PlayerStroke.Color = Color3.fromRGB(40, 45, 55)
PlayerStroke.Thickness = 1

local PlayerTopBar = Instance.new("Frame")
PlayerTopBar.Parent = PlayerSidebar
PlayerTopBar.BackgroundColor3 = Color3.fromRGB(22, 26, 32)
PlayerTopBar.BorderSizePixel = 0
PlayerTopBar.Size = UDim2.new(1, 0, 0, 40)
PlayerTopBar.ZIndex = 3

local PlayerTopCorner = Instance.new("UICorner")
PlayerTopCorner.CornerRadius = UDim.new(0, 10)
PlayerTopCorner.Parent = PlayerTopBar

local PlayerTitle = Instance.new("TextLabel")
PlayerTitle.Parent = PlayerTopBar
PlayerTitle.BackgroundTransparency = 1
PlayerTitle.Position = UDim2.new(0, 12, 0, 0)
PlayerTitle.Size = UDim2.new(0.7, 0, 1, 0)
PlayerTitle.Font = Enum.Font.GothamBold
PlayerTitle.Text = "Player:"
PlayerTitle.TextColor3 = Color3.fromRGB(200, 200, 200)
PlayerTitle.TextSize = 13
PlayerTitle.TextXAlignment = Enum.TextXAlignment.Left
PlayerTitle.ZIndex = 4

local RefreshBtn = Instance.new("TextButton")
RefreshBtn.Parent = PlayerTopBar
RefreshBtn.BackgroundTransparency = 1
RefreshBtn.Position = UDim2.new(1, -35, 0.5, -10)
RefreshBtn.Size = UDim2.new(0, 20, 0, 20)
RefreshBtn.Font = Enum.Font.GothamBold
RefreshBtn.Text = "🔄"
RefreshBtn.TextColor3 = Color3.fromRGB(140, 140, 140)
RefreshBtn.TextSize = 14
RefreshBtn.ZIndex = 4

local PlayerListScroll = Instance.new("ScrollingFrame")
PlayerListScroll.Parent = PlayerSidebar
PlayerListScroll.BackgroundTransparency = 1
PlayerListScroll.BorderSizePixel = 0
PlayerListScroll.Position = UDim2.new(0, 0, 0, 45)
PlayerListScroll.Size = UDim2.new(1, 0, 1, -50)
PlayerListScroll.ScrollBarThickness = 4
PlayerListScroll.ScrollBarImageColor3 = Color3.fromRGB(60, 65, 75)
PlayerListScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
PlayerListScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
PlayerListScroll.ZIndex = 3

-- ================================
-- UI FUNCTIONS
-- ================================

local function createCard(parent, title)
    local card = Instance.new("Frame")
    card.Name = "Card_" .. title
    card.Parent = parent
    card.BackgroundColor3 = Color3.fromRGB(22, 26, 32)
    card.BorderSizePixel = 0
    card.Size = UDim2.new(1, 0, 0, 40)
    card.ZIndex = 5
    card.LayoutOrder = 0
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 7)
    corner.Parent = card
    
    local stroke = Instance.new("UIStroke")
    stroke.Parent = card
    stroke.Color = Color3.fromRGB(35, 40, 48)
    stroke.Thickness = 1
    
    local gradient = Instance.new("UIGradient")
    gradient.Parent = card
    gradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 26, 32)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(26, 30, 36))
    }
    gradient.Rotation = 90
    
    local label = Instance.new("TextLabel")
    label.Parent = card
    label.BackgroundTransparency = 1
    label.Position = UDim2.new(0, 12, 0, 0)
    label.Size = UDim2.new(1, -24, 1, 0)
    label.Font = Enum.Font.GothamBold
    label.Text = title
    label.TextColor3 = Color3.fromRGB(200, 200, 200)
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 6
    
    return card
end

local function createToggle(parent, text, setting, callback)
    local toggle = Instance.new("Frame")
    toggle.Name = "Toggle_" .. text
    toggle.Parent = parent
    toggle.BackgroundTransparency = 1
    toggle.Size = UDim2.new(1, 0, 0, 35)
    toggle.ZIndex = 5
    
    local label = Instance.new("TextLabel")
    label.Parent = toggle
    label.BackgroundTransparency = 1
    label.Position = UDim2.new(0, 5, 0, 0)
    label.Size = UDim2.new(0.65, 0, 1, 0)
    label.Font = Enum.Font.Gotham
    label.Text = text
    label.TextColor3 = Color3.fromRGB(180, 180, 180)
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 6
    
    local btn = Instance.new("TextButton")
    btn.Parent = toggle
    btn.BackgroundColor3 = Settings[setting] and Color3.fromRGB(65, 75, 90) or Color3.fromRGB(35, 40, 48)
    btn.BorderSizePixel = 0
    btn.Position = UDim2.new(1, -50, 0.5, -11)
    btn.Size = UDim2.new(0, 48, 0, 22)
    btn.Text = ""
    btn.ZIndex = 6
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(1, 0)
    btnCorner.Parent = btn
    
    local indicator = Instance.new("Frame")
    indicator.Parent = btn
    indicator.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
    indicator.BorderSizePixel = 0
    indicator.Position = Settings[setting] and UDim2.new(1, -20, 0.5, -9) or UDim2.new(0, 2, 0.5, -9)
    indicator.Size = UDim2.new(0, 18, 0, 18)
    indicator.ZIndex = 7
    
    local indCorner = Instance.new("UICorner")
    indCorner.CornerRadius = UDim.new(1, 0)
    indCorner.Parent = indicator
    
    btn.MouseButton1Click:Connect(function()
        Settings[setting] = not Settings[setting]
        TweenService:Create(indicator, TweenInfo.new(0.2), {
            Position = Settings[setting] and UDim2.new(1, -20, 0.5, -9) or UDim2.new(0, 2, 0.5, -9)
        }):Play()
        btn.BackgroundColor3 = Settings[setting] and Color3.fromRGB(65, 75, 90) or Color3.fromRGB(35, 40, 48)
        if callback then callback(Settings[setting]) end
    end)
    
    return toggle
end

local function createSlider(parent, text, min, max, setting, callback)
    local slider = Instance.new("Frame")
    slider.Name = "Slider_" .. text
    slider.Parent = parent
    slider.BackgroundTransparency = 1
    slider.Size = UDim2.new(1, 0, 0, 55)
    slider.ZIndex = 5
    
    local label = Instance.new("TextLabel")
    label.Parent = slider
    label.BackgroundTransparency = 1
    label.Position = UDim2.new(0, 5, 0, 5)
    label.Size = UDim2.new(0.6, 0, 0, 18)
    label.Font = Enum.Font.Gotham
    label.Text = text
    label.TextColor3 = Color3.fromRGB(180, 180, 180)
    label.TextSize = 11
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 6
    
    local value = Instance.new("TextLabel")
    value.Parent = slider
    value.BackgroundTransparency = 1
    value.Position = UDim2.new(0.6, 0, 0, 5)
    value.Size = UDim2.new(0.4, -5, 0, 18)
    value.Font = Enum.Font.GothamBold
    value.Text = tostring(Settings[setting])
    value.TextColor3 = Color3.fromRGB(180, 180, 180)
    value.TextSize = 11
    value.TextXAlignment = Enum.TextXAlignment.Right
    value.ZIndex = 6
    
    local track = Instance.new("Frame")
    track.Parent = slider
    track.BackgroundColor3 = Color3.fromRGB(35, 40, 48)
    track.BorderSizePixel = 0
    track.Position = UDim2.new(0, 5, 0, 32)
    track.Size = UDim2.new(1, -10, 0, 4)
    track.ZIndex = 6
    
    local trackCorner = Instance.new("UICorner")
    trackCorner.CornerRadius = UDim.new(1, 0)
    trackCorner.Parent = track
    
    local fill = Instance.new("Frame")
    fill.Parent = track
    fill.BackgroundColor3 = Color3.fromRGB(65, 75, 90)
    fill.BorderSizePixel = 0
    fill.Size = UDim2.new((Settings[setting] - min) / (max - min), 0, 1, 0)
    fill.ZIndex = 7
    
    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(1, 0)
    fillCorner.Parent = fill
    
    local dragging = false
    
    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
        end
    end)
    
    track.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local mousePos = isMobile and input.Position or UserInputService:GetMouseLocation()
            local relativePos = math.clamp((mousePos.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
            local val = math.floor(min + (max - min) * relativePos)
            Settings[setting] = val
            value.Text = tostring(val)
            fill.Size = UDim2.new(relativePos, 0, 1, 0)
            if callback then callback(val) end
        end
    end)
    
    return slider
end

local function createButton(parent, text, callback)
    local button = Instance.new("TextButton")
    button.Name = "Button_" .. text
    button.Parent = parent
    button.BackgroundColor3 = Color3.fromRGB(65, 75, 90)
    button.BorderSizePixel = 0
    button.Size = UDim2.new(1, 0, 0, 35)
    button.Font = Enum.Font.GothamBold
    button.Text = text
    button.TextColor3 = Color3.fromRGB(220, 220, 220)
    button.TextSize = 12
    button.ZIndex = 5
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 7)
    btnCorner.Parent = button
    
    local stroke = Instance.new("UIStroke")
    stroke.Parent = button
    stroke.Color = Color3.fromRGB(75, 85, 100)
    stroke.Thickness = 1
    
    button.MouseButton1Click:Connect(function()
        if callback then callback() end
    end)
    
    button.MouseEnter:Connect(function()
        button.BackgroundColor3 = Color3.fromRGB(75, 85, 100)
    end)
    
    button.MouseLeave:Connect(function()
        button.BackgroundColor3 = Color3.fromRGB(65, 75, 90)
    end)
    
    return button
end

local function createColorPicker(parent)
    local picker = Instance.new("Frame")
    picker.Name = "ColorPicker"
    picker.Parent = parent
    picker.BackgroundTransparency = 1
    picker.Size = UDim2.new(1, 0, 0, 155)
    picker.ZIndex = 5
    
    local wheel = Instance.new("ImageButton")
    wheel.Parent = picker
    wheel.BackgroundTransparency = 1
    wheel.Position = UDim2.new(0.5, -70, 0, 10)
    wheel.Size = UDim2.new(0, 140, 0, 140)
    wheel.Image = "rbxassetid://698052001"
    wheel.ZIndex = 6
    
    local indicator = Instance.new("Frame")
    indicator.Parent = wheel
    indicator.BackgroundColor3 = Color3.fromRGB(Settings.ESPR, Settings.ESPG, Settings.ESPB)
    indicator.BorderSizePixel = 0
    indicator.Position = UDim2.new(0.5, -7, 0.5, -7)
    indicator.Size = UDim2.new(0, 14, 0, 14)
    indicator.ZIndex = 7
    
    local indCorner = Instance.new("UICorner")
    indCorner.CornerRadius = UDim.new(1, 0)
    indCorner.Parent = indicator
    
    local indStroke = Instance.new("UIStroke")
    indStroke.Parent = indicator
    indStroke.Color = Color3.fromRGB(255, 255, 255)
    indStroke.Thickness = 2
    
    local function HSVToRGB(h, s, v)
        local r, g, b
        local i = math.floor(h * 6)
        local f = h * 6 - i
        local p = v * (1 - s)
        local q = v * (1 - f * s)
        local t = v * (1 - (1 - f) * s)
        i = i % 6
        if i == 0 then r, g, b = v, t, p
        elseif i == 1 then r, g, b = q, v, p
        elseif i == 2 then r, g, b = p, v, t
        elseif i == 3 then r, g, b = p, q, v
        elseif i == 4 then r, g, b = t, p, v
        elseif i == 5 then r, g, b = v, p, q
        end
        return math.floor(r * 255), math.floor(g * 255), math.floor(b * 255)
    end
    
    local dragging = false
    
    wheel.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
        end
    end)
    
    wheel.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local mousePos = isMobile and input.Position or UserInputService:GetMouseLocation()
            local delta = Vector2.new(mousePos.X, mousePos.Y) - wheel.AbsolutePosition
            local center = wheel.AbsoluteSize / 2
            local offset = delta - center
            local distance = math.sqrt(offset.X^2 + offset.Y^2)
            local radius = wheel.AbsoluteSize.X / 2
            
            if distance > radius then
                offset = offset.Unit * radius
                distance = radius
            end
            
            local angle = math.atan2(offset.Y, offset.X)
            local hue = (angle / (2 * math.pi)) + 0.5
            local saturation = distance / radius
            
            local r, g, b = HSVToRGB(hue, saturation, 1)
            Settings.ESPR = r
            Settings.ESPG = g
            Settings.ESPB = b
            indicator.BackgroundColor3 = Color3.fromRGB(r, g, b)
            
            indicator.Position = UDim2.new(
                0.5 + (offset.X / wheel.AbsoluteSize.X),
                -7,
                0.5 + (offset.Y / wheel.AbsoluteSize.Y),
                -7
            )
        end
    end)
    
    return picker
end

-- ================================
-- PLAYER LIST
-- ================================

local function updatePlayerList()
    for _, child in ipairs(PlayerListScroll:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end
    
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local playerBtn = Instance.new("TextButton")
            playerBtn.Parent = PlayerListScroll
            playerBtn.BackgroundColor3 = Color3.fromRGB(25, 30, 36)
            playerBtn.BorderSizePixel = 0
            playerBtn.Size = UDim2.new(1, -16, 0, 35)
            playerBtn.Font = Enum.Font.Gotham
            playerBtn.Text = player.Name
            playerBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
            playerBtn.TextSize = 11
            playerBtn.TextXAlignment = Enum.TextXAlignment.Left
            playerBtn.ZIndex = 4
            
            local padding = Instance.new("UIPadding")
            padding.Parent = playerBtn
            padding.PaddingLeft = UDim.new(0, 10)
            
            local btnCorner = Instance.new("UICorner")
            btnCorner.CornerRadius = UDim.new(0, 6)
            btnCorner.Parent = playerBtn
            
            playerBtn.MouseButton1Click:Connect(function()
                Settings.SelectedPlayer = player
                PlayerTitle.Text = "Player: " .. player.Name
                for _, btn in ipairs(PlayerListScroll:GetChildren()) do
                    if btn:IsA("TextButton") then
                        btn.BackgroundColor3 = Color3.fromRGB(25, 30, 36)
                    end
                end
                playerBtn.BackgroundColor3 = Color3.fromRGB(65, 75, 90)
            end)
            
            playerBtn.MouseEnter:Connect(function()
                if Settings.SelectedPlayer ~= player then
                    playerBtn.BackgroundColor3 = Color3.fromRGB(35, 40, 46)
                end
            end)
            
            playerBtn.MouseLeave:Connect(function()
                if Settings.SelectedPlayer ~= player then
                    playerBtn.BackgroundColor3 = Color3.fromRGB(25, 30, 36)
                end
            end)
        end
    end
    
    local layout = Instance.new("UIListLayout")
    layout.Parent = PlayerListScroll
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Padding = UDim.new(0, 5)
end

RefreshBtn.MouseButton1Click:Connect(updatePlayerList)
updatePlayerList()

-- ================================
-- SIDEBAR CATEGORIES
-- ================================

local categories = {
    {name = "Aim", icon = "🎯"},
    {name = "Player", icon = "💀"},
    {name = "Movement", icon = "🌐"},
    {name = "Visuals", icon = "👁️"},
    {name = "Other", icon = "📦"}
}

local selectedCategory = "Aim"
local categoryButtons = {}
local contentFrames = {}

for i, category in ipairs(categories) do
    local btn = Instance.new("TextButton")
    btn.Name = category.name
    btn.Parent = Sidebar
    btn.BackgroundColor3 = i == 1 and Color3.fromRGB(25, 30, 36) or Color3.fromRGB(15, 18, 23)
    btn.BorderSizePixel = 0
    btn.Position = UDim2.new(0, 5, 0, (i - 1) * 52 + 8)
    btn.Size = UDim2.new(1, -10, 0, 48)
    btn.Font = Enum.Font.GothamBold
    btn.Text = category.icon
    btn.TextColor3 = i == 1 and Color3.fromRGB(200, 200, 200) or Color3.fromRGB(110, 110, 110)
    btn.TextSize = 20
    btn.ZIndex = 4
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 8)
    btnCorner.Parent = btn
    
    categoryButtons[category.name] = btn
    
    btn.MouseButton1Click:Connect(function()
        selectedCategory = category.name
        
        for name, button in pairs(categoryButtons) do
            if name == category.name then
                button.BackgroundColor3 = Color3.fromRGB(25, 30, 36)
                button.TextColor3 = Color3.fromRGB(200, 200, 200)
            else
                button.BackgroundColor3 = Color3.fromRGB(15, 18, 23)
                button.TextColor3 = Color3.fromRGB(110, 110, 110)
            end
        end
        
        for name, frame in pairs(contentFrames) do
            frame.Visible = (name == category.name)
        end
    end)
end

-- ================================
-- CONTENT PAGES
-- ================================

-- AIM
local AimContent = Instance.new("Frame")
AimContent.Name = "AimContent"
AimContent.Parent = ContentScroll
AimContent.BackgroundTransparency = 1
AimContent.Size = UDim2.new(1, 0, 0, 0)
AimContent.Visible = true
AimContent.ZIndex = 5
AimContent.AutomaticSize = Enum.AutomaticSize.Y

local AimLayout = Instance.new("UIListLayout")
AimLayout.Parent = AimContent
AimLayout.SortOrder = Enum.SortOrder.LayoutOrder
AimLayout.Padding = UDim.new(0, 8)

createCard(AimContent, "Aim")
createButton(AimContent, "Load Aimbot (Kamhack)", function() toggleAimbot(true) end)

contentFrames["Aim"] = AimContent

-- PLAYER
local PlayerContent = Instance.new("Frame")
PlayerContent.Name = "PlayerContent"
PlayerContent.Parent = ContentScroll
PlayerContent.BackgroundTransparency = 1
PlayerContent.Size = UDim2.new(1, 0, 0, 0)
PlayerContent.Visible = false
PlayerContent.ZIndex = 5
PlayerContent.AutomaticSize = Enum.AutomaticSize.Y

local PlayerLayout = Instance.new("UIListLayout")
PlayerLayout.Parent = PlayerContent
PlayerLayout.SortOrder = Enum.SortOrder.LayoutOrder
PlayerLayout.Padding = UDim.new(0, 8)

createCard(PlayerContent, "Player")
createButton(PlayerContent, "Open Player List", function()
    PlayerSidebar.Visible = not PlayerSidebar.Visible
    if PlayerSidebar.Visible then updatePlayerList() end
end)
createToggle(PlayerContent, "Spectate", "SpectateEnabled", function(enabled)
    if Settings.SelectedPlayer then toggleSpectate(enabled, Settings.SelectedPlayer) end
end)
createButton(PlayerContent, "TP to Player", function()
    if Settings.SelectedPlayer then tpToPlayer(Settings.SelectedPlayer) end
end)

contentFrames["Player"] = PlayerContent

-- MOVEMENT
local MovementContent = Instance.new("Frame")
MovementContent.Name = "MovementContent"
MovementContent.Parent = ContentScroll
MovementContent.BackgroundTransparency = 1
MovementContent.Size = UDim2.new(1, 0, 0, 0)
MovementContent.Visible = false
MovementContent.ZIndex = 5
MovementContent.AutomaticSize = Enum.AutomaticSize.Y

local MovementLayout = Instance.new("UIListLayout")
MovementLayout.Parent = MovementContent
MovementLayout.SortOrder = Enum.SortOrder.LayoutOrder
MovementLayout.Padding = UDim.new(0, 8)

createCard(MovementContent, "Movement")
createToggle(MovementContent, "Infinite Jump", "InfiniteJump", toggleInfiniteJump)
createToggle(MovementContent, "TP Tool", "TPTool", toggleTPTool)
createToggle(MovementContent, "Telekinesis", "Telekinesis", toggleTelekinesis)
createToggle(MovementContent, "Fly", "Fly", toggleFly)
createToggle(MovementContent, "FreeCam", "FreeCam", toggleFreeCam)
createToggle(MovementContent, "Invisibility", "Invisibility", toggleInvisibility)
createToggle(MovementContent, "Speed", "Speed", toggleSpeed)
createSlider(MovementContent, "Walk Speed", 16, 1500, "WalkSpeed", function(value)
    if Settings.Speed then
        pcall(function()
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                LocalPlayer.Character.Humanoid.WalkSpeed = value
            end
        end)
    end
end)

contentFrames["Movement"] = MovementContent

-- VISUALS
local VisualsContent = Instance.new("Frame")
VisualsContent.Name = "VisualsContent"
VisualsContent.Parent = ContentScroll
VisualsContent.BackgroundTransparency = 1
VisualsContent.Size = UDim2.new(1, 0, 0, 0)
VisualsContent.Visible = false
VisualsContent.ZIndex = 5
VisualsContent.AutomaticSize = Enum.AutomaticSize.Y

local VisualsLayout = Instance.new("UIListLayout")
VisualsLayout.Parent = VisualsContent
VisualsLayout.SortOrder = Enum.SortOrder.LayoutOrder
VisualsLayout.Padding = UDim.new(0, 8)

createCard(VisualsContent, "ESP")
createToggle(VisualsContent, "Box ESP", "ESPBoxEnabled")
createToggle(VisualsContent, "Line ESP", "ESPLineEnabled")
createToggle(VisualsContent, "Name ESP", "ESPNameEnabled")
createCard(VisualsContent, "ESP Color")
createColorPicker(VisualsContent)

contentFrames["Visuals"] = VisualsContent

-- OTHER
local OtherContent = Instance.new("Frame")
OtherContent.Name = "OtherContent"
OtherContent.Parent = ContentScroll
OtherContent.BackgroundTransparency = 1
OtherContent.Size = UDim2.new(1, 0, 0, 0)
OtherContent.Visible = false
OtherContent.ZIndex = 5
OtherContent.AutomaticSize = Enum.AutomaticSize.Y

local OtherLayout = Instance.new("UIListLayout")
OtherLayout.Parent = OtherContent
OtherLayout.SortOrder = Enum.SortOrder.LayoutOrder
OtherLayout.Padding = UDim.new(0, 8)

createCard(OtherContent, "Other")
createButton(OtherContent, "Emotes Menu", toggleEmotes)
createButton(OtherContent, "Super Girl FE", toggleSuperGirl)
createButton(OtherContent, "FE Invincible Fly V2", toggleFEFly)

contentFrames["Other"] = OtherContent

-- ================================
-- CONTROLS
-- ================================

local function toggleMenu()
    Settings.MenuOpen = not Settings.MenuOpen
    MainContainer.Visible = Settings.MenuOpen
    if not Settings.MenuOpen then
        PlayerSidebar.Visible = false
    end
end

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed then
        if input.KeyCode == Enum.KeyCode.F3 then
            toggleMenu()
        elseif input.KeyCode == Enum.KeyCode.Delete then
            pcall(function() ScreenGui:Destroy() end)
            pcall(function()
                if InfiniteJumpConnection then InfiniteJumpConnection:Disconnect() end
                if TPTool then TPTool:Destroy() end
                if SpeedConnection then SpeedConnection:Disconnect() end
                if SpectateConnection then SpectateConnection:Disconnect() end
                for _, esp in pairs(ESPObjects) do
                    for _, drawing in pairs(esp) do
                        drawing:Remove()
                    end
                end
            end)
        end
    end
end)

SettingsBtn.MouseButton1Click:Connect(toggleMenu)

-- ================================
-- MAIN LOOP
-- ================================

RunService.RenderStepped:Connect(function()
    pcall(function()
        updateESP()
    end)
end)

print("✅ LuciferX Menu V1.0 ULTIMATE - Loaded!")
print("🔥 Super Girl FE Added!")
print("✈️ FE Invincible Fly V2 Added!")
print("🎯 AIM Category Included!")
print("🎮 F3 to Toggle | DELETE to Close")
print("📋 ALL Content Visible!")
print("🚀 100% Working - No Bugs!")
