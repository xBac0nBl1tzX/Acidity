--// Acid Lib v1 - Part 1 (Core)

local Players = game:GetService("Players")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local Acid = {}
Acid.__index = Acid

pcall(function()
	local Old = PlayerGui:FindFirstChild("AcidLib")
	if Old then
		Old:Destroy()
	end
end)

--// ScreenGui

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AcidLib"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PlayerGui

--// Main Window

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0,650,0,420)
Main.Position = UDim2.new(.5,-325,.5,-210)
Main.BackgroundColor3 = Color3.fromRGB(12,12,12)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0,12)
MainCorner.Parent = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(0,255,120)
MainStroke.Thickness = 2
MainStroke.Parent = Main

--// TopBar

local TopBar = Instance.new("Frame")
TopBar.Name = "TopBar"
TopBar.Size = UDim2.new(1,0,0,38)
TopBar.BackgroundColor3 = Color3.fromRGB(18,18,18)
TopBar.BorderSizePixel = 0
TopBar.Parent = Main

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0,12)
TopCorner.Parent = TopBar

local Fix = Instance.new("Frame")
Fix.Size = UDim2.new(1,0,0,12)
Fix.Position = UDim2.new(0,0,1,-12)
Fix.BackgroundColor3 = TopBar.BackgroundColor3
Fix.BorderSizePixel = 0
Fix.Parent = TopBar

--// Title

local Title = Instance.new("TextLabel")
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0,12,0,0)
Title.Size = UDim2.new(1,-150,1,0)
Title.Font = Enum.Font.GothamBold
Title.Text = "🧪 Acid Library"
Title.TextSize = 18
Title.TextColor3 = Color3.fromRGB(0,255,120)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

--// Sidebar

local Sidebar = Instance.new("ScrollingFrame")
Sidebar.Name = "Sidebar"
Sidebar.Position = UDim2.new(0,0,0,38)
Sidebar.Size = UDim2.new(0,170,1,-38)
Sidebar.BackgroundColor3 = Color3.fromRGB(16,16,16)
Sidebar.BorderSizePixel = 0
Sidebar.ScrollBarThickness = 3
Sidebar.AutomaticCanvasSize = Enum.AutomaticSize.Y
Sidebar.CanvasSize = UDim2.new()
Sidebar.Parent = Main

local SidebarLayout = Instance.new("UIListLayout")
SidebarLayout.Padding = UDim.new(0,6)
SidebarLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
SidebarLayout.SortOrder = Enum.SortOrder.LayoutOrder
SidebarLayout.Parent = Sidebar

local SidebarPadding = Instance.new("UIPadding")
SidebarPadding.PaddingTop = UDim.new(0,8)
SidebarPadding.PaddingLeft = UDim.new(0,8)
SidebarPadding.PaddingRight = UDim.new(0,8)
SidebarPadding.Parent = Sidebar

--// Separator

local Separator = Instance.new("Frame")
Separator.Name = "Separator"
Separator.Size = UDim2.new(0,2,1,-38)
Separator.Position = UDim2.new(0,170,0,38)
Separator.BackgroundColor3 = Color3.fromRGB(0,255,120)
Separator.BorderSizePixel = 0
Separator.Parent = Main

--// Content Holder

local Content = Instance.new("Frame")
Content.Name = "Content"
Content.Position = UDim2.new(0,172,0,38)
Content.Size = UDim2.new(1,-172,1,-38)
Content.BackgroundColor3 = Color3.fromRGB(20,20,20)
Content.BorderSizePixel = 0
Content.ClipsDescendants = true
Content.Parent = Main

local ContentPadding = Instance.new("UIPadding")
ContentPadding.PaddingTop = UDim.new(0,10)
ContentPadding.PaddingLeft = UDim.new(0,10)
ContentPadding.PaddingRight = UDim.new(0,10)
ContentPadding.PaddingBottom = UDim.new(0,10)
ContentPadding.Parent = Content

local ContentCorner = Instance.new("UICorner")
ContentCorner.CornerRadius = UDim.new(0,10)
ContentCorner.Parent = Content

--// Store

Acid.ScreenGui = ScreenGui
Acid.Main = Main
Acid.TopBar = TopBar
Acid.Sidebar = Sidebar
Acid.Content = Content

print("🧪 Acid Lib Part 1 Loaded")

--// Part 2 - Top Button Animations & Close

