-- Professional GUI Hub v4.0 FIXED - TEIL 1/3
-- WICHTIG: Diese Version behebt alle Probleme!

print("📦 Loading FIXED Part 1/3...")

-- Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Variables
_G.HubVars = _G.HubVars or {}
local vars = _G.HubVars
vars.esp = {name=false, health=false, team=false, distance=false, box=false, tracers=false}
vars.fly = false
vars.flySpeed = 100
vars.vehicleFly = false
vars.noclip = false
vars.walkFling = false
vars.vehicleSteal = false
vars.busAutoFarm = false
vars.lkwAutoFarm = false
vars.selectedPlayer = nil
vars.currentSpeed = 16
vars.connections = {}
vars.currentVehicleSpeed = 50

-- Zones
vars.busZones = {
    Vector3.new(145.8, 5.8, 529.8),
    Vector3.new(283.7, 4.2, 113.8),
    Vector3.new(284.4, 4.2, -415.5),
    Vector3.new(561.1, 4.2, -366.6),
    Vector3.new(8.1, 4.2, -247.2),
    Vector3.new(-574.1, 4.2, -61.0),
    Vector3.new(-357.2, 4.2, 235.8),
    Vector3.new(-171.1, 4.2, 26.6)
}

vars.lkwZones = {
    Vector3.new(-383.5, 1.7, 324.7),
    Vector3.new(925.1, 1.7, 106.1),
    Vector3.new(-21.7, 1.7, -1827.5),
    Vector3.new(373.2, 1.7, -1813.9),
    Vector3.new(592.2, 1.9, 369.7)
}

vars.teleportData = {
    {name = "🚌 Bus Job", pos = Vector3.new(-32.5, 4.5, -477.0)},
    {name = "🚚 LKW Job", pos = Vector3.new(987.3, 4.5, -439.5)},
    {name = "🏪 Autohaus", pos = Vector3.new(-264.9, 4.5, 348.6)},
    {name = "🏦 Bank", pos = Vector3.new(209.0, 4.5, 330.2)},
    {name = "⚓ Hafen", pos = Vector3.new(936.0, 4.2, -27.5)},
    {name = "⛽ Tankstelle", pos = Vector3.new(41.2, 4.2, -1844.2)},
    {name = "🎆 Silvester", pos = Vector3.new(76.7, 4.4, -1885.8)},
    {name = "🔧 Tuning", pos = Vector3.new(-92.2, 5.3, -2002.6)},
    {name = "⚽ Fußball", pos = Vector3.new(62.2, 4.4, -1626.2)},
    {name = "🏥 Krankenhaus", pos = Vector3.new(388.7, 4.5, -1939.6)},
    {name = "👮 Polizei", pos = Vector3.new(549.4, 4.2, -85.9)}
}

-- Create GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ProfessionalHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PlayerGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 800, 0, 550)
MainFrame.Position = UDim2.new(0.5, -400, 0.5, -275)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

-- TopBar
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 45)
TopBar.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
TopBar.BorderSizePixel = 0
TopBar.Parent = MainFrame

local TopBarCorner = Instance.new("UICorner")
TopBarCorner.CornerRadius = UDim.new(0, 12)
TopBarCorner.Parent = TopBar

local TopBarFix = Instance.new("Frame")
TopBarFix.Size = UDim2.new(1, 0, 0, 12)
TopBarFix.Position = UDim2.new(0, 0, 1, -12)
TopBarFix.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
TopBarFix.BorderSizePixel = 0
TopBarFix.Parent = TopBar

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0.6, 0, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "🎮 Hub v4.0 FIXED"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 18
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 35, 0, 35)
CloseButton.Position = UDim2.new(1, -40, 0, 5)
CloseButton.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
CloseButton.BorderSizePixel = 0
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextSize = 18
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Parent = TopBar

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 8)
CloseCorner.Parent = CloseButton

CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

local MinimizeButton = Instance.new("TextButton")
MinimizeButton.Size = UDim2.new(0, 35, 0, 35)
MinimizeButton.Position = UDim2.new(1, -80, 0, 5)
MinimizeButton.BackgroundColor3 = Color3.fromRGB(70, 130, 230)
MinimizeButton.BorderSizePixel = 0
MinimizeButton.Text = "-"
MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeButton.TextSize = 20
MinimizeButton.Font = Enum.Font.GothamBold
MinimizeButton.Parent = TopBar

local MinimizeCorner = Instance.new("UICorner")
MinimizeCorner.CornerRadius = UDim.new(0, 8)
MinimizeCorner.Parent = MinimizeButton

local minimized = false
MinimizeButton.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        TweenService:Create(MainFrame, TweenInfo.new(0.3), {Size = UDim2.new(0, 800, 0, 45)}):Play()
        MinimizeButton.Text = "+"
    else
        TweenService:Create(MainFrame, TweenInfo.new(0.3), {Size = UDim2.new(0, 800, 0, 550)}):Play()
        MinimizeButton.Text = "-"
    end
end)

-- Dragging
local dragging, dragInput, dragStart, startPos

TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

RunService.Heartbeat:Connect(function()
    if dragging and dragInput then
        local delta = dragInput.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- Panels
local LeftPanel = Instance.new("Frame")
LeftPanel.Size = UDim2.new(0, 180, 1, -55)
LeftPanel.Position = UDim2.new(0, 10, 0, 50)
LeftPanel.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
LeftPanel.BorderSizePixel = 0
LeftPanel.Parent = MainFrame

local LeftCorner = Instance.new("UICorner")
LeftCorner.CornerRadius = UDim.new(0, 10)
LeftCorner.Parent = LeftPanel

local RightPanel = Instance.new("Frame")
RightPanel.Size = UDim2.new(0, 590, 1, -55)
RightPanel.Position = UDim2.new(0, 200, 0, 50)
RightPanel.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
RightPanel.BorderSizePixel = 0
RightPanel.Parent = MainFrame

local RightCorner = Instance.new("UICorner")
RightCorner.CornerRadius = UDim.new(0, 10)
RightCorner.Parent = RightPanel

-- Button Creation
local function createButton(text, position, parent)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 40)
    button.Position = UDim2.new(0, 10, 0, position)
    button.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
    button.BorderSizePixel = 0
    button.Text = text
    button.TextColor3 = Color3.fromRGB(200, 200, 200)
    button.TextSize = 13
    button.Font = Enum.Font.GothamMedium
    button.Parent = parent
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = button
    
    return button
end

