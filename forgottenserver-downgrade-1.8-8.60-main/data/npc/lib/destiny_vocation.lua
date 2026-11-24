return function(npcHandler, vocationName, vocationId)
	npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, function(npc, creature, _, message)
		local player = Player(creature)
		if not player or not npcHandler:checkInteraction(npc, creature) then
			return false
		end
		local town = player:getTown()
		if not town or town:getName() ~= "Island of Destiny" then
			return false
		end

		message = message:lower():match("^%s*(.-)%s*$")
		local pending = npcHandler:getTopic(player) == 1
		if message == "no" and pending then
			npcHandler:setTopic(player, 0)
			return true
		end
		if message ~= "join" and message ~= "vocation" and message ~= vocationName and not (pending and message == "yes") then
			return false
		end
		if player:getVocation():getId() ~= VOCATION.ID.NONE then
			npcHandler:setTopic(player, 0)
			npcHandler:say("You have already chosen a vocation.", npc, creature)
			return true
		end
		if message ~= "yes" then
			npcHandler:say("Do you wish to become a " .. vocationName .. "? This choice is permanent.", npc, creature)
			npcHandler:setTopic(player, 1)
			return true
		end
		if player:setVocation(vocationId) then
			npcHandler:setTopic(player, 0)
			npcHandler:say("You are now a " .. vocationName .. ". Speak to Captain Kurt when you are ready to leave.", npc, creature)
		end
		return true
	end)
end
