--[[
    ╔══════════════════════════════════════════╗
    ║    🍍 BEXIN HUB - BLOX FRUITS 🍍          ║
    ║    Creado por: caraballodoriannys08-boop ║
    ║    Versión: 1.0                          ║
    ╚══════════════════════════════════════════╝
--]]

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

-- GUI Principal
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "BEXIN_HUB"
screenGui.Parent = player.PlayerGui
screenGui.ResetOnSpawn = false

-- Barra superior
local topBar = Instance.new("Frame")
topBar.Parent = screenGui
topBar.Size = UDim2.new(0, 380, 0, 35)
topBar.Position = UDim2.new(0.5, -190, 0, 0)
topBar.BackgroundColor3 = Color3.fromRGB(20, 15, 35)
topBar.BackgroundTransparency = 0.1
topBar.BorderSizePixel = 0

local title = Instance.new("TextLabel")
title.Parent = topBar
title.Size = UDim2.new(0, 250, 0, 35)
title.Position = UDim2.new(0, 10, 0, 0)
title.Text = "🍍 BEXIN HUB | BLOX FRUITS"
title.TextColor3 = Color3.fromRGB(255, 200, 50)
title.BackgroundTransparency = 1
title.TextSize = 16
title.TextXAlignment = Enum.TextXAlignment.Left

local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Parent = topBar
minimizeBtn.Size = UDim2.new(0, 40, 0, 30)
minimizeBtn.Position = UDim2.new(0, 340, 0, 2)
minimizeBtn.Text = "▼"
minimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(40, 35, 55)
minimizeBtn.BorderSizePixel = 0

-- Menú principal
local mainMenu = Instance.new("Frame")
mainMenu.Parent = screenGui
mainMenu.Size = UDim2.new(0, 400, 0, 450)
mainMenu.Position = UDim2.new(0.5, -200, 0, 35)
mainMenu.BackgroundColor3 = Color3.fromRGB(25, 20, 40)
mainMenu.BackgroundTransparency = 0.08
mainMenu.BorderSizePixel = 0

-- Pestañas
local tabBar = Instance.new("Frame")
tabBar.Parent = mainMenu
tabBar.Size = UDim2.new(0, 400, 0, 35)
tabBar.Position = UDim2.new(0, 0, 0, 0)
tabBar.BackgroundColor3 = Color3.fromRGB(30, 25, 45)
tabBar.BorderSizePixel = 0

local contentContainer = Instance.new("Frame")
contentContainer.Parent = mainMenu
contentContainer.Size = UDim2.new(0, 400, 0, 410)
contentContainer.Position = UDim2.new(0, 0, 0, 40)
contentContainer.BackgroundTransparency = 1

local tabs = {}
local currentTab = nil

