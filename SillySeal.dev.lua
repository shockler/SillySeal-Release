local CoreGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")
local _okVIM, VirtualInputManager = pcall(function() return game:GetService("VirtualInputManager") end); if not _okVIM or not VirtualInputManager then VirtualInputManager = { SendMouseButtonEvent = function() end, SendKeyEvent = function() end } end
local HttpService = game:GetService("HttpService")
local _okVU, VirtualUser = pcall(function() return game:GetService("VirtualUser") end); if not _okVU or not VirtualUser then VirtualUser = { CaptureController = function() end, ClickButton2 = function() end } end

local Player = Players.LocalPlayer
local playerGui = Player:WaitForChild("PlayerGui")

local isScriptAlive = true
local scriptConnections = {}

local idledConn = Player.Idled:Connect(function()
	VirtualUser:CaptureController()
	VirtualUser:ClickButton2(Vector2.new(0, 0))
end)
table.insert(scriptConnections, idledConn)

local PlayerModule = require(ReplicatedStorage.Scripts.Players.PlayerModule)
PlayerModule.waitSaveLoaded(Player)
local save = require(PlayerModule.getSave(Player))

local PCosModule = require(ReplicatedStorage.Scripts.Players.PlayerModule.PCosModule)
local TableHelper = require(ReplicatedStorage.Utility.TableHelper)
local RodUpgradeModule = require(ReplicatedStorage.Scripts.Fishing.RodUpgradeModule)
local SealModule = require(ReplicatedStorage.Scripts.Seals.SealModule)
local FishModule = require(ReplicatedStorage.Scripts.Fishing.FishModule)
local CheckoutModule = require(ReplicatedStorage.Scripts.Players.CheckoutModule)

local originalGetAutoClickers = RodUpgradeModule.getAutoClickers
RodUpgradeModule.getAutoClickers = function()
	return {0.01, 0.02}
end

local originalGetReelMulti = RodUpgradeModule.getReelMulti
RodUpgradeModule.getReelMulti = function()
	return 2.85
end

local events = ReplicatedStorage:WaitForChild("Scripts"):WaitForChild("Fishing"):WaitForChild("Events")
local minigameEvents = events:WaitForChild("Minigame")
local cosmeticsEvents = ReplicatedStorage:WaitForChild("Scripts"):WaitForChild("Cosmetics"):WaitForChild("Events")
local playerEvents = ReplicatedStorage:WaitForChild("Scripts"):WaitForChild("Players"):WaitForChild("Events")

local RebirthRemote = events:WaitForChild("Rebirth")
local UnlockCharmRemote = events:WaitForChild("UnlockCharmSlot")
local BuyCosmeticRemote = cosmeticsEvents:WaitForChild("BuyCosmetic")
local ApplyCosmeticRemote = cosmeticsEvents:WaitForChild("ApplyCosmetic")
local SetUseCheeseRemote = events:WaitForChild("SetUseCheese")

local batFolder = ReplicatedStorage:WaitForChild("Scripts"):WaitForChild("Hunting"):WaitForChild("HuntingBat")
local releaseRemote = ReplicatedStorage:FindFirstChild("ReleaseOwnership", true)
local claimRemote = ReplicatedStorage:FindFirstChild("ClaimFish", true)

if CoreGui:FindFirstChild("MetaEpiphanyGUI") then
	CoreGui.MetaEpiphanyGUI:Destroy()
end

local gui = Instance.new("ScreenGui", CoreGui)
gui.Name = "MetaEpiphanyGUI"

local MainFrame = Instance.new("Frame", gui)
MainFrame.Size = UDim2.new(0, 560, 0, 450)
MainFrame.Position = UDim2.new(0, 50, 0.2, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BorderSizePixel = 2
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ClipsDescendants = true

local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, -75, 0, 40)
Title.Text = "Silly Seal [H:UI | M:Melee | P:Fish | B:Lake | R:Sell]"
Title.TextColor3 = Color3.fromRGB(255, 215, 0)
Title.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 13

local MinBtn = Instance.new("TextButton", MainFrame)
MinBtn.Size = UDim2.new(0, 35, 0, 40)
MinBtn.Position = UDim2.new(1, -70, 0, 0)
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 20
MinBtn.BorderSizePixel = 0

local CloseBtn = Instance.new("TextButton", MainFrame)
CloseBtn.Size = UDim2.new(0, 35, 0, 40)
CloseBtn.Position = UDim2.new(1, -35, 0, 0)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 16
CloseBtn.BorderSizePixel = 0

local TabBar = Instance.new("Frame", MainFrame)
TabBar.Size = UDim2.new(1, 0, 0, 32)
TabBar.Position = UDim2.new(0, 0, 0, 40)
TabBar.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
TabBar.BorderSizePixel = 0

local Tab1Btn = Instance.new("TextButton", TabBar)
Tab1Btn.Size = UDim2.new(0.25, -3, 1, -4)
Tab1Btn.Position = UDim2.new(0, 2, 0, 2)
Tab1Btn.Text = "CÂU CÁ"
Tab1Btn.BackgroundColor3 = Color3.fromRGB(55, 55, 70)
Tab1Btn.TextColor3 = Color3.fromRGB(255, 215, 0)
Tab1Btn.Font = Enum.Font.GothamBold
Tab1Btn.TextSize = 12
Tab1Btn.BorderSizePixel = 0

local Tab2Btn = Instance.new("TextButton", TabBar)
Tab2Btn.Size = UDim2.new(0.25, -2, 1, -4)
Tab2Btn.Position = UDim2.new(0.25, 1, 0, 2)
Tab2Btn.Text = "TIỆN ÍCH"
Tab2Btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
Tab2Btn.TextColor3 = Color3.fromRGB(180, 180, 180)
Tab2Btn.Font = Enum.Font.GothamBold
Tab2Btn.TextSize = 12
Tab2Btn.BorderSizePixel = 0

local Tab3Btn = Instance.new("TextButton", TabBar)
Tab3Btn.Size = UDim2.new(0.25, -2, 1, -4)
Tab3Btn.Position = UDim2.new(0.5, 1, 0, 2)
Tab3Btn.Text = "FAVORITE"
Tab3Btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
Tab3Btn.TextColor3 = Color3.fromRGB(180, 180, 180)
Tab3Btn.Font = Enum.Font.GothamBold
Tab3Btn.TextSize = 12
Tab3Btn.BorderSizePixel = 0

local Tab4Btn = Instance.new("TextButton", TabBar)
Tab4Btn.Size = UDim2.new(0.25, -3, 1, -4)
Tab4Btn.Position = UDim2.new(0.75, 1, 0, 2)
Tab4Btn.Text = "SPIN"
Tab4Btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
Tab4Btn.TextColor3 = Color3.fromRGB(180, 180, 180)
Tab4Btn.Font = Enum.Font.GothamBold
Tab4Btn.TextSize = 12
Tab4Btn.BorderSizePixel = 0

local Scroll1 = Instance.new("ScrollingFrame", MainFrame)
Scroll1.Size = UDim2.new(1, 0, 1, -72)
Scroll1.Position = UDim2.new(0, 0, 0, 72)
Scroll1.BackgroundTransparency = 1
Scroll1.CanvasSize = UDim2.new(0, 0, 0, 340)
Scroll1.ScrollBarThickness = 6
Scroll1.Visible = true

local Scroll1Left = Instance.new("Frame", Scroll1)
Scroll1Left.Size = UDim2.new(0.5, -8, 1, 0)
Scroll1Left.Position = UDim2.new(0, 4, 0, 0)
Scroll1Left.BackgroundTransparency = 1

local UIList1Left = Instance.new("UIListLayout", Scroll1Left)
UIList1Left.Padding = UDim.new(0, 8)
UIList1Left.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIList1Left.SortOrder = Enum.SortOrder.LayoutOrder

local Scroll1Right = Instance.new("Frame", Scroll1)
Scroll1Right.Size = UDim2.new(0.5, -8, 1, 0)
Scroll1Right.Position = UDim2.new(0.5, 4, 0, 0)
Scroll1Right.BackgroundTransparency = 1

local UIList1Right = Instance.new("UIListLayout", Scroll1Right)
UIList1Right.Padding = UDim.new(0, 8)
UIList1Right.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIList1Right.SortOrder = Enum.SortOrder.LayoutOrder

local Scroll2 = Instance.new("ScrollingFrame", MainFrame)
Scroll2.Size = UDim2.new(1, 0, 1, -72)
Scroll2.Position = UDim2.new(0, 0, 0, 72)
Scroll2.BackgroundTransparency = 1
Scroll2.CanvasSize = UDim2.new(0, 0, 0, 680)
Scroll2.ScrollBarThickness = 6
Scroll2.Visible = false

local Scroll2Left = Instance.new("Frame", Scroll2)
Scroll2Left.Size = UDim2.new(0.5, -8, 1, 0)
Scroll2Left.Position = UDim2.new(0, 4, 0, 0)
Scroll2Left.BackgroundTransparency = 1

local UIList2Left = Instance.new("UIListLayout", Scroll2Left)
UIList2Left.Padding = UDim.new(0, 6)
UIList2Left.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIList2Left.SortOrder = Enum.SortOrder.LayoutOrder

local Scroll2Right = Instance.new("Frame", Scroll2)
Scroll2Right.Size = UDim2.new(0.5, -8, 1, 0)
Scroll2Right.Position = UDim2.new(0.5, 4, 0, 0)
Scroll2Right.BackgroundTransparency = 1

local UIList2Right = Instance.new("UIListLayout", Scroll2Right)
UIList2Right.Padding = UDim.new(0, 6)
UIList2Right.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIList2Right.SortOrder = Enum.SortOrder.LayoutOrder

local Tab3Frame = Instance.new("Frame", MainFrame)
Tab3Frame.Size = UDim2.new(1, 0, 1, -72)
Tab3Frame.Position = UDim2.new(0, 0, 0, 72)
Tab3Frame.BackgroundTransparency = 1
Tab3Frame.Visible = false

local Tab4Frame = Instance.new("ScrollingFrame", MainFrame)
Tab4Frame.Size = UDim2.new(1, 0, 1, -72)
Tab4Frame.Position = UDim2.new(0, 0, 0, 72)
Tab4Frame.BackgroundTransparency = 1
Tab4Frame.CanvasSize = UDim2.new(0, 0, 0, 360)
Tab4Frame.ScrollBarThickness = 6
Tab4Frame.Visible = false

local UIList4 = Instance.new("UIListLayout", Tab4Frame)
UIList4.Padding = UDim.new(0, 8)
UIList4.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIList4.SortOrder = Enum.SortOrder.LayoutOrder

local toggleGraphicsFn = nil
local toggleUiConn = UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed or not isScriptAlive then return end
	if UserInputService:GetFocusedTextBox() then return end
	if input.KeyCode == Enum.KeyCode.H then
		gui.Enabled = not gui.Enabled
	elseif input.KeyCode == Enum.KeyCode.F8 then
		if toggleGraphicsFn then toggleGraphicsFn() end
	end
end)
table.insert(scriptConnections, toggleUiConn)

local currentActiveTab = 1
local function SwitchTab(tabIndex)
	currentActiveTab = tabIndex
	Scroll1.Visible = (tabIndex == 1)
	Scroll2.Visible = (tabIndex == 2)
	Tab3Frame.Visible = (tabIndex == 3)
	Tab4Frame.Visible = (tabIndex == 4)

	local tabButtons = { Tab1Btn, Tab2Btn, Tab3Btn, Tab4Btn }
	for idx, btn in ipairs(tabButtons) do
		if idx == tabIndex then
			btn.BackgroundColor3 = Color3.fromRGB(55, 55, 70)
			btn.TextColor3 = Color3.fromRGB(255, 215, 0)
		else
			btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
			btn.TextColor3 = Color3.fromRGB(180, 180, 180)
		end
	end
end

Tab1Btn.MouseButton1Click:Connect(function() SwitchTab(1) end)
Tab2Btn.MouseButton1Click:Connect(function() SwitchTab(2) end)
Tab3Btn.MouseButton1Click:Connect(function() SwitchTab(3) end)
Tab4Btn.MouseButton1Click:Connect(function() SwitchTab(4) end)

local isMinimized = false
MinBtn.MouseButton1Click:Connect(function()
	isMinimized = not isMinimized
	if isMinimized then
		MainFrame.Size = UDim2.new(0, 560, 0, 40)
		MinBtn.Text = "+"
		TabBar.Visible = false
		Scroll1.Visible = false
		Scroll2.Visible = false
		Tab3Frame.Visible = false
		Tab4Frame.Visible = false
	else
		MainFrame.Size = UDim2.new(0, 560, 0, 450)
		MinBtn.Text = "-"
		TabBar.Visible = true
		SwitchTab(currentActiveTab)
	end
end)

local function CreateHeader(text, parent)
	local h = Instance.new("TextLabel", parent)
	h.Size = UDim2.new(1, 0, 0, 25)
	h.Text = text
	h.TextColor3 = Color3.fromRGB(150, 150, 150)
	h.BackgroundTransparency = 1
	h.Font = Enum.Font.GothamBold
	h.TextSize = 12
	return h
end

CreateHeader("--- CÂU CÁ CHÍNH ---", Scroll1Left)

local BtnAutoFish = Instance.new("TextButton", Scroll1Left)
BtnAutoFish.Size = UDim2.new(0.95, 0, 0, 38)
BtnAutoFish.Text = "AUTO FISH [P]: OFF"
BtnAutoFish.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
BtnAutoFish.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnAutoFish.Font = Enum.Font.GothamBold
BtnAutoFish.TextSize = 13

local BtnAutoFarmRebirth = Instance.new("TextButton", Scroll1Left)
BtnAutoFarmRebirth.Size = UDim2.new(0.95, 0, 0, 38)
BtnAutoFarmRebirth.Text = "AUTO FARM & REBIRTH: OFF"
BtnAutoFarmRebirth.BackgroundColor3 = Color3.fromRGB(160, 60, 180)
BtnAutoFarmRebirth.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnAutoFarmRebirth.Font = Enum.Font.GothamBold
BtnAutoFarmRebirth.TextSize = 12

local BtnCheckFish = Instance.new("TextButton", Scroll1Left)
BtnCheckFish.Size = UDim2.new(0.95, 0, 0, 38)
BtnCheckFish.Text = "CHECK CA THIEU (F9 CONSOLE)"
BtnCheckFish.BackgroundColor3 = Color3.fromRGB(130, 0, 200)
BtnCheckFish.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnCheckFish.Font = Enum.Font.GothamBold
BtnCheckFish.TextSize = 12

local BtnBonus = Instance.new("TextButton", Scroll1Left)
BtnBonus.Size = UDim2.new(0.95, 0, 0, 38)
BtnBonus.Text = "DISABLE BONUS GAME: OFF"
BtnBonus.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
BtnBonus.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnBonus.Font = Enum.Font.GothamBold
BtnBonus.TextSize = 13

local AutoTpBtn = Instance.new("TextButton", Scroll1Left)
AutoTpBtn.Size = UDim2.new(0.95, 0, 0, 38)
AutoTpBtn.Text = "AUTO TP: OFF"
AutoTpBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
AutoTpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoTpBtn.Font = Enum.Font.GothamBold
AutoTpBtn.TextSize = 13

local LblMainStatus = Instance.new("TextLabel", Scroll1Left)
LblMainStatus.Size = UDim2.new(0.95, 0, 0, 25)
LblMainStatus.BackgroundTransparency = 1
LblMainStatus.TextColor3 = Color3.fromRGB(255, 215, 0)

CreateHeader("--- SĂN CÁ (GIANT AXE) ---", Scroll1Right)

local BtnMeleeFarm = Instance.new("TextButton", Scroll1Right)
BtnMeleeFarm.Size = UDim2.new(0.95, 0, 0, 38)
BtnMeleeFarm.Text = "MELEE FARM [M]: OFF"
BtnMeleeFarm.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
BtnMeleeFarm.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnMeleeFarm.Font = Enum.Font.GothamBold
BtnMeleeFarm.TextSize = 12

local BtnAutoClaim = Instance.new("TextButton", Scroll1Right)
BtnAutoClaim.Size = UDim2.new(0.95, 0, 0, 38)
BtnAutoClaim.Text = "AUTO CLAIM CÁ: ON"
BtnAutoClaim.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
BtnAutoClaim.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnAutoClaim.Font = Enum.Font.GothamBold
BtnAutoClaim.TextSize = 12

local LblHuntStatus = Instance.new("TextLabel", Scroll1Right)
LblHuntStatus.Size = UDim2.new(0.95, 0, 0, 22)
LblHuntStatus.BackgroundTransparency = 1
LblHuntStatus.TextColor3 = Color3.fromRGB(200, 220, 255)
LblHuntStatus.Font = Enum.Font.Gotham
LblHuntStatus.TextSize = 11
LblHuntStatus.Text = "Hunt: Ready (Giant Axe)"

-- ==================== TAB 4: SPIN (BOBBER & GIANT AXE) ====================
CreateHeader("--- AUTO ROLL BOBBER (150 PS) ---", Tab4Frame)

