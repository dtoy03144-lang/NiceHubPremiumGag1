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
local PetMinimumCooldowndata= {
	["Mimic Octopus"]=15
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
		StartFromCloset=false,
		MimicOctopusMinimum=false,
	StartAgeBoostElephantInclude=false,
	DesiredAgeMax=500,
	BaseKgMax=3.9,
	TeamLevelUpIncludeAgeElephant={},
	PetsLevelUpIncludeAgeElephant={},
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
local m_DataService = require(ReplicatedStorage.Modules.DataService)
ReplicatedStorage:WaitForChild("Modules")
local ReplicationClass = require(ReplicatedStorage.Modules.ReplicationClass)
require(ReplicatedStorage.Modules.DataService:WaitForChild("class"))
local Data = ReplicatedStorage:WaitForChild("Data")
require(Data:WaitForChild("DefaultData"))

local receiverKey = ("%*_DataServiceProfile"):format(LocalPlayer.Name)
local Receiver = ReplicationClass.new(receiverKey)
Receiver:YieldUntilData()

local cachedData = nil
cachedData = Receiver:YieldUntilData(10)
Receiver:GetPathSignal("SaveSlots"):Connect(function()
	cachedData = Receiver:YieldUntilData(10)
end)

local function GetData()
	if cachedData then
		return cachedData.Table
	end
	return {}
end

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
	local seeds = require(game:GetService("ReplicatedStorage").Data.SeedData)
	local rarities = require(game:GetService("ReplicatedStorage").Modules.PlantTraitsData)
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
	local inventoryservice=require(game:GetService("ReplicatedStorage").Modules.InventoryService)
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
	local SprinklersData=require(game:GetService("ReplicatedStorage").Data.SprinklerData)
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
			if not inventoryservice.IsMaxInventory(game.Players.LocalPlayer) and states.Harvest12Mutations==true and myplot then
			harvest12mut(myplot,false)
			end
		end
	end)
	local z5= require(game:GetService("ReplicatedStorage").Data.EnumRegistry.ReversedVariantsEnums)
	function GetVariants()
		local options={}
		for i,n in pairs(z5) do
			table.insert(options,n)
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
			if not inventoryservice.IsMaxInventory(game.Players.LocalPlayer) and states.HarvestVariant==true and myplot then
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
				print(8)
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

	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	local SummerHarvestConfigData=require(game:GetService("ReplicatedStorage").Data.SummerHarvest.SummerHarvestConfig)
local SummerHarvestTeamConfigAccessor = require(game.ReplicatedStorage.Modules.SummerEventControllers.SummerHarvestController.SummerHarvestTeamConfigAccessor)

local function GetCurrentDay()
	local config = SummerHarvestTeamConfigAccessor

	if not config.EventStartTime or not config.DayLength then
		warn("Missing EventStartTime or DayLength in config!")
		return 0
	end

	local currentTime = workspace:GetServerTimeNow()
	local timeSinceStart = currentTime - config.EventStartTime

	if timeSinceStart > 0 then
		return 0
	end

	local dayLength = config.DayLength
	local currentDayFloat = timeSinceStart / dayLength
	local currentDay = math.floor(currentDayFloat) + 1

	return currentDay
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
			local planttrait=rarities.GetTraits(child.Name)
			local fruits = child:FindFirstChild("Fruits")
			if fruits then

					if states.HarvestSummer then


						if table.find(planttrait,"Summer") then

							for _, n in pairs(fruits:GetChildren()) do
								if not inventoryservice.IsMaxInventory(game.Players.LocalPlayer) then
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
local v162 = m_DataService:GetPathSignal("EventShopStock/@")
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
local EventShopData=require(game:GetService("ReplicatedStorage").Data.EventShopData)["Summer Seed Shop"]
function getnumberofsummerseeds()
	local t = {}
	for _, m in pairs(EventShopData) do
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
	v162:Connect(function()
		buysummerseed()
	end)
	
	
	
