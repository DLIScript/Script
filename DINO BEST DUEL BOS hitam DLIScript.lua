if not game:IsLoaded() then game.Loaded:Wait() end 
task.wait(0.3)

local P, R, UIS = game:GetService("Players"), game:GetService("RunService"), game:GetService("UserInputService")
local lp = P.LocalPlayer 
local PG = lp:WaitForChild("PlayerGui")
local Backpack = lp:WaitForChild("Backpack")

local YELLOW_ACCENT = Color3.fromRGB(255, 200, 0)
local YELLOW_SOFT = Color3.fromRGB(255, 220, 90)
local BG_DARK = Color3.fromRGB(16, 16, 18)
local BG_HEADER = Color3.fromRGB(24, 23, 20)
local BG_ROW = Color3.fromRGB(26, 25, 22)
local BG_BTN_OFF = Color3.fromRGB(42, 40, 34)
local BG_CHIP = Color3.fromRGB(10, 10, 12)
local TEXT_WHITE = Color3.fromRGB(255, 255, 255)
local TEXT_MUTED = Color3.fromRGB(215, 205, 175)

local function getGuiParent()
    local existingPg = PG:FindFirstChild("DLIScript_Slim")
    if existingPg then existingPg:Destroy() end

    local ok, cg = pcall(function() return game:GetService("CoreGui") end)
    if ok and cg then
        local canUseCore = pcall(function()
            local existing = cg:FindFirstChild("DLIScript_Slim")
            if existing then existing:Destroy() end
            local probe = Instance.new("ScreenGui")
            probe.Name = "DLIScript_Probe"
            probe.Parent = cg
            probe:Destroy()
        end)
        if canUseCore then
            return cg
        end
    end
    return PG
end

local guiParent = getGuiParent()

local SGui = Instance.new("ScreenGui")
SGui.Name = "DLIScript_Slim"
SGui.ResetOnSpawn = false
SGui.DisplayOrder = 999
SGui.Enabled = true
pcall(function() SGui.IgnoreGuiInset = false end)
SGui.Parent = guiParent

local function New(cls, prt, props) 
    local i = Instance.new(cls) 
    for k, v in pairs(props) do
        pcall(function() i[k] = v end)
    end
    if prt then
        i.Parent = prt
    end
    return i 
end

-- Main Frame gaya Climb (bingkai kuning tajam & bersih)
local MF = New("Frame", SGui, {
    BackgroundColor3 = BG_DARK,
    BackgroundTransparency = 0,
    Position = UDim2.new(0.5, -142, 0.5, -154),
    Size = UDim2.new(0, 284, 0, 312),
    Active = true,
    Draggable = true,
    Visible = true,
    ZIndex = 2
})
New("UICorner", MF, {CornerRadius = UDim.new(0, 8)})
New("UIStroke", MF, {Thickness = 1.6, Color = YELLOW_ACCENT, ApplyStrokeMode = "Border"})

local Hd = New("Frame", MF, {
    Size = UDim2.new(1, 0, 0, 34),
    BackgroundColor3 = BG_HEADER,
    BackgroundTransparency = 0,
    BorderSizePixel = 0,
    ZIndex = 3
})
New("UICorner", Hd, {CornerRadius = UDim.new(0, 8)})
New("UIStroke", Hd, {Thickness = 1, Color = Color3.fromRGB(95, 78, 15), ApplyStrokeMode = "Border"})

local Ti = New("TextLabel", Hd, {
    Size = UDim2.new(0, 86, 1, 0),
    Position = UDim2.new(0, 10, 0, 0),
    Text = "DLISCRIPT",
    TextColor3 = YELLOW_ACCENT,
    TextSize = 12,
    Font = Enum.Font.GothamBold,
    BackgroundTransparency = 1,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 4
})

local Ct = New("Frame", MF, {
    Size = UDim2.new(1, 0, 1, -34),
    Position = UDim2.new(0, 0, 0, 34),
    BackgroundTransparency = 1,
    ZIndex = 3
})

local SpF = New("Frame", Hd, {
    Size = UDim2.new(0, 74, 0, 20),
    Position = UDim2.new(0.5, -37, 0.5, -10),
    BackgroundColor3 = BG_CHIP,
    BackgroundTransparency = 0,
    ZIndex = 4
})
New("UICorner", SpF, {CornerRadius = UDim.new(0, 5)})
New("UIStroke", SpF, {Thickness = 1, Color = YELLOW_ACCENT, ApplyStrokeMode = "Border"})

local SpT = New("TextLabel", SpF, {
    Size = UDim2.new(1, 0, 1, 0),
    Text = "0.0 KM/H",
    TextColor3 = YELLOW_SOFT,
    Font = Enum.Font.GothamBold,
    TextSize = 10,
    BackgroundTransparency = 1,
    ZIndex = 5
})

