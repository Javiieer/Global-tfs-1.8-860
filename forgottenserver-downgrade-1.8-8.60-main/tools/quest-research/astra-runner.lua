-- Loaded for the research client only. The stock login still negotiates the
-- protocol and supplies the character list before any scout joins the game.
local function researchNext()
  if g_game.isOnline() then return end
  HTTP.getJSON("http://127.0.0.1:8764/next", function(reply, err)
    if err or not reply then return end
    if reply.done then
      g_logger.info("Quest Research: completed")
      return
    end
    if not reply.worker then
      scheduleEvent(researchNext, 2500)
      return
    end
    for _, character in ipairs(G.characters or {}) do
      if (character.name or character.characterName) == reply.worker then
        CharacterList.doLoginExtended({
          characterName=reply.worker, worldName="Alkurius Compat Test",
          worldHost="127.0.0.1", worldPort=7572, vocation="None",
        })
        return
      end
    end
    g_logger.error("Quest Research: scout missing from test character list.")
  end)
end

scheduleEvent(function()
  local password = os.getenv("ASTRA_QUEST_RESEARCH_LOCAL")
  if not password or password == "" then return end
  g_app.setMaxFps(25)
  g_logger.info("Quest Research: bootstrap loaded")
  local create = CharacterList.create
  CharacterList.create = function(...)
    create(...)
    scheduleEvent(researchNext, 1000)
  end
  connect(g_game, {
    onGameEnd=function() scheduleEvent(researchNext, 1600) end,
  })
  serverSelector:setCurrentOption("Alkurius Quest Test")
  rememberPasswordBox:setChecked(false)
  rememberEmailBox:setChecked(false)
  EnterGame.doLogin("questresearch", password, "", nil, "")
end, 2800)
