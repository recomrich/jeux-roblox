local ProgressionConfig = require(game:GetService("ReplicatedStorage"):WaitForChild("Config"):WaitForChild("ProgressionConfig"))

local QuestService = {}

function QuestService:Init(dataService, economyService)
	self.dataService = dataService
	self.economyService = economyService
end

local function getQuest(profile, questId)
	profile.quests = profile.quests or {}
	profile.quests[questId] = profile.quests[questId] or {
		progress = 0,
		completed = false,
		claimed = false,
	}
	return profile.quests[questId]
end

function QuestService:Track(player, eventName, amount)
	amount = math.floor(amount or 1)
	local profile = self.dataService:GetProfile(player)
	if not profile then
		return
	end

	for _, template in ipairs(ProgressionConfig.QuestTemplates) do
		if template.event == eventName then
			local q = getQuest(profile, template.id)
			if not q.completed then
				q.progress = math.min(template.target, q.progress + amount)
				if q.progress >= template.target then
					q.completed = true
				end
			end
		end
	end
end

function QuestService:Claim(player, questId)
	local profile = self.dataService:GetProfile(player)
	if not profile then
		return false, "no_profile"
	end

	for _, template in ipairs(ProgressionConfig.QuestTemplates) do
		if template.id == questId then
			local q = getQuest(profile, questId)
			if not q.completed then
				return false, "not_completed"
			end
			if q.claimed then
				return false, "already_claimed"
			end

			q.claimed = true
			self.economyService:AddGold(player, template.rewardGold)
			return true, template.rewardGold
		end
	end

	return false, "invalid_quest"
end

return QuestService
