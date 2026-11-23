-- Temporary bootstrap for two independent Astra sessions in the local lab.
local role = os.getenv("ASTRA_DUO_ROLE")
local password = os.getenv("ASTRA_DUO_PASSWORD")
if not role or not password then return end
local characters = {druid="Druida Global", knight="Knight Global"}
local name = characters[role]
if not name then return end
local world = "Alkurius Compat Test"

local function log(message)
  g_logger.info("DUO_CHECK " .. role .. " " .. message)
end

local function use(item, target, getStat, label, after)
  local supply = g_game.findItemInContainers(item, -1)
  if not supply then log(label .. " missing_item=" .. item); return end
  local before, count = getStat(), supply:getCount()
  g_game.useWith(supply, target, 0)
  scheduleEvent(function()
    local remain = g_game.findItemInContainers(item, -1)
    log(label .. " before=" .. before .. " after=" .. getStat()
        .. " count_before=" .. count .. " count_after=" .. (remain and remain:getCount() or 0))
    if after then scheduleEvent(after, 600) end
  end, 1600)
end

local function druidTest(attempt)
  local player = g_game.getLocalPlayer()
  if not player or g_game.getWorldName() ~= world then return end
  for _, creature in ipairs(g_map.getSpectators(player:getPosition(), false)) do
    if creature:getName() == characters.knight then
      local function targetHealth() return creature:getHealthPercent() end
      use(3152, creature, targetHealth, "IH_on_knight_hp_pct", function()
        use(3160, creature, targetHealth, "UH_on_knight_hp_pct", function()
          use(238, player, function() return player:getMana() end, "GMP_on_druid_mana")
        end)
      end)
      return
    end
  end
  if attempt < 45 then
    scheduleEvent(function() druidTest(attempt + 1) end, 900)
  else
    log("knight_not_visible")
  end
end

local function knightTest(attempt)
  local player = g_game.getLocalPlayer()
  if not player or g_game.getWorldName() ~= world then return end
  if player:getHealth() > 500 or attempt >= 45 then
    use(238, player, function() return player:getMana() end, "GMP_on_knight_mana", function()
      use(239, player, function() return player:getHealth() end, "GHP_on_knight_hp")
    end)
  else
    scheduleEvent(function() knightTest(attempt + 1) end, 900)
  end
end

scheduleEvent(function()
  g_app.setMaxFps(25)
  log("bootstrap")
  local create = CharacterList.create
  CharacterList.create = function(...)
    create(...)
    scheduleEvent(function()
      for _, character in ipairs(G.characters or {}) do
        if (character.name or character.characterName) == name then
          CharacterList.doLoginExtended({characterName=name, worldName=world,
              worldHost="127.0.0.1", worldPort=7572, vocation=role})
          return
        end
      end
      log("character_missing")
    end, 850)
  end
  local function ready(attempt)
    local player = g_game.getLocalPlayer()
    if not g_game.isOnline() or not player or player:getName() ~= name then
      if attempt < 90 then scheduleEvent(function() ready(attempt + 1) end, 1000) end
      return
    end
    if g_game.getWorldName() ~= world then return end
    log("online " .. name)
    local bag = player:getInventoryItem(3)
    if not bag then log("backpack_missing"); return end
    g_game.open(bag)
    scheduleEvent(function()
      if role == "druid" then druidTest(0) else knightTest(0) end
    end, 2000)
  end
  serverSelector:setCurrentOption("Alkurius Quest Test")
  rememberPasswordBox:setChecked(false)
  rememberEmailBox:setChecked(false)
  EnterGame.doLogin("dual" .. role, password, "", nil, "")
  scheduleEvent(function() ready(0) end, 2000)
end, 2600)
