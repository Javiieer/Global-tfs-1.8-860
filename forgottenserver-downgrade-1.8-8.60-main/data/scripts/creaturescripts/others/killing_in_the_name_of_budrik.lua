local killCounter = CreatureEvent("KillingInTheNameOfBudrik")

local minotaurKills = {
	["minotaur"] = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.MinotaurCount,
	["minotaur archer"] = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.MinotaurArcherCount,
	["minotaur guard"] = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.MinotaurGuardCount,
	["minotaur mage"] = Storage.Quest.U8_5.KillingInTheNameOf.AltKillCount.MinotaurMageCount,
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
	local altCounter = minotaurKills[name]
	local isMinotaur = altCounter ~= nil
	local isHornedFox = name == "the horned fox"
	if not isMinotaur and not isHornedFox then
		return true
	end

	for _, player in pairs(getContributors(creature, killer, mostDamageKiller)) do
		if isMinotaur
			and player:getStorageValue(PlayerStorageKeys.killingInTheNameOfJoin) == 1
			and player:getStorageValue(Storage.Quest.U8_5.KillingInTheNameOf.BudrikMinos) == 0 then
			local totalKey = Storage.Quest.U8_5.KillingInTheNameOf.MonsterKillCount.MinotaurCount
			local total = math.min(5000, math.max(0, player:getStorageValue(totalKey)) + 1)
			local altCount = math.max(0, player:getStorageValue(altCounter)) + 1
			player:setStorageValue(totalKey, total)
			player:setStorageValue(altCounter, altCount)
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
