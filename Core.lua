local addonName, addonTable = ...

-- Configuraciones por defecto
local defaultDB = {
    locked = true,
    point = "CENTER",
    relPoint = "CENTER",
    x = 0,
    y = -100,
    minimapAngle = 45,
    minimapHidden = false,
    width = 85,
    height = 48
}

local function FormatTime(timeInSeconds)
    if timeInSeconds >= 60 then
        return string.format("%dm", math.ceil(timeInSeconds / 60))
    else
        return string.format("%d", math.ceil(timeInSeconds))
    end
end

-- ==========================================
-- 1. CREACIÓN DE LA INTERFAZ BÁSICA
-- ==========================================
local UI = CreateFrame("Frame", "TrinketTrackerUI", UIParent)
UI:SetSize(85, 60)
UI:SetMovable(true)
UI:SetResizable(true)
UI:SetMinResize(55, 33)
UI:SetMaxResize(205, 108)

UI.dragOverlay = CreateFrame("Frame", nil, UI)
UI.dragOverlay:SetPoint("TOPLEFT", UI, "TOPLEFT", -10, 10)
UI.dragOverlay:SetPoint("BOTTOMRIGHT", UI, "BOTTOMRIGHT", 10, -10)
UI.dragOverlay:SetBackdrop({
    bgFile = "Interface\\ChatFrame\\ChatFrameBackground",
    edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
    tile = true,
    tileSize = 16,
    edgeSize = 16,
    insets = { left = 4, right = 4, top = 4, bottom = 4 }
})
UI.dragOverlay:SetBackdropColor(0, 0, 0, 0.8)
UI.dragOverlay:SetBackdropBorderColor(1, 0.8, 0, 1)
UI.dragOverlay:SetFrameLevel(UI:GetFrameLevel() + 10)
UI.dragOverlay:Hide()

UI.dragOverlay:EnableMouse(true)
UI.dragOverlay:RegisterForDrag("LeftButton")
UI.dragOverlay:SetScript("OnDragStart", function() UI:StartMoving() end)
UI.dragOverlay:SetScript("OnDragStop", function()
    UI:StopMovingOrSizing()
    local pt, _, rpt, ox, oy = UI:GetPoint()
    TrinketTrackerDB_Char.point = pt
    TrinketTrackerDB_Char.relPoint = rpt
    TrinketTrackerDB_Char.x = ox
    TrinketTrackerDB_Char.y = oy
end)

UI.dragText = UI.dragOverlay:CreateFontString(nil, "OVERLAY", "GameFontNormal")
UI.dragText:SetPoint("CENTER")

local resizeBtn = CreateFrame("Button", nil, UI.dragOverlay)
resizeBtn:SetSize(16, 16)
resizeBtn:SetPoint("BOTTOMRIGHT", UI.dragOverlay, "BOTTOMRIGHT", -4, 4)
resizeBtn:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
resizeBtn:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight")
resizeBtn:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")

resizeBtn:SetScript("OnMouseDown", function(self, button)
    if button == "LeftButton" then UI:StartSizing("BOTTOMRIGHT") end
end)

resizeBtn:SetScript("OnMouseUp", function(self, button)
    UI:StopMovingOrSizing()
    local padding = 5
    local iconSize = (UI:GetWidth() - padding) / 2
    UI:SetHeight(iconSize + 8)
    TrinketTrackerDB_Char.width = UI:GetWidth()
    TrinketTrackerDB_Char.height = UI:GetHeight()
end)

local slots = {}

