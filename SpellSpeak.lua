local addonName, addon = ...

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

local function selectSpeech(spellConfig)
    if spellConfig.enabled and #spellConfig.speeches > 0 then
        local randomIndex = math.random(1, #spellConfig.speeches)
        local selectedSpeech = spellConfig.speeches[randomIndex]

        return selectedSpeech
    end
end

SLASH_SPELLSPEAK1 = "/spellspeak"
SlashCmdList["SPELLSPEAK"] = function (msg)
    if msg == "speak" then
        local outputSpeech = selectSpeech(spell)

        if outputSpeech then
            print(outputSpeech)
        end
    else
        if addon.MainWindow:IsShown() then
            addon.MainWindow:Hide()
        else
            addon.MainWindow:Show()
        end
    end
end