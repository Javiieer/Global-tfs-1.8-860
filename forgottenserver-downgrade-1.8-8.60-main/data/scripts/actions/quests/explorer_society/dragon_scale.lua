-- The Explorer Society: Island of Dragons, unique item 3017.
local dragonScale = Action()

function dragonScale.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local quest = Storage.Quest.U7_6.ExplorerSociety
	if player:getStorageValue(quest.TheIslandofDragons) ~= 57 or player:getStorageValue(quest.QuestLine) ~= 57 then
		return true
	end

	if not player:addItem(7314, 1) then
		player:sendCancelMessage("You need enough room to take the scale.")
		return true
	end

	player:setStorageValue(quest.TheIslandofDragons, 58)
	player:setStorageValue(quest.QuestLine, 58)
	toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	return true
end

dragonScale:uid(3017)
dragonScale:register()
