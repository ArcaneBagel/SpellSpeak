local addonName = "SpellSpeak"

local function showWelcomeMessage()
    print(addonName .. " loaded successfully!")
end

showWelcomeMessage()

local spell = {
    name = "Summon Voidwalker",
    spellId = 697,
    enabled = true,
    speeches = {
        "Come forth, Jhazlos!",
        "The shadows answer my call!",
        "Rise from the Twisting Nether!"
    }
}

local randomIndex = math.random(1, #spell.speeches)
local selectedSpeech = spell.speeches[randomIndex]

print(spell.name .. " (Spell ID: " .. spell.spellId .. ")")
print(selectedSpeech)
print(#spell.speeches)