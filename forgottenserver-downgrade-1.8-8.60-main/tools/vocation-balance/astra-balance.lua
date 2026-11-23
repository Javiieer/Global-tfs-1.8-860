local role = os.getenv("ASTRA_BALANCE_ROLE")
local password = os.getenv("ASTRA_BALANCE_PASSWORD")
local lab = os.getenv("ASTRA_BALANCE_PATH")
if not role or not password or not lab then return end

local names = {sorcerer="Balance Sorcerer", druid="Balance Druid", paladin="Balance Paladin", knight="Balance Knight"}
local name = names[role]
if not name then return end
local world = "Alkurius Compat Test"

local function report(message)
  g_logger.info("BALANCE " .. role .. " " .. message)
end

local function monitor(player)
  local lastCommand, lastHealth
  local allowed = {
    sorcerer = {["exori vis"]=true}, druid = {["exori vis"]=true, ["exura sio"]=true},
    paladin = {["exori san"]=true}, knight = {["exori"]=true},
  }
  local function nextSample()
    if g_game.getLocalPlayer() ~= player or not g_game.isOnline() or g_game.getWorldName() ~= world then return end
    local position = player:getPosition()
    local hp = player:getHealth()
    if hp ~= lastHealth then
      report("hp=" .. hp .. " mana=" .. player:getMana())
      lastHealth = hp
    end
    local file = io.open(lab .. "/" .. role .. ".command", "r")
    local line = file and file:read("*l")
    if file then file:close() end
    if line and lastCommand ~= line then
      lastCommand = line
      local nonce, mode, targetRole, words = line:match("^(%d+) (%a+) (%a+) ?(.*)$")
      local target
      for _, creature in ipairs(g_map.getSpectators(position, false)) do
        if creature:getName() == names[targetRole] then target = creature; break end
      end
      if nonce and mode == "sample" then
        report("sample=" .. nonce .. " hp=" .. hp .. " mana=" .. player:getMana())
      elseif nonce and target and target ~= player and target:getHealthPercent() >= 60 then
        g_game.setSafeFight(false)
        g_game.setFightMode(FightOffensive)
        if mode == "attack" then
          g_game.attack(target)
          scheduleEvent(function() g_game.cancelAttack() end, 1100)
          report("sample=" .. nonce .. " attack=" .. target:getName())
        elseif mode == "cast" and allowed[role][words] then
          if words == "exura sio" then
            g_game.talk(words .. ' "' .. target:getName())
          elseif words == "exori" then
            g_game.talk(words)
          else
            g_game.attack(target)
            scheduleEvent(function() g_game.talk(words); g_game.cancelAttack() end, 100)
          end
          report("sample=" .. nonce .. " cast=" .. words .. " target=" .. target:getName())
        end
      end
    end
    scheduleEvent(nextSample, 300)
  end
  nextSample()
end

scheduleEvent(function()
  g_app.setMaxFps(15)
  report("bootstrap")
  local create = CharacterList.create
  CharacterList.create = function(...)
    create(...)
    scheduleEvent(function()
      for _, character in ipairs(G.characters or {}) do
        if (character.name or character.characterName) == name then
          CharacterList.doLoginExtended({characterName=name, worldName=world, worldHost="127.0.0.1", worldPort=7572, vocation=role})
          return
        end
      end
      report("character_missing")
    end, 850)
  end
  local function ready(attempt)
    local player = g_game.getLocalPlayer()
    if g_game.isOnline() and player and player:getName() == name and g_game.getWorldName() == world then
      local p = player:getPosition()
      report("online name=" .. name .. " level=" .. player:getLevel() .. " position=" .. p.x .. "," .. p.y .. "," .. p.z)
      monitor(player)
    elseif attempt < 90 then
      scheduleEvent(function() ready(attempt + 1) end, 1000)
    end
  end
  serverSelector:setCurrentOption("Alkurius Quest Test")
  rememberPasswordBox:setChecked(false)
  rememberEmailBox:setChecked(false)
  EnterGame.doLogin("balance" .. role, password, "", nil, "")
  scheduleEvent(function() ready(0) end, 2000)
end, 2600)
