describe("TestCompanionsInPresence", function()
	before_each(function()
		newBuild()
	end)

	it("applies Companions in your Presence lines to Companion minions", function()
		for line, expected in pairs({
			["Companions in your Presence have -20% to all Elemental Resistances"] = { name = "ElementalResist", value = -20 },
			["Companions in your Presence have -20% to Chaos Resistance"] = { name = "ChaosResist", value = -20 },
			["Companions in your Presence Gain 20% of Damage as Extra Damage of a random Element"] = { name = "DamageGainAsRandom", value = 20 },
		}) do
			local mods, extra = modLib.parseMod(line)
			assert.is_nil(extra, line)
			assert.are.equals(1, #mods, line)
			assert.are.equals("MinionModifier", mods[1].name, line)
			assert.are.equals(expected.name, mods[1].value.mod.name, line)
			assert.are.equals(expected.value, mods[1].value.mod.value, line)
			assert.are.equals("SkillType", mods[1][1].type, line)
			assert.are.equals(SkillType.CreatesCompanion, mods[1][1].skillType, line)
		end
	end)
end)
