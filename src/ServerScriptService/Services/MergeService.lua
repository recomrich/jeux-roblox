local GameBalance = require(game:GetService("ReplicatedStorage"):WaitForChild("Config"):WaitForChild("GameBalance"))

local MergeService = {}

function MergeService:Init(dataService)
	self.dataService = dataService
end

local function getInventory(self, player)
	local profile = self.dataService:GetProfile(player)
	if not profile then
		return {}
	end
	profile.inventory = profile.inventory or {}
	return profile.inventory
end

function MergeService:SummonUnit(player)
	local inv = getInventory(self, player)
	local unit = { tier = 1 }
	table.insert(inv, unit)

	local profile = self.dataService:GetProfile(player)
	if profile then
		profile.stats.totalSummons += 1
	end

	return unit
end

function MergeService:TryMerge(player, firstIndex, secondIndex)
	local inv = getInventory(self, player)
	local a = inv[firstIndex]
	local b = inv[secondIndex]

	if not a or not b then
		return false, "missing_unit"
	end

	if firstIndex == secondIndex then
		return false, "same_index"
	end

	if a.tier ~= b.tier then
		return false, "tier_mismatch"
	end

	if a.tier >= GameBalance.MaxTier then
		return false, "max_tier"
	end

	local newTier = a.tier + 1
	local hi = math.max(firstIndex, secondIndex)
	local lo = math.min(firstIndex, secondIndex)
	table.remove(inv, hi)
	table.remove(inv, lo)
	table.insert(inv, { tier = newTier })

	local profile = self.dataService:GetProfile(player)
	if profile then
		profile.stats.totalMerges += 1
	end

	return true, { tier = newTier }
end

function MergeService:GetInventory(player)
	return getInventory(self, player)
end

function MergeService:GetTeamPower(player)
	local total = 0
	for _, unit in ipairs(getInventory(self, player)) do
		total += (unit.tier * unit.tier * 10)
	end
	return total
end

return MergeService