local buttons = {
    createButton("👁 Visual", 10, LeftPanel),
    createButton("🌐 Server", 55, LeftPanel),
    createButton("🎮 Player", 100, LeftPanel),
    createButton("👥 Others", 145, LeftPanel),
    createButton("🚗 Vehicle", 190, LeftPanel),
    createButton("📍 Teleport", 235, LeftPanel),
    createButton("🤖 AutoFarm", 280, LeftPanel),
    createButton("🎁 Items", 325, LeftPanel),
    createButton("💰 Stats", 370, LeftPanel),
    createButton("⚙ Misc", 415, LeftPanel)
}

local function createContentFrame(name)
    local frame = Instance.new("ScrollingFrame")
    frame.Name = name .. "Frame"
    frame.Size = UDim2.new(1, -20, 1, -20)
    frame.Position = UDim2.new(0, 10, 0, 10)
    frame.BackgroundTransparency = 1
    frame.BorderSizePixel = 0
    frame.ScrollBarThickness = 6
    frame.ScrollBarImageColor3 = Color3.fromRGB(70, 130, 230)
    frame.Visible = false
    frame.CanvasSize = UDim2.new(0, 0, 0, 0)
    frame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    frame.Parent = RightPanel
    
    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 10)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = frame
    
    return frame
end

local visualFrame = createContentFrame("Visual")
local serverFrame = createContentFrame("Server")
local playerFrame = createContentFrame("Player")
local othersFrame = createContentFrame("Others")
local vehicleFrame = createContentFrame("Vehicle")
local teleportFrame = createContentFrame("Teleport")
local autoFarmFrame = createContentFrame("AutoFarm")
local itemsFrame = createContentFrame("Items")
local statsFrame = createContentFrame("Stats")
local miscFrame = createContentFrame("Misc")

_G.HubVars.frames = {visualFrame, serverFrame, playerFrame, othersFrame, vehicleFrame, teleportFrame, autoFarmFrame, itemsFrame, statsFrame, miscFrame}

-- Frame Switching
for i, button in ipairs(buttons) do
    button.MouseButton1Click:Connect(function()
        for _, frame in ipairs(_G.HubVars.frames) do
            frame.Visible = false
        end
        _G.HubVars.frames[i].Visible = true
        
        for _, btn in ipairs(buttons) do
            btn.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
        end
        button.BackgroundColor3 = Color3.fromRGB(70, 130, 230)
    end)
end

visualFrame.Visible = true
buttons[1].BackgroundColor3 = Color3.fromRGB(70, 130, 230)

-- UI Helper Functions
_G.HubVars.createSection = function(parent, text)
    local section = Instance.new("Frame")
    section.Size = UDim2.new(1, 0, 0, 35)
    section.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    section.BorderSizePixel = 0
    section.Parent = parent
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = section
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -20, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(70, 130, 230)
    label.TextSize = 16
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = section
end

_G.HubVars.createToggle = function(parent, text, callback)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, 0, 0, 40)
    container.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    container.BorderSizePixel = 0
    container.Parent = parent
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = container
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.7, 0, 1, 0)
    label.Position = UDim2.new(0, 15, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(220, 220, 220)
    label.TextSize = 14
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = container
    
    local toggle = Instance.new("TextButton")
    toggle.Size = UDim2.new(0, 50, 0, 25)
    toggle.Position = UDim2.new(1, -60, 0.5, -12.5)
    toggle.BackgroundColor3 = Color3.fromRGB(60, 60, 75)
    toggle.BorderSizePixel = 0
    toggle.Text = ""
    toggle.Parent = container
    
    local toggleCorner = Instance.new("UICorner")
    toggleCorner.CornerRadius = UDim.new(1, 0)
    toggleCorner.Parent = toggle
    
    local indicator = Instance.new("Frame")
    indicator.Size = UDim2.new(0, 21, 0, 21)
    indicator.Position = UDim2.new(0, 2, 0.5, -10.5)
    indicator.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
    indicator.BorderSizePixel = 0
    indicator.Parent = toggle
    
    local indicatorCorner = Instance.new("UICorner")
    indicatorCorner.CornerRadius = UDim.new(1, 0)
    indicatorCorner.Parent = indicator
    
    local enabled = false
    toggle.MouseButton1Click:Connect(function()
        enabled = not enabled
        if enabled then
            TweenService:Create(toggle, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(70, 130, 230)}):Play()
            TweenService:Create(indicator, TweenInfo.new(0.2), {Position = UDim2.new(1, -23, 0.5, -10.5)}):Play()
        else
            TweenService:Create(toggle, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(60, 60, 75)}):Play()
            TweenService:Create(indicator, TweenInfo.new(0.2), {Position = UDim2.new(0, 2, 0.5, -10.5)}):Play()
        end
        callback(enabled)
    end)
end

_G.HubVars.createSlider = function(parent, text, min, max, default, callback)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, 0, 0, 60)
    container.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    container.BorderSizePixel = 0
    container.Parent = parent
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = container
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.7, 0, 0, 25)
    label.Position = UDim2.new(0, 15, 0, 5)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(220, 220, 220)
    label.TextSize = 14
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = container
    
    local valueLabel = Instance.new("TextLabel")
    valueLabel.Size = UDim2.new(0.3, 0, 0, 25)
    valueLabel.Position = UDim2.new(0.7, 0, 0, 5)
    valueLabel.BackgroundTransparency = 1
    valueLabel.Text = tostring(default)
    valueLabel.TextColor3 = Color3.fromRGB(70, 130, 230)
    valueLabel.TextSize = 14
    valueLabel.Font = Enum.Font.GothamBold
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right
    valueLabel.Parent = container
    
    local sliderBack = Instance.new("Frame")
    sliderBack.Size = UDim2.new(1, -30, 0, 6)
    sliderBack.Position = UDim2.new(0, 15, 1, -20)
    sliderBack.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
    sliderBack.BorderSizePixel = 0
    sliderBack.Parent = container
    
    local sliderCorner = Instance.new("UICorner")
    sliderCorner.CornerRadius = UDim.new(1, 0)
    sliderCorner.Parent = sliderBack
    
    local sliderFill = Instance.new("Frame")
    sliderFill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    sliderFill.BackgroundColor3 = Color3.fromRGB(70, 130, 230)
    sliderFill.BorderSizePixel = 0
    sliderFill.Parent = sliderBack
    
    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(1, 0)
    fillCorner.Parent = sliderFill
    
    local dragging = false
    sliderBack.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    RunService.RenderStepped:Connect(function()
        if dragging then
            local mousePos = UserInputService:GetMouseLocation().X
            local sliderPos = sliderBack.AbsolutePosition.X
            local sliderSize = sliderBack.AbsoluteSize.X
            local percent = math.clamp((mousePos - sliderPos) / sliderSize, 0, 1)
            local value = math.floor(min + (max - min) * percent)
            
            sliderFill.Size = UDim2.new(percent, 0, 1, 0)
            valueLabel.Text = tostring(value)
            callback(value)
        end
    end)
