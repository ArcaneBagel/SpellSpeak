local addonName, addon = ...

-- Use Blizzard's native portrait frame for Codexia's Forever Bronze theme.
local mainFrame = CreateFrame("Frame", nil, UIParent, "PortraitFrameTemplate")
mainFrame:SetFrameStrata("DIALOG")
mainFrame:SetSize(700, 500)
mainFrame:SetPoint("CENTER")
mainFrame:SetMovable(true)
mainFrame:EnableMouse(true)
mainFrame:RegisterForDrag("LeftButton")
mainFrame.TitleContainer.TitleText:SetText(addonName)
mainFrame:Hide()

mainFrame:SetScript("OnDragStart", function(self)
    self:StartMoving()
end)

mainFrame:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
end)

addon.MainWindow = mainFrame

local theme = {
    sidebarColor = { 0.12, 0.095, 0.07, 1 },
    collectionPanelColor = { 0.13, 0.12, 0.11, 1 },
    selectedCollectionColor = { 0.35, 0.23, 0.10, 1 }
}

local collection = {
    id = "warlock-dialogue",
    name = "Warlock Dialogue"
}

local dialogueEntry = {
    id = "summon-voidwalker-1",
    collectionId = "warlock-dialogue",
    text = "Come forth, Jhazlos!"
}

-- Tracks the selected collection independently of its display name.
local selectedCollectionId = nil

local sidebarFrame = CreateFrame("Frame", nil, mainFrame)
sidebarFrame:SetWidth(170)
sidebarFrame:SetPoint("TOPLEFT", mainFrame, "TOPLEFT", 10, -48)
sidebarFrame:SetPoint("BOTTOMLEFT", mainFrame, "BOTTOMLEFT", 10, 8)

local sidebarTexture = sidebarFrame:CreateTexture(nil, "BACKGROUND")
sidebarTexture:SetAllPoints(sidebarFrame)
sidebarTexture:SetColorTexture(unpack(theme.sidebarColor))

local contentFrame = CreateFrame("Frame", nil, mainFrame)
contentFrame:SetPoint("TOPLEFT", sidebarFrame, "TOPRIGHT", 10, 0)
contentFrame:SetPoint("BOTTOMRIGHT", mainFrame, "BOTTOMRIGHT", -10, 10)

local dialogueStudioFrame = CreateFrame("Frame", nil, contentFrame)
dialogueStudioFrame:SetAllPoints(contentFrame)

local dialogueStudioTitle = dialogueStudioFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
dialogueStudioTitle:SetPoint("TOPLEFT", dialogueStudioFrame, "TOPLEFT", 10, -10)
dialogueStudioTitle:SetText("Dialogue Studio")

local dialogueStudioButton = CreateFrame("Button", nil, sidebarFrame)
dialogueStudioButton:SetSize(150, 32)
dialogueStudioButton:SetPoint("TOPLEFT", sidebarFrame, "TOPLEFT", 0, -10)
dialogueStudioButton:SetNormalFontObject("GameFontNormalLarge")
dialogueStudioButton:SetText("Dialogue Studio")
dialogueStudioButton:SetScript("OnClick", function()
    print("Dialogue Studio clicked!")
end)

local collectionsFrame = CreateFrame("Frame", nil, dialogueStudioFrame)
collectionsFrame:SetSize(160, 300)
collectionsFrame:SetPoint("TOPLEFT", dialogueStudioFrame, "TOPLEFT", 10, -45)

local collectionsTexture = collectionsFrame:CreateTexture(nil, "BACKGROUND")
collectionsTexture:SetAllPoints(collectionsFrame)
collectionsTexture:SetColorTexture(unpack(theme.collectionPanelColor))

local collectionButton = CreateFrame("Button", nil, collectionsFrame)
collectionButton:SetSize(140, 30)
collectionButton:SetPoint("TOPLEFT", collectionsFrame, "TOPLEFT", 10, -5)
collectionButton:SetNormalFontObject("GameFontNormal")
collectionButton:SetText(collection.name)

local collectionHighlight = collectionButton:CreateTexture(nil, "BACKGROUND")
collectionHighlight:SetAllPoints(collectionButton)
collectionHighlight:SetColorTexture(unpack(theme.selectedCollectionColor))
collectionHighlight:Hide()

local dialogueEntriesFrame = CreateFrame("Frame", nil, dialogueStudioFrame)
dialogueEntriesFrame:SetPoint("TOPLEFT", collectionsFrame, "TOPRIGHT", 10, 0)
dialogueEntriesFrame:SetPoint("BOTTOMRIGHT", dialogueStudioFrame, "BOTTOMRIGHT", -10, 10)

local dialogueEntryLabel = dialogueEntriesFrame:CreateFontString(nil,
    "OVERLAY", "GameFontNormal")
dialogueEntryLabel:SetPoint("TOPLEFT", dialogueEntriesFrame, "TOPLEFT", 10, -10)
dialogueEntryLabel:SetText(dialogueEntry.text)
-- Dialogue remains hidden until its collection is selected.
dialogueEntryLabel:Hide()

-- Keep displayed dialogue synchronized with the selected collection.
local function updateDialogueVisibility(selectedId)
    if selectedId == dialogueEntry.collectionId then
        dialogueEntryLabel:Show()
    else
        dialogueEntryLabel:Hide()
    end
end

collectionButton:SetScript("OnClick", function()
    selectedCollectionId = collection.id
    print("Selected collection: ".. collection.name)
    collectionHighlight:Show()
    updateDialogueVisibility(selectedCollectionId)
end)