local BtnAutoBobber = Instance.new("TextButton", Tab4Frame)
BtnAutoBobber.Size = UDim2.new(0.92, 0, 0, 40)
BtnAutoBobber.Text = "AUTO ROLL BOBBER: OFF"
BtnAutoBobber.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
BtnAutoBobber.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnAutoBobber.Font = Enum.Font.GothamBold
BtnAutoBobber.TextSize = 13

local LblBobberStatus = Instance.new("TextLabel", Tab4Frame)
LblBobberStatus.Size = UDim2.new(0.92, 0, 0, 24)
LblBobberStatus.BackgroundTransparency = 1
LblBobberStatus.TextColor3 = Color3.fromRGB(200, 220, 255)
LblBobberStatus.Font = Enum.Font.Gotham
LblBobberStatus.TextSize = 12
LblBobberStatus.Text = "Bobber: Ready (150 PS / lượt)"

CreateHeader("--- AUTO ROLL GIANT AXE (HUNT) ---", Tab4Frame)

local BtnAutoRoll = Instance.new("TextButton", Tab4Frame)
BtnAutoRoll.Size = UDim2.new(0.92, 0, 0, 40)
BtnAutoRoll.Text = "AUTO ROLL GIANT AXE: OFF"
BtnAutoRoll.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
BtnAutoRoll.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnAutoRoll.Font = Enum.Font.GothamBold
BtnAutoRoll.TextSize = 13

CreateHeader("--- SCAN CÁ (THEO HP) ---", Scroll1Right)

local BtnScanFish = Instance.new("TextButton", Scroll1Right)
BtnScanFish.Size = UDim2.new(0.95, 0, 0, 36)
BtnScanFish.Text = "🔄 SCAN CÁ (XẾP HẠNG THEO HP)"
BtnScanFish.BackgroundColor3 = Color3.fromRGB(0, 140, 200)
BtnScanFish.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnScanFish.Font = Enum.Font.GothamBold
BtnScanFish.TextSize = 12

LblMainStatus.Font = Enum.Font.GothamBold
LblMainStatus.TextSize = 12
LblMainStatus.Text = "Trang thai: San sang"

CreateHeader("--- REBIRTH & AUTO SETUP ---", Scroll2Left)

local BtnRebirth = Instance.new("TextButton", Scroll2Left)
BtnRebirth.Size = UDim2.new(0.95, 0, 0, 35)
BtnRebirth.Text = "EXECUTE REBIRTH"
BtnRebirth.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
BtnRebirth.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnRebirth.Font = Enum.Font.GothamBold
BtnRebirth.TextSize = 13

local LblRebirthStatus = Instance.new("TextLabel", Scroll2Left)
LblRebirthStatus.Size = UDim2.new(0.95, 0, 0, 25)
LblRebirthStatus.Text = "Trang thai: Cho lenh"
LblRebirthStatus.TextColor3 = Color3.fromRGB(200, 200, 200)
LblRebirthStatus.BackgroundTransparency = 1
LblRebirthStatus.Font = Enum.Font.Gotham
LblRebirthStatus.TextSize = 11

local BtnAutoR7 = Instance.new("TextButton", Scroll2Left)
BtnAutoR7.Size = UDim2.new(0.95, 0, 0, 32)
BtnAutoR7.Text = "AUTO MUA RED TIER (5K PS): ON"
BtnAutoR7.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
BtnAutoR7.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnAutoR7.Font = Enum.Font.GothamBold
BtnAutoR7.TextSize = 12

local BtnAutoRebirth = Instance.new("TextButton", Scroll2Left)
BtnAutoRebirth.Size = UDim2.new(0.95, 0, 0, 32)
BtnAutoRebirth.Text = "AUTO REBIRTH (+20K PSCALES): ON"
BtnAutoRebirth.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
BtnAutoRebirth.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnAutoRebirth.Font = Enum.Font.GothamBold
BtnAutoRebirth.TextSize = 12

local ScriptStates = {
	AutoFish = false,
	BonusGameDisabled = false,
	AutoTPRunning = false,
	AutoSellTP = false,
	AutoFavorite = true,
	AutoClaim = true,
	LiteGraphics = false,
	AutoForage = false,
	AutoCheese = false,
	AutoBuyR7 = true,
	AutoRebirth20k = true,
	MeleeFarming = false
}

BtnAutoR7.MouseButton1Click:Connect(function()
	ScriptStates.AutoBuyR7 = not ScriptStates.AutoBuyR7
	BtnAutoR7.Text = ScriptStates.AutoBuyR7 and "AUTO MUA RED TIER (5K PS): ON" or "AUTO MUA RED TIER (5K PS): OFF"
	BtnAutoR7.BackgroundColor3 = ScriptStates.AutoBuyR7 and Color3.fromRGB(50, 200, 50) or Color3.fromRGB(200, 50, 50)
end)

BtnAutoRebirth.MouseButton1Click:Connect(function()
	ScriptStates.AutoRebirth20k = not ScriptStates.AutoRebirth20k
	BtnAutoRebirth.Text = ScriptStates.AutoRebirth20k and "AUTO REBIRTH (+20K PSCALES): ON" or "AUTO REBIRTH (+20K PSCALES): OFF"
	BtnAutoRebirth.BackgroundColor3 = ScriptStates.AutoRebirth20k and Color3.fromRGB(50, 200, 50) or Color3.fromRGB(200, 50, 50)
end)

local function ServerHop()
	local placeId = game.PlaceId
	local serversApi = "https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Desc&limit=100"
	local success, result = pcall(function()
		return HttpService:JSONDecode(game:HttpGet(serversApi))
	end)
	if success and result and result.data then
		for _, server in ipairs(result.data) do
			if server.playing < server.maxPlayers and server.id ~= game.JobId then
				TeleportService:TeleportToPlaceInstance(placeId, server.id, Player)
				return
			end
		end
	end
	TeleportService:Teleport(placeId, Player)
end

local function getPScalesAmt()
	local amt = 0
	pcall(function()
		amt = PlayerModule.getPScalesVal(Player).Value
	end)
	if amt and amt > 0 then return amt end

	pcall(function()
		if CheckoutModule and CheckoutModule.getCurrencyAmt then
			amt = CheckoutModule.getCurrencyAmt(Player, "PScales")
		end
	end)
	return amt or 0
end

local function isUnlocked(itemName)
	local unlocked = false
	pcall(function()
		unlocked = save.isCosmeticUnlocked(itemName)
	end)
	return unlocked
end

local RedTierItems = {
	{ Category = "Rod", Name = "Crane Arm Rod", Prereq = "Composite Rod", Cost = 5000 },
	{ Category = "Reel", Name = "Nuclear Reel", Prereq = "Electric Reel", Cost = 5000 },
	{ Category = "Lure", Name = "Red Lure", Prereq = "Orange Lure", Cost = 5000 },
	{ Category = "Bait", Name = "Mouthwatering Bait", Prereq = "Scrumptious Bait", Cost = 5000 }
}

local function CheckAndEquipRedTier()
	local currentPS = getPScalesAmt()
	for _, item in ipairs(RedTierItems) do
		if not isUnlocked(item.Name) then
			if not isUnlocked(item.Prereq) then
				pcall(function()
					BuyCosmeticRemote:FireServer(item.Prereq)
				end)
				task.wait(0.2)
			end

			if currentPS >= item.Cost then
				pcall(function()
					BuyCosmeticRemote:FireServer(item.Name)
				end)
				task.wait(0.3)
				currentPS = getPScalesAmt()
			end
		end

		if isUnlocked(item.Name) then
			pcall(function()
				ApplyCosmeticRemote:FireServer(item.Name, item.Category)
			end)
			task.wait(0.2)
		end
	end
end

local upgradeChain = {
	{
		Category = "Bait",
		Items = {"Appetizing Bait", "Flavorful Bait", "Tasty Bait", "Scrumptious Bait"},
		Equip = "Scrumptious Bait"
	},
	{
		Category = "Rod",
		Items = {"Cedar Rod", "Greenheart Rod", "Bamboo Rod", "Composite Rod"},
		Equip = "Composite Rod"
	},
	{
		Category = "Reel",
		Items = {"Standard Reel", "Agile Reel", "Advanced Reel", "Electric Reel"},
		Equip = "Electric Reel"
	},
	{
		Category = "Lure",
		Items = {"Green Lure", "Blue Lure", "Magenta Lure", "Orange Lure"},
		Equip = "Orange Lure"
	}
}

local isRebirthing = false
local function RunRebirthSequence()
	if isRebirthing then return end
	isRebirthing = true
	if LblRebirthStatus then LblRebirthStatus.Text = "Dang gui lenh Rebirth..." end

	RebirthRemote:FireServer()
	task.wait(2.5)

	for _, group in ipairs(upgradeChain) do
		for _, itemName in ipairs(group.Items) do
			if LblRebirthStatus then LblRebirthStatus.Text = "Mua: " .. itemName end
			BuyCosmeticRemote:FireServer(itemName)
			task.wait(0.2)
		end
		if LblRebirthStatus then LblRebirthStatus.Text = "Trang bi: " .. group.Equip end
		ApplyCosmeticRemote:FireServer(group.Equip, group.Category)
		task.wait(0.2)
	end

	if LblRebirthStatus then LblRebirthStatus.Text = "Mo khoa Charm2..." end
	UnlockCharmRemote:FireServer("Charm2")
	task.wait(0.3)

	if LblRebirthStatus then LblRebirthStatus.Text = "Trang bi Brimstone..." end
	ApplyCosmeticRemote:FireServer("Brimstone Butterfly", "Charm2")
	task.wait(0.3)

	CheckAndEquipRedTier()

	if LblRebirthStatus then LblRebirthStatus.Text = "Hoan tat Rebirth & Setup!" end
	isRebirthing = false
end

BtnRebirth.MouseButton1Click:Connect(function()
	local canDo = false
	pcall(function()
		canDo = RodUpgradeModule.canRebirth(Player)
	end)
	if not canDo then
		LblRebirthStatus.Text = "Chua du dieu kien Rebirth!"
		return
	end
	RunRebirthSequence()
end)

CreateHeader("--- FORAGE & CHEESE ---", Scroll2Left)

local BtnAutoForage = Instance.new("TextButton", Scroll2Left)
BtnAutoForage.Size = UDim2.new(0.95, 0, 0, 35)
BtnAutoForage.Text = "AUTO FORAGE (MAP): OFF"
BtnAutoForage.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
BtnAutoForage.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnAutoForage.Font = Enum.Font.GothamBold
BtnAutoForage.TextSize = 13

local BtnAutoCheese = Instance.new("TextButton", Scroll2Left)
BtnAutoCheese.Size = UDim2.new(0.95, 0, 0, 35)
BtnAutoCheese.Text = "AUTO USE CHEESE: OFF"
BtnAutoCheese.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
BtnAutoCheese.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnAutoCheese.Font = Enum.Font.GothamBold
BtnAutoCheese.TextSize = 13

CreateHeader("--- MOVEMENT ---", Scroll2Left)

local InputSpeed = Instance.new("TextBox", Scroll2Left)
InputSpeed.Size = UDim2.new(0.95, 0, 0, 30)
InputSpeed.PlaceholderText = "Nhap WalkSpeed (Mac dinh: 16)"
InputSpeed.Text = ""
InputSpeed.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
InputSpeed.TextColor3 = Color3.fromRGB(255, 255, 255)
InputSpeed.Font = Enum.Font.Gotham
InputSpeed.TextSize = 12

local BtnSpeed = Instance.new("TextButton", Scroll2Left)
BtnSpeed.Size = UDim2.new(0.95, 0, 0, 30)
BtnSpeed.Text = "SET SPEED"
BtnSpeed.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
BtnSpeed.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnSpeed.Font = Enum.Font.GothamBold
BtnSpeed.TextSize = 12

BtnSpeed.MouseButton1Click:Connect(function()
	local val = tonumber(InputSpeed.Text)
	if val and Player.Character and Player.Character:FindFirstChild("Humanoid") then
		Player.Character.Humanoid.WalkSpeed = val
	end
end)

CreateHeader("--- GRAPHICS ---", Scroll2Left)

local BtnLite = Instance.new("TextButton", Scroll2Left)
BtnLite.Size = UDim2.new(0.95, 0, 0, 35)
BtnLite.Text = "LITE GRAPHIC: ON"
BtnLite.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
BtnLite.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnLite.Font = Enum.Font.GothamBold
BtnLite.TextSize = 13

CreateHeader("--- AUTO SELL ---", Scroll2Left)

local BtnSellNow = Instance.new("TextButton", Scroll2Left)
BtnSellNow.Size = UDim2.new(0.95, 0, 0, 35)
BtnSellNow.Text = "SELL NOW [R]"
BtnSellNow.BackgroundColor3 = Color3.fromRGB(255, 140, 0)
BtnSellNow.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnSellNow.Font = Enum.Font.GothamBold
BtnSellNow.TextSize = 13

local BtnAutoSellTp = Instance.new("TextButton", Scroll2Left)
BtnAutoSellTp.Size = UDim2.new(0.95, 0, 0, 35)
BtnAutoSellTp.Text = "AUTOSELL TP (60/60): OFF"
BtnAutoSellTp.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
BtnAutoSellTp.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnAutoSellTp.Font = Enum.Font.GothamBold
BtnAutoSellTp.TextSize = 12

CreateHeader("--- TELEPORT ---", Scroll2Right)

local Locations = {
	{
		Name = "Lava Pool",
		Pos = CFrame.new(236.726547, 171.225754, -825.941528),
		Bob = CFrame.new(247.33548, 140.030014, -846.103577, 1, 0, 0, 0, -4.37113883e-08, -1, 0, 1, -4.37113883e-08)
	},
	{
		Name = "Volcano Cove",
		Pos = CFrame.new(352.604065, 166.649277, -822.487183),
		Bob = CFrame.new(360.171967, 132.25, -830.592896, 1, 0, 0, 0, -4.37113883e-08, -1, 0, 1, -4.37113883e-08)
	},
	{
		Name = "Tropical Island",
		Pos = CFrame.new(-220.327393, 136.350601, -260.113434),
		Bob = CFrame.new(-206.649673, 132.25, -267.904602, 1, 0, 0, 0, -4.37113883e-08, -1, 0, 1, -4.37113883e-08)
	},
	{
		Name = "Lake",
		Pos = CFrame.new(504.334045, 148.149704, 91.4568863),
		Bob = CFrame.new(498.747375, 132.25, 89.1890793, 1, 0, 0, 0, -4.37113883e-08, -1, 0, 1, -4.37113883e-08)
	},
	{
		Name = "LabWater",
		Pos = CFrame.new(-5178.6333, -121.590843, -881.332031),
		Bob = CFrame.new(-5179.93213, -146.453674, -867.535828, 1, 0, 0, 0, -4.37113883e-08, -1, 0, 1, -4.37113883e-08)
	},
	{
		Name = "IceBerg",
		Pos = CFrame.new(54.9, 138.9, 254.2),
		Bob = CFrame.new(72.6494904, 132.25, 258.568665, 1, 0, 0, 0, -4.37113883e-08, -1, 0, 1, -4.37113883e-08)
	},
	{
		Name = "Cave",
		Pos = CFrame.new(281.3, 138.8, 534.9),
		Bob = CFrame.new(287.86557, 132.25, 524.565796, 1, 0, 0, 0, -4.37113883e-08, -1, 0, 1, -4.37113883e-08)
	},
	{
		Name = "Lab Cauldron",
		Pos = CFrame.new(-4898.72168, -142.717468, -693.848755),
		Bob = CFrame.new(-4889.61768, -165.678055, -693.234314, 1, 0, 0, 0, -4.37113883e-08, -1, 0, 1, -4.37113883e-08)
	}
}

