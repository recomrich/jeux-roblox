local EconomyService = {}

function EconomyService:Init(dataService)
	self.dataService = dataService
end

function EconomyService:GetGold(player)
	local profile = self.dataService:GetProfile(player)
	return profile and profile.gold or 0
end

function EconomyService:AddGold(player, amount)
	local profile = self.dataService:GetProfile(player)
	if not profile then
		return 0
	end
	profile.gold = math.max(0, profile.gold + math.floor(amount or 0))
	return profile.gold
end

function EconomyService:TrySpendGold(player, amount)
	local profile = self.dataService:GetProfile(player)
	if not profile then
		return false, 0
	end

	amount = math.floor(amount or 0)
	if profile.gold < amount then
		return false, profile.gold
	end

	profile.gold -= amount
	return true, profile.gold
end

return EconomyService
