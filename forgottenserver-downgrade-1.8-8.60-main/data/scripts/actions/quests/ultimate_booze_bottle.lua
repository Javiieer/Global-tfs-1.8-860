local questStorage = PlayerStorageKeys.ultimateBoozeQuest
local emptyBottleId = 138
local filledBottleId = 136
local dwarvenAleCaskId = 5538

local bottle = Action()

function bottle.onUse(player, item, fromPosition, target, toPosition)
	if not target or target:getId() ~= dwarvenAleCaskId then
		return false
	end

	if not item:transform(filledBottleId) then
		player:sendCancelMessage("The bottle could not be filled.")
		return true
	end

	if player:getStorageValue(questStorage) == 1 then
		player:setStorageValue(questStorage, 2)
	end

	player:say("GULP, GULP, GULP", TALKTYPE_MONSTER_SAY, false, 0, toPosition)
	toPosition:sendMagicEffect(CONST_ME_SOUND_YELLOW)
	return true
end

bottle:id(emptyBottleId)
bottle:register()
