-- Housing Item Tracker
-- Markiert Items, die für Housing-Crafting benötigt werden

local addonName = "HousingItemTracker"
local HousingItemTracker = CreateFrame("Frame")

-- Lade die Datenbank (wird vom Scraper generiert)
if not HousingItemTrackerDB then
    HousingItemTrackerDB = {
        version = 1,
        items = {
            materials = {},
            decorItems = {},
        },
    }
end

local DB = HousingItemTrackerDB.items

-- Prüft ob ein Item für Housing benötigt wird
local function IsHousingItem(itemId)
    if not itemId then return false end
    return DB.materials[itemId] == true
end

-- Prüft ob ein Item ein Decor-Item ist (optional, für zukünftige Erweiterungen)
local function IsDecorItem(itemId)
    if not itemId then return false end
    return DB.decorItems and DB.decorItems[itemId] ~= nil
end

-- Fügt Tooltip-Text hinzu
local function AddTooltipInfo(tooltip, itemId)
    if not itemId then return end
    
    local isMaterial = IsHousingItem(itemId)
    local isDecor = IsDecorItem(itemId)
    
    if isMaterial or isDecor then
        tooltip:AddLine(" ") -- Leerzeile
        tooltip:AddLine("|cFF00FF00[Housing]|r", 1, 1, 1)
        
        if isMaterial then
            tooltip:AddLine("Benötigt für Housing-Crafting", 0.8, 0.8, 0.8)
        end
        
        if isDecor then
            tooltip:AddLine("Housing Decor-Item", 0.8, 0.8, 0.8)
        end
    end
end

-- Extrahiert Item-ID aus Item-Link
local function GetItemIdFromLink(itemLink)
    if not itemLink then return nil end
    -- Item-Link Format: |cff9d9d9d|Hitem:12345:0:0:0:0:0:0:0:0|h[Item Name]|h|r
    local itemId = itemLink:match("item:(%d+)")
    return itemId and tonumber(itemId) or nil
end

-- Hook für GameTooltip
local function OnTooltipSetItem(tooltip)
    local _, itemLink = tooltip:GetItem()
    if itemLink then
        local itemId = GetItemIdFromLink(itemLink)
        if itemId then
            AddTooltipInfo(tooltip, itemId)
        end
    end
end

-- Hook für ItemRefTooltip (Chat-Links)
local function OnItemRefTooltipSetItem(tooltip)
    local _, itemLink = tooltip:GetItem()
    if itemLink then
        local itemId = GetItemIdFromLink(itemLink)
        if itemId then
            AddTooltipInfo(tooltip, itemId)
        end
    end
end

-- Hook für Bag-Slots (Icon-Markierung)
local function UpdateBagSlotIcon(bag, slot)
    local itemId = C_Container.GetContainerItemID(bag, slot)
    if itemId and IsHousingItem(itemId) then
        -- Erstelle oder zeige Icon
        local button = _G["ContainerFrame" .. (bag + 1) .. "Item" .. slot]
        if button then
            if not button.housingIcon then
                button.housingIcon = button:CreateTexture(nil, "OVERLAY")
                button.housingIcon:SetTexture("Interface\\Icons\\INV_Misc_EngGizmos_19") -- Platzhalter-Icon
                button.housingIcon:SetSize(16, 16)
                button.housingIcon:SetPoint("TOPRIGHT", button, "TOPRIGHT", -2, -2)
                button.housingIcon:SetVertexColor(0, 1, 0, 0.8) -- Grün
            end
            button.housingIcon:Show()
        end
    elseif button and button.housingIcon then
        button.housingIcon:Hide()
    end
end

-- Hook für Inventar-Slots
local function UpdateInventorySlotIcon(slotId)
    local itemId = GetInventoryItemID("player", slotId)
    if itemId and IsHousingItem(itemId) then
        local slotName = GetInventorySlotInfo("INVSLOT_" .. slotId)
        if slotName then
            local button = _G["Character" .. slotName .. "Slot"]
            if button then
                if not button.housingIcon then
                    button.housingIcon = button:CreateTexture(nil, "OVERLAY")
                    button.housingIcon:SetTexture("Interface\\Icons\\INV_Misc_EngGizmos_19")
                    button.housingIcon:SetSize(16, 16)
                    button.housingIcon:SetPoint("TOPRIGHT", button, "TOPRIGHT", -2, -2)
                    button.housingIcon:SetVertexColor(0, 1, 0, 0.8)
                end
                button.housingIcon:Show()
            end
        end
    end
end

-- Event-Handler
HousingItemTracker:RegisterEvent("ADDON_LOADED")
HousingItemTracker:RegisterEvent("BAG_UPDATE")
HousingItemTracker:RegisterEvent("PLAYER_INVENTORY_CHANGED")

HousingItemTracker:SetScript("OnEvent", function(self, event, ...)
    if event == "ADDON_LOADED" and select(1, ...) == addonName then
        -- Hooks für Tooltips
        GameTooltip:HookScript("OnTooltipSetItem", OnTooltipSetItem)
        ItemRefTooltip:HookScript("OnTooltipSetItem", OnItemRefTooltipSetItem)
        
        print("|cFF00FF00Housing Item Tracker|r geladen!")
    elseif event == "BAG_UPDATE" then
        local bag = select(1, ...)
        if bag then
            for slot = 1, C_Container.GetContainerNumSlots(bag) do
                UpdateBagSlotIcon(bag, slot)
            end
        end
    elseif event == "PLAYER_INVENTORY_CHANGED" then
        -- Update alle Inventar-Slots
        for slotId = 1, 19 do
            UpdateInventorySlotIcon(slotId)
        end
    end
end)

-- Hook für Container-Frames (wenn sie geöffnet werden)
local function HookContainerFrames()
    for i = 1, NUM_BAG_FRAMES do
        local frame = _G["ContainerFrame" .. i]
        if frame and not frame.hooked then
            frame:HookScript("OnShow", function()
                local bag = frame:GetID() - 1
                for slot = 1, C_Container.GetContainerNumSlots(bag) do
                    UpdateBagSlotIcon(bag, slot)
                end
            end)
            frame.hooked = true
        end
    end
end

-- Hook Container-Frames nach kurzer Verzögerung
C_Timer.After(1, HookContainerFrames)