-- ==================== BẢNG DỮ LIỆU CÁ & BÃI XUẤT HIỆN TOÀN DIỆN ====================
local FishPoolMap = {
	-- Độ hiếm 7
	["Guardian"] = {"Minigame (Dive)"},
	["Ranchu"] = {"Lake", "Lab Cauldron"},
	["Blue Crab"] = {"Cave", "IceBerg"},
	["Killer Whale"] = {"IceBerg", "Volcano Cove"},
	["Humpback Whale"] = {"IceBerg"},
	["Megalodon"] = {"Tropical Island"},
	["Giant Squid"] = {"LabWater", "IceBerg", "Tropical Island"},

	-- Độ hiếm 6
	["Axolotl"] = {"Lake", "Cave", "LabWater", "Volcano Cove"},
	["Goblin Shark"] = {"Minigame (Dive)"},
	["Barreleye Fish"] = {"Lab Cauldron"},
	["Panda Jinyu"] = {"Lake", "LabWater"},
	["Porcupinefish"] = {"Cave"},
	["SmartSquid"] = {"Lake", "Cave", "IceBerg"},
	["King Crab"] = {"IceBerg", "Lake"},
	["Pufferfish"] = {"Cave", "Volcano Cove", "Lab Cauldron", "Tropical Island", "LabWater"},
	["Pink Dolphin"] = {"Volcano Cove"},
	["Halibut"] = {"Volcano Cove", "Lab Cauldron"},
	["Dolphin"] = {"Tropical Island"},
	["Ancient Fish"] = {"Lava Pool"},
	["Sturgeon"] = {"Lake"},
	["Jumbo Catfish"] = {"Lake"},
	["Narwhal"] = {"IceBerg"},
	["Great White"] = {"IceBerg"},
	["Blood Red Cichlid"] = {"IceBerg", "Tropical Island", "Volcano Cove"},
	["Basking Shark"] = {"LabWater"},
	["Sunfish"] = {"Tropical Island"},
	["Manta Ray"] = {"IceBerg", "Tropical Island"},

	-- Độ hiếm 5
	["Sea Bunny"] = {"IceBerg", "Tropical Island", "Volcano Cove"},
	["Golden Jinyu"] = {"Lake", "LabWater"},
	["Lava Eel"] = {"Lava Pool"},
	["Abyssal Angler"] = {"Minigame (Dive)"},
	["Torpedo"] = {"Cave", "Volcano Cove"},
	["Anglerfish"] = {"Cave", "Lava Pool", "LabWater", "IceBerg"},
	["Mahi Mahi"] = {"Tropical Island", "Volcano Cove"},
	["Stingray"] = {"Lake", "Lab Cauldron"},
	["Bumphead"] = {"Volcano Cove"},
	["Alligator Gar"] = {"Lake"},
	["Swordfish"] = {"IceBerg", "Tropical Island"},
	["Bluefin Tuna"] = {"IceBerg"},
	["Mako Shark"] = {"Tropical Island"},
	["Sea Turtle"] = {"LabWater", "Lab Cauldron", "IceBerg"},
	["Sawfish"] = {"LabWater"},

	-- Độ hiếm 4
	["Piranha"] = {"Cave", "LabWater"},
	["Boxfish"] = {"LabWater", "Lab Cauldron", "Tropical Island", "Volcano Cove"},
	["Rabbitfish"] = {"Lake", "Cave", "Tropical Island", "Volcano Cove"},
	["Cuttlefish"] = {"LabWater"},
	["Squid"] = {"IceBerg", "Tropical Island"},
	["Scorpionfish"] = {"Lava Pool"},
	["Sockeye"] = {"Lake", "Volcano Cove"},
	["Ghostfish"] = {"Lab Cauldron"},
	["Barracuda"] = {"IceBerg"},
	["Pincushion"] = {"Minigame (Dive)"},
	["Wolffish"] = {"Cave"},
	["Moray Eel"] = {"Lab Cauldron"},
	["Catfish"] = {"Lake", "Volcano Cove", "Cave"},
	["Spearfish"] = {"IceBerg", "Tropical Island"},
	["Amberjack"] = {"IceBerg"},
	["Cod"] = {"IceBerg", "Lake"},
	["Mariana Snailfish"] = {"Minigame (Dive)"},
	["Moonfish"] = {"Tropical Island"},
	["Forgotten Tome"] = {"IceBerg", "Tropical Island", "Volcano Cove"},

	-- Độ hiếm 3
	["Clownfish"] = {"Tropical Island", "Volcano Cove"},
	["Jumbo Shrimp"] = {"IceBerg", "Tropical Island", "LabWater"},
	["Blue Tang"] = {"Tropical Island"},
	["Lionfish"] = {"Volcano Cove", "Lava Pool", "Lab Cauldron"},
	["Viperfish"] = {"LabWater", "Lab Cauldron"},
	["Blenny"] = {"Cave", "Volcano Cove", "LabWater"},
	["Goldfish"] = {"Lake"},
	["Butterfly Fish"] = {"Tropical Island", "Volcano Cove", "LabWater"},
	["Buffalo Fish"] = {"Lake", "Cave", "Volcano Cove"},
	["Mackerel"] = {"IceBerg"},
	["Salmon"] = {"IceBerg"},
	["Red Snapper"] = {"Tropical Island", "Lava Pool"},
	["Eel"] = {"Cave", "LabWater"},
	["Lanternfish"] = {"Minigame (Dive)"},
	["Pike"] = {"Lake"},

	-- Độ hiếm 2
	["Sardine"] = {"IceBerg", "Cave", "LabWater"},
	["Fangtooth"] = {"LabWater", "Lab Cauldron"},
	["Rainbow Trout"] = {"Volcano Cove"},
	["Bonefish"] = {"Lava Pool", "Lab Cauldron"},
	["Flamecore"] = {"Lava Pool"},
	["Sea Bass"] = {"Lake", "IceBerg", "Tropical Island", "LabWater"},
	["Karp"] = {"Lake", "Cave", "Tropical Island", "Volcano Cove"},
	["Trout"] = {"Lake"},

	-- Rác (Độ hiếm 1)
	["Plastic Bottle"] = {"Lake", "IceBerg", "Tropical Island", "Volcano Cove", "LabWater"},
	["Old Boot"] = {"Lake", "IceBerg", "Cave", "Tropical Island", "Volcano Cove", "LabWater", "Lab Cauldron"}
}

-- Đồng bộ 100% dữ liệu cá mới từ FishingHoles.lootTable + lootTableNightModifier của game
pcall(function()
	local holeAlias = {
		["LavaPool"] = "Lava Pool",
		["VolcanoCove"] = "Volcano Cove",
		["TropicalIsland"] = "Tropical Island",
		["Tropical"] = "Tropical Island",
		["Lake"] = "Lake",
		["LabWater"] = "LabWater",
		["IceBerg"] = "IceBerg",
		["Iceberg"] = "IceBerg",
		["Cave"] = "Cave",
		["Cauldron"] = "Lab Cauldron",
		["LabAcid"] = "Lab Cauldron",
		["LabCauldron"] = "Lab Cauldron",
	}
	local function mapHoleName(raw)
		local s = tostring(raw)
		if holeAlias[s] then return holeAlias[s] end
		local norm = s:lower():gsub("%s+", "")
		for _, loc in ipairs(Locations) do
			local ln = loc.Name:lower():gsub("%s+", "")
			if ln == norm or ln:find(norm, 1, true) or norm:find(ln, 1, true) then
				return loc.Name
			end
		end
		return s
	end
	local holesMod = ReplicatedStorage.Scripts.Fishing.FishingMaster:FindFirstChild("FishingHoles")
	local holes = holesMod and require(holesMod)
	if type(holes) == "table" then
		for _, tbl in ipairs({ holes.lootTable, holes.lootTableNightModifier }) do
			if type(tbl) == "table" then
				for rawHole, arr in pairs(tbl) do
					local mapped = mapHoleName(rawHole)
					if type(arr) == "table" then
						for i = 1, #arr, 2 do
							local fName = arr[i]
							if type(fName) == "string" and fName ~= "" then
								FishPoolMap[fName] = FishPoolMap[fName] or {}
								if not table.find(FishPoolMap[fName], mapped) then
									table.insert(FishPoolMap[fName], mapped)
								end
							end
						end
					end
				end
			end
		end
	end
end)

-- ==================== THUẬT TOÁN TỐI ƯU HÓA LỘ TRÌNH (SET COVER) ====================
local function GetSmartFishingSequence()
	local missingFishList = {}

	for _, item in ipairs(save.perm.fishUnlocks) do
		local fData = FishModule.getFishData(item.name)
		if fData and fData.getType == "Fishing" and fData.rarity <= 6 and item.isLocked then
			local pools = FishPoolMap[item.name]
			if pools and pools[1] ~= "Minigame (Dive)" then
				table.insert(missingFishList, { Name = item.name, Rarity = fData.rarity, Pools = pools })
			end
		end
	end

	local uncovered = {}
	for _, f in ipairs(missingFishList) do
		uncovered[f.Name] = f
	end

	local smartSeq = {}
	local finalIndexes = {}

	-- Thuật toán tham lam bao phủ toàn bộ cá thiếu với số bãi ít nhất
	while next(uncovered) ~= nil do
		local bestLocIdx = nil
		local bestCoveredFish = {}

		for idx, loc in ipairs(Locations) do
			if not table.find(finalIndexes, idx) then
				local coveredThisLoc = {}
				for fishName, fInfo in pairs(uncovered) do
					for _, pName in ipairs(fInfo.Pools) do
						if string.find(loc.Name, pName) or string.find(pName, loc.Name) then
							table.insert(coveredThisLoc, fishName .. " (*" .. fInfo.Rarity .. ")")
							break
						end
					end
				end

				if #coveredThisLoc > #bestCoveredFish then
					bestCoveredFish = coveredThisLoc
					bestLocIdx = idx
				end
			end
		end

		if not bestLocIdx or #bestCoveredFish == 0 then
			break
		end

		table.insert(finalIndexes, bestLocIdx)
		table.insert(smartSeq, {
			Index = bestLocIdx,
			Name = Locations[bestLocIdx].Name,
			Count = #bestCoveredFish,
			FishList = bestCoveredFish
		})

		for _, itemStr in ipairs(bestCoveredFish) do
			local fName = itemStr:match("^(.-) %(%*")
			if fName then
				uncovered[fName] = nil
			end
		end
	end

	if #finalIndexes == 0 then
		finalIndexes = { 4 } -- Mặc định về Lake nếu không còn cá thiếu
	end

	return finalIndexes, smartSeq
end

