-- GUI made by RobloxScriDev
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local camera = workspace.CurrentCamera
local uiToggleKey = Enum.KeyCode.M
local minimized = false

-- Destroy previous GUI instance
local GUI_NAME = "Universal GUI"
local existing = playerGui:FindFirstChild(GUI_NAME)
if existing then
    existing:Destroy()
end


local sg = Instance.new("ScreenGui")
sg.Name = GUI_NAME
sg.IgnoreGuiInset = true
sg.ResetOnSpawn = false
sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
sg.DisplayOrder = 999999
sg.Parent = playerGui

-- Main window
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 640, 0, 420)
main.Position = UDim2.new(0.5, -320, 0.5, -210)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
main.BorderSizePixel = 0
main.Active = true
main.Parent = sg

local corner = Instance.new("UICorner", main)
corner.CornerRadius = UDim.new(0, 14)

local stroke = Instance.new("UIStroke", main)
stroke.Thickness = 2
stroke.Color = Color3.fromRGB(0, 210, 255)
stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

local grad = Instance.new("UIGradient", main)
grad.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(26, 26, 32)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 14, 18))
}
grad.Rotation = 90

-- Title bar
local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 44)
titleBar.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
titleBar.BorderSizePixel = 0
titleBar.Parent = main
Instance.new("UICorner", titleBar).CornerRadius = UDim.new(0, 14)

local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, -140, 1, 0)
title.Position = UDim2.new(0, 14, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Universal GUIU"
title.TextColor3 = Color3.fromRGB(220, 235, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = titleBar

local minBtn = Instance.new("TextButton")
minBtn.Name = "Min"
minBtn.Size = UDim2.new(0, 36, 0, 28)
minBtn.Position = UDim2.new(1, -46, 0.5, -14)
minBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
minBtn.Text = "–"
minBtn.TextColor3 = Color3.fromRGB(220, 235, 255)
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 20
minBtn.AutoButtonColor = true
minBtn.Parent = titleBar
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 8)

-- Dragging functionality
local dragging = false
local dragStart = nil
local startPos = nil

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

titleBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement and dragging then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

titleBar.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- Minimize function
local function setMinimized(v)
    minimized = v
    for _, child in ipairs(main:GetChildren()) do
        if child ~= titleBar then
            child.Visible = not minimized
        end
    end
    minBtn.Text = minimized and "+" or "–"
    main.Size = minimized and UDim2.new(0, 320, 0, 44) or UDim2.new(0, 640, 0, 420)
end

-- Tabs
local tabs = Instance.new("Frame")
tabs.Name = "Tabs"
tabs.Size = UDim2.new(1, -20, 0, 36)
tabs.Position = UDim2.new(0, 10, 0, 52)
tabs.BackgroundTransparency = 1
tabs.Parent = main

local tabNames = {"Overlay", "Aimlock", "Hitbox", "Config"}
local tabButtons = {}
local pages = {}

local function makeTabButton(idx, name)
    local b = Instance.new("TextButton")
    b.Name = name
    b.Size = UDim2.new(0, 150, 1, 0)
    b.Position = UDim2.new(0, (idx-1) * 156, 0, 0)
    b.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
    b.Text = name
    b.TextColor3 = Color3.fromRGB(200, 210, 220)
    b.Font = Enum.Font.Gotham
    b.TextSize = 14
    b.AutoButtonColor = true
    b.Parent = tabs
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)
    local s = Instance.new("UIStroke", b)
    s.Thickness = 1
    s.Color = Color3.fromRGB(0, 180, 255)
    return b
end

-- Content holder with scrolling frame
local contentHolder = Instance.new("Frame")
contentHolder.Name = "Content"
contentHolder.Size = UDim2.new(1, -20, 1, -108)
contentHolder.Position = UDim2.new(0, 10, 0, 98)
contentHolder.BackgroundTransparency = 1
contentHolder.Parent = main

