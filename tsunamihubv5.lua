-- Tsunami Hub | Developed by Jihad/Markos
-- Converted Loadstring Script 

local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local SkyButton = Instance.new("TextButton")
local BaseButton = Instance.new("TextButton")
local GodButton = Instance.new("TextButton")
local DevLabel = Instance.new("TextLabel")
local ThanksLabel = Instance.new("TextLabel")
local UICorner_Main = Instance.new("UICorner")
local UIStroke = Instance.new("UIStroke")

ScreenGui.Parent = game.CoreGui
ScreenGui.Name = "JihadMarkos_FinalHub"
ScreenGui.ResetOnSpawn = false

-- تصميم الآيفون (iPhone Style)
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
MainFrame.BackgroundTransparency = 0.05
MainFrame.Position = UDim2.new(0.5, -110, 0.5, -135)
MainFrame.Size = UDim2.new(0, 220, 0, 280)
MainFrame.Active = true
MainFrame.Draggable = true
UICorner_Main.CornerRadius = UDim.new(0, 25)
UICorner_Main.Parent = MainFrame

-- الحواف البيضاء
UIStroke.Parent = MainFrame
UIStroke.Color = Color3.fromRGB(255, 255, 255)
UIStroke.Thickness = 2.8
UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

-- اسم المطور (فوق)
DevLabel.Name = "DevLabel"
DevLabel.Parent = MainFrame
DevLabel.BackgroundTransparency = 1
DevLabel.Position = UDim2.new(0, 0, 0.04, 0)
DevLabel.Size = UDim2.new(1, 0, 0, 35)
DevLabel.Font = Enum.Font.GothamBold
DevLabel.Text = "👤 المطور : جهاد/ماركوس"
DevLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
DevLabel.TextSize = 17

-- الأزرار بإيموجيات الآيفون
local function CreateButton(name, text, pos, color)
    local btn = Instance.new("TextButton")
    btn.Name = name
    btn.Parent = MainFrame
    btn.BackgroundColor3 = color
    btn.Position = pos
    btn.Size = UDim2.new(0, 176, 0, 42)
    btn.Font = Enum.Font.GothamBold
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 14
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 14)
    return btn
end

local SkyBtn = CreateButton("SkyBtn", "🌊 المنطقة السماوية", UDim2.new(0.1, 0, 0.20, 0), Color3.fromRGB(0, 122, 255))
local GodBtn = CreateButton("GodBtn", "🛡️ دم لا نهائي", UDim2.new(0.1, 0, 0.38, 0), Color3.fromRGB(40, 180, 40))
local BaseBtn = CreateButton("BaseBtn", "🏠 الرجوع للبداية", UDim2.new(0.1, 0, 0.56, 0), Color3.fromRGB(45, 45, 45))

-- رسالة الشكر (تحت)
ThanksLabel.Name = "ThanksLabel"
ThanksLabel.Parent = MainFrame
ThanksLabel.BackgroundTransparency = 1
ThanksLabel.Position = UDim2.new(0, 0, 0.78, 0)
ThanksLabel.Size = UDim2.new(1, 0, 0, 40)
ThanksLabel.Font = Enum.Font.GothamMedium
ThanksLabel.Text = "شكراً لاستخدامك السكربت 💖"
ThanksLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
ThanksLabel.TextSize = 14

-- البرمجة (Logic)
local player = game.Players.LocalPlayer

SkyBtn.MouseButton1Click:Connect(function()
    local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    if root then root.CFrame = CFrame.new(-25, 10, 5850) end -- المنطقة السماوية
end)

GodBtn.MouseButton1Click:Connect(function()
    local hum = player.Character and player.Character:FindFirstChild("Humanoid")
    if hum then
        hum.MaxHealth, hum.Health = math.huge, math.huge
        hum:GetPropertyChangedSignal("Health"):Connect(function() hum.Health = math.huge end)
    end
    loadstring(game:HttpGet("https://raw.githubusercontent.com/Edgeiy/InfiniteYield/master/source"))()
    GodBtn.Text = "✅ مفعل"
end)

BaseBtn.MouseButton1Click:Connect(function()
    local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    if root then root.CFrame = CFrame.new(-45, 5, -50) end -- أمام البائع
end)

