local hints = {
    welcome = {
        id = 86001,
        title = "Welcome to Rookgaard",
        text = "Follow the arrows east from the beach, cross the bridge, and go up the ramp. Say 'hi' to Santiago, then 'yes' to begin.",
    },
    coat = {
        id = 86002,
        title = "Santiago: Your First Gear",
        text = "Go into the house south of Santiago and open the chest upstairs. Equip the coat, then return to Santiago.",
    },
    cellar = {
        id = 86003,
        title = "Santiago: The Cockroach Plague",
        text = "Equip the club from Santiago and follow the arrow down to the cellar. Defeat the cockroaches and bring three cockroach legs back to him.",
    },
    branches = {
        id = 86004,
        title = "Zirella: Collecting Firewood",
        text = "Use a dead tree to break off a branch. Drag the branch along the ground to the cart. Use the branch on the cart, then return to Zirella.",
    },
    exit = {
        id = 86005,
        title = "Zirella: Onward to Rookgaard",
        text = "Collect the shovel from Zirella's chest. Dig through the loose stones east of her house and find the rope below. Climb back out and follow the path to Carlos.",
    },
    bridge = {
        id = 86006,
        title = "Cross into Rookgaard",
        text = "Head northwest from Carlos, climb onto the bridge, and cross to the village. Head to Cipfried at the temple if you need healing.",
    },
    village = {
        id = 86007,
        title = "Rookgaard Village",
        text = "Try the sewers for rats, carry food to recover health, and ask villagers for quests. At level 8, visit The Oracle upstairs in the Academy.",
    },
    oracle = {
        id = 86008,
        title = "The Oracle Awaits",
        text = "You've reached level 8. Go upstairs in the Academy and say 'hi' to The Oracle when you're ready to leave Rookgaard.",
    },
}

if getConfigInfo("rookgaardOnly") == true then
    hints.village.text = "Try the sewers for rats, carry food to recover health, and ask villagers for quests."
    hints.oracle.title = "Keep Exploring Rookgaard"
    hints.oracle.text = "You've reached level 8! The passage to the Island of Destiny is closed during the beta. You can keep exploring Rookgaard and trying its quests."
end

return function(player, step)
    local seen = player:questKV("the-beginning"):scoped("hints")
    local automatic = step ~= nil
    if automatic and seen:get(step) then
        return
    end
    if not automatic then
        step = "welcome"
        for _, candidate in ipairs({"oracle", "village", "bridge", "exit", "branches", "cellar", "coat"}) do
            if seen:get(candidate) then
                step = candidate
                break
            end
        end
    end
    local hint = hints[step]

    local client = player:getClient()
    if client and client.os >= 10 then
        local window = ModalWindow(hint.id, hint.title, hint.text)
        window:addButton(1, "OK")
        window:setDefaultEnterButton(1)
        window:setDefaultEscapeButton(1)
        window:sendToPlayer(player)
    else
        player:sendTextMessage(MESSAGE_INFO_DESCR, hint.text)
    end
    if automatic then
        seen:set(step, true)
    end
end