local function makePage(name)

    local scrollFrame = Instance.new("ScrollingFrame")
    scrollFrame.Name = name.."Page"
    scrollFrame.Size = UDim2.new(1, 0, 1, 0)
    scrollFrame.BackgroundTransparency = 1
    scrollFrame.Visible = false
    scrollFrame.ScrollBarThickness = 8
    scrollFrame.ScrollBarImageColor3 = Color3.fromRGB(0, 180, 255)
    scrollFrame.CanvasSize = UDim2.new(0, 0, 0, 600)
    scrollFrame.Parent = contentHolder

    local contentFrame = Instance.new("Frame")
    contentFrame.Name = "Content"
    contentFrame.Size = UDim2.new(1, -20, 0, 600)
    contentFrame.BackgroundTransparency = 1
    contentFrame.Parent = scrollFrame
    
    return contentFrame
end

for i, n in ipairs(tabNames) do
    tabButtons[n] = makeTabButton(i, n)
    pages[n] = makePage(n)
end
pages["Overlay"].Parent.Visible = true 

for name, btn in pairs(tabButtons) do
    btn.MouseButton1Click:Connect(function()
        for _, page in pairs(pages) do
            page.Parent.Visible = false
        end
        pages[name].Parent.Visible = true
        for _, button in pairs(tabButtons) do
            button.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
        end
        btn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    end)
end

-- UI helpers
local function makeHeader(parent, text)
    local lbl = Instance.new("TextLabel")
    lbl.BackgroundTransparency = 1
    lbl.TextColor3 = Color3.fromRGB(0, 220, 255)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 18
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Size = UDim2.new(1, -10, 0, 24)
    lbl.Position = UDim2.new(0, 6, 0, 0)
    lbl.Text = text
    lbl.Parent = parent
    return lbl
end

local function makeToggle(parent, label, posY, default)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(0, 260, 0, 30)
    container.Position = UDim2.new(0, 6, 0, posY)
    container.BackgroundTransparency = 1
    container.Parent = parent

    local txt = Instance.new("TextLabel")
    txt.BackgroundTransparency = 1
    txt.Text = label
    txt.TextColor3 = Color3.fromRGB(220, 230, 240)
    txt.Font = Enum.Font.Gotham
    txt.TextSize = 14
    txt.TextXAlignment = Enum.TextXAlignment.Left
    txt.Size = UDim2.new(1, -70, 1, 0)
    txt.Parent = container

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 60, 1, 0)
    btn.Position = UDim2.new(1, -60, 0, 0)
    btn.BackgroundColor3 = default and Color3.fromRGB(0, 170, 120) or Color3.fromRGB(60, 60, 70)
    btn.Text = default and "ON" or "OFF"
    btn.TextColor3 = Color3.fromRGB(240, 240, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 14
    btn.Parent = container
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

    local state = default
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.Text = state and "ON" or "OFF"
        btn.BackgroundColor3 = state and Color3.fromRGB(0,170,120) or Color3.fromRGB(60,60,70)
    end)

    return function() return state end
end

local function makeNumberBox(parent, label, posY, defaultValue)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(0, 280, 0, 32)
    container.Position = UDim2.new(0, 6, 0, posY)
    container.BackgroundTransparency = 1
    container.Parent = parent

    local txt = Instance.new("TextLabel")
    txt.BackgroundTransparency = 1
    txt.Text = label
    txt.TextColor3 = Color3.fromRGB(220, 230, 240)
    txt.Font = Enum.Font.Gotham
    txt.TextSize = 14
    txt.TextXAlignment = Enum.TextXAlignment.Left
    txt.Size = UDim2.new(1, -110, 1, 0)
    txt.Parent = container

    local box = Instance.new("TextBox")
    box.Size = UDim2.new(0, 100, 1, 0)
    box.Position = UDim2.new(1, -100, 0, 0)
    box.BackgroundColor3 = Color3.fromRGB(30, 30, 36)
    box.PlaceholderText = tostring(defaultValue)
    box.Text = tostring(defaultValue)
    box.ClearTextOnFocus = false
    box.TextColor3 = Color3.fromRGB(230, 240, 255)
    box.Font = Enum.Font.Gotham
    box.TextSize = 14
    box.Parent = container
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 8)

    return function()
        local n = tonumber(box.Text)
        return n or tonumber(box.PlaceholderText) or 0
    end
