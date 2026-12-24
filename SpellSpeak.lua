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

local function selectSpeech(spellConfig)
    if spellConfig.enabled and #spellConfig.speeches > 0 then
        local randomIndex = math.random(1, #spellConfig.speeches)
        local selectedSpeech = spellConfig.speeches[randomIndex]

        return selectedSpeech
    end
end

local mainFrame = CreateFrame("Frame", nil, UIParent)
mainFrame:SetSize(700, 500)
mainFrame:SetPoint("CENTER")
mainFrame:Hide()

local theme = {
    backgroundColor = { 0.09, 0.075, 0.06, 0.96 },
    titleBarColor = { 0.18, 0.12, 0.07, 1 },
    borderColor = { 0.55, 0.36, 0.16, 1 },
    accentColor = { 0.85, 0.65, 0.30, 1 },
    textColor = { 0.95, 0.89, 0.76, 1 },
    sidebarColor = { 0.12, 0.095, 0.07, 1 }
}

local background = mainFrame:CreateTexture(nil, "BACKGROUND")
background:SetAllPoints(mainFrame)
background:SetColorTexture(unpack(theme.backgroundColor))

local titleBar = mainFrame:CreateTexture(nil, "BORDER")
titleBar:SetPoint("TOPLEFT", mainFrame, "TOPLEFT", 10, -8)
titleBar:SetPoint("TOPRIGHT", mainFrame, "TOPRIGHT", -10, -8)
titleBar:SetHeight(40)
titleBar:SetColorTexture(unpack(theme.titleBarColor))

local titleText = mainFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
titleText:SetPoint("LEFT", titleBar, "LEFT", 16, 0)
titleText:SetText(addonName)
titleText:SetTextColor(unpack(theme.textColor))

local closeButton = CreateFrame("Button", nil, mainFrame)
closeButton:SetSize(32, 32)
closeButton:SetPoint("TOPRIGHT", mainFrame, "TOPRIGHT", -4, -4)
closeButton:SetNormalFontObject("GameFontNormalLarge")
closeButton:SetText("X")
closeButton:SetScript("OnClick", function()
    mainFrame:Hide()
end)

local sidebarFrame = CreateFrame("Frame", nil, mainFrame)
sidebarFrame:SetWidth(170)
sidebarFrame:SetPoint("TOPLEFT", mainFrame, "TOPLEFT", 16, -48)
sidebarFrame:SetPoint("BOTTOMLEFT", mainFrame, "BOTTOMLEFT", 16, 8)

local sidebarTexture = sidebarFrame:CreateTexture(nil, "BACKGROUND")
sidebarTexture:SetAllPoints(sidebarFrame)
sidebarTexture:SetColorTexture(unpack(theme.sidebarColor))

local borderFrame = CreateFrame(
    "Frame",
    nil,
    mainFrame,
    "DialogBorderNoCenterTemplate"
)

borderFrame:SetAllPoints(mainFrame)
borderFrame:SetFrameLevel(mainFrame:GetFrameLevel() + 10)
borderFrame:EnableMouse(false)

SLASH_SPELLSPEAK1 = "/spellspeak"
SlashCmdList["SPELLSPEAK"] = function (msg)
    if msg == "speak" then
        local outputSpeech = selectSpeech(spell)

        if outputSpeech then
            print(outputSpeech)
        end
    else
        if mainFrame:IsShown() then
            mainFrame:Hide()
        else
            mainFrame:Show()
        end
    end
end