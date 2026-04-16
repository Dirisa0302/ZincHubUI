local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- FONT SYSTEM
local FONT = "rbxasset://fonts/families/GothamSSm.json"

local function SetFont(obj, size, weight)
	obj.FontFace = Font.new(FONT, weight or Enum.FontWeight.Bold, Enum.FontStyle.Normal)
	obj.TextSize = size
end

-- UI
local ZincHubUI = Instance.new("ScreenGui")
ZincHubUI.Name = "ZincHubUI"
ZincHubUI.ResetOnSpawn = false
ZincHubUI.Parent = PlayerGui

-- MAIN
local Main = Instance.new("Frame", ZincHubUI)
Main.Size = UDim2.new(0, 500, 0, 300)
Main.Position = UDim2.new(0.5, -250, 0.5, -150)
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Main.BackgroundColor3 = Color3.fromRGB(16,16,16)
Main.BorderSizePixel = 0
Instance.new("UICorner", Main)

-- HEADER
local Header = Instance.new("Frame", Main)
Header.Size = UDim2.new(1,0,0,40)
Header.BackgroundTransparency = 1

local Title = Instance.new("TextLabel", Header)
Title.Size = UDim2.new(1,-50,1,0)
Title.Position = UDim2.new(0,10,0,0)
Title.Text = "ZincHub by Dirisa0302"
Title.TextColor3 = Color3.new(1,1,1)
Title.BackgroundTransparency = 1
Title.TextXAlignment = Enum.TextXAlignment.Left
SetFont(Title,14,Enum.FontWeight.Bold)

-- TABS
local Tabs = Instance.new("Frame", Main)
Tabs.Position = UDim2.new(0,0,0,45)
Tabs.Size = UDim2.new(1,0,0,40)
Tabs.BackgroundTransparency = 1

local TabsLayout = Instance.new("UIListLayout", Tabs)
TabsLayout.FillDirection = Enum.FillDirection.Horizontal
TabsLayout.Padding = UDim.new(0,6)

local TabsPadding = Instance.new("UIPadding", Tabs)
TabsPadding.PaddingLeft = UDim.new(0,10)

local TabTemplate = Instance.new("TextButton", Tabs)
TabTemplate.Size = UDim2.new(0,100,1,-10)
TabTemplate.Text = "Main"
TabTemplate.BackgroundColor3 = Color3.fromRGB(50,50,50)
TabTemplate.Visible = false
TabTemplate.AutoButtonColor = false
Instance.new("UICorner", TabTemplate)
SetFont(TabTemplate,14,Enum.FontWeight.Bold)

-- CONTENT HOLDER
local ContentHolder = Instance.new("Frame", Main)
ContentHolder.Position = UDim2.new(0,0,0,90)
ContentHolder.Size = UDim2.new(1,0,1,-90)
ContentHolder.BackgroundTransparency = 1

-- CARD TEMPLATE
local CardTemplate = Instance.new("Frame", ContentHolder)
CardTemplate.Size = UDim2.new(0,230,0,50)
CardTemplate.BackgroundColor3 = Color3.fromRGB(26,26,26)
CardTemplate.Visible = false
CardTemplate.AutomaticSize = Enum.AutomaticSize.Y
Instance.new("UICorner", CardTemplate)

local CardTitle = Instance.new("TextLabel", CardTemplate)
CardTitle.Size = UDim2.new(1,0,0,25)
CardTitle.Text = "Card"
CardTitle.TextColor3 = Color3.new(1,1,1)
CardTitle.BackgroundTransparency = 1
SetFont(CardTitle,14,Enum.FontWeight.Bold)

local CardContent = Instance.new("Frame", CardTemplate)
CardContent.Position = UDim2.new(0,0,0,25)
CardContent.Size = UDim2.new(1,0,0,0)
CardContent.AutomaticSize = Enum.AutomaticSize.Y
CardContent.BackgroundTransparency = 1

local ContentLayout = Instance.new("UIListLayout", CardContent)
ContentLayout.Padding = UDim.new(0,6)

local Padding = Instance.new("UIPadding", CardContent)
Padding.PaddingLeft = UDim.new(0,8)
Padding.PaddingRight = UDim.new(0,8)
Padding.PaddingTop = UDim.new(0,6)
Padding.PaddingBottom = UDim.new(0,6)

-- TOGGLE TEMPLATE (UI GIỮ NGUYÊN)
local ToggleTemplate = Instance.new("Frame", CardContent)
ToggleTemplate.Size = UDim2.new(1,0,0,40)
ToggleTemplate.BackgroundColor3 = Color3.fromRGB(31,31,31)
ToggleTemplate.Visible = false
Instance.new("UICorner", ToggleTemplate)

local ToggleText = Instance.new("TextLabel", ToggleTemplate)
ToggleText.Size = UDim2.new(1,-50,1,0)
ToggleText.Text = "Toggle"
ToggleText.BackgroundTransparency = 1
ToggleText.TextColor3 = Color3.new(1,1,1)
SetFont(ToggleText,12,Enum.FontWeight.Bold)