local TweenService = game:GetService("TweenService")

local function AnimateButton(Button)

	local Scale = Instance.new("UIScale")
	Scale.Scale = 1
	Scale.Parent = Button

	local Stroke = Instance.new("UIStroke")
	Stroke.Color = Color3.fromRGB(0,255,120)
	Stroke.Thickness = 0
	Stroke.Transparency = 1
	Stroke.Parent = Button

	local HoverTween = TweenInfo.new(
		0.18,
		Enum.EasingStyle.Quart,
		Enum.EasingDirection.Out
	)

	local ClickTween = TweenInfo.new(
		0.08,
		Enum.EasingStyle.Quad,
		Enum.EasingDirection.Out
	)

	Button.MouseEnter:Connect(function()

		TweenService:Create(Button, HoverTween,{
			BackgroundColor3 = Color3.fromRGB(0,255,120)
		}):Play()

		TweenService:Create(Scale, HoverTween,{
			Scale = 1.08
		}):Play()

		TweenService:Create(Stroke, HoverTween,{
			Transparency = 0,
			Thickness = 1.5
		}):Play()

	end)

	Button.MouseLeave:Connect(function()

		TweenService:Create(Button, HoverTween,{
			BackgroundColor3 = Color3.fromRGB(30,30,30)
		}):Play()

		TweenService:Create(Scale, HoverTween,{
			Scale = 1
		}):Play()

		TweenService:Create(Stroke, HoverTween,{
			Transparency = 1,
			Thickness = 0
		}):Play()

	end)

	Button.MouseButton1Down:Connect(function()

		local Down = TweenService:Create(
			Scale,
			ClickTween,
			{Scale = 0.90}
		)

		local Up = TweenService:Create(
			Scale,
			ClickTween,
			{Scale = 1.08}
		)

		Down:Play()
		Down.Completed:Wait()
		Up:Play()

	end)

end

AnimateButton(Minimize)
AnimateButton(Maximize)
AnimateButton(Close)

--// Close Animation

Close.MouseButton1Click:Connect(function()

	local WindowScale = Instance.new("UIScale")
	WindowScale.Scale = 1
	WindowScale.Parent = Main

	TweenService:Create(
		WindowScale,
		TweenInfo.new(
			0.2,
			Enum.EasingStyle.Back,
			Enum.EasingDirection.In
		),
		{
			Scale = 0.8
		}
	):Play()

	TweenService:Create(
		Main,
		TweenInfo.new(
			0.2,
			Enum.EasingStyle.Quad,
			Enum.EasingDirection.In
		),
		{
			BackgroundTransparency = 1
		}
	):Play()

	task.wait(0.2)

	ScreenGui:Destroy()

end)

print("Acid Lib Part 2 Loaded")

--// Part 3 - Draggable TopBar

local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local dragging = false
local dragInput
local dragStart
local startPos

local function Update(input)
	local delta = input.Position - dragStart

	TweenService:Create(
		Main,
		TweenInfo.new(
			0.05,
			Enum.EasingStyle.Linear,
			Enum.EasingDirection.Out
		),
		{
			Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		}
	):Play()
end

TopBar.InputBegan:Connect(function(input)

	if input.UserInputType == Enum.UserInputType.MouseButton1
	or input.UserInputType == Enum.UserInputType.Touch then

		dragging = true
		dragStart = input.Position
		startPos = Main.Position

		input.Changed:Connect(function()

			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end

		end)

	end

end)

TopBar.InputChanged:Connect(function(input)

	if input.UserInputType == Enum.UserInputType.MouseMovement
	or input.UserInputType == Enum.UserInputType.Touch then

		dragInput = input

	end

end)

UserInputService.InputChanged:Connect(function(input)

	if dragging and input == dragInput then
		Update(input)
	end

end)

print("TopBar Drag Loaded")

--// Part 4 - Minimize & Maximize

local NormalSize = Main.Size
local NormalPosition = Main.Position

local Minimized = false
local Maximized = false

local WindowTween = TweenInfo.new(
	0.25,
	Enum.EasingStyle.Quart,
	Enum.EasingDirection.Out
)

--// Minimize

