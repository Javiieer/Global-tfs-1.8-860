local spellbook = Action()

local function sendSpellbookData(player, itemId)
	local entries = {}
	for _, info in ipairs(player:getInstantSpells()) do
		local spell = Spell(info.words)
		if info.level > 0 and spell and spell:id() > 0 and spell:isEnabled()
			and (not spell:isPremium() or player:isPremium()) then
			local group, secondaryGroup = spell:group()
			entries[#entries + 1] = {
				id = spell:id(),
				name = info.name,
				words = info.words,
				level = info.level,
				magicLevel = info.mlevel,
				mana = info.mana,
				manaPercent = info.manapercent,
				soul = spell:soul(),
				params = info.params,
				requiresPremium = spell:isPremium(),
				automatic = spell:isSelfTarget() and not spell:isAggressive() and not spell:needWeapon() and not spell:isPzLock(),
				group = group,
				secondaryGroup = secondaryGroup,
			}
		end
	end
	table.sort(entries, function(a, b) return a.words < b.words end)
	local data = json.encode({
		version = 1, itemId = itemId, vocation = player:getVocation():getId(), premium = player:isPremium(), spells = entries,
	})
	local opcode = AstraHelper.OPCODES.Spellbook
	local chunkSize = 8000
	if #data <= chunkSize then
		player:sendExtendedOpcode(opcode, data)
		return
	end
	for start = 1, #data, chunkSize do
		local last = math.min(start + chunkSize - 1, #data)
		local part = start == 1 and "S" or (last == #data and "E" or "P")
		player:sendExtendedOpcode(opcode, part .. data:sub(start, last))
	end
end

function spellbook.onUse(player, item, fromPosition, target, toPosition,
                         isHotkey)
	local text = {}
	local spells = {}
	for _, spell in ipairs(player:getInstantSpells()) do
		if spell.level ~= 0 then
			if spell.manapercent > 0 then spell.mana = spell.manapercent .. "%" end
			if spell.params > 0 then spell.words = spell.words .. " para" end
			spells[#spells + 1] = spell
		end
	end

	table.sort(spells, function(a, b) return a.level < b.level end)

	local prevLevel = -1
	for i, spell in ipairs(spells) do
		if prevLevel ~= spell.level then
			if i == 1 then
				text[#text == nil and 1 or #text + 1] = "Spells for Level "
			else
				text[#text + 1] = "\nSpells for Level "
			end
			text[#text + 1] = spell.level .. "\n"
			prevLevel = spell.level
		end
		text[#text + 1] = spell.words .. " - " .. spell.name .. " : " .. spell.mana ..
			                  "\n"
	end

	player:showTextDialog(item:getId(), table.concat(text))
	if player:isUsingAstraClient() then
		sendSpellbookData(player, item:getId())
	end
	return true
end

spellbook:id(3059, 6120, 8072, 8073, 8074, 8075, 8076, 8090)
spellbook:register()
