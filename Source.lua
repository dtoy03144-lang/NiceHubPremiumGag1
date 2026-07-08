local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")

local function createTween(instance, info, propertyTable)
	return TweenService:Create(instance, info, propertyTable)
end
--RAM_States.TrowelSavePosition
local RAM_States= {
	TrowelSavePosition = Vector3.new(0,0,0),
}
local function serializeValue(value)
	if typeof(value) == "Vector3" then
		return {value.X, value.Y, value.Z}
	end
	return value
end
local function deserializeValue(value)
	if typeof(value) == "table" and #value == 3 and typeof(value[1]) == "number" then
		return Vector3.new(value[1], value[2], value[3])
	end
	return value
end
local states = {
	AutoBuyAllDailyDeal=false,
	CurrentSeed = "nothing",
	AutoPlant = false,
	DelayToPlant = 0.2,
	AutoEquipSeed = false,
	CurrentPositionState = "Player Position",
	SavedAutoPlantPosition = "none",
	Harvest12Mutations=false,
	ChosenVariants={},
	HarvestVariant=false,
	CurrentSprinklers={},
	ShovelSprinkler=false,
	HarvestSummer=false,
	selectedsummerseedshop={},
	AutoBuySelectedSummerSeeds=false,
	AutoBuyAllSummerSeeds=false,
	stopatevent=false,
	summeroptions="",
	autosubmitall=false,
	AutoBuyMultiSeeds={},
	AutoBuySelectedSeeds=false,
	AutoBuyAllSeeds=false,
	AutoBuyMultiGears={},
	AutoBuySelectedGear=false,
	AutoBuyAllGear=false,
	AutoBuyAllEgg=false,
	AutoBuyMultiEggs={},
	AutoBuySelectedEgg=false,
	AutoBuyMultiMerchant={},
	SelectedTrowel= {},
	PositionSelectTrowel="Player Position",
	AutoBuyAllMerchant =false,
	AutoBuySelectedMerchant=false,
	SelectedDailyDeal ={},
	AutoBuySelectedDailyDeal=false,
}

local FILE_NAME = "NICEHUB.json"

local function saveSettings()
	local success, err = pcall(function()
		local dataToSave = {}

		for key, value in pairs(states) do
			dataToSave[key] = serializeValue(value)
		end

		writefile(FILE_NAME, HttpService:JSONEncode(dataToSave))
	end)

	if not success then
		warn("Failed to save settings: " .. tostring(err))
	end
end

local function loadSettings()
	local success, err = pcall(function()
		if not isfile(FILE_NAME) then return end

		local content = readfile(FILE_NAME)
		local decoded = HttpService:JSONDecode(content)

		if not decoded then return end	

		for key, value in pairs(decoded) do
			if states[key] ~= nil then  -- רק אם המפתח קיים ב-states
				states[key] = deserializeValue(value)
			end
		end
	end)

	if not success then
		warn("Failed to load settings: " .. tostring(err))
	end
end
loadSettings()
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

function makeui()
	local G2L = {}

	G2L["1"] = Instance.new("ScreenGui", Player:WaitForChild("PlayerGui"))
	G2L["1"]["ZIndexBehavior"] = Enum.ZIndexBehavior.Sibling
	G2L["1"]["ResetOnSpawn"] = false

	G2L["Main"] = Instance.new("Frame", G2L["1"])
	G2L["Main"]["BorderSizePixel"] = 0
	G2L["Main"]["BackgroundColor3"] = Color3.fromRGB(10, 12, 16)
	G2L["Main"]["Size"] = UDim2.new(0.3, 0, 0.4, 0)
	G2L["Main"]["Position"] = UDim2.new(0.5, -260, 0.5, -180)
	G2L["Main"]["ClipsDescendants"] = false

	local mainCorner = Instance.new("UICorner", G2L["Main"])
	mainCorner.CornerRadius = UDim.new(0, 8)

	local mainStroke = Instance.new("UIStroke", G2L["Main"])
	mainStroke.Color = Color3.fromRGB(28, 33, 43)
	mainStroke.Thickness = 1

	local mainGradient = Instance.new("UIGradient", G2L["Main"])
	mainGradient.Rotation = 90
	mainGradient.Color = ColorSequence.new{
		ColorSequenceKeypoint.new(0, Color3.fromRGB(14, 17, 23)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 12, 16))
	}

	G2L["TopBar"] = Instance.new("Frame", G2L["Main"])
	G2L["TopBar"]["Size"] = UDim2.new(1, 0, 0, 42)
	G2L["TopBar"]["BackgroundTransparency"] = 1

	G2L["Title"] = Instance.new("TextLabel", G2L["TopBar"])
	G2L["Title"]["Size"] = UDim2.new(0, 150, 1, 0)
	G2L["Title"]["Position"] = UDim2.new(0, 16, 0, 0)
	G2L["Title"]["BackgroundTransparency"] = 1
	G2L["Title"]["FontFace"] = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
	G2L["Title"]["TextColor3"] = Color3.fromRGB(255, 255, 255)
	G2L["Title"]["TextSize"] = 16
	G2L["Title"]["TextXAlignment"] = Enum.TextXAlignment.Left
	G2L["Title"]["Text"] = "<font color='rgb(14, 165, 233)'>Premium Nice Hub</font>"
	G2L["Title"]["RichText"] = true
	G2L["Title"].Font = Enum.Font.FredokaOne

	G2L["CloseBtn"] = Instance.new("TextButton", G2L["TopBar"])
	G2L["CloseBtn"]["Size"] = UDim2.new(0, 24, 0, 24)
	G2L["CloseBtn"]["Position"] = UDim2.new(1, -32, 0.5, -12)
	G2L["CloseBtn"]["BackgroundColor3"] = Color3.fromRGB(20, 24, 33)
	G2L["CloseBtn"]["Text"] = "X"
	G2L["CloseBtn"]["TextColor3"] = Color3.fromRGB(239, 68, 68)
	G2L["CloseBtn"]["TextSize"] = 12
	G2L["CloseBtn"]["Font"] = Enum.Font.SourceSansBold
	Instance.new("UICorner", G2L["CloseBtn"]).CornerRadius = UDim.new(0, 4)
	local closeStroke = Instance.new("UIStroke", G2L["CloseBtn"])
	closeStroke.Color = Color3.fromRGB(38, 43, 53)

	G2L["CloseBtn"].MouseButton1Click:Connect(function()
		G2L["1"]:Destroy()
	end)

	G2L["SearchBox"] = Instance.new("TextBox", G2L["TopBar"])
	G2L["SearchBox"]["Size"] = UDim2.new(0, 120, 0, 24)
	G2L["SearchBox"]["Position"] = UDim2.new(1, -164, 0.5, -12)
	G2L["SearchBox"]["BackgroundColor3"] = Color3.fromRGB(18, 22, 30)
	G2L["SearchBox"]["BorderSizePixel"] = 0
	G2L["SearchBox"]["Text"] = ""
	G2L["SearchBox"]["PlaceholderText"] = "Search..."
	G2L["SearchBox"]["TextColor3"] = Color3.fromRGB(255, 255, 255)
	G2L["SearchBox"]["PlaceholderColor3"] = Color3.fromRGB(70, 80, 95)
	G2L["SearchBox"]["TextSize"] = 12
	G2L["SearchBox"]["Font"] = Enum.Font.SourceSans

	local searchCorner = Instance.new("UICorner", G2L["SearchBox"])
	searchCorner.CornerRadius = UDim.new(0, 4)
	local searchStroke = Instance.new("UIStroke", G2L["SearchBox"])
	searchStroke.Color = Color3.fromRGB(28, 33, 43)
	searchStroke.Thickness = 1

	G2L["Sidebar"] = Instance.new("Frame", G2L["Main"])
	G2L["Sidebar"]["Size"] = UDim2.new(0, 130, 1, -42)
	G2L["Sidebar"]["Position"] = UDim2.new(0, 0, 0, 42)
	G2L["Sidebar"]["BackgroundColor3"] = Color3.fromRGB(12, 14, 20)
	G2L["Sidebar"]["BorderSizePixel"] = 0

	local sideLine = Instance.new("Frame", G2L["Sidebar"])
	sideLine.Size = UDim2.new(0, 1, 1, 0)
	sideLine.Position = UDim2.new(1, -1, 0, 0)
	sideLine.BackgroundColor3 = Color3.fromRGB(22, 26, 35)
	sideLine.BorderSizePixel = 0

	G2L["TabContainer"] = Instance.new("ScrollingFrame", G2L["Sidebar"])
	G2L["TabContainer"]["Size"] = UDim2.new(1, -12, 1, -16)
	G2L["TabContainer"]["Position"] = UDim2.new(0, 6, 0, 8)
	G2L["TabContainer"]["BackgroundTransparency"] = 1
	G2L["TabContainer"]["BorderSizePixel"] = 0
	G2L["TabContainer"]["ScrollBarThickness"] = 0
	G2L["TabContainer"]["AutomaticCanvasSize"] = Enum.AutomaticSize.Y
	G2L["TabContainer"]["CanvasSize"] = UDim2.new(0, 0, 0, 0)

	local tabLayout = Instance.new("UIListLayout", G2L["TabContainer"])
	tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
	tabLayout.Padding = UDim.new(0, 4)

	G2L["ContainerHolder"] = Instance.new("Frame", G2L["Main"])
	G2L["ContainerHolder"]["Size"] = UDim2.new(1, -146, 1, -54)
	G2L["ContainerHolder"]["Position"] = UDim2.new(0, 138, 0, 46)
	G2L["ContainerHolder"]["BackgroundTransparency"] = 1

	G2L["ResizeBR"] = Instance.new("Frame", G2L["Main"])
	G2L["ResizeBR"]["Size"] = UDim2.new(0, 12, 0, 12)
	G2L["ResizeBR"]["Position"] = UDim2.new(1, -12, 1, -12)
	G2L["ResizeBR"]["BackgroundTransparency"] = 1
	G2L["ResizeBR"]["ZIndex"] = 10

	local dragInput, dragStart, startPos
	G2L["TopBar"].InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragStart = input.Position
			startPos = G2L["Main"].Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragStart = nil
				end
			end)
		end
	end)
	G2L["TopBar"].InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement then
			dragInput = input
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragStart then
			local delta = input.Position - dragStart
			G2L["Main"].Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)

	local resizeInput, resizeStart, startSize
	G2L["ResizeBR"].InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			resizeStart = input.Position
			startSize = G2L["Main"].AbsoluteSize
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					resizeStart = nil
				end
			end)
		end
	end)
	G2L["ResizeBR"].InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement then
			resizeInput = input
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if input == resizeInput and resizeStart then
			local delta = input.Position - resizeStart
			local newWidth = math.max(350, startSize.X + delta.X)
			local newHeight = math.max(250, startSize.Y + delta.Y)
			G2L["Main"].Size = UDim2.new(0, newWidth, 0, newHeight)
		end
	end)

	return G2L["Main"], G2L["TabContainer"], G2L["ContainerHolder"], G2L["SearchBox"]
end

local tabs = {}
local activeTab = nil

function createTab(name, tabContainer, holder)
	local TabBtn = Instance.new("TextButton", tabContainer)
	TabBtn.Size = UDim2.new(1, 0, 0, 28)
	TabBtn.BackgroundColor3 = Color3.fromRGB(14, 17, 23)
	TabBtn.BackgroundTransparency = 1
	TabBtn.Font = Enum.Font.SourceSansBold
	TabBtn.Text = "  " .. name
	TabBtn.TextColor3 = Color3.fromRGB(110, 120, 135)
	TabBtn.TextSize = 13
	TabBtn.TextXAlignment = Enum.TextXAlignment.Left

	local btnCorner = Instance.new("UICorner", TabBtn)
	btnCorner.CornerRadius = UDim.new(0, 4)

	local Container = Instance.new("ScrollingFrame", holder)
	Container.Size = UDim2.new(1, 0, 1, 0)
	Container.BackgroundTransparency = 1
	Container.BorderSizePixel = 0
	Container.ScrollBarThickness = 2
	Container.ScrollBarImageColor3 = Color3.fromRGB(30, 41, 59)
	Container.AutomaticCanvasSize = Enum.AutomaticSize.Y
	Container.CanvasSize = UDim2.new(0, 0, 0, 0)
	Container.Visible = false

	local listLayout = Instance.new("UIListLayout", Container)
	listLayout.SortOrder = Enum.SortOrder.LayoutOrder
	listLayout.Padding = UDim.new(0, 6)

	local Header = Instance.new("TextLabel", Container)
	Header.Size = UDim2.new(1, 0, 0, 24)
	Header.BackgroundTransparency = 1
	Header.Font = Enum.Font.SourceSansBold
	Header.Text = name:upper()
	Header.TextColor3 = Color3.fromRGB(255, 255, 255)
	Header.TextSize = 16
	Header.TextXAlignment = Enum.TextXAlignment.Left
	Header.LayoutOrder = -100

	tabs[name] = {Btn = TabBtn, View = Container}

	TabBtn.MouseButton1Click:Connect(function()
		for _, t in pairs(tabs) do
			t.View.Visible = false
			createTween(t.Btn, TweenInfo.new(0.12), {BackgroundTransparency = 1, TextColor3 = Color3.fromRGB(110, 120, 135)}):Play()
		end
		Container.Visible = true
		createTween(TabBtn, TweenInfo.new(0.12), {BackgroundTransparency = 0, BackgroundColor3 = Color3.fromRGB(18, 22, 30), TextColor3 = Color3.fromRGB(14, 165, 233)}):Play()
		activeTab = Container
	end)

	if not activeTab then
		Container.Visible = true
		TabBtn.BackgroundTransparency = 0
		TabBtn.BackgroundColor3 = Color3.fromRGB(18, 22, 30)
		TabBtn.TextColor3 = Color3.fromRGB(14, 165, 233)
		activeTab = Container
	end

	return Container
end

function createSection(name, par)
	local Section = Instance.new("Frame", par)
	Section.Name = name .. "_Section"
	Section.Size = UDim2.new(1, -4, 0, 24)
	Section.BackgroundTransparency = 1
	Section.AutomaticSize = Enum.AutomaticSize.Y

	local sectionList = Instance.new("UIListLayout", Section)
	sectionList.SortOrder = Enum.SortOrder.LayoutOrder
	sectionList.Padding = UDim.new(0, 4)

	local Header = Instance.new("TextLabel", Section)
	Header.Size = UDim2.new(1, 0, 0, 18)
	Header.BackgroundTransparency = 1
	Header.Font = Enum.Font.SourceSansBold
	Header.Text = name:upper()
	Header.TextColor3 = Color3.fromRGB(70, 80, 95)
	Header.TextSize = 11
	Header.TextXAlignment = Enum.TextXAlignment.Left
	Header.LayoutOrder = 0

	return Section
end

function createCollapsibleSection(name, par)
	local Section = Instance.new("Frame", par)
	Section.Name = name .. "_CollapsibleSection"
	Section.Size = UDim2.new(1, -4, 0, 32)
	Section.BackgroundColor3 = Color3.fromRGB(14, 17, 23)
	Section.ClipsDescendants = true

	local sectionCorner = Instance.new("UICorner", Section)
	sectionCorner.CornerRadius = UDim.new(0, 4)

	local stroke = Instance.new("UIStroke", Section)
	stroke.Color = Color3.fromRGB(24, 28, 38)

	local ToggleBtn = Instance.new("TextButton", Section)
	ToggleBtn.Size = UDim2.new(1, 0, 0, 32)
	ToggleBtn.BackgroundTransparency = 1
	ToggleBtn.Font = Enum.Font.SourceSansBold
	ToggleBtn.Text = "  [+] " .. name:upper()
	ToggleBtn.TextColor3 = Color3.fromRGB(140, 150, 165)
	ToggleBtn.TextSize = 12
	ToggleBtn.TextXAlignment = Enum.TextXAlignment.Left

	local ContentFrame = Instance.new("Frame", Section)
	ContentFrame.Size = UDim2.new(1, -16, 0, 0)
	ContentFrame.Position = UDim2.new(0, 8, 0, 36)
	ContentFrame.BackgroundTransparency = 1
	ContentFrame.AutomaticSize = Enum.AutomaticSize.Y

	local contentList = Instance.new("UIListLayout", ContentFrame)
	contentList.SortOrder = Enum.SortOrder.LayoutOrder
	contentList.Padding = UDim.new(0, 6)

	local isOpen = false

	local function updateSectionSize()
		if isOpen then
			ToggleBtn.Text = "  [-] " .. name:upper()
			local targetHeight = 42 + contentList.AbsoluteContentSize.Y
			createTween(Section, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.new(1, -4, 0, targetHeight)}):Play()
		else
			ToggleBtn.Text = "  [+] " .. name:upper()
			createTween(Section, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.new(1, -4, 0, 32)}):Play()
		end
	end

	ToggleBtn.MouseButton1Click:Connect(function()
		isOpen = not isOpen
		updateSectionSize()
	end)

	contentList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		if isOpen then
			updateSectionSize()
		end
	end)

	return ContentFrame
end

function addButton(name, par, callback)
	local Template = Instance.new("Frame", par)
	Template.Name = name
	Template.Size = UDim2.new(1, 0, 0, 32)
	Template.BackgroundColor3 = Color3.fromRGB(14, 17, 23)

	Instance.new("UICorner", Template).CornerRadius = UDim.new(0, 4)
	local stroke = Instance.new("UIStroke", Template)
	stroke.Color = Color3.fromRGB(24, 28, 38)

	local TextButton = Instance.new("TextButton", Template)
	TextButton.Size = UDim2.new(1, 0, 1, 0)
	TextButton.BackgroundTransparency = 1
	TextButton.Font = Enum.Font.SourceSansBold
	TextButton.Text = name
	TextButton.TextColor3 = Color3.fromRGB(210, 215, 225)
	TextButton.TextSize = 13

	local tweenInfo = TweenInfo.new(0.12)
	TextButton.MouseEnter:Connect(function()
		createTween(stroke, tweenInfo, {Color = Color3.fromRGB(14, 165, 233)}):Play()
	end)
	TextButton.MouseLeave:Connect(function()
		createTween(stroke, tweenInfo, {Color = Color3.fromRGB(24, 28, 38)}):Play()
	end)
	TextButton.MouseButton1Click:Connect(function()
		if callback then callback() end
	end)
end

function addToggle(name, par, default, callback)
	local Template = Instance.new("Frame", par)
	Template.Name = name
	Template.Size = UDim2.new(1, 0, 0, 32)
	Template.BackgroundColor3 = Color3.fromRGB(14, 17, 23)

	Instance.new("UICorner", Template).CornerRadius = UDim.new(0, 4)
	local stroke = Instance.new("UIStroke", Template)
	stroke.Color = Color3.fromRGB(24, 28, 38)

	local TextLabel = Instance.new("TextLabel", Template)
	TextLabel.Size = UDim2.new(0.7, 0, 1, 0)
	TextLabel.Position = UDim2.new(0, 12, 0, 0)
	TextLabel.BackgroundTransparency = 1
	TextLabel.Font = Enum.Font.SourceSansBold
	TextLabel.Text = name
	TextLabel.TextColor3 = Color3.fromRGB(210, 215, 225)
	TextLabel.TextSize = 13
	TextLabel.TextXAlignment = Enum.TextXAlignment.Left

	local ClickBtn = Instance.new("TextButton", Template)
	ClickBtn.Size = UDim2.new(1, 0, 1, 0)
	ClickBtn.BackgroundTransparency = 1
	ClickBtn.Text = ""

	local SwitchFrame = Instance.new("Frame", Template)
	SwitchFrame.Size = UDim2.new(0, 26, 0, 14)
	SwitchFrame.Position = UDim2.new(1, -38, 0.5, -7)
	SwitchFrame.BackgroundColor3 = default and Color3.fromRGB(14, 165, 233) or Color3.fromRGB(24, 28, 38)
	Instance.new("UICorner", SwitchFrame).CornerRadius = UDim.new(1, 0)

	local SwitchDot = Instance.new("Frame", SwitchFrame)
	SwitchDot.Size = UDim2.new(0, 10, 0, 10)
	SwitchDot.Position = default and UDim2.new(1, -12, 0.5, -5) or UDim2.new(0, 2, 0.5, -5)
	SwitchDot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Instance.new("UICorner", SwitchDot).CornerRadius = UDim.new(1, 0)

	local state = default
	ClickBtn.MouseButton1Click:Connect(function()
		state = not state
		local tDot = state and UDim2.new(1, -12, 0.5, -5) or UDim2.new(0, 2, 0.5, -5)
		local tBg = state and Color3.fromRGB(14, 165, 233) or Color3.fromRGB(24, 28, 38)
		createTween(SwitchDot, TweenInfo.new(0.15), {Position = tDot}):Play()
		createTween(SwitchFrame, TweenInfo.new(0.15), {BackgroundColor3 = tBg}):Play()
		if callback then callback(state) end
	end)
end

function addSlider(name, par, min, max, default, callback)
	local Template = Instance.new("Frame", par)
	Template.Name = name
	Template.Size = UDim2.new(1, 0, 0, 36)
	Template.BackgroundColor3 = Color3.fromRGB(14, 17, 23)

	Instance.new("UICorner", Template).CornerRadius = UDim.new(0, 4)
	local stroke = Instance.new("UIStroke", Template)
	stroke.Color = Color3.fromRGB(24, 28, 38)

	local TextLabel = Instance.new("TextLabel", Template)
	TextLabel.Size = UDim2.new(0.6, 0, 0, 20)
	TextLabel.Position = UDim2.new(0, 12, 0, 2)
	TextLabel.BackgroundTransparency = 1
	TextLabel.Font = Enum.Font.SourceSansBold
	TextLabel.Text = name
	TextLabel.TextColor3 = Color3.fromRGB(210, 215, 225)
	TextLabel.TextSize = 13
	TextLabel.TextXAlignment = Enum.TextXAlignment.Left

	local ValueLabel = Instance.new("TextLabel", Template)
	ValueLabel.Size = UDim2.new(0.3, 0, 0, 20)
	ValueLabel.Position = UDim2.new(0.6, 0, 0, 2)
	ValueLabel.BackgroundTransparency = 1
	ValueLabel.Font = Enum.Font.SourceSansBold
	ValueLabel.Text = tostring(default)
	ValueLabel.TextColor3 = Color3.fromRGB(14, 165, 233)
	ValueLabel.TextSize = 13
	ValueLabel.TextXAlignment = Enum.TextXAlignment.Right

	local SliderBar = Instance.new("Frame", Template)
	SliderBar.Size = UDim2.new(1, -24, 0, 4)
	SliderBar.Position = UDim2.new(0, 12, 1, -8)
	SliderBar.BackgroundColor3 = Color3.fromRGB(24, 28, 38)
	Instance.new("UICorner", SliderBar).CornerRadius = UDim.new(1, 0)

	local SliderFill = Instance.new("Frame", SliderBar)
	SliderFill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
	SliderFill.BackgroundColor3 = Color3.fromRGB(14, 165, 233)
	Instance.new("UICorner", SliderFill).CornerRadius = UDim.new(1, 0)

	local SliderBtn = Instance.new("TextButton", SliderBar)
	SliderBtn.Size = UDim2.new(1, 0, 1, 0)
	SliderBtn.BackgroundTransparency = 1
	SliderBtn.Text = ""

	local value = default
	local dragging = false

	local function updateSlider(input)
		local percent = math.clamp((input.Position.X - SliderBar.AbsolutePosition.X) / SliderBar.AbsoluteSize.X, 0, 1)
		value = min + (max - min) * percent
		value = math.floor(value * 100) / 100
		SliderFill.Size = UDim2.new(percent, 0, 1, 0)
		ValueLabel.Text = string.format("%.2f", value)
		if callback then callback(value) end
	end

	local function firstupdateSlider(input)
		local percent = (input - min) / (max - min)
		value = input
		SliderFill.Size = UDim2.new(percent, 0, 1, 0)
		ValueLabel.Text = string.format("%.2f", value)
		if callback then callback(value) end
	end
	firstupdateSlider(default)

	SliderBtn.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			updateSlider(input)
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
			updateSlider(input)
		end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = false
		end
	end)
end

function addKeybind(name, par, default, callback)
	local Template = Instance.new("Frame", par)
	Template.Name = name
	Template.Size = UDim2.new(1, 0, 0, 32)
	Template.BackgroundColor3 = Color3.fromRGB(14, 17, 23)

	Instance.new("UICorner", Template).CornerRadius = UDim.new(0, 4)
	local stroke = Instance.new("UIStroke", Template)
	stroke.Color = Color3.fromRGB(24, 28, 38)

	local TextLabel = Instance.new("TextLabel", Template)
	TextLabel.Size = UDim2.new(0.6, 0, 1, 0)
	TextLabel.Position = UDim2.new(0, 12, 0, 0)
	TextLabel.BackgroundTransparency = 1
	TextLabel.Font = Enum.Font.SourceSansBold
	TextLabel.Text = name
	TextLabel.TextColor3 = Color3.fromRGB(210, 215, 225)
	TextLabel.TextSize = 13
	TextLabel.TextXAlignment = Enum.TextXAlignment.Left

	local BindBtn = Instance.new("TextButton", Template)
	BindBtn.Size = UDim2.new(0, 60, 0, 20)
	BindBtn.Position = UDim2.new(1, -72, 0.5, -10)
	BindBtn.BackgroundColor3 = Color3.fromRGB(20, 24, 33)
	BindBtn.Font = Enum.Font.SourceSansBold
	BindBtn.Text = default and default.Name or "NONE"
	BindBtn.TextColor3 = Color3.fromRGB(14, 165, 233)
	BindBtn.TextSize = 11

	Instance.new("UICorner", BindBtn).CornerRadius = UDim.new(0, 4)
	local btnStroke = Instance.new("UIStroke", BindBtn)
	btnStroke.Color = Color3.fromRGB(28, 33, 43)

	local currentBind = default
	local listening = false

	BindBtn.MouseButton1Click:Connect(function()
		listening = true
		BindBtn.Text = "..."
		btnStroke.Color = Color3.fromRGB(14, 165, 233)
	end)

	UserInputService.InputBegan:Connect(function(input,gpe)
		if gpe then return end
		if listening then
			if input.UserInputType == Enum.UserInputType.Keyboard then
				listening = false
				currentBind = input.KeyCode
				BindBtn.Text = currentBind.Name
				btnStroke.Color = Color3.fromRGB(28, 33, 43)
			end
		else
			if currentBind and input.KeyCode == currentBind then
				if callback then callback() end
			end
		end
	end)
end

