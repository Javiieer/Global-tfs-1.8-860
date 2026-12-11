-- The Isle of Evil (8.50): Scutty's Worm Punisher task.
-- Positions and server IDs are from the configured Mateuz ClientID OTBM.
local questStorage = PlayerStorageKeys.isleOfEvilQuestline
local taskStorage = PlayerStorageKeys.isleOfEvilWorms
local countStorage = PlayerStorageKeys.isleOfEvilWormCount
local penaltyStorage = PlayerStorageKeys.isleOfEvilWormPenalty

local ids = {
	wormPunisher = 9234,
	heatedWormPunisher = 9201,
	redCrucible = 9244,
	carrionWorm = 9197,
	drillingWorm = 9196,
	carrionPile = 9195,
	drillingPile = 9194,
}

local kennelPositions = {
	["32574:31929:12"] = true,
	["32577:31931:12"] = true,
	["32579:31933:12"] = true,
	["32585:31931:12"] = true,
	["32576:31935:12"] = true,
	["32578:31936:12"] = true,
}

local function positionKey(position)
	return ("%d:%d:%d"):format(position.x, position.y, position.z)
end

local heatPunisher = Action()
function heatPunisher.onUse(player, item, fromPosition, target, toPosition)
	if player:getStorageValue(questStorage) ~= 5 or player:getStorageValue(taskStorage) ~= 1 then
		player:sendCancelMessage("Scutty has not asked you to work on the worm kennel.")
		return true
	end
	if player:getStorageValue(penaltyStorage) == 1 then
		player:sendCancelMessage("Pay Scutty's restart fee before continuing the worm task.")
		return true
	end
	if not target or target:getId() ~= ids.redCrucible then
		return false
	end
	if not item:transform(ids.heatedWormPunisher) then
		player:sendCancelMessage("The Worm Punisher could not be heated.")
		return true
	end
	toPosition:sendMagicEffect(CONST_ME_FIREAREA)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The Worm Punisher is heated for ten seconds.")
	return true
end
heatPunisher:id(ids.wormPunisher)
heatPunisher:register()

local hitWorm = Action()
function hitWorm.onUse(player, item, fromPosition, target, toPosition)
	if player:getStorageValue(questStorage) ~= 5 or player:getStorageValue(taskStorage) ~= 1 then
		player:sendCancelMessage("Scutty has not asked you to work on the worm kennel.")
		return true
	end
	if player:getStorageValue(penaltyStorage) == 1 then
		player:sendCancelMessage("Pay Scutty's restart fee before continuing the worm task.")
		return true
	end
	if not target or not kennelPositions[positionKey(toPosition)] then
		return false
	end

	local targetId = target:getId()
	if targetId == ids.carrionWorm then
		if not target:transform(ids.carrionPile) then
			player:sendCancelMessage("The Carrion Worm could not be scared away.")
			return true
		end
		local count = math.max(0, player:getStorageValue(countStorage)) + 1
		player:setStorageValue(countStorage, count)
		toPosition:sendMagicEffect(CONST_ME_POFF)
		if count >= 6 then
			player:setStorageValue(taskStorage, 2)
			player:addAchievement("Worm Whacker")
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Six Carrion Worms fled. Report back to Scutty.")
		else
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, ("Carrion Worm driven away (%d/6). Keep the Worm Punisher heated."):format(count))
		end
		return true
	elseif targetId == ids.drillingWorm then
		if not target:transform(ids.drillingPile) then
			player:sendCancelMessage("The drilling worm could not be returned to its hole.")
			return true
		end
		item:transform(ids.wormPunisher)
		player:setStorageValue(countStorage, 0)
		player:setStorageValue(penaltyStorage, 1)
		toPosition:sendMagicEffect(CONST_ME_BLOCKHIT)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You hit a drilling worm. Your count is reset; return to Scutty and pay 500 gold to restart.")
		return true
	end
	return false
end
hitWorm:id(ids.heatedWormPunisher)
hitWorm:register()
