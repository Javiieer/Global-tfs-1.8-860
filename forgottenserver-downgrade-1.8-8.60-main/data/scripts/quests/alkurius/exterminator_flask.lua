local flask = Action()
local storage = PlayerStorageKeys.theExterminator

function flask.onUse(player, item, fromPosition, target, toPosition)
	if not target or not target:isItem() or target:getId() ~= 622
		or target:getActionId() ~= 4207
		or player:getStorageValue(storage) ~= 1 then
		player:sendCancelMessage(RETURNVALUE_NOTPOSSIBLE)
		return true
	end

	if item:transform(2874, FLUID_NONE) then
		player:setStorageValue(storage, 2)
		toPosition:sendMagicEffect(CONST_ME_GREEN_RINGS, player:getInstanceId())
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You poisoned the slime pool. Report back to Padreia.")
	end
	return true
end

flask:id(135)
flask:register()
