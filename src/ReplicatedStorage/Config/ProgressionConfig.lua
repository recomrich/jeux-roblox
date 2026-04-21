local ProgressionConfig = {}

ProgressionConfig.StartingGold = 250
ProgressionConfig.RunBaseReward = 40
ProgressionConfig.RunWaveReward = 18
ProgressionConfig.RunFailureCompensation = 0.35
ProgressionConfig.PowerPerTier = {
	[1] = 10,
	[2] = 24,
	[3] = 55,
	[4] = 115,
	[5] = 220,
	[6] = 380,
	[7] = 620,
	[8] = 980,
	[9] = 1450,
	[10] = 2050,
}

ProgressionConfig.QuestTemplates = {
	{
		id = "summon_10",
		label = "Invoquer 10 unités",
		target = 10,
		event = "summon",
		rewardGold = 120,
	},
	{
		id = "merge_6",
		label = "Fusionner 6 fois",
		target = 6,
		event = "merge",
		rewardGold = 180,
	},
	{
		id = "reach_wave_12",
		label = "Atteindre la vague 12",
		target = 12,
		event = "wave_reached",
		rewardGold = 260,
	},
}

function ProgressionConfig.GetPowerForTier(tier)
	return ProgressionConfig.PowerPerTier[tier] or 0
end

return ProgressionConfig