-- Floating Minimize & Quick Speed Button (gaya Climb kuning)
local MI = New("TextButton", SGui, {
    Size = UDim2.new(0, 46, 0, 46),
    Visible = false,
    BackgroundColor3 = BG_DARK,
    BackgroundTransparency = 0,
    Text = "DLI",
    Font = Enum.Font.GothamBold,
    TextColor3 = YELLOW_ACCENT,
    TextSize = 13,
    Draggable = true,
    Active = true,
    ZIndex = 10
})
New("UICorner", MI, {CornerRadius = UDim.new(0, 8)})
New("UIStroke", MI, {Thickness = 1.6, Color = YELLOW_ACCENT})

local RUN = New("TextButton", SGui, {
    Size = UDim2.new(0, 52, 0, 22),
    Visible = false,
    BackgroundColor3 = BG_BTN_OFF,
    BackgroundTransparency = 0,
    Text = "SPD: OFF",
    Font = Enum.Font.GothamBold,
    TextColor3 = TEXT_WHITE,
    TextSize = 9,
    Active = true,
    ZIndex = 10
})
New("UICorner", RUN, {CornerRadius = UDim.new(0, 5)})
local RUNStroke = New("UIStroke", RUN, {Thickness = 1.2, Color = YELLOW_ACCENT})

MI:GetPropertyChangedSignal("Position"):Connect(function()
    RUN.Position = MI.Position + UDim2.new(0, -3, 0, 52)
end)

local function BT(t, bgCol, txtCol, borderCol, p, f) 
    local b = New("TextButton", Hd, {
        Size = UDim2.new(0, 20, 0, 20),
        Position = p,
        BackgroundColor3 = bgCol,
        BackgroundTransparency = 0,
        Text = t,
        TextColor3 = txtCol,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        ZIndex = 5
    }) 
    New("UICorner", b, {CornerRadius = UDim.new(0, 5)})
    New("UIStroke", b, {Thickness = 1, Color = borderCol, ApplyStrokeMode = "Border"})
    b.MouseButton1Click:Connect(f) 
end

BT("✕", Color3.fromRGB(165, 38, 38), TEXT_WHITE, YELLOW_ACCENT, UDim2.new(1, -26, 0, 7), function() SGui:Destroy() end)
BT("—", BG_BTN_OFF, YELLOW_ACCENT, YELLOW_ACCENT, UDim2.new(1, -50, 0, 7), function() 
    MI.Position = MF.Position 
    RUN.Position = MF.Position + UDim2.new(0, -3, 0, 52)
    MF.Visible = false 
    MI.Visible = true
    RUN.Visible = true
end)

local pressTime = 0
MI.MouseButton1Down:Connect(function() pressTime = tick() end)
MI.MouseButton1Up:Connect(function()
    if (tick() - pressTime) < 0.2 then
        MF.Position = MI.Position 
        MI.Visible = false 
        RUN.Visible = false
        MF.Visible = true
    end
end)

local function Row(n, p) 
    local r = New("Frame", Ct, {
        Size = UDim2.new(1, -16, 0, 31),
        Position = p,
        BackgroundColor3 = BG_ROW,
        BackgroundTransparency = 0,
        ZIndex = 4
    }) 
    New("UICorner", r, {CornerRadius = UDim.new(0, 6)})
    New("UIStroke", r, {Thickness = 1, Color = Color3.fromRGB(90, 74, 18), ApplyStrokeMode = "Border"})
    New("TextLabel", r, {
        Size = UDim2.new(0.38, 0, 1, 0),
        Position = UDim2.new(0, 10, 0, 0),
        Text = n,
        TextColor3 = TEXT_WHITE,
        Font = Enum.Font.GothamMedium,
        BackgroundTransparency = 1,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextSize = 11,
        ZIndex = 5
    }) 
    return r 
end

local function makeToggleBtn(parentRow, onToggle)
    local btn = New("TextButton", parentRow, {
        Size = UDim2.new(0, 48, 0, 20),
        Position = UDim2.new(1, -56, 0.5, -10),
        BackgroundColor3 = BG_BTN_OFF,
        BackgroundTransparency = 0,
        Text = "OFF",
        TextColor3 = TEXT_MUTED,
        Font = Enum.Font.GothamBold,
        TextSize = 9,
        ZIndex = 5
    })
    New("UICorner", btn, {CornerRadius = UDim.new(0, 6)})
    local stroke = New("UIStroke", btn, {Thickness = 1.2, Color = YELLOW_ACCENT, ApplyStrokeMode = "Border"})
    btn.MouseButton1Click:Connect(function()
        onToggle(btn, stroke)
    end)
    return btn, stroke
end

local function setToggleVisual(btn, stroke, active)
    btn.Text = active and "ON" or "OFF"
    if active then
        btn.BackgroundColor3 = YELLOW_ACCENT
        btn.TextColor3 = BG_CHIP
        if stroke then stroke.Color = TEXT_WHITE end
    else
        btn.BackgroundColor3 = BG_BTN_OFF
        btn.TextColor3 = TEXT_MUTED
        if stroke then stroke.Color = YELLOW_ACCENT end
    end
end

local activeSliderSetter = nil

