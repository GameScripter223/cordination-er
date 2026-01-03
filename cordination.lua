-- Services

local Players = game:GetService("Players")

local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

-- GUI erstellen

local gui = Instance.new("ScreenGui")

gui.Name = "CoordinateGUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.new(0, 220, 0, 80)
frame.Position = UDim2.new(0, 10, 1, -90)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
frame.BackgroundTransparency = 0.1
frame.BorderSizePixel = 0

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = frame

local label = Instance.new("TextLabel")
label.Parent = frame
label.Size = UDim2.new(1, -12, 1, -12)
label.Position = UDim2.new(0, 6, 0, 6)
label.BackgroundTransparency = 1
label.TextColor3 = Color3.new(1,1,1)
label.Font = Enum.Font.SourceSansBold
label.TextScaled = true
label.TextWrapped = true
label.Text = "Lade Koordinaten..."

-- Live Koordinaten

RunService.RenderStepped:Connect(function()
    local character = player.Character
    if character and character:FindFirstChild("HumanoidRootPart") then
        local pos = character.HumanoidRootPart.Position
        label.Text = string.format(
            "X: %.1f\nY: %.1f\nZ: %.1f",
            pos.X,
            pos.Y,
            pos.Z
        )
    end
end)
