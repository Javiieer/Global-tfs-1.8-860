-- Classic Wrath of the Emperor kill objectives (Tibia 8.60).
-- These counters are active only during the matching Zlak mission.
local wrathKill = CreatureEvent("WrathOfTheEmperorQuestKill")

function wrathKill.onKill(player, target, lastHit)
	if not player or not target then
		return true
	end

	local monster = Monster(target)
	if not monster then
		return true
	end

	local questline = player:getStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Questline)
	local monsterName = monster:getName():lower()
	local missionStorage
	local maximum

	if questline == 23 and monsterName == "lizard magistratus" then
		missionStorage = Storage.Quest.U8_6.WrathOfTheEmperor.Mission06
		maximum = 4
	elseif questline == 24 and monsterName == "lizard noble" then
		missionStorage = Storage.Quest.U8_6.WrathOfTheEmperor.Mission07
		maximum = 6
	else
		return true
	end

	local progress = player:getStorageValue(missionStorage)
	if progress >= 0 and progress < maximum then
		player:setStorageValue(missionStorage, progress + 1)
	end
	return true
end

wrathKill:type("kill")
wrathKill:register()

local wrathLogin = CreatureEvent("WrathOfTheEmperorQuestLogin")

function wrathLogin.onLogin(player)
	player:registerEvent("WrathOfTheEmperorQuestKill")
	return true
end

wrathLogin:type("login")
wrathLogin:register()
