-- Catomic Simple Lua - Auto Fish x7 Super Cepat (17 Nov 2025)
-- Fitur Simpel: Auto Fish x7 (mancing 7x lebih cepat), Auto Sell, Speed, TP Rifts
-- Buatan lu sendiri bro, copy-paste edit aja!

if game.PlaceId ~= 121864768012064 then
    game.Players.LocalPlayer:Kick("Cuma buat Fish It goblok! ID: 121864768012064")
    return
end

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Player = Players.LocalPlayer
local Char = Player.Character or Player.CharacterAdded:Wait()
local Root = Char:WaitForChild("HumanoidRootPart")
local Humanoid = Char:WaitForChild("Humanoid")

-- BYPASS CEPAT
setfpscap(9999)
Humanoid.WalkSpeed = 50  -- Speed default

-- UI SIMPEL TANPA LIBRARY (Keren hitam gradient)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game.CoreGui
ScreenGui.Name = "CatomicSimple"

local Frame = Instance.new("Frame")
Frame.Parent = ScreenGui
Frame.Size = UDim2.new(0, 280, 0, 320)
Frame.Position = UDim2.new(0, 20, 0, 100)
Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = true  -- Bisa di drag

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = Frame

local Gradient = Instance.new("UIGradient")
Gradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(45, 45, 65)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 15, 30))
}
Gradient.Rotation = 45
Gradient.Parent = Frame

local Title = Instance.new("TextLabel")
Title.Parent = Frame
Title.Size = UDim2.new(1, 0, 0, 50)
Title.Position = UDim2.new(0, 0, 0, 10)
Title.Text = "Catomic Simple 🔥"
Title.TextColor3 = Color3.fromRGB(255, 200, 0)
Title.TextScaled = true
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold

-- FITUR TOGGLES & BUTTONS
local autoFishOn = false
local autoSellOn = false

-- Toggle Auto Fish x7 (Super Cepat - 7x Shake!)
local FishBtn = Instance.new("TextButton")
FishBtn.Parent = Frame
FishBtn.Size = UDim2.new(0.9, 0, 0, 45)
FishBtn.Position = UDim2.new(0.05, 0, 0, 70)
FishBtn.Text = "🚀 Auto Fish x7 OFF"
FishBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FishBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
FishBtn.TextScaled = true
FishBtn.Font = Enum.Font.Gotham
local FishCorner = Instance.new("UICorner", FishBtn) FishCorner.CornerRadius = UDim.new(0, 8)

FishBtn.MouseButton1Click:Connect(function()
    autoFishOn = not autoFishOn
    FishBtn.Text = autoFishOn and "🚀 Auto Fish x7 ON" or "🚀 Auto Fish x7 OFF"
    FishBtn.BackgroundColor3 = autoFishOn and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(50, 50, 70)
end)

-- LOOP AUTO FISH x7
spawn(function()
    while wait(0.05) do  -- Super cepat x7
        if autoFishOn then
            pcall(function()
                RS.Events.CastRod:FireServer()  -- Mancing
                wait(0.01)
                if Char:FindFirstChild("FishingRod") then
                    for i = 1, 7 do  -- x7 SHAKE CEPET BANGET
                        VirtualInputManager:SendMouseButtonEvent(0,0,0,true,game,1)
                        wait(0.008)
                        VirtualInputManager:SendMouseButtonEvent(0,0,0,false,game,1)
                    end
                end
                RS.Events.ReelIn:FireServer()  -- Tarik
            end)
        end
    end
end)

-- Toggle Auto Sell
local SellBtn = Instance.new("TextButton")
SellBtn.Parent = Frame
SellBtn.Size = UDim2.new(0.9, 0, 0, 45)
SellBtn.Position = UDim2.new(0.05, 0, 0, 130)
SellBtn.Text = "💰 Auto Sell OFF"
SellBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SellBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
SellBtn.TextScaled = true
SellBtn.Font = Enum.Font.Gotham
local SellCorner = Instance.new("UICorner", SellBtn) SellCorner.CornerRadius = UDim.new(0, 8)

SellBtn.MouseButton1Click:Connect(function()
    autoSellOn = not autoSellOn
    SellBtn.Text = autoSellOn and "💰 Auto Sell ON" or "💰 Auto Sell OFF"
    SellBtn.BackgroundColor3 = autoSellOn and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(50, 50, 70)
end)

-- LOOP AUTO SELL
spawn(function()
    while wait(2) do
        if autoSellOn then
            RS.Events.SellFish:FireServer("All")
        end
    end
end)

-- TP Button Sunstone Rifts (Best Spot)
local TPBtn = Instance.new("TextButton")
TPBtn.Parent = Frame
TPBtn.Size = UDim2.new(0.9, 0, 0, 45)
TPBtn.Position = UDim2.new(0.05, 0, 0, 190)
TPBtn.Text = "🌟 TP Rifts (Best)"
TPBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
TPBtn.BackgroundColor3 = Color3.fromRGB(100, 50, 200)
TPBtn.TextScaled = true
TPBtn.Font = Enum.Font.Gotham
local TPCorner = Instance.new("UICorner", TPBtn) TPCorner.CornerRadius = UDim.new(0, 8)

TPBtn.MouseButton1Click:Connect(function()
    Root.CFrame = CFrame.new(1000, 0, 1000)  -- Sunstone Rifts
end)

-- Speed Slider Simpel (Button +)
local SpeedBtn = Instance.new("TextButton")
SpeedBtn.Parent = Frame
SpeedBtn.Size = UDim2.new(0.9, 0, 0, 45)
SpeedBtn.Position = UDim2.new(0.05, 0, 0, 250)
SpeedBtn.Text = "⚡ Speed x3"
SpeedBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedBtn.BackgroundColor3 = Color3.fromRGB(200, 100, 0)
SpeedBtn.TextScaled = true
SpeedBtn.Font = Enum.Font.Gotham
local SpeedCorner = Instance.new("UICorner", SpeedBtn) SpeedCorner.CornerRadius = UDim.new(0, 8)

local speedMult = 3
SpeedBtn.MouseButton1Click:Connect(function()
    speedMult = speedMult + 1
    if speedMult > 10 then speedMult = 1 end
    Humanoid.WalkSpeed = 16 * speedMult
    SpeedBtn.Text = "⚡ Speed x" .. speedMult
end)

-- Close Button
local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = Frame
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -40, 0, 10)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 0, 0)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseBtn.TextScaled = true
CloseBtn.Font = Enum.Font.GothamBold
local CloseCorner = Instance.new("UICorner", CloseBtn) CloseCorner.CornerRadius = UDim.new(0, 5)

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

print("Catomic Simple Loaded! UI muncul di kiri atas. Gaspol auto fish x7 bro! 🔥")
