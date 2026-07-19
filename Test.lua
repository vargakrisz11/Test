local scriptCode = [[

local Library = {}

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DrivingEmpireUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game.Players.LocalPlayer.PlayerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 450, 0, 300)
Main.Position = UDim2.new(0.5, -225, 0.5, -150)
Main.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Main.Parent = ScreenGui

local Tabs = Instance.new("Frame")
Tabs.Size = UDim2.new(0, 120, 1, 0)
Tabs.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Tabs.Parent = Main

local TabLayout = Instance.new("UIListLayout")
TabLayout.SortOrder = Enum.SortOrder.LayoutOrder
TabLayout.Parent = Tabs

local Content = Instance.new("Frame")
Content.Position = UDim2.new(0, 120, 0, 0)
Content.Size = UDim2.new(1, -120, 1, 0)
Content.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
Content.Parent = Main

-- Button creator
function Library:CreateButton(parent, text, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -10, 0, 35)
    Button.Text = text
    Button.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.BorderSizePixel = 0
    Button.Parent = parent

    Button.MouseButton1Click:Connect(callback)

    return Button
end

function Library:CreateTab(name)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, 0, 0, 35)
    Button.Text = name
    Button.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.Parent = Tabs

    local Page = Instance.new("Frame")
    Page.Size = UDim2.new(1, 0, 1, 0)
    Page.Visible = false
    Page.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    Page.Parent = Content

    local Layout = Instance.new("UIListLayout")
    Layout.Padding = UDim.new(0, 5)
    Layout.Parent = Page

    Button.MouseButton1Click:Connect(function()
        for _,v in ipairs(Content:GetChildren()) do
            if v:IsA("Frame") then
                v.Visible = false
            end
        end
        Page.Visible = true
    end)

    return Page
end

-- Tabs
local Farming = Library:CreateTab("Farming")
local Vehicle = Library:CreateTab("Vehicle")
local Teleports = Library:CreateTab("Teleports")
local Misc = Library:CreateTab("Misc")
local Settings = Library:CreateTab("Settings")

-- Farming Buttons
Library:CreateButton(Farming, "Start Auto Farm", function()
    print("Auto Farm Started")
end)

Library:CreateButton(Farming, "Stop Auto Farm", function()
    print("Auto Farm Stopped")
end)

-- Vehicle Buttons
Library:CreateButton(Vehicle, "Spawn Vehicle", function()
    print("Vehicle Spawned")
end)

Library:CreateButton(Vehicle, "Max Upgrade", function()
    print("Vehicle Upgraded")
end)

-- Teleports Buttons
Library:CreateButton(Teleports, "Go to Dealership", function()
    print("Teleported to Dealership")
end)

Library:CreateButton(Teleports, "Go to Race Track", function()
    print("Teleported to Race Track")
end)

-- Misc Buttons
Library:CreateButton(Misc, "Enable Speed Boost", function()
    print("Speed Boost Enabled")
end)

Library:CreateButton(Misc, "Disable Speed Boost", function()
    print("Speed Boost Disabled")
end)

-- Settings Buttons
Library:CreateButton(Settings, "Unload UI", function()
    ScreenGui:Destroy()
end)

Farming.Visible = true

]]

loadstring(scriptCode)()
