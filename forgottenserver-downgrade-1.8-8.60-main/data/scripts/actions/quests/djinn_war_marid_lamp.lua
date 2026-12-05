local maridLampSwap = Action()

local mission03 = Storage.Quest.U7_4.DjinnWar.MaridFaction.Mission03
local lampUniqueId = 3024
local fahradinsLampId = 3231
local malorsLampId = 3263

function maridLampSwap.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(mission03) ~= 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Nothing happens.")
		return true
	end

	if player:getItemCount(fahradinsLampId) < 1 then
		player:sendCancelMessage("You need Fa'hradin's enchanted lamp.")
		return true
	end

	local lamp = Game.createItem(malorsLampId, 1)
	if not lamp then
		player:sendCancelMessage("The lamp is unavailable.")
		return true
	end

	local result = player:addItemEx(lamp)
	if result ~= RETURNVALUE_NOERROR then
		lamp:remove()
		player:sendCancelMessage(Game.getReturnMessage(result))
		return true
	end

	if not player:removeItem(fahradinsLampId, 1) then
		lamp:remove()
		player:sendCancelMessage("You need Fa'hradin's enchanted lamp.")
		return true
	end

	player:setStorageValue(mission03, 2)
	item:getPosition():sendMagicEffect(CONST_ME_MAGIC_RED)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have exchanged the sleeping lamps.")
	return true
end

maridLampSwap:uid(lampUniqueId)
maridLampSwap:register()