function addPicker(name, par, options, default, callback)
	local Template = Instance.new("Frame", par)
	Template.Name = name
	Template.Size = UDim2.new(1, 0, 0, 32)
	Template.BackgroundColor3 = Color3.fromRGB(14, 17, 23)
	Template.ClipsDescendants = true

	local templateCorner = Instance.new("UICorner", Template)
	templateCorner.CornerRadius = UDim.new(0, 4)
	local stroke = Instance.new("UIStroke", Template)
	stroke.Color = Color3.fromRGB(24, 28, 38)

	local TopContainer = Instance.new("Frame", Template)
	TopContainer.Size = UDim2.new(1, 0, 0, 32)
	TopContainer.BackgroundTransparency = 1

	local TextLabel = Instance.new("TextLabel", TopContainer)
	TextLabel.Size = UDim2.new(0.5, 0, 1, 0)
	TextLabel.Position = UDim2.new(0, 12, 0, 0)
	TextLabel.BackgroundTransparency = 1
	TextLabel.Font = Enum.Font.SourceSansBold
	TextLabel.Text = name
	TextLabel.TextColor3 = Color3.fromRGB(210, 215, 225)
	TextLabel.TextSize = 13
	TextLabel.TextXAlignment = Enum.TextXAlignment.Left

	local OpenBtn = Instance.new("TextButton", TopContainer)
	OpenBtn.Size = UDim2.new(0, 90, 0, 20)
	OpenBtn.Position = UDim2.new(1, -102, 0.5, -10)
	OpenBtn.BackgroundColor3 = Color3.fromRGB(20, 24, 33)
	OpenBtn.Font = Enum.Font.SourceSansBold
	OpenBtn.Text = default or "Select..."
	OpenBtn.TextColor3 = Color3.fromRGB(14, 165, 233)
	OpenBtn.TextSize = 11

	Instance.new("UICorner", OpenBtn).CornerRadius = UDim.new(0, 4)
	local btnStroke = Instance.new("UIStroke", OpenBtn)
	btnStroke.Color = Color3.fromRGB(28, 33, 43)

	local SearchFrame = Instance.new("Frame", Template)
	SearchFrame.Size = UDim2.new(1, -24, 0, 24)
	SearchFrame.Position = UDim2.new(0, 12, 0, 36)
	SearchFrame.BackgroundColor3 = Color3.fromRGB(18, 22, 30)
	Instance.new("UICorner", SearchFrame).CornerRadius = UDim.new(0, 4)
	local searchStroke = Instance.new("UIStroke", SearchFrame)
	searchStroke.Color = Color3.fromRGB(28, 33, 43)

	local PickerSearch = Instance.new("TextBox", SearchFrame)
	PickerSearch.Size = UDim2.new(1, -8, 1, 0)
	PickerSearch.Position = UDim2.new(0, 4, 0, 0)
	PickerSearch.BackgroundTransparency = 1
	PickerSearch.Text = ""
	PickerSearch.PlaceholderText = "Search option..."
	PickerSearch.TextColor3 = Color3.fromRGB(255, 255, 255)
	PickerSearch.PlaceholderColor3 = Color3.fromRGB(70, 80, 95)
	PickerSearch.TextSize = 12
	PickerSearch.TextXAlignment = Enum.TextXAlignment.Left
	PickerSearch.Font = Enum.Font.SourceSans

	local OptionsList = Instance.new("Frame", Template)
	OptionsList.Size = UDim2.new(1, -24, 0, #options * 24)
	OptionsList.Position = UDim2.new(0, 12, 0, 66)
	OptionsList.BackgroundTransparency = 1

	local optLayout = Instance.new("UIListLayout", OptionsList)
	optLayout.SortOrder = Enum.SortOrder.LayoutOrder
	optLayout.Padding = UDim.new(0, 2)

	local open = false

	local function updateSize()
		if open then
			local visibleCount = 0
			for _, child in ipairs(OptionsList:GetChildren()) do
				if child:IsA("TextButton") and child.Visible then
					visibleCount = visibleCount + 1
				end
			end
			local targetHeight = 70 + (visibleCount * 24)
			createTween(Template, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.new(1, 0, 0, targetHeight)}):Play()
		else
			createTween(Template, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.new(1, 0, 0, 32)}):Play()
		end
	end

	OpenBtn.MouseButton1Click:Connect(function()
		open = not open
		PickerSearch.Text = ""
		for _, child in ipairs(OptionsList:GetChildren()) do
			if child:IsA("TextButton") then child.Visible = true end
		end
		updateSize()
	end)

	PickerSearch.Changed:Connect(function(prop)
		if prop == "Text" and open then
			local searchStr = string.lower(PickerSearch.Text)
			for _, child in ipairs(OptionsList:GetChildren()) do
				if child:IsA("TextButton") then
					if searchStr == "" or string.find(string.lower(child.Text), searchStr) then
						child.Visible = true
					else
						child.Visible = false
					end
				end
			end
			updateSize()
		end
	end)

	for i, optName in ipairs(options) do
		local OptBtn = Instance.new("TextButton", OptionsList)
		OptBtn.Size = UDim2.new(1, 0, 0, 22)
		OptBtn.BackgroundTransparency = 1
		OptBtn.Font = Enum.Font.SourceSans
		OptBtn.Text = optName
		OptBtn.TextColor3 = Color3.fromRGB(140, 150, 165)
		OptBtn.TextSize = 13
		OptBtn.TextXAlignment = Enum.TextXAlignment.Left

		OptBtn.MouseEnter:Connect(function()
			createTween(OptBtn, TweenInfo.new(0.1), {TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
		end)
		OptBtn.MouseLeave:Connect(function()
			createTween(OptBtn, TweenInfo.new(0.1), {TextColor3 = Color3.fromRGB(140, 150, 165)}):Play()
		end)

		OptBtn.MouseButton1Click:Connect(function()
			open = false
			OpenBtn.Text = optName
			updateSize()
			if callback then callback(optName) end
		end)
	end
end

function addMultiPicker(name, par, options, defaults, callback)
	local Template = Instance.new("Frame", par)
	Template.Name = name
	Template.Size = UDim2.new(1, 0, 0, 32)
	Template.BackgroundColor3 = Color3.fromRGB(14, 17, 23)
	Template.ClipsDescendants = true

	local templateCorner = Instance.new("UICorner", Template)
	templateCorner.CornerRadius = UDim.new(0, 4)
	local stroke = Instance.new("UIStroke", Template)
	stroke.Color = Color3.fromRGB(24, 28, 38)

	local TopContainer = Instance.new("Frame", Template)
	TopContainer.Size = UDim2.new(1, 0, 0, 32)
	TopContainer.BackgroundTransparency = 1

	local TextLabel = Instance.new("TextLabel", TopContainer)
	TextLabel.Size = UDim2.new(0.5, 0, 1, 0)
	TextLabel.Position = UDim2.new(0, 12, 0, 0)
	TextLabel.BackgroundTransparency = 1
	TextLabel.Font = Enum.Font.SourceSansBold
	TextLabel.Text = name
	TextLabel.TextColor3 = Color3.fromRGB(210, 215, 225)
	TextLabel.TextSize = 13
	TextLabel.TextXAlignment = Enum.TextXAlignment.Left

	local OpenBtn = Instance.new("TextButton", TopContainer)
	OpenBtn.Size = UDim2.new(0, 90, 0, 20)
	OpenBtn.Position = UDim2.new(1, -102, 0.5, -10)
	OpenBtn.BackgroundColor3 = Color3.fromRGB(20, 24, 33)
	OpenBtn.Font = Enum.Font.SourceSansBold
	OpenBtn.Text = "Select..."
	OpenBtn.TextColor3 = Color3.fromRGB(14, 165, 233)
	OpenBtn.TextSize = 11

	Instance.new("UICorner", OpenBtn).CornerRadius = UDim.new(0, 4)
	local btnStroke = Instance.new("UIStroke", OpenBtn)
	btnStroke.Color = Color3.fromRGB(28, 33, 43)

	local SearchFrame = Instance.new("Frame", Template)
	SearchFrame.Size = UDim2.new(1, -24, 0, 24)
	SearchFrame.Position = UDim2.new(0, 12, 0, 36)
	SearchFrame.BackgroundColor3 = Color3.fromRGB(18, 22, 30)
	Instance.new("UICorner", SearchFrame).CornerRadius = UDim.new(0, 4)
	local searchStroke = Instance.new("UIStroke", SearchFrame)
	searchStroke.Color = Color3.fromRGB(28, 33, 43)

	local PickerSearch = Instance.new("TextBox", SearchFrame)
	PickerSearch.Size = UDim2.new(1, -8, 1, 0)
	PickerSearch.Position = UDim2.new(0, 4, 0, 0)
	PickerSearch.BackgroundTransparency = 1
	PickerSearch.Text = ""
	PickerSearch.PlaceholderText = "Search option..."
	PickerSearch.TextColor3 = Color3.fromRGB(255, 255, 255)
	PickerSearch.PlaceholderColor3 = Color3.fromRGB(70, 80, 95)
	PickerSearch.TextSize = 12
	PickerSearch.TextXAlignment = Enum.TextXAlignment.Left
	PickerSearch.Font = Enum.Font.SourceSans

	local OptionsList = Instance.new("Frame", Template)
	OptionsList.Size = UDim2.new(1, -24, 0, #options * 24)
	OptionsList.Position = UDim2.new(0, 12, 0, 66)
	OptionsList.BackgroundTransparency = 1

	local optLayout = Instance.new("UIListLayout", OptionsList)
	optLayout.SortOrder = Enum.SortOrder.LayoutOrder
	optLayout.Padding = UDim.new(0, 2)

	local open = false
	local selectedOptions = {}

	for _, v in ipairs(defaults) do
		selectedOptions[v] = true
	end

	local function updateDisplayText()
		local tbl = {}
		for opt, _ in pairs(selectedOptions) do
			table.insert(tbl, opt)
		end
		if #tbl == 0 then
			OpenBtn.Text = "Select..."
		else
			OpenBtn.Text = table.concat(tbl, ", ")
		end
	end
	updateDisplayText()

	local function updateSize()
		if open then
			local visibleCount = 0
			for _, child in ipairs(OptionsList:GetChildren()) do
				if child:IsA("TextButton") and child.Visible then
					visibleCount = visibleCount + 1
				end
			end
			local targetHeight = 70 + (visibleCount * 24)
			createTween(Template, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.new(1, 0, 0, targetHeight)}):Play()
		else
			createTween(Template, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.new(1, 0, 0, 32)}):Play()
		end
	end

	OpenBtn.MouseButton1Click:Connect(function()
		open = not open
		PickerSearch.Text = ""
		for _, child in ipairs(OptionsList:GetChildren()) do
			if child:IsA("TextButton") then child.Visible = true end
		end
		updateSize()
	end)

	PickerSearch.Changed:Connect(function(prop)
		if prop == "Text" and open then
			local searchStr = string.lower(PickerSearch.Text)
			for _, child in ipairs(OptionsList:GetChildren()) do
				if child:IsA("TextButton") then
					if searchStr == "" or string.find(string.lower(child.Text), searchStr) then
						child.Visible = true
					else
						child.Visible = false
					end
				end
			end
			updateSize()
		end
	end)

	for i, optName in ipairs(options) do
		local OptBtn = Instance.new("TextButton", OptionsList)
		OptBtn.Size = UDim2.new(1, 0, 0, 22)
		OptBtn.BackgroundTransparency = 1
		OptBtn.Font = Enum.Font.SourceSans
		OptBtn.Text = optName
		OptBtn.TextColor3 = selectedOptions[optName] and Color3.fromRGB(14, 165, 233) or Color3.fromRGB(140, 150, 165)
		OptBtn.TextSize = 13
		OptBtn.TextXAlignment = Enum.TextXAlignment.Left

		OptBtn.MouseButton1Click:Connect(function()
			if selectedOptions[optName] then
				selectedOptions[optName] = nil
				createTween(OptBtn, TweenInfo.new(0.1), {TextColor3 = Color3.fromRGB(140, 150, 165)}):Play()
			else
				selectedOptions[optName] = true
				createTween(OptBtn, TweenInfo.new(0.1), {TextColor3 = Color3.fromRGB(14, 165, 233)}):Play()
			end
			updateDisplayText()
			if callback then
				local ret = {}
				for k, _ in pairs(selectedOptions) do table.insert(ret, k) end
				callback(ret)
			end
		end)
	end
end

local Character = Player.Character

function getmyfarm()
	local farms =workspace:FindFirstChild("Farm")
	if farms then
		for _, farm in pairs(farms:GetChildren()) do
			local Sign= farm:FindFirstChild("Sign")
			if Sign and Sign:GetAttribute("_owner") and Sign:GetAttribute("_owner")==game.Players.LocalPlayer.Name then
				return farm
			end
		end
	end	
end
local myplot = getmyfarm()
local seeds =  {
	["Carrot"] = {
		["SeedName"] = "Carrot Seed",
		["SeedRarity"] = "Common",
		["Asset"] = "rbxassetid://111869302762063",
		["FruitIcon"] = "rbxassetid://111808451137805"
	},
	["Strawberry"] = {
		["SeedName"] = "Strawberry Seed",
		["SeedRarity"] = "Common",
		["Asset"] = "rbxassetid://137537302014962",
		["FruitIcon"] = "rbxassetid://74378273547859"
	},
	["Blueberry"] = {
		["SeedName"] = "Blueberry Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://135855481877645",
		["FruitIcon"] = "rbxassetid://71345798241707"
	},
	["Orange Tulip"] = {
		["SeedName"] = "Orange Tulip Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://137190290771460",
		["FruitIcon"] = "rbxassetid://82303880837226"
	},
	["Buttercup"] = {
		["SeedName"] = "Buttercup Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://137486707589762",
		["FruitIcon"] = "rbxassetid://110986762514100"
	},
	["Big Buttercup"] = {
		["SeedName"] = "Big Buttercup Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://137486707589762",
		["FruitIcon"] = "rbxassetid://122963252472967"
	},
	["Bigger Buttercup"] = {
		["SeedName"] = "Bigger Buttercup Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://129738648097311",
		["FruitIcon"] = "rbxassetid://110986762514100"
	},
	["Biggest Buttercup"] = {
		["SeedName"] = "Biggest Buttercup Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://99395960307441",
		["FruitIcon"] = "rbxassetid://90594774275090"
	},
	["Beast Buttercup"] = {
		["SeedName"] = "Beast Buttercup Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://94270062958078",
		["FruitIcon"] = "rbxassetid://131248698442765"
	},
	["Shadow Buttercup"] = {
		["SeedName"] = "Shadow Buttercup Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://124202595285795",
		["FruitIcon"] = "rbxassetid://110986762514100"
	},
	["Big Shadow Buttercup"] = {
		["SeedName"] = "Big Shadow Buttercup Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://109954842796468",
		["FruitIcon"] = "rbxassetid://81907359551540"
	},
	["Bigger Shadow Buttercup"] = {
		["SeedName"] = "Bigger Shadow Buttercup Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://120843437039407",
		["FruitIcon"] = "rbxassetid://119031753063907"
	},
	["Biggest Shadow Buttercup"] = {
		["SeedName"] = "Biggest Shadow Buttercup Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://78683004822482",
		["FruitIcon"] = "rbxassetid://124183543050749"
	},
	["Beast Shadow Buttercup"] = {
		["SeedName"] = "Beast Shadow Buttercup Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://124445005064168",
		["FruitIcon"] = "rbxassetid://94670460877359"
	},
	["Tomato"] = {
		["SeedName"] = "Tomato Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://83094104056339",
		["FruitIcon"] = "rbxassetid://137684825172236"
	},
	["Corn"] = {
		["SeedName"] = "Corn Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://77278803247285",
		["FruitIcon"] = "rbxassetid://83672513462287"
	},
	["Daffodil"] = {
		["SeedName"] = "Daffodil Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://133785678549975",
		["FruitIcon"] = "rbxassetid://99820436058162"
	},
	["Cauliflower"] = {
		["SeedName"] = "Cauliflower Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://122055036371728",
		["FruitIcon"] = "rbxassetid://118035046106234"
	},
	["Watermelon"] = {
		["SeedName"] = "Watermelon Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://124693176356567",
		["FruitIcon"] = "rbxassetid://114381314987347"
	},
	["Rafflesia"] = {
		["SeedName"] = "Rafflesia Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://83445943993020",
		["FruitIcon"] = "rbxassetid://78497832370658"
	},
	["Green Apple"] = {
		["SeedName"] = "Green Apple Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://118279487175102",
		["FruitIcon"] = "rbxassetid://73728352052049"
	},
	["Avocado"] = {
		["SeedName"] = "Avocado Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://72215213694595",
		["FruitIcon"] = "rbxassetid://131202606174957"
	},
	["Banana"] = {
		["SeedName"] = "Banana Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://123863859945358",
		["FruitIcon"] = "rbxassetid://106826853754812"
	},
	["Pineapple"] = {
		["SeedName"] = "Pineapple Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://97352767099265",
		["FruitIcon"] = "rbxassetid://122298503353087"
	},
	["Kiwi"] = {
		["SeedName"] = "Kiwi Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://103565044794666",
		["FruitIcon"] = "rbxassetid://103253422735887"
	},
	["Bell Pepper"] = {
		["SeedName"] = "Bell Pepper Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://97984808944410",
		["FruitIcon"] = "rbxassetid://91228340617380"
	},
	["Prickly Pear"] = {
		["SeedName"] = "Prickly Pear Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://73716142237191",
		["FruitIcon"] = "rbxassetid://137202079849807"
	},
	["Loquat"] = {
		["SeedName"] = "Loquat Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://85427807153078",
		["FruitIcon"] = "rbxassetid://137266361336857"
	},
	["Feijoa"] = {
		["SeedName"] = "Feijoa Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://116268980981071",
		["FruitIcon"] = "rbxassetid://97500335807527"
	},
	["Pitcher Plant"] = {
		["SeedName"] = "Pitcher Plant",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://73483249581245",
		["FruitIcon"] = "rbxassetid://124700197819795",
		["Description"] = "A Divine plant that has nothing to do with baseball."
	},
	["Pumpkin"] = {
		["SeedName"] = "Pumpkin Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://83019768390140",
		["FruitIcon"] = "rbxassetid://88091808467980"
	},
	["Apple"] = {
		["SeedName"] = "Apple Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://82209441550638",
		["FruitIcon"] = "rbxassetid://74877667823372"
	},
	["Bamboo"] = {
		["SeedName"] = "Bamboo Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://95294809175303",
		["FruitIcon"] = "rbxassetid://91033803349257"
	},
	["Coconut"] = {
		["SeedName"] = "Coconut Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://103959110275847",
		["FruitIcon"] = "rbxassetid://135321477950169"
	},
	["Cactus"] = {
		["SeedName"] = "Cactus Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://72660439274136",
		["FruitIcon"] = "rbxassetid://135918568621376"
	},
	["Dragon Fruit"] = {
		["SeedName"] = "Dragon Fruit Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://100480428219453",
		["FruitIcon"] = "rbxassetid://134494387120918"
	},
	["Mango"] = {
		["SeedName"] = "Mango Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://81302085731796",
		["FruitIcon"] = "rbxassetid://80632913421879"
	},
	["Grape"] = {
		["SeedName"] = "Grape Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://117347115145686",
		["FruitIcon"] = "rbxassetid://116026952946757"
	},
	["Mushroom"] = {
		["SeedName"] = "Mushroom Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://94262173627467",
		["FruitIcon"] = "rbxassetid://120910099642804"
	},
	["Pepper"] = {
		["SeedName"] = "Pepper Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://136603359489022",
		["FruitIcon"] = "rbxassetid://123388647334376"
	},
	["Cacao"] = {
		["SeedName"] = "Cacao Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://133824355805515",
		["FruitIcon"] = "rbxassetid://92101177778874"
	},
	["Beanstalk"] = {
		["SeedName"] = "Beanstalk Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://129909329752826",
		["FruitIcon"] = "rbxassetid://110487410542265"
	},
	["Ember Lily"] = {
		["SeedName"] = "Ember Lily Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://84122203900051",
		["FruitIcon"] = "rbxassetid://92345442415663"
	},
	["Sugar Apple"] = {
		["SeedName"] = "Sugar Apple Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://131230175437481",
		["FruitIcon"] = "rbxassetid://118200191025691"
	},
	["Burning Bud"] = {
		["SeedName"] = "Burning Bud Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://73285874238558",
		["FruitIcon"] = "rbxassetid://129249941454691"
	},
	["Giant Pinecone"] = {
		["SeedName"] = "Giant Pinecone Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://87844183584476",
		["FruitIcon"] = "rbxassetid://128115943445534"
	},
	["Elder Strawberry"] = {
		["SeedName"] = "Elder Strawberry Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://72269939217195",
		["FruitIcon"] = "rbxassetid://95993865821011"
	},
	["Romanesco"] = {
		["SeedName"] = "Romanesco Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://87803647903309",
		["FruitIcon"] = "rbxassetid://120370054338666"
	},
	["Crimson Thorn"] = {
		["SeedName"] = "Crimson Thorn",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://72363286727465",
		["FruitIcon"] = "rbxassetid://137454977415667"
	},
	["Great Pumpkin"] = {
		["SeedName"] = "Great Pumpkin Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://127981240326636",
		["FruitIcon"] = "rbxassetid://122592085462572",
		["AbilityDescription"] = "Occasionally mutates nearby fruits with Ghostly mutation!"
	},
	["Trinity Fruit"] = {
		["SeedName"] = "Trinity Fruit",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://93166562617428",
		["FruitIcon"] = "rbxassetid://109773599232715",
		["AbilityDescription"] = "Occasionally mutates nearby fruits with 1 of 5 Safari mutations!"
	},
	["Four Leaf Clover"] = {
		["SeedName"] = "Four Leaf Clover",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://89711566497807",
		["FruitIcon"] = "rbxassetid://116031273402219",
		["AbilityDescription"] = "Increases egg luck, including egg recovery chance, pet weight, and pet age!"
	},
	["Zebrazinkle"] = {
		["SeedName"] = "Zebrazinkle Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://97513184104432",
		["FruitIcon"] = "rbxassetid://113473194949150"
	},
	["Alien Apple"] = {
		["SeedName"] = "Alien Apple Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://100988543508467",
		["FruitIcon"] = "rbxassetid://123601787977521"
	},
	["Octobloom"] = {
		["SeedName"] = "Octobloom Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://127414389320381",
		["FruitIcon"] = "rbxassetid://109480937099105"
	},
	["Peppermint Vine"] = {
		["SeedName"] = "Peppermint Vine Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://87713838507749",
		["FruitIcon"] = "rbxassetid://127535868873094"
	},
	["Reindeer Root"] = {
		["SeedName"] = "Reindeer Root Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://117286606649529",
		["FruitIcon"] = "rbxassetid://93940563666204",
		["AbilityDescription"] = "Occasionally mutates nearby fruits with 1 of 5 Christmas mutations!"
	},
	["Spirit Sparkle"] = {
		["SeedName"] = "Spirit Sparkle Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://110202544110811",
		["FruitIcon"] = "rbxassetid://105152407062031",
		["AbilityDescription"] = "Grants a chance for nearby pet eggs to hatch with the spirit sparkle pet mutation!"
	},
	["Super"] = {
		["SeedName"] = "Super Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://119802391042790",
		["FruitIcon"] = "rbxassetid://119802391042790"
	},
	["Halloween Super"] = {
		["SeedName"] = "Halloween Super Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://119802391042790",
		["FruitIcon"] = "rbxassetid://119802391042790"
	},
	["Broccoli"] = {
		["SeedName"] = "Broccoli Seed",
		["SeedRarity"] = "Legendary",
		["SpecialCurrencyType"] = "GardenCoins",
		["Asset"] = "rbxassetid://129088107827734",
		["FruitIcon"] = "rbxassetid://132032392910460"
	},
	["Potato"] = {
		["SeedName"] = "Potato Seed",
		["SeedRarity"] = "Mythical",
		["SpecialCurrencyType"] = "GardenCoins",
		["Asset"] = "rbxassetid://73496660991572",
		["FruitIcon"] = "rbxassetid://70877518496409"
	},
	["Brussels Sprout"] = {
		["SeedName"] = "Brussels Sprout Seed",
		["SeedRarity"] = "Divine",
		["SpecialCurrencyType"] = "GardenCoins",
		["Asset"] = "rbxassetid://139326008492091",
		["FruitIcon"] = "rbxassetid://105524984595993"
	},
	["Cocomango"] = {
		["SeedName"] = "Cocomango Seed",
		["SeedRarity"] = "Prismatic",
		["SpecialCurrencyType"] = "GardenCoins",
		["Asset"] = "rbxassetid://104928272195476",
		["FruitIcon"] = "rbxassetid://115913806873861"
	},
	["Wild Carrot"] = {
		["SeedName"] = "Wild Carrot Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://126204752072699",
		["FruitIcon"] = "rbxassetid://72854521502613"
	},
	["Pear"] = {
		["SeedName"] = "Pear Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://120722514774882",
		["FruitIcon"] = "rbxassetid://91934825764433"
	},
	["Cantaloupe"] = {
		["SeedName"] = "Cantaloupe Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://107705698836783",
		["FruitIcon"] = "rbxassetid://95818249215044"
	},
	["Parasol Flower"] = {
		["SeedName"] = "Parasol Flower",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://128187409259030",
		["FruitIcon"] = "rbxassetid://119758485597210"
	},
	["Rosy Delight"] = {
		["SeedName"] = "Rosy Delight Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://139564697426286",
		["FruitIcon"] = "rbxassetid://92579553790588"
	},
	["Elephant Ears"] = {
		["SeedName"] = "Elephant Ears",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://73430809350291",
		["FruitIcon"] = "rbxassetid://119701335732381"
	},
	["Delphinium"] = {
		["SeedName"] = "Delphinium Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://111328001776683",
		["FruitIcon"] = "rbxassetid://133880936305421"
	},
	["Lily of the Valley"] = {
		["SeedName"] = "Lily of the Valley Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://108051617568505",
		["FruitIcon"] = "rbxassetid://119818724793701"
	},
	["Traveler\'s Fruit"] = {
		["SeedName"] = "Traveler\'s Fruit",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://104586947353350",
		["FruitIcon"] = "rbxassetid://84278912103459"
	},
	["Peace Lily"] = {
		["SeedName"] = "Peace Lily Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://133756602812253",
		["FruitIcon"] = "rbxassetid://111160733962340"
	},
	["Aloe Vera"] = {
		["SeedName"] = "Aloe Vera Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://95215072760589",
		["FruitIcon"] = "rbxassetid://114480476983111"
	},
	["Guanabana"] = {
		["SeedName"] = "Guanabana Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://133682848414531",
		["FruitIcon"] = "rbxassetid://71630132093184"
	},
	["Crocus"] = {
		["SeedName"] = "Crocus",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://83000588834842",
		["FruitIcon"] = "rbxassetid://107922361372788"
	},
	["Succulent"] = {
		["SeedName"] = "Succulent Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://120540061097886",
		["FruitIcon"] = "rbxassetid://92324210469117"
	},
	["Violet Corn"] = {
		["SeedName"] = "Violet Corn",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://85572989572628",
		["FruitIcon"] = "rbxassetid://96798056059927"
	},
	["Bendboo"] = {
		["SeedName"] = "Bendboo",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://137326307732425",
		["FruitIcon"] = "rbxassetid://127696002130952"
	},
	["Cocovine"] = {
		["SeedName"] = "Cocovine",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://96076196359531",
		["FruitIcon"] = "rbxassetid://103933603917731"
	},
	["Dragon Pepper"] = {
		["SeedName"] = "Dragon Pepper",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://102959429519155",
		["FruitIcon"] = "rbxassetid://78076429931317"
	},
	["Raspberry"] = {
		["SeedName"] = "Raspberry Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://81243397976353",
		["FruitIcon"] = "rbxassetid://86654246455569"
	},
	["Peach"] = {
		["SeedName"] = "Peach Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://136126781779163",
		["FruitIcon"] = "rbxassetid://91037873448124"
	},
	["Papaya"] = {
		["SeedName"] = "Papaya Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://84439112219671",
		["FruitIcon"] = "rbxassetid://137358951402692"
	},
	["Passionfruit"] = {
		["SeedName"] = "Passionfruit Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://94926423936775",
		["FruitIcon"] = "rbxassetid://139621938553116"
	},
	["Soul Fruit"] = {
		["SeedName"] = "Soul Fruit Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://78400970650924",
		["FruitIcon"] = "rbxassetid://111245465505679"
	},
	["Cursed Fruit"] = {
		["SeedName"] = "Cursed Fruit Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://99252370538611",
		["FruitIcon"] = "rbxassetid://89675695188581"
	},
	["Cranberry"] = {
		["SeedName"] = "Cranberry Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://94500818907151",
		["FruitIcon"] = "rbxassetid://74558481836434"
	},
	["Durian"] = {
		["SeedName"] = "Durian Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://109127189445082",
		["FruitIcon"] = "rbxassetid://80039191190165"
	},
	["Eggplant"] = {
		["SeedName"] = "Eggplant Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://87258752513979",
		["FruitIcon"] = "rbxassetid://121511136640913"
	},
	["Lotus"] = {
		["SeedName"] = "Lotus Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://72809983873819",
		["FruitIcon"] = "rbxassetid://104511535272743"
	},
	["Venus Fly Trap"] = {
		["SeedName"] = "Venus Fly Trap Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://91310215148426",
		["FruitIcon"] = "rbxassetid://139210236985330"
	},
	["Nightshade"] = {
		["SeedName"] = "Nightshade Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://80927703847110",
		["FruitIcon"] = "rbxassetid://88741110380160"
	},
	["Glowshroom"] = {
		["SeedName"] = "Glowshroom Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://75020857068295",
		["FruitIcon"] = "rbxassetid://78078293383933"
	},
	["Mint"] = {
		["SeedName"] = "Mint Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://104143910415351",
		["FruitIcon"] = "rbxassetid://111295568333221"
	},
	["Moonflower"] = {
		["SeedName"] = "Moonflower Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://103462302267487",
		["FruitIcon"] = "rbxassetid://129052408900660"
	},
	["Starfruit"] = {
		["SeedName"] = "Starfruit Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://113550048066646",
		["FruitIcon"] = "rbxassetid://72370106610690"
	},
	["Moonglow"] = {
		["SeedName"] = "Moonglow Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://76104073070657",
		["FruitIcon"] = "rbxassetid://92952539625496"
	},
	["Moon Blossom"] = {
		["SeedName"] = "Moon Blossom Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://139472070797639",
		["FruitIcon"] = "rbxassetid://85827614943436"
	},
	["Chocolate Carrot"] = {
		["SeedName"] = "Chocolate Carrot Seed",
		["SeedRarity"] = "Common",
		["Asset"] = "rbxassetid://130850570057216",
		["FruitIcon"] = "rbxassetid://132052061791215"
	},
	["Red Lollipop"] = {
		["SeedName"] = "Red Lollipop Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://116573800593737",
		["FruitIcon"] = "rbxassetid://74615373048794"
	},
	["Candy Sunflower"] = {
		["SeedName"] = "Candy Sunflower Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://136472609784142",
		["FruitIcon"] = "rbxassetid://74629908369990"
	},
	["Easter Egg"] = {
		["SeedName"] = "Easter Egg Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://125839598961330",
		["FruitIcon"] = "rbxassetid://137806686825951"
	},
	["Candy Blossom"] = {
		["SeedName"] = "Candy Blossom Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://115186921746919",
		["FruitIcon"] = "rbxassetid://92481076509069"
	},
	["Candy Blossom 2026"] = {
		["SeedName"] = "Candy Blossom 2026 Seed",
		["DisplayName"] = "Candy Blossom Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://115186921746919",
		["FruitIcon"] = "rbxassetid://92481076509069"
	},
	["Crimson Vine"] = {
		["SeedName"] = "Crimson Vine Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://105557109173986",
		["FruitIcon"] = "rbxassetid://114937895653603"
	},
	["Moon Melon"] = {
		["SeedName"] = "Moon Melon Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://72188413615475",
		["FruitIcon"] = "rbxassetid://115416405049500"
	},
	["Blood Banana"] = {
		["SeedName"] = "Blood Banana Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://137306445130500",
		["FruitIcon"] = "rbxassetid://75198384813847"
	},
	["Celestiberry"] = {
		["SeedName"] = "Celestiberry Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://108248552883389",
		["FruitIcon"] = "rbxassetid://74298564310369"
	},
	["Moon Mango"] = {
		["SeedName"] = "Moon Mango Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://94844334284183",
		["FruitIcon"] = "rbxassetid://129936557516178"
	},
	["Rose"] = {
		["SeedName"] = "Rose",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://98346997661821",
		["FruitIcon"] = "rbxassetid://138537894617444"
	},
	["Foxglove"] = {
		["SeedName"] = "Foxglove",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://95187484637799",
		["FruitIcon"] = "rbxassetid://119490861910071"
	},
	["Lilac"] = {
		["SeedName"] = "Lilac",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://72416036873353",
		["FruitIcon"] = "rbxassetid://132982251955938"
	},
	["Pink Lily"] = {
		["SeedName"] = "Pink Lily Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://132764861597503",
		["FruitIcon"] = "rbxassetid://96953921719864"
	},
	["Purple Dahlia"] = {
		["SeedName"] = "Purple Dahlia Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://104619039467029",
		["FruitIcon"] = "rbxassetid://76967631138624"
	},
	["Legacy Sunflower"] = {
		["SeedName"] = "Legacy Sunflower",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://105378743376322",
		["FruitIcon"] = "rbxassetid://73557086822633"
	},
	["Lavender"] = {
		["SeedName"] = "Lavender",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://109114523354440",
		["FruitIcon"] = "rbxassetid://96762443899432"
	},
	["Nectarshade"] = {
		["SeedName"] = "Nectarshade",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://100231788254119",
		["FruitIcon"] = "rbxassetid://86280814956157"
	},
	["Nectarine"] = {
		["SeedName"] = "Nectarine",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://99493661537378",
		["FruitIcon"] = "rbxassetid://86625202446426"
	},
	["Hive Fruit"] = {
		["SeedName"] = "Hive Fruit",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://110610945467564",
		["FruitIcon"] = "rbxassetid://126103475950010"
	},
	["Manuka Flower"] = {
		["SeedName"] = "Manuka Flower",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://94993860433551",
		["FruitIcon"] = "rbxassetid://119178544362101"
	},
	["Dandelion"] = {
		["SeedName"] = "Dandelion",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://103689364771783",
		["FruitIcon"] = "rbxassetid://88674639166013"
	},
	["Lumira"] = {
		["SeedName"] = "Lumira",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://127730188661324",
		["FruitIcon"] = "rbxassetid://93737193426880"
	},
	["Honeysuckle"] = {
		["SeedName"] = "Honeysuckle",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://97160292829578",
		["FruitIcon"] = "rbxassetid://93101591596562"
	},
	["Bee Balm"] = {
		["SeedName"] = "Bee Balm",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://99486761731104",
		["FruitIcon"] = "rbxassetid://124044971306169"
	},
	["Nectar Thorn"] = {
		["SeedName"] = "Nectar Thorn",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://130289681299062",
		["FruitIcon"] = "rbxassetid://74269517875343"
	},
	["Suncoil"] = {
		["SeedName"] = "Suncoil",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://77407978510642",
		["FruitIcon"] = "rbxassetid://82457791725649"
	},
	["Liberty Lily"] = {
		["SeedName"] = "Liberty Lily Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://76942091984418",
		["FruitIcon"] = "rbxassetid://88856491981720"
	},
	["Firework Flower"] = {
		["SeedName"] = "Firework Flower Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://71996425137509",
		["FruitIcon"] = "rbxassetid://140258938590931"
	},
	["Stonebite"] = {
		["SeedName"] = "Stonebite Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://98993333890860",
		["FruitIcon"] = "rbxassetid://96478309229716"
	},
	["Paradise Petal"] = {
		["SeedName"] = "Paradise Petal Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://107169210691307",
		["FruitIcon"] = "rbxassetid://97660126179400"
	},
	["Horned Dinoshroom"] = {
		["SeedName"] = "Horned Dinoshroom Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://71410841747696",
		["FruitIcon"] = "rbxassetid://80916565763886"
	},
	["Boneboo"] = {
		["SeedName"] = "Boneboo Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://113832082786342",
		["FruitIcon"] = "rbxassetid://97752762950708"
	},
	["Firefly Fern"] = {
		["SeedName"] = "Firefly Fern Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://120214117322426",
		["FruitIcon"] = "rbxassetid://114412028061482"
	},
	["Fossilight"] = {
		["SeedName"] = "Fossilight Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://87512152628285",
		["FruitIcon"] = "rbxassetid://92120168652012"
	},
	["Bone Blossom"] = {
		["SeedName"] = "Bone Blossom Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://140185195154098",
		["FruitIcon"] = "rbxassetid://114027803449075"
	},
	["Horsetail"] = {
		["SeedName"] = "Horsetail Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://97381977498390",
		["FruitIcon"] = "rbxassetid://95677339890063"
	},
	["Lingonberry"] = {
		["SeedName"] = "Lingonberry Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://114737392834427",
		["FruitIcon"] = "rbxassetid://71896277409190"
	},
	["Amber Spine"] = {
		["SeedName"] = "Amber Spine Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://74179461271700",
		["FruitIcon"] = "rbxassetid://99466941467681"
	},
	["Grand Volcania"] = {
		["SeedName"] = "Grand Volcania Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://116460038253335",
		["FruitIcon"] = "rbxassetid://104730007432982"
	},
	["Zenflare"] = {
		["SeedName"] = "Zenflare Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://96843198772670",
		["FruitIcon"] = "rbxassetid://109703563506064"
	},
	["Sakura Bush"] = {
		["SeedName"] = "Sakura Bush Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://74714891658191",
		["FruitIcon"] = "rbxassetid://72563138703853"
	},
	["Soft Sunshine"] = {
		["SeedName"] = "Soft Sunshine Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://98223242202490",
		["FruitIcon"] = "rbxassetid://114703422732470"
	},
	["Spiked Mango"] = {
		["SeedName"] = "Spiked Mango Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://139278751389211",
		["FruitIcon"] = "rbxassetid://90447060560724"
	},
	["Monoblooma"] = {
		["SeedName"] = "Monoblooma",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://136308508535224",
		["FruitIcon"] = "rbxassetid://78481037010842"
	},
	["Serenity"] = {
		["SeedName"] = "Serenity Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://126688779152032",
		["FruitIcon"] = "rbxassetid://70835552837771"
	},
	["Taro Flower"] = {
		["SeedName"] = "Taro Flower Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://119800686751158",
		["FruitIcon"] = "rbxassetid://119676830701447"
	},
	["Zen Rocks"] = {
		["SeedName"] = "Zen Rocks Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://98038147610548",
		["FruitIcon"] = "rbxassetid://132703015908701"
	},
	["Hinomai"] = {
		["SeedName"] = "Hinomai Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://137221200289866",
		["FruitIcon"] = "rbxassetid://117635360061533"
	},
	["Maple Apple"] = {
		["SeedName"] = "Maple Apple",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://123275891629065",
		["FruitIcon"] = "rbxassetid://82760844079371"
	},
	["Enkaku"] = {
		["SeedName"] = "Enkaku Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://114947722422779",
		["FruitIcon"] = "rbxassetid://133341195445835"
	},
	["Dezen"] = {
		["SeedName"] = "Dezen Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://132112761485866",
		["FruitIcon"] = "rbxassetid://96557520969497"
	},
	["Lucky Bamboo"] = {
		["SeedName"] = "Lucky Bamboo Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://104915557702642",
		["FruitIcon"] = "rbxassetid://98236402357579"
	},
	["Tranquil Bloom"] = {
		["SeedName"] = "Tranquil Bloom Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://107337687323657",
		["FruitIcon"] = "rbxassetid://94891262768717"
	},
	["Fruitball"] = {
		["SeedName"] = "Fruitball Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://72008814585712",
		["FruitIcon"] = "rbxassetid://116419982823753"
	},
	["Onion"] = {
		["SeedName"] = "Onion Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://87504725344811",
		["FruitIcon"] = "rbxassetid://82985778552127"
	},
	["Jalapeno"] = {
		["SeedName"] = "Jalapeno Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://80591384321158",
		["FruitIcon"] = "rbxassetid://121283391229549"
	},
	["Crown Melon"] = {
		["SeedName"] = "Crown Melon Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://115449109483305",
		["FruitIcon"] = "rbxassetid://130949945924665"
	},
	["Sugarglaze"] = {
		["SeedName"] = "Sugarglaze Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://124357691825901",
		["FruitIcon"] = "rbxassetid://108682983197883"
	},
	["Tall Asparagus"] = {
		["SeedName"] = "Tall Asparagus Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://93427282148708",
		["FruitIcon"] = "rbxassetid://127927465333935"
	},
	["Grand Tomato"] = {
		["SeedName"] = "Grand Tomato Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://97583747170517",
		["FruitIcon"] = "rbxassetid://123573497828816"
	},
	["Artichoke"] = {
		["SeedName"] = "Artichoke Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://101544109179757",
		["FruitIcon"] = "rbxassetid://116693963885387"
	},
	["Taco Fern"] = {
		["SeedName"] = "Taco Fern Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://73158817787218",
		["FruitIcon"] = "rbxassetid://127950356408694"
	},
	["Twisted Tangle"] = {
		["SeedName"] = "Twisted Tangle Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://81122509162615",
		["FruitIcon"] = "rbxassetid://92233467982699"
	},
	["Veinpetal"] = {
		["SeedName"] = "Veinpetal Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://110435181199498",
		["FruitIcon"] = "rbxassetid://114792825837264"
	},
	["Rhubarb"] = {
		["SeedName"] = "Rhubarb Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://107793209838948",
		["FruitIcon"] = "rbxassetid://135595212983973"
	},
	["Badlands Pepper"] = {
		["SeedName"] = "Badlands Pepper Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://131417935070859",
		["FruitIcon"] = "rbxassetid://98849260534792"
	},
	["Pricklefruit"] = {
		["SeedName"] = "Pricklefruit Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://107574017784245",
		["FruitIcon"] = "rbxassetid://82067223369591"
	},
	["King Cabbage"] = {
		["SeedName"] = "King Cabbage Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://127900421125164",
		["FruitIcon"] = "rbxassetid://121298608572366"
	},
	["Spring Onion"] = {
		["SeedName"] = "Spring Onion Seed",
		["SeedRarity"] = "Common",
		["Asset"] = "rbxassetid://91469791770117",
		["FruitIcon"] = "rbxassetid://110232451590257"
	},
	["Butternut Squash"] = {
		["SeedName"] = "Butternut Squash Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://95008784221595",
		["FruitIcon"] = "rbxassetid://114476966824452"
	},
	["Bitter Melon"] = {
		["SeedName"] = "Bitter Melon Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://134934708117054",
		["FruitIcon"] = "rbxassetid://118811525900211"
	},
	["Golden Egg"] = {
		["SeedName"] = "Golden Egg Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://112238821204454",
		["FruitIcon"] = "rbxassetid://93758219745327",
		["AbilityDescription"] = "When selling Golden Egg, there is a chance for a fruit in your garden to get the Fortune Mutation!"
	},
	["Flare Daisy"] = {
		["SeedName"] = "Flare Daisy Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://119807723096209",
		["FruitIcon"] = "rbxassetid://99510069285331"
	},
	["Duskpuff"] = {
		["SeedName"] = "Duskpuff Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://121044772888111",
		["FruitIcon"] = "rbxassetid://91762257986115"
	},
	["Mangosteen"] = {
		["SeedName"] = "Mangosteen Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://76338413343396",
		["FruitIcon"] = "rbxassetid://94169850809184"
	},
	["Poseidon Plant"] = {
		["SeedName"] = "Poseidon Plant Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://125688925736039",
		["FruitIcon"] = "rbxassetid://108650002823271"
	},
	["Gleamroot"] = {
		["SeedName"] = "Gleamroot Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://132132575216263",
		["FruitIcon"] = "rbxassetid://124692049318965"
	},
	["Princess Thorn"] = {
		["SeedName"] = "Princess Thorn Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://97677584448933",
		["FruitIcon"] = "rbxassetid://100004602265452"
	},
	["Mandrake"] = {
		["SeedName"] = "Mandrake Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://133289891832781",
		["FruitIcon"] = "rbxassetid://138386990952731"
	},
	["Canary Melon"] = {
		["SeedName"] = "Canary Melon Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://101474545683382",
		["FruitIcon"] = "rbxassetid://120547487998570"
	},
	["Amberheart"] = {
		["SeedName"] = "Amberheart Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://136759286798723",
		["FruitIcon"] = "rbxassetid://89016331076653"
	},
	["Crown of Thorns"] = {
		["SeedName"] = "Crown of Thorns Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://72656982339933",
		["FruitIcon"] = "rbxassetid://132895823042897"
	},
	["Calla Lily"] = {
		["SeedName"] = "Calla Lily Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://109379226464032",
		["FruitIcon"] = "rbxassetid://75427826015419"
	},
	["Cyclamen"] = {
		["SeedName"] = "Cyclamen Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://88264995979644",
		["FruitIcon"] = "rbxassetid://89280445792453"
	},
	["Glowpod"] = {
		["SeedName"] = "Glowpod Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://126685290949551",
		["FruitIcon"] = "rbxassetid://105359294796218"
	},
	["Flare Melon"] = {
		["SeedName"] = "Flare Melon Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://106341149186572",
		["FruitIcon"] = "rbxassetid://84072174330096"
	},
	["Willowberry"] = {
		["SeedName"] = "Willowberry Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://105293690714134",
		["FruitIcon"] = "rbxassetid://85952616054223"
	},
	["Sunbulb"] = {
		["SeedName"] = "Sunbulb Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://72568405170137",
		["FruitIcon"] = "rbxassetid://78931380582096"
	},
	["Lightshoot"] = {
		["SeedName"] = "Lightshoot Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://140324487957539",
		["FruitIcon"] = "rbxassetid://103159291823658"
	},
	["Glowthorn"] = {
		["SeedName"] = "Glowthorn Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://135267704167019",
		["FruitIcon"] = "rbxassetid://79487850857288"
	},
	["Briar Rose"] = {
		["SeedName"] = "Briar Rose Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://136681818257821",
		["FruitIcon"] = "rbxassetid://130805286041899"
	},
	["Pink Rose"] = {
		["SeedName"] = "Pink Rose Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://140635830048990",
		["FruitIcon"] = "rbxassetid://117927866646354"
	},
	["Spirit Flower"] = {
		["SeedName"] = "Spirit Flower Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://126294028212748",
		["FruitIcon"] = "rbxassetid://105658301818939"
	},
	["Wispwing"] = {
		["SeedName"] = "Wispwing Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://76721797363104",
		["FruitIcon"] = "rbxassetid://100225390235221"
	},
	["Emerald Bud"] = {
		["SeedName"] = "Emerald Bud Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://131779245564969",
		["FruitIcon"] = "rbxassetid://108831087157541"
	},
	["Pyracantha"] = {
		["SeedName"] = "Pyracantha Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://121027180349386",
		["FruitIcon"] = "rbxassetid://74667850422168"
	},
	["Aetherfruit"] = {
		["SeedName"] = "Aetherfruit Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://77180765393795",
		["FruitIcon"] = "rbxassetid://86626169514302"
	},
	["Radish"] = {
		["SeedName"] = "Radish Seed",
		["SeedRarity"] = "Uncommon",
		["SpecialCurrencyType"] = "GardenCoins",
		["Asset"] = "rbxassetid://130150094823619",
		["FruitIcon"] = "rbxassetid://129692685337719"
	},
	["Blue Raspberry"] = {
		["SeedName"] = "Blue Raspberry Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://109899328335911",
		["FruitIcon"] = "rbxassetid://124923066752105"
	},
	["Horned Melon"] = {
		["SeedName"] = "Horned Melon Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://84103066272183",
		["FruitIcon"] = "rbxassetid://112024008187588"
	},
	["Ackee"] = {
		["SeedName"] = "Ackee Seed",
		["SeedRarity"] = "Mythical",
		["SpecialCurrencyType"] = "GardenCoins",
		["Asset"] = "rbxassetid://112694005551081",
		["FruitIcon"] = "rbxassetid://89375357747933"
	},
	["Urchin Plant"] = {
		["SeedName"] = "Urchin Plant Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://130498187847858",
		["FruitIcon"] = "rbxassetid://115964601028605"
	},
	["Pixie Faern"] = {
		["SeedName"] = "Pixie Faern Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://90131275661108",
		["FruitIcon"] = "rbxassetid://106635593571981"
	},
	["Untold Bell"] = {
		["SeedName"] = "Untold Bell Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://130074457669512",
		["FruitIcon"] = "rbxassetid://132651073273983"
	},
	["Turnip"] = {
		["SeedName"] = "Turnip Seed",
		["SeedRarity"] = "Common",
		["Asset"] = "rbxassetid://138076844548766",
		["FruitIcon"] = "rbxassetid://124541192361082"
	},
	["Parsley"] = {
		["SeedName"] = "Parsley Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://116639543913313",
		["FruitIcon"] = "rbxassetid://98159443890960"
	},
	["Meyer Lemon"] = {
		["SeedName"] = "Meyer Lemon Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://98632157909818",
		["FruitIcon"] = "rbxassetid://91562774253154"
	},
	["Carnival Pumpkin"] = {
		["SeedName"] = "Carnival Pumpkin Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://75794936744762",
		["FruitIcon"] = "rbxassetid://82775489654826"
	},
	["Kniphofia"] = {
		["SeedName"] = "Kniphofia Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://124603640723653",
		["FruitIcon"] = "rbxassetid://100735079511562"
	},
	["Golden Peach"] = {
		["SeedName"] = "Golden Peach Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://107111985717030",
		["FruitIcon"] = "rbxassetid://132881668493546"
	},
	["Maple Resin"] = {
		["SeedName"] = "Maple Resin Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://92213629018828",
		["FruitIcon"] = "rbxassetid://110820602588417"
	},
	["Mangrove"] = {
		["SeedName"] = "Mangrove Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://98103524862912",
		["FruitIcon"] = "rbxassetid://87110266330418"
	},
	["Autumn Shroom"] = {
		["SeedName"] = "Autumn Shroom Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://114949358270034",
		["FruitIcon"] = "rbxassetid://72971521117074"
	},
	["Fall Berry"] = {
		["SeedName"] = "Fall Berry Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://75987039926224",
		["FruitIcon"] = "rbxassetid://97357348598326"
	},
	["Speargrass"] = {
		["SeedName"] = "Speargrass Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://96878280951277",
		["FruitIcon"] = "rbxassetid://137593613973234"
	},
	["Torchflare"] = {
		["SeedName"] = "Torchflare Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://130246266301372",
		["FruitIcon"] = "rbxassetid://113131255884691"
	},
	["Auburn Pine"] = {
		["SeedName"] = "Auburn Pine Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://120946155815259",
		["FruitIcon"] = "rbxassetid://103034549603863"
	},
	["Firewell"] = {
		["SeedName"] = "Firewell Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://128716744033232",
		["FruitIcon"] = "rbxassetid://74847717439245"
	},
	["Sundew"] = {
		["SeedName"] = "Sundew Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://120352667991967",
		["FruitIcon"] = "rbxassetid://78918999003263"
	},
	["Black Bat Flower"] = {
		["SeedName"] = "Black Bat Flower Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://140643333563480",
		["FruitIcon"] = "rbxassetid://117844838019483"
	},
	["Mandrone Berry"] = {
		["SeedName"] = "Mandrone Berry Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://114236945017383",
		["FruitIcon"] = "rbxassetid://117361529415177"
	},
	["Corpse Flower"] = {
		["SeedName"] = "Corpse Flower Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://75604341096850",
		["FruitIcon"] = "rbxassetid://129291420515798"
	},
	["Inferno Quince"] = {
		["SeedName"] = "Inferno Quince Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://126539653401021",
		["FruitIcon"] = "rbxassetid://105445753218480"
	},
	["Multitrap"] = {
		["SeedName"] = "Multitrap Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://107168752928320",
		["FruitIcon"] = "rbxassetid://83087517703282"
	},
	["Naval Wort"] = {
		["SeedName"] = "Naval Wort Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://92147754843688",
		["FruitIcon"] = "rbxassetid://105462958476625"
	},
	["Evo Beetroot I"] = {
		["SeedName"] = "Evo Beetroot I Seed",
		["SeedRarity"] = "Common",
		["Asset"] = "rbxassetid://80609091388544",
		["FruitIcon"] = "rbxassetid://70983193980449"
	},
	["Evo Beetroot II"] = {
		["SeedName"] = "Evo Beetroot II Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://98821391959662",
		["FruitIcon"] = "rbxassetid://114754777342240"
	},
	["Evo Beetroot III"] = {
		["SeedName"] = "Evo Beetroot III Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://79387084710962",
		["FruitIcon"] = "rbxassetid://77909032511018"
	},
	["Evo Beetroot IV"] = {
		["SeedName"] = "Evo Beetroot IV Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://121681856090691",
		["FruitIcon"] = "rbxassetid://117251651386428"
	},
	["Evo Blueberry I"] = {
		["SeedName"] = "Evo Blueberry I Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://94182856751629",
		["FruitIcon"] = "rbxassetid://129494137161880"
	},
	["Evo Blueberry II"] = {
		["SeedName"] = "Evo Blueberry II Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://105973203449938",
		["FruitIcon"] = "rbxassetid://135874711851487"
	},
	["Evo Blueberry III"] = {
		["SeedName"] = "Evo Blueberry III Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://80791985098517",
		["FruitIcon"] = "rbxassetid://102484072430210"
	},
	["Evo Blueberry IV"] = {
		["SeedName"] = "Evo Blueberry IV Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://130356697003986",
		["FruitIcon"] = "rbxassetid://95153640600417"
	},
	["Evo Pumpkin I"] = {
		["SeedName"] = "Evo Pumpkin I Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://81300518378445",
		["FruitIcon"] = "rbxassetid://82332568772814"
	},
	["Evo Pumpkin II"] = {
		["SeedName"] = "Evo Pumpkin II Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://127223560326517",
		["FruitIcon"] = "rbxassetid://131384285385262"
	},
	["Evo Pumpkin III"] = {
		["SeedName"] = "Evo Pumpkin III Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://104051020223749",
		["FruitIcon"] = "rbxassetid://107448999732638"
	},
	["Evo Pumpkin IV"] = {
		["SeedName"] = "Evo Pumpkin IV Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://96559082738081",
		["FruitIcon"] = "rbxassetid://78970170678352"
	},
	["Evo Mushroom I"] = {
		["SeedName"] = "Evo Mushroom I Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://101941577434606",
		["FruitIcon"] = "rbxassetid://135486262398898"
	},
	["Evo Mushroom II"] = {
		["SeedName"] = "Evo Mushroom II Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://139569251812165",
		["FruitIcon"] = "rbxassetid://122183360553244"
	},
	["Evo Mushroom III"] = {
		["SeedName"] = "Evo Mushroom III Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://74737875339405",
		["FruitIcon"] = "rbxassetid://121519478067813"
	},
	["Evo Mushroom IV"] = {
		["SeedName"] = "Evo Mushroom IV Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://104199761345397",
		["FruitIcon"] = "rbxassetid://100663011583556"
	},
	["Evo Apple I"] = {
		["SeedName"] = "Evo Apple I Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://101999063674605",
		["FruitIcon"] = "rbxassetid://111307915963943"
	},
	["Evo Apple II"] = {
		["SeedName"] = "Evo Apple II Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://72841070867698",
		["FruitIcon"] = "rbxassetid://138116932868096"
	},
	["Evo Apple III"] = {
		["SeedName"] = "Evo Apple III Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://108130290150568",
		["FruitIcon"] = "rbxassetid://76986553453337"
	},
	["Evo Apple IV"] = {
		["SeedName"] = "Evo Apple IV Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://76879395485177",
		["FruitIcon"] = "rbxassetid://94943277406270"
	},
	["Hazelnut"] = {
		["SeedName"] = "Hazelnut Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://88485556149226",
		["FruitIcon"] = "rbxassetid://93273997423732"
	},
	["Persimmon"] = {
		["SeedName"] = "Persimmon",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://126797931263386",
		["FruitIcon"] = "rbxassetid://135028834954269"
	},
	["Acorn"] = {
		["SeedName"] = "Acorn Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://109419613835289",
		["FruitIcon"] = "rbxassetid://102509387556364"
	},
	["Acorn Squash"] = {
		["SeedName"] = "Acorn Squash Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://74781618953570",
		["FruitIcon"] = "rbxassetid://139438053519776"
	},
	["Ferntail"] = {
		["SeedName"] = "Ferntail Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://125063384654650",
		["FruitIcon"] = "rbxassetid://137700054197225"
	},
	["Pecan"] = {
		["SeedName"] = "Pecan Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://76249058109824",
		["FruitIcon"] = "rbxassetid://80739048814463"
	},
	["Fissure Berry"] = {
		["SeedName"] = "Fissure Berry",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://114837296257710",
		["FruitIcon"] = "rbxassetid://125454588491603"
	},
	["Bloodred Mushroom"] = {
		["SeedName"] = "Bloodred Mushroom Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://126742591989051",
		["FruitIcon"] = "rbxassetid://124951067408078"
	},
	["Jack O Lantern"] = {
		["SeedName"] = "Jack O Lantern Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://86224418551121",
		["FruitIcon"] = "rbxassetid://83913959915073"
	},
	["Ghoul Root"] = {
		["SeedName"] = "Ghoul Root Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://89261805906719",
		["FruitIcon"] = "rbxassetid://117920418709458"
	},
	["Chicken Feed"] = {
		["SeedName"] = "Chicken Feed Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://106679216505712",
		["FruitIcon"] = "rbxassetid://110820717116457"
	},
	["Seer Vine"] = {
		["SeedName"] = "Seer Vine Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://122908003393238",
		["FruitIcon"] = "rbxassetid://71888285501882"
	},
	["Poison Apple"] = {
		["SeedName"] = "Poison Apple Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://140719721218105",
		["FruitIcon"] = "rbxassetid://96489161185121"
	},
	["Banesberry"] = {
		["SeedName"] = "Banesberry Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://88020631404674",
		["FruitIcon"] = "rbxassetid://110900711914580"
	},
	["Candy Cornflower"] = {
		["SeedName"] = "Candy Cornflower",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://106299391629133",
		["FruitIcon"] = "rbxassetid://89914809271680"
	},
	["Blood Orange"] = {
		["SeedName"] = "Blood Orange Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://105512806069636",
		["FruitIcon"] = "rbxassetid://134921994666288"
	},
	["Zombie Fruit"] = {
		["SeedName"] = "Zombie Fruit Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://119288854128447",
		["FruitIcon"] = "rbxassetid://86215538403386"
	},
	["Wisp Flower"] = {
		["SeedName"] = "Wisp Flower",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://78909603326748",
		["FruitIcon"] = "rbxassetid://130967693124829"
	},
	["Mummy\'s Hand"] = {
		["SeedName"] = "Mummy\'s Hand Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://106415794615223",
		["FruitIcon"] = "rbxassetid://87590321542311"
	},
	["Weeping Branch"] = {
		["SeedName"] = "Weeping Branch Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://132614139735075",
		["FruitIcon"] = "rbxassetid://92923459868511",
		["AbilityDescription"] = "Gradually mutates nearby plants evolving them from Wilted to Withered to Desolate"
	},
	["Ghost Bush"] = {
		["SeedName"] = "Ghost Bush",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://96568615777916",
		["FruitIcon"] = "rbxassetid://92374508124510"
	},
	["Devilroot"] = {
		["SeedName"] = "Devilroot",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://108568240970846",
		["FruitIcon"] = "rbxassetid://95029346921832"
	},
	["Wereplant"] = {
		["SeedName"] = "Wereplant",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://86265016291696",
		["FruitIcon"] = "rbxassetid://83447346109835"
	},
	["Severed Spine"] = {
		["SeedName"] = "Severed Spine",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://101335290026611",
		["FruitIcon"] = "rbxassetid://103685148511359",
		["AbilityDescription"] = "A Reaper punishes stealers within a small range!"
	},
	["Glass Kiwi"] = {
		["SeedName"] = "Glass Kiwi",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://124991362936459",
		["FruitIcon"] = "rbxassetid://130320656797648"
	},
	["Spider Vine"] = {
		["SeedName"] = "Spider Vine",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://120355647837790",
		["FruitIcon"] = "rbxassetid://92172455974260"
	},
	["Monster Flower"] = {
		["SeedName"] = "Monster Flower Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://73519427984582",
		["FruitIcon"] = "rbxassetid://132008071029851"
	},
	["Horned Redrose"] = {
		["SeedName"] = "Horned Redrose",
		["SeedRarity"] = "Common",
		["Asset"] = "rbxassetid://132731581465436",
		["FruitIcon"] = "rbxassetid://115180741759896"
	},
	["Banana Orchid"] = {
		["SeedName"] = "Banana Orchid Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://118855607295938",
		["FruitIcon"] = "rbxassetid://73894142525710"
	},
	["Viburnum Berry"] = {
		["SeedName"] = "Viburnum Berry",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://122049115523956",
		["FruitIcon"] = "rbxassetid://124994784342180"
	},
	["Buddhas Hand"] = {
		["SeedName"] = "Buddhas Hand",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://70551882622890",
		["FruitIcon"] = "rbxassetid://134546478259607"
	},
	["Ghost Pepper"] = {
		["SeedName"] = "Ghost Pepper",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://134377923293421",
		["FruitIcon"] = "rbxassetid://104471099857913"
	},
	["Mahogany"] = {
		["SeedName"] = "Mahogany",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://134377923293421",
		["FruitIcon"] = "rbxassetid://104471099857913"
	},
	["Thornspire"] = {
		["SeedName"] = "Thornspire",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://102341082718330",
		["FruitIcon"] = "rbxassetid://140628430743302"
	},
	["Wyrmvine"] = {
		["SeedName"] = "Wyrmvine",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://99767685794603",
		["FruitIcon"] = "rbxassetid://101805639202020"
	},
	["Orange Delight"] = {
		["SeedName"] = "Orange Delight",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://101785850471710",
		["FruitIcon"] = "rbxassetid://137791742985484"
	},
	["Protea"] = {
		["SeedName"] = "Protea",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://123108446614868",
		["FruitIcon"] = "rbxassetid://75106310686794"
	},
	["Baobab"] = {
		["SeedName"] = "Baobab",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://71249041581857",
		["FruitIcon"] = "rbxassetid://102480514945634"
	},
	["Daisy"] = {
		["SeedName"] = "Daisy Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://89859230016560",
		["FruitIcon"] = "rbxassetid://112638287822290"
	},
	["Bamboo Tree"] = {
		["SeedName"] = "Faestar Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://71095722166333",
		["FruitIcon"] = "rbxassetid://79598950098235"
	},
	["Amberfruit Shrub"] = {
		["SeedName"] = "Amberfruit Shrub Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://86185603667242",
		["FruitIcon"] = "rbxassetid://95659563377528"
	},
	["Castor Bean"] = {
		["SeedName"] = "Castor Bean",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://113496978768250",
		["FruitIcon"] = "rbxassetid://140234736383862"
	},
	["Java Banana"] = {
		["SeedName"] = "Java Banana",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://94081841886304",
		["FruitIcon"] = "rbxassetid://105607306551900"
	},
	["Peacock Tail"] = {
		["SeedName"] = "Peacock Tail Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://77687256226612",
		["FruitIcon"] = "rbxassetid://77735656505975"
	},
	["Lumin Bloom"] = {
		["SeedName"] = "Lumin Bloom Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://112931420328750",
		["FruitIcon"] = "rbxassetid://94140586963501"
	},
	["Luna Stem"] = {
		["SeedName"] = "Luna Stem Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://99760822179103",
		["FruitIcon"] = "rbxassetid://125136030261646"
	},
	["Zucchini"] = {
		["SeedName"] = "Zucchini Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://135965138643843",
		["FruitIcon"] = "rbxassetid://105500477295421"
	},
	["Olive"] = {
		["SeedName"] = "Olive Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://103505409264223",
		["FruitIcon"] = "rbxassetid://112927509243067"
	},
	["Hollow Bamboo"] = {
		["SeedName"] = "Hollow Bamboo Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://93528406910207",
		["FruitIcon"] = "rbxassetid://85429342821063"
	},
	["Yarrow"] = {
		["SeedName"] = "Yarrow Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://102446386891931",
		["FruitIcon"] = "rbxassetid://101488327399724"
	},
	["Gem Fruit"] = {
		["SeedName"] = "Gem Fruit Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://114595746887236",
		["FruitIcon"] = "rbxassetid://116890938710934"
	},
	["Coilvine"] = {
		["SeedName"] = "Coilvine",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://88542963046850",
		["FruitIcon"] = "rbxassetid://96605359602979"
	},
	["Asteris"] = {
		["SeedName"] = "Asteris Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://113885582006266",
		["FruitIcon"] = "rbxassetid://126292102264368"
	},
	["Pomegranate"] = {
		["SeedName"] = "Pomegranate Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://118756696693374",
		["FruitIcon"] = "rbxassetid://96416968911779"
	},
	["Wild Pineapple"] = {
		["SeedName"] = "Wild Pineapple",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://73261217575601",
		["FruitIcon"] = "rbxassetid://83123878189533"
	},
	["Coinfruit"] = {
		["SeedName"] = "Coinfruit Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://112758877215290",
		["FruitIcon"] = "rbxassetid://122133808965859"
	},
	["Sherrybloom"] = {
		["SeedName"] = "Sherrybloom Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://121077679862180",
		["FruitIcon"] = "rbxassetid://131151460266938"
	},
	["Pinkside Dandelion"] = {
		["SeedName"] = "Pinkside Dandelion Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://133567875538623",
		["FruitIcon"] = "rbxassetid://130457180460695"
	},
	["Cookie Stack"] = {
		["SeedName"] = "Cookie Stack Seed",
		["SeedRarity"] = "Common",
		["Asset"] = "rbxassetid://121766152301236",
		["FruitIcon"] = "rbxassetid://78358313823022"
	},
	["Poinsettia"] = {
		["SeedName"] = "Poinsettia Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://85732485758164",
		["FruitIcon"] = "rbxassetid://132822458017800"
	},
	["Antlerbloom"] = {
		["SeedName"] = "Antlerbloom Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://118903438344634",
		["FruitIcon"] = "rbxassetid://128561764612632"
	},
	["Holly Berry"] = {
		["SeedName"] = "Holly Berry Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://97949294356802",
		["FruitIcon"] = "rbxassetid://77862229340920"
	},
	["Gift Berry"] = {
		["SeedName"] = "Gift Berry Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://102812705297217",
		["FruitIcon"] = "rbxassetid://116417730675496"
	},
	["Gingerbread Blossom"] = {
		["SeedName"] = "Gingerbread Blossom Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://118029648886531",
		["FruitIcon"] = "rbxassetid://83726605799601"
	},
	["Heart Blossom"] = {
		["SeedName"] = "Heart Blossom Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://72717146892861",
		["FruitIcon"] = "rbxassetid://134616344203831"
	},
	["Frosty Bite"] = {
		["SeedName"] = "Frosty Bite Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://72511318208121",
		["FruitIcon"] = "rbxassetid://76202851037545"
	},
	["Cryo Rose"] = {
		["SeedName"] = "Cryo Rose Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://101618379134020",
		["FruitIcon"] = "rbxassetid://75560665736505"
	},
	["Bush Flake"] = {
		["SeedName"] = "Bush Flake Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://100243908420010",
		["FruitIcon"] = "rbxassetid://80290394043562"
	},
	["Rosemary"] = {
		["SeedName"] = "Rosemary Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://138863506732009",
		["FruitIcon"] = "rbxassetid://89890259806400"
	},
	["Cryoshard"] = {
		["SeedName"] = "Cryoshard Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://114301689734015",
		["FruitIcon"] = "rbxassetid://97368756658108"
	},
	["Frostwing"] = {
		["SeedName"] = "Frostwing Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://76553384561764",
		["FruitIcon"] = "rbxassetid://130181794457710"
	},
	["Pollen Cone"] = {
		["SeedName"] = "Pollen Cone Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://84017579257694",
		["FruitIcon"] = "rbxassetid://76529898277569"
	},
	["Peppermint Pop"] = {
		["SeedName"] = "Peppermint Pop Seed",
		["SeedRarity"] = "Common",
		["Asset"] = "rbxassetid://111757574021132",
		["FruitIcon"] = "rbxassetid://140483062254957"
	},
	["Gumdrop"] = {
		["SeedName"] = "Gumdrop Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://78386494718476",
		["FruitIcon"] = "rbxassetid://93578259953525"
	},
	["Christmas Cracker"] = {
		["SeedName"] = "Christmas Cracker Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://132723355822407",
		["FruitIcon"] = "rbxassetid://125096792079758"
	},
	["Candy Cane"] = {
		["SeedName"] = "Candy Cane Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://113355475436877",
		["FruitIcon"] = "rbxassetid://118972035204362"
	},
	["Snowman Sprout"] = {
		["SeedName"] = "Snowman Sprout Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://125643678652118\t",
		["FruitIcon"] = "rbxassetid://114261354510941"
	},
	["Christmas Tree"] = {
		["SeedName"] = "Christmas Tree Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://78299863370175",
		["FruitIcon"] = "rbxassetid://117720851967790"
	},
	["Sparkle Slice"] = {
		["SeedName"] = "Sparkle Slice Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://111391157582455",
		["FruitIcon"] = "rbxassetid://136729994587336",
		["AbilityDescription"] = "Every 10 minutes, reduces a random nearby egg hatch time by 5%"
	},
	["Colorpop Crop"] = {
		["SeedName"] = "Colorpop Crop Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://112676240905133",
		["FruitIcon"] = "rbxassetid://77961125869026",
		["AbilityDescription"] = "Occasionally grants bonus XP to nearby pets"
	},
	["Firework Fern"] = {
		["SeedName"] = "Firework Fern Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://95392420834932",
		["FruitIcon"] = "rbxassetid://93454565001844",
		["AbilityDescription"] = "Every 5 minutes, shoots firework orbs onto your farm. Nearby plants from the landing spot reduce their grow time by 60s, compounds with other growth effecting abilities"
	},
	["Kernel Curl"] = {
		["SeedName"] = "Kernel Curl Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://72188256382500",
		["FruitIcon"] = "rbxassetid://88302694018874",
		["AbilityDescription"] = "Occasionally boosts nearby plants growth speed!"
	},
	["Bonanza Bloom"] = {
		["SeedName"] = "Bonanza Bloom Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://123186038686039",
		["FruitIcon"] = "rbxassetid://134590604281149",
		["AbilityDescription"] = "Every 5 min, reduces a nearby eggs hatch time by 30 secs for every Carnival Cosmetic you have on your garden."
	},
	["Shimmersprout"] = {
		["SeedName"] = "Shimmersprout Seed",
		["SeedRarity"] = "Common",
		["Asset"] = "rbxassetid://79735419854891",
		["FruitIcon"] = "rbxassetid://84508218607822"
	},
	["Crimson Cranberry"] = {
		["SeedName"] = "Crimson Cranberry",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://107113948178076",
		["FruitIcon"] = "rbxassetid://115981195180514"
	},
	["Confetti Tula"] = {
		["SeedName"] = "Confetti Tula Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://95640064944507",
		["FruitIcon"] = "rbxassetid://114339987823069"
	},
	["Hexberry"] = {
		["SeedName"] = "Hexberry Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://110025891367443",
		["FruitIcon"] = "rbxassetid://70646412754325"
	},
	["Peanut"] = {
		["SeedName"] = "Peanut Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://79641568556188",
		["FruitIcon"] = "rbxassetid://70765421089905"
	},
	["Yellow Core"] = {
		["SeedName"] = "Yellow Core Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://70760455318281",
		["FruitIcon"] = "rbxassetid://124075027633685"
	},
	["Crunchnut"] = {
		["SeedName"] = "Crunchnut Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://80576244622103",
		["FruitIcon"] = "rbxassetid://118654526229045"
	},
	["Candlite"] = {
		["SeedName"] = "Candlite Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://72241909219989",
		["FruitIcon"] = "rbxassetid://104641053325926"
	},
	["Frost Pepper"] = {
		["SeedName"] = "Frost Pepper Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://97474882044168",
		["FruitIcon"] = "rbxassetid://110867603141856"
	},
	["Plumwillow"] = {
		["SeedName"] = "Plumwillow Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://138926943694369",
		["FruitIcon"] = "rbxassetid://84125133242707"
	},
	["Blooming Cactus"] = {
		["SeedName"] = "Blooming Cactus Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://101003793275302",
		["FruitIcon"] = "rbxassetid://107524418208586"
	},
	["Madcrown Vine"] = {
		["SeedName"] = "Madcrown Vine Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://76931941407338",
		["FruitIcon"] = "rbxassetid://127487367489508"
	},
	["Magma Pepper"] = {
		["SeedName"] = "Magma Pepper Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://101478506938024",
		["FruitIcon"] = "rbxassetid://111672725208240"
	},
	["Frost Fern"] = {
		["SeedName"] = "Frost Fern Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://75851538193802",
		["FruitIcon"] = "rbxassetid://73221277935079"
	},
	["Noble Flower"] = {
		["SeedName"] = "Noble Flower",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://90584956120224",
		["FruitIcon"] = "rbxassetid://78380930137313"
	},
	["Lemon"] = {
		["SeedName"] = "Lemon Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://106787471217679",
		["FruitIcon"] = "rbxassetid://88066682286154"
	},
	["Cherry Blossom"] = {
		["SeedName"] = "Cherry Blossom Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://91401079337497",
		["FruitIcon"] = "rbxassetid://104418315072378"
	},
	["Ice Cream Bean"] = {
		["SeedName"] = "Ice Cream Bean Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://113915506963991",
		["FruitIcon"] = "rbxassetid://101870787671173"
	},
	["Lime"] = {
		["SeedName"] = "Lime Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://121254906312694",
		["FruitIcon"] = "rbxassetid://75773716888904"
	},
	["White Mulberry"] = {
		["SeedName"] = "White Mulberry Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://105199458917568",
		["FruitIcon"] = "rbxassetid://137305917193375"
	},
	["Merica Mushroom"] = {
		["SeedName"] = "Merica Mushroom Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://120007579762077",
		["FruitIcon"] = "rbxassetid://96914946635972"
	},
	["Dragon Sapling"] = {
		["SeedName"] = "Dragon Sapling Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://110732540396384",
		["FruitIcon"] = "rbxassetid://120960450278301"
	},
	["Sinisterdrip"] = {
		["SeedName"] = "Sinisterdrip Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://78529281930597",
		["FruitIcon"] = "rbxassetid://89972380205790"
	},
	["Purple Cabbage"] = {
		["SeedName"] = "Purple Cabbage",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://71410841747696",
		["FruitIcon"] = "rbxassetid://80916565763886"
	},
	["Log Pumpkin"] = {
		["SeedName"] = "Log Pumpkin Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://121410646264138",
		["FruitIcon"] = "rbxassetid://115059811418407"
	},
	["Aura Flora"] = {
		["SeedName"] = "Aura Flora Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://95008784221595",
		["FruitIcon"] = "rbxassetid://114476966824452"
	},
	["Mutant Carrot"] = {
		["SeedName"] = "Mutant Carrot Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://115225978212659",
		["FruitIcon"] = "rbxassetid://92291142468047"
	},
	["King Palm"] = {
		["SeedName"] = "King Palm Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://71410841747696",
		["FruitIcon"] = "rbxassetid://80916565763886"
	},
	["Spectralis"] = {
		["SeedName"] = "Spectralis Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://71410841747696",
		["FruitIcon"] = "rbxassetid://80916565763886"
	},
	["Spirit Lantern"] = {
		["SeedName"] = "Spirit Lantern Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://88545267515738",
		["FruitIcon"] = "rbxassetid://99227617469451"
	},
	["Aurora Vine"] = {
		["SeedName"] = "Aurora Vine Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://140382621331189",
		["FruitIcon"] = "rbxassetid://82614204886198"
	},
	["Coolcool Beanbeanstalk"] = {
		["SeedName"] = "Coolcool Beanbeanstalk Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://129909329752826",
		["FruitIcon"] = "rbxassetid://110487410542265"
	},
	["Snaparino Beanarini"] = {
		["SeedName"] = "Snaparino Beanarini Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://104551993812076",
		["FruitIcon"] = "rbxassetid://108305452239800"
	},
	["Fennel"] = {
		["SeedName"] = "Fennel Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://133289891832781",
		["FruitIcon"] = "rbxassetid://138386990952731"
	},
	["Melon Flower"] = {
		["SeedName"] = "Melon Flower Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://93756373254918",
		["FruitIcon"] = "rbxassetid://87548749550526"
	},
	["Frostspike"] = {
		["SeedName"] = "Frostspike Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://95635815848539",
		["FruitIcon"] = "rbxassetid://99091153499498"
	},
	["Gooseberry"] = {
		["SeedName"] = "Gooseberry Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Black Magic Ears"] = {
		["SeedName"] = "Black Magic Ears Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://84753635627001",
		["FruitIcon"] = "rbxassetid://94505563149692"
	},
	["Helenium"] = {
		["SeedName"] = "Helenium Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Jelpod"] = {
		["SeedName"] = "Jelpod Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Wild Berry"] = {
		["SeedName"] = "Wild Berry Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Filbert Nut"] = {
		["SeedName"] = "Filbert Nut Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Turkish Hazel"] = {
		["SeedName"] = "Turkish Hazel Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Cherry"] = {
		["SeedName"] = "Cherry Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Witch Cap"] = {
		["SeedName"] = "Witch Cap Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://106679216505712",
		["FruitIcon"] = "rbxassetid://110820717116457"
	},
	["Skull Flower"] = {
		["SeedName"] = "Skull Flower",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Mind Root"] = {
		["SeedName"] = "Mind Root",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Vampbloom"] = {
		["SeedName"] = "Vampbloom",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://129222120999740",
		["FruitIcon"] = "rbxassetid://139626240982278"
	},
	["Sugarcane"] = {
		["SeedName"] = "Sugarcane",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://129222120999740",
		["FruitIcon"] = "rbxassetid://139626240982278"
	},
	["Crassula Umbrella"] = {
		["SeedName"] = "Crassula Umbrella",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Faestar"] = {
		["SeedName"] = "Faestar Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Madras Thorn"] = {
		["SeedName"] = "Madras Thorn Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Aqua Lily"] = {
		["SeedName"] = "Aqua Lily Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://89859230016560",
		["FruitIcon"] = "rbxassetid://112638287822290"
	},
	["Sunflower"] = {
		["SeedName"] = "Sunflower Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://84383761848571",
		["FruitIcon"] = "rbxassetid://100375791808577"
	},
	["Observee"] = {
		["SeedName"] = "Observee Seed",
		["SeedRarity"] = "Common",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Akebi"] = {
		["SeedName"] = "Akebi Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Monster Plum"] = {
		["SeedName"] = "Monster Plum",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Gift Root"] = {
		["SeedName"] = "Gift Root",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Mammoth Mistletoe"] = {
		["SeedName"] = "Mammoth Mistletoe",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Crown Pumpkin"] = {
		["SeedName"] = "Crown Pumpkin Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://112931420328750",
		["FruitIcon"] = "rbxassetid://94140586963501"
	},
	["Cyberflare"] = {
		["SeedName"] = "Cyberflare",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://112931420328750",
		["FruitIcon"] = "rbxassetid://94140586963501"
	},
	["Rambutan"] = {
		["SeedName"] = "Rambutan Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://112931420328750",
		["FruitIcon"] = "rbxassetid://94140586963501"
	},
	["Strange Man\'s Wheat"] = {
		["SeedName"] = "Strange Man\'s Wheat Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Walnut"] = {
		["SeedName"] = "Walnut",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Leifo Fruit"] = {
		["SeedName"] = "Leifo Fruit",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Festive Bamboo"] = {
		["SeedName"] = "Festive Bamboo Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Iciclesco"] = {
		["SeedName"] = "Iciclesco Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Icestalite"] = {
		["SeedName"] = "Icestalite Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Grand Cucumber"] = {
		["SeedName"] = "Grand Cucumber Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Wild Frond"] = {
		["SeedName"] = "Wild Frond Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Mauve Fruit"] = {
		["SeedName"] = "Mauve Fruit Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Archling"] = {
		["SeedName"] = "Archling Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Cold Snap Suckle"] = {
		["SeedName"] = "Cold Snap Suckle",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Frostline Flake"] = {
		["SeedName"] = "Frostline Flake",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Wintercreep"] = {
		["SeedName"] = "Wintercreep Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Milk Table"] = {
		["SeedName"] = "Milk Table Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Ornament Vine"] = {
		["SeedName"] = "Ornament Vine Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://93336144839405",
		["FruitIcon"] = "rbxassetid://97731922214866"
	},
	["Frost Bush"] = {
		["SeedName"] = "Frost Bush Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Tinsel"] = {
		["SeedName"] = "Tinsel Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Wreath Span"] = {
		["SeedName"] = "Wreath Span Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["New Years Tinsel"] = {
		["SeedName"] = "New Years Tinsel Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Taffy Tree"] = {
		["SeedName"] = "Taffy Tree Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Jungle Queen Bulb"] = {
		["SeedName"] = "Jungle Queen Bulb Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Star Palm"] = {
		["SeedName"] = "Star Palm Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Heart Gem"] = {
		["SeedName"] = "Heart Gem",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Witches Hair"] = {
		["SeedName"] = "Witches Hair",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Luminova"] = {
		["SeedName"] = "Luminova",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Birds Nest"] = {
		["SeedName"] = "Birds Nest",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://97176977797141",
		["FruitIcon"] = "rbxassetid://104067455048190"
	},
	["Candy Carrot"] = {
		["SeedName"] = "Candy Carrot",
		["SeedRarity"] = "Common",
		["Asset"] = "rbxassetid://104781928123112",
		["FruitIcon"] = "rbxassetid://103789872431604"
	},
	["Chocolate Berry"] = {
		["SeedName"] = "Chocolate Berry",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://89911788872299",
		["FruitIcon"] = "rbxassetid://102387828269945"
	},
	["Gumball"] = {
		["SeedName"] = "Gumball",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://104637583936549",
		["FruitIcon"] = "rbxassetid://105517298469321"
	},
	["Liquorice"] = {
		["SeedName"] = "Liquorice",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://84105676059013",
		["FruitIcon"] = "rbxassetid://87512076978193"
	},
	["Sugar Melon"] = {
		["SeedName"] = "Sugar Melon",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://122677116579544",
		["FruitIcon"] = "rbxassetid://108731244332988"
	},
	["Chocolate Coconut"] = {
		["SeedName"] = "Chocolate Coconut",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://125137082861622",
		["FruitIcon"] = "rbxassetid://101588775475466"
	},
	["Gummy Cactus"] = {
		["SeedName"] = "Gummy Cactus",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://106676600610156",
		["FruitIcon"] = "rbxassetid://129716679636430"
	},
	["Sour Lemon"] = {
		["SeedName"] = "Sour Lemon",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://76516010970267",
		["FruitIcon"] = "rbxassetid://112345513860988"
	},
	["Eggfruit"] = {
		["SeedName"] = "Eggfruit",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://76729722861438",
		["FruitIcon"] = "rbxassetid://102516543124826"
	},
	["Easter Sprout"] = {
		["SeedName"] = "Easter Sprout",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://79667088146520",
		["FruitIcon"] = "rbxassetid://128082309366156"
	},
	["Easter Candy Carrot"] = {
		["SeedName"] = "Easter Candy Carrot",
		["SeedRarity"] = "Common",
		["Asset"] = "rbxassetid://104781928123112",
		["FruitIcon"] = "rbxassetid://103789872431604"
	},
	["Easter Chocolate Berry"] = {
		["SeedName"] = "Easter Chocolate Berry",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://89911788872299",
		["FruitIcon"] = "rbxassetid://102387828269945"
	},
	["Easter Gumball"] = {
		["SeedName"] = "Easter Gumball",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://104637583936549",
		["FruitIcon"] = "rbxassetid://105517298469321"
	},
	["Easter Liquorice"] = {
		["SeedName"] = "Easter Liquorice",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://84105676059013",
		["FruitIcon"] = "rbxassetid://87512076978193"
	},
	["Easter Sugar Melon"] = {
		["SeedName"] = "Easter Sugar Melon",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://122677116579544",
		["FruitIcon"] = "rbxassetid://108731244332988"
	},
	["Easter Chocolate Coconut"] = {
		["SeedName"] = "Chocolate Coconut",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://125137082861622",
		["FruitIcon"] = "rbxassetid://101588775475466"
	},
	["Easter Gummy Cactus"] = {
		["SeedName"] = "Easter Gummy Cactus",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://106676600610156",
		["FruitIcon"] = "rbxassetid://129716679636430"
	},
	["Easter Egg Melon"] = {
		["SeedName"] = "Easter Egg Melon",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://122994179894050",
		["FruitIcon"] = "rbxassetid://105162308640246"
	},
	["Easter Sour Lemon"] = {
		["SeedName"] = "Easter Sour Lemon",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://76516010970267",
		["FruitIcon"] = "rbxassetid://112345513860988"
	},
	["Easter Eggfruit"] = {
		["SeedName"] = "Easter Eggfruit",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://76729722861438",
		["FruitIcon"] = "rbxassetid://102516543124826"
	},
	["Easter Easter Sprout"] = {
		["SeedName"] = "Easter Easter Sprout",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://79667088146520",
		["FruitIcon"] = "rbxassetid://128082309366156"
	},
	["Drowned Flower"] = {
		["SeedName"] = "Drowned Flower",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://81546420608772",
		["FruitIcon"] = "rbxassetid://139458729221824"
	},
	["Saskia"] = {
		["SeedName"] = "Saskia Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://135484161371464",
		["FruitIcon"] = "rbxassetid://129768676686477"
	},
	["Mini Pumpkin"] = {
		["SeedName"] = "Mini Pumpkin Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://101606810447779",
		["FruitIcon"] = "rbxassetid://77089311487267"
	},
	["Amazon Feather Fern"] = {
		["SeedName"] = "Amazon Feather Fern",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://99437186111581",
		["FruitIcon"] = "rbxassetid://74446239808073"
	},
	["Jungle Cherry"] = {
		["SeedName"] = "Jungle Cherry",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://106379614155853",
		["FruitIcon"] = "rbxassetid://117045891284570"
	},
	["Boreal Orange"] = {
		["SeedName"] = "Boreal Orange",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://87530938853248",
		["FruitIcon"] = "rbxassetid://93303765808655"
	},
	["Purple Treeshroom"] = {
		["SeedName"] = "Purple Treeshroom",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://90889907425461",
		["FruitIcon"] = "rbxassetid://85919427685747"
	},
	["Eggsnapper"] = {
		["SeedName"] = "Eggsnapper",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://97176977797141",
		["FruitIcon"] = "rbxassetid://104067455048190"
	},
	["DJ Delight"] = {
		["SeedName"] = "DJ Delight",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://96269281732847",
		["FruitIcon"] = "rbxassetid://134572866470443"
	},
	["Blue Candypop"] = {
		["SeedName"] = "Blue Candypop",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://120469174263680",
		["FruitIcon"] = "rbxassetid://97309359261326"
	},
	["Egg Melon"] = {
		["SeedName"] = "Egg Melon",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://122994179894050",
		["FruitIcon"] = "rbxassetid://105162308640246"
	},
	["Elder Candy Blossom"] = {
		["SeedName"] = "Elder Candy Blossom",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://81875683638954",
		["FruitIcon"] = "rbxassetid://113745141829057",
		["AbilityDescription"] = "Occasionally mutates nearby fruit with Blossoming mutation & grants a chance for nearby pet eggs to hatch with the Blossoming pet mutation!"
	},
	["Bunny Berry"] = {
		["SeedName"] = "Bunny Berry",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://113886093174465",
		["FruitIcon"] = "rbxassetid://85019342476607"
	},
	["Bonnet Bloom"] = {
		["SeedName"] = "Bonnet Bloom",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://124930131406415",
		["FruitIcon"] = "rbxassetid://130707513062373"
	},
	["Egg Shroom"] = {
		["SeedName"] = "Egg Shroom",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://124264190160520",
		["FruitIcon"] = "rbxassetid://106858356421932"
	},
	["Waddling Willow"] = {
		["SeedName"] = "Waddling Willow",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://111740202381573",
		["FruitIcon"] = "rbxassetid://116195446790833"
	},
	["Marshmallow Root"] = {
		["SeedName"] = "Marshmallow Root",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://86522988108349",
		["FruitIcon"] = "rbxassetid://104664392714607"
	},
	["Jelly Bean Sprout"] = {
		["SeedName"] = "Jelly Bean Sprout",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://131070596820333",
		["FruitIcon"] = "rbxassetid://122622962908728"
	},
	["Basket Bouquet"] = {
		["SeedName"] = "Basket Bouquet",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://124344220763559",
		["FruitIcon"] = "rbxassetid://138158500556433"
	},
	["Sugar Snapdragon"] = {
		["SeedName"] = "Sugar Snapdragon",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://81919704704738",
		["FruitIcon"] = "rbxassetid://136959018589065"
	},
	["Honey Daisy"] = {
		["SeedName"] = "Honey Daisy",
		["SeedRarity"] = "Common",
		["Asset"] = "rbxassetid://83654412356525",
		["FruitIcon"] = "rbxassetid://72993626816976"
	},
	["Honey Dew"] = {
		["SeedName"] = "Honey Dew",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://137989996728320",
		["FruitIcon"] = "rbxassetid://137831460406196"
	},
	["Ambercomb"] = {
		["SeedName"] = "Ambercomb",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://98844472159057",
		["FruitIcon"] = "rbxassetid://134912892010181"
	},
	["Coneflower"] = {
		["SeedName"] = "Coneflower",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://97275337878612",
		["FruitIcon"] = "rbxassetid://128079626911162"
	},
	["Birds of Paradise"] = {
		["SeedName"] = "Birds of Paradise",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://111472095525622",
		["FruitIcon"] = "rbxassetid://112405712858922"
	},
	["Honey Honey Daisy"] = {
		["SeedName"] = "Honey Honey Daisy",
		["SeedRarity"] = "Common",
		["Asset"] = "rbxassetid://83654412356525",
		["FruitIcon"] = "rbxassetid://72993626816976"
	},
	["Honey Honey Dew"] = {
		["SeedName"] = "Honey Honey Dew",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://137989996728320",
		["FruitIcon"] = "rbxassetid://137831460406196"
	},
	["Honey Ambercomb"] = {
		["SeedName"] = "Honey Ambercomb",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://98844472159057",
		["FruitIcon"] = "rbxassetid://134912892010181"
	},
	["Honey Coneflower"] = {
		["SeedName"] = "Honey Coneflower",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://97275337878612",
		["FruitIcon"] = "rbxassetid://128079626911162"
	},
	["Honey Birds of Paradise"] = {
		["SeedName"] = "Honey Birds of Paradise",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://111472095525622",
		["FruitIcon"] = "rbxassetid://112405712858922"
	},
	["Stingpetal"] = {
		["SeedName"] = "Stingpetal",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://102980183202137",
		["FruitIcon"] = "rbxassetid://133812979736761"
	},
	["Woodbine"] = {
		["SeedName"] = "Woodbine",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://100160118825709",
		["FruitIcon"] = "rbxassetid://117227500599419"
	},
	["Honey Dipper"] = {
		["SeedName"] = "Honey Dipper",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://87175597562953",
		["FruitIcon"] = "rbxassetid://117340176720813"
	},
	["Bee Bell"] = {
		["SeedName"] = "Bee Bell",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://95012022257918",
		["FruitIcon"] = "rbxassetid://77203071972876"
	},
	["Hive Petal"] = {
		["SeedName"] = "Hive Petal",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://119794879483517",
		["FruitIcon"] = "rbxassetid://75516542074057"
	},
	["Bumble Bulb"] = {
		["SeedName"] = "Bumble Bulb",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://77119004889749",
		["FruitIcon"] = "rbxassetid://97036710414425"
	},
	["Honey Carrot"] = {
		["SeedName"] = "Honey Carrot Seed",
		["SeedRarity"] = "Common",
		["Asset"] = "rbxassetid://111869302762063",
		["FruitIcon"] = "rbxassetid://111808451137805"
	},
	["Honey Strawberry"] = {
		["SeedName"] = "Honey Strawberry Seed",
		["SeedRarity"] = "Common",
		["Asset"] = "rbxassetid://137537302014962",
		["FruitIcon"] = "rbxassetid://74378273547859"
	},
	["Honey Blueberry"] = {
		["SeedName"] = "Honey Blueberry Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://135855481877645",
		["FruitIcon"] = "rbxassetid://71345798241707"
	},
	["Honey Buttercup"] = {
		["SeedName"] = "Honey Buttercup Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://137486707589762",
		["FruitIcon"] = "rbxassetid://110986762514100"
	},
	["Honey Tomato"] = {
		["SeedName"] = "Honey Tomato Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://83094104056339",
		["FruitIcon"] = "rbxassetid://137684825172236"
	},
	["Honey Corn"] = {
		["SeedName"] = "Honey Corn Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://77278803247285",
		["FruitIcon"] = "rbxassetid://83672513462287"
	},
	["Honey Daffodil"] = {
		["SeedName"] = "Honey Daffodil Seed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://133785678549975",
		["FruitIcon"] = "rbxassetid://99820436058162"
	},
	["Honey Watermelon"] = {
		["SeedName"] = "Honey Watermelon Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://124693176356567",
		["FruitIcon"] = "rbxassetid://114381314987347"
	},
	["Honey Pumpkin"] = {
		["SeedName"] = "Honey Pumpkin Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://83019768390140",
		["FruitIcon"] = "rbxassetid://88091808467980"
	},
	["Honey Apple"] = {
		["SeedName"] = "Honey Apple Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://82209441550638",
		["FruitIcon"] = "rbxassetid://74877667823372"
	},
	["Honey Bamboo"] = {
		["SeedName"] = "Honey Bamboo Seed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://95294809175303",
		["FruitIcon"] = "rbxassetid://91033803349257"
	},
	["Honey Coconut"] = {
		["SeedName"] = "Honey Coconut Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://103959110275847",
		["FruitIcon"] = "rbxassetid://135321477950169"
	},
	["Honey Cactus"] = {
		["SeedName"] = "Honey Cactus Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://72660439274136",
		["FruitIcon"] = "rbxassetid://135918568621376"
	},
	["Honey Dragon Fruit"] = {
		["SeedName"] = "Honey Dragon Fruit Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://100480428219453",
		["FruitIcon"] = "rbxassetid://134494387120918"
	},
	["Honey Mango"] = {
		["SeedName"] = "Honey Mango Seed",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://81302085731796",
		["FruitIcon"] = "rbxassetid://80632913421879"
	},
	["Honey Grape"] = {
		["SeedName"] = "Honey Grape Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://117347115145686",
		["FruitIcon"] = "rbxassetid://116026952946757"
	},
	["Honey Mushroom"] = {
		["SeedName"] = "Honey Mushroom Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://94262173627467",
		["FruitIcon"] = "rbxassetid://120910099642804"
	},
	["Honey Pepper"] = {
		["SeedName"] = "Honey Pepper Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://136603359489022",
		["FruitIcon"] = "rbxassetid://123388647334376"
	},
	["Honey Cacao"] = {
		["SeedName"] = "Honey Cacao Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://133824355805515",
		["FruitIcon"] = "rbxassetid://92101177778874"
	},
	["Honey Sunflower"] = {
		["SeedName"] = "Honey Sunflower Seed",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://84383761848571",
		["FruitIcon"] = "rbxassetid://100375791808577"
	},
	["Honey Beanstalk"] = {
		["SeedName"] = "Honey Beanstalk Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://129909329752826",
		["FruitIcon"] = "rbxassetid://110487410542265"
	},
	["Honey Ember Lily"] = {
		["SeedName"] = "Honey Ember Lily Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://84122203900051",
		["FruitIcon"] = "rbxassetid://92345442415663"
	},
	["Honey Sugar Apple"] = {
		["SeedName"] = "Honey Sugar Apple Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://131230175437481",
		["FruitIcon"] = "rbxassetid://118200191025691"
	},
	["Honey Burning Bud"] = {
		["SeedName"] = "Honey Burning Bud Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://73285874238558",
		["FruitIcon"] = "rbxassetid://129249941454691"
	},
	["Honey Giant Pinecone"] = {
		["SeedName"] = "Honey Giant Pinecone Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://87844183584476",
		["FruitIcon"] = "rbxassetid://128115943445534"
	},
	["Honey Elder Strawberry"] = {
		["SeedName"] = "Honey Elder Strawberry Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://72269939217195",
		["FruitIcon"] = "rbxassetid://95993865821011"
	},
	["Honey Romanesco"] = {
		["SeedName"] = "Honey Romanesco Seed",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://87803647903309",
		["FruitIcon"] = "rbxassetid://120370054338666"
	},
	["Honey Crimson Thorn"] = {
		["SeedName"] = "Honey Crimson Thorn",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://72363286727465",
		["FruitIcon"] = "rbxassetid://137454977415667"
	},
	["Honey Zebrazinkle"] = {
		["SeedName"] = "Honey Zebrazinkle Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://97513184104432",
		["FruitIcon"] = "rbxassetid://113473194949150"
	},
	["Honey Octobloom"] = {
		["SeedName"] = "Honey Octobloom Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://127414389320381",
		["FruitIcon"] = "rbxassetid://109480937099105"
	},
	["Honey Alien Apple"] = {
		["SeedName"] = "Honey Alien Apple Seed",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://100988543508467",
		["FruitIcon"] = "rbxassetid://123601787977521"
	},
	["Honey Pollenvine"] = {
		["SeedName"] = "Honey Pollenvine",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://93045828256158",
		["FruitIcon"] = "rbxassetid://125491414490900",
		["AbilityDescription"] = "Occasionally mutates a nearby fruit with Pollinated of random quality."
	},
	["Honey Stingpetal"] = {
		["SeedName"] = "Honey Stingpetal",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://102980183202137",
		["FruitIcon"] = "rbxassetid://133812979736761"
	},
	["Honey Woodbine"] = {
		["SeedName"] = "Honey Woodbine",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://100160118825709",
		["FruitIcon"] = "rbxassetid://117227500599419"
	},
	["Honey Honey Dipper"] = {
		["SeedName"] = "Honey Honey Dipper",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://87175597562953",
		["FruitIcon"] = "rbxassetid://117340176720813"
	},
	["Honey Bee Bell"] = {
		["SeedName"] = "Honey Bee Bell",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://95012022257918",
		["FruitIcon"] = "rbxassetid://77203071972876"
	},
	["Honey Hive Petal"] = {
		["SeedName"] = "Honey Hive Petal",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://119794879483517",
		["FruitIcon"] = "rbxassetid://75516542074057"
	},
	["Honey Bumble Bulb"] = {
		["SeedName"] = "Honey Bumble Bulb",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://77119004889749",
		["FruitIcon"] = "rbxassetid://97036710414425"
	},
	["Pollenvine"] = {
		["SeedName"] = "Pollenvine",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://93045828256158",
		["FruitIcon"] = "rbxassetid://125491414490900",
		["AbilityDescription"] = "Occasionally mutates a nearby fruit with Pollinated."
	},
	["Obby Oddvine"] = {
		["SeedName"] = "Obby Oddvine",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://137010887320544",
		["FruitIcon"] = "rbxassetid://82393144936491"
	},
	["Pollen Puffball"] = {
		["SeedName"] = "Pollen Puffball",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://103283181263137",
		["FruitIcon"] = "rbxassetid://75787412536330"
	},
	["Grape Droplet"] = {
		["SeedName"] = "Grape Droplet",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://135023244907304",
		["FruitIcon"] = "rbxassetid://129819460993046"
	},
	["Pohutukawa"] = {
		["SeedName"] = "Pohutukawa",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://104135771463855",
		["FruitIcon"] = "rbxassetid://129883548394941"
	},
	["Honey Hollow"] = {
		["SeedName"] = "Honey Hollow",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://91475261135604",
		["FruitIcon"] = "rbxassetid://106000140908439"
	},
	["Honey Honey Hollow"] = {
		["SeedName"] = "Honey Honey Hollow",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://91475261135604",
		["FruitIcon"] = "rbxassetid://106000140908439"
	},
	["Starbloom Daisy"] = {
		["SeedName"] = "Starbloom Daisy",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://130348367696569",
		["FruitIcon"] = "rbxassetid://119321602987254"
	},
	["Cocoa Pod"] = {
		["SeedName"] = "Cocoa Pod",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://91450091238962",
		["FruitIcon"] = "rbxassetid://99576213755680"
	},
	["Astrobush"] = {
		["SeedName"] = "Astrobush",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://101000663563495",
		["FruitIcon"] = "rbxassetid://102470738848486"
	},
	["Lumi Shroom"] = {
		["SeedName"] = "Lumi Shroom",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://90591466919862",
		["FruitIcon"] = "rbxassetid://129236398990859"
	},
	["Sweetheart Flower"] = {
		["SeedName"] = "Sweetheart Flower",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://81508484567741",
		["FruitIcon"] = "rbxassetid://102913122483408"
	},
	["Bendbark"] = {
		["SeedName"] = "Bendbark",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://125660758591712",
		["FruitIcon"] = "rbxassetid://124772594989131"
	},
	["Pinkfruit Palm"] = {
		["SeedName"] = "Pinkfruit Palm",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://85966961442427",
		["FruitIcon"] = "rbxassetid://122787230931915"
	},
	["Stinger Reed"] = {
		["SeedName"] = "Stinger Reed",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://119027999348331",
		["FruitIcon"] = "rbxassetid://128962143533420"
	},
	["Spiketail"] = {
		["SeedName"] = "Spiketail",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://97355032916175",
		["FruitIcon"] = "rbxassetid://117368851180724"
	},
	["Royal Rose"] = {
		["SeedName"] = "Royal Rose",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://72605829183592",
		["FruitIcon"] = "rbxassetid://70441077009595"
	},
	["Hexpetal"] = {
		["SeedName"] = "Hexpetal",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://129296566970274",
		["FruitIcon"] = "rbxassetid://86691355651258"
	},
	["Suncrest Orchid"] = {
		["SeedName"] = "Suncrest Orchid",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://135183016626513",
		["FruitIcon"] = "rbxassetid://125918751163113",
		["Description"] = "A Divine orchid that crowns itself in sunlight at dawn. One of the rarest blooms you can grow from the Bizzy Bee event."
	},
	["Swivel Stinger"] = {
		["SeedName"] = "Swivel Stinger",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://121267098825072",
		["FruitIcon"] = "rbxassetid://102743226840843",
		["Description"] = "With a marvellous yet threatening appeal, this plant has Transcended beyond the others. A dangerously beautiful plant obtained from the Bizzy Bee event."
	},
	["Haskap Berry"] = {
		["SeedName"] = "Haskap Berry",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Bee Lantern"] = {
		["SeedName"] = "Bee Lantern",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Honey Orange Tulip"] = {
		["SeedName"] = "Honey Orange Tulip Seed",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://137190290771460",
		["FruitIcon"] = "rbxassetid://82303880837226"
	},
	["Amber Flower"] = {
		["SeedName"] = "Amber Flower",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Hollyhock"] = {
		["SeedName"] = "Hollyhock",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Glacial Petal"] = {
		["SeedName"] = "Glacial Petal",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Snakeskin Tulip"] = {
		["SeedName"] = "Snakeskin Tulip",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Royal Jelly Cup"] = {
		["SeedName"] = "Royal Jelly Cup",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://136255886021191",
		["FruitIcon"] = "rbxassetid://77565667426338"
	},
	["Queen of the Forest"] = {
		["SeedName"] = "Queen of the Forest",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Monarch Jellpod"] = {
		["SeedName"] = "Monarch Jellpod",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Firepit Flower"] = {
		["SeedName"] = "Firepit Flower",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://98407193955317",
		["FruitIcon"] = "rbxassetid://128190104035081"
	},
	["Hearth Reed"] = {
		["SeedName"] = "Hearth Reed",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://82263365290444",
		["FruitIcon"] = "rbxassetid://92208880074777",
		["Description"] = "A Legendary plant that provides a warm and cozy feeling."
	},
	["Firefly Spiral"] = {
		["SeedName"] = "Firefly Spiral",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://72726362525516",
		["FruitIcon"] = "rbxassetid://136975606216476",
		["AbilityDescription"] = "Occasionally mutates nearby fruits with 1 of 5 fire-based mutations!"
	},
	["Drizzle Cane"] = {
		["SeedName"] = "Drizzle Cane",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Red Hornet"] = {
		["SeedName"] = "Red Hornet",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://",
		["FruitIcon"] = "rbxassetid://"
	},
	["Bear Claw Flower"] = {
		["SeedName"] = "Bear Claw Flower",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://77845130423714",
		["FruitIcon"] = "rbxassetid://116141979015603"
	},
	["Venus Beartrap"] = {
		["SeedName"] = "Venus Beartrap",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://94029613518943",
		["FruitIcon"] = "rbxassetid://114088335058699"
	},
	["Flame Berry"] = {
		["SeedName"] = "Flame Berry",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://138372660363994",
		["FruitIcon"] = "rbxassetid://129807880958937"
	},
	["Smore Suckle"] = {
		["SeedName"] = "Smore Suckle",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://78340110144836",
		["FruitIcon"] = "rbxassetid://88189714708841"
	},
	["Campfire Clover"] = {
		["SeedName"] = "Campfire Clover",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://109135491461920",
		["FruitIcon"] = "rbxassetid://112324752160872"
	},
	["Mallow Melt"] = {
		["SeedName"] = "Mallow Melt",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://109277021862520",
		["FruitIcon"] = "rbxassetid://134159380989091"
	},
	["Smoke Stalk"] = {
		["SeedName"] = "Smoke Stalk",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://134709437980433",
		["FruitIcon"] = "rbxassetid://123416561298223"
	},
	["Shadow Spine"] = {
		["SeedName"] = "Shadow Spine",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://108341525765769",
		["FruitIcon"] = "rbxassetid://98738739292894"
	},
	["Jungle Kiwano"] = {
		["SeedName"] = "Jungle Kiwano",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://89033585628727",
		["FruitIcon"] = "rbxassetid://127424365538532"
	},
	["Flamebud"] = {
		["SeedName"] = "Flamebud",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://93335053581150",
		["FruitIcon"] = "rbxassetid://86872055848341"
	},
	["Vio Puff"] = {
		["SeedName"] = "Vio Puff",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://90404043905625",
		["FruitIcon"] = "rbxassetid://124510721353457"
	},
	["Storm Bulb"] = {
		["SeedName"] = "Storm Bulb",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://117092281004694",
		["FruitIcon"] = "rbxassetid://99500389374423"
	},
	["Geode Root"] = {
		["SeedName"] = "Geode Root",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://73470131091400",
		["FruitIcon"] = "rbxassetid://81350229427183"
	},
	["Chroma Orb"] = {
		["SeedName"] = "Chroma Orb",
		["SeedRarity"] = "Mythical",
		["Asset"] = "rbxassetid://125800786518523",
		["FruitIcon"] = "rbxassetid://125136735747348"
	},
	["Polypea Sprout"] = {
		["SeedName"] = "Polypea Sprout",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://115167177064673",
		["FruitIcon"] = "rbxassetid://133434061057772"
	},
	["Volt Lily"] = {
		["SeedName"] = "Volt Lily",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://94421098731139",
		["FruitIcon"] = "rbxassetid://98784455581752"
	},
	["Queen Fruit"] = {
		["SeedName"] = "Queen Fruit",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://83761971213855",
		["FruitIcon"] = "rbxassetid://133257534282538"
	},
	["Fernberry"] = {
		["SeedName"] = "Fernberry",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://0",
		["FruitIcon"] = "rbxassetid://0"
	},
	["Freedom Flare"] = {
		["SeedName"] = "Freedom Flare",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://122170178959379",
		["FruitIcon"] = "rbxassetid://80331531318162"
	},
	["Tiki Totem"] = {
		["SeedName"] = "Tiki Totem",
		["SeedRarity"] = "Transcendent",
		["Asset"] = "rbxassetid://130170864153199",
		["FruitIcon"] = "rbxassetid://79011980696331"
	},
	["Castle Crocus"] = {
		["SeedName"] = "Castle Crocus",
		["SeedRarity"] = "Uncommon",
		["Asset"] = "rbxassetid://125921112694812",
		["FruitIcon"] = "rbxassetid://83469213178175"
	},
	["Sun Bloom"] = {
		["SeedName"] = "Sun Bloom",
		["SeedRarity"] = "Rare",
		["Asset"] = "rbxassetid://119760375611176",
		["FruitIcon"] = "rbxassetid://105547455207574"
	},
	["Popsicle Melt"] = {
		["SeedName"] = "Popsicle Melt",
		["SeedRarity"] = "Legendary",
		["Asset"] = "rbxassetid://81186025450287",
		["FruitIcon"] = "rbxassetid://119135350783595"
	},
	["Beach Ball Palm"] = {
		["SeedName"] = "Beach Ball Palm",
		["SeedRarity"] = "Divine",
		["Asset"] = "rbxassetid://140039703459763",
		["FruitIcon"] = "rbxassetid://90428995071107"
	},
	["Lagoon Lily"] = {
		["SeedName"] = "Lagoon Lily",
		["SeedRarity"] = "Prismatic",
		["Asset"] = "rbxassetid://114458223552923",
		["FruitIcon"] = "rbxassetid://92439636708942"
	}
}
local v1 = {
	["Berry"] = {
		"Blueberry",
		"Cranberry",
		"Grape",
		"Raspberry",
		"Strawberry",
		"Celestiberry",
		"White Mulberry",
		"Lingonberry",
		"Elder Strawberry",
		"Willowberry",
		"Sunbulb",
		"Pyracantha",
		"Blue Raspberry",
		"Fall Berry",
		"Speargrass",
		"Mandrone Berry",
		"Evo Blueberry I",
		"Evo Blueberry II",
		"Evo Blueberry III",
		"Evo Blueberry IV",
		"Persimmon",
		"Fissure Berry",
		"Banesberry",
		"Viburnum Berry",
		"Pomegranate",
		"Asteris",
		"Gem Fruit",
		"Holly Berry",
		"Gift Berry",
		"Gumdrop",
		"Christmas Cracker",
		"Crimson Cranberry",
		"Hexberry",
		"Chocolate Berry",
		"Jelly Bean Sprout",
		"Bunny Berry",
		"Pollenvine",
		"Grape Droplet",
		"Astrobush",
		"Glacial Petal",
		"Royal Jelly Cup",
		"Hearth Reed",
		"Flame Berry",
		"Vio Puff"
	},
	["Root"] = {
		"Carrot",
		"Mutant Carrot",
		"Chocolate Carrot",
		"Wild Carrot",
		"Taro Flower",
		"Potato",
		"Mandrake",
		"Rhubarb",
		"Onion",
		"Tall Asparagus",
		"Horsetail",
		"Spring Onion",
		"Aurora Vine",
		"Radish",
		"Turnip",
		"Mangrove",
		"Auburn Pine",
		"Evo Beetroot I",
		"Evo Beetroot II",
		"Evo Beetroot III",
		"Evo Beetroot IV",
		"Ghoul Root",
		"Mummy\'s Hand",
		"Devilroot",
		"Trinity Fruit",
		"Four Leaf Clover",
		"Lumin Bloom",
		"Asteris",
		"Octobloom",
		"Reindeer Root",
		"Colorpop Crop",
		"Kernel Curl",
		"Candy Carrot",
		"Egg Shroom",
		"Marshmallow Root",
		"Honey Hollow",
		"Bumble Bulb",
		"Obby Oddvine",
		"Firefly Spiral",
		"Bear Claw Flower",
		"Mallow Melt",
		"Shadow Spine",
		"Smoke Stalk",
		"Geode Root",
		"Freedom Flare"
	},
	["Candy"] = {
		"Blue Lollipop",
		"Candy Blossom",
		"Candy Blossom 2026",
		"Elder Candy Blossom",
		"Candy Sunflower",
		"Chocolate Carrot",
		"Easter Egg",
		"Red Lollipop",
		"Sugarglaze",
		"Maple Resin",
		"Chicken Feed",
		"Candy Cornflower",
		"Gem Fruit",
		"Peppermint Vine",
		"Gingerbread Blossom",
		"Cookie Stack",
		"Peppermint Pop",
		"Gumdrop",
		"Christmas Cracker",
		"Candy Cane",
		"Sparkle Slice",
		"Confetti Tula",
		"Candlite",
		"Kernel Curl",
		"Candy Carrot",
		"Gumball",
		"Liquorice",
		"Gummy Cactus",
		"Blue Candypop",
		"Egg Melon",
		"Waddling Willow",
		"Jelly Bean Sprout",
		"Egg Shroom",
		"Marshmallow Root",
		"Bunny Berry",
		"Sugar Snapdragon",
		"Cocoa Pod",
		"Smore Suckle",
		"Mallow Melt",
		"Popsicle Melt"
	},
	["Flower"] = {
		"Candy Blossom",
		"Candy Blossom 2026",
		"Elder Candy Blossom",
		"Candy Sunflower",
		"Cherry Blossom",
		"Crocus",
		"Daffodil",
		"Lotus",
		"Orange Tulip",
		"Buttercup",
		"Big Buttercup",
		"Bigger Buttercup",
		"Biggest Buttercup",
		"Beast Buttercup",
		"Shadow Buttercup",
		"Big Shadow Buttercup",
		"Bigger Shadow Buttercup",
		"Biggest Shadow Buttercup",
		"Beast Shadow Buttercup",
		"Pink Tulip",
		"Nightshade",
		"Moonflower",
		"Moon Blossom",
		"Rose",
		"Foxglove",
		"Lilac",
		"Pink Lily",
		"Purple Dahlia",
		"Sunflower",
		"Legacy Sunflower",
		"Lavender",
		"Suncoil",
		"Honeysuckle",
		"Manuka Flower",
		"Ember Lily",
		"Noble Flower",
		"Bee Balm",
		"Succulent",
		"Parasol Flower",
		"Rosy Delight",
		"Lily of the Valley",
		"Burning Bud",
		"Rafflesia",
		"Stonebite",
		"Liberty Lily",
		"Firework Flower",
		"Confetti Tula",
		"Grand Volcania",
		"Serenity",
		"Monoblooma",
		"Hinomai",
		"Taro Flower",
		"Zenflare",
		"Soft Sunshine",
		"Dezen",
		"Artichoke",
		"Veinpetal",
		"Cyclamen",
		"Flare Daisy",
		"Sakura Bush",
		"Dandelion",
		"Peace Lily",
		"Delphinium",
		"Bone Blossom",
		"Tranquil Bloom",
		"Paradise Petal",
		"Crown of Thorns",
		"Calla Lily",
		"Cyclamen",
		"Briar Rose",
		"Pink Rose",
		"Spirit Flower",
		"Broccoli",
		"Pyracantha",
		"Horned Melon",
		"Urchin Plant",
		"Untold Bell",
		"Pixie Faern",
		"Kniphofia",
		"Torchflare",
		"Corpse Flower",
		"Black Bat Flower",
		"Sundew",
		"Fissure Berry",
		"Candy Cornflower",
		"Wisp Flower",
		"Horned Redrose",
		"Monster Flower",
		"Protea",
		"Horned Redrose",
		"Banana Orchid",
		"Thornspire",
		"Daisy",
		"Peacock Tail",
		"Lumin Bloom",
		"Yarrow",
		"Sunflower",
		"Legacy Sunflower",
		"Zucchini",
		"Pomegranate",
		"Wild Pineapple",
		"Asteris",
		"Octobloom",
		"Pinkside Dandelion",
		"Sherrybloom",
		"Gingerbread Blossom",
		"Poinsettia",
		"Cryo Rose",
		"Frosty Bite",
		"Colorpop Crop",
		"Blooming Cactus",
		"Bonanza Bloom",
		"Drowned Flower",
		"Saskia",
		"Waddling Willow",
		"Bonnet Bloom",
		"Basket Bouquet",
		"Sugar Snapdragon",
		"Cocoa Pod",
		"Woodbine",
		"Bee Bell",
		"Coneflower",
		"Honey Daisy",
		"Ambercomb",
		"Hive Petal",
		"Birds of Paradise",
		"Bumble Bulb",
		"Stingpetal",
		"Bee Bell",
		"Snakeskin Tulip",
		"Queen of the Forest",
		"Pohutukawa",
		"Royal Rose",
		"Starbloom Daisy",
		"Bendbark",
		"Sweetheart Flower",
		"Hexpetal",
		"Sun Bloom",
		"Suncrest Orchid",
		"Firepit Flower",
		"Firefly Spiral",
		"Bear Claw Flower",
		"Smore Suckle",
		"Campfire Clover",
		"Mallow Melt",
		"Flamebud",
		"Vio Puff",
		"Volt Lily",
		"Queen Fruit",
		"Freedom Flare",
		"Castle Crocus",
		"Lagoon Lily"
	},
	["Fruit"] = {
		"Apple",
		"Avocado",
		"Banana",
		"Blueberry",
		"Coconut",
		"Cranberry",
		"Dragon Fruit",
		"Durian",
		"Grape",
		"Lemon",
		"Lime",
		"Mango",
		"Papaya",
		"Passionfruit",
		"Peach",
		"Pear",
		"Pineapple",
		"Raspberry",
		"Strawberry",
		"Watermelon",
		"Starfruit",
		"Blood Banana",
		"Moon Melon",
		"Celestiberry",
		"Moon Mango",
		"Nectarine",
		"Hive Fruit",
		"Green Apple",
		"Sugar Apple",
		"Traveler\'s Fruit",
		"Loquat",
		"Kiwi",
		"Glass Kiwi",
		"White Mulberry",
		"Lingonberry",
		"Maple Apple",
		"Spiked Mango",
		"Crown Melon",
		"Grand Tomato",
		"Pricklefruit",
		"Mangosteen",
		"Canary Melon",
		"Tomato",
		"Cantaloupe",
		"Pumpkin",
		"Eggplant",
		"Feijoa",
		"Prickly Pear",
		"Guanabana",
		"Bitter Melon",
		"Corn",
		"Violet Corn",
		"Elder Strawberry",
		"Willowberry",
		"Carrot",
		"Cocomango",
		"Pixie Faern",
		"Blue Raspberry",
		"Ackee",
		"Pixie Faern",
		"Carnival Pumpkin",
		"Meyer Lemon",
		"Golden Peach",
		"Mangrove",
		"Fall Berry",
		"Fruitball",
		"Mandrone Berry",
		"Evo Pumpkin I",
		"Evo Pumpkin II",
		"Evo Pumpkin III",
		"Evo Pumpkin IV",
		"Evo Apple I",
		"Evo Apple II",
		"Evo Apple III",
		"Evo Apple IV",
		"Evo Blueberry I",
		"Evo Blueberry II",
		"Evo Blueberry III",
		"Evo Blueberry IV",
		"Cherry",
		"Hazelnut",
		"Pecan",
		"Chicken Feed",
		"Poison Apple",
		"Alien Apple",
		"Jack O Lantern",
		"Blood Orange",
		"Zombie Fruit",
		"Baobab",
		"Trinity Fruit",
		"Faestar",
		"Amberfruit Shrub",
		"Java Banana",
		"Olive",
		"Zucchini",
		"Wild Pineapple",
		"Pomegranate",
		"Asteris",
		"Gem Fruit",
		"Mahogany",
		"Coinfruit",
		"Holly Berry",
		"Cryoshard",
		"Sparkle Slice",
		"Hexberry",
		"Plumwillow",
		"Yellow Core",
		"Boreal Orange",
		"Chocolate Coconut",
		"Mini Pumpkin",
		"Egg Melon",
		"Honey Dew",
		"Grape Droplet",
		"Honey Hollow",
		"Flame Berry",
		"Jungle Kiwano",
		"Queen Fruit",
		"Tiki Totem"
	},
	["Leafy"] = {
		"Apple",
		"Blueberry",
		"Cranberry",
		"Eggplant",
		"Grape",
		"Mango",
		"Peach",
		"Pineapple",
		"Pumpkin",
		"Raspberry",
		"Strawberry",
		"Tomato",
		"Watermelon",
		"Cantaloupe",
		"Cacao",
		"Beanstalk",
		"Coolcool Beanbeanstalk",
		"Mint",
		"Moonflower",
		"Starfruit",
		"Moonglow",
		"Moon Blossom",
		"Blood Banana",
		"Celestiberry",
		"Moon Mango",
		"Rose",
		"Foxglove",
		"Lilac",
		"Pink Lily",
		"Purple Dahlia",
		"Sunflower",
		"Legacy Sunflower",
		"Nectarine",
		"Hive Fruit",
		"Lumira",
		"Honeysuckle",
		"Noble Flower",
		"Bee Balm",
		"Green Apple",
		"Sugar Apple",
		"Parasol Flower",
		"Elephant Ears",
		"Black Magic Ears",
		"Traveler\'s Fruit",
		"Rosy Delight",
		"Cauliflower",
		"Aloe Vera",
		"Lily of the Valley",
		"Pitcher Plant",
		"Rafflesia",
		"Firefly Fern",
		"Giant Pinecone",
		"Serenity",
		"Soft Sunshine",
		"Dragon Sapling",
		"Maple Apple",
		"Spiked Mango",
		"Sakura Bush",
		"Frost Bush",
		"Grand Tomato",
		"Artichoke",
		"Twisted Tangle",
		"Log Pumpkin",
		"Mandrake",
		"Cyclamen",
		"Mangosteen",
		"Princess Thorn",
		"Romanesco",
		"Purple Cabbage",
		"King Cabbage",
		"Spirit Lantern",
		"Glowpod",
		"Shimmersprout",
		"Willowberry",
		"Brussels Sprout",
		"Cocomango",
		"Urchin Plant",
		"Fennel",
		"Pixie Faern",
		"Emerald Bud",
		"Aetherfruit",
		"Parsley",
		"Maple Resin",
		"Naval Wort",
		"Fall Berry",
		"Speargrass",
		"Torchflare",
		"Auburn Pine",
		"Firewell",
		"Frostspike",
		"Evo Pumpkin I",
		"Evo Pumpkin II",
		"Evo Pumpkin III",
		"Evo Pumpkin IV",
		"Evo Apple I",
		"Evo Apple II",
		"Evo Apple III",
		"Evo Apple IV",
		"Evo Blueberry I",
		"Evo Blueberry II",
		"Evo Blueberry III",
		"Evo Blueberry IV",
		"Persimmon",
		"Ferntail",
		"Great Pumpkin",
		"Jack O Lantern",
		"Poison Apple",
		"Alien Apple",
		"Candy Cornflower",
		"Wereplant",
		"Sugarcane",
		"Monster Flower",
		"Protea",
		"Ghost Pepper",
		"Trinity Fruit",
		"Amberfruit Shrub",
		"Bamboo Tree",
		"Daisy",
		"Java Banana",
		"Peacock Tail",
		"Olive",
		"Sunflower",
		"Legacy Sunflower",
		"Luna Stem",
		"Hollow Bamboo",
		"Zucchini",
		"Iciclesco",
		"Wild Pineapple",
		"Pomegranate",
		"Asteris",
		"Coilvine",
		"Coinfruit",
		"Monster Plum",
		"Pinkside Dandelion",
		"Archling",
		"Cold Snap Suckle",
		"Rosemary",
		"Wintercreep",
		"Holly Berry",
		"Gift Berry",
		"Cryo Rose",
		"Bush Flake",
		"Pollen Cone",
		"Frosty Bite",
		"Crimson Cranberry",
		"Reindeer Root",
		"Christmas Tree",
		"Firework Fern",
		"Jungle Queen Bulb",
		"Shimmersprout",
		"Blooming Cactus",
		"Madcrown Vine",
		"Bonanza Bloom",
		"Amazon Feather Fern",
		"Jungle Cherry",
		"Saskia",
		"Waddling Willow",
		"Frost Fern",
		"Bonnet Bloom",
		"Marshmallow Root",
		"Woodbine",
		"Bee Bell",
		"Coneflower",
		"Honey Hollow",
		"Stingpetal",
		"Woodbine",
		"Honey Dipper",
		"Bee Bell",
		"Queen of the Forest",
		"Monarch Jellpod",
		"Pollen Puffball",
		"Grape Droplet",
		"Pohutukawa",
		"Royal Rose",
		"Pinkfruit Palm",
		"Spiketail",
		"Hexpetal",
		"Sun Bloom",
		"Suncrest Orchid",
		"Swivel Stinger",
		"Firepit Flower",
		"Hearth Reed",
		"Firefly Spiral",
		"Venus Beartrap",
		"Campfire Clover",
		"Mallow Melt",
		"Jungle Kiwano",
		"Flamebud",
		"Vio Puff",
		"Storm Bulb",
		"Geode Root",
		"Chroma Orb",
		"Polypea Sprout",
		"Volt Lily",
		"Queen Fruit",
		"Freedom Flare",
		"Tiki Totem",
		"Castle Crocus",
		"Popsicle Melt",
		"Beach Ball Palm",
		"Lagoon Lily"
	},
	["Sour"] = {
		"Cranberry",
		"Lemon",
		"Lime",
		"Passionfruit",
		"Starfruit",
		"Mangosteen",
		"Flare Melon",
		"Mangosteen",
		"Kiwi",
		"Glass Kiwi",
		"Sunbulb",
		"Cocomango",
		"Horned Melon",
		"Meyer Lemon",
		"Golden Peach",
		"Speargrass",
		"Fissure Berry",
		"Poison Apple",
		"Alien Apple",
		"Blood Orange",
		"Severed Spine",
		"Buddhas Hand",
		"Olive",
		"Wild Pineapple",
		"Pomegranate",
		"Asteris",
		"Cryoshard",
		"Crimson Cranberry",
		"Hexberry",
		"Sour Lemon",
		"Jungle Cherry",
		"Pollenvine",
		"Pinkfruit Palm",
		"Shadow Spine",
		"Jungle Kiwano",
		"Tiki Totem"
	},
	["Sweet"] = {
		"Banana",
		"Blue Lollipop",
		"Blueberry",
		"Candy Blossom",
		"Candy Blossom 2026",
		"Elder Candy Blossom",
		"Candy Sunflower",
		"Chocolate Carrot",
		"Easter Egg",
		"Grape",
		"Mango",
		"Peach",
		"Pear",
		"Pineapple",
		"Raspberry",
		"Red Lollipop",
		"Strawberry",
		"Watermelon",
		"Starfruit",
		"Nectar Thorn",
		"Sugar Apple",
		"Moon Melon",
		"Spiked Mango",
		"Sugarglaze",
		"Crown Melon",
		"Mangosteen",
		"Canary Melon",
		"Romanesco",
		"Cocomango",
		"Pixie Faern",
		"Blue Raspberry",
		"Untold Bell",
		"Carnival Pumpkin",
		"Golden Peach",
		"Fall Berry",
		"Evo Pumpkin I",
		"Evo Pumpkin II",
		"Evo Pumpkin III",
		"Evo Pumpkin IV",
		"Evo Apple I",
		"Evo Apple II",
		"Evo Apple III",
		"Evo Apple IV",
		"Evo Blueberry I",
		"Evo Blueberry II",
		"Evo Blueberry III",
		"Evo Blueberry IV",
		"Cherry",
		"Persimmon",
		"Chicken Feed",
		"Poison Apple",
		"Alien Apple",
		"Candy Cornflower",
		"Sugarcane",
		"Buddhas Hand",
		"Trinity Fruit",
		"Faestar",
		"Madras Thorn",
		"Olive",
		"Zucchini",
		"Pomegranate",
		"Asteris",
		"Coinfruit",
		"Peppermint Vine",
		"Gingerbread Blossom",
		"Cookie Stack",
		"Frosty Bite",
		"Crimson Cranberry",
		"Peppermint Pop",
		"Gumdrop",
		"Christmas Cracker",
		"Candy Cane",
		"Sparkle Slice",
		"Confetti Tula",
		"Candlite",
		"Plumwillow",
		"Sugar Melon",
		"DJ Delight",
		"Jungle Cherry",
		"Egg Melon",
		"Waddling Willow",
		"Jelly Bean Sprout",
		"Egg Shroom",
		"Marshmallow Root",
		"Bunny Berry",
		"Sugar Snapdragon",
		"Cocoa Pod",
		"Bee Bell",
		"Honey Hollow",
		"Honey Dew",
		"Honey Dipper",
		"Bee Bell",
		"Monarch Jellpod",
		"Grape Droplet",
		"Bendbark",
		"Sun Bloom",
		"Smore Suckle",
		"Mallow Melt",
		"Jungle Kiwano",
		"Vio Puff",
		"Chroma Orb",
		"Volt Lily",
		"Queen Fruit",
		"Tiki Totem",
		"Popsicle Melt"
	},
	["Vegetable"] = {
		"Carrot",
		"Wild Carrot",
		"Chocolate Carrot",
		"Corn",
		"Violet Corn",
		"Eggplant",
		"Pepper",
		"Pumpkin",
		"Purple Cabbage",
		"Tomato",
		"Beanstalk",
		"Coolcool Beanbeanstalk",
		"Mint",
		"Dragon Pepper",
		"Cauliflower",
		"Bell Pepper",
		"Taro Flower",
		"Artichoke",
		"Onion",
		"Jalapeno",
		"Tall Asparagus",
		"Grand Tomato",
		"Log Pumpkin",
		"Badlands Pepper",
		"Rhubarb",
		"King Cabbage",
		"Bitter Melon",
		"Mandrake",
		"Mutant Carrot",
		"Romanesco",
		"Snaparino Beanarini",
		"Untold Bell",
		"Brussels Sprout",
		"Potato",
		"Broccoli",
		"Fennel",
		"Emerald Bud",
		"Radish",
		"Turnip",
		"Parsley",
		"Carnival Pumpkin",
		"Evo Beetroot I",
		"Evo Beetroot II",
		"Evo Beetroot III",
		"Evo Beetroot IV",
		"Evo Pumpkin I",
		"Evo Pumpkin II",
		"Evo Pumpkin III",
		"Evo Pumpkin IV",
		"Pecan",
		"Great Pumpkin",
		"Jack O Lantern",
		"Ghost Pepper",
		"Severed Spine",
		"Zucchini",
		"Iciclesco",
		"Asteris",
		"Coilvine",
		"Sherrybloom",
		"Frost Pepper",
		"Magma Pepper",
		"Mini Pumpkin",
		"Jelly Bean Sprout",
		"Bee Bell",
		"Pollenvine",
		"Smore Suckle",
		"Campfire Clover",
		"Shadow Spine",
		"Polypea Sprout"
	},
	["Woody"] = {
		"Apple",
		"Sugar Apple",
		"Avocado",
		"Cacao",
		"Coconut",
		"Durian",
		"Mango",
		"Papaya",
		"Peach",
		"Pear",
		"Moon Blossom",
		"Moon Mango",
		"Nectarine",
		"Hive Fruit",
		"Cocovine",
		"Traveler\'s Fruit",
		"Kiwi",
		"Glass Kiwi",
		"Feijoa",
		"Giant Pinecone",
		"Dragon Sapling",
		"Maple Apple",
		"Spiked Mango",
		"Sakura Bush",
		"Rhubarb",
		"Duskpuff",
		"Mangosteen",
		"Gleamroot",
		"Amberheart",
		"Bamboo",
		"Lucky Bamboo",
		"Bendboo",
		"Boneboo",
		"Glowpod",
		"Willowberry",
		"Cocomango",
		"Aurora Vine",
		"Aetherfruit",
		"Maple Resin",
		"Mangrove",
		"Fall Berry",
		"Speargrass",
		"Auburn Pine",
		"Firewell",
		"Frostspike",
		"Naval Wort",
		"Evo Apple I",
		"Evo Apple II",
		"Evo Apple III",
		"Evo Apple IV",
		"Cherry",
		"Acorn",
		"Hazelnut",
		"Pecan",
		"Poison Apple",
		"Alien Apple",
		"Ghost Bush",
		"Weeping Branch",
		"Severed Spine",
		"Baobab",
		"Trinity Fruit",
		"Amberfruit Shrub",
		"Bamboo Tree",
		"Castor Bean",
		"Hollow Bamboo",
		"Walnut",
		"Asteris",
		"Mahogany",
		"Rosemary",
		"Wintercreep",
		"Antlerbloom",
		"Gift Berry",
		"Bush Flake",
		"Pollen Cone",
		"Frosty Bite",
		"Crimson Cranberry",
		"Christmas Cracker",
		"Reindeer Root",
		"Christmas Tree",
		"Plumwillow",
		"Madcrown Vine",
		"Bonanza Bloom",
		"Chocolate Coconut",
		"Purple Treeshroom",
		"Jungle Cherry",
		"Waddling Willow",
		"Marshmallow Root",
		"Basket Bouquet",
		"Woodbine",
		"Honey Hollow",
		"Woodbine",
		"Honey Dipper",
		"Pohutukawa",
		"Bendbark",
		"Smore Suckle",
		"Campfire Clover",
		"Mallow Melt",
		"Shadow Spine",
		"Jungle Kiwano",
		"Flamebud",
		"Geode Root",
		"Queen Fruit",
		"Freedom Flare",
		"Beach Ball Palm"
	},
	["Prickly"] = {
		"Cactus",
		"Dragon Fruit",
		"Durian",
		"Pineapple",
		"Venus Fly Trap",
		"Celestiberry",
		"Nectar Thorn",
		"Prickly Pear",
		"Aloe Vera",
		"Horned Dinoshroom",
		"Spiked Mango",
		"Twisted Tangle",
		"Pricklefruit",
		"Princess Thorn",
		"Crown of Thorns",
		"Glowthorn",
		"Pyracantha",
		"Horned Melon",
		"Speargrass",
		"Firewell",
		"Rose",
		"Frostspike",
		"Crimson Thorn",
		"Multitrap",
		"Poison Apple",
		"Alien Apple",
		"Horned Redrose",
		"Devilroot",
		"Severed Spine",
		"Horned Redrose",
		"Thornspire",
		"Trinity Fruit",
		"Cyberflare",
		"Wild Pineapple",
		"Asteris",
		"Firework Fern",
		"Blooming Cactus",
		"Bonanza Bloom",
		"Gummy Cactus",
		"Frost Fern",
		"Sugar Snapdragon",
		"Pollenvine",
		"Stingpetal",
		"Royal Rose",
		"Bendbark",
		"Stinger Reed",
		"Spiketail",
		"Swivel Stinger",
		"Firefly Spiral",
		"Bear Claw Flower",
		"Venus Beartrap",
		"Shadow Spine",
		"Jungle Kiwano",
		"Freedom Flare"
	},
	["Toxic"] = {
		"Foxglove",
		"Nightshade",
		"Rafflesia",
		"Pitcher Plant",
		"Horned Dinoshroom",
		"Sinisterdrip",
		"Cursed Fruit",
		"Amber Spine",
		"Glowthorn",
		"Ackee",
		"Torchflare",
		"Firewell",
		"Corpse Flower",
		"Poison Apple",
		"Alien Apple",
		"Witch Cap",
		"Zombie Fruit",
		"Mummy\'s Hand",
		"Devilroot",
		"Horned Redrose",
		"Viburnum Berry",
		"Wyrmvine",
		"Castor Bean",
		"Lumin Bloom",
		"Asteris",
		"Icestalite",
		"Obby Oddvine",
		"Stingpetal",
		"Astrobush",
		"Lumi Shroom",
		"Venus Beartrap",
		"Shadow Spine",
		"Smoke Stalk",
		"Freedom Flare"
	},
	["Fungus"] = {
		"Mega Mushroom",
		"Mushroom",
		"Glowshroom",
		"Nectarshade",
		"Horned Dinoshroom",
		"Sinisterdrip",
		"Duskpuff",
		"Autumn Shroom",
		"Evo Mushroom I",
		"Evo Mushroom II",
		"Evo Mushroom III",
		"Evo Mushroom IV",
		"Bloodred Mushroom",
		"Witch Cap",
		"Frosty Bite",
		"Asteris",
		"Shimmersprout",
		"Purple Treeshroom",
		"Egg Shroom",
		"Pollen Puffball",
		"Lumi Shroom",
		"Smoke Stalk"
	},
	["Night"] = {
		"Blood Banana",
		"Moon Melon",
		"Nightshade",
		"Glowshroom",
		"Mint",
		"Moonflower",
		"Starfruit",
		"Moonglow",
		"Moon Blossom",
		"Moon Mango",
		"Celestiberry",
		"Aura Flora",
		"Gleamroot",
		"Glowpod",
		"Glowthorn",
		"Lightshoot",
		"Black Bat Flower",
		"Banesberry",
		"Ghost Bush",
		"Wereplant",
		"Wyrmvine",
		"Trinity Fruit",
		"Faestar",
		"Lumin Bloom",
		"Luna Stem",
		"Asteris",
		"Firework Fern",
		"Shimmersprout",
		"Hexberry",
		"Madcrown Vine",
		"Astrobush",
		"Starbloom Daisy",
		"Lumi Shroom",
		"Hexpetal",
		"Firefly Spiral",
		"Mallow Melt",
		"Smoke Stalk",
		"Volt Lily",
		"Storm Bulb",
		"Chroma Orb",
		"Castle Crocus"
	},
	["Spicy"] = {
		"Cursed Fruit",
		"Ember Lily",
		"Pepper",
		"Dragon Pepper",
		"Cacao",
		"Horned Dinoshroom",
		"Grand Volcania",
		"Jalapeno",
		"Badlands Pepper",
		"Taco Fern",
		"Briar Rose",
		"Pink Rose",
		"Radish",
		"Torchflare",
		"Inferno Quince",
		"Poison Apple",
		"Ghost Pepper",
		"Devilroot",
		"Ghost Pepper",
		"Luna Stem",
		"Asteris",
		"Peppermint Vine",
		"Gingerbread Blossom",
		"Heart Blossom",
		"Firework Fern",
		"Frost Fern",
		"Frost Pepper",
		"Magma Pepper",
		"Bee Bell",
		"Stingpetal",
		"Swivel Stinger",
		"Firepit Flower",
		"Firefly Spiral",
		"Campfire Clover",
		"Flame Berry",
		"Smoke Stalk",
		"Flamebud",
		"Freedom Flare",
		"Tiki Totem"
	},
	["Stalky"] = {
		"Beanstalk",
		"Coolcool Beanbeanstalk",
		"Burning Bud",
		"Zebrazinkle",
		"Bamboo",
		"Dandelion",
		"Mushroom",
		"Bendboo",
		"Lotus",
		"Black Magic Ears",
		"Elephant Ears",
		"Lily of the Valley",
		"Pitcher Plant",
		"Stonebite",
		"Firefly Fern",
		"Horned Dinoshroom",
		"Grand Volcania",
		"Soft Sunshine",
		"Hinomai",
		"Sinisterdrip",
		"Lucky Bamboo",
		"Sugarglaze",
		"Tall Asparagus",
		"Veinpetal",
		"Pricklefruit",
		"Spring Onion",
		"Mutant Carrot",
		"Poseidon Plant",
		"Corn",
		"Violet Corn",
		"Mega Mushroom",
		"Glowshroom",
		"Spectralis",
		"Spirit Lantern",
		"Flare Melon",
		"Snaparino Beanarino",
		"Untold Bell",
		"Brussels Sprout",
		"Lightshoot",
		"Urchin Plant",
		"Pyracantha",
		"Urchin Plant",
		"Kniphofia",
		"Parsley",
		"Mangrove",
		"Naval Wort",
		"Autumn Shroom",
		"Crimson Thorn",
		"Black Bat Flower",
		"Inferno Quince",
		"Multitrap",
		"Naval Wort",
		"Ferntail",
		"Chicken Feed",
		"Seer Vine",
		"Candy Cornflower",
		"Devilroot",
		"Severed Spine",
		"Sugarcane",
		"Spider Vine",
		"Viburnum Berry",
		"Thornspire",
		"Wyrmvine",
		"Orange Delight",
		"Faestar",
		"Bamboo Tree",
		"Sunflower",
		"Legacy Sunflower",
		"Luna Stem",
		"Hollow Bamboo",
		"Zucchini",
		"Frosty Bite",
		"Asteris",
		"Coilvine",
		"Mahogany",
		"Coinfruit",
		"Pinkside Dandelion",
		"Rosemary",
		"Wintercreep",
		"Peppermint Vine",
		"Peppermint Pop",
		"Christmas Cracker",
		"Reindeer Root",
		"Candy Cane",
		"Colorpop Crop",
		"Firework Fern",
		"Madcrown Vine",
		"Blooming Cactus",
		"Kernel Curl",
		"Bonanza Bloom",
		"Eggsnapper",
		"Purple Treeshroom",
		"Waddling Willow",
		"Frost Fern",
		"Jelly Bean Sprout",
		"Bonnet Bloom",
		"Pollenvine",
		"Hive Petal",
		"Birds of Paradise",
		"Bumble Bulb",
		"Bee Bell",
		"Woodbine",
		"Obby Oddvine",
		"Monarch Jellpod",
		"Pohutukawa",
		"Pinkfruit Palm",
		"Sweetheart Flower",
		"Stinger Reed",
		"Suncrest Orchid",
		"Swivel Stinger",
		"Hearth Reed",
		"Firefly Spiral",
		"Campfire Clover",
		"Mallow Melt",
		"Shadow Spine",
		"Smoke Stalk",
		"Storm Bulb",
		"Chroma Orb",
		"Polypea Sprout",
		"Volt Lily",
		"Queen Fruit",
		"Tiki Totem",
		"Beach Ball Palm",
		"Lagoon Lily"
	},
	["Magical"] = {
		"Mandrake",
		"Soul Fruit",
		"Cursed Fruit",
		"Firework Flower",
		"Fossilight",
		"Tranquil Bloom",
		"King Cabbage",
		"Amberheart",
		"Golden Egg",
		"Spirit Flower",
		"Wispwing",
		"Aurora Vine",
		"Emerald Bud",
		"Aetherfruit",
		"Untold Bell",
		"Pixie Faern",
		"Poison Apple",
		"Seer Vine",
		"Poison Apple",
		"Great Pumpkin",
		"Weeping Branch",
		"Wisp Flower",
		"Devilroot",
		"Wereplant",
		"Trinity Fruit",
		"Faestar",
		"Peacock Tail",
		"Lumin Bloom",
		"Asteris",
		"Gem Fruit",
		"Octobloom",
		"Sherrybloom",
		"Frostwing",
		"Gift Berry",
		"Spirit Sparkle",
		"Christmas Tree",
		"Shimmersprout",
		"Confetti Tula",
		"Hexberry",
		"Waddling Willow",
		"Marshmallow Root",
		"Honey Hollow",
		"Ambercomb",
		"Hive Petal",
		"Bumble Bulb",
		"Bee Bell",
		"Honey Dipper",
		"Obby Oddvine",
		"Royal Rose",
		"Hexpetal",
		"Suncrest Orchid",
		"Firefly Spiral",
		"Storm Bulb",
		"Geode Root",
		"Chroma Orb",
		"Volt Lily",
		"Queen Fruit",
		"Tiki Totem",
		"Castle Crocus",
		"Lagoon Lily"
	},
	["Fall"] = {
		"Corn",
		"Pumpkin",
		"Turnip",
		"Parsley",
		"Meyer Lemon",
		"Carnival Pumpkin",
		"Kniphofia",
		"Golden Peach",
		"Maple Resin",
		"Great Pumpkin",
		"Jack O Lantern",
		"Sunflower",
		"Legacy Sunflower",
		"Pomegranate"
	},
	["Nutty"] = {
		"Hazelnut",
		"Acorn",
		"Filbert Nut",
		"Coconut",
		"Acorn Squash",
		"Pecan",
		"Castor Bean",
		"Christmas Cracker",
		"Peanut",
		"Crunchnut",
		"Chocolate Coconut",
		"Basket Bouquet",
		"Cocoa Pod",
		"Honey Hollow",
		"Mallow Melt",
		"Tiki Totem"
	},
	["Spooky"] = {
		"Bloodred Mushroom",
		"Jack O Lantern",
		"Ghoul Root",
		"Chicken Feed",
		"Seer Vine",
		"Poison Apple",
		"Banesberry",
		"Blood Orange",
		"Mummy\'s Hand",
		"Wisp Flower",
		"Zombie Fruit",
		"Candy Cornflower",
		"Weeping Branch",
		"Ghost Bush",
		"Devilroot",
		"Wereplant",
		"Severed Spine",
		"Monster Flower",
		"Spider Vine",
		"Ghost Pepper",
		"Wyrmvine",
		"Observee",
		"Lumin Bloom",
		"Asteris",
		"Hexberry",
		"Madcrown Vine",
		"Witches Hair",
		"Shadow Spine"
	},
	["Tropical"] = {
		"Banana",
		"Coconut",
		"Dragon Fruit",
		"Durian",
		"Mango",
		"Papaya",
		"Passionfruit",
		"Pineapple",
		"Watermelon",
		"Parasol Flower",
		"Cocovine",
		"Starfruit",
		"Ackee",
		"Persimmon",
		"Fissure Berry",
		"Glass Kiwi",
		"Sugarcane",
		"Banana Orchid",
		"Orange Delight",
		"Aqua Lily",
		"Olive",
		"Pomegranate",
		"Coilvine",
		"Wild Frond",
		"Birds of Paradise",
		"Honey Dew",
		"Pinkfruit Palm",
		"Firefly Spiral",
		"Jungle Kiwano",
		"Polypea Sprout",
		"Queen Fruit"
	},
	["Summer"] = {
		"Carrot",
		"Strawberry",
		"Blueberry",
		"Tomato",
		"Watermelon",
		"Rafflesia",
		"Cauliflower",
		"Green Apple",
		"Avocado",
		"Banana",
		"Pineapple",
		"Kiwi",
		"Bell Pepper",
		"Prickly Pear",
		"Loquat",
		"Feijoa",
		"Pitcher Plant",
		"Sugar Apple",
		"Wild Carrot",
		"Pear",
		"Cantaloupe",
		"Parasol Flower",
		"Rosy Delight",
		"Elephant Ears",
		"Delphinium",
		"Lily of the Valley",
		"Traveler\'s Fruit",
		"Peace Lily",
		"Aloe Vera",
		"Guanabana",
		"Butternut Squash",
		"Black Magic Ears",
		"Daisy",
		"Peacock Tail",
		"Sunflower",
		"Legacy Sunflower",
		"Wild Pineapple",
		"Pomegranate",
		"Freedom Flare",
		"Tiki Totem",
		"Castle Crocus",
		"Sun Bloom",
		"Popsicle Melt",
		"Beach Ball Pam",
		"Lagoon Lily"
	},
	["Prehistoric"] = {
		"Stonebite",
		"Paradise Petal",
		"Horned Dinoshroom",
		"Boneboo",
		"Firefly Fern",
		"Fossilight",
		"Bone Blossom",
		"Horsetail",
		"Lingonberry",
		"Amber Spine",
		"Grand Volcania",
		"Shadow Spine"
	},
	["Zen"] = {
		"Monoblooma",
		"Serenity",
		"Taro Flower",
		"Zen Rocks",
		"Hinomai",
		"Maple Apple",
		"Zenflare",
		"Soft Sunshine",
		"Spiked Mango",
		"Sakura Bush",
		"Enkaku",
		"Dezen",
		"Lucky Bamboo",
		"Tranquil Bloom",
		"Buddhas Hand",
		"Bamboo Tree",
		"Lumin Bloom",
		"Hollow Bamboo"
	},
	["Safari"] = {
		"Ackee",
		"Aloe Vera",
		"Auburn Pine",
		"Banana",
		"Bamboo",
		"Cactus",
		"Coconut",
		"Elephant Ears",
		"Firewell",
		"Golden Peach",
		"Horned Melon",
		"Mango",
		"Mangrove",
		"Papaya",
		"Persimmon",
		"Pineapple",
		"Prickly Pear",
		"Pyracantha",
		"Speargrass",
		"Crown of Thorns",
		"Kniphofia",
		"Amber Spine",
		"Orange Delight",
		"Protea",
		"Baobab",
		"Trinity Fruit",
		"Daisy",
		"Bamboo Tree",
		"Amberfruit Shrub",
		"Castor Bean",
		"Java Banana",
		"Peacock Tail",
		"Madras Thorn",
		"Zebrazinkle",
		"Chocolate Coconut"
	},
	["Christmas"] = {
		"Gingerbread Blossom",
		"Cookie Stack",
		"Poinsettia",
		"Antlerbloom",
		"Holly Berry",
		"Gift Berry",
		"Gift Root",
		"Mammoth Mistletoe",
		"Frosty Bite",
		"Cryo Rose",
		"Bush Flake",
		"Rosemary",
		"Cryoshard",
		"Frostwing",
		"Pollen Cone",
		"Peppermint Vine",
		"Peppermint Pop",
		"Gumdrop",
		"Christmas Cracker",
		"Reindeer Root",
		"Spirit Sparkle",
		"Candy Cane",
		"Snowman Sprout",
		"Christmas Tree",
		"Candlite",
		"Frost Pepper",
		"Star Palm"
	},
	["Apple"] = {
		"Apple",
		"Sugar Apple",
		"Pineapple",
		"Maple Apple",
		"Green Apple",
		"Evo Apple I",
		"Evo Apple II",
		"Evo Apple III",
		"Evo Apple IV",
		"Poison Apple",
		"Wild Pineapple"
	},
	["Easter"] = {
		"Chocolate Carrot",
		"Red Lollipop",
		"Candy Sunflower",
		"Easter Egg",
		"Candy Blossom",
		"Candy Blossom 2026",
		"Candy Carrot",
		"Chocolate Berry",
		"Gumball",
		"Liquorice",
		"Sugar Melon",
		"Chocolate Coconut",
		"Gummy Cactus",
		"Sour Lemon",
		"Eggfruit",
		"Easter Sprout",
		"Easter Candy Carrot",
		"Easter Chocolate Berry",
		"Easter Gumball",
		"Easter Liquorice",
		"Easter Sugar Melon",
		"Easter Chocolate Coconut",
		"Easter Gummy Cactus",
		"Easter Egg Melon",
		"Easter Sour Lemon",
		"Easter Eggfruit",
		"Easter Easter Sprout",
		"Eggsnapper",
		"Blue Candypop",
		"Egg Melon",
		"Elder Candy Blossom",
		"Bunny Berry",
		"Bonnet Bloom",
		"Egg Shroom",
		"Waddling Willow",
		"Marshmallow Root",
		"Jelly Bean Sprout",
		"Basket Bouquet"
	},
	["EasterSlot"] = {
		"Easter Candy Carrot",
		"Easter Chocolate Berry",
		"Easter Gumball",
		"Easter Liquorice",
		"Easter Sugar Melon",
		"Easter Chocolate Coconut",
		"Easter Gummy Cactus",
		"Easter Egg Melon",
		"Easter Sour Lemon",
		"Easter Eggfruit",
		"Easter Easter Sprout"
	},
	["Honey"] = {
		"Honey Honey Daisy",
		"Honey Honey Dew",
		"Honey Ambercomb",
		"Honey Coneflower",
		"Honey Birds of Paradise",
		"Honey Carrot",
		"Honey Strawberry",
		"Honey Blueberry",
		"Honey Buttercup",
		"Honey Tomato",
		"Honey Corn",
		"Honey Daffodil",
		"Honey Watermelon",
		"Honey Pumpkin",
		"Honey Apple",
		"Honey Bamboo",
		"Honey Coconut",
		"Honey Cactus",
		"Honey Dragon Fruit",
		"Honey Mango",
		"Honey Grape",
		"Honey Mushroom",
		"Honey Pepper",
		"Honey Cacao",
		"Honey Sunflower",
		"Honey Beanstalk",
		"Honey Ember Lily",
		"Honey Sugar Apple",
		"Honey Burning Bud",
		"Honey Giant Pinecone",
		"Honey Elder Strawberry",
		"Honey Romanesco",
		"Honey Crimson Thorn",
		"Honey Zebrazinkle",
		"Honey Octobloom",
		"Honey Alien Apple",
		"Honey Pollenvine",
		"Honey Stingpetal",
		"Honey Woodbine",
		"Honey Honey Dipper",
		"Honey Bee Bell",
		"Honey Hive Petal",
		"Honey Bumble Bulb",
		"Honey Honey Hollow"
	}
}

local v_u_3 = {}

v_u_3.Traits = v1

function v_u_3.GetTraits(p13) -- name: GetTraits
	-- upvalues: (copy) v_u_3
	if not p13 or p13 == "" then
		warn("PlantTraitsData.GetTraits | No plant name given!")
		return {}
	end
	local v14 = {}
	for v15, v16 in v_u_3 do
		if typeof(v16) == "table" and v16[p13] then
			table.insert(v14, v15)
		end
	end
	return v14
end








function getanyseedsinthegame()
	local names = {}
	table.insert(names, "nothing")
	for z, n in pairs(seeds) do
		table.insert(names, z)
	end
	return names
end

Player.CharacterAdded:Connect(function(char)
	Character = char
end)
local inventoryservice={}
 local function IsMaxInventory()
	local Max=200 + (LocalPlayer:GetAttribute("BonusBackpackSize") or 0)
	local i = 1
	for _, m in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
		if m:GetAttribute("MaxAge") then
			i=i+1
		end
	end
	if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Tool") and LocalPlayer.Character:FindFirstChildOfClass("Tool"):GetAttribute("MaxAge") then
		i=i+1
	end
	return i>=Max
end

function getseed(seeds2)
	local Backpack = Player.Backpack
	if Backpack and seeds2 then
		for _, Tool in pairs(Backpack:GetChildren()) do
			if Tool:GetAttribute("Seed") and Tool:GetAttribute("Seed") == seeds2 then
				return Tool	
			end
		end
	end
	local v2 = Player.Character:FindFirstChildOfClass("Tool") 
	if Player.Character and v2 and v2:GetAttribute("Seed") and v2:GetAttribute("Seed") == seeds2 then
		return v2
	end
	return
end

function equipTool(tool)
	if tool and Character then
		Character.Humanoid:EquipTool(tool)
	end	
end

local mainFrame, tabContainer, containerHolder, searchBox = makeui()

local MainTab = createTab("Plant", tabContainer, containerHolder)

local PlantSection = createCollapsibleSection("Plant Settings", MainTab)

local PickerPosition = addPicker("Select Position", PlantSection, {"Player Position", "Saved Position"}, states.CurrentPositionState, function(v)
	states.CurrentPositionState = v
	saveSettings()
end)	
local saveposition = addButton("Save Position", PlantSection, function()
	if Character and Character:FindFirstChild("HumanoidRootPart") then
		states.SavedAutoPlantPosition = Character.HumanoidRootPart.Position
		saveSettings()
	end
end)

local PickerSeed = addPicker("Select Seed", PlantSection, getanyseedsinthegame(), states.CurrentSeed, function(v)
	states.CurrentSeed = v
	saveSettings()
end)	
local delays = addSlider("Delay To Plant", PlantSection, 0.05, 0.5, states.DelayToPlant, function(v)
	states.DelayToPlant = v
	saveSettings()
end)

local AutoEquipSeed = addToggle("Auto - Equip Seed", PlantSection, states.AutoEquipSeed, function(v)
	states.AutoEquipSeed = v
	saveSettings()
	if states.AutoEquipSeed == true and states.CurrentSeed ~= "nothing" then
		local seed = getseed(states.CurrentSeed)	
		if seed then
			equipTool(seed)
		end	
	end
end)
local AutoPlant = addToggle("Auto - Plant", PlantSection, states.AutoPlant, function(v)
	states.AutoPlant = v
	saveSettings()
end)





local InfSprinkler = createCollapsibleSection("Inf Sprinklers - Shovel", MainTab)
local SprinklersData= {
	["SprinklerBoxSizes"] = table.freeze({
		["Basic Sprinkler"] = Vector3.new(20, 500, 20),
		["Advanced Sprinkler"] = Vector3.new(25, 500, 25),
		["Godly Sprinkler"] = Vector3.new(30, 500, 30),
		["Master Sprinkler"] = Vector3.new(60, 500, 60),
		["Grandmaster Sprinkler"] = Vector3.new(80, 500, 80),
		["Honey Sprinkler"] = Vector3.new(20, 500, 20),
		["Chocolate Sprinkler"] = Vector3.new(20, 500, 20),
		["Tropical Mist Sprinkler"] = Vector3.new(50, 500, 50),
		["Berry Blusher Sprinkler"] = Vector3.new(20, 500, 20),
		["Spice Spritzer Sprinkler"] = Vector3.new(25, 500, 25),
		["Sweet Soaker Sprinkler"] = Vector3.new(60, 500, 60),
		["Flower Froster Sprinkler"] = Vector3.new(30, 500, 30),
		["Stalk Sprout Sprinkler"] = Vector3.new(20, 500, 20),
		["Maple Sprinkler"] = Vector3.new(60, 500, 60),
		["Lush Sprinkler"] = Vector3.new(20, 500, 20),
		["Geode Sprinkler"] = Vector3.new(20, 500, 20),
		["Charcoal Sprinkler"] = Vector3.new(20, 500, 20),
		["Christmas Sprinkler"] = Vector3.new(40, 500, 40)
	}),
	["SprinklerDurations"] = table.freeze({
		["Basic Sprinkler"] = 300,
		["Advanced Sprinkler"] = 300,
		["Godly Sprinkler"] = 300,
		["Master Sprinkler"] = 600,
		["Grandmaster Sprinkler"] = 600,
		["Honey Sprinkler"] = 60,
		["Chocolate Sprinkler"] = 60,
		["Tropical Mist Sprinkler"] = 240,
		["Berry Blusher Sprinkler"] = 90,
		["Spice Spritzer Sprinkler"] = 150,
		["Sweet Soaker Sprinkler"] = 300,
		["Flower Froster Sprinkler"] = 150,
		["Stalk Sprout Sprinkler"] = 120,
		["Maple Sprinkler"] = 300,
		["Lush Sprinkler"] = 60,
		["Geode Sprinkler"] = 60,
		["Charcoal Sprinkler"] = 60,
		["Christmas Sprinkler"] = 600
	}),
	["SprinklerOffsets"] = table.freeze({
		["Basic Sprinkler"] = CFrame.new(0, -0.85, 0),
		["Advanced Sprinkler"] = CFrame.new(0, -0.65, 0),
		["Godly Sprinkler"] = CFrame.new(0, -0.85, 0),
		["Master Sprinkler"] = CFrame.new(0, -0.85, 0),
		["Grandmaster Sprinkler"] = CFrame.new(0, -0.85, 0),
		["Chocolate Sprinkler"] = CFrame.new(0, -0.85, 0),
		["Honey Sprinkler"] = CFrame.new(0, -1, 0),
		["Tropical Mist Sprinkler"] = CFrame.new(0, -0.65, 0),
		["Berry Blusher Sprinkler"] = CFrame.new(0, -0.65, 0),
		["Spice Spritzer Sprinkler"] = CFrame.new(0, -0.65, 0),
		["Sweet Soaker Sprinkler"] = CFrame.new(0, -0.65, 0),
		["Flower Froster Sprinkler"] = CFrame.new(0, -0.65, 0),
		["Stalk Sprout Sprinkler"] = CFrame.new(0, -0.65, 0),
		["Maple Sprinkler"] = CFrame.new(0, 0, 0),
		["Lush Sprinkler"] = CFrame.new(0, 0, 0),
		["Geode Sprinkler"] = CFrame.new(0, -1.5, 0),
		["Charcoal Sprinkler"] = CFrame.new(0, 0, 0),
		["Christmas Sprinkler"] = CFrame.new(0, -0.85, 0)
	})
}
function getsprinklersinfo()
	local g= {}
	for i5,m5 in pairs(SprinklersData.SprinklerOffsets) do
		table.insert(g,i5)

	end
	return g
end
function shovelr()

	if states.ShovelSprinkler ==true then
		local Shovel = game.Players.LocalPlayer.Backpack:FindFirstChild("Shovel [Destroy Plants]") or game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Shovel [Destroy Plants]")
		if Shovel and game.Players.LocalPlayer.Character then
			if Shovel.Parent~=game.Players.LocalPlayer.Character then
				game.Players.LocalPlayer.Character.Humanoid:EquipTool(Shovel)
				wait(0.2)	
			end
		end
		for _, mi in pairs(myplot.Important.Objects_Physical:GetChildren()) do
			if table.find(states.CurrentSprinklers,mi.Name) then

				local args = {
					mi
				}
				game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("DeleteObject"):FireServer(unpack(args))

			end
		end
	end
end
local PickerSprinkler = addMultiPicker("Select Sprinkler", InfSprinkler, getsprinklersinfo(), states.CurrentSprinklers, function(v)
	states.CurrentSprinklers = v
	shovelr()
	saveSettings()
end)

local ShovelSprinkler = addToggle("Shovel Sprinklers",InfSprinkler,states.ShovelSprinkler,function(v)

	states.ShovelSprinkler=v

	shovelr()
end)
myplot.Important.Objects_Physical.ChildAdded:Connect(function(r)
	if states.ShovelSprinkler==true then
		local Shovel = game.Players.LocalPlayer.Backpack:FindFirstChild("Shovel [Destroy Plants]") or game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Shovel [Destroy Plants]")
		if Shovel and game.Players.LocalPlayer.Character then
			if Shovel.Parent~=game.Players.LocalPlayer.Character then
				game.Players.LocalPlayer.Character.Humanoid:EquipTool(Shovel)
				wait(0.2)	
			end
		end
		if table.find(states.CurrentSprinklers,r.Name) then

			local args = {
				r
			}
			game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("DeleteObject"):FireServer(unpack(args))

		end		
	end

end)








local r55=true
local HarvestMutations = createCollapsibleSection("Harvest", MainTab)
local Harvest12Mutationstoggle = addToggle("Harvest - 12 -Mutations (Diamond Panther)",HarvestMutations,states.Harvest12Mutations,function(v)
	states.Harvest12Mutations=v
	if v==true then
		harvest12mut(myplot,r55)
	end
end)
local fruitstab=  {}
function spy(m)
	local i =0
	for _, g in pairs(m:GetAttributes()) do
		i=i+1
	end
	if i>6 then
		return true	
	end
	return
end
function harvest12mut(myplot,l)

	for _, m in pairs(myplot.Important.Plants_Physical:GetChildren()) do
		if not m:FindFirstChild("Fruits") then
			local r = spy(m)
			if r then
				table.insert(fruitstab,m)
			else
				if l then
					m.AttributeChanged:Connect(function()
						local r = spy(m)
						if r and states.Harvest12Mutations then
							game.ReplicatedStorage.GameEvents.Crops.Collect:FireServer({m})
						end	
					end)
				end

			end
		else
			for _, f in pairs(m:FindFirstChild("Fruits"):GetChildren()) do
				local r =spy(f)
				if r then
					table.insert(fruitstab,f)
				else
					if l then
						f.AttributeChanged:Connect(function()
							local r = spy(m)
							if r and states.Harvest12Mutations then
								game.ReplicatedStorage.GameEvents.Crops.Collect:FireServer({m})
							end	

						end)
					end	
				end
			end
		end
	end
	if states.Harvest12Mutations then
		game:GetService("ReplicatedStorage").GameEvents.Crops.Collect:FireServer(fruitstab)	
		fruitstab={}	
	end
end

if myplot  then
	harvest12mut(myplot,true)
	r55=false
end



task.spawn(function()
	while wait(2) do
		if not IsMaxInventory(game.Players.LocalPlayer) and states.Harvest12Mutations==true and myplot then
			harvest12mut(myplot,false)
		end
	end
end)
local z5=	 {
		["Normal"] = 1,
		["Gold"] = 2,
		["Rainbow"] = 3,
		["Silver"] = 4,
		["Diamond"] = 5,
		["Jelly"] = 6,
		["Ember"] = 7
	}


function GetVariants()
	local options={}
	for i,n in pairs(z5) do
		table.insert(options,i)
	end
	return options
end

local r56=true

function harvestvariants()
	local ta= {}
	for _, m in pairs(myplot.Important.Plants_Physical:GetChildren()) do
		if not m:FindFirstChild("Fruits") then
			if m:FindFirstChild("Variant") then
				if table.find(states.ChosenVariants,m:FindFirstChild("Variant").Value) then
					table.insert(ta,m)
				else
					if r56 then
						m.Variant:GetPropertyChangedSignal("Value"):Connect(function()
							if table.find(states.ChosenVariants,m:FindFirstChild("Variant").Value) then
								game.ReplicatedStorage.GameEvents.Crops.Collect:FireServer({m})
							end	
						end)
					end

				end

			end
		else
			for _, f in pairs(m:FindFirstChild("Fruits"):GetChildren()) do
				if f:FindFirstChild("Variant") then
					if table.find(states.ChosenVariants,f:FindFirstChild("Variant").Value) then

						table.insert(ta,f)
					elseif r56 then
						f.Variant:GetPropertyChangedSignal("Value"):Connect(function()
							if table.find(states.ChosenVariants,f:FindFirstChild("Variant").Value) then
								game.ReplicatedStorage.GameEvents.Crops.Collect:FireServer({f})
							end		
						end)
					end
				end
			end
		end
	end
	if ta then
		game.ReplicatedStorage.GameEvents.Crops.Collect:FireServer(ta)	
	end
end
if states.HarvestVariant then
	harvestvariants()
	r56=false
end
harvestvariants()
task.spawn(function()
	local HarvestVariants =addMultiPicker("Select Variants",HarvestMutations,GetVariants(),{},function(r22)
		states.ChosenVariants= r22
	end)
	local HarvestVariantToggle=addToggle("Harvest Variant",HarvestMutations,states.HarvestVariant,function(v)
		states.HarvestVariant=v

		if v==true then
			harvestvariants()

		end
	end)

end)
task.spawn(function()
	while wait(3) do
		if not IsMaxInventory(game.Players.LocalPlayer) and states.HarvestVariant==true and myplot then
			harvestvariants()
		end
	end
end)



local Trowel = createCollapsibleSection("Automation Trowel", MainTab)
addMultiPicker("Select Seed Name",Trowel,getanyseedsinthegame(),states.SelectedTrowel,function(v)
	states.SelectedTrowel=v
	saveSettings()
end) 	
addPicker("Select-Position",Trowel,{"Player Position","Saved Position"},states.PositionSelectTrowel,function(v)
	states.PositionSelectTrowel=v
	saveSettings()
end)	
addButton("Save Position",Trowel,function()
	RAM_States.TrowelSavePosition=game.Players.LocalPlayer.Character.HumanoidRootPart.Position
end)
function check(t,r)
	for _, n in pairs(t) do
		if n==r then
			return true
		end
	end
	return false
end
function gettroweltool()
	for _, t in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
		if string.find(t.Name,"Trowel") then
			return t
		end

	end
	return nil	
end
addButton("Start - Trowel",Trowel,function()
	local TrowelTool=gettroweltool()
	if not TrowelTool then return end
	if not Player.Character then return end
	if TrowelTool.Parent~=game.Players.LocalPlayer.Character then
		game.Players.LocalPlayer.Character.Humanoid:EquipTool(TrowelTool)	
	end
	if states.SelectedTrowel then
		if states.PositionSelectTrowel=="Player Position" then
			for _, n in pairs(myplot.Important.Plants_Physical:GetChildren()) do
				local checkif =	check(states.SelectedTrowel,n.Name)
				if checkif ==true then
					
					local args = {
						"Pickup",
						TrowelTool,
						n
					}
					game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("TrowelRemote"):InvokeServer(unpack(args))
					wait(0.5)
					local args = {
						"Place",
						TrowelTool,
						workspace:WaitForChild("Farm"):WaitForChild("Farm"):WaitForChild("Important"):WaitForChild("Plants_Physical"):WaitForChild("Blueberry"),
						CFrame.new(LocalPlayer.Character.HumanoidRootPart.Position.X, 0.6355252265930176, LocalPlayer.Character.HumanoidRootPart.Position.Z, -0.808997631072998, 0, -0.5878121852874756, 0, 1, 0, 0.5878121852874756, 0, -0.808997631072998)
					}
					game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("TrowelRemote"):InvokeServer(unpack(args))
					wait(2)
				end
			end
		elseif states.PositionSelectTrowel=="Saved Position" and RAM_States.TrowelSavePosition then
			for _, n in pairs(myplot.Important.Plants_Physical:GetChildren()) do

				local checkif =	check(states.SelectedTrowel,n.Name)
				if checkif ==true then
					local args = {
						"Pickup",
						TrowelTool,
						n
					}
					game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("TrowelRemote"):InvokeServer(unpack(args))
					wait(0.12)
					local args = {
						"Place",
						TrowelTool,
						workspace:WaitForChild("Farm"):WaitForChild("Farm"):WaitForChild("Important"):WaitForChild("Plants_Physical"):WaitForChild("Blueberry"),
						CFrame.new(RAM_States.TrowelSavePosition.X, 0.6355252265930176, RAM_States.TrowelSavePosition.Z, -0.808997631072998, 0, -0.5878121852874756, 0, 1, 0, 0.5878121852874756, 0, -0.808997631072998)
					}
					game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("TrowelRemote"):InvokeServer(unpack(args))
					wait(0.12)
				end
			end

		end
	end
end)
























local SummerHarvestConfigData={
	["HARVEST_DURATION"] = 600,
	["HARVEST_INTERVAL"] = 3600,
	["HARVEST_WEATHER"] = "HighTide",
	["HARVEST_WEATHER_DURATION"] = 600,
	["MEGA_HARVEST_CHANCE"] = 0,
	["COINS_PER_1000_POINTS"] = 0,
	["MEGA_HARVEST_MULTIPLIER"] = 2,
	["REWARD_CYCLE_INTERVAL"] = 5,
	["START_EVENT_ON_LATE_JOIN"] = true,
	["REWARD_SIGN_THRESHOLDS"] = nil,
	["RARITY_VALUES"] = nil,
	["VARIANT_VALUES"] = nil,
	["ACCEPTED_TRAITS"] = nil,
	["ACCEPTED_MUTATIONS"] = nil,
	["TRAIT_WARNING"] = "Thats not a Summer [TRAIT] OR Tidal [MUTATED] plant!",
	["RewardData"] = nil,
	["REWARD_SIGN_THRESHOLDS"] = {
		{
			["Points"] = 20000,
			["Label"] = "TRANSCENDENT REWARDS"
		},
		{
			["Points"] = 14000,
			["Label"] = "PRISMATIC REWARDS"
		},
		{
			["Points"] = 11000,
			["Label"] = "DIVINE REWARDS"
		},
		{
			["Points"] = 8500,
			["Label"] = "MYTHICAL REWARDS"
		},
		{
			["Points"] = 5000,
			["Label"] = "LEGENDARY REWARDS"
		},
		{
			["Points"] = 2000,
			["Label"] = "RARE REWARDS"
		},
		{
			["Points"] = 500,
			["Label"] = "UNCOMMON REWARDS"
		},
		{
			["Points"] = 10,
			["Label"] = "COMMON REWARDS"
		}
	},
	["RARITY_VALUES"] = {
		["Common"] = 1,
		["Uncommon"] = 2,
		["Rare"] = 3,
		["Legendary"] = 4,
		["Mythical"] = 5,
		["Divine"] = 6,
		["Prismatic"] = 7,
		["Transcendent"] = 8
	},
	["VARIANT_VALUES"] = {
		["Normal"] = 0,
		["Silver"] = 1,
		["Gold"] = 2,
		["Rainbow"] = 3,
		["Diamond"] = 3,
		["Jelly"] = 3,
		["Ember"] = 3
	},
	["ACCEPTED_TRAITS"] = { "Summer" },
	["ACCEPTED_MUTATIONS"] = { "Tidal" },
	["RewardData"] = {
		{
			["ItemName"] = "Watering Can",
			["ItemType"] = "Gear",
			["ItemAmount"] = 1,
			["Chance"] = 2,
			["SummerPointsRequired"] = 10
		},
		{
			["ItemName"] = "Sheckles",
			["ItemType"] = "Currency",
			["ItemAmount"] = 5000,
			["SummerPointsRequired"] = 50
		},
		{
			["ItemName"] = "Basic Sprinkler",
			["ItemType"] = "Gear",
			["ItemAmount"] = 1,
			["Chance"] = 2,
			["SummerPointsRequired"] = 100
		},
		{
			["ItemName"] = "Recall Wrench",
			["ItemType"] = "Gear",
			["ItemAmount"] = 1,
			["Chance"] = 2,
			["SummerPointsRequired"] = 120
		},
		{
			["ItemName"] = "Favorite Tool",
			["ItemType"] = "Gear",
			["ItemAmount"] = 1,
			["Chance"] = 2,
			["SummerPointsRequired"] = 200
		},
		{
			["ItemName"] = "Cleaning Spray",
			["ItemType"] = "Gear",
			["ItemAmount"] = 1,
			["Chance"] = 2,
			["SummerPointsRequired"] = 250
		},
		{
			["ItemName"] = "Normal",
			["ItemPlayerFacingName"] = "Normal Seed Pack",
			["ItemType"] = "Seed Pack",
			["ItemAmount"] = 1,
			["Chance"] = 1,
			["SummerPointsRequired"] = 300
		},
		{
			["ItemName"] = "Coastal Crate",
			["ItemType"] = "Crate",
			["ItemAmount"] = 1,
			["Chance"] = 5,
			["SummerPointsRequired"] = 350
		},
		{
			["ItemName"] = "Lightning Rod",
			["ItemType"] = "Gear",
			["ItemAmount"] = 1,
			["Chance"] = 24,
			["SummerPointsRequired"] = 400
		},
		{
			["ItemName"] = "Campfire Seed Pack",
			["ItemType"] = "Seed Pack",
			["ItemAmount"] = 1,
			["Chance"] = 1,
			["SummerPointsRequired"] = 600
		},
		{
			["ItemName"] = "Castle Crocus",
			["ItemType"] = "Seed",
			["ItemAmount"] = 1,
			["Chance"] = 10,
			["SummerPointsRequired"] = 800
		},
		{
			["ItemName"] = "Beach Crate",
			["ItemType"] = "Crate",
			["ItemAmount"] = 1,
			["Chance"] = 5,
			["SummerPointsRequired"] = 1000
		},
		{
			["ItemName"] = "Harvest Tool",
			["ItemType"] = "Gear",
			["ItemAmount"] = 1,
			["Chance"] = 3,
			["SummerPointsRequired"] = 1200
		},
		{
			["ItemName"] = "Flower Seed Pack",
			["ItemType"] = "Seed Pack",
			["ItemAmount"] = 1,
			["Chance"] = 5,
			["SummerPointsRequired"] = 1600
		},
		{
			["ItemName"] = "Gardener Seed Pack",
			["ItemType"] = "Seed Pack",
			["ItemAmount"] = 1,
			["Chance"] = 3,
			["SummerPointsRequired"] = 1900
		},
		{
			["ItemName"] = "Watermelon",
			["ItemType"] = "Seed",
			["ItemAmount"] = 1,
			["Chance"] = 10,
			["SummerPointsRequired"] = 2000
		},
		{
			["ItemName"] = "Rafflesia",
			["ItemType"] = "Seed",
			["ItemAmount"] = 1,
			["Chance"] = 7,
			["SummerPointsRequired"] = 2000
		},
		{
			["ItemName"] = "Summer Fun Crate",
			["ItemType"] = "Crate",
			["ItemAmount"] = 1,
			["Chance"] = 3,
			["SummerPointsRequired"] = 2400
		},
		{
			["ItemName"] = "Sun Bloom",
			["ItemType"] = "Seed",
			["ItemAmount"] = 1,
			["Chance"] = 6,
			["SummerPointsRequired"] = 3400
		},
		{
			["ItemName"] = "Safari Seed Pack",
			["ItemType"] = "Seed Pack",
			["ItemAmount"] = 1,
			["Chance"] = 2,
			["SummerPointsRequired"] = 3600
		},
		{
			["ItemName"] = "Rare Egg",
			["ItemType"] = "Egg",
			["ItemAmount"] = 1,
			["Chance"] = 5,
			["SummerPointsRequired"] = 3800
		},
		{
			["ItemName"] = "Coastal Egg",
			["ItemType"] = "Egg",
			["ItemAmount"] = 1,
			["Chance"] = 8,
			["SummerPointsRequired"] = 4000
		},
		{
			["ItemName"] = "Nectarine",
			["ItemType"] = "Seed",
			["ItemAmount"] = 1,
			["Chance"] = 15,
			["SummerPointsRequired"] = 4200
		},
		{
			["ItemName"] = "Delphinium",
			["ItemType"] = "Seed",
			["ItemAmount"] = 1,
			["Chance"] = 10,
			["SummerPointsRequired"] = 4400
		},
		{
			["ItemName"] = "Gourmet Seed Pack",
			["ItemType"] = "Seed Pack",
			["ItemAmount"] = 1,
			["Chance"] = 3,
			["SummerPointsRequired"] = 4600
		},
		{
			["ItemName"] = "Reclaimer",
			["ItemType"] = "Gear",
			["ItemAmount"] = 1,
			["Chance"] = 9,
			["SummerPointsRequired"] = 4800
		},
		{
			["ItemName"] = "Coastal Crate",
			["ItemType"] = "Crate",
			["ItemAmount"] = 1,
			["Chance"] = 5,
			["SummerPointsRequired"] = 5000
		},
		{
			["ItemName"] = "Enchanted Seed Pack",
			["ItemType"] = "Seed Pack",
			["ItemAmount"] = 1,
			["Chance"] = 9,
			["SummerPointsRequired"] = 5200
		},
		{
			["ItemName"] = "Lily of the Valley",
			["ItemType"] = "Seed",
			["ItemAmount"] = 1,
			["Chance"] = 10,
			["SummerPointsRequired"] = 5500
		},
		{
			["ItemName"] = "Godly Sprinkler",
			["ItemType"] = "Gear",
			["ItemAmount"] = 1,
			["Chance"] = 5,
			["SummerPointsRequired"] = 5800
		},
		{
			["ItemName"] = "Rare Summer Egg",
			["ItemType"] = "Egg",
			["ItemAmount"] = 1,
			["Chance"] = 15,
			["SummerPointsRequired"] = 6000
		},
		{
			["ItemName"] = "Master Sprinkler",
			["ItemType"] = "Gear",
			["ItemAmount"] = 1,
			["Chance"] = 10,
			["SummerPointsRequired"] = 6200
		},
		{
			["ItemName"] = "Oasis Crate",
			["ItemType"] = "Crate",
			["ItemAmount"] = 1,
			["Chance"] = 8,
			["SummerPointsRequired"] = 6500
		},
		{
			["ItemName"] = "Gnome",
			["ItemType"] = "Pet",
			["ItemAmount"] = 1,
			["Chance"] = 15,
			["SummerPointsRequired"] = 6800
		},
		{
			["ItemName"] = "Sun Bloom",
			["ItemType"] = "Seed",
			["ItemAmount"] = 1,
			["Chance"] = 18,
			["SummerPointsRequired"] = 7000
		},
		{
			["ItemName"] = "Popsicle Melt",
			["ItemType"] = "Seed",
			["ItemAmount"] = 1,
			["Chance"] = 22,
			["SummerPointsRequired"] = 7200
		},
		{
			["ItemName"] = "Coastal Egg",
			["ItemType"] = "Egg",
			["ItemAmount"] = 1,
			["Chance"] = 9,
			["SummerPointsRequired"] = 7500
		},
		{
			["ItemName"] = "Bug Egg",
			["ItemType"] = "Egg",
			["ItemAmount"] = 1,
			["Chance"] = 14,
			["SummerPointsRequired"] = 8000
		},
		{
			["ItemName"] = "Hamster",
			["ItemType"] = "Pet",
			["ItemAmount"] = 1,
			["Chance"] = 10,
			["SummerPointsRequired"] = 11000
		},
		{
			["ItemName"] = "Beach Ball Palm",
			["ItemType"] = "Seed",
			["ItemAmount"] = 1,
			["Chance"] = 20,
			["SummerPointsRequired"] = 12000
		},
		{
			["ItemName"] = "Levelup Lollipop",
			["ItemType"] = "Gear",
			["ItemAmount"] = 1,
			["Chance"] = 30,
			["SummerPointsRequired"] = 14000
		},
		{
			["ItemName"] = "Jungle Egg",
			["ItemType"] = "Egg",
			["ItemAmount"] = 1,
			["Chance"] = 20,
			["SummerPointsRequired"] = 16000
		},
		{
			["ItemName"] = "Grandmaster Sprinkler",
			["ItemType"] = "Gear",
			["ItemAmount"] = 1,
			["Chance"] = 70,
			["SummerPointsRequired"] = 18000
		},
		{
			["ItemName"] = "Octobloom",
			["ItemType"] = "Seed",
			["ItemAmount"] = 1,
			["Chance"] = 100,
			["SummerPointsRequired"] = 20000
		}
	}
}

local function GetCurrentDay()
	
	return 1
end

function getsummeroptions()
	local optionsta={}
	for k,l in pairs(SummerHarvestConfigData.REWARD_SIGN_THRESHOLDS) do
		table.insert(optionsta,l.Label.." : "..l.Points)
	end
	return optionsta
end
function harvest()
	local tab2=  {}
	for _, child in pairs(myplot.Important.Plants_Physical:GetChildren()) do
		local planttrait=v_u_3.GetTraits(child.Name)
		local fruits = child:FindFirstChild("Fruits")
		if fruits then

			if states.HarvestSummer then


				if table.find(planttrait,"Summer") then

					for _, n in pairs(fruits:GetChildren()) do
						if not IsMaxInventory(game.Players.LocalPlayer) then
							table.insert(tab2,n)
						end
					end								
				end
			end
		end
	end
	if tab2 then
		game.ReplicatedStorage.GameEvents.Crops.Collect:FireServer(tab2)
	end
end

local Events = createTab("Events", tabContainer, containerHolder)

local HarvestSummerEvent = createCollapsibleSection("Harvest Summer Event",Events)
addToggle("Harvest All Summer Fruits",HarvestSummerEvent,states.HarvestSummer,function(r)
	states.HarvestSummer=r

end)
addPicker("Stop at:",HarvestSummerEvent,getsummeroptions(),states.summeroptions,function(r)
	states.summeroptions = r
end)
addToggle("Auto Submit All",HarvestSummerEvent,getsummeroptions(),function(r)

	states.AutoSubmitAll=r
end)
--local v162 = m_DataService:GetPathSignal("EventShopStock/@")
local BuyEventShopStock = game.ReplicatedStorage.GameEvents.BuyEventShopStock
function buysummerseed()
	if states.AutoBuyAllSummerSeeds then
		local data  =m_DataService:GetData().EventShopStock["Summer Seed Shop"]	
		if data.Stocks  then
			for r,m in pairs(data.Stocks) do
				for i=1,m.Stock,1 do
					BuyEventShopStock:FireServer(r,"Summer Seed Shop")
				end
			end
		end	
	else
		if states.selectedsummerseedshop then
			local data  =m_DataService:GetData().EventShopStock["Summer Seed Shop"]	
			if data.Stocks  then

				for r,m in pairs(data.Stocks) do
					if table.find(states.selectedsummerseedshop,r) then		
						for i=1,m.Stock,1 do
							BuyEventShopStock:FireServer(r,"Summer Seed Shop")
						end
					end
				end	
			end
		end
	end
end
local EventShopData={}
task.spawn(function()
	local v4 = {
		["Cauliflower"] = {
			["SeedName"] = "Cauliflower Seed",
			["SeedRarity"] = "Rare",
			["StockChance"] = 1,
			["StockAmount"] = nil,
			["Price"] = 1300,
			["PurchaseID"] = 3312007044,
			["DisplayInShop"] = true,
			["ShowOdds"] = true,
			["LayoutOrder"] = 10,
			["ItemType"] = "Seed",
			["Stack"] = 1,
			["Description"] = "",
			["FallbackPrice"] = 135,
			["StockAmount"] = { 2, 4 }
		},
		["Rafflesia"] = {
			["SeedName"] = "Rafflesia Seed",
			["SeedRarity"] = "Legendary",
			["StockChance"] = 3,
			["StockAmount"] = nil,
			["Price"] = 3200,
			["PurchaseID"] = 3317729900,
			["DisplayInShop"] = true,
			["ShowOdds"] = true,
			["LayoutOrder"] = 20,
			["ItemType"] = "Seed",
			["Stack"] = 1,
			["Description"] = "",
			["FallbackPrice"] = 215,
			["StockAmount"] = { 1, 3 }
		},
		["Green Apple"] = {
			["SeedName"] = "Green Apple Seed",
			["SeedRarity"] = "Legendary",
			["StockChance"] = 12,
			["StockAmount"] = nil,
			["Price"] = 3500,
			["PurchaseID"] = 3312008833,
			["DisplayInShop"] = true,
			["ShowOdds"] = true,
			["LayoutOrder"] = 30,
			["ItemType"] = "Seed",
			["Stack"] = 1,
			["Description"] = "",
			["FallbackPrice"] = 399,
			["StockAmount"] = { 1, 1 }
		},
		["Avocado"] = {
			["SeedName"] = "Avocado Seed",
			["SeedRarity"] = "Legendary",
			["StockChance"] = 30,
			["StockAmount"] = nil,
			["Price"] = 5000,
			["PurchaseID"] = 3312011056,
			["DisplayInShop"] = true,
			["ShowOdds"] = true,
			["LayoutOrder"] = 40,
			["ItemType"] = "Seed",
			["Stack"] = 1,
			["Description"] = "",
			["FallbackPrice"] = 419,
			["StockAmount"] = { 1, 1 }
		},
		["Banana"] = {
			["SeedName"] = "Banana Seed",
			["SeedRarity"] = "Legendary",
			["StockChance"] = 16,
			["StockAmount"] = nil,
			["Price"] = 7000,
			["PurchaseID"] = 3269001250,
			["DisplayInShop"] = true,
			["ShowOdds"] = true,
			["LayoutOrder"] = 50,
			["ItemType"] = "Seed",
			["Stack"] = 1,
			["Description"] = "",
			["FallbackPrice"] = 459,
			["StockAmount"] = { 1, 1 }
		},
		["Pineapple"] = {
			["SeedName"] = "Pineapple Seed",
			["SeedRarity"] = "Mythical",
			["StockChance"] = 7,
			["StockAmount"] = nil,
			["Price"] = 7500,
			["PurchaseID"] = 3312005774,
			["DisplayInShop"] = true,
			["ShowOdds"] = true,
			["LayoutOrder"] = 60,
			["ItemType"] = "Seed",
			["Stack"] = 1,
			["Description"] = "",
			["FallbackPrice"] = 475,
			["StockAmount"] = { 1, 1 }
		},
		["Kiwi"] = {
			["SeedName"] = "Kiwi Seed",
			["SeedRarity"] = "Mythical",
			["StockChance"] = 50,
			["StockAmount"] = nil,
			["Price"] = 10000,
			["PurchaseID"] = 3312011732,
			["DisplayInShop"] = true,
			["ShowOdds"] = true,
			["LayoutOrder"] = 70,
			["ItemType"] = "Seed",
			["Stack"] = 1,
			["Description"] = "",
			["FallbackPrice"] = 529,
			["StockAmount"] = { 1, 1 }
		},
		["Bell Pepper"] = {
			["SeedName"] = "Bell Pepper Seed",
			["SeedRarity"] = "Mythical",
			["StockChance"] = 75,
			["StockAmount"] = nil,
			["Price"] = 55000,
			["PurchaseID"] = 3312012483,
			["DisplayInShop"] = true,
			["ShowOdds"] = true,
			["LayoutOrder"] = 80,
			["ItemType"] = "Seed",
			["Stack"] = 1,
			["Description"] = "",
			["FallbackPrice"] = 589,
			["StockAmount"] = { 1, 1 }
		},
		["Prickly Pear"] = {
			["SeedName"] = "Prickly Pear Seed",
			["SeedRarity"] = "Mythical",
			["StockChance"] = 100,
			["StockAmount"] = nil,
			["Price"] = 555000,
			["PurchaseID"] = 3312013208,
			["DisplayInShop"] = true,
			["ShowOdds"] = true,
			["LayoutOrder"] = 90,
			["ItemType"] = "Seed",
			["Stack"] = 1,
			["Description"] = "",
			["FallbackPrice"] = 599,
			["StockAmount"] = { 1, 1 }
		},
		["Loquat"] = {
			["SeedName"] = "Loquat Seed",
			["SeedRarity"] = "Divine",
			["StockChance"] = 120,
			["StockAmount"] = nil,
			["Price"] = 900000,
			["PurchaseID"] = 3312014286,
			["DisplayInShop"] = true,
			["ShowOdds"] = true,
			["LayoutOrder"] = 100,
			["ItemType"] = "Seed",
			["Stack"] = 1,
			["Description"] = "",
			["FallbackPrice"] = 629,
			["StockAmount"] = { 1, 1 }
		},
		["Feijoa"] = {
			["SeedName"] = "Feijoa Seed",
			["SeedRarity"] = "Divine",
			["StockChance"] = 140,
			["StockAmount"] = nil,
			["Price"] = 2750000,
			["PurchaseID"] = 3312013874,
			["DisplayInShop"] = true,
			["ShowOdds"] = true,
			["LayoutOrder"] = 110,
			["ItemType"] = "Seed",
			["Stack"] = 1,
			["Description"] = "",
			["FallbackPrice"] = 679,
			["StockAmount"] = { 1, 1 }
		},
		["Pitcher Plant"] = {
			["SeedName"] = "Pitcher Plant",
			["SeedRarity"] = "Divine",
			["StockChance"] = 220,
			["StockAmount"] = nil,
			["Price"] = 7500000,
			["PurchaseID"] = 3317730202,
			["DisplayInShop"] = true,
			["ShowOdds"] = true,
			["LayoutOrder"] = 120,
			["ItemType"] = "Seed",
			["Stack"] = 1,
			["Description"] = "",
			["FallbackPrice"] = 715,
			["StockAmount"] = { 1, 1 }
		}
	}
	EventShopData["Summer Seed Shop"] = v4

end)
function getnumberofsummerseeds()
	local t = {}
	for _, m in pairs(EventShopData["Summer Seed Shop"]) do
		table.insert(t,_)
	end
	return t
end

--workspace:WaitForChild("Interaction"):WaitForChild("UpdateItems"):WaitForChild("Summer Seed Stand"):WaitForChild("Summer Sarah"):WaitForChild("HumanoidRootPart"):WaitForChild("ProximityPrompt"):WaitForChild("SummerSeedShopNPC")
local summerseedshop = createCollapsibleSection("Summer Seed Shop",Events)
addMultiPicker("Select Summer Seed/s",summerseedshop,getnumberofsummerseeds(),states.selectedsummerseedshop,function(r)
	states.selectedsummerseedshop=r
	buysummerseed()
	saveSettings()
end)
addToggle("Auto Buy Selected Summer Seeds",summerseedshop,states.AutoBuySelectedSummerSeeds,function(r)
	states.AutoBuySelectedSummerSeeds=r
	buysummerseed()
	saveSettings()
end)
addToggle("Auto Buy All Summer Seeds",summerseedshop,states.AutoBuyAllSummerSeeds,function(r)
	states.AutoBuyAllSummerSeeds=r
	buysummerseed()
	saveSettings()
end)
--[[
v162:Connect(function()
	buysummerseed()
end)
]]
local m_SeedData={}
function getseedshopdata()
	local v3 = {
		["Carrot"] = {
			["Seed"] = nil,
			["StockChance"] = 1,
			["StockAmount"] = nil,
			["Price"] = 10,
			["PurchaseID"] = 3248692171,
			["GiftPurchaseID"] = 3269339926,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 10,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 7,
			["Seed"] = m_SeedData.Carrot,
			["StockAmount"] = { 5, 25 }
		},
		["Strawberry"] = {
			["Seed"] = nil,
			["StockChance"] = 1,
			["StockAmount"] = nil,
			["Price"] = 50,
			["PurchaseID"] = 3248695947,
			["GiftPurchaseID"] = 3269339924,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 20,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 21,
			["Seed"] = m_SeedData.Strawberry,
			["StockAmount"] = { 3, 6 }
		},
		["Blueberry"] = {
			["Seed"] = nil,
			["StockChance"] = 1,
			["StockAmount"] = nil,
			["Price"] = 400,
			["PurchaseID"] = 3248690960,
			["GiftPurchaseID"] = 3269339931,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 30,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 49,
			["Seed"] = m_SeedData.Blueberry,
			["StockAmount"] = { 1, 5 }
		},
		["Orange Tulip"] = {
			["Seed"] = nil,
			["StockChance"] = 3,
			["StockAmount"] = nil,
			["Price"] = 600,
			["PurchaseID"] = 3265927408,
			["GiftPurchaseID"] = 3269339925,
			["DisplayInShop"] = false,
			["LayoutOrder"] = 40,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 14,
			["Seed"] = m_SeedData["Orange Tulip"],
			["StockAmount"] = { 10, 25 }
		},
		["Buttercup"] = {
			["Seed"] = nil,
			["StockChance"] = 3,
			["StockAmount"] = nil,
			["Price"] = 600,
			["PurchaseID"] = 3445155701,
			["GiftPurchaseID"] = 3445174239,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 40,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 14,
			["Seed"] = m_SeedData.Buttercup,
			["StockAmount"] = { 10, 25 }
		},
		["Tomato"] = {
			["Seed"] = nil,
			["StockChance"] = 1,
			["StockAmount"] = nil,
			["Price"] = 800,
			["PurchaseID"] = 3248696942,
			["GiftPurchaseID"] = 3269339929,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 50,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 79,
			["Seed"] = m_SeedData.Tomato,
			["StockAmount"] = { 1, 3 }
		},
		["Corn"] = {
			["Seed"] = nil,
			["StockChance"] = 6,
			["StockAmount"] = nil,
			["Price"] = 1300,
			["PurchaseID"] = 3248692845,
			["GiftPurchaseID"] = 3269339919,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 80,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 135,
			["Seed"] = m_SeedData.Corn,
			["StockAmount"] = { 2, 4 }
		},
		["Daffodil"] = {
			["Seed"] = nil,
			["StockChance"] = 7,
			["StockAmount"] = nil,
			["Price"] = 1000,
			["PurchaseID"] = 3265927978,
			["GiftPurchaseID"] = 3269339921,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 90,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 19,
			["Seed"] = m_SeedData.Daffodil,
			["StockAmount"] = { 4, 7 }
		},
		["Watermelon"] = {
			["Seed"] = nil,
			["StockChance"] = 8,
			["StockAmount"] = nil,
			["Price"] = 2500,
			["PurchaseID"] = 3248697546,
			["GiftPurchaseID"] = 3269339904,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 100,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 195,
			["Seed"] = m_SeedData.Watermelon,
			["StockAmount"] = { 1, 5 }
		},
		["Pumpkin"] = {
			["Seed"] = nil,
			["StockChance"] = 10,
			["StockAmount"] = nil,
			["Price"] = 3000,
			["PurchaseID"] = 3248695199,
			["GiftPurchaseID"] = 3269339934,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 160,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 210,
			["Seed"] = m_SeedData.Pumpkin,
			["StockAmount"] = { 1, 3 }
		},
		["Apple"] = {
			["Seed"] = nil,
			["StockChance"] = 14,
			["StockAmount"] = nil,
			["Price"] = 3250,
			["PurchaseID"] = 3248716238,
			["GiftPurchaseID"] = 3269339923,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 170,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 375,
			["Seed"] = m_SeedData.Apple,
			["StockAmount"] = { 1, 1 }
		},
		["Bamboo"] = {
			["Seed"] = nil,
			["StockChance"] = 5,
			["StockAmount"] = nil,
			["Price"] = 4000,
			["PurchaseID"] = 3261009117,
			["GiftPurchaseID"] = 3269339922,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 180,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 99,
			["Seed"] = m_SeedData.Bamboo,
			["StockAmount"] = { 10, 20 }
		},
		["Coconut"] = {
			["Seed"] = nil,
			["StockChance"] = 20,
			["StockAmount"] = nil,
			["Price"] = 6000,
			["PurchaseID"] = 3248744789,
			["GiftPurchaseID"] = 3269339918,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 190,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 435,
			["Seed"] = m_SeedData.Coconut,
			["StockAmount"] = { 1, 1 }
		},
		["Cactus"] = {
			["Seed"] = nil,
			["StockChance"] = 30,
			["StockAmount"] = nil,
			["Price"] = 15000,
			["PurchaseID"] = 3260940714,
			["GiftPurchaseID"] = 3269339920,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 200,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 497,
			["Seed"] = m_SeedData.Cactus,
			["StockAmount"] = { 1, 5 }
		},
		["Dragon Fruit"] = {
			["Seed"] = nil,
			["StockChance"] = 50,
			["StockAmount"] = nil,
			["Price"] = 50000,
			["PurchaseID"] = 3253012192,
			["GiftPurchaseID"] = 3269339909,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 210,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 597,
			["Seed"] = m_SeedData["Dragon Fruit"],
			["StockAmount"] = { 1, 1 }
		},
		["Mango"] = {
			["Seed"] = nil,
			["StockChance"] = 80,
			["StockAmount"] = nil,
			["Price"] = 100000,
			["PurchaseID"] = 3259333414,
			["GiftPurchaseID"] = 3269339912,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 220,
			["GrowthTime"] = 2,
			["FallbackPrice"] = 580,
			["RebirthRequirement"] = 1,
			["Seed"] = m_SeedData.Mango,
			["StockAmount"] = { 1, 1 }
		},
		["Grape"] = {
			["Seed"] = nil,
			["StockChance"] = 100,
			["StockAmount"] = nil,
			["Price"] = 850000,
			["PurchaseID"] = 3261068725,
			["GiftPurchaseID"] = 3269339905,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 250,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 599,
			["RebirthRequirement"] = 1,
			["Seed"] = m_SeedData.Grape,
			["StockAmount"] = { 1, 1 }
		},
		["Mushroom"] = {
			["Seed"] = nil,
			["StockChance"] = 120,
			["StockAmount"] = nil,
			["Price"] = 150000,
			["PurchaseID"] = 3273973729,
			["GiftPurchaseID"] = 3273973524,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 260,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 249,
			["RebirthRequirement"] = 1,
			["Seed"] = m_SeedData.Mushroom,
			["StockAmount"] = { 13, 25 }
		},
		["Pepper"] = {
			["Seed"] = nil,
			["StockChance"] = 140,
			["StockAmount"] = nil,
			["Price"] = 1000000,
			["PurchaseID"] = 3277675404,
			["GiftPurchaseID"] = 3277675837,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 270,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 629,
			["RebirthRequirement"] = 1,
			["Seed"] = m_SeedData.Pepper,
			["StockAmount"] = { 1, 1 }
		},
		["Cacao"] = {
			["Seed"] = nil,
			["StockChance"] = 160,
			["StockAmount"] = nil,
			["Price"] = 2500000,
			["PurchaseID"] = 3282870834,
			["GiftPurchaseID"] = 3282871246,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 280,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 679,
			["RebirthRequirement"] = 1,
			["Seed"] = m_SeedData.Cacao,
			["StockAmount"] = { 1, 1 }
		},
		["Sunflower"] = {
			["Seed"] = nil,
			["StockChance"] = 180,
			["StockAmount"] = nil,
			["Price"] = 5555555,
			["PurchaseID"] = 3455804869,
			["GiftPurchaseID"] = 3455805368,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 285,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 699,
			["RebirthRequirement"] = 1,
			["Seed"] = m_SeedData.Sunflower,
			["StockAmount"] = { 1, 1 }
		},
		["Beanstalk"] = {
			["Seed"] = nil,
			["StockChance"] = 210,
			["StockAmount"] = nil,
			["Price"] = 10000000,
			["PurchaseID"] = 3284390402,
			["GiftPurchaseID"] = 3284390954,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 290,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 715,
			["RebirthRequirement"] = 1,
			["Seed"] = m_SeedData.Beanstalk,
			["StockAmount"] = { 1, 1 }
		},
		["Ember Lily"] = {
			["Seed"] = nil,
			["StockChance"] = 240,
			["StockAmount"] = nil,
			["Price"] = 15000000,
			["PurchaseID"] = 3300984139,
			["GiftPurchaseID"] = 3300985820,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 300,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 779,
			["RebirthRequirement"] = 2,
			["Seed"] = m_SeedData["Ember Lily"],
			["StockAmount"] = { 1, 1 }
		},
		["Sugar Apple"] = {
			["Seed"] = nil,
			["StockChance"] = 290,
			["StockAmount"] = nil,
			["Price"] = 25000000,
			["PurchaseID"] = 3304968889,
			["GiftPurchaseID"] = 3304969010,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 310,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 819,
			["RebirthRequirement"] = 2,
			["Seed"] = m_SeedData["Sugar Apple"],
			["StockAmount"] = { 1, 1 }
		},
		["Burning Bud"] = {
			["Seed"] = nil,
			["StockChance"] = 340,
			["StockAmount"] = nil,
			["Price"] = 40000000,
			["PurchaseID"] = 3316826714,
			["GiftPurchaseID"] = 3316827012,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 320,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 915,
			["RebirthRequirement"] = 2,
			["Seed"] = m_SeedData["Burning Bud"],
			["StockAmount"] = { 1, 1 }
		},
		["Giant Pinecone"] = {
			["Seed"] = nil,
			["StockChance"] = 380,
			["StockAmount"] = nil,
			["Price"] = 55000000,
			["PurchaseID"] = 3330562080,
			["GiftPurchaseID"] = 3330562261,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 350,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 929,
			["RebirthRequirement"] = 2,
			["Seed"] = m_SeedData["Giant Pinecone"],
			["StockAmount"] = { 1, 1 }
		},
		["Elder Strawberry"] = {
			["Seed"] = nil,
			["StockChance"] = 405,
			["StockAmount"] = nil,
			["Price"] = 70000000,
			["PurchaseID"] = 3345148119,
			["GiftPurchaseID"] = 3345148525,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 360,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 957,
			["RebirthRequirement"] = 2,
			["Seed"] = m_SeedData["Elder Strawberry"],
			["StockAmount"] = { 1, 1 }
		},
		["Romanesco"] = {
			["Seed"] = nil,
			["StockChance"] = 440,
			["StockAmount"] = nil,
			["Price"] = 10000000000,
			["PurchaseID"] = 3372004188,
			["GiftPurchaseID"] = 3372004716,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 370,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 987,
			["RebirthRequirement"] = 3,
			["Seed"] = m_SeedData.Romanesco,
			["StockAmount"] = { 1, 1 }
		},
		["Crimson Thorn"] = {
			["Seed"] = nil,
			["StockChance"] = 777,
			["StockAmount"] = nil,
			["Price"] = 10000000000000,
			["PurchaseID"] = 3414035789,
			["GiftPurchaseID"] = 3414037165,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 380,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 1149,
			["RebirthRequirement"] = 3,
			["Seed"] = m_SeedData["Crimson Thorn"],
			["StockAmount"] = { 1, 1 }
		},
		["Zebrazinkle"] = {
			["Seed"] = nil,
			["StockChance"] = 1000,
			["StockAmount"] = nil,
			["Price"] = 200000000000000,
			["PurchaseID"] = 3445262332,
			["GiftPurchaseID"] = 3445262531,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 390,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 1320,
			["RebirthRequirement"] = 3,
			["Seed"] = m_SeedData.Zebrazinkle,
			["StockAmount"] = { 1, 1 }
		},
		["Octobloom"] = {
			["Seed"] = nil,
			["StockChance"] = 1300,
			["StockAmount"] = nil,
			["Price"] = 500000000000000,
			["PurchaseID"] = 3461239818,
			["GiftPurchaseID"] = 3461241465,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 400,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 1320,
			["RebirthRequirement"] = 3,
			["IsLimited"] = false,
			["Seed"] = m_SeedData.Octobloom,
			["StockAmount"] = { 1, 1 }
		},
		["Alien Apple"] = {
			["Seed"] = nil,
			["StockChance"] = 1000,
			["StockAmount"] = nil,
			["Price"] = 1000000000000000,
			["PurchaseID"] = 3546475721,
			["GiftPurchaseID"] = 3546475861,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 402,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 1700,
			["RebirthRequirement"] = 3,
			["Seed"] = m_SeedData["Alien Apple"],
			["StockAmount"] = { 1, 1 }
		},
		["Firefly Spiral"] = {
			["Seed"] = nil,
			["StockChance"] = 700,
			["StockAmount"] = nil,
			["Price"] = 2000000000000,
			["PurchaseID"] = 3602742364,
			["GiftPurchaseID"] = 3602742410,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 412,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 1599,
			["Description"] = "PLANT ABILITY: Every 5 minutes, mutates a nearby fruit with 1 of 5 <font color=\"#FFA600\">fire-based</font> mutations!",
			["IsLimited"] = true,
			["Seed"] = m_SeedData["Firefly Spiral"],
			["StockAmount"] = { 1, 1 }
		},
		["Tiki Totem"] = {
			["Seed"] = nil,
			["StockChance"] = 700,
			["StockAmount"] = nil,
			["Price"] = 2500000000000,
			["PurchaseID"] = 3607717910,
			["GiftPurchaseID"] = 3607717935,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 414,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 1599,
			["Description"] = "PLANT ABILITY: Every 10 minutes, mutates a nearby fruit with the <font color=\"#2358D3\">Tidal</font> mutation!",
			["IsLimited"] = true,
			["Seed"] = m_SeedData["Tiki Totem"],
			["StockAmount"] = { 1, 1 }
		},
		["Broccoli"] = {
			["Seed"] = nil,
			["StockChance"] = 1,
			["StockAmount"] = nil,
			["Price"] = 2,
			["PurchaseID"] = 3388363071,
			["GiftPurchaseID"] = 3388448748,
			["SpecialCurrencyType"] = "GardenCoins",
			["DisplayInShop"] = true,
			["LayoutOrder"] = 10,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 768,
			["Seed"] = m_SeedData.Broccoli,
			["StockAmount"] = { 1, 1 }
		},
		["Potato"] = {
			["Seed"] = nil,
			["StockChance"] = 2,
			["StockAmount"] = nil,
			["Price"] = 3,
			["PurchaseID"] = 3388363390,
			["GiftPurchaseID"] = 3388449849,
			["DisplayInShop"] = true,
			["SpecialCurrencyType"] = "GardenCoins",
			["LayoutOrder"] = 20,
			["GrowthTime"] = 1,
			["FallbackPrice"] = 839,
			["Seed"] = m_SeedData.Potato,
			["StockAmount"] = { 1, 1 }
		}
	}
	local v4 = {
		["Seed"] = nil,
		["StockChance"] = 5,
		["StockAmount"] = nil,
		["Price"] = 6,
		["PurchaseID"] = 3388360759,
		["GiftPurchaseID"] = 3388450348,
		["DisplayInShop"] = true,
		["SpecialCurrencyType"] = "GardenCoins",
		["LayoutOrder"] = 30,
		["GrowthTime"] = 1,
		["FallbackPrice"] = 897,
		["LevelLocks"] = nil,
		["Seed"] = m_SeedData["Brussels Sprout"],
		["StockAmount"] = { 1, 1 },
		["LevelLocks"] = {
			["Sam"] = 2
		}
	}
	v3["Brussels Sprout"] = v4
	local v5 = {
		["Seed"] = nil,
		["StockChance"] = 10,
		["StockAmount"] = nil,
		["Price"] = 7,
		["PurchaseID"] = 3388359799,
		["GiftPurchaseID"] = 3388451065,
		["SpecialCurrencyType"] = "GardenCoins",
		["DisplayInShop"] = true,
		["LayoutOrder"] = 40,
		["GrowthTime"] = 1,
		["FallbackPrice"] = 939,
		["LevelLocks"] = nil,
		["Seed"] = m_SeedData.Cocomango,
		["StockAmount"] = { 1, 1 },
		["LevelLocks"] = {
			["Sam"] = 3
		}
	}
	v3.Cocomango = v5
	return v3
end
function getgearshopdata()
	-- Decompiled with Medal

	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local m_GearData ={}
	local v3 = {
		["RefreshTime"] = 300,
		["Gear"] = nil
	}
	local v4 = {
		["Watering Can"] = {
			["Gear"] = nil,
			["StockChance"] = 1,
			["StockAmount"] = nil,
			["Price"] = 50000,
			["PurchaseID"] = 3260229242,
			["GiftPurchaseID"] = 3269349334,
			["LayoutOrder"] = 1,
			["FallbackPrice"] = 39,
			["Gear"] = m_GearData["Watering Can"],
			["StockAmount"] = { 1, 3 }
		},
		["Trading Ticket"] = {
			["Gear"] = nil,
			["StockChance"] = 1,
			["StockAmount"] = nil,
			["Price"] = 100000,
			["PurchaseID"] = 3352931398,
			["GiftPurchaseID"] = 3352931957,
			["DisplayInShop"] = true,
			["FallbackPrice"] = 19,
			["LayoutOrder"] = 1000,
			["RebirthRequirement"] = 3,
			["Gear"] = m_GearData["Trading Ticket"],
			["StockAmount"] = { 1, 2 }
		},
		["Trowel"] = {
			["Gear"] = nil,
			["StockChance"] = 1,
			["StockAmount"] = nil,
			["Price"] = 100000,
			["PurchaseID"] = 3265946561,
			["Stack"] = 5,
			["DisplayInShop"] = true,
			["LayoutOrder"] = 25,
			["FallbackPrice"] = 49,
			["Gear"] = m_GearData.Trowel,
			["StockAmount"] = { 1, 3 }
		},
		["Recall Wrench"] = {
			["Gear"] = nil,
			["StockChance"] = 1,
			["StockAmount"] = nil,
			["Price"] = 150000,
			["PurchaseID"] = 3282918403,
			["GiftPurchaseID"] = 3282918955,
			["LayoutOrder"] = 30,
			["GearDescription"] = "Teleports to Gear Shop. 5 uses",
			["FallbackPrice"] = 59,
			["Gear"] = m_GearData["Recall Wrench"],
			["StockAmount"] = { 1, 3 }
		},
		["Basic Sprinkler"] = {
			["Gear"] = nil,
			["StockChance"] = 3,
			["StockAmount"] = nil,
			["Price"] = 25000,
			["PurchaseID"] = 3265889601,
			["GiftPurchaseID"] = 3269349445,
			["LayoutOrder"] = 2,
			["FallbackPrice"] = 79,
			["Gear"] = m_GearData["Basic Sprinkler"],
			["StockAmount"] = { 1, 3 }
		},
		["Advanced Sprinkler"] = {
			["Gear"] = nil,
			["StockChance"] = 7,
			["StockAmount"] = nil,
			["Price"] = 50000,
			["PurchaseID"] = 3265889751,
			["GiftPurchaseID"] = 3269349768,
			["LayoutOrder"] = 3,
			["FallbackPrice"] = 99,
			["Gear"] = m_GearData["Advanced Sprinkler"],
			["StockAmount"] = { 1, 2 }
		},
		["Medium Toy"] = {
			["Gear"] = nil,
			["StockChance"] = 50,
			["StockAmount"] = nil,
			["Price"] = 4000000,
			["PurchaseID"] = 3329526686,
			["GiftPurchaseID"] = 3329530133,
			["LayoutOrder"] = 52,
			["FallbackPrice"] = 189,
			["RebirthRequirement"] = 3,
			["Gear"] = m_GearData["Medium Toy"],
			["StockAmount"] = { 1, 2 }
		},
		["Pet Name Reroller"] = {
			["Gear"] = nil,
			["StockChance"] = 1,
			["StockAmount"] = nil,
			["Price"] = 10000000,
			["PurchaseID"] = 3394263188,
			["LayoutOrder"] = 54,
			["FallbackPrice"] = 49,
			["RebirthRequirement"] = 3,
			["Gear"] = m_GearData["Pet Name Reroller"],
			["StockAmount"] = { 1, 10 }
		},
		["Pet Lead"] = {
			["Gear"] = nil,
			["StockChance"] = 25,
			["StockAmount"] = nil,
			["Price"] = 20000000,
			["PurchaseID"] = 3394262674,
			["LayoutOrder"] = 56,
			["FallbackPrice"] = 99,
			["RebirthRequirement"] = 3,
			["Gear"] = m_GearData["Pet Lead"],
			["StockAmount"] = { 1, 2 }
		},
		["Medium Treat"] = {
			["Gear"] = nil,
			["StockChance"] = 50,
			["StockAmount"] = nil,
			["Price"] = 4000000,
			["PurchaseID"] = 3329527365,
			["GiftPurchaseID"] = 3329529928,
			["LayoutOrder"] = 58,
			["FallbackPrice"] = 119,
			["RebirthRequirement"] = 3,
			["Gear"] = m_GearData["Medium Treat"],
			["StockAmount"] = { 1, 2 }
		},
		["Godly Sprinkler"] = {
			["Gear"] = nil,
			["StockChance"] = 11,
			["StockAmount"] = nil,
			["Price"] = 120000,
			["PurchaseID"] = 3265889948,
			["GiftPurchaseID"] = 3269349908,
			["LayoutOrder"] = 4,
			["FallbackPrice"] = 149,
			["Gear"] = m_GearData["Godly Sprinkler"],
			["StockAmount"] = { 1, 1 }
		},
		["Magnifying Glass"] = {
			["Gear"] = nil,
			["StockChance"] = 3,
			["StockAmount"] = nil,
			["Price"] = 10000000,
			["PurchaseID"] = 3316261725,
			["GiftPurchaseID"] = 3317955209,
			["LayoutOrder"] = 80,
			["FallbackPrice"] = 99,
			["Gear"] = m_GearData["Magnifying Glass"],
			["StockAmount"] = { 1, 1 }
		},
		["Master Sprinkler"] = {
			["Gear"] = nil,
			["StockChance"] = 100,
			["StockAmount"] = nil,
			["Price"] = 10000000,
			["PurchaseID"] = 3267580365,
			["GiftPurchaseID"] = 3269350167,
			["LayoutOrder"] = 5,
			["FallbackPrice"] = 199,
			["RebirthRequirement"] = 4,
			["Gear"] = m_GearData["Master Sprinkler"],
			["StockAmount"] = { 1, 1 }
		},
		["Cleaning Spray"] = {
			["Gear"] = nil,
			["StockChance"] = 3,
			["StockAmount"] = nil,
			["Price"] = 15000000,
			["PurchaseID"] = 3306767043,
			["GiftPurchaseID"] = 3306767451,
			["LayoutOrder"] = 110,
			["FallbackPrice"] = 139,
			["Gear"] = m_GearData["Cleaning Spray"],
			["StockAmount"] = { 1, 2 }
		},
		["Favorite Tool"] = {
			["Gear"] = nil,
			["GearRarity"] = "Divine",
			["StockChance"] = 1,
			["StockAmount"] = nil,
			["Price"] = 20000000,
			["PurchaseID"] = 3281679093,
			["GiftPurchaseID"] = 3281679185,
			["LayoutOrder"] = 120,
			["FallbackPrice"] = 119,
			["Gear"] = m_GearData["Favorite Tool"],
			["StockAmount"] = { 1, 3 }
		},
		["Harvest Tool"] = {
			["Gear"] = nil,
			["StockChance"] = 1,
			["StockAmount"] = nil,
			["Price"] = 30000000,
			["PurchaseID"] = 3286038236,
			["GiftPurchaseID"] = 3286038078,
			["LayoutOrder"] = 130,
			["FallbackPrice"] = 149,
			["Gear"] = m_GearData["Harvest Tool"],
			["StockAmount"] = { 1, 3 }
		},
		["Friendship Pot"] = {
			["Gear"] = nil,
			["StockChance"] = 50,
			["StockAmount"] = nil,
			["Price"] = 15000000,
			["PurchaseID"] = 3301473650,
			["GiftPurchaseID"] = 3301474767,
			["LayoutOrder"] = 140,
			["FallbackPrice"] = 39,
			["Gear"] = m_GearData["Friendship Pot"],
			["StockAmount"] = { 1, 1 }
		},
		["Grandmaster Sprinkler"] = {
			["Gear"] = nil,
			["StockChance"] = 300,
			["StockAmount"] = nil,
			["Price"] = 1000000000,
			["PurchaseID"] = 3354130076,
			["GiftPurchaseID"] = 3354131020,
			["LayoutOrder"] = 6,
			["RebirthRequirement"] = 5,
			["FallbackPrice"] = 279,
			["Gear"] = m_GearData["Grandmaster Sprinkler"],
			["StockAmount"] = { 1, 1 }
		},
		["Levelup Lollipop"] = {
			["Gear"] = nil,
			["StockChance"] = 300,
			["StockAmount"] = nil,
			["Price"] = 10000000000,
			["PurchaseID"] = 3329528135,
			["GiftPurchaseID"] = 3329530334,
			["LayoutOrder"] = 170,
			["RebirthRequirement"] = 3,
			["FallbackPrice"] = 79,
			["Gear"] = m_GearData["Levelup Lollipop"],
			["StockAmount"] = { 1, 2 }
		},
		["Cleansing Pet Shard"] = {
			["Gear"] = nil,
			["StockChance"] = 12,
			["StockAmount"] = nil,
			["Price"] = 30000000,
			["PurchaseID"] = 3379245220,
			["GiftPurchaseID"] = 3379255032,
			["LayoutOrder"] = 115,
			["FallbackPrice"] = 139,
			["RebirthRequirement"] = 3,
			["Gear"] = m_GearData["Cleansing Pet Shard"],
			["StockAmount"] = { 1, 1 }
		}
	}
	v3.Gear = v4
	return v3

end

function geteggshopdata()
	-- Decompiled with Medal

	return {
		["Common Egg"] = {
			["EggName"] = "Common Egg",
			["EggRarity"] = "Common",
			["StockChance"] = 1,
			["Price"] = 50000,
			["PurchaseID"] = 3276346455,
			["GiftPurchaseID"] = 3331486819,
			["LayoutOrder"] = 10,
			["PetEggDescription"] = "",
			["FallbackPrice"] = 19
		},
		["Uncommon Egg"] = {
			["EggName"] = "Uncommon Egg",
			["EggRarity"] = "Uncommon",
			["StockChance"] = 6,
			["Price"] = 150000,
			["PurchaseID"] = 3276346509,
			["GiftPurchaseID"] = 3376050257,
			["LayoutOrder"] = 15,
			["PetEggDescription"] = "",
			["FallbackPrice"] = 39
		},
		["Rare Egg"] = {
			["EggName"] = "Rare Egg",
			["EggRarity"] = "Rare",
			["StockChance"] = 20,
			["Price"] = 600000,
			["PurchaseID"] = 3276346557,
			["GiftPurchaseID"] = 3376050938,
			["LayoutOrder"] = 20,
			["PetEggDescription"] = "",
			["FallbackPrice"] = 89
		},
		["Legendary Egg"] = {
			["EggName"] = "Legendary Egg",
			["EggRarity"] = "Legendary",
			["StockChance"] = 50,
			["Price"] = 3000000,
			["PurchaseID"] = 3276346676,
			["GiftPurchaseID"] = 3376048526,
			["LayoutOrder"] = 25,
			["PetEggDescription"] = "",
			["FallbackPrice"] = 129
		},
		["Mythical Egg"] = {
			["EggName"] = "Mythical Egg",
			["EggRarity"] = "Mythical",
			["StockChance"] = 70,
			["Price"] = 8000000,
			["PurchaseID"] = 3286560171,
			["GiftPurchaseID"] = 3362615399,
			["LayoutOrder"] = 35,
			["PetEggDescription"] = "",
			["FallbackPrice"] = 119
		},
		["Bug Egg"] = {
			["EggName"] = "Bug Egg",
			["EggRarity"] = "Divine",
			["StockChance"] = 100,
			["Price"] = 50000000,
			["PurchaseID"] = 3277000452,
			["GiftPurchaseID"] = 3362615986,
			["LayoutOrder"] = 50,
			["PetEggDescription"] = "",
			["FallbackPrice"] = 149,
			["RebirthRequirement"] = 3
		},
		["Jungle Egg"] = {
			["EggName"] = "Jungle Egg",
			["EggRarity"] = "Divine",
			["StockChance"] = 120,
			["Price"] = 60000000,
			["PurchaseID"] = 3414586855,
			["GiftPurchaseID"] = 3414587148,
			["LayoutOrder"] = 60,
			["PetEggDescription"] = "",
			["FallbackPrice"] = 149,
			["RebirthRequirement"] = 2
		}
	}

end
local seedshopdata=getseedshopdata()
local gearshopdata=getgearshopdata()
local eggshopdata=geteggshopdata()
function getnumberofseeds()
	local t= {}
	for az5,as2 in pairs(seedshopdata) do
		table.insert(t,az5)
	end
	return t
end
function getnumberofgears()
	local t= {}
	for az5,as2 in pairs(gearshopdata.Gear) do
		table.insert(t,az5)
	end
	return t 
end
function getnumberofeggs()
	local t= {}
	for az5,as2 in pairs(eggshopdata) do
		table.insert(t,az5)
	end
	return t
end
function startbuy()
	for v, n in pairs(game:GetService("Players").LocalPlayer.PlayerGui.Seed_Shop.Frame.ScrollingFrame:GetChildren()) do
		if not n.Name:find("_Padding") and #n:GetChildren()>0 then
			local Main_Frame=n:FindFirstChild("Main_Frame")
			if Main_Frame then
				local Stock = Main_Frame:FindFirstChild("Stock_Text")
				if Stock then
												--[[
												Stock:GetPropertyChangedSignal("Text"):Connect(function()
													local rt=""
													for i=1,#Stock.Text,1 do
														local kstock=string.sub(Stock.Text,i,i)
														if tonumber(kstock) then
															rt=rt..kstock

														end
													end
													if rt then
														for _=1,tonumber(rt),1 do
															game:GetService("ReplicatedStorage").GameEvents.BuySeedStock:FireServer("Shop",n.Name)
														end
													end
												end)
											]]
					local rt=""
					
					for i=1,#Stock.Text,1 do
						local kstock=string.sub(string.split(Stock.Text," ")[1],i,i)
						if tonumber(kstock) then
							rt=rt..kstock

						end
					end
					if rt then
					if states.AutoBuyAllSeeds then
						
						for _=1,tonumber(rt),1 do
							

							game:GetService("ReplicatedStorage").GameEvents.BuySeedStock:FireServer("Shop",n.Name)

						end


					elseif states.AutoBuySelectedSeeds==true then
						
if states.AutoBuySelectedSeeds and table.find(states.AutoBuyMultiSeeds,n.Name) then
						for _=1,tonumber(rt),1 do
						
							game:GetService("ReplicatedStorage").GameEvents.BuySeedStock:FireServer("Shop",n.Name)

						end
						end
							end
					end
				end
			end
		end
	end	
end
startbuy()
function buyoldseed(opdata)
	if opdata.SeedStock.Stocks then
		if states.AutoBuyAllSeeds then
			--			for rr5,tt5 in pairs()
			for ll , ii in pairs(opdata.SeedStock.Stocks) do

				for kj=1,ii.Stock do
					local args = {
						"Shop",
						ll
					}

					game:GetService("ReplicatedStorage").GameEvents.BuySeedStock:FireServer(unpack(args))

				end

			end 



		elseif states.AutoBuyMultiSeeds and states.AutoBuySelectedSeeds then
			--			for rr5,tt5 in pairs()
			for ll , ii in pairs(opdata.SeedStock.Stocks) do
				if table.find(states.AutoBuyMultiSeeds,ll) then
					for kj=1,ii.Stock do
						local args = {
							"Shop",
							ll
						}

						game:GetService("ReplicatedStorage").GameEvents.BuySeedStock:FireServer(unpack(args))

					end
				end

			end 

		end
	end	
end

function buyseed(opdata)
	if opdata then
		if states.AutoBuyAllSeeds then
			--			for rr5,tt5 in pairs()
			for ll , ii in pairs(opdata) do

				for kj=1,ii.Stock do
					local args = {
						"Shop",
						ll
					}

					game:GetService("ReplicatedStorage").GameEvents.BuySeedStock:FireServer(unpack(args))

				end

			end 



		elseif states.AutoBuyMultiSeeds and states.AutoBuySelectedSeeds then
			--			for rr5,tt5 in pairs()
			for ll , ii in pairs(opdata) do
				if table.find(states.AutoBuyMultiSeeds,ll) then
					for kj=1,ii.Stock do
						local args = {
							"Shop",
							ll
						}

						game:GetService("ReplicatedStorage").GameEvents.BuySeedStock:FireServer(unpack(args))

					end
				end

			end 

		end
	end	
end
function startbuygears()
	for v, n in pairs(game:GetService("Players").LocalPlayer.PlayerGui.Gear_Shop.Frame.ScrollingFrame:GetChildren()) do
		if not n.Name:find("_Padding") and #n:GetChildren()>0 then
			local Main_Frame=n:FindFirstChild("Main_Frame")
			if Main_Frame then
				local Stock = Main_Frame:FindFirstChild("Stock_Text")
				if Stock then
					if states.AutoBuyAllGear then
					local rt=""
					for i=1,#Stock.Text,1 do
						local kstock=string.sub(Stock.Text,i,i)
						if tonumber(kstock) then
							rt=rt..kstock

						end
					end
					if rt then
						for _=1,tonumber(rt),1 do
							game:GetService("ReplicatedStorage").GameEvents.BuyGearStock:FireServer(n.Name)
						end
					end
					elseif states.AutoBuyMultiGears and states.AutoBuySelectedGears then
						if table.find(states.AutoBuyMultiGears,n.Name) then
							local rt=""
							for i=1,#Stock.Text,1 do
								local kstock=string.sub(Stock.Text,i,i)
								if tonumber(kstock) then
									rt=rt..kstock

								end
							end
						end
						end
					end	
					end

			end
		end
	end

startbuygears()
for v, n in pairs(game:GetService("Players").LocalPlayer.PlayerGui.Gear_Shop.Frame.ScrollingFrame:GetChildren()) do
	if not n.Name:find("_Padding") and #n:GetChildren()>0 then
		local Main_Frame=n:FindFirstChild("Main_Frame")
		if Main_Frame then
			local Stock = Main_Frame:FindFirstChild("Stock_Text")
			if Stock then

				Stock:GetPropertyChangedSignal("Text"):Connect(function()
					if states.AutoBuyAllGear then
						local rt=""
						for i=1,#Stock.Text,1 do
							local kstock=string.sub(Stock.Text,i,i)
							if tonumber(kstock) then
								rt=rt..kstock

							end
						end
						if rt then
							for _=1,tonumber(rt),1 do
								game:GetService("ReplicatedStorage").GameEvents.BuyGearStock:FireServer(n.Name)
							end
						end
					elseif states.AutoBuyMultiGears and states.AutoBuySelectedGears then
					if table.find(states.AutoBuyMultiGears,n.Name) then
						local rt=""
						for i=1,#Stock.Text,1 do
							local kstock=string.sub(Stock.Text,i,i)
							if tonumber(kstock) then
								rt=rt..kstock
							end
						end
							if rt then
								for _=1,tonumber(rt),1 do
									game:GetService("ReplicatedStorage").GameEvents.BuyGearStock:FireServer(n.Name)
								end
							end

					end
					
						
					end
				end)


			end
		end
	end
end
game:GetService("ReplicatedStorage").GameEvents.DataStream.OnClientEvent:Connect(function(v, r, l)
	if type(l) == "table" then
		local isSeedShopRestock = false
		local r59 = nil
		local isGearShopRestock = false
		local r60 = nil
		local isTravelingMerchantShopRestock = false
		local r61 = nil
		for _, dataPair in pairs(l) do
			if type(dataPair) == "table" and type(dataPair[1]) == "string" then
				local path = dataPair[1]
				if string.find(path, "SeedStocks/Shop/Stocks") then
					
			r59=dataPair[2]
			isSeedShopRestock = true
				elseif string.find(path, "GearStocks/Shop/Stocks") then
					r60=dataPair[2]
					isGearShopRestock = true
				elseif string.find(path,"") then
					
				end
				
				
			end
		end

		if isSeedShopRestock and r59 then
			buyseed(r59)
		end
	end
end)
--[[
task.spawn(function()


	local DataOffsetSeed=m_DataService:GetPathSignal("SeedStocks/@")
	if DataOffsetSeed then

		DataOffsetSeed:Connect(function()
			print("Changed Seed")
			local opdata=	m_DataService:GetData()
			buyseed(opdata)
			buyoldseed(opdata)
		end)
	end
end)
]]
--[[

local currentdata =GetData()
buyoldseed(currentdata)
buyseed(currentdata)
]]

local Shop = createTab("Shop", tabContainer, containerHolder)
local seedshop=createCollapsibleSection("Auto Buy Seed Shop",Shop)

addMultiPicker("Select Seed/s",seedshop,getnumberofseeds(),states.AutoBuyMultiSeeds,function(v)
	states.AutoBuyMultiSeeds=v
	startbuy()
--	buyoldseed(GetData())
--	buyseed(GetData())
	saveSettings()
end)
addToggle("Auto Buy Selected Seeds [Seed Shop]",seedshop,states.AutoBuySelectedSeeds,function(v)
	states.AutoBuySelectedSeeds = v
	startbuy()
--	buyoldseed(GetData())
--	buyseed(GetData())
	saveSettings()
end)
addToggle("Auto Buy ALL Seeds [Seed Shop]",seedshop,states.AutoBuyAllSeeds,function(v)
	states.AutoBuyAllSeeds = v
	startbuy()
--	buyoldseed(GetData())
--	buyseed(GetData())
	saveSettings()
end)
function buygear(opdata)
	if opdata then
		if states.AutoBuyAllGear then
			--			for rr5,tt5 in pairs()
			for ll , ii in pairs(opdata) do
				for kj=1,ii.Stock do
					local args = {
						ll
					}
					game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("BuyGearStock"):FireServer(unpack(args))

				end

			end 



		elseif states.AutoBuySelectedGear and states.AutoBuyMultiGears then
			--			for rr5,tt5 in pairs()
			for ll , ii in pairs(opdata) do
				if table.find(states.AutoBuyMultiGears,ll) then
					for kj=1,ii.Stock do
						local args = {
							ll
						}
						game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("BuyGearStock"):FireServer(unpack(args))

					end
				end

			end 

		end
	end	
end










function buyegg(opdata)
	if opdata.PetEggStock.Stocks then
		if states.AutoBuyAllEgg then
			--			for rr5,tt5 in pairs()
			for ll , ii in pairs(opdata.PetEggStock.Stocks) do
				for kj=1,ii.Stock do
					local args = {
						ii.EggName
					}

					game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("BuyPetEgg"):FireServer(unpack(args))

				end

			end 



		elseif states.AutoBuySelectedEgg and states.AutoBuyMultiEggs then
			--			for rr5,tt5 in pairs()
			for ll , ii in pairs(opdata.PetEggStock.Stocks) do
				if table.find(states.AutoBuyMultiEggs,ii.EggName) then
					for kj=1,ii.Stock do
						local args = {
							ii.EggName
						}

						game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("BuyPetEgg"):FireServer(unpack(args))

					end
				end

			end 

		end
	end	
end
local gearshop = createCollapsibleSection("Auto Buy Gear Shop",Shop)
addMultiPicker("Select Gear/s",gearshop,getnumberofgears(),states.AutoBuyMultiGears,function(v)
	states.AutoBuyMultiGears=v
	startbuygears()
	--buygear(GetData())
	saveSettings()
end)

addToggle("Auto Buy Selected Gear [Gear Shop]",gearshop,states.AutoBuySelectedGear,function(v)
	states.AutoBuySelectedGear = v
	startbuygears()
	--buygear(GetData())
	saveSettings()
end)
addToggle("Auto Buy ALL Gear [Gear Shop]",gearshop,states.AutoBuyAllGear,function(v)
	states.AutoBuyAllGear = v
	startbuygears()
	--buygear(GetData())
	saveSettings()
end)
--[[

local DataOffsetGear=m_DataService:GetPathSignal("GearStock")
if DataOffsetGear then
	DataOffsetGear:Connect(function()
		local opdata=	m_DataService:GetData()

		buygear(opdata)
	end)
end
local currentdata =GetData()
buygear(currentdata)
]]



--[[

local DataOffsetEgg=m_DataService:GetPathSignal("PetEggStock")
if DataOffsetEgg then
	DataOffsetEgg:Connect(function()
		local opdata=	m_DataService:GetData()

		buyegg(opdata)
	end)
end
local currentdata =GetData()
buyegg(currentdata)
]]
function startbuyeggs()
for v, n in pairs(game:GetService("Players").LocalPlayer.PlayerGui.PetShop_UI.Frame.ScrollingFrame:GetChildren()) do
	if not n.Name:find("_Padding") and #n:GetChildren()>0 then
		local Main_Frame=n:FindFirstChild("Main_Frame")
		if Main_Frame then
			local Stock = Main_Frame:FindFirstChild("Stock_Text")
			if Stock then
				if states.AutoBuyAllEgg then
				local rt=""
				for i=1,#Stock.Text,1 do
					local kstock=string.sub(Stock.Text,i,i)
					if tonumber(kstock) then
						rt=rt..kstock

					end
				end
				if rt then
					for _=1,tonumber(rt),1 do
						game:GetService("ReplicatedStorage").GameEvents.BuyPetEgg:FireServer(n.Name)
					end
				end
				elseif states.AutoBuySelectedEgg and table.find(states.AutoBuyMultiSeeds,n.Name) then
					local rt=""
					for i=1,#Stock.Text,1 do
						local kstock=string.sub(Stock.Text,i,i)
						if tonumber(kstock) then
							rt=rt..kstock

						end
					end
					if rt then
						for _=1,tonumber(rt),1 do
							game:GetService("ReplicatedStorage").GameEvents.BuyPetEgg:FireServer(n.Name)
						end
					end
				end

		end
		end
		end
end
end

for v, n in pairs(game:GetService("Players").LocalPlayer.PlayerGui.PetShop_UI.Frame.ScrollingFrame:GetChildren()) do
	if not n.Name:find("_Padding") and #n:GetChildren()>0 then
		local Main_Frame=n:FindFirstChild("Main_Frame")
		if Main_Frame then
			local Stock = Main_Frame:FindFirstChild("Stock_Text")
			if Stock then

				Stock:GetPropertyChangedSignal("Text"):Connect(function()
					if states.AutoBuyAllEgg then
						local rt=""
						for i=1,#Stock.Text,1 do
							local kstock=string.sub(Stock.Text,i,i)
							if tonumber(kstock) then
								rt=rt..kstock

							end
						end
						if rt then
							for _=1,tonumber(rt),1 do
								game:GetService("ReplicatedStorage").GameEvents.BuyPetEgg:FireServer(n.Name)
							end
						end
					elseif states.AutoBuySelectedEgg and table.find(states.AutoBuyMultiSeeds,n.Name) then
						local rt=""
						for i=1,#Stock.Text,1 do
							local kstock=string.sub(Stock.Text,i,i)
							if tonumber(kstock) then
								rt=rt..kstock
							end
						end
						if rt then
							for _=1,tonumber(rt),1 do
								game:GetService("ReplicatedStorage").GameEvents.BuyPetEgg:FireServer(n.Name)
							end
						end
					end
				end)


			end
		end
	end
end



local eggshop = createCollapsibleSection("Auto Buy Egg Shop",Shop)
addMultiPicker("Select Egg/s",eggshop,getnumberofeggs(),states.AutoBuyMultiEggs,function(v)
	states.AutoBuyMultiEggs=v
	--buyegg(GetData())
	startbuyeggs()
	saveSettings()
end)

addToggle("Auto Buy Selected Egg [Egg Shop]",eggshop,states.AutoBuySelectedEgg,function(v)
	states.AutoBuySelectedEgg = v
--	buyegg(GetData())
	startbuyeggs()
	saveSettings()
end)
addToggle("Auto Buy ALL Egg [Egg Shop]",eggshop,states.AutoBuyAllEgg,function(v)
	states.AutoBuyAllEgg = v
--	buyegg(GetData())
	startbuyeggs()
	saveSettings()
end)
function getmerchanttypes()
	-- Decompiled with Medal

	local v1 = {
		["Sky Traveling Merchant"] = {
			["Title"] = "Sky",
			["ShopData"] = nil,
			["AppearanceChance"] = 4,
			["Duration"] = 1800,
		},
		["Gnome Traveling Merchant"] = {
			["Title"] = "Gnome",
			["ShopData"] = nil,
			["AppearanceChance"] = 3,
			["Duration"] = 1800,
		},
		["Honey Traveling Merchant"] = {
			["Title"] = "Honey",
			["ShopData"] = nil,
			["AppearanceChance"] = -1,
			["Duration"] = 1800,
		},
		["Summer Traveling Merchant"] = {
			["Title"] = "Summer",
			["ShopData"] = nil,
			["AppearanceChance"] = -1,
			["Duration"] = 1800,
		},
		["Rare Cosmetic Traveling Merchant"] = {
			["Title"] = "Rare Cosmetic",
			["ShopData"] = nil,
			["AppearanceChance"] = 2,
			["Duration"] = 1800,
		},
		["Spray Traveling Merchant"] = {
			["Title"] = "Spray",
			["ShopData"] = nil,
			["AppearanceChance"] = -1,
			["Duration"] = 1800,
		},
		["Sprinkling Traveling Merchant"] = {
			["Title"] = "Sprinkler",
			["ShopData"] = nil,
			["AppearanceChance"] = 4,
			["Duration"] = 1800,
		},
		["Fall Traveling Merchant"] = {
			["Title"] = "Fall",
			["ShopData"] = nil,
			["AppearanceChance"] = 4,
			["Duration"] = 1800,
		},
		["Safari Traveling Merchant"] = {
			["Title"] = "Safari",
			["ShopData"] = nil,
			["AppearanceChance"] = 4,
			["Duration"] = 1800,
		},
		["Halloween Traveling Merchant"] = {
			["Title"] = "Halloween",
			["ShopData"] = nil,
			["AppearanceChance"] = -1,
			["Duration"] = 86400,
		},
		["American Traveling Merchant"] = {
			["Title"] = "4th July",
			["ShopData"] = nil,
			["AppearanceChance"] = -1,
			["Duration"] = 122400,
		},
		["American Traveling Merchant 2026"] = {
			["Title"] = "4th July",
			["ShopData"] = nil,
			["AppearanceChance"] = -1,
			["Duration"] = 172800,
		}
	}
	return v1

end
local MerchantTypes=getmerchanttypes()

function getnameofmerchants()
	local t= {}
	for az5,as2 in pairs(MerchantTypes) do
		table.insert(t,az5)
	end
	return t
end
local merchantshop = createCollapsibleSection("Auto Buy Merchant",Shop)
addMultiPicker("Select Merchant/s",merchantshop,getnameofmerchants(),states.AutoBuyMultiMerchant,function(v)
	states.AutoBuyMultiMerchant=v
	saveSettings()
end)

addToggle("Buy [Selected] Merchants",merchantshop,states.AutoBuySelectedMerchant,function(r)
	states.AutoBuySelectedMerchant = r
	saveSettings()
end)
addToggle("Buy All Mechants",merchantshop,states.AutoBuyAllMerchant,function(r)
	states.AutoBuyAllMerchant = r
	saveSettings()
end)

function getdailydealshopdata()
	-- Decompiled with Medal

	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local m_SeedData = {}
	local v3 = {
		["Broccoli"] = {
			["Seed"] = nil,
			["StockChance"] = 100,
			["StockAmount"] = nil,
			["Price"] = 250000000,
			["Seed"] = m_SeedData.Broccoli,
			["StockAmount"] = { 1, 1 }
		},
		["Potato"] = {
			["Seed"] = nil,
			["StockChance"] = 100,
			["StockAmount"] = nil,
			["Price"] = 500000000,
			["Seed"] = m_SeedData.Potato,
			["StockAmount"] = { 1, 1 }
		},
		["Brussels Sprout"] = {
			["Seed"] = nil,
			["StockChance"] = 100,
			["StockAmount"] = nil,
			["Price"] = 1000000000,
			["Seed"] = m_SeedData["Brussels Sprout"],
			["StockAmount"] = { 1, 1 }
		},
		["Cocomango"] = {
			["Seed"] = nil,
			["StockChance"] = 100,
			["StockAmount"] = nil,
			["Price"] = 10000000000,
			["Seed"] = m_SeedData.Cocomango,
			["StockAmount"] = { 1, 1 }
		},
		["Cauliflower"] = {
			["Seed"] = nil,
			["StockChance"] = 10,
			["StockAmount"] = nil,
			["Price"] = 1040,
			["Seed"] = m_SeedData.Cauliflower,
			["StockAmount"] = { 2, 4 }
		},
		["Orange Tulip"] = {
			["Seed"] = nil,
			["StockChance"] = 10,
			["StockAmount"] = nil,
			["Price"] = 450,
			["Seed"] = m_SeedData["Orange Tulip"],
			["StockAmount"] = { 2, 4 }
		},
		["Rafflesia"] = {
			["Seed"] = nil,
			["StockChance"] = 15,
			["StockAmount"] = nil,
			["Price"] = 2560,
			["Seed"] = m_SeedData.Rafflesia,
			["StockAmount"] = { 1, 3 }
		},
		["Green Apple"] = {
			["Seed"] = nil,
			["StockChance"] = 20,
			["StockAmount"] = nil,
			["Price"] = 2800,
			["Seed"] = m_SeedData["Green Apple"],
			["StockAmount"] = { 1, 1 }
		},
		["Avocado"] = {
			["Seed"] = nil,
			["StockChance"] = 25,
			["StockAmount"] = nil,
			["Price"] = 4000,
			["Seed"] = m_SeedData.Avocado,
			["StockAmount"] = { 1, 1 }
		},
		["Banana"] = {
			["Seed"] = nil,
			["StockChance"] = 30,
			["StockAmount"] = nil,
			["Price"] = 5600,
			["Seed"] = m_SeedData.Banana,
			["StockAmount"] = { 1, 1 }
		},
		["Pineapple"] = {
			["Seed"] = nil,
			["StockChance"] = 35,
			["StockAmount"] = nil,
			["Price"] = 6000,
			["Seed"] = m_SeedData.Pineapple,
			["StockAmount"] = { 1, 1 }
		},
		["Kiwi"] = {
			["Seed"] = nil,
			["StockChance"] = 40,
			["StockAmount"] = nil,
			["Price"] = 8000,
			["Seed"] = m_SeedData.Kiwi,
			["StockAmount"] = { 1, 1 }
		},
		["Bell Pepper"] = {
			["Seed"] = nil,
			["StockChance"] = 50,
			["StockAmount"] = nil,
			["Price"] = 44000,
			["Seed"] = m_SeedData["Bell Pepper"],
			["StockAmount"] = { 1, 1 }
		},
		["Prickly Pear"] = {
			["Seed"] = nil,
			["StockChance"] = 60,
			["StockAmount"] = nil,
			["Price"] = 444000,
			["Seed"] = m_SeedData["Prickly Pear"],
			["StockAmount"] = { 1, 1 }
		},
		["Loquat"] = {
			["Seed"] = nil,
			["StockChance"] = 70,
			["StockAmount"] = nil,
			["Price"] = 720000,
			["Seed"] = m_SeedData.Loquat,
			["StockAmount"] = { 1, 1 }
		},
		["Feijoa"] = {
			["Seed"] = nil,
			["StockChance"] = 80,
			["StockAmount"] = nil,
			["Price"] = 2200000,
			["Seed"] = m_SeedData.Feijoa,
			["StockAmount"] = { 1, 1 }
		},
		["Pitcher Plant"] = {
			["Seed"] = nil,
			["StockChance"] = 90,
			["StockAmount"] = nil,
			["Price"] = 6000000,
			["Seed"] = m_SeedData["Pitcher Plant"],
			["StockAmount"] = { 1, 1 }
		},
		["Grape"] = {
			["Seed"] = nil,
			["StockChance"] = 100,
			["StockAmount"] = nil,
			["Price"] = 680000,
			["Seed"] = m_SeedData.Grape,
			["StockAmount"] = { 1, 1 }
		},
		["Mushroom"] = {
			["Seed"] = nil,
			["StockChance"] = 120,
			["StockAmount"] = nil,
			["Price"] = 120000,
			["Seed"] = m_SeedData.Mushroom,
			["StockAmount"] = { 13, 25 }
		},
		["Pepper"] = {
			["Seed"] = nil,
			["StockChance"] = 140,
			["StockAmount"] = nil,
			["Price"] = 800000,
			["Seed"] = m_SeedData.Pepper,
			["StockAmount"] = { 1, 1 }
		},
		["Cacao"] = {
			["Seed"] = nil,
			["StockChance"] = 160,
			["StockAmount"] = nil,
			["Price"] = 2000000,
			["Seed"] = m_SeedData.Cacao,
			["StockAmount"] = { 1, 1 }
		},
		["Beanstalk"] = {
			["Seed"] = nil,
			["StockChance"] = 210,
			["StockAmount"] = nil,
			["Price"] = 8000000,
			["Seed"] = m_SeedData.Beanstalk,
			["StockAmount"] = { 1, 1 }
		},
		["Ember Lily"] = {
			["Seed"] = nil,
			["StockChance"] = 240,
			["StockAmount"] = nil,
			["Price"] = 12000000,
			["Seed"] = m_SeedData["Ember Lily"],
			["StockAmount"] = { 1, 1 }
		},
		["Sugar Apple"] = {
			["Seed"] = nil,
			["StockChance"] = 290,
			["StockAmount"] = nil,
			["Price"] = 20000000,
			["Seed"] = m_SeedData["Sugar Apple"],
			["StockAmount"] = { 1, 1 }
		},
		["Burning Bud"] = {
			["Seed"] = nil,
			["StockChance"] = 340,
			["StockAmount"] = nil,
			["Price"] = 32000000,
			["Seed"] = m_SeedData["Burning Bud"],
			["StockAmount"] = { 1, 1 }
		},
		["Giant Pinecone"] = {
			["Seed"] = nil,
			["StockChance"] = 380,
			["StockAmount"] = nil,
			["Price"] = 44000000,
			["Seed"] = m_SeedData["Giant Pinecone"],
			["StockAmount"] = { 1, 1 }
		},
		["Elder Strawberry"] = {
			["Seed"] = nil,
			["StockChance"] = 405,
			["StockAmount"] = nil,
			["Price"] = 56000000,
			["Seed"] = m_SeedData["Elder Strawberry"],
			["StockAmount"] = { 1, 1 }
		},
		["Romanesco"] = {
			["Seed"] = nil,
			["StockChance"] = 440,
			["StockAmount"] = nil,
			["Price"] = 70400000,
			["Seed"] = m_SeedData.Romanesco,
			["StockAmount"] = { 1, 1 }
		},
		["Crimson Thorn"] = {
			["Seed"] = nil,
			["StockChance"] = 777,
			["StockAmount"] = nil,
			["Price"] = 8000000000,
			["Seed"] = m_SeedData["Crimson Thorn"],
			["StockAmount"] = { 1, 1 }
		}
	}
	return v3

end
local dailydealseeds=getdailydealshopdata()
	
function getdailydeal()
	local t = {}
	for az5,as2 in pairs(dailydealseeds) do
		table.insert(t,az5)
	end
	return t
end
function buydailydeal()
	if states.AutoBuyAllDailyDeal then
		for ll,ii in pairs(GetData().SeedStocks["Daily Deals"].Stocks) do
			for lll =1,ii.Stock,1 do
				local args = {
					ll
				}
				game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("BuyDailySeedShopStock"):FireServer(unpack(args))

			end
		end
	elseif states.AutoBuySelectedDailyDeal then
		for ll,ii in pairs(GetData().SeedStocks["Daily Deals"].Stocks) do
			for lll =1,ii.Stock,1 do
				if table.find(states.SelectedDailyDeal,ll) then
					local args = {
						ll
					}
					game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("BuyDailySeedShopStock"):FireServer(unpack(args))
				end
			end
		end

	end
	
end
function buydailydealv2xen()
	for _, m in pairs(game:GetService("Players").LocalPlayer.PlayerGui.Seed_Shop.Daily.ScrollingFrame:GetChildren()) do
		if m.Name~="Seeds" then
			if states.AutoBuyAllDailyDeal then
		if table.find(getdailydeal(),m.Name) then
			local StockNum = m:FindFirstChild("StockNum")
			if StockNum then
					local rt=""
					for i=1,#StockNum.Text,1 do
						local kstock=string.sub(StockNum.Text,i,i)
						if tonumber(kstock) then
							rt=rt..kstock
						end
					end
					for ii = 1,tonumber(rt),1 do
						local args = {
							m.Name
						}
						game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("BuyDailySeedShopStock"):FireServer(unpack(args))
					end	
			end
		end
			elseif states.AutoBuySelectedDailyDeal   and table.find(states.SelectedDailyDeal,m.Name) then
				if table.find(getdailydeal(),m.Name) then
					local StockNum = m:FindFirstChild("StockNum")
					if StockNum then
						local rt=""
						for i=1,#StockNum.Text,1 do
							local kstock=string.sub(StockNum.Text,i,i)
							if tonumber(kstock) then
								rt=rt..kstock
							end
						end
						for ii = 1,tonumber(rt),1 do
							local args = {
								m.Name
							}
							game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("BuyDailySeedShopStock"):FireServer(unpack(args))
						end	
					end
				end
				end
			
			else
			for _, m2 in pairs(m:GetChildren()) do
				if m2:IsA("Frame") then
					if states.AutoBuyAllDailyDeal then
					local StockNum = m2:FindFirstChild("StockNum")
					if StockNum then
						local rt=""
						for i=1,#StockNum.Text,1 do
							local kstock=string.sub(StockNum.Text,i,i)
							if tonumber(kstock) then
								rt=rt..kstock
							end
						end
						for ii = 1,tonumber(rt),1 do
							local args = {
								m2.Name
							}
							game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("BuyDailySeedShopStock"):FireServer(unpack(args))
						end	
					end		
					elseif states.AutoBuySelectedDailyDeal   and table.find(states.SelectedDailyDeal,m2.Name) then
						local StockNum = m2:FindFirstChild("StockNum")
						if StockNum then
							local rt=""
							for i=1,#StockNum.Text,1 do
								local kstock=string.sub(StockNum.Text,i,i)
								if tonumber(kstock) then
									rt=rt..kstock
								end
							end
							for ii = 1,tonumber(rt),1 do
								local args = {
									m2.Name
								}
								game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("BuyDailySeedShopStock"):FireServer(unpack(args))
							end	
						end	
					end			
	end
			end
		end
	end
end
buydailydealv2xen()
local DailyDealshop = createCollapsibleSection("Auto Buy Daily Deal",Shop)
addMultiPicker("Select Daily Deal Seed/s",DailyDealshop,getdailydeal(),states.SelectedDailyDeal,function(v)
	states.SelectedDailyDeal=v
	buydailydeal()
	saveSettings()
end)
addToggle("Buy [Selected] Daily Deal",DailyDealshop,states.AutoBuySelectedDailyDeal,function(r)
	states.AutoBuySelectedDailyDeal = r
	buydailydeal()
	saveSettings()

end)
addToggle("Buy All Daily Deal",DailyDealshop,states.AutoBuyAllDailyDeal,function(r)
	states.AutoBuyAllDailyDeal = r
	buydailydeal()
	saveSettings()
end)
game:GetService("Players").LocalPlayer.PlayerGui.Seed_Shop.Daily.ScrollingFrame.Seeds.ChildAdded:Connect(function()
	buydailydeal()
end)
game:GetService("Players").LocalPlayer.PlayerGui.Seed_Shop.Daily.ScrollingFrame.Seeds.ChildRemoved:Connect(function()
	buydailydeal()
end)

--m_DataService:GetPathSignal("SeedStocks/Daily Deals/@")
--[[

m_DataService:GetPathSignal("SeedStocks/Daily Deals/@"):Connect(function()
	buydailydeal()

end)
]]	






local GameEvents = ReplicatedStorage:WaitForChild("GameEvents")
local BuyTravelingMerchantShopStock = GameEvents.BuyTravelingMerchantShopStock
local m_TravelingMerchantData = {
	["Sky Traveling Merchant"] = {
		["Title"] = "Sky",
		["ShopData"] = nil,
		["AppearanceChance"] = 4,
		["Duration"] = 1800,
	},
	["Gnome Traveling Merchant"] = {
		["Title"] = "Gnome",
		["ShopData"] = nil,
		["AppearanceChance"] = 3,
		["Duration"] = 1800,
	},
	["Honey Traveling Merchant"] = {
		["Title"] = "Honey",
		["ShopData"] = nil,
		["AppearanceChance"] = -1,
		["Duration"] = 1800,
	},
	["Summer Traveling Merchant"] = {
		["Title"] = "Summer",
		["ShopData"] = nil,
		["AppearanceChance"] = -1,
		["Duration"] = 1800,
	},
	["Rare Cosmetic Traveling Merchant"] = {
		["Title"] = "Rare Cosmetic",
		["ShopData"] = nil,
		["AppearanceChance"] = 2,
		["Duration"] = 1800,
	},
	["Spray Traveling Merchant"] = {
		["Title"] = "Spray",
		["ShopData"] = nil,
		["AppearanceChance"] = -1,
		["Duration"] = 1800,
	},
	["Sprinkling Traveling Merchant"] = {
		["Title"] = "Sprinkler",
		["ShopData"] = nil,
		["AppearanceChance"] = 4,
		["Duration"] = 1800,
	},
	["Fall Traveling Merchant"] = {
		["Title"] = "Fall",
		["ShopData"] = nil,
		["AppearanceChance"] = 4,
	},
	["Safari Traveling Merchant"] = {
		["Title"] = "Safari",
		["ShopData"] = nil,
		["AppearanceChance"] = 4,
		["Duration"] = 1800,
	},
	["Halloween Traveling Merchant"] = {
		["Title"] = "Halloween",
		["ShopData"] = nil,
		["AppearanceChance"] = -1,
		["Duration"] = 86400,
	},
	["American Traveling Merchant"] = {
		["Title"] = "4th July",
		["ShopData"] = nil,
		["AppearanceChance"] = -1,
		["Duration"] = 122400,
	},
	["American Traveling Merchant 2026"] = {
		["Title"] = "4th July",
		["ShopData"] = nil,
		["AppearanceChance"] = -1,
		["Duration"] = 172800,
	}
}
--[[
local function v_u_41() -- name: GetEndTime
	-- upvalues: (copy) m_DataService, (copy) m_TravelingMerchantData
	workspace:GetServerTimeNow()
	local v39 = m_DataService:GetData()
	if not v39.TravelingMerchantShopStock.MerchantType then
		return 0
	end
	local v40 = v39.TravelingMerchantShopStock.MerchantStartTime + m_TravelingMerchantData[v39.TravelingMerchantShopStock.MerchantType].Duration - workspace:GetServerTimeNow()
	return v40 <= 0 and 0 or v40
end

task.spawn(function()
	while wait(1) do
		local v47= GetData()
		local r = v_u_41()
		if r~=0  then
			local ShopData = m_TravelingMerchantData[v47.TravelingMerchantShopStock.MerchantType].ShopData

			if states.AutoBuyAllMerchant then
				for l,ty in pairs(ShopData) do
					BuyTravelingMerchantShopStock:FireServer(l)	
				end
			elseif states.AutoBuySelectedMerchant then
				for l,ty in pairs(ShopData) do
					if states.AutoBuyMultiMerchant[l] then
						BuyTravelingMerchantShopStock:FireServer(l)		
					end
				end
			end
		end
	end
end)
]]









task.spawn(function()
	while wait(0.2) do
		if states.AutoSubmitAll==true and GetCurrentDay()~=0 then
			local args = {
				"SubmitAllPlants"
			}
			game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("SummerHarvestRemoteEvent"):FireServer(unpack(args))

		end
	end
end)









task.spawn(function()
	while wait(1.2) do
		if states.HarvestSummer==true then
			harvest()
		end
	end
end)



function plant(seedname, pos)
	local args = {
		pos,
		seedname
	}
	game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("Plant_RE"):FireServer(unpack(args))
end

task.spawn(function()
	while wait() do
		if states.AutoEquipSeed == true and states.CurrentSeed ~= "nothing" then
			local r = getseed(states.CurrentSeed)
			if r and r.Parent ~= Character then
				equipTool(r)
			end
		end			
	end
end)

task.spawn(function()
	while wait(states.DelayToPlant) do
		if states.AutoPlant and Character and Character.HumanoidRootPart then
			local seed = getseed(states.CurrentSeed)
			if seed then
				if seed.Parent ~= game.Players.LocalPlayer.Character then
					equipTool(seed)
				end	

				if typeof(states.CurrentPositionState) == "string" and states.CurrentPositionState == "Player Position" then
					plant(states.CurrentSeed, Character.HumanoidRootPart.Position)
				else
					if typeof(states.SavedAutoPlantPosition) == "Vector3" then
						plant(states.CurrentSeed, states.SavedAutoPlantPosition)
					end
				end
			end
		end


	end
end)

searchBox.Changed:Connect(function(prop)
	if prop == "Text" then
		local searchStr = string.lower(searchBox.Text)
		for _, tData in pairs(tabs) do
			for _, item in ipairs(tData.View:GetChildren()) do
				if item:IsA("Frame") then
					if item.Name:find("CollapsibleSection") then
						local contentFrame = item:FindFirstChildOfClass("Frame")
						if contentFrame then
							local sectionHasVisible = false
							for _, subItem in ipairs(contentFrame:GetChildren()) do
								if subItem:IsA("Frame") then
									if searchStr == "" or string.find(string.lower(subItem.Name), searchStr) then
										subItem.Visible = true
										sectionHasVisible = true
									else
										subItem.Visible = false
									end
								end
							end
							item.Visible = (searchStr == "" or sectionHasVisible)
						end
					else
						if searchStr == "" or string.find(string.lower(item.Name), searchStr) then
							item.Visible = true
						else
							item.Visible = false
						end
					end
				end
			end
		end
	end
end)
