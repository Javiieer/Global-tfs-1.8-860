local showTutorialHint = dofile("data/lib/rookgaard_tutorial_hints.lua")
local tutorial = TalkAction("!tutorial")

function tutorial.onSay(player)
    showTutorialHint(player)
    return false
end

tutorial:register()