end

_G.HubVars.createButton = function(parent, text, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 40)
    button.BackgroundColor3 = Color3.fromRGB(70, 130, 230)
    button.BorderSizePixel = 0
    button.Text = text
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Parent = parent
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = button
    
    button.MouseButton1Click:Connect(callback)
end

print("✅ FIXED Part 1/3 loaded! Run Part 2 next!")

-- Professional GUI Hub v4.0 FIXED - TEIL 2/3
-- WICHTIG: Führe Teil 1 zuerst aus!

print("📦 Loading FIXED Part 2/3...")

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

local vars = _G.HubVars
local createSection = vars.createSection
local createToggle = vars.createToggle
local createSlider = vars.createSlider
local createButton = vars.createButton

local visualFrame = vars.frames[1]
local serverFrame = vars.frames[2]
local playerFrame = vars.frames[3]
local othersFrame = vars.frames[4]
local vehicleFrame = vars.frames[5]

-- Helper: Get Current Vehicle (FIXED)
local function getCurrentVehicle()
    if LocalPlayer.Character then
        local humanoid = LocalPlayer.Character:FindFirstChild("Humanoid")
        if humanoid and humanoid.SeatPart then
            local seat = humanoid.SeatPart
            if seat:IsA("VehicleSeat") or seat:IsA("Seat") then
                -- Suche das Fahrzeug-Model
                local vehicle = seat.Parent
                return vehicle
            end
        end
    end
    return nil
end

-- Helper: Find Player's Vehicle (FIXED)
local function findPlayerVehicle()
    -- Suche nach Vehicle mit Owner Value
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("VehicleSeat") then
            local vehicle = obj.Parent
            if vehicle:FindFirstChild("Owner") then
                if vehicle.Owner.Value == LocalPlayer or vehicle.Owner.Value == LocalPlayer.Name then
                    return vehicle
                end
            end
        end
    end
    return nil
end

-- ESP Functions
local function removeESP(player, espType)
    if player.Character and player.Character:FindFirstChild("Head") then
        local esp = player.Character.Head:FindFirstChild(espType .. "ESP")
        if esp then esp:Destroy() end
    end
end