local seedshopdata= require(game:GetService("ReplicatedStorage").Data.SeedShopData)
local gearshopdata= require(game:GetService("ReplicatedStorage").Data.GearShopData)
local eggshopdata=require(game:GetService("ReplicatedStorage").Data.PetEggData)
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
	if opdata.SeedStocks.Shop.Stocks then
		if states.AutoBuyAllSeeds then
			--			for rr5,tt5 in pairs()
			for ll , ii in pairs(opdata.SeedStocks.Shop.Stocks) do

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
			for ll , ii in pairs(opdata.SeedStocks.Shop.Stocks) do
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


local currentdata =GetData()
buyoldseed(currentdata)
buyseed(currentdata)

local Shop = createTab("Shop", tabContainer, containerHolder)
local seedshop=createCollapsibleSection("Auto Buy Seed Shop",Shop)

addMultiPicker("Select Seed/s",seedshop,getnumberofseeds(),states.AutoBuyMultiSeeds,function(v)
	states.AutoBuyMultiSeeds=v
	buyoldseed(GetData())
	buyseed(GetData())
	saveSettings()
end)
addToggle("Auto Buy Selected Seeds [Seed Shop]",seedshop,states.AutoBuySelectedSeeds,function(v)
	states.AutoBuySelectedSeeds = v
	buyoldseed(GetData())
	buyseed(GetData())
	saveSettings()
end)
addToggle("Auto Buy ALL Seeds [Seed Shop]",seedshop,states.AutoBuyAllSeeds,function(v)
	states.AutoBuyAllSeeds = v
	buyoldseed(GetData())
	buyseed(GetData())
	saveSettings()
end)
local mutationspetsregistery=require(game:GetService("ReplicatedStorage").Data.PetRegistry.PetMutationRegistry)

function getmypets()
local options = {}
for l,k in pairs(m_DataService:GetData().PetsData.PetInventory.Data) do
		if k.PetData.MutationType then

			table.insert(options,mutationspetsregistery.EnumToPetMutation[k.PetData.MutationType].." "..k.PetType.." Age: "..k.PetData.Level.." UUID: "..l)

		else
			table.insert(options,k.PetType.." Age: "..k.PetData.Level.." UUID: "..l)

		end
end
return options
end

function getids(r)
local ids= {}
for l,ki in pairs(r) do
	local sp = string.split(ki," ")
