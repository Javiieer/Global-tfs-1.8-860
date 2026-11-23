local world = "Alkurius Compat Test"
local worker = g_game.getCharacterName()
if g_game.getWorldName() ~= world or not worker:match("^Quest Scout %a+$") then return end

local endpoint = "http://127.0.0.1:8764"
info("Quest Research active for " .. worker)
local busy, done = false, false
local rewardChecks = {
  ["Quest Scout Four"] = {id="four", item=3634, x=32813, y=31964, z=7, reward="silver key"},
  ["Quest Scout Six"] = {id="six", item=2474, x=33327, y=32182, z=7, reward="plate armor"},
  ["Quest Scout One"] = {id="behemoth-armor", item=2472, x=33298, y=31658, z=13, reward="golden armor"},
  ["Quest Scout Two"] = {id="behemoth-shield", item=2472, x=33297, y=31658, z=13, reward="demon shield"},
  ["Quest Scout Three"] = {id="behemoth-bag", item=2472, x=33294, y=31658, z=13, reward="bag"},
  ["Quest Scout Five"] = {id="behemoth-halberd", item=2472, x=33295, y=31658, z=13, reward="guardian halberd"},
  ["Quest Scout Seven"] = {id="demon-boots", item=2472, x=33313, y=31574, z=15, reward="steel boots"},
  ["Quest Scout Eight"] = {id="demon-helmet", item=2472, x=33313, y=31575, z=15, reward="demon helmet"},
  ["Quest Scout Nine"] = {id="demon-shield", item=2472, x=33313, y=31576, z=15, reward="demon shield"},
  ["Quest Scout Ten"] = {id="parchment-key", item=2474, x=33063, y=31624, z=15, reward="a bag"},
}
local currentCheck
local alawarChecks = {
  ["Quest Scout One"] = {id="alawar-pearls", item=2472, x=32105, y=31567, z=9, reward="white pearl"},
  ["Quest Scout Two"] = {id="alawar-broadsword", item=2472, x=32109, y=31567, z=9, reward="broadsword"},
}
local rookChecks = {
  ["Quest Scout Four"] = {id="rook-doublet", item=408, x=32084, y=32181, z=8, reward="doublet"},
  ["Quest Scout Six"] = {id="rook-banana", item=3639, x=32172, y=32169, z=7, reward="banana"},
  ["Quest Scout Seven"] = {id="rook-doublet-walk", item=408, x=32084, y=32181, z=8, reward="doublet"},
  ["Quest Scout Eight"] = {id="rook-present", item=2472, x=32149, y=32105, z=11, reward="backpack"},
  ["Quest Scout One"] = {id="rook-knife", item=2473, x=32102, y=32235, z=8, reward="combat knife"},
  ["Quest Scout Two"] = {id="rook-rapier", item=2473, x=32099, y=32198, z=9, reward="rapier"},
  ["Quest Scout Three"] = {id="rook-notebook", item=2472, x=32171, y=32197, z=7, reward="book"},
}
local caveChecks = {
  ["Quest Scout One"] = {id="cave-chain-armor", item=2472, x=32141, y=32097, z=11, reward="chain armor"},
  ["Quest Scout Two"] = {id="cave-brass-helmet", item=2472, x=32144, y=32096, z=11, reward="brass helmet"},
  ["Quest Scout Three"] = {id="cave-gold-arrows", item=2472, x=32146, y=32097, z=11, reward="bag"},
  ["Quest Scout Five"] = {id="cave-triangle", item=2472, x=32565, y=32119, z=3, reward="bag"},
}
local katanaChecks = {
  ["Quest Scout One"] = {id="katana-key", item=4240, x=32176, y=32132, z=9, reward="silver key"},
  ["Quest Scout Two"] = {id="katana-sword", item=4240, x=32174, y=32149, z=11, reward="katana"},
  ["Quest Scout Three"] = {id="katana-helmet", item=4240, x=32175, y=32145, z=11, reward="viking helmet"},
  ["Quest Scout Five"] = {id="bear-key", item=2472, x=32150, y=32112, z=12, reward="copper key"},
}
local expectedTown, townConfirmed
local supplies = {
  ["Quest Scout Six"] = {item=266, stat="health", id="supply-six"},
  ["Quest Scout Seven"] = {item=238, stat="mana", id="supply-seven"},
  ["Quest Scout Eight"] = {item=3152, stat="health", id="supply-eight"},
  ["Quest Scout Nine"] = {item=3160, stat="health", id="supply-nine"},
}
local gems = {
  ["Quest Scout Six"] = {gem=3029, altar=150},
  ["Quest Scout Seven"] = {gem=3032, altar=158},
  ["Quest Scout Eight"] = {gem=3030, altar=146},
  ["Quest Scout Nine"] = {gem=3033, altar=156},
}

