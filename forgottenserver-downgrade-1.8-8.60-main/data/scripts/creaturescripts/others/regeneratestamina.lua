local login = CreatureEvent("StaminaRegen")
function login.onLogin(player)
    if not configManager.getBoolean(configKeys.STAMINA_SYSTEM) then
        return true
    end

    local lastLogout = player:getLastLogout()
    local offlineTime = lastLogout ~= 0 and math.min(os.time() - lastLogout, 86400 * 21) or 0
    offlineTime = offlineTime - 600

    local normalRegenSeconds = configManager.getNumber(configKeys.STAMINA_REGEN_MINUTE)
    local premiumRegenSeconds = configManager.getNumber(configKeys.STAMINA_REGEN_PREMIUM)
    if normalRegenSeconds <= 0 or premiumRegenSeconds <= 0 or offlineTime < normalRegenSeconds then
        return true
    end

    local staminaMinutes = player:getStamina()
    local maxNormalStaminaRegen = 2400 - math.min(2400, staminaMinutes)

    local regainStaminaMinutes = offlineTime / normalRegenSeconds
    if regainStaminaMinutes > maxNormalStaminaRegen then
        local happyHourStaminaRegen = (offlineTime - (maxNormalStaminaRegen * normalRegenSeconds)) / premiumRegenSeconds
        staminaMinutes = math.min(2520, math.max(2400, staminaMinutes) + happyHourStaminaRegen)
    else
        staminaMinutes = staminaMinutes + regainStaminaMinutes
    end

    player:setStamina(math.floor(math.max(0, math.min(2520, staminaMinutes))))
    return true
end
login:register()