table.insert(ids,sp[#sp])
print(sp[#sp])	
end

return ids
end
function convertt(r)
	local selectionst={}
	for l,k in pairs(m_DataService:GetData().PetsData.PetInventory.Data) do
	if table.find(r,l) then
			if k.PetData.MutationType then

				table.insert(selectionst,mutationspetsregistery.EnumToPetMutation[k.PetData.MutationType].." "..k.PetType.." Age: "..k.PetData.Level.." UUID: "..l)

			else
				table.insert(selectionst,k.PetType.." Age: "..k.PetData.Level.." UUID: "..l)

		end
	end
	end
	return selectionst
end
local didid={
	
}
function doservice(uuid)
	print(uuid)
	m_DataService:GetPathSignal("PetsData/PetInventory/Data/"..uuid.."/PetData/@"):Connect(function(r)
local datapet =m_DataService:GetData().PetsData.PetInventory.Data[uuid].PetData
		if datapet.Level>=states.DesiredAgeMax and states.StartAgeBoostElephantInclude then
	
end
	end)
end

local ServicesTab = createTab("Services", tabContainer, containerHolder)

local PetBoost =createCollapsibleSection("Pet Boost",ServicesTab)

local PetBoostAge=createCollapsibleSection("Pet Boost-Age-Weight Elephant Include",PetBoost)
addMultiPicker("Select Team For LevelUp/BoostSize",PetBoostAge,getmypets(),convertt(states.TeamLevelUpIncludeAgeElephant),function(r)
	
	states.TeamLevelUpIncludeAgeElephant=getids(r)

saveSettings()
end)
addMultiPicker("Select Pets For Level Up",PetBoostAge,getmypets(),convertt(states.PetsLevelUpIncludeAgeElephant),function(r)
	states.PetsLevelUpIncludeAgeElephant=getids(r)
	for l,k in pairs(getids(r)) do
		if not table.find(didid,k) then
			task.spawn(function()
				doservice(k)
				end)
			table.insert(didid,k)
		end
		
	end
saveSettings()
end)
--[[
addSlider("Desired Kg (Base) Max!",PetBoostAge,0.1,10,states.BaseKgMax,function(r)
	states.BaseKgMax=r
	saveSettings()
end)
addSlider("Desired (Age) Max!",PetBoostAge,1,500,states.DesiredAgeMax,function(r)
	states.DesiredAgeMax=r
	saveSettings()
end)

]]
addSlider("39KG Age Boosting",PetBoostAge,1,500,states.DesiredAgeMax,function(r)
	states.DesiredAgeMax=r
	saveSettings()
end)

addToggle("Start From Closet",PetBoostAge,states.StartFromCloset,function(r)
	states.StartFromCloset=r
	saveSettings()
end)

addToggle("Mimic Only,Keep At Min Cooldown",PetBoostAge,states.MimicOctopusMinimum,function(r)
	states.MimicOctopusMinimum=r
	saveSettings()
end)
function getpetlevelandkg(uuid)
	local data = m_DataService:GetData()
	if data and data.PetsData and data.PetsData.PetInventory and data.PetsData.PetInventory.Data and data.PetsData.PetInventory.Data[uuid] then
		
		return{Level= data.PetsData.PetInventory.Data[uuid].PetData.Level,
			BaseWeight=data.PetsData.PetInventory.Data[uuid].PetData.BaseWeight}
	end
end

--[[
for _, id in pairs(states.PetsLevelUpIncludeAgeElephant) do
					if id then
						if not table.find(Data.PetsData.EquippedPets, id) then
							local args = {
								"EquipPet",
								id,
								CFrame.new(-68.79827117919922, 0, -107.81745147705078, 1, 0, 0, 0, 1, 0, 0, 0, 1)
							}
							game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("PetsService"):FireServer(unpack(args))
						end				
					end
				end	
]]
function getclosettarget()
local kg =0
local id2 = ""
for _, id in pairs(states.PetsLevelUpIncludeAgeElephant) do
	local data = getpetlevelandkg(id)
	if data then
		print(data.BaseWeight)
		if  data.BaseWeight>=kg or kg==0 then
			kg = data.BaseWeight
			id2 = id
		end
	end
end	
return id2
end
function play(r)

	if r == true then
		local Data = m_DataService:GetData()
		if Data and Data.PetsData and Data.PetsData.EquippedPets then
			for _, id in pairs(Data.PetsData.EquippedPets) do
				if id then
					if not states.PetsLevelUpIncludeAgeElephant or not table.find(states.PetsLevelUpIncludeAgeElephant, id) then
						if not states.TeamLevelUpIncludeAgeElephant or not table.find(states.TeamLevelUpIncludeAgeElephant,id) then
							local args = { "UnequipPet", id }
							game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("PetsService"):FireServer(unpack(args))
						end
					end
				end
			end


			Data = m_DataService:GetData()

			if states.PetsLevelUpIncludeAgeElephant then
				if states.StartFromCloset then
				local closet =getclosettarget()
				if closet then
					print(closet,5)
					local args = { "EquipPet", closet, CFrame.new(-68.79827117919922, 0, -107.81745147705078, 1, 0, 0, 0, 1, 0, 0, 0, 1) }
					game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("PetsService"):FireServer(unpack(args))
				end	
				else
					for _, id in pairs(states.PetsLevelUpIncludeAgeElephant) do
						if id then
							if not table.find(Data.PetsData.EquippedPets, id) then
								local args = {
									"EquipPet",
									id,
									CFrame.new(-68.79827117919922, 0, -107.81745147705078, 1, 0, 0, 0, 1, 0, 0, 0, 1)
								}
								game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("PetsService"):FireServer(unpack(args))
							end				
				end
			end

			Data = m_DataService:GetData()

			if states.TeamLevelUpIncludeAgeElephant then
				for _, id in pairs(states.TeamLevelUpIncludeAgeElephant) do
					if id then
						if not table.find(Data.PetsData.EquippedPets, id) then
							local args = {
								"EquipPet",
								id,
								CFrame.new(-68.79827117919922, 0, -107.81745147705078, 1, 0, 0, 0, 1, 0, 0, 0, 1)
							}	
							game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("PetsService"):FireServer(unpack(args))
						end
					end
				end	
			end


		end
		-- logic
		-- 

	end
		end
	end 
end
addToggle("Start / Stop", PetBoostAge, states.StartAgeBoostElephantInclude, function(r)
	states.StartAgeBoostElephantInclude = r
	saveSettings()
play(r)
end)
task.spawn(function()
	while wait(1/8) do
		if states.StartAgeBoostElephantInclude == true then
			for rr5,tt5 in pairs(states.PetsLevelUpIncludeAgeElephant) do
				local petdata=getpetlevelandkg(tt5)
				if petdata then
					if petdata.Level>=states.DesiredAgeMax and petdata.BaseWeight >=1 then
						print("pet ready")
						local args = {
							"UnequipPet",
							tt5,
						}
						game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("PetsService"):FireServer(unpack(args))
						table.remove(states.PetsLevelUpIncludeAgeElephant,table.find(states.PetsLevelUpIncludeAgeElephant,tt5))
					wait(2)
					if states.PetsLevelUpIncludeAgeElephant then
						play(states.StartAgeBoostElephantInclude)
					else
						print("finished")
					end
					else
						print("not ready")
					end
				end
			end
		end
	end
end)
function buygear(opdata)
	if opdata.GearStock.Stocks then
		if states.AutoBuyAllGear then
			--			for rr5,tt5 in pairs()
			for ll , ii in pairs(opdata.GearStock.Stocks) do
				for kj=1,ii.Stock do
					local args = {
						ll
					}
					game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("BuyGearStock"):FireServer(unpack(args))

				end

			end 



	elseif states.AutoBuySelectedGear and states.AutoBuyMultiGears then
			--			for rr5,tt5 in pairs()
			for ll , ii in pairs(opdata.GearStock.Stocks) do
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
	buygear(GetData())
saveSettings()
end)

addToggle("Auto Buy Selected Gear [Gear Shop]",gearshop,states.AutoBuySelectedGear,function(v)
	states.AutoBuySelectedGear = v
	buygear(GetData())
	saveSettings()
end)
addToggle("Auto Buy ALL Gear [Gear Shop]",gearshop,states.AutoBuyAllGear,function(v)
	states.AutoBuyAllGear = v
	buygear(GetData())
	saveSettings()
end)


local DataOffsetGear=m_DataService:GetPathSignal("GearStock")
if DataOffsetGear then
	DataOffsetGear:Connect(function()
		local opdata=	m_DataService:GetData()
		
		buygear(opdata)
	end)
end
local currentdata =GetData()
buygear(currentdata)






local DataOffsetEgg=m_DataService:GetPathSignal("PetEggStock")
if DataOffsetEgg then
	DataOffsetEgg:Connect(function()
		local opdata=	m_DataService:GetData()

		buyegg(opdata)
	end)
end
local currentdata =GetData()
buyegg(currentdata)










local eggshop = createCollapsibleSection("Auto Buy Egg Shop",Shop)
addMultiPicker("Select Egg/s",eggshop,getnumberofeggs(),states.AutoBuyMultiEggs,function(v)
	states.AutoBuyMultiEggs=v
	buyegg(GetData())
	saveSettings()
end)

addToggle("Auto Buy Selected Egg [Egg Shop]",eggshop,states.AutoBuySelectedEgg,function(v)
	states.AutoBuySelectedEgg = v
	buyegg(GetData())
	saveSettings()
end)
addToggle("Auto Buy ALL Egg [Egg Shop]",eggshop,states.AutoBuyAllEgg,function(v)
	states.AutoBuyAllEgg = v
	buyegg(GetData())
	saveSettings()
end)

local MerchantTypes= require(game:GetService("ReplicatedStorage").Data.TravelingMerchant.TravelingMerchantData)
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
local dailydealseeds=require(game:GetService("ReplicatedStorage").Data.DailySeedShopData)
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


--m_DataService:GetPathSignal("SeedStocks/Daily Deals/@")
m_DataService:GetPathSignal("SeedStocks/Daily Deals/@"):Connect(function()
	buydailydeal()
--[[

]]	
end)






local GameEvents = ReplicatedStorage:WaitForChild("GameEvents")
local BuyTravelingMerchantShopStock = GameEvents.BuyTravelingMerchantShopStock
local m_TravelingMerchantData = require(ReplicatedStorage.Data.TravelingMerchant.TravelingMerchantData)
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