for i = 1, 2 do
    local slotId = (i == 1) and 13 or 14

    local btn = CreateFrame("Frame", nil, UI)
    btn:SetSize(40, 40)

    btn.icon = btn:CreateTexture(nil, "ARTWORK")
    btn.icon:SetAllPoints()
    btn.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    btn.glow = btn:CreateTexture(nil, "OVERLAY")
    btn.glow:SetPoint("CENTER")
    btn.glow:SetSize(58, 58)
    btn.glow:SetTexture("Interface\\Buttons\\UI-ActionButton-Border")
    btn.glow:SetBlendMode("ADD")
    btn.glow:SetVertexColor(1, 0.8, 0, 1)
    btn.glow:Hide()

    btn.cd = CreateFrame("Cooldown", "TrinketCD_" .. slotId, btn, "CooldownFrameTemplate")
    btn.cd:SetAllPoints()
    btn.cd.noCooldownCount = true

    btn.cdText = btn:CreateFontString(nil, "OVERLAY")
    btn.cdText:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
    btn.cdText:SetPoint("CENTER", 1, 0)

    btn.stacks = btn:CreateFontString(nil, "OVERLAY")
    btn.stacks:SetFont("Fonts\\FRIZQT__.TTF", 14, "OUTLINE")
    btn.stacks:SetPoint("TOP", btn, "BOTTOM", 0, -2)
    btn.stacks:SetTextColor(0, 0.5, 1)

    btn.bar = CreateFrame("StatusBar", nil, btn)
    btn.bar:SetSize(40, 6)
    btn.bar:SetPoint("BOTTOM", btn, "TOP", 0, 2)
    btn.bar:SetStatusBarTexture("Interface\\TargetingFrame\\UI-StatusBar")
    btn.bar:SetStatusBarColor(0, 1, 0)
    btn.bar:Hide()

    btn.bar.bg = btn.bar:CreateTexture(nil, "BACKGROUND")
    btn.bar.bg:SetAllPoints()
    btn.bar.bg:SetTexture(0, 0, 0, 0.6)

    btn.bar.text = btn.bar:CreateFontString(nil, "OVERLAY")
    btn.bar.text:SetFont("Fonts\\FRIZQT__.TTF", 10, "OUTLINE")
    btn.bar.text:SetPoint("CENTER", btn.bar, "CENTER", 0, 1)
    btn.bar.text:SetTextColor(1, 1, 1)

    btn.slotId = slotId
    slots[slotId] = btn
end

UI:SetScript("OnSizeChanged", function(self, width, height)
    local padding = 5
    local iconSize = (width - padding) / 2
    local fontScale = math.max(iconSize / 40, 0.6)
    local visibleCount = 0

    for i = 1, 2 do
        local slotId = (i == 1) and 13 or 14
        local btn = slots[slotId]

        btn:SetSize(iconSize, iconSize)
        btn.glow:SetSize(iconSize * 1.45, iconSize * 1.45)

        btn.cdText:SetFont("Fonts\\FRIZQT__.TTF", 16 * fontScale, "OUTLINE")
        btn.stacks:SetFont("Fonts\\FRIZQT__.TTF", 14 * fontScale, "OUTLINE")
        btn.bar.text:SetFont("Fonts\\FRIZQT__.TTF", 10 * fontScale, "OUTLINE")

        btn.bar:SetSize(iconSize, 6 * fontScale)

        if btn.itemId and not btn.isExcluded then
            btn:ClearAllPoints()
            btn:SetPoint("BOTTOMLEFT", visibleCount * (iconSize + padding), 15)
            visibleCount = visibleCount + 1
        end
    end
end)

-- ==========================================
-- 2. SISTEMA DE DESBLOQUEO / BLOQUEO
-- ==========================================
local function ToggleLock()
    TrinketTrackerDB_Char.locked = not TrinketTrackerDB_Char.locked
    if TrinketTrackerDB_Char.locked then
        UI.dragOverlay:Hide()
        print("|cFF00FFFF[Trinket Tracker]|r Bloqueado.")
    else
        UI.dragOverlay:Show()
        print(
            "|cFF00FFFF[Trinket Tracker]|r Desbloqueado. Usa la esquina dorada inferior derecha para cambiar el tamaño.")
    end
end

