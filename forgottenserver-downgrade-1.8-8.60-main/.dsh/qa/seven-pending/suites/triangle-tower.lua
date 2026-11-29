-- Triangle Tower — Suite de prueba para el Tester Bot
-- Quest: Triangle Tower Quest (8.60)
-- Script: data/scripts/quests/alkurius/classic_passages.lua (UID 50023)
-- Referencia: https://tibia-wiki.com/8.60/en/quests/Triangle_Tower_Quest

local LEVER_POS = point(32573,32121,7)  -- UID 50023, lever 2772/2773
local WALL_POS = point(32566,32119,7)   -- Muro ID 1270
local CHEST_POS = point(32565,32119,3)  -- UID 9197
local CHEST_ID = 2472
local EXIT_PORTAL = point(32566,32120,8)
local EXIT_DEST = point(32569,32110,7)

-- Ítems esperados en el cofre: Garlic Necklace, 2 Small Sapphire, Dwarven Ring
-- Verificar IDs exactos en el OTBM antes de ejecutar

local function triangleTower()
    walk(LEVER_POS,LEVER_POS)

    step("pull lever UID 50023 to open entrance",function()
        assert(mapItem(LEVER_POS,2772),"lever missing or wrong id")
        assert(mapItem(WALL_POS,1270),"wall missing before opening")
        g_game.use(assert(mapItem(LEVER_POS,2772)))
    end,function() return not mapItem(WALL_POS,1270) and mapItem(LEVER_POS,2773)~=nil end,30)

    walk(CHEST_POS,CHEST_POS)

    step("claim Triangle Tower reward",function()
        qaMessages={}
        g_game.use(assert(mapItem(CHEST_POS,CHEST_ID),"chest missing"))
    end,function() return hasMessage("you have found") end,35)

    step("verify second claim is denied",function()
        qaMessages={}
        g_game.use(assert(mapItem(CHEST_POS,CHEST_ID)))
    end,function() return hasMessage("already claimed") end,30)

    step("exit via portal",function()
        g_game.use(assert(mapItem(EXIT_PORTAL,2223),"portal missing"))
    end,function() return at(EXIT_DEST) end,35)
end

qaJobs = {
    {name="Triangle Tower Walker",run=function()
        openBag()
        triangleTower()
    end},
}