onTextMessage(function(_, text)
  if type(text) == "string" and expectedTown and text:find("You are now a citizen of " .. expectedTown .. ".", 1, true) then
    townConfirmed = true
  end
  if not currentCheck or type(text) ~= "string" then return end
  local message = text:lower()
  if message:find("you have found " .. currentCheck.reward, 1, true) then
    currentCheck.received = true
  elseif message:find("already claimed this reward", 1, true) then
    currentCheck.blocked = true
  end
end)

local function send(job, position, items, interaction, returned, before, after, soulBefore, soulAfter, exchange)
  HTTP.postJSON(endpoint .. "/report", {
    worker=worker, world=world, job=job.id, position={position.x,position.y,position.z},
    items=items, interaction=interaction, returned=returned, before=before, after=after,
    soulBefore=soulBefore, soulAfter=soulAfter, citizenship=townConfirmed == true,
    willieExchange=job.id == "rook-banana" and exchange or nil,
    seymourExchange=job.id == "rook-present" and exchange or nil,
    alDeeExchange=job.id == "rook-pick" and exchange or nil,
    amberExchange=job.id == "rook-notebook" and exchange or nil,
    walkStart=job.walkStart,
  }, function(reply, err)
    busy = false
    if not err and reply and reply.accepted then
      if job.matrix then return end
      done = true
      info("Evidence recorded: " .. job.id .. " (" .. interaction .. ")")
      if not job.walk then g_game.talk("/pos 32955,32052,6") end
      schedule(1100, function()
        if g_game.getWorldName() == world then g_game.safeLogout() end
      end)
    end
  end)
end

local trades = {
  ["rook-banana"] = {npc="Willie", position="32045,32204,7", keyword="banana", give=3587, receive=3426},
  ["rook-present"] = {npc="Seymour", position="32103,32196,7", prelude="present", keyword="box", give=2856, receive=3374, nested=2854},
  ["rook-pick"] = {npc="Al Dee", position="32063,32181,7", keyword="pick", give=3462, receive=3456},
  ["rook-notebook"] = {npc="Amber", position="32103,32183,8", keyword="book", give=2821, receive=3294},
}
local activeTrade
onTalk(function(name, _, _, text)
  if name == activeTrade then info(name .. ": " .. text) end
end)

local function tradeWithNpc(trade, callback)
  local player = g_game.getLocalPlayer()
  local bag = player and player:getInventoryItem(3)
  if not bag then return callback(false) end
  local function hasItem(id)
    if g_game.findItemInContainers(id, -1) then return true end
    for slot = 1, 10 do
      local item = player:getInventoryItem(slot)
      if item and item:getId() == id then return true end
    end
    return false
  end
  g_game.open(bag)
  g_game.talk("/pos " .. trade.position)
  local function beginExchange()
    if not hasItem(trade.give) or hasItem(trade.receive) then
      info("Exchange prerequisites unconfirmed: " .. trade.npc)
      return callback(false)
    end
    local position = player:getPosition()
    local found = false
    for _, creature in ipairs(g_map.getSpectators(position, false)) do
      if creature:getName() == trade.npc then found = true; break end
    end
    if not found then
      info("NPC not visible at " .. position.x .. "," .. position.y .. "," .. position.z .. ": " .. trade.npc)
      return callback(false)
    end
    activeTrade = trade.npc
    g_game.talk("hi")
    local function offer()
      g_game.talkPrivate(11, trade.npc, trade.keyword)
      schedule(1000, function()
        g_game.talkPrivate(11, trade.npc, "yes")
        schedule(1200, function()
          activeTrade = nil
          callback(hasItem(trade.receive) and not hasItem(trade.give))
        end)
      end)
    end
    schedule(1000, function()
      if not trade.prelude then return offer() end
      g_game.talkPrivate(11, trade.npc, trade.prelude)
      schedule(1200, offer)
    end)
  end
  schedule(1300, function()
    if trade.nested and not hasItem(trade.give) then
      local rewardBag = g_game.findItemInContainers(trade.nested, -1)
      if not rewardBag then
        for slot = 1, 10 do
          local item = player:getInventoryItem(slot)
          if slot ~= 3 and item and item:getId() == trade.nested then
            rewardBag = item
            break
          end
        end
      end
      if not rewardBag then
        info("Reward container not visible: " .. trade.npc)
        return callback(false)
      end
      g_game.open(rewardBag)
      return schedule(1500, beginExchange)
    end
    beginExchange()
  end)
