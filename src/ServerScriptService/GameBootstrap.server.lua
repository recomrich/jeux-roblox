local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local GameBalance = require(ReplicatedStorage:WaitForChild("Config"):WaitForChild("GameBalance"))
local ProgressionConfig = require(ReplicatedStorage:WaitForChild("Config"):WaitForChild("ProgressionConfig"))
local ShopConfig = require(ReplicatedStorage:WaitForChild("Config"):WaitForChild("ShopConfig"))

local PlayerDataService = require(script.Parent.Services.PlayerDataService)
local EconomyService = require(script.Parent.Services.EconomyService)
local MergeService = require(script.Parent.Services.MergeService)
local QuestService = require(script.Parent.Services.QuestService)
local RunServiceGame = require(script.Parent.Services.RunService)

EconomyService:Init(PlayerDataService)
MergeService:Init(PlayerDataService)
QuestService:Init(PlayerDataService, EconomyService)
RunServiceGame:Init(PlayerDataService, EconomyService, MergeService, QuestService)

local remotesFolder = ReplicatedStorage:FindFirstChild("Remotes")
if not remotesFolder then
	remotesFolder = Instance.new("Folder")
	remotesFolder.Name = "Remotes"
	remotesFolder.Parent = ReplicatedStorage
end

local function getOrCreateRemoteFunction(name)
	local remote = remotesFolder:FindFirstChild(name)
	if not remote then
		remote = Instance.new("RemoteFunction")
		remote.Name = name
		remote.Parent = remotesFolder
	end
	return remote
end

local function getOrCreateRemoteEvent(name)
	local remote = remotesFolder:FindFirstChild(name)
	if not remote then
		remote = Instance.new("RemoteEvent")
		remote.Name = name
		remote.Parent = remotesFolder
	end
	return remote
end

local summonRemote = getOrCreateRemoteFunction("SummonUnit")
local mergeRemote = getOrCreateRemoteFunction("MergeUnits")
local stateRemote = getOrCreateRemoteFunction("GetState")
local runRemote = getOrCreateRemoteFunction("StartRun")
local claimQuestRemote = getOrCreateRemoteFunction("ClaimQuest")
local shopRemote = getOrCreateRemoteFunction("GetShop")
local stateUpdateRemote = getOrCreateRemoteEvent("StateUpdated")

local function pushState(player)
	local profile = PlayerDataService:GetProfile(player)
	if not profile then
		return
	end
	stateUpdateRemote:FireClient(player, {
		gold = profile.gold,
		inventory = profile.inventory,
		highestWave = profile.highestWave,
		quests = profile.quests,
		stats = profile.stats,
	})
end

Players.PlayerAdded:Connect(function(player)
	PlayerDataService:Load(player)
	pushState(player)
end)

Players.PlayerRemoving:Connect(function(player)
	PlayerDataService:Unload(player)
end)

summonRemote.OnServerInvoke = function(player)
	local cost = GameBalance.GetSummonCostForTier(1)
	local ok = EconomyService:TrySpendGold(player, cost)
	if not ok then
		return {
			success = false,
			reason = "not_enough_gold",
			gold = EconomyService:GetGold(player),
		}
	end

	local unit = MergeService:SummonUnit(player)
	QuestService:Track(player, "summon", 1)
	pushState(player)
	return {
		success = true,
		unit = unit,
		gold = EconomyService:GetGold(player),
	}
end

mergeRemote.OnServerInvoke = function(player, firstIndex, secondIndex)
	local success, payload = MergeService:TryMerge(player, firstIndex, secondIndex)
	if success then
		QuestService:Track(player, "merge", 1)
	end
	pushState(player)
	return {
		success = success,
		payload = payload,
		gold = EconomyService:GetGold(player),
	}
end

runRemote.OnServerInvoke = function(player)
	local result = RunServiceGame:StartRun(player)
	pushState(player)
	return result
end

claimQuestRemote.OnServerInvoke = function(player, questId)
	local success, payload = QuestService:Claim(player, questId)
	pushState(player)
	return {
		success = success,
		payload = payload,
	}
end

shopRemote.OnServerInvoke = function()
	return ShopConfig
end

stateRemote.OnServerInvoke = function(player)
	local profile = PlayerDataService:GetProfile(player)
	if not profile then
		return {
			gold = ProgressionConfig.StartingGold,
			inventory = {},
			highestWave = 1,
			quests = {},
			stats = {},
		}
	end
	return {
		gold = profile.gold,
		inventory = profile.inventory,
		highestWave = profile.highestWave,
		quests = profile.quests,
		stats = profile.stats,
	}
end

PlayerDataService:StartAutosave(45)

if RunService:IsStudio() then
	print("[GameBootstrap] Tycoon Merge Arena backend loaded.")
end