local Box = Instance.new("Frame", ToggleTemplate)
Box.Size = UDim2.new(0,30,0,20)
Box.AnchorPoint = Vector2.new(1,0.5)
Box.Position = UDim2.new(1,-10,0.5,0)
Box.BackgroundColor3 = Color3.fromRGB(60,60,60)
Instance.new("UICorner", Box)

local Tick = Instance.new("Frame", Box)
Tick.Size = UDim2.new(1,-6,1,-6)
Tick.Position = UDim2.new(0,3,0,3)
Tick.BackgroundColor3 = Color3.new(1,1,1)
Instance.new("UICorner", Tick)

-- BUTTON TEMPLATE
local ButtonTemplate = Instance.new("TextButton", CardContent)
ButtonTemplate.Size = UDim2.new(1,0,0,40)
ButtonTemplate.Text = "Button"
ButtonTemplate.Visible = false
ButtonTemplate.BackgroundColor3 = Color3.fromRGB(31,31,31)
ButtonTemplate.AutoButtonColor = false
Instance.new("UICorner", ButtonTemplate)
SetFont(ButtonTemplate,12,Enum.FontWeight.Bold)

-- SLIDER TEMPLATE
local SliderTemplate = Instance.new("Frame", CardContent)
SliderTemplate.Size = UDim2.new(1,0,0,55)
SliderTemplate.BackgroundColor3 = Color3.fromRGB(36,36,36)
SliderTemplate.Visible = false
Instance.new("UICorner", SliderTemplate)

local Top = Instance.new("Frame", SliderTemplate)
Top.Size = UDim2.new(1,0,0,20)
Top.BackgroundTransparency = 1

local STitle = Instance.new("TextLabel", Top)
STitle.Size = UDim2.new(0.7,0,1,0)
STitle.Text = "Distance Bring"
STitle.BackgroundTransparency = 1
STitle.TextColor3 = Color3.new(1,1,1)
SetFont(STitle,12,Enum.FontWeight.Bold)

local SValue = Instance.new("TextLabel", Top)
SValue.AnchorPoint = Vector2.new(1,0)
SValue.Position = UDim2.new(1,-10,0,0)
SValue.Size = UDim2.new(0.3,0,1,0)
SValue.Text = "150"
SValue.BackgroundTransparency = 1
SValue.TextColor3 = Color3.fromRGB(180,180,180)
SetFont(SValue,12,Enum.FontWeight.Regular)

-- NOTIFY SYSTEM
local NotifyHolder = Instance.new("Frame", ZincHubUI)
NotifyHolder.AnchorPoint = Vector2.new(1,1)
NotifyHolder.Position = UDim2.new(1,-10,1,-10)
NotifyHolder.Size = UDim2.new(0,320,1,0)
NotifyHolder.BackgroundTransparency = 1

local NotifyLayout = Instance.new("UIListLayout", NotifyHolder)
NotifyLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
NotifyLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
NotifyLayout.Padding = UDim.new(0,8)

local NotificationTemplate = Instance.new("Frame")
NotificationTemplate.Size = UDim2.new(0,300,0,60)
NotificationTemplate.BackgroundColor3 = Color3.fromRGB(31,31,31)
NotificationTemplate.BorderSizePixel = 0
NotificationTemplate.Visible = false
NotificationTemplate.Parent = ZincHubUI
Instance.new("UICorner", NotificationTemplate)

local Stroke = Instance.new("UIStroke", NotificationTemplate)
Stroke.Color = Color3.fromRGB(255,255,255)

local NotificationText = Instance.new("TextLabel", NotificationTemplate)
NotificationText.Name = "Content"
NotificationText.Size = UDim2.new(1,-20,1,-10)
NotificationText.Position = UDim2.new(0,10,0,5)
NotificationText.TextColor3 = Color3.fromRGB(255,255,255)
NotificationText.TextSize = 18
NotificationText.TextXAlignment = Enum.TextXAlignment.Left
NotificationText.BackgroundTransparency = 1
NotificationText.FontFace = Font.new(FONT, Enum.FontWeight.Bold)

-- NOTIFY FUNCTION
local function Notify(data)
	local notif = NotificationTemplate:Clone()
	notif.Parent = NotifyHolder
	notif.Visible = true
	notif.Size = UDim2.new(0,280,0,0)

	local text = notif:FindFirstChild("Content")
	if text then
		text.Text = data.Content or "Notification"
	end

	TweenService:Create(notif, TweenInfo.new(0.25), {
		Size = UDim2.new(0,300,0,60)
	}):Play()

	if data.Duration then
		task.spawn(function()
			task.wait(data.Duration)
			if notif then
				TweenService:Create(notif, TweenInfo.new(0.2), {
					Size = UDim2.new(0,300,0,0),
					BackgroundTransparency = 1
				}):Play()

				task.wait(0.2)
				notif:Destroy()
			end
		end)
	end
end

return {
	UI = ZincHubUI,
	Notify = Notify,
	TabTemplate = TabTemplate,
	CardTemplate = CardTemplate
}