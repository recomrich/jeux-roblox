local GameBalance = {}

GameBalance.BasePassiveGoldPerSecond = 2
GameBalance.BaseSummonCost = 50
GameBalance.CostGrowthPerTier = 2.2
GameBalance.MaxTier = 10
GameBalance.SellbackRatio = 0.40

function GameBalance.GetSummonCostForTier(tier)
	tier = math.max(1, tier or 1)
	local raw = GameBalance.BaseSummonCost * (GameBalance.CostGrowthPerTier ^ (tier - 1))
	return math.floor(raw + 0.5)
end

return GameBalance