local function SliderRow(labelText, pos, initialVal, maxVal, onChange)
    local r = Row(labelText, pos)
    local valLbl = New("TextLabel", r, {
        Size = UDim2.new(0, 56, 1, 0),
        Position = UDim2.new(1, -62, 0, 0),
        Text = tostring(initialVal) .. "/" .. tostring(maxVal),
        TextColor3 = YELLOW_SOFT,
        Font = Enum.Font.GothamBold,
        BackgroundTransparency = 1,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextSize = 10,
        ZIndex = 5
    })

    local track = New("Frame", r, {
        Size = UDim2.new(0, 102, 0, 6),
        Position = UDim2.new(1, -172, 0.5, -3),
        BackgroundColor3 = BG_BTN_OFF,
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ZIndex = 5
    })
    New("UICorner", track, {CornerRadius = UDim.new(1, 0)})
    New("UIStroke", track, {Thickness = 1, Color = Color3.fromRGB(115, 92, 18), ApplyStrokeMode = "Border"})

    local ratio = math.clamp(initialVal / maxVal, 0, 1)
    local fill = New("Frame", track, {
        Size = UDim2.new(ratio, 0, 1, 0),
        BackgroundColor3 = YELLOW_ACCENT,
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ZIndex = 6
    })
    New("UICorner", fill, {CornerRadius = UDim.new(1, 0)})

    local knob = New("Frame", track, {
        Size = UDim2.new(0, 12, 0, 12),
        Position = UDim2.new(ratio, -6, 0.5, -6),
        BackgroundColor3 = TEXT_WHITE,
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ZIndex = 7
    })
    New("UICorner", knob, {CornerRadius = UDim.new(1, 0)})
    New("UIStroke", knob, {Thickness = 1.2, Color = YELLOW_ACCENT})

    local hitBtn = New("TextButton", track, {
        Size = UDim2.new(1, 10, 1, 18),
        Position = UDim2.new(0, -5, 0, -9),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 8
    })

    local function applyX(screenX)
        local absPos = track.AbsolutePosition.X
        local absSize = track.AbsoluteSize.X
        if absSize <= 0 then return end
        local pct = math.clamp((screenX - absPos) / absSize, 0, 1)
        local val = math.floor((pct * maxVal) + 0.5)
        local normPct = val / maxVal
        fill.Size = UDim2.new(normPct, 0, 1, 0)
        knob.Position = UDim2.new(normPct, -6, 0.5, -6)
        valLbl.Text = tostring(val) .. "/" .. tostring(maxVal)
        onChange(val)
    end

    hitBtn.MouseButton1Down:Connect(function(x)
        MF.Draggable = false
        activeSliderSetter = applyX
        applyX(x)
    end)

    return r
end

UIS.InputChanged:Connect(function(input)
    if activeSliderSetter and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        activeSliderSetter(input.Position.X)
    end
end)

UIS.InputEnded:Connect(function(input)
    if activeSliderSetter and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        activeSliderSetter = nil
        MF.Draggable = true
    end
end)

local speedLevel = 3
local defaultRadiusSlider = 200
local maxRadiusSlider = defaultRadiusSlider * 5
local foodRadiusSlider = defaultRadiusSlider
local speedActive, bosAutoActive, duelAutoActive, afkActive, foodAutoActive = false, false, false, false, false
local eggBuffTimer = 0

local function getFoodScanRadius()
    return foodRadiusSlider * 3
end

-- Baris 1: Level Speed (1-20)
local SR = Row("⚡ Level (1-20)", UDim2.new(0, 8, 0, 7))
local VT = New("TextLabel", SR, {
    Size = UDim2.new(0, 30, 0, 20),
    Position = UDim2.new(1, -126, 0.5, -10),
    Text = tostring(speedLevel),
    TextColor3 = YELLOW_ACCENT,
    Font = Enum.Font.GothamBold,
    BackgroundTransparency = 1,
    TextSize = 11,
    ZIndex = 5
})

local function SB(t, x, v)
    local b = New("TextButton", SR, {
        Size = UDim2.new(0, 18, 0, 18),
        Position = UDim2.new(1, x, 0.5, -9),
        Text = t,
        BackgroundColor3 = BG_BTN_OFF,
        BackgroundTransparency = 0,
        TextColor3 = TEXT_WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 9,
        ZIndex = 5
    })
    New("UICorner", b, {CornerRadius = UDim.new(0, 4)})
    New("UIStroke", b, {Thickness = 1, Color = YELLOW_ACCENT, ApplyStrokeMode = "Border"})
    b.MouseButton1Click:Connect(function() 
        speedLevel = math.clamp(speedLevel + v, 1, 20)
        VT.Text = tostring(speedLevel) 
    end)
end
SB("-5", -162, -5) SB("-1", -140, -1) SB("+1", -76, 1) SB("+5", -54, 5)

local function syncRunButtonVisual()
    RUN.Text = speedActive and "SPD: ON" or "SPD: OFF"
    RUN.BackgroundColor3 = speedActive and YELLOW_ACCENT or BG_BTN_OFF
    RUN.TextColor3 = speedActive and BG_CHIP or TEXT_WHITE
    RUNStroke.Color = speedActive and TEXT_WHITE or YELLOW_ACCENT