local function createESP(player)
    if not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") then return end
    
    local hrp = player.Character.HumanoidRootPart
    local head = player.Character:FindFirstChild("Head")
    
    if vars.esp.name and head and not head:FindFirstChild("NameESP") then
        local billboard = Instance.new("BillboardGui")
        billboard.Name = "NameESP"
        billboard.Size = UDim2.new(0, 200, 0, 50)
        billboard.StudsOffset = Vector3.new(0, 4, 0)
        billboard.AlwaysOnTop = true
        billboard.Parent = head
        
        local nameLabel = Instance.new("TextLabel")
        nameLabel.Size = UDim2.new(1, 0, 1, 0)
        nameLabel.BackgroundTransparency = 1
        nameLabel.Text = player.Name
        nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        nameLabel.TextStrokeTransparency = 0
        nameLabel.TextSize = 14
        nameLabel.Font = Enum.Font.GothamBold
        nameLabel.Parent = billboard
    end
    
    if vars.esp.health and head and not head:FindFirstChild("HealthESP") then
        local billboard = Instance.new("BillboardGui")
        billboard.Name = "HealthESP"
        billboard.Size = UDim2.new(0, 200, 0, 30)
        billboard.StudsOffset = Vector3.new(0, 2.5, 0)
        billboard.AlwaysOnTop = true
        billboard.Parent = head
        
        local healthLabel = Instance.new("TextLabel")
        healthLabel.Size = UDim2.new(1, 0, 1, 0)
        healthLabel.BackgroundTransparency = 1
        healthLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
        healthLabel.TextStrokeTransparency = 0
        healthLabel.TextSize = 12
        healthLabel.Font = Enum.Font.Gotham
        healthLabel.Parent = billboard
        
        local humanoid = player.Character:FindFirstChild("Humanoid")
        if humanoid then
            healthLabel.Text = "HP: " .. math.floor(humanoid.Health)
            humanoid:GetPropertyChangedSignal("Health"):Connect(function()
                healthLabel.Text = "HP: " .. math.floor(humanoid.Health)
            end)
        end
    end
    
    if vars.esp.distance and head and not head:FindFirstChild("DistanceESP") then
        local billboard = Instance.new("BillboardGui")
        billboard.Name = "DistanceESP"
        billboard.Size = UDim2.new(0, 200, 0, 30)
        billboard.StudsOffset = Vector3.new(0, 0.5, 0)
        billboard.AlwaysOnTop = true
        billboard.Parent = head
        
        local distLabel = Instance.new("TextLabel")
        distLabel.Size = UDim2.new(1, 0, 1, 0)
        distLabel.BackgroundTransparency = 1
        distLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
        distLabel.TextStrokeTransparency = 0
        distLabel.TextSize = 12
        distLabel.Font = Enum.Font.Gotham
        distLabel.Parent = billboard
        
        RunService.RenderStepped:Connect(function()
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                local dist = (LocalPlayer.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
                distLabel.Text = math.floor(dist) .. " studs"
            end
        end)
    end
    
    if vars.esp.box and not hrp:FindFirstChild("BoxESP") then
        local box = Instance.new("BoxHandleAdornment")
        box.Name = "BoxESP"
        box.Size = player.Character:GetExtentsSize()
        box.Color3 = Color3.fromRGB(255, 0, 0)
        box.Transparency = 0.7
        box.AlwaysOnTop = true
        box.ZIndex = 1
        box.Adornee = hrp
        box.Parent = hrp
    end
end

-- VISUAL FRAME
createSection(visualFrame, "🎯 ESP Options")

createToggle(visualFrame, "Player Names", function(enabled)
    vars.esp.name = enabled
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            if enabled then createESP(player) else removeESP(player, "Name") end
        end
    end
end)

createToggle(visualFrame, "Health Display", function(enabled)
    vars.esp.health = enabled
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            if enabled then createESP(player) else removeESP(player, "Health") end
        end
    end
end)

createToggle(visualFrame, "Distance Display", function(enabled)
    vars.esp.distance = enabled
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            if enabled then createESP(player) else removeESP(player, "Distance") end
        end
    end
end)

createToggle(visualFrame, "Box ESP", function(enabled)
    vars.esp.box = enabled
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            if enabled then createESP(player) else
                if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                    local box = player.Character.HumanoidRootPart:FindFirstChild("BoxESP")
                    if box then box:Destroy() end
                end
            end
        end
    end
end)

createSection(visualFrame, "🌟 Visual Effects")

createToggle(visualFrame, "Full Bright", function(enabled)
    if enabled then
        Lighting.Brightness = 2
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 100000
    else
        Lighting.Brightness = 1
        Lighting.GlobalShadows = true
    end
end)

-- SERVER FRAME
createSection(serverFrame, "📊 Server Information")

local serverInfoLabel = Instance.new("TextLabel")
serverInfoLabel.Size = UDim2.new(1, 0, 0, 250)
serverInfoLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
serverInfoLabel.BorderSizePixel = 0
serverInfoLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
serverInfoLabel.TextSize = 13
serverInfoLabel.Font = Enum.Font.Gotham
serverInfoLabel.TextXAlignment = Enum.TextXAlignment.Left
serverInfoLabel.TextYAlignment = Enum.TextYAlignment.Top
serverInfoLabel.Parent = serverFrame

local serverCorner = Instance.new("UICorner")
serverCorner.CornerRadius = UDim.new(0, 8)
serverCorner.Parent = serverInfoLabel

local serverPadding = Instance.new("UIPadding")
serverPadding.PaddingLeft = UDim.new(0, 15)
serverPadding.PaddingTop = UDim.new(0, 15)
serverPadding.Parent = serverInfoLabel

local function updateServerInfo()
    local info = "📊 SERVER INFO\n\n"
    info = info .. "Players: " .. #Players:GetPlayers() .. "/" .. Players.MaxPlayers .. "\n"
    info = info .. "Job ID: " .. game.JobId .. "\n"
    info = info .. "Place ID: " .. game.PlaceId .. "\n"
    info = info .. "Creator ID: " .. game.CreatorId .. "\n\n"
    info = info .. "👥 PLAYER LIST:\n"
    
    for _, player in ipairs(Players:GetPlayers()) do
        local isDev = player.UserId == game.CreatorId and " [DEV]" or ""
        info = info .. "• " .. player.Name .. isDev .. "\n"
    end
    
    serverInfoLabel.Text = info
end

updateServerInfo()
Players.PlayerAdded:Connect(updateServerInfo)
Players.PlayerRemoving:Connect(updateServerInfo)

-- PLAYER FRAME
createSection(playerFrame, "🏃 Movement")

createSlider(playerFrame, "Walk Speed", 16, 200, 16, function(value)
    vars.currentSpeed = value
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = value
    end
end)

LocalPlayer.CharacterAdded:Connect(function(char)
    wait(0.5)
    if char:FindFirstChild("Humanoid") then
        char.Humanoid.WalkSpeed = vars.currentSpeed
    end
end)

createToggle(playerFrame, "Noclip", function(enabled)
    vars.noclip = enabled
    if enabled then
        vars.connections.noclip = RunService.Stepped:Connect(function()
            if LocalPlayer.Character then
                for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    else
        if vars.connections.noclip then
            vars.connections.noclip:Disconnect()
        end
    end
end)

createToggle(playerFrame, "Player Fly", function(enabled)
    vars.fly = enabled
    
    if enabled then
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = LocalPlayer.Character.HumanoidRootPart
            
            local bv = Instance.new("BodyVelocity")
            bv.Name = "FlyBV"
            bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
            bv.Velocity = Vector3.new(0, 0, 0)
            bv.Parent = hrp
            
            local bg = Instance.new("BodyGyro")
            bg.Name = "FlyBG"
            bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
            bg.P = 9e4
            bg.Parent = hrp
            
            vars.connections.fly = RunService.RenderStepped:Connect(function()
                if vars.fly and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                    local hrp = LocalPlayer.Character.HumanoidRootPart
                    local camera = workspace.CurrentCamera
                    local bv = hrp:FindFirstChild("FlyBV")
                    local bg = hrp:FindFirstChild("FlyBG")
                    
                    if not bv or not bg then return end
                    
                    local moveDirection = Vector3.new(0, 0, 0)
                    
                    if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                        moveDirection = moveDirection + (camera.CFrame.LookVector * vars.flySpeed)
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                        moveDirection = moveDirection - (camera.CFrame.LookVector * vars.flySpeed)
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                        moveDirection = moveDirection - (camera.CFrame.RightVector * vars.flySpeed)
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                        moveDirection = moveDirection + (camera.CFrame.RightVector * vars.flySpeed)
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                        moveDirection = moveDirection + Vector3.new(0, vars.flySpeed, 0)
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                        moveDirection = moveDirection - Vector3.new(0, vars.flySpeed, 0)
                    end
                    
                    bv.Velocity = moveDirection
                    bg.CFrame = camera.CFrame
                end
            end)
        end
    else
        if vars.connections.fly then vars.connections.fly:Disconnect() end
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = LocalPlayer.Character.HumanoidRootPart
            if hrp:FindFirstChild("FlyBV") then hrp.FlyBV:Destroy() end
            if hrp:FindFirstChild("FlyBG") then hrp.FlyBG:Destroy() end
        end
    end
end)

createSlider(playerFrame, "Fly Speed", 50, 500, 100, function(value)
    vars.flySpeed = value
end)

createSection(playerFrame, "💥 Combat")

createToggle(playerFrame, "Walk Fling", function(enabled)
    vars.walkFling = enabled
    
    if enabled then
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = LocalPlayer.Character.HumanoidRootPart
            
            local bv = Instance.new("BodyVelocity")
            bv.Name = "WalkFlingBV"
            bv.MaxForce = Vector3.new(9e9, 0, 9e9)
            bv.Velocity = Vector3.new(0, 0, 0)
            bv.Parent = hrp
            
            vars.connections.walkFling = RunService.Heartbeat:Connect(function()
                if vars.walkFling and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                    local hrp = LocalPlayer.Character.HumanoidRootPart
                    local humanoid = LocalPlayer.Character:FindFirstChild("Humanoid")
                    local bv = hrp:FindFirstChild("WalkFlingBV")
                    
                    if humanoid and bv and humanoid.MoveVector.Magnitude > 0 then
                        bv.Velocity = humanoid.MoveVector * 150
                    elseif bv then
                        bv.Velocity = Vector3.new(0, 0, 0)
                    end
                end
            end)
        end
    else
        if vars.connections.walkFling then vars.connections.walkFling:Disconnect() end
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local bv = LocalPlayer.Character.HumanoidRootPart:FindFirstChild("WalkFlingBV")
            if bv then bv:Destroy() end
        end
    end
end)

-- OTHERS FRAME
createSection(othersFrame, "👥 Player Selection")

local function createDropdown(parent, text, callback)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, 0, 0, 45)
    container.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    container.BorderSizePixel = 0
    container.Parent = parent
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = container
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.4, 0, 1, 0)
    label.Position = UDim2.new(0, 15, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(220, 220, 220)
    label.TextSize = 14
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = container
    
    local dropdown = Instance.new("TextButton")
    dropdown.Size = UDim2.new(0.55, -15, 0, 35)
    dropdown.Position = UDim2.new(0.45, 0, 0.5, -17.5)
    dropdown.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
    dropdown.BorderSizePixel = 0
    dropdown.Text = "Select Player"
    dropdown.TextColor3 = Color3.fromRGB(200, 200, 200)
    dropdown.TextSize = 12
    dropdown.Font = Enum.Font.Gotham
    dropdown.Parent = container
    
    local dropCorner = Instance.new("UICorner")
    dropCorner.CornerRadius = UDim.new(0, 6)
    dropCorner.Parent = dropdown
    
    local optionsList = Instance.new("ScrollingFrame")
    optionsList.Size = UDim2.new(1, 0, 0, 180)
    optionsList.Position = UDim2.new(0, 0, 1, 5)
    optionsList.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
    optionsList.BorderSizePixel = 0
    optionsList.Visible = false
    optionsList.ZIndex = 1000
    optionsList.ScrollBarThickness = 4
    optionsList.CanvasSize = UDim2.new(0, 0, 0, 0)
    optionsList.AutomaticCanvasSize = Enum.AutomaticSize.Y
    optionsList.Parent = dropdown
    
    local listCorner = Instance.new("UICorner")
    listCorner.CornerRadius = UDim.new(0, 6)
    listCorner.Parent = optionsList
    
    local listLayout = Instance.new("UIListLayout")
    listLayout.SortOrder = Enum.SortOrder.Name
    listLayout.Parent = optionsList
    
    local function updatePlayerList()
        for _, child in ipairs(optionsList:GetChildren()) do
            if child:IsA("TextButton") then child:Destroy() end
        end
        
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                local optBtn = Instance.new("TextButton")
                optBtn.Size = UDim2.new(1, 0, 0, 30)
                optBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
                optBtn.BorderSizePixel = 0
                optBtn.Text = player.Name
                optBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
                optBtn.TextSize = 12
                optBtn.Font = Enum.Font.Gotham
                optBtn.ZIndex = 1000
                optBtn.Parent = optionsList
                
                optBtn.MouseButton1Click:Connect(function()
                    dropdown.Text = player.Name
                    optionsList.Visible = false
                    vars.selectedPlayer = player
                    callback(player)
                end)
            end
        end
    end
    
    dropdown.MouseButton1Click:Connect(function()
        optionsList.Visible = not optionsList.Visible
        if optionsList.Visible then updatePlayerList() end
    end)
end

createDropdown(othersFrame, "Select Player:", function(player)
    vars.selectedPlayer = player
end)

createSection(othersFrame, "⚡ Player Actions")

createButton(othersFrame, "🚀 Teleport to Player", function()
    if vars.selectedPlayer and vars.selectedPlayer.Character and vars.selectedPlayer.Character:FindFirstChild("HumanoidRootPart") then
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            LocalPlayer.Character.HumanoidRootPart.CFrame = vars.selectedPlayer.Character.HumanoidRootPart.CFrame
        end
    end
end)

createButton(othersFrame, "👀 Spectate Player", function()
    if vars.selectedPlayer and vars.selectedPlayer.Character and vars.selectedPlayer.Character:FindFirstChild("Humanoid") then
        workspace.CurrentCamera.CameraSubject = vars.selectedPlayer.Character.Humanoid
    end
end)

createButton(othersFrame, "🔙 Stop Spectate", function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        workspace.CurrentCamera.CameraSubject = LocalPlayer.Character.Humanoid
    end
end)

-- VEHICLE FRAME
createSection(vehicleFrame, "🚗 Vehicle Controls")

-- Vehicle Steal (FIXED)
createToggle(vehicleFrame, "Vehicle Steal (Enter Any)", function(enabled)
    vars.vehicleSteal = enabled
    
    -- Ändere alle bestehenden Prompts
    for _, prompt in pairs(workspace:GetDescendants()) do
        if prompt:IsA("ProximityPrompt") then
            if enabled then
                prompt.RequiresLineOfSight = false
                prompt.MaxActivationDistance = 100
                prompt.HoldDuration = 0
            else
                prompt.RequiresLineOfSight = true
                prompt.MaxActivationDistance = 10
                prompt.HoldDuration = 0.5
            end
        end
    end
    
    -- Überwache neue Prompts
    if enabled then
        vars.connections.vehicleSteal = workspace.DescendantAdded:Connect(function(obj)
            if obj:IsA("ProximityPrompt") then
                obj.RequiresLineOfSight = false
                obj.MaxActivationDistance = 100
                obj.HoldDuration = 0
            end
        end)
    else
        if vars.connections.vehicleSteal then
            vars.connections.vehicleSteal:Disconnect()
        end
    end
end)

print("✅ FIXED Part 2/3 loaded! Run Part 3 next!")

-- Professional GUI Hub v4.0 FIXED - TEIL 3/3 (FINAL)
-- WICHTIG: Führe Teil 1 und 2 zuerst aus!

print("📦 Loading FIXED Part 3/3 (FINAL)...")

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

local vars = _G.HubVars
local createSection = vars.createSection
local createToggle = vars.createToggle
local createSlider = vars.createSlider
local createButton = vars.createButton

local vehicleFrame = vars.frames[5]
local teleportFrame = vars.frames[6]
local autoFarmFrame = vars.frames[7]
local itemsFrame = vars.frames[8]
local statsFrame = vars.frames[9]
local miscFrame = vars.frames[10]

-- Helper Functions (FIXED)
local function getCurrentVehicle()
    if LocalPlayer.Character then
        local humanoid = LocalPlayer.Character:FindFirstChild("Humanoid")
        if humanoid and humanoid.SeatPart then
            return humanoid.SeatPart.Parent
        end
    end
    return nil
end

local function findPlayerVehicle()
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("VehicleSeat") then
            local vehicle = obj.Parent
            if vehicle:FindFirstChild("Owner") then
                local owner = vehicle.Owner.Value
                if owner == LocalPlayer or owner == LocalPlayer.Name or owner == LocalPlayer.UserId then
                    return vehicle
                end
            end
        end
    end
    return nil
end

-- VEHICLE FRAME (Fortsetzung)
createToggle(vehicleFrame, "Vehicle Fly", function(enabled)
    if enabled then
        vars.connections.vehicleFly = RunService.Heartbeat:Connect(function()
            local vehicle = getCurrentVehicle()
            if vehicle and vehicle.PrimaryPart then
                local hrp = vehicle.PrimaryPart
                
                if not hrp:FindFirstChild("VehicleFlyBV") then
                    local bv = Instance.new("BodyVelocity")
                    bv.Name = "VehicleFlyBV"
                    bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
                    bv.Velocity = Vector3.new(0, 0, 0)
                    bv.Parent = hrp
                    
                    local bg = Instance.new("BodyGyro")
                    bg.Name = "VehicleFlyBG"
                    bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
                    bg.P = 9e4
                    bg.Parent = hrp
                end
                
                local bv = hrp:FindFirstChild("VehicleFlyBV")
                local bg = hrp:FindFirstChild("VehicleFlyBG")
                local camera = workspace.CurrentCamera
                
                if bv and bg then
                    local moveDirection = Vector3.new(0, 0, 0)
                    
                    if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                        moveDirection = moveDirection + (camera.CFrame.LookVector * 100)
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                        moveDirection = moveDirection - (camera.CFrame.LookVector * 100)
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                        moveDirection = moveDirection - (camera.CFrame.RightVector * 100)
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                        moveDirection = moveDirection + (camera.CFrame.RightVector * 100)
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                        moveDirection = moveDirection + Vector3.new(0, 100, 0)
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                        moveDirection = moveDirection - Vector3.new(0, 100, 0)
                    end
                    
                    bv.Velocity = moveDirection
                    bg.CFrame = camera.CFrame
                end
            end
        end)
    else
        if vars.connections.vehicleFly then vars.connections.vehicleFly:Disconnect() end
        for _, obj in pairs(workspace:GetDescendants()) do
            if obj.Name == "VehicleFlyBV" or obj.Name == "VehicleFlyBG" then
                obj:Destroy()
            end
        end
    end
end)

createSection(vehicleFrame, "⚙ Vehicle Actions")

-- Enter Own Car (FIXED)
createButton(vehicleFrame, "🚗 Enter Own Car", function()
    local vehicle = findPlayerVehicle()
    if vehicle and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        -- Finde VehicleSeat
        local seat = vehicle:FindFirstChildOfClass("VehicleSeat")
        if seat then
            LocalPlayer.Character.HumanoidRootPart.CFrame = seat.CFrame + Vector3.new(0, 3, 0)
            wait(0.2)
            -- Sitze ins Fahrzeug
            if LocalPlayer.Character:FindFirstChild("Humanoid") then
                seat:Sit(LocalPlayer.Character.Humanoid)
            end
        end
    else
        print("❌ Kein eigenes Fahrzeug gefunden!")
    end
end)

-- Bring Own Car (FIXED)
createButton(vehicleFrame, "📍 Bring Own Car", function()
    local vehicle = findPlayerVehicle()
    if vehicle and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local primaryPart = vehicle.PrimaryPart or vehicle:FindFirstChildOfClass("VehicleSeat")
        if primaryPart then
            -- Teleportiere Fahrzeug zu dir
            local offset = Vector3.new(5, 0, 0)
            local targetCFrame = LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(offset)
            
            if vehicle.PrimaryPart then
                vehicle:SetPrimaryPartCFrame(targetCFrame)
            else
                primaryPart.CFrame = targetCFrame
            end
            print("✅ Fahrzeug wurde zu dir teleportiert!")
        end
    else
        print("❌ Kein eigenes Fahrzeug gefunden!")
    end
end)

-- Vehicle Speed (FIXED)
createSlider(vehicleFrame, "Vehicle Speed", 10, 500, 50, function(value)
    vars.currentVehicleSpeed = value
end)

-- Wende Vehicle Speed kontinuierlich an
RunService.Heartbeat:Connect(function()
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("VehicleSeat") then
            obj.MaxSpeed = vars.currentVehicleSpeed
        end
    end
end)

-- TELEPORT FRAME
createSection(teleportFrame, "📍 Quick Teleports")

for _, location in ipairs(vars.teleportData) do
    createButton(teleportFrame, location.name, function()
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local vehicle = getCurrentVehicle()
            if vehicle and vehicle.PrimaryPart then
                vehicle:SetPrimaryPartCFrame(CFrame.new(location.pos))
            elseif vehicle then
                local seat = vehicle:FindFirstChildOfClass("VehicleSeat")
                if seat then
                    seat.CFrame = CFrame.new(location.pos)
                end
            else
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(location.pos)
            end
        end
    end)
end

-- AUTOFARM FRAME (FIXED)
createSection(autoFarmFrame, "🚌 Bus AutoFarm")

local busZoneIndex = 1
local lastBusXP = 0

createToggle(autoFarmFrame, "Bus AutoFarm", function(enabled)
    vars.busAutoFarm = enabled
    
    if enabled then
        -- Initialisiere XP Wert
        if LocalPlayer:FindFirstChild("leaderstats") and LocalPlayer.leaderstats:FindFirstChild("BusXP") then
            lastBusXP = LocalPlayer.leaderstats.BusXP.Value
        end
        
        vars.connections.busAutoFarm = RunService.Heartbeat:Connect(function()
            if not vars.busAutoFarm then return end
            
            local vehicle = getCurrentVehicle()
            if vehicle then
                local primaryPart = vehicle.PrimaryPart or vehicle:FindFirstChildOfClass("VehicleSeat")
                if primaryPart then
                    local targetPos = vars.busZones[busZoneIndex]
                    local distance = (primaryPart.Position - targetPos).Magnitude
                    
                    -- Wenn nah genug an Zone
                    if distance < 20 then
                        wait(3) -- Warte auf XP
                        
                        -- Prüfe XP Änderung
                        if LocalPlayer:FindFirstChild("leaderstats") and LocalPlayer.leaderstats:FindFirstChild("BusXP") then
                            local currentXP = LocalPlayer.leaderstats.BusXP.Value
                            if currentXP > lastBusXP then
                                -- XP hat sich erhöht, gehe zur nächsten Zone
                                busZoneIndex = busZoneIndex + 1
                                if busZoneIndex > #vars.busZones then
                                    busZoneIndex = 1
                                end
                                lastBusXP = currentXP
                                print("✅ Zone completed! Going to zone " .. busZoneIndex)
                            else
                                print("⏳ Waiting for XP...")
                            end
                        end
                    else
                        -- Teleportiere zur Zone
                        if vehicle.PrimaryPart then
                            vehicle:SetPrimaryPartCFrame(CFrame.new(targetPos))
                        else
                            primaryPart.CFrame = CFrame.new(targetPos)
                        end
                        wait(1)
                    end
                end
            end
        end)
    else
        if vars.connections.busAutoFarm then
            vars.connections.busAutoFarm:Disconnect()
        end
    end
end)

createSection(autoFarmFrame, "🚚 LKW AutoFarm")

local lkwZoneIndex = 1
local lastLKWXP = 0

createToggle(autoFarmFrame, "LKW AutoFarm", function(enabled)
    vars.lkwAutoFarm = enabled
    
    if enabled then
        if LocalPlayer:FindFirstChild("leaderstats") and LocalPlayer.leaderstats:FindFirstChild("LKWXP") then
            lastLKWXP = LocalPlayer.leaderstats.LKWXP.Value
        end
        
        vars.connections.lkwAutoFarm = RunService.Heartbeat:Connect(function()
            if not vars.lkwAutoFarm then return end
            
            local vehicle = getCurrentVehicle()
            if vehicle then
                local primaryPart = vehicle.PrimaryPart or vehicle:FindFirstChildOfClass("VehicleSeat")
                if primaryPart then
                    local targetPos = vars.lkwZones[lkwZoneIndex]
                    local distance = (primaryPart.Position - targetPos).Magnitude
                    
                    if distance < 20 then
                        wait(3)
                        
                        if LocalPlayer:FindFirstChild("leaderstats") and LocalPlayer.leaderstats:FindFirstChild("LKWXP") then
                            local currentXP = LocalPlayer.leaderstats.LKWXP.Value
                            if currentXP > lastLKWXP then
                                lkwZoneIndex = lkwZoneIndex + 1
                                if lkwZoneIndex > #vars.lkwZones then
                                    lkwZoneIndex = 1
                                end
                                lastLKWXP = currentXP
                                print("✅ Zone completed! Going to zone " .. lkwZoneIndex)
                            else
                                print("⏳ Waiting for XP...")
                            end
                        end
                    else
                        if vehicle.PrimaryPart then
                            vehicle:SetPrimaryPartCFrame(CFrame.new(targetPos))
                        else
                            primaryPart.CFrame = CFrame.new(targetPos)
                        end
                        wait(1)
                    end
                end
            end
        end)
    else
        if vars.connections.lkwAutoFarm then
            vars.connections.lkwAutoFarm:Disconnect()
        end
    end
end)

-- ITEMS FRAME (CLIENT-SIDE)
createSection(itemsFrame, "🎁 ItemShop Tools (Client-Side)")

createButton(itemsFrame, "🔋 Get Batterie 125 Schuss", function()
    if ReplicatedStorage:FindFirstChild("ItemShop") then
        local tool = ReplicatedStorage.ItemShop:FindFirstChild("Batterie 125 Schuss")
        if tool and LocalPlayer.Character then
            local toolClone = tool:Clone()
            toolClone.Parent = LocalPlayer.Backpack
            print("✅ Batterie 125 Schuss gegeben (Client-Side)")
        end
    end
end)

createButton(itemsFrame, "🔋 Get Batterie 50 Schuss", function()
    if ReplicatedStorage:FindFirstChild("ItemShop") then
        local tool = ReplicatedStorage.ItemShop:FindFirstChild("Batterie 50 Schuss")
        if tool and LocalPlayer.Character then
            local toolClone = tool:Clone()
            toolClone.Parent = LocalPlayer.Backpack
            print("✅ Batterie 50 Schuss gegeben (Client-Side)")
        end
    end
end)

createButton(itemsFrame, "🎒 Give All ItemShop Tools", function()
    if ReplicatedStorage:FindFirstChild("ItemShop") then
        for _, tool in pairs(ReplicatedStorage.ItemShop:GetChildren()) do
            if tool:IsA("Tool") and LocalPlayer.Character then
                local toolClone = tool:Clone()
                toolClone.Parent = LocalPlayer.Backpack
            end
        end
        print("✅ Alle Tools gegeben (Client-Side)")
    end
end)

-- STATS FRAME (CLIENT-SIDE WARNUNG)
createSection(statsFrame, "⚠️ Stats Editor (Nur lokal sichtbar!)")

local warningLabel = Instance.new("TextLabel")
warningLabel.Size = UDim2.new(1, 0, 0, 80)
warningLabel.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
warningLabel.BorderSizePixel = 0
warningLabel.Text = "⚠️ WICHTIG: Stats-Änderungen sind NUR FÜR DICH sichtbar!\nDer Server sieht die echten Werte.\nDies ist eine Client-Side Limitation."
warningLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
warningLabel.TextSize = 13
warningLabel.Font = Enum.Font.GothamBold
warningLabel.TextWrapped = true
warningLabel.Parent = statsFrame

local wCorner = Instance.new("UICorner")
wCorner.CornerRadius = UDim.new(0, 8)
wCorner.Parent = warningLabel

createSection(statsFrame, "💰 Money Manager (Client-Side)")

local moneyContainer = Instance.new("Frame")
moneyContainer.Size = UDim2.new(1, 0, 0, 70)
moneyContainer.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
moneyContainer.BorderSizePixel = 0
moneyContainer.Parent = statsFrame

local moneyCorner = Instance.new("UICorner")
moneyCorner.CornerRadius = UDim.new(0, 8)
moneyCorner.Parent = moneyContainer

local moneyLabel = Instance.new("TextLabel")
moneyLabel.Size = UDim2.new(1, -20, 0, 25)
moneyLabel.Position = UDim2.new(0, 10, 0, 5)
moneyLabel.BackgroundTransparency = 1
moneyLabel.Text = "Amount:"
moneyLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
moneyLabel.TextSize = 14
moneyLabel.Font = Enum.Font.Gotham
moneyLabel.TextXAlignment = Enum.TextXAlignment.Left
moneyLabel.Parent = moneyContainer

local moneyTextBox = Instance.new("TextBox")
moneyTextBox.Size = UDim2.new(0.6, 0, 0, 30)
moneyTextBox.Position = UDim2.new(0, 10, 0, 35)
moneyTextBox.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
moneyTextBox.BorderSizePixel = 0
moneyTextBox.Text = "10000"
moneyTextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
moneyTextBox.TextSize = 14
moneyTextBox.Font = Enum.Font.Gotham
moneyTextBox.Parent = moneyContainer

local moneyBoxCorner = Instance.new("UICorner")
moneyBoxCorner.CornerRadius = UDim.new(0, 6)
moneyBoxCorner.Parent = moneyTextBox

local moneyBtn = Instance.new("TextButton")
moneyBtn.Size = UDim2.new(0.35, -20, 0, 30)
moneyBtn.Position = UDim2.new(0.65, 0, 0, 35)
moneyBtn.BackgroundColor3 = Color3.fromRGB(70, 130, 230)
moneyBtn.BorderSizePixel = 0
moneyBtn.Text = "💰 Set"
moneyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
moneyBtn.TextSize = 13
moneyBtn.Font = Enum.Font.GothamBold
moneyBtn.Parent = moneyContainer

local moneyBtnCorner = Instance.new("UICorner")
moneyBtnCorner.CornerRadius = UDim.new(0, 6)
moneyBtnCorner.Parent = moneyBtn

moneyBtn.MouseButton1Click:Connect(function()
    local amount = tonumber(moneyTextBox.Text)
    if amount and LocalPlayer:FindFirstChild("leaderstats") then
        if LocalPlayer.leaderstats:FindFirstChild("Money") then
            LocalPlayer.leaderstats.Money.Value = amount
            print("✅ Money set to " .. amount .. " (Client-Side)")
        elseif LocalPlayer.leaderstats:FindFirstChild("Geld") then
            LocalPlayer.leaderstats.Geld.Value = amount
            print("✅ Geld set to " .. amount .. " (Client-Side)")
        end
    end
end)

createSection(statsFrame, "📊 XP Manager (Client-Side)")

local xpStats = {"BusXP", "LKWXP", "PoliceXP", "FeuerXP"}

for _, statName in ipairs(xpStats) do
    local xpContainer = Instance.new("Frame")
    xpContainer.Size = UDim2.new(1, 0, 0, 70)
    xpContainer.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    xpContainer.BorderSizePixel = 0
    xpContainer.Parent = statsFrame
    
    local xpCorner = Instance.new("UICorner")
    xpCorner.CornerRadius = UDim.new(0, 8)
    xpCorner.Parent = xpContainer
    
    local xpLabel = Instance.new("TextLabel")
    xpLabel.Size = UDim2.new(1, -20, 0, 25)
    xpLabel.Position = UDim2.new(0, 10, 0, 5)
    xpLabel.BackgroundTransparency = 1
    xpLabel.Text = statName .. ":"
    xpLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
    xpLabel.TextSize = 14
    xpLabel.Font = Enum.Font.GothamBold
    xpLabel.TextXAlignment = Enum.TextXAlignment.Left
    xpLabel.Parent = xpContainer
    
    local xpTextBox = Instance.new("TextBox")
    xpTextBox.Size = UDim2.new(0.6, 0, 0, 30)
    xpTextBox.Position = UDim2.new(0, 10, 0, 35)
    xpTextBox.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
    xpTextBox.BorderSizePixel = 0
    xpTextBox.Text = "0"
    xpTextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    xpTextBox.TextSize = 14
    xpTextBox.Font = Enum.Font.Gotham
    xpTextBox.Parent = xpContainer
    
    local xpBoxCorner = Instance.new("UICorner")
    xpBoxCorner.CornerRadius = UDim.new(0, 6)
    xpBoxCorner.Parent = xpTextBox
    
    local xpBtn = Instance.new("TextButton")
    xpBtn.Size = UDim2.new(0.35, -20, 0, 30)
    xpBtn.Position = UDim2.new(0.65, 0, 0, 35)
    xpBtn.BackgroundColor3 = Color3.fromRGB(70, 130, 230)
    xpBtn.BorderSizePixel = 0
    xpBtn.Text = "✅ Set"
    xpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    xpBtn.TextSize = 13
    xpBtn.Font = Enum.Font.GothamBold
    xpBtn.Parent = xpContainer
    
    local xpBtnCorner = Instance.new("UICorner")
    xpBtnCorner.CornerRadius = UDim.new(0, 6)
    xpBtnCorner.Parent = xpBtn
    
    xpBtn.MouseButton1Click:Connect(function()
        local amount = tonumber(xpTextBox.Text)
        if amount and LocalPlayer:FindFirstChild("leaderstats") and LocalPlayer.leaderstats:FindFirstChild(statName) then
            LocalPlayer.leaderstats[statName].Value = amount
            print("✅ " .. statName .. " set to " .. amount .. " (Client-Side)")
        end
    end)
end

-- MISC FRAME
createSection(miscFrame, "🔄 Server Actions")

createButton(miscFrame, "📋 Copy Job ID", function()
    setclipboard(game.JobId)
    print("✅ Job ID copied!")
end)

createButton(miscFrame, "🔄 Rejoin Server", function()
    game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId)
end)

