local questStorage = PlayerStorageKeys.scatterbrainedSorcerer
local eclesiusSandalsId = 9131

local cauldronIds = { 2008, 2009, 2010, 2011 }
local skunkCorpseIds = { 4227, 4228, 4229, 6035 }
local fragranceItemIds = { 3588, 3598, 3600, 3656, 3658 }

local function contains(list, value)
	for _, entry in ipairs(list) do
		if entry == value then
			return true
		end
	end
	return false
end

local function isLaboratoryCauldron(position)
	if position.z ~= 8 or position.x < 32288 or position.x > 32289 or position.y < 32294 or position.y > 32295 then
		return false
	end
	return true
end

local sandals = Action()

function sandals.onUse(player, item, fromPosition, target, toPosition)
	if not target or not target.getId or not target.getPosition then
		return false
	end

	local stage = player:getStorageValue(questStorage)
	local targetId = target:getId()
	local targetPosition = target:getPosition()

	if stage == 5 and contains(cauldronIds, targetId) and isLaboratoryCauldron(targetPosition) then
		player:setStorageValue(questStorage, 6)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The marked sandals are now clean. Report back to Eclesius.")
		toPosition:sendMagicEffect(CONST_ME_POFF)
		return true
	end

	if stage == 6 and contains(skunkCorpseIds, targetId) then
		player:setStorageValue(questStorage, 7)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The sandals have absorbed the skunk's smell. Report back to Eclesius.")
		toPosition:sendMagicEffect(CONST_ME_POFF)
		return true
	end

	local isEclesiusBerryBush = (targetId == 3699 or targetId == 3700)
		and targetPosition.x == 32299 and targetPosition.y == 32286 and targetPosition.z == 7
	if stage == 7 and (contains(fragranceItemIds, targetId) or isEclesiusBerryBush) then
		player:setStorageValue(questStorage, 8)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The sandals have absorbed a pleasant fragrance. Return to Eclesius.")
		toPosition:sendMagicEffect(CONST_ME_MAGIC_GREEN)
		return true
	end

	return false
end

sandals:id(eclesiusSandalsId)
sandals:register()