end

-- Baris 2: Speedhack Toggle
local r2 = Row("Speedhack", UDim2.new(0, 8, 0, 43))
local speedToggleBtn, speedToggleStroke = makeToggleBtn(r2, function(btn, stroke)
    speedActive = not speedActive
    setToggleVisual(btn, stroke, speedActive)
    syncRunButtonVisual()
    RUN.Visible = speedActive
end)

RUN.MouseButton1Click:Connect(function()
    speedActive = not speedActive
    setToggleVisual(speedToggleBtn, speedToggleStroke, speedActive)
    syncRunButtonVisual()
end)

-- Shared Hit State & Input
local bosWasInsideZone = false
local bosNextAllowedHit = 0
local duelWasInsideZone = false
local duelNextAllowedHit = 0
local duelManualClickPauseUntil = 0
local bosVim = nil
pcall(function() bosVim = game:GetService("VirtualInputManager") end)

local function resetBosState()
    bosWasInsideZone = false
    bosNextAllowedHit = 0
end

local function resetDuelState()
    duelWasInsideZone = false
    duelNextAllowedHit = 0
    duelManualClickPauseUntil = 0
end

-- Beri jeda singkat saat user mengklik/tap (termasuk lingkaran DEFEND / SPECIAL) agar Space tidak bentrok
UIS.InputBegan:Connect(function(input, gameProcessed)
    if not duelAutoActive then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        if not gameProcessed then
            duelManualClickPauseUntil = math.max(duelManualClickPauseUntil, tick() + 0.35)
            duelWasInsideZone = false
        end
    end
end)

local function triggerSpacebarInstant()
    if not bosVim then
        pcall(function() bosVim = game:GetService("VirtualInputManager") end)
    end
    if not bosVim then return end
    pcall(function()
        bosVim:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
        task.delay(0.015, function()
            pcall(function()
                bosVim:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
            end)
        end)
    end)
end

-- AUTO BOS: Prioritas kotak merah di dalam kotak hijau vertikal, lalu merah umum, fallback hijau
local function isBossRedZone(obj)
    if obj.BackgroundTransparency >= 0.98 then return false end
    if obj.AbsoluteSize.X <= 0 or obj.AbsoluteSize.Y <= 0 then return false end
    local clr = obj.BackgroundColor3
    local nameLower = obj.Name:lower()
    local isRedColor = (clr.R > 0.38 and clr.G < 0.45 and clr.B < 0.45)
    local isRedName = nameLower:find("red") or nameLower:find("danger") or nameLower:find("hit") or nameLower:find("target")
    return isRedColor or isRedName
end

local function isVerticalGreenRect(obj)
    if obj.BackgroundTransparency >= 0.96 then return false end
    local w, h = obj.AbsoluteSize.X, obj.AbsoluteSize.Y
    if w < 6 or h < 24 then return false end
    if h <= w then return false end
    local clr = obj.BackgroundColor3
    local nameLower = obj.Name:lower()
    local isGreenColor = (clr.G > 0.40 and clr.R < 0.50 and clr.B < 0.50)
    local isGreenName = nameLower:find("green")
    return isGreenColor or isGreenName
end

local function isBossGreenZone(obj)
    if isVerticalGreenRect(obj) then return true end
    if obj.BackgroundTransparency >= 0.96 then return false end
    if obj.AbsoluteSize.X < 2 or obj.AbsoluteSize.Y < 4 then return false end
    local clr = obj.BackgroundColor3
    local nameLower = obj.Name:lower()
    local isGreenColor = (clr.G > 0.45 and clr.R < 0.45 and clr.B < 0.45)
    local isGreenName = nameLower:find("green")
    return isGreenColor or isGreenName
end

local function isBossWhiteLine(subObj, zoneObj, redObj)
    if subObj == zoneObj or (redObj and subObj == redObj) then return false end
    if subObj.BackgroundTransparency >= 0.9 then return false end
    local subClr = subObj.BackgroundColor3
    local isBright = subClr.R > 0.75 and subClr.G > 0.75 and subClr.B > 0.75
    local n = subObj.Name:lower()
    local isThinOrMarker = subObj.AbsoluteSize.X <= 28 or n:find("line") or n:find("bar") or n:find("cursor") or n:find("pointer") or n:find("indicator")
    return isBright and isThinOrMarker
end

local function findBossWhiteLineInScope(scopeRoot, zoneObj, redObj)
    if not scopeRoot then return nil end
    for _, subObj in ipairs(scopeRoot:GetDescendants()) do
        if subObj:IsA("GuiObject") and subObj.Visible and isBossWhiteLine(subObj, zoneObj, redObj) then
            return subObj
        end
    end
    return nil
end

