local ProgressionConfig = require(game:GetService("ReplicatedStorage"):WaitForChild("Config"):WaitForChild("ProgressionConfig"))

local RunServiceGame = {}

function RunServiceGame:Init(dataService, economyService, mergeService, questService)
	self.dataService = dataService
	self.economyService = economyService
	self.mergeService = mergeService
	self.questService = questService
end

function RunServiceGame:StartRun(player)
	local profile = self.dataService:GetProfile(player)
	if not profile then
		return {
			success = false,
			reason = "no_profile",
		}
	end

	local power = self.mergeService:GetTeamPower(player)
	local waveReached = math.max(1, math.floor(power / 35))
	local won = waveReached >= 20
	local grossReward = ProgressionConfig.RunBaseReward + (waveReached * ProgressionConfig.RunWaveReward)
	local payout = won and grossReward or math.floor(grossReward * ProgressionConfig.RunFailureCompensation)

	self.economyService:AddGold(player, payout)
	profile.stats.totalRuns += 1
	profile.highestWave = math.max(profile.highestWave, waveReached)

	self.questService:Track(player, "wave_reached", waveReached)

	return {
		success = true,
		won = won,
		waveReached = waveReached,
		rewardGold = payout,
		highestWave = profile.highestWave,
		teamPower = power,
	}
end

return RunServiceGame