-- ==================== NÚT CHECK CÁ THIẾU TỐI ƯU ====================
BtnCheckFish.MouseButton1Click:Connect(function()
	pcall(function()
		local totalMissing = 0
		local totalRebirthFish = FishModule.getNumFishTypes()
		local missingByPool = {}
		for _, loc in ipairs(Locations) do
			missingByPool[loc.Name] = {}
		end
		missingByPool["Minigame (Dive)"] = {}
		missingByPool["Khac / Chua ro"] = {}

		for _, item in ipairs(save.perm.fishUnlocks) do
			local fData = FishModule.getFishData(item.name)
			if fData and fData.getType == "Fishing" and fData.rarity <= 6 then
				if item.isLocked then
					totalMissing = totalMissing + 1
					local pools = FishPoolMap[item.name]
					local fishDisplay = item.name .. " (*" .. fData.rarity .. ")"

					if pools then
						for _, pName in ipairs(pools) do
							local matched = false
							for _, loc in ipairs(Locations) do
								if string.find(loc.Name, pName) or string.find(pName, loc.Name) then
									table.insert(missingByPool[loc.Name], fishDisplay)
									matched = true
									break
								end
							end
							if not matched then
								if pName == "Minigame (Dive)" then
									table.insert(missingByPool["Minigame (Dive)"], fishDisplay)
								else
									table.insert(missingByPool["Khac / Chua ro"], fishDisplay)
								end
							end
						end
					else
						table.insert(missingByPool["Khac / Chua ro"], fishDisplay)
					end
				end
			end
		end

		print("==================================================")
		print("TIẾN ĐỘ CÂU CÁ REBIRTH (TỐI ƯU)")
		print("Tổng số cá yêu cầu (Rarity 1-6): " .. totalRebirthFish)
		print("Số cá còn thiếu: " .. totalMissing .. " con")
		print("Cần thêm tối thiểu: " .. math.max(0, totalMissing - 6) .. " con để đủ điều kiện Rebirth")
		print("--------------------------------------------------")
		print("CHI TIẾT CÁ THIẾU TẠI TỪNG BÃI (ĐÃ TÍNH ĐA VÙNG):")

		for poolName, list in pairs(missingByPool) do
			if #list > 0 then
				print(string.format("• %s (%d con có thể câu):", poolName, #list))
				print("   -> " .. table.concat(list, ", "))
			end
		end

		local bestIndexes, optimalRoute = GetSmartFishingSequence()
		print("--------------------------------------------------")
		print("LỘ TRÌNH TỐI ƯU NHẤT ĐƯỢC CHỌN (TIẾT KIỆM THỜI GIAN NHẤT):")
		for stt, leg in ipairs(optimalRoute) do
			print(string.format("   %d. %s (Bao phủ %d con): %s", stt, leg.Name, leg.Count, table.concat(leg.FishList, ", ")))
		end
		print("==================================================")
	end)
end)

local CustomSequence = {}
local targetClockTime = 14
local isHoldingMouse = false
local isPlayingBonusGame = false

local function ApplyLighting(timeVal)
	if timeVal ~= nil then targetClockTime = timeVal end
	Lighting.Ambient = Color3.fromRGB(255, 255, 255)
	Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
	Lighting.Brightness = 2
	Lighting.ClockTime = targetClockTime
	Lighting.FogEnd = 1e6
	Lighting.GlobalShadows = false

	for _, effect in pairs(Lighting:GetChildren()) do
		if effect:IsA("Atmosphere") then
			effect.Density = 0
		elseif effect:IsA("ColorCorrectionEffect") then
			effect.Brightness = 0.05
			effect.Contrast = 0
		elseif effect:IsA("BloomEffect") or effect:IsA("DepthOfFieldEffect") then
			effect.Enabled = false
		end
	end
end

local isUpdatingLighting = false
local lightingConn = Lighting.Changed:Connect(function(prop)
	if not isScriptAlive then return end
	if isUpdatingLighting then return end
	if prop == "ClockTime" or prop == "Ambient" or prop == "OutdoorAmbient" or prop == "Brightness" or prop == "FogEnd" or prop == "GlobalShadows" then
		if Lighting.ClockTime ~= targetClockTime or Lighting.Brightness ~= 2 or Lighting.GlobalShadows ~= false then
			isUpdatingLighting = true
			ApplyLighting()
			isUpdatingLighting = false
		end
	end
end)
table.insert(scriptConnections, lightingConn)

ApplyLighting(14)

local function getBonusGameUI()
	for _, g in ipairs(playerGui:GetChildren()) do
		if g:IsA("ScreenGui") and g.Enabled then
			local n = g.Name:lower()
			if n == "fishingbonusgametut" or n == "bonusgameui" or n:find("bonusgame") or n:find("divegame") then
				return g
			end
		end
	end
	return nil
end

local function checkBonusActive()
	if isPlayingBonusGame then return true end
	if getBonusGameUI() ~= nil then return true end
	return false
end

local function forceStopFishing()
	pcall(function()
		local stopEv = events and events:FindFirstChild("StopFishing")
		if stopEv and stopEv:IsA("BindableEvent") then
			stopEv:Fire()
		end
		local forceEndEv = events and events:FindFirstChild("ForceEndFishing")
		if forceEndEv and forceEndEv:IsA("BindableEvent") then
			forceEndEv:Fire()
		end
		local pGui = Player:FindFirstChild("PlayerGui")
		local closeBtn = pGui and pGui:FindFirstChild("StopFishingUI")
			and pGui.StopFishingUI:FindFirstChild("FishButtonsFrame")
			and pGui.StopFishingUI.FishButtonsFrame:FindFirstChild("CloseButtonFrame")
			and pGui.StopFishingUI.FishButtonsFrame.CloseButtonFrame:FindFirstChild("CloseButton")

		if closeBtn and firesignal then
			firesignal(closeBtn.Activated)
			firesignal(closeBtn.MouseButton1Click)
		end
	end)
end

local function MaximizeZoom()
	pcall(function()
		Player.CameraMaxZoomDistance = 400
		Player.CameraMinZoomDistance = 400
		task.wait(0.12)
		Player.CameraMinZoomDistance = 0.5
	end)
end

local function InstantTP(targetCFrame, locName, targetBobCF)
	isPlayingBonusGame = false
	forceStopFishing()
	task.wait(0.2)
	
	local char = Player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if root then
		pcall(function() Player:RequestStreamAroundAsync(targetCFrame.Position, 2) end)
		root.CFrame = targetCFrame
		if targetBobCF then
			task.wait(0.1)
			local bobPos = targetBobCF.Position
			root.CFrame = CFrame.lookAt(root.Position, Vector3.new(bobPos.X, root.Position.Y, bobPos.Z))
		end
	end
	if locName then
		if locName:find("IceBerg") or locName:find("Lake") then
			ApplyLighting(0)
		else
			ApplyLighting(14)
		end
	end
	MaximizeZoom()
	task.wait(0.3)
end

local function updateSequenceUI()
	for _, child in ipairs(Scroll2Right:GetChildren()) do
		if child.Name:match("^Row_") and child:FindFirstChild("SelectBtn") then
			child.SelectBtn.Text = ""
			child.SelectBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
		end
	end
	for order, locIndex in ipairs(CustomSequence) do
		local row = Scroll2Right:FindFirstChild("Row_" .. locIndex)
		if row then
			row.SelectBtn.Text = tostring(order)
			row.SelectBtn.BackgroundColor3 = Color3.fromRGB(200, 150, 0)
		end
	end
end

for i, loc in ipairs(Locations) do
	local RowFrame = Instance.new("Frame", Scroll2Right)
	RowFrame.Name = "Row_" .. i
	RowFrame.Size = UDim2.new(0.95, 0, 0, 35)
	RowFrame.BackgroundTransparency = 1

	local SelectBtn = Instance.new("TextButton", RowFrame)
	SelectBtn.Name = "SelectBtn"
	SelectBtn.Size = UDim2.new(0, 35, 1, 0)
	SelectBtn.Text = ""
	SelectBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
	SelectBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	SelectBtn.Font = Enum.Font.GothamBold
	SelectBtn.TextSize = 14

	local TpBtn = Instance.new("TextButton", RowFrame)
	TpBtn.Size = UDim2.new(1, -40, 1, 0)
	TpBtn.Position = UDim2.new(0, 40, 0, 0)
	TpBtn.Text = (loc.Name == "Lake") and "Lake [B]" or loc.Name
	TpBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
	TpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	TpBtn.Font = Enum.Font.GothamSemibold
	TpBtn.TextSize = 12

	TpBtn.MouseButton1Click:Connect(function()
		InstantTP(loc.Pos, loc.Name, loc.Bob)
	end)

	SelectBtn.MouseButton1Click:Connect(function()
		local pos = table.find(CustomSequence, i)
		if pos then
			table.remove(CustomSequence, pos)
		else
			table.insert(CustomSequence, i)
		end
		updateSequenceUI()
	end)
end

local function setAutoFishState(enable)
	ScriptStates.AutoFish = enable
	if enable then
		BtnAutoFish.Text = "AUTO FISH [P]: ON"
		BtnAutoFish.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
		MaximizeZoom()
	else
		BtnAutoFish.Text = "AUTO FISH [P]: OFF"
		BtnAutoFish.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
		isPlayingBonusGame = false
		if isHoldingMouse then
			VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
			isHoldingMouse = false
		end
	end
end

BtnAutoFish.MouseButton1Click:Connect(function()
	setAutoFishState(not ScriptStates.AutoFish)
end)

BtnAutoForage.MouseButton1Click:Connect(function()
	ScriptStates.AutoForage = not ScriptStates.AutoForage
	if ScriptStates.AutoForage then
		BtnAutoForage.Text = "AUTO FORAGE (MAP): ON"
		BtnAutoForage.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
	else
		BtnAutoForage.Text = "AUTO FORAGE (MAP): OFF"
		BtnAutoForage.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
	end
end)

BtnAutoCheese.MouseButton1Click:Connect(function()
	ScriptStates.AutoCheese = not ScriptStates.AutoCheese
	if ScriptStates.AutoCheese then
		BtnAutoCheese.Text = "AUTO USE CHEESE: ON"
		BtnAutoCheese.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
	else
		BtnAutoCheese.Text = "AUTO USE CHEESE: OFF"
		BtnAutoCheese.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
	end
end)

local originalGetBonusCatch = SealModule.getHasBonusCatch

BtnBonus.MouseButton1Click:Connect(function()
	ScriptStates.BonusGameDisabled = not ScriptStates.BonusGameDisabled
	if ScriptStates.BonusGameDisabled then
		BtnBonus.Text = "DISABLE BONUS GAME: ON"
		BtnBonus.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
		SealModule.getHasBonusCatch = function(...) return { Value = false } end
	else
		BtnBonus.Text = "DISABLE BONUS GAME: OFF"
		BtnBonus.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
		SealModule.getHasBonusCatch = originalGetBonusCatch
	end
end)

local SELL_THRESHOLD = 60
local DEFAULT_RARE_FISH = {"Killer Whale", "Giant Squid", "Humpback Whale", "Megalodon", "Blue Crab", "Ranchu"}
local SELL_CFRAME = CFrame.new(504.400482, 147.999954, 66.8398056, 0.999999642, 5.77697854e-08, -0.000814561849, -5.77698067e-08, 1, 3.86442689e-16, 0.000814561849, 4.70566953e-11, 0.999999642)
local FAV_CONFIG_FILE = "MetaEpiphany_SillySeal_Favorite.json"
local ProcessedFish = setmetatable({}, {__mode = "k"})

local AllFishLookup = {}
local AllFishList = {}

local function BuildAllFishCatalog()
	local seen = {}
	local function addFish(fishName, fallbackRarity)
		if type(fishName) ~= "string" or fishName == "" or seen[fishName] then return end
		local rarity = tonumber(fallbackRarity) or 1
		pcall(function()
			local fData = FishModule.getFishData(fishName)
			if type(fData) == "table" and tonumber(fData.rarity) then
				rarity = tonumber(fData.rarity)
			elseif type(FishModule.getRarity) == "function" then
				local r = FishModule.getRarity(fishName)
				if tonumber(r) then rarity = tonumber(r) end
			end
		end)
		seen[fishName] = rarity
	end
	pcall(function()
		if type(FishModule.getAllFishData) == "function" then
			local allData = FishModule.getAllFishData()
			if type(allData) == "table" then
				for k, v in pairs(allData) do
					if type(v) == "table" then
						addFish(type(v.name) == "string" and v.name or (type(k) == "string" and k or nil), v.rarity)
					elseif type(k) == "string" then
						addFish(k, 1)
					end
				end
			end
		end
	end)
	pcall(function()
		if type(FishModule.getBossFish) == "function" then
			local bosses = FishModule.getBossFish()
			if type(bosses) == "table" then
				for k, v in pairs(bosses) do
					if type(v) == "string" then addFish(v, 7)
					elseif type(v) == "table" and type(v.name) == "string" then addFish(v.name, v.rarity or 7)
					elseif type(k) == "string" then addFish(k, 7) end
				end
			end
		end
	end)
	pcall(function()
		if save and save.perm and type(save.perm.fishUnlocks) == "table" then
			for _, item in ipairs(save.perm.fishUnlocks) do
				if type(item) == "table" and type(item.name) == "string" then
					addFish(item.name, 1)
				end
			end
		end
	end)
	for fishName in pairs(FishPoolMap) do
		addFish(fishName, 1)
	end
	for fishName, rarity in pairs(seen) do
		AllFishLookup[fishName] = rarity
		table.insert(AllFishList, { Name = fishName, Rarity = rarity })
	end
	table.sort(AllFishList, function(a, b)
		if a.Rarity ~= b.Rarity then
			return a.Rarity > b.Rarity
		end
		return a.Name < b.Name
	end)
end
BuildAllFishCatalog()

local FavoriteFishMap = {}
for _, fishName in ipairs(DEFAULT_RARE_FISH) do
	FavoriteFishMap[fishName] = true
end

local function SaveFavoriteConfig()
	pcall(function()
		if type(writefile) ~= "function" then return end
		local selected = {}
		for fishName, enabled in pairs(FavoriteFishMap) do
			if enabled then
				table.insert(selected, fishName)
			end
		end
		table.sort(selected)
		local payload = HttpService:JSONEncode({
			AutoFavorite = ScriptStates.AutoFavorite,
			Selected = selected
		})
		writefile(FAV_CONFIG_FILE, payload)
	end)
end

local function LoadFavoriteConfig()
	pcall(function()
		if type(isfile) ~= "function" or type(readfile) ~= "function" then return end
		if not isfile(FAV_CONFIG_FILE) then return end
		local raw = readfile(FAV_CONFIG_FILE)
		local decoded = HttpService:JSONDecode(raw)
		if type(decoded) == "table" then
			if type(decoded.AutoFavorite) == "boolean" then
				ScriptStates.AutoFavorite = decoded.AutoFavorite
			end
			if type(decoded.Selected) == "table" then
				FavoriteFishMap = {}
				for _, fishName in ipairs(decoded.Selected) do
					if type(fishName) == "string" then
						FavoriteFishMap[fishName] = true
					end
				end
			end
		end
	end)
end
LoadFavoriteConfig()

local function getFavoriteSelectedCount()
	local n = 0
	for _, enabled in pairs(FavoriteFishMap) do
		if enabled then n = n + 1 end
	end
	return n
end

local function getRarityColor(rarity)
	if rarity >= 7 then return Color3.fromRGB(255, 215, 0)
	elseif rarity == 6 then return Color3.fromRGB(255, 110, 90)
	elseif rarity == 5 then return Color3.fromRGB(200, 120, 255)
	elseif rarity == 4 then return Color3.fromRGB(90, 200, 255)
	elseif rarity == 3 then return Color3.fromRGB(120, 235, 140)
	else return Color3.fromRGB(210, 210, 210) end
end

local function GetFavoriteRemote()
	local remote = ReplicatedStorage:FindFirstChild("FavoritedFish", true)
	if not remote then remote = ReplicatedStorage:FindFirstChild("LockFish", true) or ReplicatedStorage:FindFirstChild("Favorite", true) end
	return remote
end
local FavRemote = GetFavoriteRemote()

local function getWeaponNameSet()
	local set = {
		["Fishing Rod"] = true,
		["Giant Axe"] = true,
		["Pillow"] = true
	}
	pcall(function()
		local h = save and (save.Hunting or (save.Data and save.Data.Hunting))
		if h and type(h.Weapons) == "table" then
			for _, w in pairs(h.Weapons) do
				if type(w) == "table" and type(w.name) == "string" then
					set[w.name] = true
				end
			end
		end
	end)
	return set
end

local function getBaseFishName(tool, weaponSet)
	if not tool or not tool:IsA("Tool") then return nil end
	local rawName = tool.Name
	if weaponSet and weaponSet[rawName] then return nil end

	if AllFishLookup[rawName] then return rawName end

	local cleaned = rawName:gsub("%s*%b()$", ""):gsub("%s*%b[]$", ""):gsub("^%s+", ""):gsub("%s+$", "")
	if cleaned ~= rawName and cleaned ~= "" then
		if AllFishLookup[cleaned] then return cleaned end
	end

	local attrFish = tool:GetAttribute("FishName") or tool:GetAttribute("Fish")
	if type(attrFish) == "string" and attrFish ~= "" then
		return attrFish
	end

	local lowerRaw = rawName:lower()
	if lowerRaw:find("rod") or lowerRaw:find("axe") or lowerRaw:find("pillow") or lowerRaw:find("reel") then
		return nil
	end

	local bestMatch = nil
	for fishName in pairs(AllFishLookup) do
		local escaped = fishName:gsub("([%(%)%.%%%+%-%*%?%[%]%^%$])", "%%%1")
		if rawName:find("%f[%a]" .. escaped .. "%f[%A]") then
			if not bestMatch or #fishName > #bestMatch then
				bestMatch = fishName
			end
		end
	end
	return bestMatch
end

local function isFishAlreadyFavorited(tool, baseName)
	if not tool then return false end
	if ProcessedFish[tool] then return true end
	if tool:GetAttribute("Favorited") == true or tool:GetAttribute("IsFavorited") == true or tool:GetAttribute("Favorite") == true then
		return true
	end
	local favVal = tool:FindFirstChild("Favorited") or tool:FindFirstChild("IsFavorited") or tool:FindFirstChild("Favorite")
	if favVal and favVal:IsA("BoolValue") and favVal.Value then
		return true
	end
	if ScriptStates.AutoFavorite and baseName and FavoriteFishMap[baseName] then
		return true
	end
	return false
end

local function AutoLockRareFish()
	if not ScriptStates.AutoFavorite then return end
	if not FavRemote then FavRemote = GetFavoriteRemote() end
	if not FavRemote then return end

	local weaponSet = getWeaponNameSet()
	local backpack = Player:FindFirstChild("Backpack")
	local char = Player.Character
	local allItems = {}
	if backpack then
		for _, v in ipairs(backpack:GetChildren()) do
			if v:IsA("Tool") then table.insert(allItems, v) end
		end
	end
	if char then
		for _, v in ipairs(char:GetChildren()) do
			if v:IsA("Tool") then table.insert(allItems, v) end
		end
	end

	for _, item in ipairs(allItems) do
		local baseName = getBaseFishName(item, weaponSet)
		if (baseName and FavoriteFishMap[baseName]) or FavoriteFishMap[item.Name] then
			if not ProcessedFish[item] then
				pcall(function() FavRemote:FireServer(item, true) end)
				ProcessedFish[item] = true
			end
		end
	end
end

-- ==================== TAB 3: FAVORITE UI ====================
do
local BtnAutoFavorite = Instance.new("TextButton", Tab3Frame)
BtnAutoFavorite.Size = UDim2.new(1, -16, 0, 34)
BtnAutoFavorite.Position = UDim2.new(0, 8, 0, 6)
BtnAutoFavorite.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnAutoFavorite.Font = Enum.Font.GothamBold
BtnAutoFavorite.TextSize = 13
BtnAutoFavorite.BorderSizePixel = 0

local FavControlsBar = Instance.new("Frame", Tab3Frame)
FavControlsBar.Size = UDim2.new(1, -16, 0, 28)
FavControlsBar.Position = UDim2.new(0, 8, 0, 46)
FavControlsBar.BackgroundTransparency = 1

local InputFavSearch = Instance.new("TextBox", FavControlsBar)
InputFavSearch.Size = UDim2.new(0.46, -4, 1, 0)
InputFavSearch.Position = UDim2.new(0, 0, 0, 0)
InputFavSearch.PlaceholderText = "Tìm tên cá..."
InputFavSearch.Text = ""
InputFavSearch.ClearTextOnFocus = false
InputFavSearch.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
InputFavSearch.TextColor3 = Color3.fromRGB(255, 255, 255)
InputFavSearch.Font = Enum.Font.Gotham
InputFavSearch.TextSize = 12
InputFavSearch.BorderSizePixel = 0

local BtnFavDefault = Instance.new("TextButton", FavControlsBar)
BtnFavDefault.Size = UDim2.new(0.20, -4, 1, 0)
BtnFavDefault.Position = UDim2.new(0.46, 2, 0, 0)
BtnFavDefault.Text = "Mặc định"
BtnFavDefault.BackgroundColor3 = Color3.fromRGB(160, 120, 20)
BtnFavDefault.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnFavDefault.Font = Enum.Font.GothamBold
BtnFavDefault.TextSize = 11
BtnFavDefault.BorderSizePixel = 0

local BtnFavR6Plus = Instance.new("TextButton", FavControlsBar)
BtnFavR6Plus.Size = UDim2.new(0.17, -4, 1, 0)
BtnFavR6Plus.Position = UDim2.new(0.66, 2, 0, 0)
BtnFavR6Plus.Text = "Chọn R6+"
BtnFavR6Plus.BackgroundColor3 = Color3.fromRGB(140, 60, 180)
BtnFavR6Plus.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnFavR6Plus.Font = Enum.Font.GothamBold
BtnFavR6Plus.TextSize = 11
BtnFavR6Plus.BorderSizePixel = 0

local BtnFavClear = Instance.new("TextButton", FavControlsBar)
BtnFavClear.Size = UDim2.new(0.17, -2, 1, 0)
BtnFavClear.Position = UDim2.new(0.83, 2, 0, 0)
BtnFavClear.Text = "Bỏ hết"
BtnFavClear.BackgroundColor3 = Color3.fromRGB(150, 45, 45)
BtnFavClear.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnFavClear.Font = Enum.Font.GothamBold
BtnFavClear.TextSize = 11
BtnFavClear.BorderSizePixel = 0

local FavScroll = Instance.new("ScrollingFrame", Tab3Frame)
FavScroll.Size = UDim2.new(1, -12, 1, -86)
FavScroll.Position = UDim2.new(0, 6, 0, 80)
FavScroll.BackgroundTransparency = 1
FavScroll.ScrollBarThickness = 6
FavScroll.CanvasSize = UDim2.new(0, 0, 0, 0)

local FavGrid = Instance.new("UIGridLayout", FavScroll)
FavGrid.CellSize = UDim2.new(0.5, -8, 0, 30)
FavGrid.CellPadding = UDim2.new(0, 6, 0, 5)
FavGrid.SortOrder = Enum.SortOrder.LayoutOrder

local favGridConn = FavGrid:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	FavScroll.CanvasSize = UDim2.new(0, 0, 0, FavGrid.AbsoluteContentSize.Y + 10)
end)
table.insert(scriptConnections, favGridConn)

local FavFishButtons = {}

local function RefreshAutoFavoriteHeader()
	local cnt = getFavoriteSelectedCount()
	if ScriptStates.AutoFavorite then
		BtnAutoFavorite.Text = string.format("AUTO FAVORITE: ON (%d con đã chọn)", cnt)
		BtnAutoFavorite.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
	else
		BtnAutoFavorite.Text = string.format("AUTO FAVORITE: OFF (%d con đã chọn)", cnt)
		BtnAutoFavorite.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
	end
end

local function UpdateFavFishBtnVisual(entry)
	local selected = FavoriteFishMap[entry.Name] == true
	entry.Btn.BackgroundColor3 = selected and Color3.fromRGB(35, 95, 45) or Color3.fromRGB(35, 35, 35)
	entry.Btn.Text = string.format("%s [*%d] %s", selected and "☑" or "☐", entry.Rarity, entry.Name)
	entry.Btn.TextColor3 = selected and Color3.fromRGB(255, 255, 255) or getRarityColor(entry.Rarity)
end

for idx, fishInfo in ipairs(AllFishList) do
	local fBtn = Instance.new("TextButton", FavScroll)
	fBtn.Name = "FavFish_" .. fishInfo.Name
	fBtn.LayoutOrder = idx
	fBtn.Font = Enum.Font.GothamSemibold
	fBtn.TextSize = 11
	fBtn.TextXAlignment = Enum.TextXAlignment.Left
	fBtn.BorderSizePixel = 0

	local pad = Instance.new("UIPadding", fBtn)
	pad.PaddingLeft = UDim.new(0, 8)

	local entry = { Name = fishInfo.Name, Rarity = fishInfo.Rarity, Btn = fBtn }
	UpdateFavFishBtnVisual(entry)
	table.insert(FavFishButtons, entry)

	fBtn.MouseButton1Click:Connect(function()
		FavoriteFishMap[fishInfo.Name] = not FavoriteFishMap[fishInfo.Name]
		UpdateFavFishBtnVisual(entry)
		RefreshAutoFavoriteHeader()
		SaveFavoriteConfig()
		if ScriptStates.AutoFavorite and FavoriteFishMap[fishInfo.Name] then
			task.spawn(AutoLockRareFish)
		end
	end)
end

RefreshAutoFavoriteHeader()

BtnAutoFavorite.MouseButton1Click:Connect(function()
	ScriptStates.AutoFavorite = not ScriptStates.AutoFavorite
	RefreshAutoFavoriteHeader()
	SaveFavoriteConfig()
	if ScriptStates.AutoFavorite then
		task.spawn(AutoLockRareFish)
	end
end)

BtnFavDefault.MouseButton1Click:Connect(function()
	FavoriteFishMap = {}
	for _, fishName in ipairs(DEFAULT_RARE_FISH) do
		FavoriteFishMap[fishName] = true
	end
	for _, entry in ipairs(FavFishButtons) do
		UpdateFavFishBtnVisual(entry)
	end
	RefreshAutoFavoriteHeader()
	SaveFavoriteConfig()
	if ScriptStates.AutoFavorite then
		task.spawn(AutoLockRareFish)
	end
end)

BtnFavR6Plus.MouseButton1Click:Connect(function()
	for _, entry in ipairs(FavFishButtons) do
		if entry.Rarity >= 6 then
			FavoriteFishMap[entry.Name] = true
			UpdateFavFishBtnVisual(entry)
		end
	end
	RefreshAutoFavoriteHeader()
	SaveFavoriteConfig()
	if ScriptStates.AutoFavorite then
		task.spawn(AutoLockRareFish)
	end
end)

BtnFavClear.MouseButton1Click:Connect(function()
	FavoriteFishMap = {}
	for _, entry in ipairs(FavFishButtons) do
		UpdateFavFishBtnVisual(entry)
	end
	RefreshAutoFavoriteHeader()
	SaveFavoriteConfig()
end)

local favSearchConn = InputFavSearch:GetPropertyChangedSignal("Text"):Connect(function()
	local query = InputFavSearch.Text:lower():gsub("^%s+", ""):gsub("%s+$", "")
	for _, entry in ipairs(FavFishButtons) do
		if query == "" then
			entry.Btn.Visible = true
		else
			entry.Btn.Visible = entry.Name:lower():find(query, 1, true) ~= nil
		end
	end
	FavScroll.CanvasSize = UDim2.new(0, 0, 0, FavGrid.AbsoluteContentSize.Y + 10)
end)
table.insert(scriptConnections, favSearchConn)
end

local function getFishCounts()
	local weaponSet = getWeaponNameSet()
	local backpack = Player:FindFirstChild("Backpack")
	local char = Player.Character
	local totalFish = 0
	local sellableFish = 0

	local function scanContainer(container)
		if not container then return end
		for _, item in ipairs(container:GetChildren()) do
			if item:IsA("Tool") then
				local baseName = getBaseFishName(item, weaponSet)
				if baseName then
					totalFish = totalFish + 1
					if not isFishAlreadyFavorited(item, baseName) then
						sellableFish = sellableFish + 1
					end
				end
			end
		end
	end

	scanContainer(backpack)
	scanContainer(char)
	return totalFish, sellableFish
end

local function getFishCount()
	local totalFish = getFishCounts()
	return totalFish
end

local function getSellPrompt()
	for _, obj in ipairs(Workspace:GetDescendants()) do
		if obj:IsA("ProximityPrompt") and obj.Name == "SellAllFish" then return obj end
	end
	return nil
end

local isSelling = false

local function executeSellLogic(requireTeleport)
	if isSelling then return end
	local char = Player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if not root then return end

	isSelling = true
	local wasAutoFish = ScriptStates.AutoFish
	local wasMelee = ScriptStates.MeleeFarming
	local oldPos = root.CFrame

	pcall(function()
		if ScriptStates.AutoFavorite then
			AutoLockRareFish()
			task.wait(0.25)
		end

		if wasAutoFish then
			ScriptStates.AutoFish = false
			forceStopFishing()
			if isHoldingMouse then
				VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
				isHoldingMouse = false
			end
		end
		if wasMelee then
			ScriptStates.MeleeFarming = false
		end

		if LblMainStatus then LblMainStatus.Text = "Đang đi bán cá..." end

		if requireTeleport then
			pcall(function() Player:RequestStreamAroundAsync(SELL_CFRAME.Position, 2) end)
			root.CFrame = SELL_CFRAME
			task.wait(0.6)
		end

		local sellPrompt = getSellPrompt()
		local waitStart = tick()
		while not sellPrompt and (tick() - waitStart < 1.8) and isScriptAlive do
			task.wait(0.15)
			sellPrompt = getSellPrompt()
		end

		if sellPrompt and fireproximityprompt then
			fireproximityprompt(sellPrompt)
			task.wait(0.75)
			local _, remainingSellable = getFishCounts()
			if remainingSellable > 0 and isScriptAlive then
				sellPrompt = getSellPrompt()
				if sellPrompt then
					fireproximityprompt(sellPrompt)
					task.wait(0.6)
				end
			end
		end

		if requireTeleport and isScriptAlive then
			task.wait(0.4)
			local returnCF = wasMelee and CFrame.new(498.747375, 130.0, 89.1890793) or oldPos
			pcall(function() Player:RequestStreamAroundAsync(returnCF.Position, 2) end)
			local liveChar = Player.Character
			local liveRoot = liveChar and liveChar:FindFirstChild("HumanoidRootPart")
			if liveRoot then
				liveRoot.CFrame = returnCF
			end
			task.wait(wasMelee and 0.9 or 0.4)
		end

		-- Khi Auto Farm & Rebirth đang bật: kiểm tra mua/trang bị Red Tier trước khi câu tiếp
		if isScriptAlive and ScriptStates.AutoFarmRebirth then
			local needsRed = false
			for _, rt in ipairs(RedTierItems) do
				if not isUnlocked(rt.Name) then needsRed = true; break end
			end
			if needsRed then
				if LblMainStatus then LblMainStatus.Text = "Đang kiểm tra mua đồ Red Tier..." end
				pcall(CheckAndEquipRedTier)
				task.wait(0.35)
			end
		end

		if isScriptAlive then
			if wasMelee then
				ScriptStates.MeleeFarming = true
			end
			if wasAutoFish then
				setAutoFishState(true)
			end
			if LblMainStatus then LblMainStatus.Text = "Đã bán cá & quay lại!" end
		end
	end)

	isSelling = false
end

local function applyBonusCollisions()
	local bonusHelperModule = playerGui:FindFirstChild("BonusGameHelper", true)
	if bonusHelperModule and bonusHelperModule:IsA("ModuleScript") then
		local BonusHelper = require(bonusHelperModule)
		local origIsColliding = BonusHelper.isColliding
		BonusHelper.isColliding = function(hook, entity, prevPos)
			if entity and entity.Name == "FishHead" then
				return true
			elseif entity and (entity:HasTag("IsBomb") or entity:HasTag("ComplexCollider") or entity.Name:find("Bomb")) then
				return false
			end
			return origIsColliding(hook, entity, prevPos)
		end
	end
end

local beginBonusConn = minigameEvents.BeginBonusGame.Event:Connect(function()
	if not isScriptAlive then return end
	if ScriptStates.BonusGameDisabled then return end
	isPlayingBonusGame = true
	applyBonusCollisions()

	task.spawn(function()
		local tut = playerGui:FindFirstChild("FishingBonusGameTut")
		if tut then
			local capture = tut:FindFirstChild("InputCapture", true)
			if capture and capture:IsA("GuiButton") and firesignal then
				firesignal(capture.Activated)
			end
		end

		local cam = Workspace.CurrentCamera
		local vp = cam and cam.ViewportSize or Vector2.new(800, 600)
		local cx, cy = vp.X / 2, vp.Y / 2
		for _ = 1, 6 do
			if not isPlayingBonusGame or not isScriptAlive then break end
			VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, true, game, 0)
			task.wait(0.02)
			VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 0)
			task.wait(0.08)
		end
	end)

	task.spawn(function()
		task.wait(0.2)
		if not isScriptAlive then return end
		local manager = playerGui:FindFirstChild("BonusGameManager", true)
		if manager then
			local speedMod = manager:FindFirstChild("AddGameSpeedMod")
			local invul = manager:FindFirstChild("AddInvulTime")
			if speedMod and speedMod:IsA("BindableFunction") then
				pcall(function() speedMod:Invoke(8, 60) end)
			end
			if invul and invul:IsA("BindableFunction") then
				pcall(function() invul:Invoke(60) end)
			end
		end
	end)