local function findRedInsideContainer(containerObj)
    if not containerObj then return nil end
    for _, child in ipairs(containerObj:GetDescendants()) do
        if child:IsA("GuiObject") and child.Visible and isBossRedZone(child) then
            return child
        end
    end
    if containerObj.Parent then
        for _, sibling in ipairs(containerObj.Parent:GetDescendants()) do
            if sibling:IsA("GuiObject") and sibling.Visible and sibling ~= containerObj and isBossRedZone(sibling) then
                local sx = sibling.AbsolutePosition.X + (sibling.AbsoluteSize.X / 2)
                local sy = sibling.AbsolutePosition.Y + (sibling.AbsoluteSize.Y / 2)
                local gx0, gy0 = containerObj.AbsolutePosition.X - 4, containerObj.AbsolutePosition.Y - 4
                local gx1, gy1 = gx0 + containerObj.AbsoluteSize.X + 8, gy0 + containerObj.AbsoluteSize.Y + 8
                if sx >= gx0 and sx <= gx1 and sy >= gy0 and sy <= gy1 then
                    return sibling
                end
            end
        end
    end
    return nil
end

local function scanVerticalGreenWithRed(gui)
    for _, obj in ipairs(gui:GetDescendants()) do
        if obj:IsA("GuiObject") and obj.Visible and isVerticalGreenRect(obj) then
            local redObj = findRedInsideContainer(obj)
            if redObj then
                local whiteLine = findBossWhiteLineInScope(redObj.Parent, obj, redObj)
                    or findBossWhiteLineInScope(obj, obj, redObj)
                    or findBossWhiteLineInScope(gui, obj, redObj)
                if whiteLine then
                    return redObj, whiteLine, true
                end
            end
        end
    end
    return nil, nil, false
end

local function scanBossZonesInGui(gui, matcherFn)
    for _, obj in ipairs(gui:GetDescendants()) do
        if obj:IsA("GuiObject") and obj.Visible and matcherFn(obj) then
            local whiteLine = findBossWhiteLineInScope(obj.Parent, obj, nil) or findBossWhiteLineInScope(gui, obj, nil)
            if whiteLine then
                return obj, whiteLine
            end
        end
    end
    return nil, nil
end

-- AUTO DUEL: Prioritas kotak merah (termasuk saat menyempit jadi garis vertikal), fallback hijau
local function isDuelRedZone(obj)
    if obj.BackgroundTransparency >= 0.96 then return false end
    if obj.AbsoluteSize.X < 1 or obj.AbsoluteSize.Y < 4 then return false end
    local clr = obj.BackgroundColor3
    local nameLower = obj.Name:lower()
    local isRedColor = (clr.R > 0.48 and clr.G < 0.38 and clr.B < 0.38)
    local isRedName = nameLower:find("red")
    return isRedColor or isRedName
end

local function isDuelGreenZone(obj)
    if obj.BackgroundTransparency >= 0.96 then return false end
    if obj.AbsoluteSize.X < 2 or obj.AbsoluteSize.Y < 4 then return false end
    local clr = obj.BackgroundColor3
    local nameLower = obj.Name:lower()
    local isGreenColor = (clr.G > 0.45 and clr.R < 0.45 and clr.B < 0.45)
    local isGreenName = nameLower:find("green")
    return isGreenColor or isGreenName
end

local function isDuelWhiteLine(subObj, zoneObj)
    if subObj == zoneObj then return false end
    if subObj.BackgroundTransparency >= 0.9 then return false end
    local subClr = subObj.BackgroundColor3
    local isBright = subClr.R > 0.78 and subClr.G > 0.78 and subClr.B > 0.78
    local isThinOrMarker = subObj.AbsoluteSize.X <= 26 or subObj.Name:lower():find("line") or subObj.Name:lower():find("bar") or subObj.Name:lower():find("cursor") or subObj.Name:lower():find("pointer")
    return isBright and isThinOrMarker
end

local function findDuelWhiteLineInScope(scopeRoot, zoneObj)
    if not scopeRoot then return nil end
    for _, subObj in ipairs(scopeRoot:GetDescendants()) do
        if subObj:IsA("GuiObject") and subObj.Visible and isDuelWhiteLine(subObj, zoneObj) then
            return subObj
        end
    end
    return nil
end

local function scanDuelZonesInGui(gui, matcherFn)
    for _, obj in ipairs(gui:GetDescendants()) do
        if obj:IsA("GuiObject") and obj.Visible and matcherFn(obj) then
            local whiteLine = findDuelWhiteLineInScope(obj.Parent, obj) or findDuelWhiteLineInScope(gui, obj)
            if whiteLine then
                return obj, whiteLine
            end
        end
    end
    return nil, nil
end

-- Baris 3: Auto Bos Toggle
local r3 = Row("Auto Bos", UDim2.new(0, 8, 0, 79))
makeToggleBtn(r3, function(btn, stroke)
    bosAutoActive = not bosAutoActive
    if not bosAutoActive then
        resetBosState()
    end
    setToggleVisual(btn, stroke, bosAutoActive)
end)

-- Baris 4: Auto Duel Toggle
local r4 = Row("Auto Duel", UDim2.new(0, 8, 0, 115))
makeToggleBtn(r4, function(btn, stroke)
    duelAutoActive = not duelAutoActive
    if not duelAutoActive then
        resetDuelState()
    end
    setToggleVisual(btn, stroke, duelAutoActive)
end)

