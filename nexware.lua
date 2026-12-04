--[[
    Nex.ware — In Development Notice
    Telegram: t.me/nexware222
]]

local TweenService = game:GetService("TweenService")

local parentGui = (gethui and gethui()) or game:GetService("CoreGui")
if parentGui:FindFirstChild("NexWare_DevNotice") then
	parentGui:FindFirstChild("NexWare_DevNotice"):Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NexWare_DevNotice"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 2000
ScreenGui.Parent = parentGui

local Card = Instance.new("Frame")
Card.Name = "DevCard"
Card.Size = UDim2.new(0, 340, 0, 128)
Card.Position = UDim2.new(0.5, -170, 0.5, -64)
Card.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
Card.BorderSizePixel = 0
Card.ZIndex = 2010
Card.Parent = ScreenGui
Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 8)

local stroke = Instance.new("UIStroke", Card)
stroke.Color = Color3.fromRGB(48, 48, 56)
stroke.Thickness = 1

local TopAccent = Instance.new("Frame")
TopAccent.Size = UDim2.new(1, 0, 0, 2)
TopAccent.Position = UDim2.new(0, 0, 0, 0)
TopAccent.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TopAccent.BorderSizePixel = 0
TopAccent.ZIndex = 2011
TopAccent.Parent = Card

local grad = Instance.new("UIGradient", TopAccent)
grad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 55, 55)),
	ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 195, 45)),
	ColorSequenceKeypoint.new(0.50, Color3.fromRGB(80, 235, 110)),
	ColorSequenceKeypoint.new(0.75, Color3.fromRGB(55, 175, 255)),
	ColorSequenceKeypoint.new(1.00, Color3.fromRGB(185, 85, 255)),
})

local CloseBtn = Instance.new("TextButton")
CloseBtn.Name = "CloseButton"
CloseBtn.Size = UDim2.new(0, 24, 0, 24)
CloseBtn.Position = UDim2.new(1, -30, 0, 8)
CloseBtn.BackgroundColor3 = Color3.fromRGB(26, 26, 32)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(220, 220, 230)
CloseBtn.TextStrokeTransparency = 1
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 12
CloseBtn.AutoButtonColor = false
CloseBtn.BorderSizePixel = 0
CloseBtn.ZIndex = 2020
CloseBtn.Parent = Card
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 5)
local closeStroke = Instance.new("UIStroke", CloseBtn)
closeStroke.Color = Color3.fromRGB(55, 55, 65)
closeStroke.Thickness = 1

local MainText = Instance.new("TextLabel")
MainText.Size = UDim2.new(1, -28, 0, 44)
MainText.Position = UDim2.new(0, 14, 0, 28)
MainText.BackgroundTransparency = 1
MainText.Text = "Этот чит еще в разработке"
MainText.TextColor3 = Color3.fromRGB(248, 248, 252)
MainText.TextStrokeTransparency = 1
MainText.TextScaled = true
MainText.Font = Enum.Font.GothamBold
MainText.ZIndex = 2012
MainText.Parent = Card

local Constraint = Instance.new("UITextSizeConstraint", MainText)
Constraint.MaxTextSize = 18
Constraint.MinTextSize = 12

local SubText = Instance.new("TextLabel")
SubText.Size = UDim2.new(1, -24, 0, 22)
SubText.Position = UDim2.new(0, 12, 1, -32)
SubText.BackgroundTransparency = 1
SubText.Text = "следить за разработкой чита: t.me/nexware222"
SubText.TextColor3 = Color3.fromRGB(155, 155, 168)
SubText.TextStrokeTransparency = 1
SubText.Font = Enum.Font.GothamMedium
SubText.TextSize = 11
SubText.ZIndex = 2012
SubText.Parent = Card

local closing = false
local function closeNotice()
	if closing then return end
	closing = true
	CloseBtn.Visible = false
	MainText.Visible = false
	SubText.Visible = false
	closeStroke.Transparency = 1
	stroke.Transparency = 1
	TopAccent.BackgroundTransparency = 1

	local tw = TweenService:Create(Card, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
		Size = UDim2.new(0, 280, 0, 90),
		BackgroundTransparency = 1
	})
	tw:Play()
	tw.Completed:Wait()
	ScreenGui:Destroy()
end

CloseBtn.MouseButton1Click:Connect(closeNotice)
CloseBtn.Activated:Connect(closeNotice)
