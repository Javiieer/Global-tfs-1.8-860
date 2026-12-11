-- Sam's Old Backpack Quest (7.5): hand the armor out only after Kroox grants access.
local samsOldBackpackReward = Action()

function samsOldBackpackReward.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local quest = Storage.Quest.U7_5.SamsOldBackpack
	local stage = player:getStorageValue(quest.SamsOldBackpackNpc)

	if item.itemid ~= 2472 or item.uid ~= 9226 or item:getPosition() ~= Position(32455, 31968, 14) then
		return false
	end

	if stage ~= 2 then
		if stage >= 3 then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The chest is empty.")
		else
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The chest is locked.")
		end
		return true
	end

	local armor = Game.createItem(3397, 1)
	if not armor then
		player:sendCancelMessage("The reward is unavailable.")
		return true
	end

	local result = player:addItemEx(armor, false)
	if result ~= RETURNVALUE_NOERROR then
		armor:remove()
		player:sendCancelMessage(Game.getReturnMessage(result))
		return true
	end

	player:setStorageValue(quest.SamsOldBackpackNpc, 3)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a dwarven armor.")
	return true
end

samsOldBackpackReward:uid(9226)
samsOldBackpackReward:register()