-- Baris 5: Anti-AFK Toggle
local r5 = Row("Anti-AFK", UDim2.new(0, 8, 0, 151))
makeToggleBtn(r5, function(btn, stroke)
    afkActive = not afkActive
    setToggleVisual(btn, stroke, afkActive)
end)

-- Baris 6: Auto Food Toggle
local r6 = Row("Auto Food", UDim2.new(0, 8, 0, 187))
makeToggleBtn(r6, function(btn, stroke)
    foodAutoActive = not foodAutoActive
    if not foodAutoActive then
        lockedFood = nil
        lockedTier = 0
    end
    setToggleVisual(btn, stroke, foodAutoActive)
end)

-- Baris 7: Slider Radius
SliderRow("📏 Radius", UDim2.new(0, 8, 0, 223), foodRadiusSlider, maxRadiusSlider, function(val)
    foodRadiusSlider = val
end)

local lockedFood = nil
local lockedTier = 0
local lastFoodEval = 0

local evalInterval = 0.35
local maxFloorDeltaY = 35
local floorClusterRadius = 18
local switchMargin = 10

local FOOD_TIERS = {
    { tier = 6, keys = { "buff speed egg", "buffspeedegg", "speed egg", "speedegg" } },
    { tier = 5, keys = { "huge event egg", "huge event eggs", "hugeeventegg", "hugeeventeggs", "huge event", "hugeevent" } },
    { tier = 4, keys = { "event egg", "event eggs", "eventegg", "eventeggs" } },
    { tier = 3, keys = { "nest egg", "nest eggs", "nestegg", "nesteggs" } },
    { tier = 2, keys = { "egg", "eggs" } },
    { tier = 1, keys = { "meat" } },
}

local function getFoodTier(obj)
    local nameA = obj.Name:lower()
    local nameB = obj.Parent and obj.Parent.Name:lower() or ""

    for _, entry in ipairs(FOOD_TIERS) do
        for _, key in ipairs(entry.keys) do
            if nameA:find(key, 1, true) or nameB:find(key, 1, true) then
                return entry.tier
            end
        end
    end
    return 0
end

local function getFoodPos(item)
    if not item or not item.Parent then return nil end
    if item:IsA("BasePart") then return item.Position end
    if item:IsA("Model") then
        local p = item.PrimaryPart or item:FindFirstChildWhichIsA("BasePart", true)
        return p and p.Position
    end
    return nil
end

local function isValidFood(item, originPos)
    local pos = getFoodPos(item)
    if not pos then return false, 0, nil end
    if math.abs(pos.Y - originPos.Y) > maxFloorDeltaY then return false, 0, nil end

    local tier = getFoodTier(item)
    if tier == 0 then return false, 0, nil end
    return true, tier, pos
end

local function getCharacterDirectionScore(rt, targetPos, originPos)
    local flatOffset = Vector3.new(targetPos.X - originPos.X, 0, targetPos.Z - originPos.Z)
    if flatOffset.Magnitude < 0.01 then return 45 end

    local charLook = rt.CFrame.LookVector
    local charForward = Vector3.new(charLook.X, 0, charLook.Z)
    if charForward.Magnitude < 0.01 then return 0 end

    local forwardDot = charForward.Unit:Dot(flatOffset.Unit)
    if forwardDot > 0.25 then
        return 45
    elseif forwardDot >= -0.35 then
        return 18
    else
        return -25
    end
end

local function findBestFood(rt, originPos)
    local byTier = { [6] = {}, [5] = {}, [4] = {}, [3] = {}, [2] = {}, [1] = {} }
    local allFloorItems = {}
    local activeScanRadius = getFoodScanRadius()

    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Model") or obj:IsA("BasePart") then
            local valid, tier, pos = isValidFood(obj, originPos)
            if valid and pos then
                local flatDist = (Vector3.new(pos.X, originPos.Y, pos.Z) - Vector3.new(originPos.X, originPos.Y, originPos.Z)).Magnitude
                if flatDist <= activeScanRadius then
                    local entry = {
                        item = obj,
                        tier = tier,
                        pos = pos,
                        flatDist = flatDist,
                    }
                    table.insert(allFloorItems, entry)
                    table.insert(byTier[tier], entry)
                end
            end
        end
    end

    for t = 6, 1, -1 do
        local tierList = byTier[t]
        if #tierList > 0 then
            local bestItem, bestDist = nil, math.huge
            local bestScore = -math.huge

            for _, cand in ipairs(tierList) do
                local floorCount = 0
                for _, other in ipairs(allFloorItems) do
                    if other.item ~= cand.item and math.abs(other.pos.Y - cand.pos.Y) <= maxFloorDeltaY then
                        local d = (Vector3.new(other.pos.X, cand.pos.Y, other.pos.Z) - Vector3.new(cand.pos.X, cand.pos.Y, cand.pos.Z)).Magnitude
                        if d <= floorClusterRadius then
                            floorCount = floorCount + 1
                        end
                    end
                end

                local dirScore = getCharacterDirectionScore(rt, cand.pos, originPos)
                local withinTierScore = (floorCount * 80) + dirScore - cand.flatDist
                if withinTierScore > bestScore then
                    bestScore = withinTierScore
                    bestItem = cand.item
                    bestDist = cand.flatDist
                end
            end

            if bestItem then
                return bestItem, t, bestDist
            end
        end
    end

    return nil, 0, math.huge
