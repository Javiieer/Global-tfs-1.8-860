-- Desert Dungeon — Suite de prueba para el Tester Bot
-- Quest: Desert Dungeon Quest (8.60)
-- Script: data/scripts/quests/alkurius/desert_dungeon.lua
-- Requiere: 4 personajes (Sorcerer, Druid, Paladin, Knight), nivel 20+
-- Referencia: https://tibia.fandom.com/wiki/The_Desert_Dungeon_Quest

local RITUAL = {
    {vocation="Sorcerer", stand=point(32677,32089,8), altar=point(32679,32089,8), offering=648, goal=point(32671,32071,8)},
    {vocation="Druid",    stand=point(32669,32089,8), altar=point(32667,32089,8), offering=3585, goal=point(32673,32071,8)},
    {vocation="Paladin",  stand=point(32673,32085,8), altar=point(32673,32083,8), offering=3349, goal=point(32670,32071,8)},
    {vocation="Knight",   stand=point(32673,32093,8), altar=point(32673,32094,8), offering=3264, goal=point(32672,32071,8)},
}

local LEVER_POS = point(32673,32086,8)  -- UID 1912

local function ritualMember(member)
    local stand=member.stand
    local altar=member.altar
    local offering=member.offering
    local goal=member.goal
    step(member.vocation.." stands at ritual tile",function()
        walk(stand,stand)
    end,function() return at(stand) end,35)
    step(member.vocation.." places offering on altar",function()
        assert(mapItem(altar,offering),"offering missing at altar")
        g_game.use(assert(mapItem(altar,offering)))
    end,function() return mapItem(altar,offering)==nil end,30)
    step(member.vocation.." waits for teleport to goal",function()
        scheduleEvent(function() end,1000)
    end,function() return at(goal) end,60)
end

local function activateLever()
    step("activate ritual lever UID 1912",function()
        g_game.use(assert(mapItem(LEVER_POS,2772),"lever missing"))
    end,function() return mapItem(LEVER_POS,2773)~=nil end,30)
end

local function makeRoutine(member)
    return function()
        ritualMember(member)
    end
end

qaJobs = {
    {name="Desert Sorcerer",run=makeRoutine(RITUAL[1])},
    {name="Desert Druid",run=makeRoutine(RITUAL[2])},
    {name="Desert Paladin",run=makeRoutine(RITUAL[3])},
    {name="Desert Knight",run=makeRoutine(RITUAL[4])},
    {name="Desert Lever Activator",run=function()
        walk(LEVER_POS,LEVER_POS)
        activateLever()
    end},
}