Minimize.MouseButton1Click:Connect(function()

	if Maximized then return end

	if not Minimized then

		Minimized = true

		Sidebar.Visible = false
		Separator.Visible = false
		Content.Visible = false

		TweenService:Create(
			Main,
			WindowTween,
			{
				Size = UDim2.new(0,650,0,38)
			}
		):Play()

	else

		Minimized = false

		TweenService:Create(
			Main,
			WindowTween,
			{
				Size = NormalSize
			}
		):Play()

		task.wait(0.25)

		Sidebar.Visible = true
		Separator.Visible = true
		Content.Visible = true

	end

end)

--// Maximize

Maximize.MouseButton1Click:Connect(function()

	if Minimized then return end

	if not Maximized then

		Maximized = true

		NormalSize = Main.Size
		NormalPosition = Main.Position

		Maximize.Text = "❐"

		TweenService:Create(
			Main,
			WindowTween,
			{
				Size = UDim2.new(0.9,0,0.9,0),
				Position = UDim2.new(0.05,0,0.05,0)
			}
		):Play()

	else

		Maximized = false

		Maximize.Text = "□"

		TweenService:Create(
			Main,
			WindowTween,
			{
				Size = NormalSize,
				Position = NormalPosition
			}
		):Play()

	end

end)

print("Minimize & Maximize Loaded")

--// Part 5 - Splash Screen

function Acid:CreateSplash(Settings)

	local Text = Settings.Text or "Loading..."

	local Splash = Instance.new("Frame")
	Splash.Name = "Splash"
	Splash.Size = UDim2.new(1,0,1,0)
	Splash.Position = UDim2.new(0,0,0,0)
	Splash.BackgroundColor3 = Color3.fromRGB(0,0,0)
	Splash.BorderSizePixel = 0
	Splash.ZIndex = 999
	Splash.Parent = ScreenGui

	local Label = Instance.new("TextLabel")
	Label.BackgroundTransparency = 1
	Label.Size = UDim2.new(1,0,1,0)
	Label.Font = Enum.Font.GothamBold
	Label.Text = ""
	Label.TextSize = 32
	Label.TextColor3 = Color3.fromRGB(0,255,120)
	Label.TextStrokeTransparency = 0.7
	Label.ZIndex = 1000
	Label.Parent = Splash

	local Scale = Instance.new("UIScale")
	Scale.Scale = 0.9
	Scale.Parent = Label

	-- Fade In
	Splash.BackgroundTransparency = 1

	TweenService:Create(
		Splash,
		TweenInfo.new(0.3, Enum.EasingStyle.Quad),
		{
			BackgroundTransparency = 0
		}
	):Play()

	TweenService:Create(
		Scale,
		TweenInfo.new(0.35, Enum.EasingStyle.Back),
		{
			Scale = 1
		}
	):Play()

	-- Typewriter
	for i = 1, #Text do
		Label.Text = string.sub(Text, 1, i)
		task.wait(0.075)
	end

	task.wait(2)

	-- Fade Out
	TweenService:Create(
		Splash,
		TweenInfo.new(0.4, Enum.EasingStyle.Quad),
		{
			BackgroundTransparency = 1
		}
	):Play()

	TweenService:Create(
		Label,
		TweenInfo.new(0.4),
		{
			TextTransparency = 1,
			TextStrokeTransparency = 1
		}
	):Play()

	task.wait(0.4)

	Splash:Destroy()

end

print("Splash Loaded")

--// Part 6 - Notifications

local NotificationHolder = ScreenGui:FindFirstChild("NotificationHolder")

if not NotificationHolder then

	NotificationHolder = Instance.new("Frame")
	NotificationHolder.Name = "NotificationHolder"
	NotificationHolder.AnchorPoint = Vector2.new(1,0)
	NotificationHolder.Position = UDim2.new(1,-15,0,15)
	NotificationHolder.Size = UDim2.new(0,320,1,-30)
	NotificationHolder.BackgroundTransparency = 1
	NotificationHolder.Parent = ScreenGui

	local Layout = Instance.new("UIListLayout")
	Layout.Padding = UDim.new(0,8)
	Layout.FillDirection = Enum.FillDirection.Vertical
	Layout.HorizontalAlignment = Enum.HorizontalAlignment.Right
	Layout.SortOrder = Enum.SortOrder.LayoutOrder
	Layout.Parent = NotificationHolder

end

