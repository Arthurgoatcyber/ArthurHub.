
-- ARTHUR HUB | BLUE NEON
-- Interface inicial para Roblox Delta

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "ArthurHub"
gui.ResetOnSpawn = false
gui.Parent = game:GetService("CoreGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(260, 330)
main.Position = UDim2.new(0.5, -130, 0.5, -165)
main.BackgroundColor3 = Color3.fromRGB(5, 12, 28)
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 12)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(0, 180, 255)
stroke.Thickness = 2
stroke.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundTransparency = 1
title.Text = "⚡ ARTHUR HUB"
title.TextColor3 = Color3.fromRGB(0, 200, 255)
title.TextSize = 22
title.Font = Enum.Font.GothamBold
title.Parent = main

local function createButton(name, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0.85, 0, 0, 35)
    button.Position = UDim2.new(0.075, 0, 0, y)
    button.BackgroundColor3 = Color3.fromRGB(0, 65, 110)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = name
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Parent = main

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 8)

    return button
end

local actions = {
    "Auto Farm",
    "Auto Upgrade",
    "Auto Summon",
    "Auto Skip Wave",
    "Auto Start",
    "FPS Boost"
}

for i, name in ipairs(actions) do
    local button = createButton(name, 55 + (i-1)*43)

    button.MouseButton1Click:Connect(function()
        button.Text = name .. " - Em configuração"
    end)
end