-- ==========================================
-- 3. BOTÓN DEL MINIMAPA Y COMANDOS
-- ==========================================
local MinimapButton = CreateFrame("Button", "TrinketTrackerMinimapBtn", Minimap)
MinimapButton:SetSize(32, 32)
MinimapButton:SetFrameStrata("MEDIUM")
MinimapButton:SetFrameLevel(8)

local icon = MinimapButton:CreateTexture(nil, "BACKGROUND")
icon:SetTexture("Interface\\Icons\\INV_Jewelry_Trinket_04")
icon:SetSize(21, 21)
icon:SetPoint("CENTER", MinimapButton, "CENTER", 0, 0)

local border = MinimapButton:CreateTexture(nil, "OVERLAY")
border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
border:SetSize(54, 54)
border:SetPoint("TOPLEFT", MinimapButton, "TOPLEFT", 0, 0)
MinimapButton:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")

local function UpdateMinimapButtonPos()
    local angle = math.rad(TrinketTrackerDB_Char.minimapAngle)
    local x = math.cos(angle) * 80
    local y = math.sin(angle) * 80
    MinimapButton:SetPoint("CENTER", Minimap, "CENTER", x, y)
end

MinimapButton:RegisterForDrag("LeftButton")
MinimapButton:SetScript("OnDragStart", function(self)
    self:LockHighlight()
    self.isDragging = true
    self:SetScript("OnUpdate", function(self)
        local mx, my = Minimap:GetCenter()
        local px, py = GetCursorPosition()
        local scale = Minimap:GetEffectiveScale()
        px, py = px / scale, py / scale
        TrinketTrackerDB_Char.minimapAngle = math.deg(math.atan2(py - my, px - mx))
        UpdateMinimapButtonPos()
    end)
end)

MinimapButton:SetScript("OnDragStop", function(self)
    self:UnlockHighlight()
    self.isDragging = false
    self:SetScript("OnUpdate", nil)
end)

MinimapButton:SetScript("OnClick", function(self, button)
    if self.isDragging then return end
    if button == "LeftButton" then
        ToggleLock()
    elseif button == "RightButton" then
        TrinketTrackerDB_Char.minimapHidden = true
        self:Hide()
        print("|cFF00FFFF[Trinket Tracker]|r Botón oculto. Escribe |cFFFFFF00/trinkets|r para mostrarlo de nuevo.")
    end
end)

MinimapButton:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:SetText("|cFF00FFFFTrinket Tracker|r", 1, 1, 1)
    GameTooltip:AddLine("Clic Izquierdo: Bloquear/Desbloquear.", 0.8, 0.8, 0.8)
    GameTooltip:AddLine("Clic Derecho: Ocultar botón.", 0.8, 0.8, 0.8)
    GameTooltip:Show()
end)
MinimapButton:SetScript("OnLeave", function() GameTooltip:Hide() end)
MinimapButton:RegisterForClicks("LeftButtonUp", "RightButtonUp")

SLASH_TRINKETTRACKER1 = "/trinket"
SLASH_TRINKETTRACKER2 = "/trinkets"
SlashCmdList["TRINKETTRACKER"] = function()
    TrinketTrackerDB_Char.minimapHidden = false
    MinimapButton:Show()
    print("|cFF00FFFF[Trinket Tracker]|r Botón del minimapa restaurado.")
end

-- AQUÍ ESTÁ EL COMANDO TDEBUG QUE FALTABA
SLASH_TRINKETDEBUG1 = "/tdebug"
SlashCmdList["TRINKETDEBUG"] = function()
    print("|cFF00FFFF[Trinket Tracker]|r Diagnóstico de Motor:")
    for i = 13, 14 do
        local itemId = GetInventoryItemID("player", i)
        if itemId then
            local inDB = TrinketTrackerDB[itemId] and "SÍ" or "NO"
            print("Ranura " .. i .. ": Ítem ID " .. itemId .. " -> ¿Está en la Base de Datos?: " .. inDB)
        end
    end
    print("Auras Activas:")
    for i = 1, 40 do
        local name, _, _, count = UnitBuff("player", i)
        if name then
            print("-> '" .. name .. "' | Cargas detectadas: " .. tostring(count))
        end
    end
