-- Druid Outfits on Rook — Suite de prueba para el Tester Bot
-- Quest: Druid Outfits Quest on Rook (8.60)
-- NPC: Tom the Tanner
-- Referencia: https://tibia-wiki.com/8.60/en/quests/Druid_Outfits_Quest_on_Rook

local ITEM = {
    BearPaw = 5896,
    WolfPaw = 5897,
}

-- Coordenadas aproximadas — verificar en OTBM antes de ejecutar
local TOM_POS = point(32103, 32190, 7)

local function tomDruidAddon()
    greet("Tom","welcome to the academy")
    tell("ask about addon","addon","bear paws")
    tell("confirm paws","yes","bear paws")
    step("deliver paws",function()
        assert(itemCount(ITEM.BearPaw)>=50,"bear paws missing")
        assert(itemCount(ITEM.WolfPaw)>=50,"wolf paws missing")
        npcWords=""
        g_game.talkPrivate(11,npcName,"yes")
    end,function()
        return npcWords:find("excellent",1,true) and itemCount(ITEM.BearPaw)==0 and itemCount(ITEM.WolfPaw)==0
    end,35)
end

qaJobs = {
    {name="Rook Druid Walker",run=function()
        openBag()
        tomDruidAddon()
    end},
}
