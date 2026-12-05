-- Wrath of the Emperor, Mission 01: guard patrols and disguise checks.
local crateDisguise = MoveEvent()
local storage = Storage.Quest.U8_6.WrathOfTheEmperor
local prison = Position(33361, 31206, 8)

local function catchPlayer(player)
	player:setStorageValue(storage.GuardcaughtYou, 1)
	player:setStorageValue(storage.CrateStatus, 0)
	player:teleportTo(prison, false)
	player:say("The guards have spotted you. You were forcibly dragged into a small cell. It looks like you need to build another disguise.", TALKTYPE_MONSTER_SAY)
	return true
end

function crateDisguise.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end

	local actionId = item:getActionId()
	if actionId == 8015 then
		player:say("You hear guards moving behind doors in the distance. If you have any sort of disguise with you, this is the moment to use it.", TALKTYPE_MONSTER_SAY)
	elseif actionId == 8016 then
		local wallPosition = Position(position.y < 31094 and 33080 or 33385, position.y, 8)
		local wall = Tile(wallPosition) and Tile(wallPosition):getItemById(11257)
		if wall then
			return catchPlayer(player)
		end
	elseif actionId == 8017 or actionId == 32362 or item:getId() == 10480 then
		return catchPlayer(player)
	elseif actionId == 8018 and Game.getStorageValue(GlobalStorage.WrathOfTheEmperor.Light01) ~= 1 then
		return catchPlayer(player)
	elseif actionId == 8019 and Game.getStorageValue(GlobalStorage.WrathOfTheEmperor.Light02) ~= 1 then
		return catchPlayer(player)
	elseif actionId == 8020 and Game.getStorageValue(GlobalStorage.WrathOfTheEmperor.Light03) ~= 1 then
		return catchPlayer(player)
	elseif actionId == 8021 then
		player:say("Guards heavily patrol this area. Try to stay hidden and do not draw any attention to yourself by trying to attack.", TALKTYPE_MONSTER_SAY)
	elseif actionId == 8022 and player:getStorageValue(storage.CrateStatus) ~= 1 then
		return catchPlayer(player)
	end
	return true
end

crateDisguise:type("stepin")
crateDisguise:aid(8015, 8016, 8017, 8018, 8019, 8020, 8021, 8022, 8023, 32362)
crateDisguise:id(10480) -- Mateuz map id for Alkurius dirt-floor hazard 11436.
crateDisguise:register()
