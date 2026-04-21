local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local remotes = ReplicatedStorage:WaitForChild("Remotes")

local summonRemote = remotes:WaitForChild("SummonUnit")
local mergeRemote = remotes:WaitForChild("MergeUnits")
local stateRemote = remotes:WaitForChild("GetState")
local runRemote = remotes:WaitForChild("StartRun")
local questRemote = remotes:WaitForChild("ClaimQuest")
local stateUpdatedEvent = remotes:WaitForChild("StateUpdated")

local gui = Instance.new("ScreenGui")
gui.Name = "TycoonMergeArenaUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local panel = Instance.new("Frame")
panel.Size = UDim2.new(0, 320, 0, 290)
panel.Position = UDim2.new(0, 20, 0, 20)
panel.BackgroundColor3 = Color3.fromRGB(24, 24, 32)
panel.BorderSizePixel = 0
panel.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -16, 0, 32)
title.Position = UDim2.new(0, 8, 0, 8)
title.BackgroundTransparency = 1
title.Text = "Tycoon Merge Arena"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.Parent = panel

local goldLabel = Instance.new("TextLabel")
goldLabel.Size = UDim2.new(1, -16, 0, 22)
goldLabel.Position = UDim2.new(0, 8, 0, 44)
goldLabel.BackgroundTransparency = 1
goldLabel.Text = "Gold: 0"
goldLabel.TextColor3 = Color3.fromRGB(255, 208, 94)
goldLabel.TextXAlignment = Enum.TextXAlignment.Left
goldLabel.Font = Enum.Font.Gotham
goldLabel.TextSize = 15
goldLabel.Parent = panel

local invLabel = Instance.new("TextLabel")
invLabel.Size = UDim2.new(1, -16, 0, 22)
invLabel.Position = UDim2.new(0, 8, 0, 66)
invLabel.BackgroundTransparency = 1
invLabel.Text = "Inventory: 0"
invLabel.TextColor3 = Color3.fromRGB(186, 227, 255)
invLabel.TextXAlignment = Enum.TextXAlignment.Left
invLabel.Font = Enum.Font.Gotham
invLabel.TextSize = 15
invLabel.Parent = panel

local waveLabel = Instance.new("TextLabel")
waveLabel.Size = UDim2.new(1, -16, 0, 22)
waveLabel.Position = UDim2.new(0, 8, 0, 88)
waveLabel.BackgroundTransparency = 1
waveLabel.Text = "Highest wave: 1"
waveLabel.TextColor3 = Color3.fromRGB(164, 255, 172)
waveLabel.TextXAlignment = Enum.TextXAlignment.Left
waveLabel.Font = Enum.Font.Gotham
waveLabel.TextSize = 15
waveLabel.Parent = panel

local logLabel = Instance.new("TextLabel")
logLabel.Size = UDim2.new(1, -16, 0, 44)
logLabel.Position = UDim2.new(0, 8, 1, -52)
logLabel.BackgroundTransparency = 1
logLabel.TextWrapped = true
logLabel.Text = "Prêt."
logLabel.TextColor3 = Color3.fromRGB(228, 228, 228)
logLabel.TextXAlignment = Enum.TextXAlignment.Left
logLabel.TextYAlignment = Enum.TextYAlignment.Top
logLabel.Font = Enum.Font.Gotham
logLabel.TextSize = 13
logLabel.Parent = panel

local function makeButton(text, y)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, -16, 0, 34)
	b.Position = UDim2.new(0, 8, 0, y)
	b.BackgroundColor3 = Color3.fromRGB(49, 61, 96)
	b.TextColor3 = Color3.fromRGB(255, 255, 255)
	b.Font = Enum.Font.GothamSemibold
	b.TextSize = 14
	b.Text = text
	b.Parent = panel
	return b
end

local summonButton = makeButton("Summon Unit", 120)
local mergeButton = makeButton("Merge Slot 1 + 2", 160)
local runButton = makeButton("Start Run", 200)
local questButton = makeButton("Claim Quest: summon_10", 240)

local function renderState(state)
	if not state then
		return
	end

	local inventory = state.inventory or {}
	goldLabel.Text = string.format("Gold: %d", state.gold or 0)
	invLabel.Text = string.format("Inventory: %d", #inventory)
	waveLabel.Text = string.format("Highest wave: %d", state.highestWave or 1)
end

local function safeInvoke(remote, ...)
	local ok, result = pcall(function()
		return remote:InvokeServer(...)
	end)
	if not ok then
		logLabel.Text = "Erreur remote: " .. tostring(result)
		return nil
	end
	return result
end

summonButton.MouseButton1Click:Connect(function()
	local result = safeInvoke(summonRemote)
	if not result then
		return
	end
	if result.success then
		logLabel.Text = "Unité invoquée ✅"
	else
		logLabel.Text = "Summon refusé: " .. tostring(result.reason)
	end
	local state = safeInvoke(stateRemote)
	renderState(state)
end)

mergeButton.MouseButton1Click:Connect(function()
	local result = safeInvoke(mergeRemote, 1, 2)
	if not result then
		return
	end
	if result.success then
		logLabel.Text = "Fusion réussie ✅"
	else
		logLabel.Text = "Fusion refusée: " .. tostring(result.payload)
	end
	local state = safeInvoke(stateRemote)
	renderState(state)
end)

runButton.MouseButton1Click:Connect(function()
	local result = safeInvoke(runRemote)
	if not result then
		return
	end
	if result.success then
		logLabel.Text = string.format("Run: vague %d, +%d gold", result.waveReached or 0, result.rewardGold or 0)
	else
		logLabel.Text = "Run erreur: " .. tostring(result.reason)
	end
	local state = safeInvoke(stateRemote)
	renderState(state)
end)

questButton.MouseButton1Click:Connect(function()
	local result = safeInvoke(questRemote, "summon_10")
	if not result then
		return
	end
	if result.success then
		logLabel.Text = string.format("Quête claimée: +%s gold", tostring(result.payload))
	else
		logLabel.Text = "Claim refusé: " .. tostring(result.payload)
	end
	local state = safeInvoke(stateRemote)
	renderState(state)
end)

stateUpdatedEvent.OnClientEvent:Connect(function(state)
	renderState(state)
end)

renderState(safeInvoke(stateRemote))