end

-- Update the existing minimize button functionality
minBtn.MouseButton1Click:Connect(function()
    setMinimized(not minimized)
end)

-- Simple global toggle key handler (fixed approach)
local rebindingActive = false

UIS.InputBegan:Connect(function(input, gp)
    if not gp then
        -- Handle key rebinding first
        if rebindingActive then
            uiToggleKey = input.KeyCode
            local configPage = pages["Config"]
            local keyBtn = configPage:FindFirstChild("KeyBindButton")
            if keyBtn then
                keyBtn.Text = uiToggleKey.Name
                keyBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 36)
            end
            rebindingActive = false
            print("UI Toggle Key changed to:", uiToggleKey.Name)
        elseif input.KeyCode == uiToggleKey then
            -- Toggle GUI visibility like the working script
            sg.Enabled = not sg.Enabled
        end
    end
end)

----------------------------------------------------------------
-- Overlay (ESP)
----------------------------------------------------------------
do
    makeHeader(pages["Overlay"], "Overlay Options")
    local overlayEnabled = makeToggle(pages["Overlay"], "Overlay: Master ON/OFF", 36, false)

    local getBox      = makeToggle(pages["Overlay"], "Show Box",           72, false)
    local getNames    = makeToggle(pages["Overlay"], "Show Names",         108, false)
    local getHealth   = makeToggle(pages["Overlay"], "Show Health",        144, false)
    local getDistance = makeToggle(pages["Overlay"], "Show Distance",      180, false)
    local getTracer   = makeToggle(pages["Overlay"], "Show Tracer",        216, false)
    local getSkeleton = makeToggle(pages["Overlay"], "Show Skeleton",      252, false)
    local getHighlight = makeToggle(pages["Overlay"], "Highlight Body",    288, false)

    -- ESP Drawing tables
    local espDrawings = {}
    local espTextDrawings = {}
    local espHealthDrawings = {}
    local espTracerLines = {}
    local skeletonLines = {}
    local highlightInstances = {}

    -- ESP update function
    local function updateESP()
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= Players.LocalPlayer and player.Character and player.Character:FindFirstChild("Head") and player.Character:FindFirstChild("HumanoidRootPart") then
                local char = player.Character
                local head = char.Head
                local root = char.HumanoidRootPart
                local humanoid = char:FindFirstChildOfClass("Humanoid")
                local headPos, headOnScreen = camera:WorldToViewportPoint(head.Position)
                local rootPos, rootOnScreen = camera:WorldToViewportPoint(root.Position)

                if headOnScreen then
                    local height = math.abs(rootPos.Y - headPos.Y) * 1.5
                    local width = height / 2

                    -- Box
                    if getBox() then
                        if not espDrawings[player] then
                            espDrawings[player] = Drawing.new("Square")
                            espDrawings[player].Thickness = 2
                            espDrawings[player].Filled = false
                            espDrawings[player].Color = Color3.fromRGB(255, 0, 0)
                        end
                        espDrawings[player].Size = Vector2.new(width, height)
                        espDrawings[player].Position = Vector2.new(rootPos.X - width/2, rootPos.Y - height/2)
                        espDrawings[player].Visible = true
                    elseif espDrawings[player] then
                        espDrawings[player].Visible = false
                    end

                    -- Name and Distance
                    if getNames() or getDistance() then
                        if not espTextDrawings[player] then
                            espTextDrawings[player] = Drawing.new("Text")
                            espTextDrawings[player].Center = true
                            espTextDrawings[player].Outline = true
                            espTextDrawings[player].Color = Color3.fromRGB(255, 255, 255)
                            espTextDrawings[player].Size = 18
                        end
                        local text = getNames() and player.Name or ""
                        if getDistance() then
                            local distance = math.floor((Players.LocalPlayer.Character.HumanoidRootPart.Position - root.Position).Magnitude)
                            text = text .. (getNames() and " " or "") .. "[" .. distance .. "]"
                        end
                        espTextDrawings[player].Text = text
                        espTextDrawings[player].Position = Vector2.new(rootPos.X, rootPos.Y - height/2 - 20)
                        espTextDrawings[player].Visible = true
                    elseif espTextDrawings[player] then
                        espTextDrawings[player].Visible = false
                    end

                    -- Health
                    if getHealth() and humanoid then
                        if not espHealthDrawings[player] then
                            espHealthDrawings[player] = Drawing.new("Text")
                            espHealthDrawings[player].Center = true
                            espHealthDrawings[player].Outline = true
                            espHealthDrawings[player].Color = Color3.fromRGB(0, 255, 0)
                            espHealthDrawings[player].Size = 18
                        end
                        espHealthDrawings[player].Text = math.floor(humanoid.Health) .. " HP"
                        espHealthDrawings[player].Position = Vector2.new(rootPos.X, rootPos.Y + height/2 + 5)
                        espHealthDrawings[player].Visible = true
                    elseif espHealthDrawings[player] then
                        espHealthDrawings[player].Visible = false
                    end

                    -- Tracer
                    if getTracer() then
                        if not espTracerLines[player] then
                            espTracerLines[player] = Drawing.new("Line")
                            espTracerLines[player].Thickness = 2
                            espTracerLines[player].Color = Color3.fromRGB(255, 0, 0)
                        end
                        espTracerLines[player].From = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y)
                        espTracerLines[player].To = Vector2.new(rootPos.X, rootPos.Y)
                        espTracerLines[player].Visible = true
                    elseif espTracerLines[player] then
                        espTracerLines[player].Visible = false
                    end

                    -- Skeleton (simplified)
                    if getSkeleton() then
                        if not skeletonLines[player] then skeletonLines[player] = {} end
                        local function drawBone(name, part1, part2)
                            if not skeletonLines[player][name] then
                                skeletonLines[player][name] = Drawing.new("Line")
                                skeletonLines[player][name].Thickness = 2
                                skeletonLines[player][name].Color = Color3.fromRGB(255, 255, 255)
                            end
                            local p1, vis1 = camera:WorldToViewportPoint(part1.Position)
                            local p2, vis2 = camera:WorldToViewportPoint(part2.Position)
                            if vis1 and vis2 then
                                skeletonLines[player][name].From = Vector2.new(p1.X, p1.Y)
                                skeletonLines[player][name].To = Vector2.new(p2.X, p2.Y)
                                skeletonLines[player][name].Visible = true
                            else
                                skeletonLines[player][name].Visible = false
                            end
                        end
                        if char:FindFirstChild("UpperTorso") then -- R15
                            drawBone("Spine", char.Head, char.UpperTorso)
                            if char:FindFirstChild("LeftUpperArm") then drawBone("LeftArm", char.LeftUpperArm, char.LeftLowerArm) end
                            if char:FindFirstChild("RightUpperArm") then drawBone("RightArm", char.RightUpperArm, char.RightLowerArm) end
                            if char:FindFirstChild("LeftUpperLeg") then drawBone("LeftLeg", char.LeftUpperLeg, char.LeftLowerLeg) end
                            if char:FindFirstChild("RightUpperLeg") then drawBone("RightLeg", char.RightUpperLeg, char.RightLowerLeg) end
                        end
                    elseif skeletonLines[player] then
                        for _, line in pairs(skeletonLines[player]) do
                            line.Visible = false
                        end
                    end

                    -- Highlight
                    if getHighlight() then
                        if not highlightInstances[player] then
                            highlightInstances[player] = Instance.new("Highlight")
                            highlightInstances[player].FillColor = Color3.fromRGB(255, 0, 0)
                            highlightInstances[player].OutlineColor = Color3.fromRGB(255, 255, 255)
                            highlightInstances[player].FillTransparency = 0.5
                            highlightInstances[player].OutlineTransparency = 0
                            highlightInstances[player].Adornee = player.Character
                            highlightInstances[player].Parent = game.CoreGui
                        end
                        highlightInstances[player].Enabled = true
                    elseif highlightInstances[player] then
                        highlightInstances[player].Enabled = false
                    end
                else
                    -- Hide all ESP elements when player is off screen
                    if espDrawings[player] then espDrawings[player].Visible = false end
                    if espTextDrawings[player] then espTextDrawings[player].Visible = false end
                    if espHealthDrawings[player] then espHealthDrawings[player].Visible = false end
                    if espTracerLines[player] then espTracerLines[player].Visible = false end
                    if skeletonLines[player] then
                        for _, line in pairs(skeletonLines[player]) do
                            line.Visible = false
                        end
                    end
                    if highlightInstances[player] then highlightInstances[player].Enabled = false end
                end
            end
        end
    end

    -- Update ESP every frame
    RunService.RenderStepped:Connect(function()
        if overlayEnabled() then
            updateESP()
        else
            -- Hide all ESP elements when disabled
            for _, drawings in pairs({espDrawings, espTextDrawings, espHealthDrawings, espTracerLines}) do
                for _, drawing in pairs(drawings) do
                    if drawing then drawing.Visible = false end
                end
            end
            for _, skeletonSet in pairs(skeletonLines) do
                for _, line in pairs(skeletonSet) do
                    if line then line.Visible = false end
                end
            end
            for _, highlight in pairs(highlightInstances) do
                if highlight then highlight.Enabled = false end
            end
        end
    end)

    -- Clean up ESP elements when players leave
    Players.PlayerRemoving:Connect(function(player)
        for _, drawingSet in pairs({espDrawings, espTextDrawings, espHealthDrawings, espTracerLines}) do
            if drawingSet[player] then
                drawingSet[player]:Remove()
                drawingSet[player] = nil
            end
        end
        if skeletonLines[player] then
            for _, line in pairs(skeletonLines[player]) do
                line:Remove()
            end
            skeletonLines[player] = nil
        end
        if highlightInstances[player] then
            highlightInstances[player]:Destroy()
            highlightInstances[player] = nil
        end
    end)