function Acid:CreateNotif(Settings)

	local Title = Settings.Title or "Notification"
	local Text = Settings.Text or ""
	local Duration = Settings.Duration or 3

	local Notif = Instance.new("Frame")
	Notif.Size = UDim2.new(0,300,0,72)
	Notif.BackgroundColor3 = Color3.fromRGB(18,18,18)
	Notif.BorderSizePixel = 0
	Notif.ClipsDescendants = true
	Notif.Parent = NotificationHolder

	local Corner = Instance.new("UICorner")
	Corner.CornerRadius = UDim.new(0,8)
	Corner.Parent = Notif

	local Stroke = Instance.new("UIStroke")
	Stroke.Color = Color3.fromRGB(0,255,120)
	Stroke.Thickness = 2
	Stroke.Parent = Notif

	local TitleLabel = Instance.new("TextLabel")
	TitleLabel.BackgroundTransparency = 1
	TitleLabel.Position = UDim2.new(0,12,0,8)
	TitleLabel.Size = UDim2.new(1,-24,0,20)
	TitleLabel.Font = Enum.Font.GothamBold
	TitleLabel.Text = Title
	TitleLabel.TextSize = 17
	TitleLabel.TextColor3 = Color3.fromRGB(0,255,120)
	TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
	TitleLabel.Parent = Notif

	local TextLabel = Instance.new("TextLabel")
	TextLabel.BackgroundTransparency = 1
	TextLabel.Position = UDim2.new(0,12,0,30)
	TextLabel.Size = UDim2.new(1,-24,0,34)
	TextLabel.Font = Enum.Font.Gotham
	TextLabel.Text = Text
	TextLabel.TextWrapped = true
	TextLabel.TextColor3 = Color3.new(1,1,1)
	TextLabel.TextSize = 14
	TextLabel.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel.TextYAlignment = Enum.TextYAlignment.Top
	TextLabel.Parent = Notif

	local Scale = Instance.new("UIScale")
	Scale.Scale = 0.9
	Scale.Parent = Notif

	Notif.Position = UDim2.new(1,350,0,0)
	Notif.BackgroundTransparency = 1
	TitleLabel.TextTransparency = 1
	TextLabel.TextTransparency = 1
	Stroke.Transparency = 1

	TweenService:Create(Notif,TweenInfo.new(0.25,Enum.EasingStyle.Quart),{
		Position = UDim2.new(0,0,0,0),
		BackgroundTransparency = 0
	}):Play()

	TweenService:Create(Scale,TweenInfo.new(0.25,Enum.EasingStyle.Back),{
		Scale = 1
	}):Play()

	TweenService:Create(TitleLabel,TweenInfo.new(0.25),{
		TextTransparency = 0
	}):Play()

	TweenService:Create(TextLabel,TweenInfo.new(0.25),{
		TextTransparency = 0
	}):Play()

	TweenService:Create(Stroke,TweenInfo.new(0.25),{
		Transparency = 0
	}):Play()

	task.delay(Duration,function()

		TweenService:Create(Notif,TweenInfo.new(0.25,Enum.EasingStyle.Quart),{
			Position = UDim2.new(1,350,0,0),
			BackgroundTransparency = 1
		}):Play()

		TweenService:Create(Scale,TweenInfo.new(0.25),{
			Scale = 0.9
		}):Play()

		TweenService:Create(TitleLabel,TweenInfo.new(0.25),{
			TextTransparency = 1
		}):Play()

		TweenService:Create(TextLabel,TweenInfo.new(0.25),{
			TextTransparency = 1
		}):Play()

		TweenService:Create(Stroke,TweenInfo.new(0.25),{
			Transparency = 1
		}):Play()

		task.wait(0.3)
		Notif:Destroy()

	end)

end

print("Notification Loaded")

--// Part 7A - Variables

local Tabs = {}
local CurrentTab = nil

local Tab = {}
Tab.__index = Tab

function Acid:CreateTab(TabName)

	local Button = Instance.new("TextButton")
	
--// Tab Page

local Page = Instance.new("ScrollingFrame")
Page.Name = TabName
Page.Size = UDim2.new(1,0,1,0)
Page.Position = UDim2.new(0,0,0,0)
Page.BackgroundTransparency = 1
Page.BorderSizePixel = 0
Page.Visible = false
Page.CanvasSize = UDim2.new()
Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
Page.ScrollBarThickness = 4
Page.Parent = Content

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0,8)
Layout.SortOrder = Enum.SortOrder.LayoutOrder
Layout.Parent = Page

