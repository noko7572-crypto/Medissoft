-- ================================================
-- MEDI&ABK HUB — Ultimate Neon Purple Edition
-- ================================================

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

local function GetGuiParent()
    local success, result = pcall(function()
        return game:GetService("CoreGui")
    end)
    if success then return result end
    return LocalPlayer:WaitForChild("PlayerGui")
end

local PlayerGui = GetGuiParent()

if PlayerGui:FindFirstChild("MediAndAbkHub") then
    PlayerGui.MediAndAbkHub:Destroy()
end

-- Глобальный конфиг
getgenv().HubConfig = {
    Key = "medicalsofts",
    Unlocked = false,
    ESP = false,
    Aimbot = false,
    AimbotFOV = 150,
    ShowFOV = true,
    NoRecoil = false,
    HeadSize = 2 -- Дефолтный размер головы (можно крутить до 3)
}

-- 🌌 СИНЕМАТИК: Экран Ввода Ключа (Blur Liquid Glass + Deep Glassmorphism)
local AuthGui = Instance.new("ScreenGui")
AuthGui.Name = "MediAndAbkHub"
AuthGui.Parent = PlayerGui
AuthGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
AuthGui.ResetOnSpawn = false

-- Размытие фона (Blur)
local BlurEffect = Instance.new("BlurEffect")
BlurEffect.Size = 0
BlurEffect.Parent = Lighting
TweenService:Create(BlurEffect, TweenInfo.new(1.5, Enum.EasingStyle.Exponential), {Size = 24}):Play()

-- Главное окно авторизации
local AuthFrame = Instance.new("Frame", AuthGui)
AuthFrame.Name = "AuthFrame"
AuthFrame.BackgroundColor3 = Color3.fromRGB(15, 10, 25)
AuthFrame.BackgroundTransparency = 1
AuthFrame.Position = UDim2.new(0.5, -175, 0.5, -110)
AuthFrame.Size = UDim2.new(0, 350, 0, 220)
AuthFrame.ClipsDescendants = true

local AuthCorner = Instance.new("UICorner", AuthFrame)
AuthCorner.CornerRadius = UDim.new(0, 16)

local AuthStroke = Instance.new("UIStroke", AuthFrame)
AuthStroke.Color = Color3.fromRGB(160, 32, 240)
AuthStroke.Transparency = 1
AuthStroke.Thickness = 2

-- Плавное восстановление (Appear Animation)
TweenService:Create(AuthFrame, TweenInfo.new(1.2, Enum.EasingStyle.Quart), {BackgroundTransparency = 0.25}):Play()
TweenService:Create(AuthStroke, TweenInfo.new(1.2, Enum.EasingStyle.Quart), {Transparency = 0.2}):Play()

-- Текстовая метка для побуквенной печати
local AuthTitle = Instance.new("TextLabel", AuthFrame)
AuthTitle.Text = ""
AuthTitle.Font = Enum.Font.GothamBold
AuthTitle.TextColor3 = Color3.fromRGB(220, 180, 255)
AuthTitle.TextSize = 20
AuthTitle.Size = UDim2.new(1, 0, 0, 40)
AuthTitle.Position = UDim2.new(0, 0, 0.15, 0)
AuthTitle.BackgroundTransparency = 1
AuthTitle.TextXAlignment = Enum.TextXAlignment.Center

-- Поле ввода ключа
local KeyInput = Instance.new("TextBox", AuthFrame)
KeyInput.Text = ""
KeyInput.PlaceholderText = "••••••••••••"
KeyInput.PlaceholderColor3 = Color3.fromRGB(100, 80, 130)
KeyInput.Font = Enum.Font.GothamSemibold
KeyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyInput.TextSize = 16
KeyInput.BackgroundColor3 = Color3.fromRGB(25, 15, 40)
KeyInput.BackgroundTransparency = 0.5
KeyInput.Size = UDim2.new(0.8, 0, 0, 45)
KeyInput.Position = UDim2.new(0.1, 0, 0.4, 0)
KeyInput.ClearTextOnFocus = false
Instance.new("UICorner", KeyInput).CornerRadius = UDim.new(0, 10)
local KeyStroke = Instance.new("UIStroke", KeyInput)
KeyStroke.Color = Color3.fromRGB(120, 20, 200)
KeyStroke.Thickness = 1.5

