TibiaTales = {
	towerDefencePasswords = { "massacre", "doom", "slaughter", "bunny slippers" },
}

function TibiaTales.registerQuest()
	local quest = Game.createQuest("Tibia Tales", {
		missions = {
			{
				name = "The Exterminator",
				storageId = PlayerStorageKeys.theExterminator,
				startValue = 1,
				endValue = 3,
				description = {
					"Padreia has asked you to poison the slime pool in the sewers of Carlin.",
					"You poisoned the slime pool. Return to Padreia and report your mission.",
					"You helped Padreia save Carlin from the slimes and received her reward.",
				},
			},
			{
				name = "Tower Defence",
				storageId = PlayerStorageKeys.towerDefence,
				startValue = 1,
				endValue = 5,
				description = {
					"Deliver Bunny Bonecrusher's parcel to Thanita in the Femor Hills watchtower.",
					"Burn the straw mat in the goblin caves with a Fire Bug, then defeat the Goblin Leader.",
					"The Goblin Leader is dead. Return to Thanita.",
					"Report Thanita's password to Bunny Bonecrusher.",
					"Bunny Bonecrusher rewarded you with four kinds of elemental arrows.",
				},
			},
			{
				name = "The Ultimate Booze Quest",
				storageId = PlayerStorageKeys.ultimateBoozeQuest,
				startValue = 1,
				endValue = 3,
				description = {
					"Boozer in Venore asked you to bring him a sample of the special dwarvish brown ale from Kazordoon.",
					"You filled the empty beer bottle with dwarvish brown ale. Bring it back to Boozer.",
					"You helped Boozer obtain the dwarvish brown ale and received his reward.",
				},
			},
			{
				name = "Password from Thanita",
				storageId = PlayerStorageKeys.towerDefence,
				startValue = 4,
				endValue = 5,
				description = function(player)
					local password = TibiaTales.towerDefencePasswords[player:getStorageValue(PlayerStorageKeys.towerDefencePassword, 0)]
					return password and "Thanita told you the password: " .. password .. "." or "Ask Thanita to repeat the password."
				end,
			},
		},
	})

	-- The anthology opens when any story starts and only compares started stories.
	function quest:isStarted(player)
		return #self:getMissions(player) > 0
	end

	function quest:isCompleted(player)
		local started = self:getMissions(player)
		for _, mission in ipairs(started) do
			if not mission:isCompleted(player) then return false end
		end
		return #started > 0
	end

	return quest:register()
end
