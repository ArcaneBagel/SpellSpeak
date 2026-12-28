local addonName, addon = ...

-- Use Blizzard's native portrait frame for Codexia's Forever Bronze theme.
local mainFrame = CreateFrame("Frame", nil, UIParent, "PortraitFrameTemplate")
mainFrame:SetFrameStrata("DIALOG")
mainFrame:SetSize(900, 500)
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

local sidebarFrame = CreateFrame("Frame", nil, mainFrame, "InsetFrameTemplate")
sidebarFrame:SetWidth(170)
sidebarFrame:SetPoint("TOPLEFT", mainFrame, "TOPLEFT", 10, -48)
sidebarFrame:SetPoint("BOTTOMLEFT", mainFrame, "BOTTOMLEFT", 10, 8)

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

-- Dialogue Studio is the active page until additional navigation is implemented.
local dialogueStudioHighlight = dialogueStudioButton:CreateTexture(nil, "BACKGROUND")
dialogueStudioHighlight:SetAllPoints(dialogueStudioButton)
dialogueStudioHighlight:SetAtlas("Options_List_Active")

local dialogueStudioHover = dialogueStudioButton:CreateTexture(nil, "BACKGROUND")
dialogueStudioHover:SetAllPoints(dialogueStudioButton)
dialogueStudioHover:SetAtlas("Options_List_Hover")
dialogueStudioHover:Hide()

dialogueStudioButton:SetScript("OnEnter", function()
    dialogueStudioHover:Show()
end)

dialogueStudioButton:SetScript("OnLeave", function()
    dialogueStudioHover:Hide()
end)

local collectionsFrame = CreateFrame("Frame", nil, dialogueStudioFrame,
    "InsetFrameTemplate")
collectionsFrame:SetSize(160, 300)
collectionsFrame:SetPoint("TOPLEFT", dialogueStudioFrame, "TOPLEFT", 10, -45)

local collectionsTitle = collectionsFrame:CreateFontString(nil, "OVERLAY",
    "GameFontNormalLarge")
collectionsTitle:SetPoint("TOPLEFT", collectionsFrame, 15, -15)
collectionsTitle:SetText("Collections")

local collectionButton = CreateFrame("Button", nil, collectionsFrame)
collectionButton:SetSize(130, 30)
collectionButton:SetPoint("TOPLEFT", collectionsTitle, "BOTTOMLEFT", 0, -15)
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

local dialogueDetailsFrame = CreateFrame("Frame", nil, dialogueStudioFrame,
    "InsetFrameTemplate")
dialogueDetailsFrame:SetSize(200, 300)
dialogueDetailsFrame:SetPoint("TOPRIGHT", -10, -45)
dialogueDetailsFrame:Hide()

local dialogueEntriesFrame = CreateFrame("Frame", nil, dialogueStudioFrame,
    "InsetFrameTemplate")
dialogueEntriesFrame:SetPoint("TOPLEFT", collectionsFrame, "TOPRIGHT", 10, 0)
dialogueEntriesFrame:SetPoint("BOTTOMRIGHT", dialogueDetailsFrame, "BOTTOMLEFT", -10, 0)

local dialogueEntriesTitle = dialogueEntriesFrame:CreateFontString(nil, "OVERLAY",
    "GameFontNormalLarge")
dialogueEntriesTitle:SetPoint("TOPLEFT", dialogueEntriesFrame, "TOPLEFT", 15, -15)
dialogueEntriesTitle:SetText("Dialogue Entries")

local dialogueDetailsTitle = dialogueDetailsFrame:CreateFontString(nil, "OVERLAY",
    "GameFontNormalLarge")
dialogueDetailsTitle:SetPoint("TOPLEFT", dialogueDetailsFrame, "TOPLEFT", 15, -15)
dialogueDetailsTitle:SetText("Dialogue Details")

local dialogueDetailsText = dialogueDetailsFrame:CreateFontString(nil, "OVERLAY",
    "GameFontHighlight")
dialogueDetailsText:SetPoint("TOPLEFT", dialogueDetailsTitle, "BOTTOMLEFT", 0, -15)
dialogueDetailsText:SetText(dialogueEntry.text)

local dialogueEntryButton = CreateFrame("Button", nil, dialogueEntriesFrame)
dialogueEntryButton:SetSize(200, 30)
dialogueEntryButton:SetPoint("TOPLEFT", dialogueEntriesTitle, "BOTTOMLEFT", 0, -15)
-- Dialogue remains hidden until its collection is selected.
dialogueEntryButton:Hide()

local dialogueEntryLabel = dialogueEntryButton:CreateFontString(nil,
    "OVERLAY", "GameFontNormal")
dialogueEntryLabel:SetPoint("LEFT", dialogueEntryButton, "LEFT", 10, 0)
dialogueEntryLabel:SetText(dialogueEntry.text)

local dialogueEntryHover = dialogueEntryButton:CreateTexture(nil, "BACKGROUND")
dialogueEntryHover:SetAllPoints(dialogueEntryButton)
dialogueEntryHover:SetAtlas("Options_List_Hover")
dialogueEntryHover:Hide()

local dialogueEntryHighlight = dialogueEntryButton:CreateTexture(nil, "BACKGROUND")
dialogueEntryHighlight:SetAllPoints(dialogueEntryButton)
dialogueEntryHighlight:SetAtlas("Options_List_Active")
dialogueEntryHighlight:Hide()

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
    dialogueDetailsFrame:Hide()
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
    dialogueDetailsFrame:Show()
end)

dialogueEntryButton:SetScript("OnEnter", function()
    dialogueEntryHover:Show()
end)
dialogueEntryButton:SetScript("OnLeave", function()
    dialogueEntryHover:Hide()
end)