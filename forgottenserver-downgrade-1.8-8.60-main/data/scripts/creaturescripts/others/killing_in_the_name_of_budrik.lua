local killCounter = CreatureEvent("KillingInTheNameOfBudrik")

local minotaurKills = {
	["minotaur"] = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.MinotaurCount,
	["minotaur archer"] = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.MinotaurArcherCount,
	["minotaur guard"] = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.MinotaurGuardCount,
	["minotaur mage"] = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.MinotaurMageCount,
}

-- Raymond Striker's classic 3,000-pirate task (8.5, retained in 8.60).
local pirateKills = {
	["pirate marauder"] = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.PirateMarauderCount,
	["pirate cutthroat"] = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.PirateCutthroadCount,
	["pirate buccaneer"] = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.PirateBuccaneerCount,
	["pirate corsair"] = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.PirateCorsairCount,
}

local pirateBosses = {
	["brutus bloodbeard"] = true,
	["deadeye devious"] = true,
	["lethal lissy"] = true,
	["ron the ripper"] = true,
}

-- Daniel Steelsoul's four classic Edron tasks (8.5/8.60).
-- The 2009 task rules count the character who dealt the most damage;
-- party members who only shared experience do not receive credit.
local edronHunts = {
	["troll"] = {
		task = Storage.Quest.U8_5.KillingInTheNameOf.TrollTask,
		count = Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.TrollCount,
		alternate = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.TrollCount,
		limit = 100,
	},
	["troll champion"] = {
		task = Storage.Quest.U8_5.KillingInTheNameOf.TrollTask,
		count = Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.TrollCount,
		alternate = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.TrollChampionCount,
		limit = 100,
	},
	["goblin"] = {
		task = Storage.Quest.U8_5.KillingInTheNameOf.GoblinTask,
		count = Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.GoblinCount,
		alternate = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.GoblinCount,
		limit = 150,
	},
	["goblin scavenger"] = {
		task = Storage.Quest.U8_5.KillingInTheNameOf.GoblinTask,
		count = Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.GoblinCount,
		alternate = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.GoblinScavengerCount,
		limit = 150,
	},
	["goblin assassin"] = {
		task = Storage.Quest.U8_5.KillingInTheNameOf.GoblinTask,
		count = Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.GoblinCount,
		alternate = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.GoblinAssassinCount,
		limit = 150,
	},
	["rotworm"] = {
		task = Storage.Quest.U8_5.KillingInTheNameOf.RotwormTask,
		count = Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.RotwormCount,
		alternate = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.RotwormCount,
		limit = 300,
	},
	["carrion worm"] = {
		task = Storage.Quest.U8_5.KillingInTheNameOf.RotwormTask,
		count = Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.RotwormCount,
		alternate = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.CarrionWormnCount,
		limit = 300,
	},
	["cyclops"] = {
		task = Storage.Quest.U8_5.KillingInTheNameOf.CyclopsTask,
		count = Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.CyclopsCount,
		alternate = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.CyclopsCount,
		limit = 500,
	},
	["cyclops drone"] = {
		task = Storage.Quest.U8_5.KillingInTheNameOf.CyclopsTask,
		count = Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.CyclopsCount,
		alternate = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.CyclopsDroneCount,
		limit = 500,
	},
	["cyclops smith"] = {
		task = Storage.Quest.U8_5.KillingInTheNameOf.CyclopsTask,
		count = Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.CyclopsCount,
		alternate = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.CyclopsSmithCount,
		limit = 500,
	},
}

local function getPlayerFromAttacker(attacker)
	if not attacker then
		return nil
	end

	if attacker:isPlayer() then
		return attacker
	end

	local master = attacker:getMaster()
	if master and master:isPlayer() then
		return master
	end
	return nil
end

local function getContributors(creature, killer, mostDamageKiller)
	local players = {}
	local function addPlayer(player)
		if player then
			players[player:getGuid()] = player
		end
	end

	addPlayer(getPlayerFromAttacker(killer))
	addPlayer(getPlayerFromAttacker(mostDamageKiller))
	if creature and creature.getDamageMap then
		for attackerId in pairs(creature:getDamageMap()) do
			addPlayer(getPlayerFromAttacker(Creature(attackerId)))
		end
	end
	return players
end