end

local function stepAutoFood(rt, humanoid)
    if not foodAutoActive or not rt or not humanoid then
        lockedFood = nil
        lockedTier = 0
        return
    end

    local originPos = rt.Position
    local now = tick()

    if lockedFood then
        local valid, curTier, lPos = isValidFood(lockedFood, originPos)
        if not valid or not lPos then
            lockedFood = nil
            lockedTier = 0
        else
            local flatDist = (Vector3.new(lPos.X, originPos.Y, lPos.Z) - Vector3.new(originPos.X, originPos.Y, originPos.Z)).Magnitude
            if flatDist < 2.8 then
                lockedFood = nil
                lockedTier = 0
            else
                lockedTier = curTier
            end
        end
    end

    if (not lockedFood) or (now - lastFoodEval >= evalInterval) then
        lastFoodEval = now
        local candItem, candTier, candDist = findBestFood(rt, originPos)

        if candItem then
            if not lockedFood then
                lockedFood = candItem
                lockedTier = candTier
            elseif candTier > lockedTier then
                lockedFood = candItem
                lockedTier = candTier
            elseif candTier == lockedTier then
                local curPos = getFoodPos(lockedFood)
                local curDist = curPos and (Vector3.new(curPos.X, originPos.Y, curPos.Z) - Vector3.new(originPos.X, originPos.Y, originPos.Z)).Magnitude or math.huge
                if candDist + switchMargin < curDist then
                    lockedFood = candItem
                    lockedTier = candTier
                end
            end
        end
    end

    if lockedFood then
        local targetPos = getFoodPos(lockedFood)
        if targetPos then
            humanoid:MoveTo(Vector3.new(targetPos.X, originPos.Y, targetPos.Z))
        end
    end
end

local lastPos = nil

