-- Isle of the Mists — Suite de prueba para el Tester Bot
-- Quest: Isle of the Mists (8.60)
-- Script: data/scripts/quests/alkurius/isle_of_the_mists.lua
-- Referencia: https://tibia-wiki.com/8.60/en/quests/Isle_of_the_Mists

local MAINLAND_PORTAL = point(32831,32294,7)  -- stepin, solo druids
local ISLAND_ARRIVAL = point(32858,32336,7)

local function isleOfTheMists()
    walk(MAINLAND_PORTAL,MAINLAND_PORTAL)

    step("enter druid portal",function()
        g_game.use(assert(mapItem(MAINLAND_PORTAL,2223),"portal missing"))
    end,function() return at(ISLAND_ARRIVAL) end,35)

    -- Pendiente: identificar contenedor del libro negro (Client ID 2821) en el OTBM
end

qaJobs = {
    {name="Mists Druid Walker",run=function()
        openBag()
        isleOfTheMists()
    end},
}
