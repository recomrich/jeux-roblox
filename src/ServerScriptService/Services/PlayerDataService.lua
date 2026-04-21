local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")

local GameBalance = require(game:GetService("ReplicatedStorage"):WaitForChild("Config"):WaitForChild("GameBalance"))
local ProgressionConfig = require(game:GetService("ReplicatedStorage"):WaitForChild("Config"):WaitForChild("ProgressionConfig"))

local PlayerDataService = {}
local profiles = {}
local store = DataStoreService:GetDataStore("TycoonMergeArena_Profile_v1")

local function cloneTable(t)
	local out = {}
	for k, v in pairs(t) do
		if type(v) == "table" then
			out[k] = cloneTable(v)
		else
			out[k] = v
		end
	end
	return out
end

local function createDefaultProfile()
	local quests = {}
	for _, q in ipairs(ProgressionConfig.QuestTemplates) do
		quests[q.id] = {
			progress = 0,
			completed = false,
			claimed = false,
		}
	end

	return {
		gold = ProgressionConfig.StartingGold,
		inventory = {},
		highestWave = 1,
		quests = quests,
		stats = {
			totalSummons = 0,
			totalMerges = 0,
			totalRuns = 0,
		},
		meta = {
			version = 1,
			lastSeen = os.time(),
		},
	}
end

function PlayerDataService:GetProfile(player)
	return profiles[player]
end

function PlayerDataService:Load(player)
	local key = "player_" .. player.UserId
	local profile

	local ok, loaded = pcall(function()
		return store:GetAsync(key)
	end)

	if ok and type(loaded) == "table" then
		profile = loaded
	else
		profile = createDefaultProfile()
	end

	profile.quests = profile.quests or createDefaultProfile().quests
	profile.stats = profile.stats or createDefaultProfile().stats
	profile.meta = profile.meta or { version = 1, lastSeen = os.time() }
	profile.inventory = profile.inventory or {}
	profile.gold = math.max(0, math.floor(profile.gold or ProgressionConfig.StartingGold))
	profile.highestWave = math.max(1, math.floor(profile.highestWave or 1))
	profile.meta.lastSeen = os.time()

	for _, unit in ipairs(profile.inventory) do
		unit.tier = math.clamp(math.floor(unit.tier or 1), 1, GameBalance.MaxTier)
	end

	profiles[player] = profile
	return profile
end

function PlayerDataService:Save(player)
	local profile = profiles[player]
	if not profile then
		return false
	end

	profile.meta.lastSeen = os.time()
	local payload = cloneTable(profile)
	local key = "player_" .. player.UserId

	local ok = pcall(function()
		store:SetAsync(key, payload)
	end)
	return ok
end

function PlayerDataService:Unload(player)
	self:Save(player)
	profiles[player] = nil
end

function PlayerDataService:StartAutosave(seconds)
	task.spawn(function()
		while true do
			task.wait(seconds or 45)
			for _, player in ipairs(Players:GetPlayers()) do
				self:Save(player)
			end
		end
	end)
end

return PlayerDataService