end)
table.insert(scriptConnections, beginBonusConn)

local endFishingGameConn = minigameEvents.EndFishingGame.Event:Connect(function()
	if not isScriptAlive then return end
	isPlayingBonusGame = false
end)
table.insert(scriptConnections, endFishingGameConn)

task.spawn(function()
	while isScriptAlive do
		task.wait(0.25)
		if isPlayingBonusGame and not getBonusGameUI() then
			task.wait(0.2)
			if not getBonusGameUI() then
				isPlayingBonusGame = false
			end
		end
	end
end)

local function RefreshAutoSellButtonText(totalFish)
	local count = totalFish
	if count == nil then
		count = getFishCount()
	end
	if ScriptStates.AutoSellTP then
		BtnAutoSellTp.Text = string.format("AUTOSELL TP (60/60): ON [%d/%d]", count, SELL_THRESHOLD)
		BtnAutoSellTp.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
	else
		BtnAutoSellTp.Text = string.format("AUTOSELL TP (60/60): OFF [%d/%d]", count, SELL_THRESHOLD)
		BtnAutoSellTp.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
	end
end

BtnSellNow.MouseButton1Click:Connect(function()
	task.spawn(function()
		executeSellLogic(true)
	end)
end)

BtnAutoSellTp.MouseButton1Click:Connect(function()
	ScriptStates.AutoSellTP = not ScriptStates.AutoSellTP
	RefreshAutoSellButtonText()
end)

RefreshAutoSellButtonText()

task.spawn(function()
	while isScriptAlive and task.wait(2) do
		if ScriptStates.AutoFavorite then
			AutoLockRareFish()
		end
	end
end)

task.spawn(function()
	local lastAutoSellTime = 0
	while isScriptAlive do
		task.wait(1.5)
		local totalFish, sellableFish = getFishCounts()
		RefreshAutoSellButtonText(totalFish)

		if ScriptStates.AutoSellTP and not isSelling and not isRebirthing then
			local fishingUI = playerGui:FindFirstChild("FishingGameUI")
			local inMinigame = (fishingUI and fishingUI.Enabled) or isPlayingBonusGame or checkBonusActive()
			if not inMinigame and totalFish >= SELL_THRESHOLD and sellableFish > 0 and (tick() - lastAutoSellTime) >= 8 then
				lastAutoSellTime = tick()
				if LblMainStatus then
					LblMainStatus.Text = string.format("Bag đầy (%d/%d) -> Auto Sell...", totalFish, SELL_THRESHOLD)
				end
				executeSellLogic(true)
			end
		end
	end
end)

local function toggleGraphics()
	ScriptStates.LiteGraphics = not ScriptStates.LiteGraphics
	BtnLite.Text = ScriptStates.LiteGraphics and "LITE GRAPHIC [F8]: ON" or "LITE GRAPHIC [F8]: OFF"
	BtnLite.BackgroundColor3 = ScriptStates.LiteGraphics and Color3.fromRGB(50, 150, 50) or Color3.fromRGB(150, 50, 50)

	local character = Player.Character
	if ScriptStates.LiteGraphics then
		if not Lighting:GetAttribute("OrigShadows") then Lighting:SetAttribute("OrigShadows", Lighting.GlobalShadows) end
		Lighting.GlobalShadows = false
	else
		local origShadows = Lighting:GetAttribute("OrigShadows")
		if origShadows ~= nil then Lighting.GlobalShadows = origShadows end
	end

	for _, obj in pairs(Workspace:GetDescendants()) do
		if character and obj:IsDescendantOf(character) then continue end
		if obj:IsA("BasePart") then
			if ScriptStates.LiteGraphics then
				if not obj:GetAttribute("OrigTrans") then obj:SetAttribute("OrigTrans", obj.Transparency) end
				if not obj:GetAttribute("OrigShadow") then obj:SetAttribute("OrigShadow", obj.CastShadow) end
				obj.Transparency = 1
				obj.CastShadow = false
			else
				local t, s = obj:GetAttribute("OrigTrans"), obj:GetAttribute("OrigShadow")
				if t then obj.Transparency = t end
				if s ~= nil then obj.CastShadow = s end
			end
		elseif obj:IsA("Decal") or obj:IsA("Texture") then
			if ScriptStates.LiteGraphics then
				if not obj:GetAttribute("OrigTrans") then obj:SetAttribute("OrigTrans", obj.Transparency) end
				obj.Transparency = 1
			else
				local t = obj:GetAttribute("OrigTrans")
				if t then obj.Transparency = t end
			end
		elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") then
			if ScriptStates.LiteGraphics then
				if not obj:GetAttribute("OrigEnabled") then obj:SetAttribute("OrigEnabled", obj.Enabled) end
				obj.Enabled = false
			else
				local e = obj:GetAttribute("OrigEnabled")
				if e ~= nil then obj.Enabled = e end
			end
		end
	end
end

toggleGraphicsFn = toggleGraphics
BtnLite.MouseButton1Click:Connect(toggleGraphics)
toggleGraphics()

-- ==================== AUTO ROLL BOBBER (TAB SPIN) ====================
local AutoBobberEnabled = false
local bobberRolls = 0
BtnAutoBobber.MouseButton1Click:Connect(function()
	AutoBobberEnabled = not AutoBobberEnabled
	BtnAutoBobber.Text = AutoBobberEnabled and "AUTO ROLL BOBBER: ON" or "AUTO ROLL BOBBER: OFF"
	BtnAutoBobber.BackgroundColor3 = AutoBobberEnabled and Color3.fromRGB(50, 200, 50) or Color3.fromRGB(200, 50, 50)
	if not AutoBobberEnabled then
		LblBobberStatus.Text = string.format("Bobber: Đã dừng (đã roll %d lượt)", bobberRolls)
		return
	end
	task.spawn(function()
		local rollRemote = events:FindFirstChild("RollUpgrade")
		if not rollRemote then
			LblBobberStatus.Text = "Bobber: Thiếu remote RollUpgrade!"
			AutoBobberEnabled = false
			BtnAutoBobber.Text = "AUTO ROLL BOBBER: OFF"
			BtnAutoBobber.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
			return
		end
		while isScriptAlive and AutoBobberEnabled do
			local ok, err = pcall(function()
				rollRemote:FireServer(true)
			end)
			if not ok then
				LblBobberStatus.Text = "Bobber lỗi: " .. tostring(err)
				AutoBobberEnabled = false
				BtnAutoBobber.Text = "AUTO ROLL BOBBER: OFF"
				BtnAutoBobber.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
				break
			end
			bobberRolls = bobberRolls + 1
			LblBobberStatus.Text = string.format("Bobber: Đang roll... (%d lượt)", bobberRolls)
			task.wait(0.35)
		end
	end)
end)

applyBonusCollisions()

task.spawn(function()
	while isScriptAlive do
		task.wait(0.10)
		local fishingUI = playerGui:FindFirstChild("FishingGameUI")
		if ScriptStates.AutoFish and not (fishingUI and fishingUI.Enabled) and not isPlayingBonusGame and not checkBonusActive() then
			local char = Player.Character
			if char then
				local ok, actionVal = pcall(SealModule.getAction, char)
				if ok and actionVal and actionVal.Value == "Fishing" then
					pcall(function() events.DoShake:FireServer() end)
				end
			end
		end
	end
end)

local lastFishTime = tick()

local function onFishReceived()
	lastFishTime = tick()
end

local function listenBackpack(bp)
	if not bp then return end
	local c = bp.ChildAdded:Connect(function(child)
		if not isScriptAlive then return end
		if child:IsA("Tool") and child.Name ~= "Fishing Rod" then
			onFishReceived()
		end
	end)
	table.insert(scriptConnections, c)
end
listenBackpack(Player:FindFirstChild("Backpack"))

local charBackpackConn = Player.ChildAdded:Connect(function(child)
	if not isScriptAlive then return end
	if child:IsA("Backpack") then
		listenBackpack(child)
	end
end)
table.insert(scriptConnections, charBackpackConn)

pcall(function()
	local fishGetUI = playerGui:WaitForChild("FishGetUI", 5)
	if fishGetUI then
		local fgConn = fishGetUI:GetPropertyChangedSignal("Enabled"):Connect(function()
			if not isScriptAlive then return end
			if fishGetUI.Enabled then
				onFishReceived()
			end
		end)
		table.insert(scriptConnections, fgConn)
	end
end)

-- Auto-rejoin watchdog removed per user request (never auto-rejoin during AutoFish).

task.spawn(function()
	while isScriptAlive do
		task.wait(1)
		if ScriptStates.AutoFish and not isPlayingBonusGame and not checkBonusActive() then
			local fishingUI = playerGui:FindFirstChild("FishingGameUI")
			if not (fishingUI and fishingUI.Enabled) then
				pcall(function()
					VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
					task.wait(0.05)
					VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
				end)
			end
		end
	end
end)

