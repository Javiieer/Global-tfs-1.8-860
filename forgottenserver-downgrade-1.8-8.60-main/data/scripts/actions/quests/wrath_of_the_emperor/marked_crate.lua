-- Wrath of the Emperor, Mission 01: use the marked crate as a disguise.
-- Mateuz item id 11328 is the crate mapped from Alkurius server id 12284.
local markedCrate = Action()

local crateDisguise = Condition(CONDITION_OUTFIT)
crateDisguise:setOutfit({ lookTypeEx = 11540 }) -- Mateuz marked-crate outfit item.
crateDisguise:setTicks(-1)

function markedCrate.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local storage = Storage.Quest.U8_6.WrathOfTheEmperor
	if player:getStorageValue(storage.Questline) ~= 2 then
		return true
	end

	if player:getStorageValue(storage.CrateStatus) == 1 then
		player:sendCancelMessage("You are already disguised as a marked crate.")
		return true
	end

	player:addCondition(crateDisguise)
	player:setStorageValue(storage.CrateStatus, 1)
	player:getPosition():sendMagicEffect(CONST_ME_POFF)
	return true
end

markedCrate:id(11328)
markedCrate:register()