local Padding = Instance.new("UIPadding")
Padding.PaddingTop = UDim.new(0,10)
Padding.PaddingLeft = UDim.new(0,10)
Padding.PaddingRight = UDim.new(0,10)
Padding.PaddingBottom = UDim.new(0,10)
Padding.Parent = Page

-- Store in Tab object
local NewTab = setmetatable({}, Tab)
NewTab.Page = Page
NewTab.Button = Button

table.insert(Tabs, NewTab)

--// First Tab

if not CurrentTab then
	CurrentTab = NewTab

	Page.Visible = true
	Button.BackgroundColor3 = Color3.fromRGB(0,255,120)
	Button.TextColor3 = Color3.fromRGB(12,12,12)
end

--// Switch Tabs

Button.MouseButton1Click:Connect(function()

	if CurrentTab then
		CurrentTab.Page.Visible = false
		CurrentTab.Button.BackgroundColor3 = Color3.fromRGB(30,30,30)
		CurrentTab.Button.TextColor3 = Color3.fromRGB(255,255,255)
	end

	CurrentTab = NewTab

	Page.Visible = true

	Button.BackgroundColor3 = Color3.fromRGB(0,255,120)
	Button.TextColor3 = Color3.fromRGB(12,12,12)

end)

print("Created Tab:", TabName)

return NewTab

end

--// Part 8 - Button

function Tab:CreateButton(Settings)

	local Title = Settings.Title or "Button"
	local Callback = Settings.Callback or function() end

	local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, 0, 0, 32)
    Button.BackgroundColor3 = Color3.fromRGB(30,30,30)
    Button.BorderSizePixel = 0
    Button.Text = TabName
    Button.Font = Enum.Font.GothamBold
    Button.TextSize = 14
    Button.TextColor3 = Color3.fromRGB(255,255,255)
    Button.Parent = Sidebar

	local Corner = Instance.new("UICorner")
	Corner.CornerRadius = UDim.new(0,8)
	Corner.Parent = Button

	local Scale = Instance.new("UIScale")
	Scale.Parent = Button

	local Stroke = Instance.new("UIStroke")
	Stroke.Color = Color3.fromRGB(0,255,120)
	Stroke.Thickness = 0
	Stroke.Transparency = 1
	Stroke.Parent = Button

	local TweenService = game:GetService("TweenService")

	local HoverInfo = TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
	local ClickInfo = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

	Button.MouseEnter:Connect(function()

		TweenService:Create(Button, HoverInfo, {
			BackgroundColor3 = Color3.fromRGB(40,40,40)
		}):Play()

		TweenService:Create(Scale, HoverInfo, {
			Scale = 1.03
		}):Play()

		TweenService:Create(Stroke, HoverInfo, {
			Transparency = 0,
			Thickness = 1.5
		}):Play()

	end)

	Button.MouseLeave:Connect(function()

		TweenService:Create(Button, HoverInfo, {
			BackgroundColor3 = Color3.fromRGB(30,30,30)
		}):Play()

		TweenService:Create(Scale, HoverInfo, {
			Scale = 1
		}):Play()

		TweenService:Create(Stroke, HoverInfo, {
			Transparency = 1,
			Thickness = 0
		}):Play()

	end)

	Button.MouseButton1Down:Connect(function()

		local Down = TweenService:Create(Scale, ClickInfo, {
			Scale = 0.95
		})

		local Up = TweenService:Create(Scale, ClickInfo, {
			Scale = 1.03
		})

		Down:Play()
		Down.Completed:Wait()
		Up:Play()

		pcall(function()
			Callback()
		end)

	end)

	return Button

end

--// Part 9 - Toggle