local function createTab(name, icon)
    local tabBtn = Instance.new("TextButton")
    tabBtn.Parent = tabBar
    tabBtn.Size = UDim2.new(0, 100, 0, 35)
    tabBtn.Position = UDim2.new(0, (#tabs) * 100, 0, 0)
    tabBtn.Text = icon .. " " .. name
    tabBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    tabBtn.BackgroundColor3 = Color3.fromRGB(30, 25, 45)
    tabBtn.BorderSizePixel = 0
    tabBtn.TextSize = 13
    
    local tabContent = Instance.new("ScrollingFrame")
    tabContent.Parent = contentContainer
    tabContent.Size = UDim2.new(0, 400, 0, 410)
    tabContent.Position = UDim2.new(0, 0, 0, 0)
    tabContent.BackgroundTransparency = 1
    tabContent.BorderSizePixel = 0
    tabContent.ScrollBarThickness = 4
    tabContent.Visible = false
    tabContent.CanvasSize = UDim2.new(0, 0, 0, 0)
    
    local layout = Instance.new("UIListLayout")
    layout.Parent = tabContent
    layout.Padding = UDim.new(0, 8)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    
    table.insert(tabs, {btn = tabBtn, content = tabContent})
    
    tabBtn.MouseButton1Click:Connect(function()
        for _, t in pairs(tabs) do
            t.content.Visible = false
            t.btn.BackgroundColor3 = Color3.fromRGB(30, 25, 45)
            t.btn.TextColor3 = Color3.fromRGB(200, 200, 200)
        end
        tabContent.Visible = true
        tabBtn.BackgroundColor3 = Color3.fromRGB(80, 60, 120)
        tabBtn.TextColor3 = Color3.fromRGB(255, 200, 100)
    end)
    
    return tabContent
end

local function createButton(parent, text, callback)
    local btn = Instance.new("TextButton")
    btn.Parent = parent
    btn.Size = UDim2.new(0, 360, 0, 40)
    btn.Position = UDim2.new(0, 20, 0, 0)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.BackgroundColor3 = Color3.fromRGB(50, 45, 70)
    btn.BackgroundTransparency = 0.2
    btn.BorderSizePixel = 0
    
    local corner = Instance.new("UICorner")
    corner.Parent = btn
    corner.CornerRadius = UDim.new(0, 6)
    
    btn.MouseButton1Click:Connect(callback)
    return btn
end

local function createToggle(parent, text, callback)
    local frame = Instance.new("Frame")
    frame.Parent = parent
    frame.Size = UDim2.new(0, 360, 0, 40)
    frame.Position = UDim2.new(0, 20, 0, 0)
    frame.BackgroundColor3 = Color3.fromRGB(40, 35, 55)
    frame.BackgroundTransparency = 0.2
    frame.BorderSizePixel = 0
    
    local corner = Instance.new("UICorner")
    corner.Parent = frame
    
    local label = Instance.new("TextLabel")
    label.Parent = frame
    label.Size = UDim2.new(0, 250, 0, 40)
    label.Position = UDim2.new(0, 15, 0, 0)
    label.Text = text
    label.TextColor3 = Color3.fromRGB(220, 220, 220)
    label.BackgroundTransparency = 1
    label.TextXAlignment = Enum.TextXAlignment.Left
    
    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Parent = frame
    toggleBtn.Size = UDim2.new(0, 60, 0, 30)
    toggleBtn.Position = UDim2.new(0, 285, 0, 5)
    toggleBtn.Text = "OFF"
    toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggleBtn.BackgroundColor3 = Color3.fromRGB(100, 80, 120)
    toggleBtn.BorderSizePixel = 0
    
    local state = false
    toggleBtn.MouseButton1Click:Connect(function()
        state = not state
        toggleBtn.Text = state and "ON" or "OFF"
        toggleBtn.BackgroundColor3 = state and Color3.fromRGB(80, 180, 80) or Color3.fromRGB(100, 80, 120)
        callback(state)
    end)
    
    return frame
end

-- Crear pestañas
local farmTab = createTab("FARM", "🌾")
local fruitsTab = createTab("FRUTAS", "🍎")
local combatTab = createTab("COMBATE", "⚔️")
local teleTab = createTab("TELEPORT", "🚀")
local extrasTab = createTab("EXTRAS", "⚙️")

-- Variables
local farmActive = false
local fruitActive = false
local killAuraActive = false
local flyActive = false
local bodyVel = nil

-- Pestaña FARM
createToggle(farmTab, "🤖 Auto Farm (XP/Nivel)", function(state)
    farmActive = state
    if state then
        task.spawn(function()
            while farmActive do
                task.wait(0.5)
                for _, v in pairs(workspace:GetDescendants()) do
                    if v:IsA("Model") and v:FindFirstChild("Humanoid") and v ~= character then
                        local enemyRoot = v:FindFirstChild("HumanoidRootPart")
                        if enemyRoot then
                            rootPart.CFrame = enemyRoot.CFrame
                            task.wait(0.1)
                        end
                    end
                end
            end
        end)
    end
end)

createButton(farmTab, "🎯 Auto Quest (Misión)", function()
    for _, v in pairs(workspace:GetDescendants()) do
        if v:FindFirstChild("ClickDetector") and v.Name:lower():find("quest") then
            fireclickdetector(v.ClickDetector)
            break
        end
    end
end)

-- Pestaña FRUTAS
createToggle(fruitsTab, "🍎 Auto Fruit Sniper", function(state)
    fruitActive = state
    if state then
        task.spawn(function()
            while fruitActive do
                task.wait(1)
                for _, v in pairs(workspace:GetDescendants()) do
                    if v.Name:lower():find("fruit") then
                        local cd = v:FindFirstChild("ClickDetector")
                        if cd then
                            rootPart.CFrame = v:GetPivot()
                            task.wait(0.3)
                            fireclickdetector(cd)
                        end
                    end
                end
            end
        end)
    end
end)

-- Pestaña COMBATE
createToggle(combatTab, "⚔️ Kill Aura", function(state)
    killAuraActive = state
    if state then
        task.spawn(function()
            while killAuraActive do
                task.wait(0.1)
                for _, v in pairs(workspace:GetDescendants()) do
                    if v:IsA("Model") and v:FindFirstChild("Humanoid") and v ~= character then
                        local enemyRoot = v:FindFirstChild("HumanoidRootPart")
                        if enemyRoot then
                            rootPart.CFrame = enemyRoot.CFrame
                        end
                    end
                end
            end
        end)
    end
end)

-- Pestaña TELEPORT
local teleSpots = {
    ["🏝️ Isla Inicio"] = CFrame.new(-1221, 108, 3317),
    ["🏴‍☠️ Isla Pirata"] = CFrame.new(-1130, 110, 3445),
    ["🏪 Tienda"] = CFrame.new(-1160, 108, 3380),
}

for name, pos in pairs(teleSpots) do
    createButton(teleTab, name, function()
        rootPart.CFrame = pos
    end)
end

-- Pestaña EXTRAS
createToggle(extrasTab, "🕊️ Fly / Noclip", function(state)
    flyActive = state
    if state then
        bodyVel = Instance.new("BodyVelocity")
        bodyVel.MaxForce = Vector3.new(10000, 10000, 10000)
        bodyVel.Parent = rootPart
        
        for _, part in pairs(character:GetChildren()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
        
        game:GetService("UserInputService").InputBegan:Connect(function(input)
            if flyActive then
                if input.KeyCode == Enum.KeyCode.W then bodyVel.Velocity = rootPart.CFrame.LookVector * 100 end
                if input.KeyCode == Enum.KeyCode.S then bodyVel.Velocity = rootPart.CFrame.LookVector * -100 end
            end
        end)
    else
        if bodyVel then bodyVel:Destroy() end
        for _, part in pairs(character:GetChildren()) do
            if part:IsA("BasePart") then
                part.CanCollide = true
            end
        end
    end
end)

createButton(extrasTab, "⚡ Velocidad x2", function()
    humanoid.WalkSpeed = 32
    task.wait(5)
    humanoid.WalkSpeed = 16
end)

-- Minimizar
local minimized = false
minimizeBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    mainMenu.Visible = not minimized
    minimizeBtn.Text = minimized and "▲" or "▼"
end)

-- Activar primera pestaña
if tabs[1] then
    tabs[1].btn.MouseButton1Click:Fire()
end

print("🍍 BEXIN HUB cargado correctamente!")