-- Кнопка подтверждения
local ConfirmBtn = Instance.new("TextButton", AuthFrame)
ConfirmBtn.Text = "Подтвердить!"
ConfirmBtn.Font = Enum.Font.GothamBold
ConfirmBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ConfirmBtn.TextSize = 16
ConfirmBtn.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
ConfirmBtn.Size = UDim2.new(0.8, 0, 0, 45)
ConfirmBtn.Position = UDim2.new(0.1, 0, 0.7, 0)
Instance.new("UICorner", ConfirmBtn).CornerRadius = UDim.new(0, 10)

-- Эффект печати текста "Введи ключ"
task.spawn(function()
    task.wait(0.8)
    local targetText = "Введи ключ"
    for i = 1, #targetText do
        AuthTitle.Text = string.sub(targetText, 1, i)
        task.wait(0.06)
    end
end)

ConfirmBtn.MouseEnter:Connect(function()
    TweenService:Create(ConfirmBtn, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(160, 60, 255)}):Play()
end)
ConfirmBtn.MouseLeave:Connect(function()
    TweenService:Create(ConfirmBtn, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(138, 43, 226)}):Play()
end)

local MainGui = nil

local function BuildMainHub()
    TweenService:Create(AuthFrame, TweenInfo.new(0.5), {Size = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 1}):Play()
    TweenService:Create(BlurEffect, TweenInfo.new(0.8), {Size = 0}):Play()
    task.wait(0.5)
    AuthGui:Destroy()
    if BlurEffect then BlurEffect:Destroy() end

    MainGui = Instance.new("ScreenGui")
    MainGui.Name = "MediAndAbkHubMain"
    MainGui.Parent = PlayerGui
    MainGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    MainGui.ResetOnSpawn = false

    local HubFrame = Instance.new("Frame", MainGui)
    HubFrame.Name = "HubFrame"
    HubFrame.BackgroundColor3 = Color3.fromRGB(12, 8, 20)
    HubFrame.BackgroundTransparency = 0.2
    HubFrame.Position = UDim2.new(0.5, -230, 0.5, -140)
    HubFrame.Size = UDim2.new(0, 460, 0, 280)
    HubFrame.ClipsDescendants = true
    Instance.new("UICorner", HubFrame).CornerRadius = UDim.new(0, 12)

    local HubStroke = Instance.new("UIStroke", HubFrame)
    HubStroke.Color = Color3.fromRGB(160, 32, 240)
    HubStroke.Thickness = 1.8
    HubStroke.Transparency = 0.3

    local TopBar = Instance.new("Frame", HubFrame)
    TopBar.Size = UDim2.new(1, 0, 0, 35)
    TopBar.BackgroundTransparency = 1

    local TitleLabel = Instance.new("TextLabel", TopBar)
    TitleLabel.Text = "MEDI&ABK HUB"
    TitleLabel.Font = Enum.Font.GothamBold
    TitleLabel.TextColor3 = Color3.fromRGB(200, 150, 255)
    TitleLabel.TextSize = 13
    TitleLabel.Size = UDim2.new(0, 150, 1, 0)
    TitleLabel.Position = UDim2.new(0, 15, 0, 0)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left

    local CloseBtn = Instance.new("TextButton", TopBar)
    CloseBtn.Text = "×"
    CloseBtn.Font = Enum.Font.GothamBold
    CloseBtn.TextColor3 = Color3.fromRGB(220, 100, 100)
    CloseBtn.TextSize = 18
    CloseBtn.Size = UDim2.new(0, 30, 0, 30)
    CloseBtn.Position = UDim2.new(1, -35, 0, 3)
    CloseBtn.BackgroundTransparency = 1

    local MinimizeBtn = Instance.new("TextButton", TopBar)
    MinimizeBtn.Text = "-"
    MinimizeBtn.Font = Enum.Font.GothamBold
    MinimizeBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
    MinimizeBtn.TextSize = 18
    MinimizeBtn.Size = UDim2.new(0, 30, 0, 30)
    MinimizeBtn.Position = UDim2.new(1, -70, 0, 3)
    MinimizeBtn.BackgroundTransparency = 1

    local OpenIcon = Instance.new("TextButton", MainGui)
    OpenIcon.Name = "OpenIcon"
    OpenIcon.Text = "M"
    OpenIcon.Font = Enum.Font.GothamBlack
    OpenIcon.TextColor3 = Color3.fromRGB(255, 255, 255)
    OpenIcon.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
    OpenIcon.Size = UDim2.new(0, 45, 0, 45)
    OpenIcon.Position = UDim2.new(0, 20, 0.5, -22)
    OpenIcon.Visible = false
    OpenIcon.Active = true
    OpenIcon.Draggable = true
    Instance.new("UICorner", OpenIcon).CornerRadius = UDim.new(1, 0)
    local OpenStroke = Instance.new("UIStroke", OpenIcon)
    OpenStroke.Color = Color3.fromRGB(220, 150, 255)
    OpenStroke.Thickness = 2

    CloseBtn.MouseButton1Click:Connect(function()
        TweenService:Create(HubFrame, TweenInfo.new(0.3), {Size = UDim2.new(0,0,0,0), BackgroundTransparency = 1}):Play()
        task.wait(0.3)
        MainGui:Destroy()
    end)

    local isMinimized = false
    MinimizeBtn.MouseButton1Click:Connect(function()
        isMinimized = not isMinimized
        if isMinimized then
            TweenService:Create(HubFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {Size = UDim2.new(0, 460, 0, 0)}):Play()
            task.wait(0.3)
            HubFrame.Visible = false
            OpenIcon.Visible = true
        end
    end)

    OpenIcon.MouseButton1Click:Connect(function()
        OpenIcon.Visible = false
        HubFrame.Visible = true
        TweenService:Create(HubFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {Size = UDim2.new(0, 460, 0, 280)}):Play()
        isMinimized = false
    end)

    local Sidebar = Instance.new("Frame", HubFrame)
    Sidebar.BackgroundColor3 = Color3.fromRGB(18, 12, 30)
    Sidebar.Position = UDim2.new(0, 0, 0, 35)
    Sidebar.Size = UDim2.new(0, 120, 1, -35)
    Sidebar.BackgroundTransparency = 0.5

    local SliderIndicator = Instance.new("Frame", Sidebar)
    SliderIndicator.Name = "SliderIndicator"
    SliderIndicator.BackgroundColor3 = Color3.fromRGB(180, 50, 255)
    SliderIndicator.Size = UDim2.new(0, 3, 0, 35)
    SliderIndicator.Position = UDim2.new(1, -3, 0, 15)
    Instance.new("UICorner", SliderIndicator).CornerRadius = UDim.new(1, 0)
    local IndicatorGlow = Instance.new("UIStroke", SliderIndicator)
    IndicatorGlow.Color = Color3.fromRGB(220, 130, 255)
    IndicatorGlow.Thickness = 2

    local Container = Instance.new("Frame", HubFrame)
    Container.BackgroundTransparency = 1
    Container.Position = UDim2.new(0, 130, 0, 45)
    Container.Size = UDim2.new(1, -140, 1, -55)

    local TabButtonsList = {}
    local PagesList = {}

    local function CreateTab(name, posY)
        local TabBtn = Instance.new("TextButton", Sidebar)
        TabBtn.Text = name
        TabBtn.Font = Enum.Font.GothamSemibold
        TabBtn.TextColor3 = Color3.fromRGB(160, 140, 190)
        TabBtn.TextSize = 13
        TabBtn.BackgroundColor3 = Color3.fromRGB(0,0,0)
        TabBtn.BackgroundTransparency = 1
        TabBtn.Size = UDim2.new(1, 0, 0, 35)
        TabBtn.Position = UDim2.new(0, 0, 0, posY)

        local Page = Instance.new("ScrollingFrame", Container)
        Page.Size = UDim2.new(1, 0, 1, 0)
        Page.BackgroundTransparency = 1
        Page.Visible = false
        Page.ScrollBarThickness = 2
        Page.BorderSizePixel = 0
        
        local UIList = Instance.new("UIListLayout", Page)
        UIList.Padding = UDim.new(0, 8)

        TabBtn.MouseButton1Click:Connect(function()
            for _, p in pairs(PagesList) do p.Visible = false end
            for _, b in pairs(TabButtonsList) do
                TweenService:Create(b, TweenInfo.new(0.4), {TextColor3 = Color3.fromRGB(160, 140, 190)}):Play()
            end
            
            Page.Visible = true
            TweenService:Create(TabBtn, TweenInfo.new(0.4), {TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
            
            TweenService:Create(SliderIndicator, TweenInfo.new(0.55, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                Position = UDim2.new(1, -3, 0, posY)
            }):Play()
        end)

        table.insert(TabButtonsList, TabBtn)
        table.insert(PagesList, Page)
        return Page
    end

    local LegitTab = CreateTab("Legit", 15)
    local VisualsTab = CreateTab("Visuals", 55)
    local SettingsTab = CreateTab("Settings", 95)

    PagesList[1].Visible = true
    TabButtonsList[1].TextColor3 = Color3.fromRGB(255, 255, 255)

    local function CreateSwitch(parentTab, text, configKey)
        local Card = Instance.new("Frame", parentTab)
        Card.BackgroundColor3 = Color3.fromRGB(22, 14, 38)
        Card.BackgroundTransparency = 0.4
        Card.Size = UDim2.new(1, -10, 0, 42)
        Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 8)

        local Label = Instance.new("TextLabel", Card)
        Label.Text = text
        Label.Font = Enum.Font.GothamMedium
        Label.TextColor3 = Color3.fromRGB(210, 190, 240)
        Label.Size = UDim2.new(0.7, 0, 1, 0)
        Label.Position = UDim2.new(0, 12, 0, 0)
        Label.BackgroundTransparency = 1
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.TextSize = 13

        local ToggleBtn = Instance.new("TextButton", Card)
        ToggleBtn.Text = ""
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(40, 25, 65)
        ToggleBtn.Size = UDim2.new(0, 42, 0, 22)
        ToggleBtn.Position = UDim2.new(1, -55, 0.5, -11)
        Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(1, 0)

        local Indicator = Instance.new("Frame", ToggleBtn)
        Indicator.BackgroundColor3 = Color3.fromRGB(200, 160, 255)
        Indicator.Size = UDim2.new(0, 16, 0, 16)
        Indicator.Position = UDim2.new(0, 3, 0.5, -8)
        Instance.new("UICorner", Indicator).CornerRadius = UDim.new(1, 0)

        ToggleBtn.MouseButton1Click:Connect(function()
            getgenv().HubConfig[configKey] = not getgenv().HubConfig[configKey]
            local state = getgenv().HubConfig[configKey]

            if state then
                TweenService:Create(ToggleBtn, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(138, 43, 226)}):Play()
                TweenService:Create(Indicator, TweenInfo.new(0.3), {Position = UDim2.new(1, -19, 0.5, -8)}):Play()
            else
                TweenService:Create(ToggleBtn, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(40, 25, 65)}):Play()
                TweenService:Create(Indicator, TweenInfo.new(0.3), {Position = UDim2.new(0, 3, 0.5, -8)}):Play()
            end
        end)
    end

    -- Слайдер для регулировки размера головы до 3
    local function CreateSlider(parentTab, text, configKey, min, max, step)
        local Card = Instance.new("Frame", parentTab)
        Card.BackgroundColor3 = Color3.fromRGB(22, 14, 38)
        Card.BackgroundTransparency = 0.4
        Card.Size = UDim2.new(1, -10, 0, 55)
        Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 8)

        local Label = Instance.new("TextLabel", Card)
        Label.Text = text .. ": " .. getgenv().HubConfig[configKey]
        Label.Font = Enum.Font.GothamMedium
        Label.TextColor3 = Color3.fromRGB(210, 190, 240)
        Label.Size = UDim2.new(1, -30, 0, 25)
        Label.Position = UDim2.new(0, 12, 0, 4)
        Label.BackgroundTransparency = 1
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.TextSize = 13

        local MinusBtn = Instance.new("TextButton", Card)
        MinusBtn.Text = "-"
        MinusBtn.BackgroundColor3 = Color3.fromRGB(50, 30, 80)
        MinusBtn.Size = UDim2.new(0, 35, 0, 22)
        MinusBtn.Position = UDim2.new(1, -85, 0, 30)
        MinusBtn.TextColor3 = Color3.new(1, 1, 1)
        Instance.new("UICorner", MinusBtn).CornerRadius = UDim.new(0, 5)

        local PlusBtn = Instance.new("TextButton", Card)
        PlusBtn.Text = "+"
        PlusBtn.BackgroundColor3 = Color3.fromRGB(50, 30, 80)
        PlusBtn.Size = UDim2.new(0, 35, 0, 22)
        PlusBtn.Position = UDim2.new(1, -45, 0, 30)
        PlusBtn.TextColor3 = Color3.new(1, 1, 1)
        Instance.new("UICorner", PlusBtn).CornerRadius = UDim.new(0, 5)

        PlusBtn.MouseButton1Click:Connect(function()
            if getgenv().HubConfig[configKey] < max then
                getgenv().HubConfig[configKey] = math.round((getgenv().HubConfig[configKey] + step) * 10) / 10
                Label.Text = text .. ": " .. getgenv().HubConfig[configKey]
            end
        end)

        MinusBtn.MouseButton1Click:Connect(function()
            if getgenv().HubConfig[configKey] > min then
                getgenv().HubConfig[configKey] = math.round((getgenv().HubConfig[configKey] - step) * 10) / 10
                Label.Text = text .. ": " .. getgenv().HubConfig[configKey]
            end
        end)
    end

    CreateSwitch(LegitTab, "Aimbot (Smart Lock)", "Aimbot")
    CreateSlider(LegitTab, "Head Size (Max 3)", "HeadSize", 1, 3, 0.1)
    CreateSwitch(LegitTab, "No Recoil", "NoRecoil")
    CreateSwitch(VisualsTab, "ESP (Neon Outline)", "ESP")

    RunService.RenderStepped:Connect(function()
        if not getgenv().FOVCircleObj then
            local c = Drawing.new("Circle")
            c.Thickness = 1.5
            c.NumSides = 40
            c.Filled = false
            c.Color = Color3.fromRGB(160, 32, 240)
            getgenv().FOVCircleObj = c
        end
        
        local fovC = getgenv().FOVCircleObj
        if fovC then
            fovC.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
            fovC.Radius = getgenv().HubConfig.AimbotFOV
            fovC.Visible = getgenv().HubConfig.Aimbot and getgenv().HubConfig.ShowFOV
        end

        -- Кастомный безопасный размер головы (до 3)
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                local head = player.Character:FindFirstChild("Head")
                if head then
                    local isEnemy = not player.Team or player.Team ~= LocalPlayer.Team
                    if isEnemy then
                        head.Size = Vector3.new(getgenv().HubConfig.HeadSize, getgenv().HubConfig.HeadSize, getgenv().HubConfig.HeadSize)
                        head.CanCollide = false
                    end
                end
            end
        end

        if getgenv().HubConfig.Aimbot then
            local closestTarget = nil
            local shortestDist = getgenv().HubConfig.AimbotFOV
            local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character then
                    if not player.Team or player.Team ~= LocalPlayer.Team then
                        local head = player.Character:FindFirstChild("Head")
                        local hum = player.Character:FindFirstChildOfClass("Humanoid")
                        if head and hum and hum.Health > 0 then
                            local screenPos, onScreen = Camera:WorldToViewportPoint(head.Position)
                            if onScreen then
                                local dist = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
                                if dist < shortestDist then
                                    shortestDist = dist
                                    closestTarget = head
                                end
                            end
                        end
                    end
                end
            end

            if closestTarget then
                local targetCF = CFrame.new(Camera.CFrame.Position, closestTarget.Position)
                Camera.CFrame = Camera.CFrame:Lerp(targetCF, 0.3)
            end
        end

        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                local char = player.Character
                local isEnemy = not player.Team or player.Team ~= LocalPlayer.Team

                if getgenv().HubConfig.ESP and isEnemy then
                    if not char:FindFirstChild("MediESP") then
                        local bb = Instance.new("BillboardGui", char)
                        bb.Name = "MediESP"
                        bb.Size = UDim2.new(4, 0, 5.5, 0)
                        bb.AlwaysOnTop = true
                        local box = Instance.new("Frame", bb)
                        box.Size = UDim2.new(1, 0, 1, 0)
                        box.BackgroundTransparency = 1
                        local st = Instance.new("UIStroke", box)
                        st.Color = Color3.fromRGB(160, 32, 240)
                        st.Thickness = 2
                    end
                elseif char:FindFirstChild("MediESP") then
                    char.MediESP:Destroy()
                end
            end
        end
    end)
end

ConfirmBtn.MouseButton1Click:Connect(function()
    if KeyInput.Text == getgenv().HubConfig.Key then
        TweenService:Create(ConfirmBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(50, 205, 50)}):Play()
        ConfirmBtn.Text = "Успешно! 🔓"
        task.wait(0.4)
        BuildMainHub()
    else
        local originalPos = AuthFrame.Position
        for i = 1, 3 do
            TweenService:Create(AuthFrame, TweenInfo.new(0.05), {Position = originalPos + UDim2.new(0, -8, 0, 0)}):Play()
            task.wait(0.05)
            TweenService:Create(AuthFrame, TweenInfo.new(0.05), {Position = originalPos + UDim2.new(0, 8, 0, 0)}):Play()
            task.wait(0.05)
        end
        TweenService:Create(AuthFrame, TweenInfo.new(0.05), {Position = originalPos}):Play()
        KeyInput.Text = ""
        KeyInput.PlaceholderText = "Неверный ключ! ❌"
    end
end)