R.Stepped:Connect(function(dt)
    local c = lp.Character 
    local rt = c and (c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("MeshRootPart") or (c:IsA("Model") and c.PrimaryPart))
    local hum = c and c:FindFirstChildOfClass("Humanoid")
    
    if rt then
        local currentPos = rt.Position
        local currentVelHorizontal = Vector3.new(rt.AssemblyLinearVelocity.X, 0, rt.AssemblyLinearVelocity.Z)
        
        if currentVelHorizontal.Magnitude > 25 and eggBuffTimer <= 0 then
            eggBuffTimer = 20 
        end
        
        if eggBuffTimer > 0 then
            eggBuffTimer = eggBuffTimer - dt
        end
        
        local displaySpeed = speedLevel * 4.0 
        SpT.Text = string.format("%.1f KM/H", speedActive and displaySpeed or (currentVelHorizontal.Magnitude * 0.85))
        
        if speedActive then
            local cam = workspace.CurrentCamera
            local moveDir = Vector3.zero
            
            if not UIS:GetFocusedTextBox() then
                if UIS:IsKeyDown(Enum.KeyCode.W) or UIS:IsKeyDown(Enum.KeyCode.Up) then
                    moveDir = moveDir + cam.CFrame.LookVector
                end
                if UIS:IsKeyDown(Enum.KeyCode.S) or UIS:IsKeyDown(Enum.KeyCode.Down) then
                    moveDir = moveDir - cam.CFrame.LookVector
                end
                if UIS:IsKeyDown(Enum.KeyCode.D) or UIS:IsKeyDown(Enum.KeyCode.Right) then
                    moveDir = moveDir + cam.CFrame.RightVector
                end
                if UIS:IsKeyDown(Enum.KeyCode.A) or UIS:IsKeyDown(Enum.KeyCode.Left) then
                    moveDir = moveDir - cam.CFrame.RightVector
                end
            end
            
            moveDir = Vector3.new(moveDir.X, 0, moveDir.Z)
            
            local exactMultiplier = (speedLevel / 20) * 2.1
            
            if moveDir.Magnitude > 0 then
                local movementStep = moveDir.Unit * exactMultiplier * 0.5
                rt.CFrame = rt.CFrame + movementStep
            elseif lastPos then
                local autoDelta = currentPos - lastPos
                autoDelta = Vector3.new(autoDelta.X, 0, autoDelta.Z)
                if autoDelta.Magnitude > 0.01 and autoDelta.Magnitude < 3.0 then
                    local autoScaleFactor = exactMultiplier * 0.5
                    rt.CFrame = rt.CFrame + (autoDelta * autoScaleFactor)
                end
            end
        end

        stepAutoFood(rt, hum)
        lastPos = rt.Position
    else
        lastPos = nil
        lockedFood = nil
        lockedTier = 0
        SpT.Text = "0.0 KM/H"
    end

    local now = tick()

    -- AUTO BOS: Prioritas kotak merah di dalam kotak hijau vertikal, lalu merah umum, fallback hijau
    if bosAutoActive then
        pcall(function()
            local activeZone, activeLine = nil, nil
            local highSensitivityRed = false

            for _, gui in ipairs(PG:GetChildren()) do
                if gui:IsA("ScreenGui") and gui.Enabled then
                    local z, l, isHighSens = scanVerticalGreenWithRed(gui)
                    if z and l then
                        activeZone, activeLine, highSensitivityRed = z, l, isHighSens
                        break
                    end
                end
            end

            if not activeZone then
                for _, gui in ipairs(PG:GetChildren()) do
                    if gui:IsA("ScreenGui") and gui.Enabled then
                        local z, l = scanBossZonesInGui(gui, isBossRedZone)
                        if z and l then
                            activeZone, activeLine = z, l
                            break
                        end
                    end
                end
            end

            if not activeZone then
                for _, gui in ipairs(PG:GetChildren()) do
                    if gui:IsA("ScreenGui") and gui.Enabled then
                        local z, l = scanBossZonesInGui(gui, isBossGreenZone)
                        if z and l then
                            activeZone, activeLine = z, l
                            break
                        end
                    end
                end
            end

            if activeZone and activeLine then
                local zoneWidth = activeZone.AbsoluteSize.X
                local zoneCenter = activeZone.AbsolutePosition.X + (zoneWidth / 2)
                local thinBonus = (zoneWidth <= 6) and 4 or 0
                local minTol = (highSensitivityRed and 14 or 12) + thinBonus
                local padTol = (highSensitivityRed and 5 or 4) + thinBonus
                local halfTol = math.max(minTol, (zoneWidth / 2) + padTol)
                local lineCenter = activeLine.AbsolutePosition.X + (activeLine.AbsoluteSize.X / 2)

                local isInside = math.abs(lineCenter - zoneCenter) <= halfTol
                if isInside then
                    if (not bosWasInsideZone) and (now >= bosNextAllowedHit) then
                        triggerSpacebarInstant()
                        bosWasInsideZone = true
                        bosNextAllowedHit = now + 0.14
                    end
                else
                    bosWasInsideZone = false
                end
            else
                bosWasInsideZone = false
            end
        end)
    else
        if bosWasInsideZone then
            resetBosState()
        end
    end

    -- AUTO DUEL: Prioritas kotak merah (termasuk saat menyempit jadi garis vertikal), fallback hijau
    if duelAutoActive then
        if now < duelManualClickPauseUntil then
            duelWasInsideZone = false
        else
            pcall(function()
                local activeZone, activeLine = nil, nil

                for _, gui in ipairs(PG:GetChildren()) do
                    if gui:IsA("ScreenGui") and gui.Enabled then
                        local z, l = scanDuelZonesInGui(gui, isDuelRedZone)
                        if z and l then
                            activeZone, activeLine = z, l
                            break
                        end
                    end
                end

                if not activeZone then
                    for _, gui in ipairs(PG:GetChildren()) do
                        if gui:IsA("ScreenGui") and gui.Enabled then
                            local z, l = scanDuelZonesInGui(gui, isDuelGreenZone)
                            if z and l then
                                activeZone, activeLine = z, l
                                break
                            end
                        end
                    end
                end

                if activeZone and activeLine then
                    local zoneCenter = activeZone.AbsolutePosition.X + (activeZone.AbsoluteSize.X / 2)
                    local halfTol = math.max(9, (activeZone.AbsoluteSize.X / 2) + 3)
                    local lineCenter = activeLine.AbsolutePosition.X + (activeLine.AbsoluteSize.X / 2)

                    local isInside = math.abs(lineCenter - zoneCenter) <= halfTol
                    if isInside then
                        if (not duelWasInsideZone) and (now >= duelNextAllowedHit) then
                            triggerSpacebarInstant()
                            duelWasInsideZone = true
                            duelNextAllowedHit = now + 0.14
                        end
                    else
                        duelWasInsideZone = false
                    end
                else
                    duelWasInsideZone = false
                end
            end)
        end
    else
        if duelWasInsideZone or duelManualClickPauseUntil > 0 then
            resetDuelState()
        end
    end
end)

-- Infinite Zoom Out Fix
pcall(function()
    lp.CameraMaxZoomDistance = 999999
    lp.CameraMinZoomDistance = 0.5
end)

-- Anti-AFK Fix (Input angka 1 tiap 10 detik)
local VirtualUser = game:GetService("VirtualUser")
local VirtualInputManager = nil
pcall(function() VirtualInputManager = game:GetService("VirtualInputManager") end)

local function pressKeyOne()
    pcall(function()
        if VirtualInputManager then
            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
            task.wait(0.05)
            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.One, false, game)
        end
    end)
end

lp.Idled:Connect(function()
    if afkActive then
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
        pressKeyOne()
    end
end)

task.spawn(function()
    while task.wait(10) do
        if afkActive then
            pressKeyOne()
        end
    end
end)