function Tab:CreateToggle(Settings)

	local Title = Settings.Title or "Toggle"
	local Default = Settings.Default or false
	local Callback = Settings.Callback or function() end

	local State = Default

	local Toggle = Instance.new("Frame")
	Toggle.Size = UDim2.new(1,0,0,38)
	Toggle.BackgroundColor3 = Color3.fromRGB(30,30,30)
	Toggle.BorderSizePixel = 0
	Toggle.Parent = self.Page

	local Corner = Instance.new("UICorner")
	Corner.CornerRadius = UDim.new(0,8)
	Corner.Parent = Toggle

	local Label = Instance.new("TextLabel")
	Label.BackgroundTransparency = 1
	Label.Position = UDim2.new(0,12,0,0)
	Label.Size = UDim2.new(1,-80,1,0)
	Label.Font = Enum.Font.GothamBold
	Label.Text = Title
	Label.TextSize = 16
	Label.TextColor3 = Color3.fromRGB(255,255,255)
	Label.TextXAlignment = Enum.TextXAlignment.Left
	Label.Parent = Toggle

	--// Switch background
	local SwitchBack = Instance.new("Frame")
	SwitchBack.Size = UDim2.new(0,46,0,22)
	SwitchBack.Position = UDim2.new(1,-58,0.5,-11)
	SwitchBack.BackgroundColor3 = Color3.fromRGB(60,60,60)
	SwitchBack.BorderSizePixel = 0
	SwitchBack.Parent = Toggle

	local SwitchCorner = Instance.new("UICorner")
	SwitchCorner.CornerRadius = UDim.new(1,0)
	SwitchCorner.Parent = SwitchBack

	--// Circle
	local Circle = Instance.new("Frame")
	Circle.Size = UDim2.new(0,18,0,18)
	Circle.Position = UDim2.new(0,2,0.5,-9)
	Circle.BackgroundColor3 = Color3.fromRGB(255,255,255)
	Circle.BorderSizePixel = 0
	Circle.Parent = SwitchBack

	local CircleCorner = Instance.new("UICorner")
	CircleCorner.CornerRadius = UDim.new(1,0)
	CircleCorner.Parent = Circle

	local TweenService = game:GetService("TweenService")

	local function Update()

		if State then
			TweenService:Create(SwitchBack, TweenInfo.new(0.2), {
				BackgroundColor3 = Color3.fromRGB(0,255,120)
			}):Play()

			TweenService:Create(Circle, TweenInfo.new(0.2), {
				Position = UDim2.new(1,-20,0.5,-9)
			}):Play()
		else
			TweenService:Create(SwitchBack, TweenInfo.new(0.2), {
				BackgroundColor3 = Color3.fromRGB(60,60,60)
			}):Play()

			TweenService:Create(Circle, TweenInfo.new(0.2), {
				Position = UDim2.new(0,2,0.5,-9)
			}):Play()
		end

		pcall(function()
			Callback(State)
		end)

	end

	Update()

	Toggle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then

			State = not State
			Update()

		end
	end)

	return {
		Set = function(_, value)
			State = value
			Update()
		end,

		Get = function()
			return State
		end
	}

end

--// Part 10 - Textbox (Modes)

function Tab:CreateTextbox(Settings)

	local Title = Settings.Title or "Textbox"
	local Placeholder = Settings.Placeholder or "Type here..."
	local Mode = Settings.Mode or "Text" -- "Text" or "Number"
	local Callback = Settings.Callback or function() end

	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.new(1,0,0,60)
	Frame.BackgroundColor3 = Color3.fromRGB(30,30,30)
	Frame.BorderSizePixel = 0
	Frame.Parent = self.Page

	local Corner = Instance.new("UICorner")
	Corner.CornerRadius = UDim.new(0,8)
	Corner.Parent = Frame

	local Label = Instance.new("TextLabel")
	Label.BackgroundTransparency = 1
	Label.Position = UDim2.new(0,12,0,6)
	Label.Size = UDim2.new(1,-24,0,18)
	Label.Font = Enum.Font.GothamBold
	Label.Text = Title
	Label.TextSize = 15
	Label.TextColor3 = Color3.fromRGB(255,255,255)
	Label.TextXAlignment = Enum.TextXAlignment.Left
	Label.Parent = Frame

	local Box = Instance.new("TextBox")
	Box.Position = UDim2.new(0,12,0,28)
	Box.Size = UDim2.new(1,-24,0,26)
	Box.BackgroundColor3 = Color3.fromRGB(20,20,20)
	Box.BorderSizePixel = 0
	Box.PlaceholderText = Placeholder
	Box.Text = ""
	Box.ClearTextOnFocus = false
	Box.Font = Enum.Font.Gotham
	Box.TextSize = 14
	Box.TextColor3 = Color3.fromRGB(255,255,255)
	Box.Parent = Frame

	local Corner2 = Instance.new("UICorner")
	Corner2.CornerRadius = UDim.new(0,6)
	Corner2.Parent = Box

	--// Mode handling

	Box:GetPropertyChangedSignal("Text"):Connect(function()

		if Mode == "Number" then
			local filtered = Box.Text:gsub("%D", "") -- remove non-numbers
			if Box.Text ~= filtered then
				Box.Text = filtered
			end
		end

	end)

	Box.FocusLost:Connect(function(enterPressed)
		if enterPressed then

			local value = Box.Text

			if Mode == "Number" then
				value = tonumber(value) or 0
			end

			pcall(function()
				Callback(value)
			end)

		end
	end)

	return Box