task.spawn(function()
	local lastBatteryAt = 0
	while isScriptAlive do
		task.wait(0.025)
		if ScriptStates.AutoFish then
			local fishingUI = playerGui:FindFirstChild("FishingGameUI")
			local catchBar = fishingUI and fishingUI:FindFirstChild("CatchBar")
			local clickPrompt = catchBar and catchBar:FindFirstChild("ClickPrompt")
			local char = Player.Character
			if char then
				local ok, actionVal = pcall(SealModule.getAction, char)
				local currentAction = (ok and actionVal) and actionVal.Value or ""
				local bonusUI = getBonusGameUI()
				local cam = Workspace.CurrentCamera
				local vp = cam and cam.ViewportSize or Vector2.new(800, 600)
				local cx, cy = vp.X / 2, vp.Y / 2

				if isPlayingBonusGame or bonusUI then
					if isHoldingMouse then
						VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 0)
						isHoldingMouse = false
					end
					VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, true, game, 0)
					task.wait(0.02)
					VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 0)
					task.wait(0.15)
				elseif fishingUI and fishingUI.Enabled and catchBar then
					local reelFrame = catchBar:FindFirstChild("ReelGameFrame")
					local reelEvent = reelFrame and reelFrame:FindFirstChild("ReelEvent", true)
					local reelHost = reelEvent and reelEvent.Parent or reelFrame
					local reelActive = reelFrame and reelEvent
						and (reelHost:GetAttribute("FishingActive") == true
							or reelFrame:GetAttribute("FishingActive") == true
							or reelFrame.Visible == true)

					if reelActive then
						if isHoldingMouse then
							VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 0)
							isHoldingMouse = false
						end
						-- Auto Use Battery (⚡) every 0.6s when available during Reel
						local nowClock = os.clock()
						if nowClock - (lastBatteryAt or 0) >= 0.6 then
							local centerer = catchBar:FindFirstChild("CatchBarCenterer")
							local extra = centerer and centerer:FindFirstChild("ExtraFolder")
							local batFrame = extra and extra:FindFirstChild("BatteryFrame")
							local batBtn = batFrame and batFrame:FindFirstChild("UseBatteryButton")
							if batFrame and batFrame.Visible and batBtn and batBtn.Visible then
								lastBatteryAt = nowClock
								if firesignal and batBtn:IsA("GuiButton") then
									pcall(function() firesignal(batBtn.Activated) end)
								else
									pcall(function()
										VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
										task.wait(0.02)
										VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.F, false, game)
									end)
								end
							end
						end
						local isJammed = reelHost:FindFirstChild("IsJammed") or reelFrame:FindFirstChild("IsJammed", true)
						local topJamHealth = reelHost:FindFirstChild("TopJamHealth") or reelFrame:FindFirstChild("TopJamHealth", true)
						if isJammed and isJammed.Value then
							for _ = 1, 5 do
								pcall(function() reelEvent:Fire("Reversal") end)
							end
							if topJamHealth and topJamHealth:IsA("NumberValue") then
								topJamHealth.Value = 0
							end
							isJammed.Value = false
						else
							pcall(function() reelEvent:Fire("Spin", 10000) end)
						end
					elseif currentAction == "Fishing" and clickPrompt then
							local promptText = clickPrompt.Text

							if string.find(promptText, "Dive") or promptText == "..." or string.find(promptText, "%.%.%.") then
								if isHoldingMouse then
									VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 0)
									isHoldingMouse = false
								end
								VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, true, game, 0)
								task.wait(0.02)
								VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 0)
								task.wait(0.06)

							elseif string.find(promptText, "Hold") or string.find(promptText, "Press") then
								VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, true, game, 0)
								isHoldingMouse = true

							elseif string.find(promptText, "Click") then
								if isHoldingMouse then
									VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 0)
									isHoldingMouse = false
								end
							else
								if isHoldingMouse then
									VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 0)
									isHoldingMouse = false
								end
							end
						end
					else
						if isHoldingMouse then
							VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 0)
							isHoldingMouse = false
						end
					end
			end
		else
			if isHoldingMouse then
				local cam = Workspace.CurrentCamera
				local vp = cam and cam.ViewportSize or Vector2.new(800, 600)
				VirtualInputManager:SendMouseButtonEvent(vp.X / 2, vp.Y / 2, 0, false, game, 0)
				isHoldingMouse = false
			end
		end
	end
end)

-- ==========================================
-- [CANCEL ANIMATION] TỐI ƯU EVENT
-- ==========================================
task.spawn(function()
	while isScriptAlive do
		task.wait(0.1)
		if ScriptStates.AutoFish then
			pcall(function()
				events.EndFishing:Fire()
			end)
		end
	end
end)

task.spawn(function()
	while isScriptAlive do
		task.wait(3)
		if ScriptStates.AutoCheese then
			pcall(function()
				SetUseCheeseRemote:FireServer(true)
			end)
		end
	end
end)

-- ==========================================
-- [SMART AUTO FORAGE] NHẶT ĐỦ 100% FORAGE CÒN THIẾU -> TỰ DỪNG
-- ==========================================
local function getMissingForageMap()
	local missing = {}
	local count = 0
	local sawAnyForage = false
	local function addMissing(name)
		if type(name) ~= "string" or name == "" or missing[name] then return end
		missing[name] = true
		missing[name:lower()] = true
		count = count + 1
	end
	-- 1. Primary source: EncyclopediaUI (100% matches what the player sees in Forage tab)
	pcall(function()
		local encycUI = playerGui:FindFirstChild("EncyclopediaUI")
		local lg = encycUI and encycUI:FindFirstChild("ListGroup", true)
		if lg then
			for _, d in ipairs(lg:GetDescendants()) do
				if d:IsA("GuiButton") and string.sub(d.Name, 1, 5) == "Item_" then
					local name = string.sub(d.Name, 6)
					local okF, fData = pcall(FishModule.getFishData, name)
					if okF and type(fData) == "table" and fData.getType == "Forage" then
						sawAnyForage = true
						local ov = d:FindFirstChild("LockedOverlay")
						if ov and ov.Visible then
							addMissing(name)
						end
					end
				end
			end
		end
	end)
	-- 2. Fallback: save.perm tables (fishUnlocks / forageUnlocks)
	if not sawAnyForage then
		pcall(function()
			if not (save and save.perm) then return end
			for _, tblName in ipairs({"forageUnlocks", "fishUnlocks"}) do
				local tbl = save.perm[tblName]
				if type(tbl) == "table" then
					for _, item in ipairs(tbl) do
						if type(item) == "table" and type(item.name) == "string" then
							local okF, fData = pcall(FishModule.getFishData, item.name)
							if okF and type(fData) == "table" and fData.getType == "Forage" then
								sawAnyForage = true
								if item.isLocked then
									addMissing(item.name)
								end
							end
						end
					end
				end
			end
		end)
	end
	return missing, count, sawAnyForage
end

local function getObjPos(inst)
	if not inst then return nil end
	if inst:IsA("BasePart") then return inst.Position end
	if inst:IsA("Model") then
		local ok, cf = pcall(function() return inst:GetPivot() end)
		if ok and cf then return cf.Position end
	end
	local p = inst:FindFirstAncestorWhichIsA("BasePart") or inst:FindFirstAncestorWhichIsA("Model")
	if p then
		if p:IsA("BasePart") then return p.Position end
		local ok, cf = pcall(function() return p:GetPivot() end)
		if ok and cf then return cf.Position end
	end
	return nil
end

local function matchMissingForage(inst, missingMap)
	local cur = inst
	for _ = 1, 4 do
		if not cur or cur == Workspace then break end
		if missingMap[cur.Name] or missingMap[cur.Name:lower()] then
			return cur.Name
		end
		local attr = cur:GetAttribute("FishName") or cur:GetAttribute("ItemName") or cur:GetAttribute("ForageName")
		if type(attr) == "string" and (missingMap[attr] or missingMap[attr:lower()]) then
			return attr
		end
		cur = cur.Parent
	end
	return nil
end

task.spawn(function()
	while isScriptAlive do
		task.wait(1.0)
		if ScriptStates.AutoForage then
			local _, missingCount, sawAnyForage = getMissingForageMap()
			if sawAnyForage and missingCount == 0 then
				ScriptStates.AutoForage = false
				BtnAutoForage.Text = "AUTO FORAGE: ĐỦ 100%!"
				BtnAutoForage.BackgroundColor3 = Color3.fromRGB(0, 150, 200)
				if LblMainStatus then LblMainStatus.Text = "Auto Forage: Đã sưu tầm đủ 100% Forage!" end
				continue
			end

			local clicked = 0
			pcall(function()
				local roots = {
					Workspace:FindFirstChild("ForageSpawns"),
					Workspace:FindFirstChild("ForageSpawnItems")
				}
				for _, root in ipairs(roots) do
					if root and ScriptStates.AutoForage then
						for _, obj in ipairs(root:GetDescendants()) do
							if not ScriptStates.AutoForage then break end
							if obj:IsA("ClickDetector") and obj.Name == "TakeDetector" then
								obj.MaxActivationDistance = math.huge
								if fireclickdetector then
									fireclickdetector(obj)
									clicked = clicked + 1
								end
							end
						end
					end
				end
				for _, obj in ipairs(Workspace:GetChildren()) do
					if not ScriptStates.AutoForage then break end
					local cd = obj:FindFirstChild("TakeDetector", true)
					if cd and cd:IsA("ClickDetector") then
						cd.MaxActivationDistance = math.huge
						if fireclickdetector then
							fireclickdetector(cd)
							clicked = clicked + 1
						end
					end
				end
			end)
			if LblMainStatus and ScriptStates.AutoForage then
				LblMainStatus.Text = string.format("Auto Forage: Hút %d điểm | Còn thiếu %d món", clicked, missingCount)
			end
		end
	end
end)


local function RevealFishdex()
	for _, label in ipairs(playerGui:GetDescendants()) do
		if label:IsA("TextLabel") and label.Text == "?" then
			local slot = label.Parent
			if slot and slot:IsA("GuiObject") then
				local isGridItem = slot.Parent and (slot.Parent:FindFirstChildWhichIsA("UIGridLayout") or slot.Parent:FindFirstChildWhichIsA("UIListLayout"))
				if isGridItem then
					if label.Visible then
						label.TextTransparency = 1
						for _, img in ipairs(slot:GetDescendants()) do
							if (img:IsA("ImageLabel") or img:IsA("ImageButton")) and img ~= label and img.Image ~= "" then
								img.ImageColor3 = Color3.fromRGB(255, 255, 255)
							end
						end
						local stroke = slot:FindFirstChild("LockedRedBorder")
						if not stroke then
							stroke = Instance.new("UIStroke")
							stroke.Name = "LockedRedBorder"
							stroke.Color = Color3.fromRGB(255, 30, 30)
							stroke.Thickness = 2.5
							stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
							stroke.Parent = slot
						else
							stroke.Enabled = true
						end
					else
						local stroke = slot:FindFirstChild("LockedRedBorder")
						if stroke then
							stroke.Enabled = false
						end
						label.TextTransparency = 0
					end
				end
			end
		end
	end
end

task.spawn(function()
	while isScriptAlive and task.wait(0.2) do
		pcall(RevealFishdex)
	end
end)

local TargetWeaponName = "Giant Axe"
local isEquipping = false

local function EnsureWeaponEquipped()
	if isEquipping then return end
	local char = Player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local backpack = Player:FindFirstChild("Backpack")
	if not char or not hum or not backpack then return end

	for _, item in ipairs(char:GetChildren()) do
		if item:IsA("Tool") and item.Name ~= TargetWeaponName then
			item.Parent = backpack
		end
	end

	if char:FindFirstChild(TargetWeaponName) then return end

	isEquipping = true
	local preferredWeapon = backpack:FindFirstChild(TargetWeaponName)
	if preferredWeapon then
		preferredWeapon.Parent = char
	end
	task.wait(0.04)
	isEquipping = false
end

local function GetPositionFromFish(fish)
	if not fish then return nil end
	local realFish = Workspace:FindFirstChild(fish.Name)
	if realFish and realFish:IsA("Model") and realFish ~= fish then
		local p = realFish:GetPivot().Position
		if p and p.Magnitude > 30 and p.Y < 135 and p.Y > -600 then return p end
	end
	if fish:IsA("Model") then
		local p = fish:GetPivot().Position
		if p and p.Magnitude > 30 and p.Y < 135 and p.Y > -600 then return p end
	end
	for _, child in ipairs(fish:GetDescendants()) do
		if child:IsA("BasePart") then
			local p = child.Position
			if p.Magnitude > 30 and p.Y < 135 and p.Y > -600 then return p end
		end
	end
	local posVal = fish:FindFirstChild("FishPos")
	if posVal then
		local p = nil
		if posVal:IsA("Vector3Value") then p = posVal.Value
		elseif posVal:IsA("CFrameValue") then p = posVal.Value.Position
		elseif typeof(posVal.Value) == "Vector3" then p = posVal.Value end
		if p and p.Magnitude > 30 and p.Y < 135 and p.Y > -600 then return p end
	end
	return nil
end

local function IsValidFish(fish, pos, hp)
	if not fish or not pos or not hp or hp.Value <= 0 then return false end
	if pos.Y >= 135 or pos.Y <= -600 or pos.Magnitude < 30 then return false end
	return true
end