end

local function observe(job, retries)
  local player = g_game.getLocalPlayer()
  if not player or g_game.getWorldName() ~= world then return end
  local pos = player:getPosition()
  local arrived = pos.x == job.stand[1] and pos.y == job.stand[2] and pos.z == job.stand[3]
  if not arrived and retries > 0 then
    schedule(500, function() observe(job, retries - 1) end)
    return
  end
  if job.entry then
    if not arrived or not job.exit then return send(job, pos, {}, "not_attempted") end
    g_game.talk("/pos " .. table.concat(job.exit, ","))
    schedule(1100, function()
      if not g_game.getLocalPlayer() then return end
      local back = g_game.getLocalPlayer():getPosition()
      send(job, pos, {}, "not_attempted", {back.x,back.y,back.z})
    end)
    return
  end
  if job.supply then
    local supply = supplies[worker]
    if not supply or job.id ~= supply.id or job.item ~= supply.item or job.supply ~= supply.stat then return end
    local function stat()
      return supply.stat == "mana" and player:getMana() or player:getHealth()
    end
    local before = stat()
    if not arrived then return send(job, pos, {}, "not_attempted", nil, before, before) end
    g_game.useInventoryItemWith(supply.item, player, 0)
    schedule(1500, function()
      if g_game.getLocalPlayer() == player then
        send(job, pos, {}, "not_attempted", nil, before, stat())
      end
    end)
    return
  end
  local items = {}
  local tile = arrived and g_map.getTile({x=job.target[1], y=job.target[2], z=job.target[3]})
  local target
  if tile then
    for _, item in ipairs(tile:getItems()) do
      items[#items + 1] = item:getId()
      if item:getId() == job.item then target = item end
    end
  end
  if job.gem then
    local expected = gems[worker]
    if not expected or expected.gem ~= job.gem or expected.altar ~= job.item then return end
    local mana, soul = player:getMana(), player:getSoul()
    if not target then return send(job, pos, items, "not_attempted", nil, mana, mana, soul, soul) end
    g_game.useInventoryItemWith(job.gem, target, 0)
    schedule(1500, function()
      if g_game.getLocalPlayer() == player then
        send(job, pos, items, "not_attempted", nil, mana, player:getMana(), soul, player:getSoul())
      end
    end)
    return
  end
  if job.id == "rook-pick" and worker == "Quest Scout Nine" then
    local heldAxe = player:getInventoryItem(6)
    if heldAxe and heldAxe:getId() == 3462 then
      return tradeWithNpc(trades[job.id], function(success)
        send(job, pos, items, "loot_already_in_inventory", nil, nil, nil, nil, nil, success)
      end)
    end
    if not target or target:getId() ~= 3462 or pos.x ~= 31974 or pos.y ~= 32220 or pos.z ~= 8
        or heldAxe then
      return send(job, pos, items, "no_confirmation")
    end
    moveToSlot(target, 6, 1)
    return schedule(1000, function()
      if g_game.getLocalPlayer() ~= player then return end
      local axe = player:getInventoryItem(6)
      if not axe or axe:getId() ~= 3462 then return send(job, pos, items, "no_confirmation") end
      tradeWithNpc(trades[job.id], function(success)
        send(job, pos, items, "loot_picked_up", nil, nil, nil, nil, nil, success)
      end)
    end)
  end
  if not job.verify then return send(job, pos, items, "not_attempted") end
  local check = job.id:match("^rook%-") and rookChecks[worker] or rewardChecks[worker]
  if job.id:match("^cave%-") then check = caveChecks[worker] end
  if job.id:match("^alawar%-") then check = alawarChecks[worker] end
  if job.id:match("^katana%-") or job.id == "bear-key" then check = katanaChecks[worker] end
  if not target or not check or job.id ~= check.id or job.item ~= check.item
      or pos.x ~= check.x or pos.y ~= check.y or pos.z ~= check.z
      or job.target[1] ~= check.x or job.target[2] ~= check.y or job.target[3] ~= check.z then
    return send(job, pos, items, "no_confirmation")
  end

  currentCheck = {reward=check.reward}
  g_game.use(target)
  schedule(1500, function()
    if currentCheck.received and not job.repeatOnly then g_game.use(target) end
    schedule(1400, function()
      local outcome = "no_confirmation"
      if currentCheck.received and currentCheck.blocked then
        outcome = "reward_and_repeat_blocked"
      elseif currentCheck.received then
        outcome = "reward_seen"
      elseif currentCheck.blocked then
        outcome = "already_claimed"
      end
      currentCheck = nil
      if job.trade and trades[job.id]
          and (outcome == "reward_and_repeat_blocked" or outcome == "already_claimed") then
        tradeWithNpc(trades[job.id], function(success) send(job, pos, items, outcome, nil, nil, nil, nil, nil, success) end)
      else
        send(job, pos, items, outcome)
      end
    end)
  end)
end

local function walkToDoublet(job)
  local check = rookChecks[worker]
  local player = g_game.getLocalPlayer()
  if not player or not check or check.id ~= "rook-doublet-walk"
      or job.id ~= check.id or job.item ~= check.item or not job.verify
      or not job.stand or not job.target then
    busy = false
    return
  end
  local destination = {x=check.x, y=check.y, z=check.z}
  if job.stand[1] ~= check.x or job.stand[2] ~= check.y or job.stand[3] ~= check.z
      or job.target[1] ~= check.x or job.target[2] ~= check.y or job.target[3] ~= check.z then
    busy = false
    return
  end

  local start = player:getPosition()
  job.walkStart = {start.x,start.y,start.z}
  local distance = math.max(math.abs(start.x - check.x), math.abs(start.y - check.y))
  if start.z ~= check.z or distance == 0 or distance > 12 or player:getHealthPercent() < 50 then
    return send(job, start, {}, "no_confirmation")
  end
  if not autoWalk(destination, 12) then return send(job, start, {}, "no_confirmation") end

  local function arrived(attempt)
    if g_game.getWorldName() ~= world or g_game.getLocalPlayer() ~= player then return end
    local pos = player:getPosition()
    if pos.z ~= check.z or player:getHealthPercent() < 50 or attempt == 0 then
      g_game.stop()
      return send(job, pos, {}, "no_confirmation")
    end
    if pos.x == check.x and pos.y == check.y then return observe(job, 0) end
    schedule(300, function() arrived(attempt - 1) end)
  end
  schedule(300, function() arrived(40) end)
end

local scanner = macro(1000, "Quest Research", function()
  if busy or done then return end
  busy = true
  HTTP.getJSON(endpoint .. "/job?worker=" .. worker:gsub(" ", "%%20"), function(job, err)
    if err or not job or not job.id then
      busy = false
      done = job and job.done or false
      if done and job.matrix then
        g_game.talk("/pos 32955,32052,6")
        schedule(1100, function() g_game.safeLogout() end)
      end
      return
    end
    expectedTown = job.kind == "citizenship" and job.city or nil
    townConfirmed = false
    if job.walk then return walkToDoublet(job) end
    g_game.talk("/pos " .. table.concat(job.entry or job.stand, ","))
    schedule(900, function() observe(job, 5) end)
  end)
end)
scanner.setOn()