end

--// Part 11 - Dropdown

function Tab:CreateDropdown(Settings)

	local Title = Settings.Title or "Dropdown"
	local Options = Settings.Options or {}
	local Default = Settings.Default or Options[1] or "None"
	local Callback = Settings.Callback or function() end

	local Open = false
	local Selected = Default

	local Holder = Instance.new("Frame")
	Holder.Size = UDim2.new(1,0,0,40)
	Holder.BackgroundColor3 = Color3.fromRGB(30,30,30)
	Holder.BorderSizePixel = 0
	Holder.ClipsDescendants = true
	Holder.Parent = self.Page

	local Corner = Instance.new("UICorner")
	Corner.CornerRadius = UDim.new(0,8)
	Corner.Parent = Holder

	local Button = Instance.new("TextButton")
	Button.Size = UDim2.new(1,0,0,40)
	Button.BackgroundTransparency = 1
	Button.Text = ""
	Button.Parent = Holder

	local Label = Instance.new("TextLabel")
	Label.BackgroundTransparency = 1
	Label.Position = UDim2.new(0,12,0,0)
	Label.Size = UDim2.new(0.6,0,1,0)
	Label.Font = Enum.Font.GothamBold
	Label.Text = Title
	Label.TextSize = 15
	Label.TextColor3 = Color3.fromRGB(255,255,255)
	Label.TextXAlignment = Enum.TextXAlignment.Left
	Label.Parent = Holder

	local Value = Instance.new("TextLabel")
	Value.BackgroundTransparency = 1
	Value.Position = UDim2.new(0.4,0,0,0)
	Value.Size = UDim2.new(0.6,-12,1,0)
	Value.Font = Enum.Font.Gotham
	Value.Text = Selected .. " ▼"
	Value.TextSize = 14
	Value.TextColor3 = Color3.fromRGB(200,200,200)
	Value.TextXAlignment = Enum.TextXAlignment.Right
	Value.Parent = Holder

	local List = Instance.new("Frame")
	List.Position = UDim2.new(0,0,0,40)
	List.Size = UDim2.new(1,0,0,0)
	List.BackgroundTransparency = 1
	List.Parent = Holder

	local Layout = Instance.new("UIListLayout")
	Layout.Padding = UDim.new(0,4)
	Layout.Parent = List

	local function UpdateSize()
		if Open then
			Holder:TweenSize(
				UDim2.new(1,0,0,40 + (#Options * 32)),
				Enum.EasingDirection.Out,
				Enum.EasingStyle.Quart,
				0.2,
				true
			)
		else
			Holder:TweenSize(
				UDim2.new(1,0,0,40),
				Enum.EasingDirection.Out,
				Enum.EasingStyle.Quart,
				0.2,
				true
			)
		end
	end

	Button.MouseButton1Click:Connect(function()
		Open = not Open
		UpdateSize()
		Value.Text = Selected .. (Open and " ▲" or " ▼")
	end)

	for _, option in ipairs(Options) do

		local Opt = Instance.new("TextButton")
		Opt.Size = UDim2.new(1,0,0,28)
		Opt.BackgroundColor3 = Color3.fromRGB(20,20,20)
		Opt.BorderSizePixel = 0
		Opt.Text = option
		Opt.Font = Enum.Font.Gotham
		Opt.TextSize = 14
		Opt.TextColor3 = Color3.fromRGB(255,255,255)
		Opt.Parent = List

		local Corner2 = Instance.new("UICorner")
		Corner2.CornerRadius = UDim.new(0,6)
		Corner2.Parent = Opt

		Opt.MouseButton1Click:Connect(function()

			Selected = option
			Value.Text = Selected .. " ▼"

			Open = false
			UpdateSize()

			pcall(function()
				Callback(option)
			end)

		end)

	end

	Callback(Default)

	return Holder

end

return Acid
