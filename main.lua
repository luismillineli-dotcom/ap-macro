-- NEURAL BB AI
-- Interface Blade Ball
-- Lua / Roblox

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "NeuralBBAI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(480, 340)
main.Position = UDim2.new(0.5, -240, 0.5, -170)
main.BackgroundColor3 = Color3.fromRGB(12, 15, 25)
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 12)

local border = Instance.new("UIStroke", main)
border.Color = Color3.fromRGB(0, 190, 255)
border.Thickness = 1.5

-- HEADER

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 55)
header.BackgroundColor3 = Color3.fromRGB(18, 24, 38)
header.BorderSizePixel = 0
header.Parent = main

Instance.new("UICorner", header).CornerRadius =
    UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -100, 1, 0)
title.Position = UDim2.fromOffset(15, 0)
title.BackgroundTransparency = 1
title.Text = "NEURAL BB  |  AI SYSTEM"
title.TextColor3 = Color3.fromRGB(0, 210, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 17
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

-- BUTTONS

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(35, 30)
minimize.Position = UDim2.new(1, -80, 0, 12)
minimize.Text = "-"
minimize.TextSize = 20
minimize.Font = Enum.Font.GothamBold
minimize.BackgroundColor3 = Color3.fromRGB(30, 40, 55)
minimize.TextColor3 = Color3.new(1,1,1)
minimize.Parent = header

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 30)
close.Position = UDim2.new(1, -40, 0, 12)
close.Text = "X"
close.TextSize = 14
close.Font = Enum.Font.GothamBold
close.BackgroundColor3 = Color3.fromRGB(130, 35, 50)
close.TextColor3 = Color3.new(1,1,1)
close.Parent = header

-- CONTENT

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -30, 1, -90)
content.Position = UDim2.fromOffset(15, 70)
content.BackgroundTransparency = 1
content.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 10)
layout.Parent = content

local modules = {
    {"AP MACRO", "Timing configuration"},
    {"CLASH FX", "Visual configuration"},
    {"LEGIT MODE", "Manual configuration"},
    {"LOBBY GUARD", "Lobby status"}
}

local states = {}

local function createToggle(name, description)

    states[name] = false

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 43)
    button.BackgroundColor3 = Color3.fromRGB(24, 31, 46)
    button.Text = ""
    button.AutoButtonColor = false
    button.Parent = content

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 8)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.7, 0, 1, 0)
    label.Position = UDim2.fromOffset(12, 0)
    label.BackgroundTransparency = 1
    label.Text = name .. "  |  " .. description
    label.TextColor3 = Color3.fromRGB(220, 230, 245)
    label.TextSize = 12
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = button

    local status = Instance.new("TextLabel")
    status.Size = UDim2.fromOffset(55, 25)
    status.Position = UDim2.new(1, -65, 0.5, -12)
    status.BackgroundColor3 = Color3.fromRGB(55, 60, 75)
    status.Text = "OFF"
    status.TextColor3 = Color3.new(1,1,1)
    status.TextSize = 11
    status.Font = Enum.Font.GothamBold
    status.Parent = button

    Instance.new("UICorner", status).CornerRadius =
        UDim.new(0, 5)

    button.MouseButton1Click:Connect(function()

        states[name] = not states[name]

        status.Text = states[name] and "ON" or "OFF"

        TweenService:Create(status,
            TweenInfo.new(0.15),
            {
                BackgroundColor3 = states[name]
                and Color3.fromRGB(0, 150, 210)
                or Color3.fromRGB(55, 60, 75)
            }
        ):Play()

    end)
end

for _, module in ipairs(modules) do
    createToggle(module[1], module[2])
end

-- FOOTER

local footer = Instance.new("TextLabel")
footer.Size = UDim2.new(1, 0, 0, 20)
footer.BackgroundTransparency = 1
footer.Text = "NEURAL AI  |  INTERFACE ONLINE"
footer.TextColor3 = Color3.fromRGB(0, 190, 220)
footer.Font = Enum.Font.GothamBold
footer.TextSize = 10
footer.Parent = content

-- MINIMIZE

local minimized = false

minimize.MouseButton1Click:Connect(function()

    minimized = not minimized
    content.Visible = not minimized

    main.Size = minimized
        and UDim2.fromOffset(480, 55)
        or UDim2.fromOffset(480, 340)

    minimize.Text = minimized and "+" or "-"

end)

-- CLOSE

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- DRAG

local dragging = false
local dragStart
local startPosition

header.InputBegan:Connect(function(input)

    if input.UserInputType == Enum.UserInputType.MouseButton1 then

        dragging = true
        dragStart = input.Position
        startPosition = main.Position

    end

end)

UIS.InputChanged:Connect(function(input)

    if dragging and
        input.UserInputType == Enum.UserInputType.MouseMovement then

        local delta = input.Position - dragStart

        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )

    end

end)

UIS.InputEnded:Connect(function(input)

    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end

end)

print("[NEURAL BB AI] Interface loaded")
