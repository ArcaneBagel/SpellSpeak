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
    selectedCollectionColor = { 0.35, 0.23, 0.10, 1 },
    selectedDialogueColor = { 0.35, 0.23, 0.10, 1 }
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

-- Tracks the selected dialogue entry independently of collection selection.
local selectedDialogueEntryId = nil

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

local collectionHover = collectionButton:CreateTexture(nil, "BACKGROUND")
collectionHover:SetAllPoints(collectionButton)
collectionHover:SetAtlas("Options_List_Hover")
collectionHover:Hide()

local collectionHighlight = collectionButton:CreateTexture(nil, "BACKGROUND")
collectionHighlight:SetAllPoints(collectionButton)
collectionHighlight:SetAtlas("Options_List_Active")
collectionHighlight:Hide()

local dialogueEntriesFrame = CreateFrame("Frame", nil, dialogueStudioFrame)
dialogueEntriesFrame:SetPoint("TOPLEFT", collectionsFrame, "TOPRIGHT", 10, 0)
dialogueEntriesFrame:SetPoint("BOTTOMRIGHT", dialogueStudioFrame, "BOTTOMRIGHT", -10, 10)

local dialogueEntryButton = CreateFrame("Button", nil, dialogueEntriesFrame)
dialogueEntryButton:SetSize(200, 30)
dialogueEntryButton:SetPoint("TOPLEFT", dialogueEntriesFrame, "TOPLEFT", 10, -10)
-- Dialogue remains hidden until its collection is selected.
dialogueEntryButton:Hide()

local dialogueEntryLabel = dialogueEntryButton:CreateFontString(nil,
    "OVERLAY", "GameFontNormal")
dialogueEntryLabel:SetPoint("LEFT", dialogueEntryButton, "LEFT", 10, 0)
dialogueEntryLabel:SetText(dialogueEntry.text)

local dialogueEntryHighlight = dialogueEntryButton:CreateTexture(nil, "BACKGROUND")
dialogueEntryHighlight:SetAllPoints(dialogueEntryButton)
dialogueEntryHighlight:SetColorTexture(unpack(theme.selectedDialogueColor))
dialogueEntryHighlight:Hide()

local dialogueDetailsFrame = CreateFrame("Frame", nil, dialogueStudioFrame, "InsetFrameTemplate")
dialogueDetailsFrame:SetSize(200, 300)
dialogueDetailsFrame:SetPoint("TOPRIGHT", -10, -45)
dialogueDetailsFrame:Hide()

-- Keep displayed dialogue synchronized with the selected collection.
local function updateDialogueVisibility(selectedId)
    if selectedId == dialogueEntry.collectionId then
        dialogueEntryButton:Show()
    else
        dialogueEntryButton:Hide()
    end
end

collectionButton:SetScript("OnClick", function()
    selectedCollectionId = collection.id
    -- Clear the previous dialogue selection when selecting a collection.
    selectedDialogueEntryId = nil
    print("Selected collection: " .. collection.name)
    collectionHighlight:Show()
    dialogueEntryHighlight:Hide()
    updateDialogueVisibility(selectedCollectionId)
end)

collectionButton:SetScript("OnEnter", function()
    collectionHover:Show()
end)
collectionButton:SetScript("OnLeave", function()
    collectionHover:Hide()
end)

dialogueEntryButton:SetScript("OnClick", function()
    selectedDialogueEntryId = dialogueEntry.id
    print("Selected dialogue: " .. dialogueEntry.text)
    dialogueEntryHighlight:Show()
end)