function killCounter.onDeath(creature, corpse, killer, mostDamageKiller)
	if not creature then
		return true
	end

	local name = creature:getName():lower()
	local isGamelBandit = name == "bandit" and creature:getStorageValue(PlayerStorageKeys.avinGamelBanditOwner) > 0
	local isBlackKnight = name == "black knight"
	local altCounter = minotaurKills[name]
	local isMinotaur = altCounter ~= nil
	local isHornedFox = name == "the horned fox"
	local pirateCounter = pirateKills[name]
	local isPirate = pirateCounter ~= nil
	local isPirateBoss = pirateBosses[name] == true
	local edronHunt = edronHunts[name]
	if not isGamelBandit and not isBlackKnight and not isMinotaur and not isHornedFox and not isPirate and not isPirateBoss and not edronHunt then
		return true
	end

	-- AVIN Mission 4 (Secret Service, 8.1): only the player who dealt the
	-- most damage gets credit for killing the Black Knight.
	if isBlackKnight then
		local player = getPlayerFromAttacker(mostDamageKiller or killer)
		if player and player:getStorageValue(Storage.Quest.U8_1.SecretService.AVINMission04) == 1 then
			player:setStorageValue(Storage.Quest.U8_1.SecretService.AVINMission04, 2)
		end
	end

	-- Edron kill tasks use the classic most-damage credit rule. A summon kill
	-- resolves to its player master through getPlayerFromAttacker().
	if edronHunt then
		local player = getPlayerFromAttacker(mostDamageKiller or killer)
		if player
			and player:getStorageValue(PlayerStorageKeys.killingInTheNameOfJoin) == 1
			and player:getStorageValue(edronHunt.task) == 0 then
			local current = math.max(0, player:getStorageValue(edronHunt.count))
			if current < edronHunt.limit then
				player:setStorageValue(edronHunt.count, current + 1)
				player:setStorageValue(edronHunt.alternate, math.max(0, player:getStorageValue(edronHunt.alternate)) + 1)
			end
		end
	end

	for _, player in pairs(getContributors(creature, killer, mostDamageKiller)) do
		if isGamelBandit
			and player:getGuid() == creature:getStorageValue(PlayerStorageKeys.avinGamelBanditOwner)
			and player:getStorageValue(Storage.Quest.U8_1.SecretService.AVINMission01) == 2 then
			local kills = math.min(2, math.max(0, player:getStorageValue(PlayerStorageKeys.avinGamelBanditKills)) + 1)
			player:setStorageValue(PlayerStorageKeys.avinGamelBanditKills, kills)
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, string.format("Gamel's bandits defeated: %d/2.", kills))
		elseif isMinotaur
			and player:getStorageValue(PlayerStorageKeys.killingInTheNameOfJoin) == 1
			and player:getStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.BudrikMinos) == 0 then
			local totalKey = Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.MinotaurCount
			local total = math.min(5000, math.max(0, player:getStorageValue(totalKey)) + 1)
			local altCount = math.max(0, player:getStorageValue(altCounter)) + 1
			player:setStorageValue(totalKey, total)
			player:setStorageValue(altCounter, altCount)
		elseif isPirate
			and player:getStorageValue(PlayerStorageKeys.killingInTheNameOfJoin) == 1
			and player:getStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.PirateTask) == 0 then
			local totalKey = Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.PirateCount
			local total = math.min(3000, math.max(0, player:getStorageValue(totalKey)) + 1)
			player:setStorageValue(totalKey, total)
			player:setStorageValue(pirateCounter, math.max(0, player:getStorageValue(pirateCounter)) + 1)
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You kill: " .. total .. "/3000 pirates.")
		elseif isPirateBoss
			and player:getStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.PirateTask) == 1
			and player:getStorageValue(PlayerStorageKeys.raymondPirateTaskRepeatCount) <= 3 then
			player:setStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.PirateTask, 2)
		elseif isHornedFox
			and player:getStorageValue(PlayerStorageKeys.killingInTheNameOfJoin) == 1
			and player:getStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.BudrikMinos) == 1
			and player:getStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.BossKillCount.FoxCount) ~= 1 then
			player:setStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.BossKillCount.FoxCount, 1)
			player:setStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.BudrikMinos, 2)
		end
	end
	return true
end

killCounter:register()

local killCounterSpawn = MonsterEvent("KillingInTheNameOfBudrikSpawn")
function killCounterSpawn.onSpawn(monster)
	if monster then
		monster:registerEvent("KillingInTheNameOfBudrik")
	end
	return true
end

killCounterSpawn:register()