end

-- ==========================================
-- 4. LÓGICA DEL MOTOR (ICD, BUFOS Y USO)
-- ==========================================
local function CheckBuffMatch(auraName, dbBuffData)
    if not auraName then return false end

    -- Usamos strtrim() que es la función nativa de WoW 3.3.5
    local auraLower = string.lower(strtrim(auraName))

    if type(dbBuffData) == "table" then
        for _, bName in ipairs(dbBuffData) do
            if auraLower == string.lower(strtrim(bName)) then
                return true
            end
        end
    else
        if auraLower == string.lower(strtrim(dbBuffData)) then
            return true
        end
    end
    return false
end

local function UpdateEquipment()
    for slotId, btn in pairs(slots) do
        local itemId = GetInventoryItemID("player", slotId)

        if itemId == 50316 or itemId == 50328 then
            btn.isExcluded = true
            itemId = nil
        else
            btn.isExcluded = false
        end

        if itemId then
            btn.icon:SetTexture(GetItemIcon(itemId))
            btn.itemId = itemId
            btn:Show()
        else
            btn.itemId = nil
            btn:Hide()
        end
    end

    local w, h = UI:GetSize()
    UI:GetScript("OnSizeChanged")(UI, w, h)
end

local function UpdateUseCooldowns()
    for slotId, btn in pairs(slots) do
        if btn.itemId and not btn.isExcluded then
            local start, duration, enable = GetInventoryItemCooldown("player", slotId)
            if start and start > 0 and duration > 1.5 and enable == 1 and not btn.isOnICD then
                btn.cd:SetCooldown(start, duration)
                btn.useCdExpiration = start + duration
            elseif not btn.isOnICD then
                btn.cd:Hide()
                btn.useCdExpiration = 0
            end
        end
    end
end

local function UpdateAuras()
    for slotId, btn in pairs(slots) do
        if not btn.isExcluded then
            btn.stacks:SetText("")
            btn.expirationTime = 0
            btn.buffDuration = 1

            if btn.itemId and TrinketTrackerDB and TrinketTrackerDB[btn.itemId] then
                local dbData = TrinketTrackerDB[btn.itemId]
                local dbBuffs = dbData.buffName

                for i = 1, 40 do
                    local name, _, _, count, _, duration, expirationTime = UnitBuff("player", i)
                    if not name then break end

                    if CheckBuffMatch(name, dbBuffs) then
                        if count and count > 0 then
                            if dbData.stackMultiplier then
                                btn.stacks:SetText(count .. " (" .. (count * dbData.stackMultiplier) .. ")")
                            else
                                btn.stacks:SetText(count)
                            end
                        end

                        if expirationTime and expirationTime > 0 then
                            btn.expirationTime = expirationTime
                            btn.buffDuration = duration
                        end
                    end
                end
            end
        end
    end
end

local function HandleCombatLog(...)
    local timestamp, eventType, sourceGUID, sourceName, sourceFlags, destGUID, destName, destFlags, spellId, spellName = ...

    if eventType == "SPELL_AURA_APPLIED" and destGUID == UnitGUID("player") then
        for slotId, btn in pairs(slots) do
            if btn.itemId and not btn.isExcluded and TrinketTrackerDB and TrinketTrackerDB[btn.itemId] then
                local dbData = TrinketTrackerDB[btn.itemId]
                if CheckBuffMatch(spellName, dbData.buffName) and dbData.icd then
                    btn.cd:SetCooldown(GetTime(), dbData.icd)
                    btn.isOnICD = true
                    btn.icdExpiration = GetTime() + dbData.icd
                end
            end
        end
    end