end

----------------------------------------------------------------
-- Aimlock
----------------------------------------------------------------
do
    makeHeader(pages["Aimlock"], "Aimlock Options")
    local aimlockEnabled = makeToggle(pages["Aimlock"], "Aimlock: Master ON/OFF", 36, false)
    
    local headKey = Enum.KeyCode.T
    local torsoKey = Enum.KeyCode.Y
    local target = nil
    local aimlockActive = false
    local aimlockPart = "Head"

    local headKeyBtn = Instance.new("TextButton")
    headKeyBtn.Size = UDim2.new(0, 200, 0, 30)
    headKeyBtn.Position = UDim2.new(0, 6, 0, 80)
    headKeyBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    headKeyBtn.Text = "Head Key: " .. headKey.Name
    headKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    headKeyBtn.Font = Enum.Font.Gotham
    headKeyBtn.TextSize = 14
    headKeyBtn.Parent = pages["Aimlock"]
    Instance.new("UICorner", headKeyBtn).CornerRadius = UDim.new(0, 8)

    local torsoKeyBtn = Instance.new("TextButton")
    torsoKeyBtn.Size = UDim2.new(0, 200, 0, 30)
    torsoKeyBtn.Position = UDim2.new(0, 6, 0, 120)
    torsoKeyBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    torsoKeyBtn.Text = "Torso Key: " .. torsoKey.Name
    torsoKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    torsoKeyBtn.Font = Enum.Font.Gotham
    torsoKeyBtn.TextSize = 14
    torsoKeyBtn.Parent = pages["Aimlock"]
    Instance.new("UICorner", torsoKeyBtn).CornerRadius = UDim.new(0, 8)

    local function updateAimlock()
        if aimlockEnabled() and aimlockActive and target and target.Character and target.Character:FindFirstChild(aimlockPart) then
            local targetPos = target.Character[aimlockPart].Position
            camera.CFrame = CFrame.new(camera.CFrame.Position, targetPos)
        end
    end

    local function setAimlockKey(keyType)
        local button = keyType == "Head" and headKeyBtn or torsoKeyBtn
        button.Text = keyType .. " Key: Press a key..."
        
        local connection
        connection = UIS.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Keyboard then
                if keyType == "Head" then
                    headKey = input.KeyCode
                    button.Text = "Head Key: " .. input.KeyCode.Name
                else
                    torsoKey = input.KeyCode
                    button.Text = "Torso Key: " .. input.KeyCode.Name
                end
                connection:Disconnect()
            end
        end)
    end

    headKeyBtn.MouseButton1Click:Connect(function()
        setAimlockKey("Head")
    end)

    torsoKeyBtn.MouseButton1Click:Connect(function()
        setAimlockKey("Torso")
    end)

    local function toggleAimlock(key)
        if not aimlockActive then
            local closestPlayer = nil
            local shortestDistance = math.huge
            local mousePos = UIS:GetMouseLocation()
            aimlockPart = key == headKey and "Head" or "HumanoidRootPart"
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= Players.LocalPlayer and player.Character and player.Character:FindFirstChild(aimlockPart) then
                    local part = player.Character[aimlockPart]
                    local screenPos, onScreen = camera:WorldToViewportPoint(part.Position)
                    if onScreen then
                        local dist = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
                        if dist < shortestDistance then
                            shortestDistance = dist
                            closestPlayer = player
                        end
                    end
                end
            end
            target = closestPlayer
            aimlockActive = target ~= nil
        else
            aimlockActive = false
            target = nil
        end
    end

    UIS.InputBegan:Connect(function(input, gp)
        if not gp and aimlockEnabled() then
            if input.KeyCode == headKey or input.KeyCode == torsoKey then
                toggleAimlock(input.KeyCode)
            end
        end
    end)

    RunService.RenderStepped:Connect(updateAimlock)
