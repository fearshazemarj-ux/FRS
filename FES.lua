local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "StageTeleportUI"
ScreenGui.Parent = PlayerGui

local Button = Instance.new("TextButton")
Button.Parent = ScreenGui
Button.Size = UDim2.new(0, 180, 0, 50)
Button.Position = UDim2.new(0.5, -90, 0.85, 0)
Button.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
Button.Text = "🚀 الانتقال للمرحلة الأخيرة"
Button.TextColor3 = Color3.fromRGB(255, 255, 255)
Button.Font = Enum.Font.SourceSansBold
Button.TextSize = 16

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = Button

-- إرسال طلب للسيرفر عند الضغط على الزر
Button.MouseButton1Click:Connect(Function()
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local Event = ReplicatedStorage:FindFirstChild("TeleportEvent")
    if Event then
        Event:FireServer("LastStage") -- اسم المرحلة المطلوبة
    End
End)