end

UI:SetScript("OnUpdate", function(self, elapsed)
    local currentTime = GetTime()

    for slotId, btn in pairs(slots) do
        if not btn.isExcluded then
            local isBuffActive = false
            local isOnCD = false
            local cdLeft = 0

            if btn.expirationTime and btn.expirationTime > currentTime then
                isBuffActive = true
                local timeLeft = btn.expirationTime - currentTime

                btn.bar:SetMinMaxValues(0, btn.buffDuration)
                btn.bar:SetValue(timeLeft)

                if timeLeft < 3 then
                    btn.bar.text:SetFormattedText("%.1f", timeLeft)
                else
                    btn.bar.text:SetFormattedText("%d", timeLeft)
                end

                btn.bar:Show()
                btn.glow:Show()
            else
                btn.bar:Hide()
                btn.glow:Hide()
            end

            if btn.isOnICD and btn.icdExpiration and currentTime < btn.icdExpiration then
                isOnCD = true
                cdLeft = btn.icdExpiration - currentTime
            elseif btn.useCdExpiration and currentTime < btn.useCdExpiration then
                isOnCD = true
                cdLeft = btn.useCdExpiration - currentTime
            else
                btn.isOnICD = false
            end

            if isOnCD then
                btn.cdText:SetText(FormatTime(cdLeft))
            else
                btn.cdText:SetText("")
            end

            if not isBuffActive and isOnCD then
                btn.icon:SetDesaturated(true)
                btn.cdText:SetTextColor(1, 1, 1)
            else
                btn.icon:SetDesaturated(false)
                if isOnCD then
                    btn.cdText:SetTextColor(1, 0.8, 0)
                end
            end
        end
    end
end)

-- ==========================================
-- 5. EVENTOS E INICIALIZACIÓN
-- ==========================================
local EventFrame = CreateFrame("Frame")
EventFrame:RegisterEvent("ADDON_LOADED")
EventFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
EventFrame:RegisterEvent("PLAYER_EQUIPMENT_CHANGED")
EventFrame:RegisterEvent("ACTIONBAR_UPDATE_COOLDOWN")
EventFrame:RegisterEvent("UNIT_AURA")
EventFrame:RegisterEvent("COMBAT_LOG_EVENT_UNFILTERED")

EventFrame:SetScript("OnEvent", function(self, event, arg1, ...)
    if event == "ADDON_LOADED" and arg1 == addonName then
        TrinketTrackerDB_Char = TrinketTrackerDB_Char or defaultDB

        for k, v in pairs(defaultDB) do
            if TrinketTrackerDB_Char[k] == nil then
                TrinketTrackerDB_Char[k] = v
            end
        end

        UI:ClearAllPoints()
        UI:SetPoint(TrinketTrackerDB_Char.point, UIParent, TrinketTrackerDB_Char.relPoint, TrinketTrackerDB_Char.x,
            TrinketTrackerDB_Char.y)
        UI:SetSize(TrinketTrackerDB_Char.width, TrinketTrackerDB_Char.height)

        if not TrinketTrackerDB_Char.locked then
            UI.dragOverlay:Show()
        end

        UpdateMinimapButtonPos()
        if TrinketTrackerDB_Char.minimapHidden then
            MinimapButton:Hide()
        end
    elseif event == "PLAYER_ENTERING_WORLD" or event == "PLAYER_EQUIPMENT_CHANGED" then
        UpdateEquipment()
        UpdateUseCooldowns()
        UpdateAuras()
    elseif event == "ACTIONBAR_UPDATE_COOLDOWN" then
        UpdateUseCooldowns()
    elseif event == "UNIT_AURA" then
        if arg1 == "player" then
            UpdateAuras()
        end
    elseif event == "COMBAT_LOG_EVENT_UNFILTERED" then
        HandleCombatLog(arg1, ...)
    end
end)