end

----------------------------------------------------------------
-- Hitbox (HBE - Hitbox Expander)
----------------------------------------------------------------
do
    makeHeader(pages["Hitbox"], "Hitbox Expander (HBE)")
    
    -- All toggles default to OFF (false)
    local hbeEnabled = makeToggle(pages["Hitbox"], "HBE: Master ON/OFF", 36, false)
    local headEnabled = makeToggle(pages["Hitbox"], "Head Hitbox", 72, false)
    local torsoEnabled = makeToggle(pages["Hitbox"], "Torso Hitbox", 108, false)
    local armsEnabled = makeToggle(pages["Hitbox"], "Arms Hitbox", 144, false)
    local legsEnabled = makeToggle(pages["Hitbox"], "Legs Hitbox", 180, false)

    -- Size controls with default values
    local headSize  = makeNumberBox(pages["Hitbox"], "Head Size",  216,  2.0)
    local torsoSize = makeNumberBox(pages["Hitbox"], "Torso Size", 252, 2.5)
    local armsSize  = makeNumberBox(pages["Hitbox"], "Arms Size",  288, 1.5)
    local legsSize  = makeNumberBox(pages["Hitbox"], "Legs Size",  324, 1.5)

    -- Refresh/Reinject HBE button
    local refreshBtn = Instance.new("TextButton")
    refreshBtn.Name = "RefreshHBE"
    refreshBtn.Size = UDim2.new(0, 200, 0, 35)
    refreshBtn.Position = UDim2.new(0, 6, 0, 370)
    refreshBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 120)
    refreshBtn.Text = "Refresh HBE"
    refreshBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    refreshBtn.Font = Enum.Font.GothamBold
    refreshBtn.TextSize = 16
    refreshBtn.Parent = pages["Hitbox"]
    Instance.new("UICorner", refreshBtn).CornerRadius = UDim.new(0, 10)

    local statusLbl = Instance.new("TextLabel")
    statusLbl.Name = "Status"
    statusLbl.BackgroundTransparency = 1
    statusLbl.TextColor3 = Color3.fromRGB(180, 180, 180)
    statusLbl.Font = Enum.Font.Gotham
    statusLbl.TextSize = 12
    statusLbl.TextXAlignment = Enum.TextXAlignment.Left
    statusLbl.Text = "HBE Ready (All OFF by default)"
    statusLbl.Position = UDim2.new(0, 6, 0, 410)
    statusLbl.Size = UDim2.new(1, -12, 0, 20)
    statusLbl.Parent = pages["Hitbox"]

    local originalSizes = {}
    local hbeActive = {}

    local function restoreOriginalSizes(player)
        if originalSizes[player] and hbeActive[player] then
            for part, originalSize in pairs(originalSizes[player]) do
                if part.Parent then
                    part.Size = originalSize
                    part.Transparency = 0
                end
            end
            hbeActive[player] = false
        end
    end

    local function applyHitboxExpansion(player)
        if not player.Character then return end
        
        local character = player.Character
        if not originalSizes[player] then
            originalSizes[player] = {}
        end
        
        for _, part in pairs(character:GetChildren()) do
            if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                if not originalSizes[player][part] then
                    originalSizes[player][part] = part.Size
                end
            end
        end
        
        for _, part in pairs(character:GetChildren()) do
            if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                local shouldExpand = false
                local newSize = part.Size
                
                if part.Name == "Head" and headEnabled() then
                    newSize = Vector3.new(headSize(), headSize(), headSize())
                    shouldExpand = true
                elseif (part.Name:find("Torso") or part.Name:find("UpperTorso") or part.Name:find("LowerTorso")) and torsoEnabled() then
                    newSize = Vector3.new(torsoSize(), torsoSize(), torsoSize())
                    shouldExpand = true
                elseif part.Name:find("Arm") and armsEnabled() then
                    newSize = Vector3.new(armsSize(), armsSize(), armsSize())
                    shouldExpand = true
                elseif part.Name:find("Leg") and legsEnabled() then
                    newSize = Vector3.new(legsSize(), legsSize(), legsSize())
                    shouldExpand = true
                end
                if shouldExpand then
                    part.Size = newSize
                    part.Transparency = 0.5
                else
                    if originalSizes[player][part] then
                        part.Size = originalSizes[player][part]
                        part.Transparency = 0
                    end
                end
            end
        end
        hbeActive[player] = true
    end

    -- Main HBE update function
    local function updateHBE()
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= Players.LocalPlayer and player.Character then
                if hbeEnabled() then
                    applyHitboxExpansion(player)
                else
                    restoreOriginalSizes(player)
                end
            end
        end
    end

    refreshBtn.MouseButton1Click:Connect(function()
        refreshBtn.Text = "Refreshing..."
        refreshBtn.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
        statusLbl.Text = "Reinjecting HBE system..."
        statusLbl.TextColor3 = Color3.fromRGB(255, 255, 100)
        originalSizes = {}
        hbeActive = {}
        updateHBE()
        task.wait(0.5)
        refreshBtn.Text = "Refreshed!"
        refreshBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
        statusLbl.Text = "HBE system reinjected successfully!"
        statusLbl.TextColor3 = Color3.fromRGB(100, 255, 100)
        task.wait(2)
        refreshBtn.Text = "Refresh HBE"
        refreshBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 120)
        statusLbl.Text = "HBE Ready"
        statusLbl.TextColor3 = Color3.fromRGB(180, 180, 180)
    end)

    RunService.Heartbeat:Connect(updateHBE)

    Players.PlayerRemoving:Connect(function(player)
        originalSizes[player] = nil
        hbeActive[player] = nil
    end)
