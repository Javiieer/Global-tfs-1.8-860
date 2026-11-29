-- Citizen Outfits on Rook — Suite de prueba para el Tester Bot
-- Quest: Citizen Outfits Quest on Rook (8.60)
-- NPCs: Norma (sombrero), Amber (mochila)
-- Referencia: https://tibia-wiki.com/8.60/en/quests/Citizen_Outfits_Quest_on_Rook

local ITEM = {
    LegionHelmet = 3374,
    ChickenFeathers = 5890,
    Honeycombs = 5902,
    MinotaurLeather = 5878,
}

-- Coordenadas aproximadas — verificar en OTBM antes de ejecutar
local NORMA_POS = point(32105, 32190, 7)
local AMBER_POS = point(32103, 32182, 8)

local function normaHatAddon()
    greet("Norma","welcome")
    tell("ask about addon","addon","Pretty, isn't it? I made it myself")
    tell("accept mission","yes","legion helmet")
    step("deliver hat materials",function()
        assert(itemCount(ITEM.LegionHelmet)>=1,"legion helmet missing")
        assert(itemCount(ITEM.ChickenFeathers)>=100,"chicken feathers missing")
        assert(itemCount(ITEM.Honeycombs)>=50,"honeycombs missing")
        npcWords=""
        g_game.talkPrivate(11,npcName,"yes")
    end,function()
        return npcWords:find("great job",1,true) and itemCount(ITEM.LegionHelmet)==0
    end,35)
end

local function normaBackpackAddon()
    greet("Norma","welcome")
    tell("ask about addon","addon","backpack")
    tell("accept mission","yes","minotaur leather")
    step("deliver backpack materials",function()
        assert(itemCount(ITEM.MinotaurLeather)>=100,"minotaur leather missing")
        npcWords=""
        g_game.talkPrivate(11,npcName,"yes")
    end,function()
        return npcWords:find("great job",1,true) and itemCount(ITEM.MinotaurLeather)==0
    end,35)
end

local function amberBackpackAddon()
    greet("Amber","welcome")
    tell("ask about addon","addon","backpack")
    tell("accept mission","yes","minotaur leather")
    step("deliver backpack materials to Amber",function()
        assert(itemCount(ITEM.MinotaurLeather)>=100,"minotaur leather missing")
        npcWords=""
        g_game.talkPrivate(11,npcName,"yes")
    end,function()
        return npcWords:find("just in time",1,true) or npcWords:find("finished",1,true)
    end,35)
end

qaJobs = {
    {name="Rook Citizen Walker",run=function()
        openBag()
        normaHatAddon()
        normaBackpackAddon()
        amberBackpackAddon()
    end},
}