BtnScanFish.MouseButton1Click:Connect(function()
	for _, v in ipairs(Scroll1Right:GetChildren()) do
		if v:IsA("TextButton") and v.Name == "ScannedFishBtn" then
			v:Destroy()
		end
	end
	local folder = Workspace:FindFirstChild("CatchableFishInfo")
	if not folder then
		LblHuntStatus.Text = "Scan: Không thấy CatchableFishInfo"
		return
	end

	local fishList = {}
	for _, fish in ipairs(folder:GetChildren()) do
		local hp = fish:FindFirstChild("Health")
		local pos = GetPositionFromFish(fish)
		if IsValidFish(fish, pos, hp) then
			table.insert(fishList, {Object = fish, Name = fish.Name, HP = hp.Value, Pos = pos})
		end
	end
	table.sort(fishList, function(a, b) return a.HP > b.HP end)

	for _, item in ipairs(fishList) do
		local prefix, color = "⚪", Color3.fromRGB(255, 255, 255)
		if item.HP >= 1000 then
			prefix, color = "👑 BOSS", Color3.fromRGB(255, 215, 0)
		elseif item.HP >= 300 then
			prefix, color = "🔥 APEX", Color3.fromRGB(255, 80, 80)
		elseif item.HP >= 100 then
			prefix, color = "💎 RARE", Color3.fromRGB(180, 80, 255)
		end

		local fBtn = Instance.new("TextButton", Scroll1Right)
		fBtn.Name = "ScannedFishBtn"
		fBtn.Size = UDim2.new(0.95, 0, 0, 32)
		fBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
		fBtn.TextColor3 = color
		fBtn.Font = Enum.Font.GothamBold
		fBtn.TextSize = 11
		fBtn.Text = string.format("[%s] %s | HP: %d", prefix, item.Name, item.HP)

		fBtn.MouseButton1Click:Connect(function()
			if item.Object and item.Object.Parent then
				local livePos = GetPositionFromFish(item.Object)
				local char = Player.Character
				local root = char and char:FindFirstChild("HumanoidRootPart")
				if livePos and root then
					pcall(function() Player:RequestStreamAroundAsync(livePos, 2) end)
					root.CFrame = CFrame.new(livePos)
				end
			end
		end)
	end

	LblHuntStatus.Text = string.format("Scan: Tìm thấy %d con cá", #fishList)
	Scroll1.CanvasSize = UDim2.new(0, 0, 0, math.max(340, 290 + (#fishList * 40)))
end)

local function GetSurroundingFish(centerPos, radius)
	local fFolder = Workspace:FindFirstChild("CatchableFishInfo")
	if not fFolder then return {} end
	local surrounding = {}
	for _, fish in ipairs(fFolder:GetChildren()) do
		local hp = fish:FindFirstChild("Health")
		local pos = GetPositionFromFish(fish)
		if IsValidFish(fish, pos, hp) then
			if (pos - centerPos).Magnitude <= radius then
				table.insert(surrounding, fish)
			end
		end
	end
	return surrounding
end


task.spawn(function()
	local comboStep = 1
	while isScriptAlive do
		task.wait(0.08)
		if ScriptStates.MeleeFarming then
			local char = Player.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")
			if root then
				local rootPos = root.Position
				local myCF = root.CFrame
				local heavyTargets = GetSurroundingFish(rootPos, 80)
				if #heavyTargets > 0 then
					EnsureWeaponEquipped()

					local lightTargets = {}
					for _, fish in ipairs(heavyTargets) do
						local fPos = GetPositionFromFish(fish)
						if fPos and (fPos - rootPos).Magnitude <= 40 then
							table.insert(lightTargets, fish)
						end
					end

					if #lightTargets > 0 then
						local lightRemote = batFolder:FindFirstChild("LightSwing")
						if lightRemote then
							local targetPos = GetPositionFromFish(lightTargets[1]) or (rootPos + myCF.LookVector * 5)
							local hitArcLight = {
								Vector3.new(rootPos.X, rootPos.Y, rootPos.Z),
								Vector3.new((rootPos.X + targetPos.X) / 2, (rootPos.Y + targetPos.Y) / 2, (rootPos.Z + targetPos.Z) / 2),
								Vector3.new(targetPos.X, targetPos.Y, targetPos.Z)
							}
							pcall(function()
								lightRemote:FireServer(myCF, lightTargets, hitArcLight, comboStep, 220)
							end)
							comboStep = (comboStep == 1) and 2 or 1
						end
					end

					local heavyCharge = batFolder:FindFirstChild("HeavySwingCharge")
					local heavyHit = batFolder:FindFirstChild("HeavySwingHit")
					if heavyCharge and heavyHit then
						local targetPos = GetPositionFromFish(heavyTargets[1]) or (rootPos + myCF.LookVector * 5)
						local hitArcHeavy = {
							Vector3.new(rootPos.X, rootPos.Y, rootPos.Z),
							Vector3.new((rootPos.X + targetPos.X) / 2, (rootPos.Y + targetPos.Y) / 2, (rootPos.Z + targetPos.Z) / 2),
							Vector3.new(targetPos.X, targetPos.Y, targetPos.Z)
						}
						task.spawn(function()
							pcall(function() heavyCharge:FireServer() end)
							task.wait(0.01)
							pcall(function() heavyHit:FireServer(myCF, heavyTargets, hitArcHeavy, 2, 300) end)
						end)
					end
				end
			end
		end
	end
end)

local function StartMeleeFarmSequence()
	ScriptStates.AutoFish = false
	forceStopFishing()
	task.wait(0.5)

	local char = Player.Character or Player.CharacterAdded:Wait()
	local root = char:WaitForChild("HumanoidRootPart")
	local hum = char:WaitForChild("Humanoid")

	LblMainStatus.Text = "Farm Setup: Dang di ban ca..."
	pcall(function() Player:RequestStreamAroundAsync(SELL_CFRAME.Position, 2) end)
	root.CFrame = SELL_CFRAME
	task.wait(1.5)

	local sellPrompt = getSellPrompt()
	if sellPrompt and fireproximityprompt then
		fireproximityprompt(sellPrompt)
	end
	task.wait(1.5)

	LblMainStatus.Text = "Farm Setup: Sang Tropical Island..."
	local tropicalPos = CFrame.new(-220.327393, 136.350601, -260.113434)
	pcall(function() Player:RequestStreamAroundAsync(tropicalPos.Position, 2) end)
	root.CFrame = tropicalPos
	task.wait(2)

	EnsureWeaponEquipped()

	LblMainStatus.Text = "Farm Setup: Bơi ra biển (10s)..."
	local moveStart = tick()
	local moveDir = root.CFrame.LookVector
	local farmMoveConn = RunService.Heartbeat:Connect(function(dt)
		if not isScriptAlive then return end
		if hum then
			hum:Move(Vector3.new(moveDir.X, 0, moveDir.Z).Unit, false)
		end
		root.CFrame = root.CFrame + (Vector3.new(moveDir.X, 0, moveDir.Z).Unit * (16 * dt))
	end)

	while (tick() - moveStart < 10) and isScriptAlive do
		task.wait(0.1)
	end

	if farmMoveConn then
		farmMoveConn:Disconnect()
		farmMoveConn = nil
	end
	if hum then
		hum:Move(Vector3.zero, false)
	end
	task.wait(0.5)

	ScriptStates.MeleeFarming = true
	EnsureWeaponEquipped()

	local farmStartTime = tick()
	while isScriptAlive and ScriptStates.MeleeFarming do
		local elapsed = tick() - farmStartTime
		local timeLeft = math.max(0, math.ceil(90 - elapsed))
		LblMainStatus.Text = "Melee Farm: " .. timeLeft .. "s con lai..."

		if elapsed >= 90 then
			break
		end

		local folder = Workspace:FindFirstChild("CatchableFishInfo")
		local targetFish = nil
		local maxHp = 0
		local targetPos = nil

		if folder then
			for _, fish in ipairs(folder:GetChildren()) do
				local hp = fish:FindFirstChild("Health")
				local pos = GetPositionFromFish(fish)
				if IsValidFish(fish, pos, hp) then
					if hp.Value > maxHp then
						maxHp = hp.Value
						targetFish = fish
						targetPos = pos
					end
				end
			end
		end

		if targetFish and targetPos and targetFish.Parent then
			pcall(function() Player:RequestStreamAroundAsync(targetPos, 2) end)
			root.CFrame = CFrame.new(targetPos)
			EnsureWeaponEquipped()

			while isScriptAlive and ScriptStates.MeleeFarming and targetFish.Parent do
				if (tick() - farmStartTime) >= 90 then break end
				local hp = targetFish:FindFirstChild("Health")
				if not hp or hp.Value <= 0 then break end

				local livePos = GetPositionFromFish(targetFish)
				if livePos and (livePos - root.Position).Magnitude > 25 then
					root.CFrame = CFrame.new(livePos)
				end
				task.wait(0.2)
			end
			task.wait(0.2)
		else
			task.wait(0.5)
		end
	end

	ScriptStates.MeleeFarming = false
	LblMainStatus.Text = "Hoàn thành chu kỳ săn cá!"
end

local currentSequenceIndex = 1
AutoTpBtn.MouseButton1Click:Connect(function()
	if #CustomSequence == 0 then
		local smartIndexes = GetSmartFishingSequence()
		CustomSequence = smartIndexes
		updateSequenceUI()
	end
	ScriptStates.AutoTPRunning = not ScriptStates.AutoTPRunning
	currentSequenceIndex = 1
	if ScriptStates.AutoTPRunning then
		AutoTpBtn.Text = "AUTO TP (" .. #CustomSequence .. " BÃI): ON"
		AutoTpBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
	else
		AutoTpBtn.Text = "AUTO TP: OFF"
		AutoTpBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
		setAutoFishState(false)
	end
end)

task.spawn(function()
	while isScriptAlive do
		task.wait(1)
		if ScriptStates.AutoTPRunning and #CustomSequence > 0 then
			local targetLocIndex = CustomSequence[currentSequenceIndex]
			local locData = Locations[targetLocIndex]
			if locData then
				InstantTP(locData.Pos, locData.Name, locData.Bob)
				task.wait(1)
				setAutoFishState(true)
				task.wait(0.3)

				local timer = 600
				while timer > 0 and ScriptStates.AutoTPRunning and isScriptAlive do
					task.wait(1)
					timer = timer - 1
				end

				local fishingUI = playerGui:FindFirstChild("FishingGameUI")
				while ScriptStates.AutoTPRunning and isScriptAlive and ((fishingUI and fishingUI.Enabled) or isPlayingBonusGame or getBonusGameUI()) do
					task.wait(0.5)
				end

				task.wait(1.5)

				if ScriptStates.AutoTPRunning and isScriptAlive then
					setAutoFishState(false)
					task.wait(0.5)

					currentSequenceIndex = currentSequenceIndex + 1
					if currentSequenceIndex > #CustomSequence then
						ScriptStates.AutoTPRunning = false
						AutoTpBtn.Text = "AUTO TP: HOÀN TẤT"
						AutoTpBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 200)
						task.wait(1)
						StartMeleeFarmSequence()
						break
					end
				end
			end
		end
	end
end)

-- ==========================================
-- [MODE 1] AUTO FARM & REBIRTH (FULL LOOP)
-- ==========================================
local WATER_ANCHOR_CFRAME = CFrame.new(498.747375, 130.0, 89.1890793)
local AutoFarmRebirthEnabled = false
local rebirthRetryAfter = 0

local function canRebirthNow()
	if tick() < rebirthRetryAfter then return false end
	local ok, res = pcall(function()
		return RodUpgradeModule and type(RodUpgradeModule.canRebirth) == "function" and RodUpgradeModule.canRebirth(Player) == true
	end)
	return ok and res == true
end

local function countMissingInLocation(locName)
	local count = 0
	pcall(function()
		if not (save and save.perm and type(save.perm.fishUnlocks) == "table") then return end
		for _, item in ipairs(save.perm.fishUnlocks) do
			if item.isLocked then
				local fData = FishModule.getFishData(item.name)
				if fData and fData.getType == "Fishing" and (tonumber(fData.rarity) or 1) <= 6 then
					local pools = FishPoolMap[item.name]
					if pools then
						for _, pName in ipairs(pools) do
							if string.find(locName, pName, 1, true) or string.find(pName, locName, 1, true) then
								count = count + 1
								break
							end
						end
					end
				end
			end
		end
	end)
	return count
end

local function countMissingHuntFish()
	local count = 0
	pcall(function()
		local bossSet = {}
		if FishModule and type(FishModule.getBossFish) == "function" then
			local bosses = FishModule.getBossFish()
			if type(bosses) == "table" then
				for k, v in pairs(bosses) do
					if type(v) == "string" then bossSet[v] = true
					elseif type(v) == "table" and type(v.name) == "string" then bossSet[v.name] = true
					elseif type(k) == "string" then bossSet[k] = true end
				end
			end
		end
		if not (save and save.perm and type(save.perm.fishUnlocks) == "table") then return end
		for _, item in ipairs(save.perm.fishUnlocks) do
			if item.isLocked then
				local fData = FishModule.getFishData(item.name)
				local gType = type(fData) == "table" and fData.getType or ""
				if bossSet[item.name] or gType == "Hunting" or (type(fData) == "table" and fData.isBoss)
					or (gType ~= "Forage" and not FishPoolMap[item.name]) then
					count = count + 1
				end
			end
		end
	end)
	return count
end

local function enterSafeWater()
	setAutoFishState(false)
	forceStopFishing()
	task.wait(0.3)
	pcall(function() Player:RequestStreamAroundAsync(WATER_ANCHOR_CFRAME.Position, 2) end)
	local c = Player.Character
	local r = c and c:FindFirstChild("HumanoidRootPart")
	if r then
		r.CFrame = WATER_ANCHOR_CFRAME
	end
	task.wait(1.0) -- chờ vào trạng thái bơi hoàn toàn trước khi bật Melee Farm
end

local function setAutoFarmRebirthState(enable)
	AutoFarmRebirthEnabled = enable
	ScriptStates.AutoFarmRebirth = enable
	BtnAutoFarmRebirth.Text = enable and "AUTO FARM & REBIRTH: ON" or "AUTO FARM & REBIRTH: OFF"
	BtnAutoFarmRebirth.BackgroundColor3 = enable and Color3.fromRGB(50, 200, 120) or Color3.fromRGB(160, 60, 180)
	if enable then
		-- Tắt Auto TP rời để tránh đụng quyền điều khiển
		if ScriptStates.AutoTPRunning then
			ScriptStates.AutoTPRunning = false
			AutoTpBtn.Text = "AUTO TP: OFF"
			AutoTpBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
		end
		-- Tự tắt 2 tính năng cũ (Auto Mua Red Tier & Auto Rebirth 20k) để tránh xung đột
		ScriptStates.AutoBuyR7 = false
		if BtnAutoR7 then
			BtnAutoR7.Text = "AUTO MUA RED TIER (5K PS): OFF"
			BtnAutoR7.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
		end
		ScriptStates.AutoRebirth20k = false
		if BtnAutoRebirth then
			BtnAutoRebirth.Text = "AUTO REBIRTH (+20K PSCALES): OFF"
			BtnAutoRebirth.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
		end
		-- Tự bật Disable Bonus Game
		if not ScriptStates.BonusGameDisabled then
			ScriptStates.BonusGameDisabled = true
			if BtnBonus then
				BtnBonus.Text = "DISABLE BONUS GAME: ON"
				BtnBonus.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
			end
			SealModule.getHasBonusCatch = function(...) return { Value = false } end
		end
		-- Tự bật AutoSell TP (60/60) để không bao giờ bị kẹt full túi
		if not ScriptStates.AutoSellTP then
			ScriptStates.AutoSellTP = true
			if RefreshAutoSellButtonText then RefreshAutoSellButtonText() end
		end
		if LblMainStatus then LblMainStatus.Text = "Auto Farm & Rebirth: Đang khởi động..." end
	else
		setAutoFishState(false)
		ScriptStates.MeleeFarming = false
		if BtnMeleeFarm then
			BtnMeleeFarm.Text = "MELEE FARM [M]: OFF"
			BtnMeleeFarm.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
		end
		if LblMainStatus then LblMainStatus.Text = "Auto Farm & Rebirth: Đã tắt" end
	end
end

BtnAutoFarmRebirth.MouseButton1Click:Connect(function()
	setAutoFarmRebirthState(not AutoFarmRebirthEnabled)
end)

local function getRebirthLevel()
	local lv = 0
	pcall(function()
		local pm = require(ReplicatedStorage.Scripts.Players.PlayerModule)
		local v = pm and pm.getRebirthVal and pm.getRebirthVal(Player)
		if v then lv = tonumber(v.Value) or 0 end
	end)
	return lv
end

task.spawn(function()
	while isScriptAlive do
		task.wait(1)
		if not AutoFarmRebirthEnabled then continue end

		-- 1. Kiểm tra đủ điều kiện Rebirth chưa (có chống lỗi nút vàng ảo của game)
		if tick() >= rebirthRetryAfter and canRebirthNow() then
			local beforeLv = getRebirthLevel()
			setAutoFishState(false)
			ScriptStates.MeleeFarming = false
			forceStopFishing()
			if LblMainStatus then LblMainStatus.Text = "Auto Rebirth: Đang thử Rebirth..." end
			pcall(RunRebirthSequence)
			task.wait(2.5)
			local afterLv = getRebirthLevel()
			if afterLv > beforeLv then
				rebirthRetryAfter = 0
				pcall(CheckAndEquipRedTier)
				if LblMainStatus then
					LblMainStatus.Text = string.format("Auto Rebirth: Thành công (Lv %d -> %d)!", beforeLv, afterLv)
				end
				task.wait(1.5)
				continue
			else
				-- Server từ chối (lỗi nút vàng ảo của game do còn thiếu cá) -> tạm nghỉ 90s, tiếp tục farm!
				rebirthRetryAfter = tick() + 90
				if LblMainStatus then
					LblMainStatus.Text = "Rebirth bị từ chối (nút vàng ảo) -> Farm thêm 90s!"
				end
			end
		end

		-- 2. Chỉ mua/trang bị Red Tier nếu còn món chưa mở khóa (tránh đổi cần liên tục gây lỗi moveBob)
		local needsRedTier = false
		for _, rt in ipairs(RedTierItems) do
			if not isUnlocked(rt.Name) then needsRedTier = true; break end
		end
		if needsRedTier then
			setAutoFishState(false)
			forceStopFishing()
			task.wait(0.3)
			pcall(CheckAndEquipRedTier)
			task.wait(0.4)
		end

		-- 3. Lộ trình câu cá thông minh tại các bãi còn thiếu cá
		local smartIndexes = GetSmartFishingSequence()
		local fishedAnySpot = false
		for _, locIdx in ipairs(smartIndexes) do
			if not (isScriptAlive and AutoFarmRebirthEnabled) then break end
			if canRebirthNow() then break end

			local locData = Locations[locIdx]
			if locData and countMissingInLocation(locData.Name) > 0 then
				fishedAnySpot = true
				ScriptStates.MeleeFarming = false
				setAutoFishState(false)
				forceStopFishing()
				task.wait(0.35)
				if LblMainStatus then
					LblMainStatus.Text = string.format("Rebirth Loop: Câu tại %s (%d cá thiếu)", locData.Name, countMissingInLocation(locData.Name))
				end
				InstantTP(locData.Pos, locData.Name, locData.Bob)
				task.wait(0.8)
				lastFishTime = tick()
				setAutoFishState(true)

				local spotStart = tick()
				while isScriptAlive and AutoFarmRebirthEnabled and (tick() - spotStart < 480) do
					task.wait(3)
					if canRebirthNow() then break end
					if countMissingInLocation(locData.Name) == 0 then
						if LblMainStatus then LblMainStatus.Text = "Rebirth Loop: Xong cá tại " .. locData.Name .. " -> Đổi bãi!" end
						break
					end
					-- Tự gỡ kẹt nếu 25s không có cá cắn câu (tránh lỗi moveBob / kẹt phao)
					if not isSelling and not isPlayingBonusGame and not checkBonusActive() and (tick() - lastFishTime >= 25) then
						setAutoFishState(false)
						forceStopFishing()
						task.wait(0.6)
						lastFishTime = tick()
						setAutoFishState(true)
					end
				end

				local fUI = playerGui:FindFirstChild("FishingGameUI")
				while isScriptAlive and AutoFarmRebirthEnabled and ((fUI and fUI.Enabled) or isPlayingBonusGame or getBonusGameUI()) do
					task.wait(0.4)
				end
				setAutoFishState(false)
				forceStopFishing()
				task.wait(0.5)
			end
		end

		if not (isScriptAlive and AutoFarmRebirthEnabled) then continue end
		if canRebirthNow() then continue end

		-- 4. Nếu vẫn chưa đủ Rebirth và còn cá Hunt -> xuống nước an toàn rồi chạy StartMeleeFarmSequence (TP săn cá dưới nước)
		if countMissingHuntFish() > 0 or not fishedAnySpot then
			if LblMainStatus then LblMainStatus.Text = "Rebirth Loop: Xuống nước an toàn -> Hunt cá dưới biển..." end
			enterSafeWater()
			if not (isScriptAlive and AutoFarmRebirthEnabled) then continue end

			if BtnMeleeFarm then
				BtnMeleeFarm.Text = "MELEE FARM [M]: ON"
				BtnMeleeFarm.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
			end
			task.spawn(function()
				pcall(StartMeleeFarmSequence)
			end)

			local huntStart = tick()
			while isScriptAlive and AutoFarmRebirthEnabled and (tick() - huntStart < 180) do
				task.wait(3)
				if canRebirthNow() then break end
				if countMissingHuntFish() == 0 and fishedAnySpot then break end
			end

			ScriptStates.MeleeFarming = false
			if BtnMeleeFarm then
				BtnMeleeFarm.Text = "MELEE FARM [M]: OFF"
				BtnMeleeFarm.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
			end
			task.wait(0.8)
		end
	end
end)

local function UnloadScript()
	isScriptAlive = false

	for key in pairs(ScriptStates) do
		ScriptStates[key] = false
	end

	for _, conn in ipairs(scriptConnections) do
		pcall(function() conn:Disconnect() end)
	end
	table.clear(scriptConnections)

	if isHoldingMouse then
		VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
		isHoldingMouse = false
	end

	SealModule.getHasBonusCatch = originalGetBonusCatch
	RodUpgradeModule.getAutoClickers = originalGetAutoClickers
	if originalGetReelMulti then
		RodUpgradeModule.getReelMulti = originalGetReelMulti
	end

	if ScriptStates.LiteGraphics then
		toggleGraphics()
	end

	if gui then
		gui:Destroy()
	end
end

CloseBtn.MouseButton1Click:Connect(UnloadScript)

LblMainStatus.Text = "Sẵn sàng! Chọn tính năng để chạy."

-- ==================== SĂN CÁ (GIANT AXE) + AUTO CLAIM + AUTO ROLL ====================
local AutoRollEnabled = false
local ClaimedFishSet = setmetatable({}, {__mode = "k"})
local _releaseRemote = releaseRemote or ReplicatedStorage:FindFirstChild("ReleaseOwnership", true)
local _claimRemote = claimRemote or ReplicatedStorage:FindFirstChild("ClaimFish", true)

local function setMeleeFarmState(enable)
	ScriptStates.MeleeFarming = enable
	BtnMeleeFarm.Text = enable and "MELEE FARM [M]: ON" or "MELEE FARM [M]: OFF"
	BtnMeleeFarm.BackgroundColor3 = enable and Color3.fromRGB(50, 200, 50) or Color3.fromRGB(200, 50, 50)
	if enable then
		LblHuntStatus.Text = "Melee Farm: ON (Giant Axe)"
		if LblMainStatus then LblMainStatus.Text = "Melee Farm [M]: ON" end
		pcall(EnsureWeaponEquipped)
	else
		LblHuntStatus.Text = "Melee Farm: OFF"
		if LblMainStatus then LblMainStatus.Text = "Melee Farm [M]: OFF" end
	end
end

BtnMeleeFarm.MouseButton1Click:Connect(function()
	setMeleeFarmState(not ScriptStates.MeleeFarming)
end)

BtnAutoClaim.MouseButton1Click:Connect(function()
	ScriptStates.AutoClaim = not ScriptStates.AutoClaim
	BtnAutoClaim.Text = ScriptStates.AutoClaim and "AUTO CLAIM CÁ: ON" or "AUTO CLAIM CÁ: OFF"
	BtnAutoClaim.BackgroundColor3 = ScriptStates.AutoClaim and Color3.fromRGB(50, 200, 50) or Color3.fromRGB(200, 50, 50)
end)

task.spawn(function()
	while isScriptAlive do
		task.wait(0.15)
		if ScriptStates.AutoClaim then
			local fFolder = Workspace:FindFirstChild("CatchableFishInfo")
			if fFolder then
				for _, fish in ipairs(fFolder:GetChildren()) do
					local hp = fish:FindFirstChild("Health")
					if hp and hp.Value <= 0 and not ClaimedFishSet[fish] then
						ClaimedFishSet[fish] = true
						task.spawn(function()
							if _releaseRemote then pcall(function() _releaseRemote:FireServer(fish) end) end
							task.wait(0.08)
							if _claimRemote then pcall(function() _claimRemote:FireServer(fish) end) end
							task.wait(0.15)
							local realFish = Workspace:FindFirstChild(fish.Name)
							if realFish and realFish:IsA("Model") and realFish ~= fish then
								pcall(function() realFish:Destroy() end)
							end
							pcall(function() fish:Destroy() end)
						end)
					end
				end
			end
		end
	end
end)

-- ==================== HOTKEYS (M, P, B, R, F1) ====================
local isTeleportingLake = false
local function teleportToLake()
	if isTeleportingLake then return end
	isTeleportingLake = true
	pcall(function()
		local lakeLoc = nil
		for _, loc in ipairs(Locations) do
			if loc.Name == "Lake" then
				lakeLoc = loc
				break
			end
		end
		if lakeLoc then
			if LblMainStatus then LblMainStatus.Text = "Đang TP về Lake [B]..." end
			InstantTP(lakeLoc.Pos, lakeLoc.Name, lakeLoc.Bob)
			if LblMainStatus then LblMainStatus.Text = "TP: Lake [B]" end
		end
	end)
	isTeleportingLake = false
end

local hotkeysConn = UserInputService.InputBegan:Connect(function(input, gpe)
	if gpe or not isScriptAlive then return end
	if UserInputService:GetFocusedTextBox() then return end

	if input.KeyCode == Enum.KeyCode.F1 then
		TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, Player)
	elseif input.KeyCode == Enum.KeyCode.M then
		setMeleeFarmState(not ScriptStates.MeleeFarming)
	elseif input.KeyCode == Enum.KeyCode.P then
		setAutoFishState(not ScriptStates.AutoFish)
		if LblMainStatus then
			LblMainStatus.Text = ScriptStates.AutoFish and "Auto Fish [P]: ON" or "Auto Fish [P]: OFF"
		end
	elseif input.KeyCode == Enum.KeyCode.B then
		task.spawn(teleportToLake)
	elseif input.KeyCode == Enum.KeyCode.R then
		task.spawn(function()
			executeSellLogic(true)
		end)
	end
end)
table.insert(scriptConnections, hotkeysConn)

BtnAutoRoll.MouseButton1Click:Connect(function()
	AutoRollEnabled = not AutoRollEnabled
	BtnAutoRoll.Text = AutoRollEnabled and "AUTO ROLL GIANT AXE: ON" or "AUTO ROLL GIANT AXE: OFF"
	BtnAutoRoll.BackgroundColor3 = AutoRollEnabled and Color3.fromRGB(50, 200, 50) or Color3.fromRGB(200, 50, 50)
	if not AutoRollEnabled then
		LblHuntStatus.Text = "Auto Roll: OFF"
		return
	end
	task.spawn(function()
		local okMod, PlayerModule = pcall(function() return require(ReplicatedStorage.Scripts.Players.PlayerModule) end)
		local huntingEvents = ReplicatedStorage:FindFirstChild("Scripts") and ReplicatedStorage.Scripts:FindFirstChild("Hunting") and ReplicatedStorage.Scripts.Hunting:FindFirstChild("Events")
		local RollWeapon = huntingEvents and huntingEvents:FindFirstChild("RollWeapon")
		local RefundWeapon = huntingEvents and huntingEvents:FindFirstChild("RefundWeapon")
		if not okMod or not PlayerModule or not RollWeapon or not RefundWeapon then
			LblHuntStatus.Text = "Roll/Refund remote unavailable"
			AutoRollEnabled = false
			BtnAutoRoll.Text = "AUTO ROLL GIANT AXE: OFF"
			BtnAutoRoll.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
			return
		end
		local okSave, save = pcall(function() return require(PlayerModule.getSave(Player)) end)
		if not okSave or type(save) ~= "table" then
			LblHuntStatus.Text = "Save data unavailable"
			AutoRollEnabled = false
			BtnAutoRoll.Text = "AUTO ROLL GIANT AXE: OFF"
			BtnAutoRoll.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
			return
		end
		local function getWeapons()
			local h = save.Hunting or (save.Data and save.Data.Hunting)
			return (h and h.Weapons) or {}
		end
		while isScriptAlive and AutoRollEnabled do
			local beforeKeys = {}
			for id, _ in pairs(getWeapons()) do beforeKeys[id] = true end
			LblHuntStatus.Text = "Đang roll vũ khí..."
			pcall(function() RollWeapon:FireServer() end)
			local newId, newData = nil, nil
			local t0 = os.clock()
			while (os.clock() - t0 < 3.5) and isScriptAlive and AutoRollEnabled do
				task.wait(0.05)
				for id, data in pairs(getWeapons()) do
					if not beforeKeys[id] and type(data) == "table" and data.name then
						newId, newData = id, data
						break
					end
				end
				if newId then break end
			end
			if newId and newData then
				if newData.name == "Giant Axe" then
					LblHuntStatus.Text = "GIỮ: Giant Axe!"
					task.wait(0.8)
				else
					LblHuntStatus.Text = "BÁN: " .. tostring(newData.name)
					task.wait(0.35)
					pcall(function() RefundWeapon:FireServer(newId) end)
					task.wait(0.4)
				end
			else
				LblHuntStatus.Text = "Hết Shrimp hoặc timeout roll"
				AutoRollEnabled = false
				BtnAutoRoll.Text = "AUTO ROLL GIANT AXE: OFF"
				BtnAutoRoll.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
				break
			end
		end
	end)
end)

-- ==========================================
-- [ENCYCLOPEDIA UI] HIGHLIGHT CÁ CHƯA CÂU + HIỆN FISHING SPOTS
-- ==========================================
task.spawn(function()
	local encycUI = playerGui:WaitForChild("EncyclopediaUI", 15)
	if not encycUI then return end
	local menuFrame = encycUI:WaitForChild("FishMenuFrame", 10)
	local listFrame = menuFrame and menuFrame:WaitForChild("FishListFrame", 10)
	local listGroup = listFrame and listFrame:WaitForChild("ListGroup", 10)
	local detailsFrame = menuFrame and menuFrame:WaitForChild("FishDetailsFrame", 10)
	local moreDetails = detailsFrame and detailsFrame:WaitForChild("FishMoreDetailsFrame", 10)
	if not (listGroup and moreDetails) then return end

	local fishTitle = moreDetails:FindFirstChild("FishTitle")
	local fishDesc = moreDetails:FindFirstChild("FishDesc")
	local myFishFrame = moreDetails:FindFirstChild("MyFishFrame")

	-- Build 100% live lookup from FishingHoles.lootTable + lootTableNightModifier + FishModule.getBossFish()
	local dynamicSpots = {}
	local bossFishSet = {}
	local function addSpot(fName, spotName)
		if type(fName) ~= "string" or fName == "" then return end
		dynamicSpots[fName] = dynamicSpots[fName] or {}
		if not table.find(dynamicSpots[fName], spotName) then
			table.insert(dynamicSpots[fName], spotName)
		end
	end

	pcall(function()
		local holesMod = ReplicatedStorage.Scripts.Fishing.FishingMaster:FindFirstChild("FishingHoles")
		local holes = holesMod and require(holesMod)
		if type(holes) == "table" then
			if type(holes.lootTable) == "table" then
				for holeName, arr in pairs(holes.lootTable) do
					if type(arr) == "table" then
						for i = 1, #arr, 2 do
							if type(arr[i]) == "string" then
								addSpot(arr[i], tostring(holeName))
							end
						end
					end
				end
			end
			if type(holes.lootTableNightModifier) == "table" then
				for holeName, arr in pairs(holes.lootTableNightModifier) do
					if type(arr) == "table" then
						for i = 1, #arr, 2 do
							local fName = arr[i]
							if type(fName) == "string" then
								local existing = dynamicSpots[fName]
								if not (existing and table.find(existing, tostring(holeName))) then
									addSpot(fName, tostring(holeName) .. " (Night)")
								end
							end
						end
					end
				end
			end
		end
	end)

	pcall(function()
		if FishModule and type(FishModule.getBossFish) == "function" then
			local bosses = FishModule.getBossFish()
			if type(bosses) == "table" then
				for k, v in pairs(bosses) do
					if type(v) == "string" then
						bossFishSet[v] = true
					elseif type(k) == "string" then
						bossFishSet[k] = true
					elseif type(v) == "table" and type(v.name) == "string" then
						bossFishSet[v.name] = true
					end
				end
			end
		end
	end)

	local function getFishInfo(fishName)
		local fData
		pcall(function()
			if FishModule and type(FishModule.getFishData) == "function" then
				fData = FishModule.getFishData(fishName)
			end
		end)
		local rarity = nil
		pcall(function()
			if FishModule and type(FishModule.getRarity) == "function" then
				rarity = FishModule.getRarity(fishName)
			end
		end)
		if not rarity and type(fData) == "table" then rarity = fData.rarity end
		return fData, rarity
	end

	local function getSpotsText(fishName)
		local fData, rarity = getFishInfo(fishName)
		local getType = (type(fData) == "table" and fData.getType) or ""
		local spots = {}
		local function push(s)
			if s and s ~= "" and not table.find(spots, s) then
				table.insert(spots, s)
			end
		end
		if dynamicSpots[fishName] then
			for _, s in ipairs(dynamicSpots[fishName]) do push(s) end
		end
		if FishLocations and FishLocations[fishName] then
			for _, s in ipairs(FishLocations[fishName]) do push(s) end
		end
		if bossFishSet[fishName] or getType == "Hunting" or (type(fData) == "table" and fData.isBoss) then
			push("Hunting")
		end
		if #spots == 0 then
			if getType ~= "" and getType ~= "Fishing" then
				push(getType)
			else
				push("Hunting / Event")
			end
		end
		table.sort(spots)
		local header = fishName .. (rarity and (" [R" .. tostring(rarity) .. "]") or "")
		return header .. "\nSpots: " .. table.concat(spots, ", ")
	end

	local selectedFishName = nil
	local function applySelectedSpots()
		if not selectedFishName or not fishDesc then return end
		fishDesc.TextWrapped = true
		fishDesc.Text = getSpotsText(selectedFishName)
		if fishTitle and fishTitle.Text == "???" then
			fishTitle.Text = "??? (" .. selectedFishName .. ")"
		end
		-- Reveal 3D fish preview inside MyFishFrame by hiding its LockedOverlay
		if myFishFrame then
			local detailOverlay = myFishFrame:FindFirstChild("LockedOverlay")
			if detailOverlay then
				detailOverlay.Visible = false
			end
		end
	end

	local hookedItems = {}
	local function styleItemButton(btn)
		if not btn or hookedItems[btn] then return end
		if not (btn:IsA("GuiButton") and string.sub(btn.Name, 1, 5) == "Item_") then return end
		hookedItems[btn] = true
		local fishName = string.sub(btn.Name, 6)
		local fData = getFishInfo(fishName)
		local isFishingItem = (not fData) or (fData.getType ~= "Forage")

		local function refreshHighlight()
			local overlay = btn:FindFirstChild("LockedOverlay")
			local isLocked = overlay and overlay.Visible == true
			local stroke = btn:FindFirstChild("MetaMissingStroke")
			if isLocked and isFishingItem then
				if not stroke then
					stroke = Instance.new("UIStroke")
					stroke.Name = "MetaMissingStroke"
					stroke.Thickness = 3.5
					stroke.Color = Color3.fromRGB(255, 195, 25)
					stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					stroke.Parent = btn
				end
				stroke.Enabled = true
				if overlay:IsA("GuiObject") then
					overlay.BackgroundColor3 = Color3.fromRGB(255, 190, 40)
				end
			else
				if stroke then stroke.Enabled = false end
			end
		end

		refreshHighlight()
		local overlay = btn:FindFirstChild("LockedOverlay")
		if overlay then
			table.insert(scriptConnections, overlay:GetPropertyChangedSignal("Visible"):Connect(function()
				if isScriptAlive then refreshHighlight() end
			end))
		end

		local function onSelect()
			if not isScriptAlive then return end
			selectedFishName = fishName
			task.defer(applySelectedSpots)
			task.delay(0.05, applySelectedSpots)
		end
		table.insert(scriptConnections, btn.MouseButton1Click:Connect(onSelect))
		table.insert(scriptConnections, btn.Activated:Connect(onSelect))
	end

	for _, d in ipairs(listGroup:GetDescendants()) do
		styleItemButton(d)
	end
	table.insert(scriptConnections, listGroup.DescendantAdded:Connect(function(d)
		if isScriptAlive then
			task.defer(function() styleItemButton(d) end)
		end
	end))
	table.insert(scriptConnections, encycUI:GetPropertyChangedSignal("Enabled"):Connect(function()
		if isScriptAlive and encycUI.Enabled then
			for _, d in ipairs(listGroup:GetDescendants()) do
				styleItemButton(d)
			end
		end
	end))
end)