end

----------------------------------------------------------------
-- Config: GUI key rebind and settings
----------------------------------------------------------------
do
    makeHeader(pages["Config"], "Configuration")

    local keyLbl = Instance.new("TextLabel")
    keyLbl.BackgroundTransparency = 1
    keyLbl.TextColor3 = Color3.fromRGB(220, 230, 240)
    keyLbl.Font = Enum.Font.Gotham
    keyLbl.TextSize = 14
    keyLbl.TextXAlignment = Enum.TextXAlignment.Left
    keyLbl.Text = "Toggle GUI Key:"
    keyLbl.Position = UDim2.new(0, 6, 0, 36)
    keyLbl.Size = UDim2.new(0, 120, 0, 24)
    keyLbl.Parent = pages["Config"]

    local keyBtn = Instance.new("TextButton")
    keyBtn.Name = "KeyBindButton"
    keyBtn.Size = UDim2.new(0, 120, 0, 28)
    keyBtn.Position = UDim2.new(0, 130, 0, 34)
    keyBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 36)
    keyBtn.TextColor3 = Color3.fromRGB(230, 240, 255)
    keyBtn.Font = Enum.Font.GothamBold
    keyBtn.TextSize = 14
    keyBtn.Text = uiToggleKey.Name
    keyBtn.Parent = pages["Config"]
    Instance.new("UICorner", keyBtn).CornerRadius = UDim.new(0, 8)

    -- Info labels
    local infoLbl1 = Instance.new("TextLabel")
    infoLbl1.BackgroundTransparency = 1
    infoLbl1.TextColor3 = Color3.fromRGB(180, 190, 200)
    infoLbl1.Font = Enum.Font.Gotham
    infoLbl1.TextSize = 12
    infoLbl1.TextXAlignment = Enum.TextXAlignment.Left
    infoLbl1.Text = "• Drag the title bar to move the window"
    infoLbl1.Position = UDim2.new(0, 6, 0, 80)
    infoLbl1.Size = UDim2.new(1, -12, 0, 20)
    infoLbl1.Parent = pages["Config"]

    local infoLbl3 = Instance.new("TextLabel")
    infoLbl3.BackgroundTransparency = 1
    infoLbl3.TextColor3 = Color3.fromRGB(180, 190, 200)
    infoLbl3.Font = Enum.Font.Gotham
    infoLbl3.TextSize = 12
    infoLbl3.TextXAlignment = Enum.TextXAlignment.Left
    infoLbl3.Text = "• Scroll inside tabs to see all options"
    infoLbl3.Position = UDim2.new(0, 6, 0, 120)
    infoLbl3.Size = UDim2.new(1, -12, 0, 20)
    infoLbl3.Parent = pages["Config"]

    -- Version info
    local versionLbl = Instance.new("TextLabel")
    versionLbl.BackgroundTransparency = 1
    versionLbl.TextColor3 = Color3.fromRGB(100, 110, 120)
    versionLbl.Font = Enum.Font.Gotham
    versionLbl.TextSize = 11
    versionLbl.TextXAlignment = Enum.TextXAlignment.Left
    versionLbl.Text = "Made by RobloxScriDev - V1"
    versionLbl.Position = UDim2.new(0, 6, 0, 160)
    versionLbl.Size = UDim2.new(1, -12, 0, 20)
    versionLbl.Parent = pages["Config"]
end

-- Key rebinding system
local function setupKeyRebinding()
    local configPage = pages["Config"]
    local keyBtn = configPage:FindFirstChild("KeyBindButton")
    
    if keyBtn then
        keyBtn.MouseButton1Click:Connect(function()
            if not rebindingActive then
                rebindingActive = true
                keyBtn.Text = "Press a key..."
                keyBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
                print("Waiting for key input...")
            end
        end)
    end
end

-- Setup the rebinding after page creation
setupKeyRebinding()

-- Initialize first tab as active
tabButtons["Overlay"].BackgroundColor3 = Color3.fromRGB(40, 40, 50)

print("[Universal GUI] Enhanced GUI loaded successfully!")
print("Features: Draggable window, scrollable content, working keybinds")
print("Toggle Key:", uiToggleKey.Name)
print("Tabs:", table.concat(tabNames, " | "))