createSection(miscFrame, "🌓 Day/Night Controls")

createButton(miscFrame, "☀ Full Day", function()
    Lighting.Brightness = 2
    Lighting.ClockTime = 12
    Lighting.FogEnd = 100000
    Lighting.GlobalShadows = false
end)

createButton(miscFrame, "🌙 Full Night", function()
    Lighting.Brightness = 0
    Lighting.ClockTime = 0
    Lighting.FogEnd = 500
    Lighting.GlobalShadows = true
end)

createSlider(miscFrame, "Time of Day", 0, 24, 14, function(value)
    Lighting.ClockTime = value
end)

createSlider(miscFrame, "Brightness", 0, 5, 1, function(value)
    Lighting.Brightness = value
end)

-- Anti-AFK
local VirtualUser = game:GetService("VirtualUser")
LocalPlayer.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new())
end)

print("✅ Hub v4.0 FIXED VOLLSTÄNDIG GELADEN!")
print("🎮 Alle Features funktionieren!")
print("")
print("⚠️ WICHTIGE HINWEISE:")
print("• Leaderstats & Tools sind CLIENT-SIDE (nur du siehst sie)")
print("• Vehicle Steal, Speed, Enter/Bring Own Car funktionieren!")
print("• AutoFarm (Bus/LKW) funktioniert korrekt!")
print("• Vehicle Fly funktioniert mit WASD + Space/Shift!")
print("")
print("🚀 Viel Spaß!")
