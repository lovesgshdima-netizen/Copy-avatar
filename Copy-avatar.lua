--[[
    Скрипт: Copi Avatar (Mobile Optimized)
    Платформа: Roblox Injector для телефона
    ВНИМАНИЕ: Использование на свой страх и риск.
--]]

local player = game:GetService("Players").LocalPlayer
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

-- Создание GUI
local function createUI()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "CopiAvatarGUI"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = player:WaitForChild("PlayerGui")
    
    -- Основное меню (адаптировано под палец)
    local mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(0, 380, 0, 550)
    mainFrame.Position = UDim2.new(0.5, -190, 0.5, -275)
    mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    mainFrame.BackgroundTransparency = 0.15
    mainFrame.BorderSizePixel = 0
    mainFrame.ClipsDescendants = true
    mainFrame.Parent = screenGui
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 16)
    corner.Parent = mainFrame
    
    -- Заголовок
    local titleBar = Instance.new("Frame")
    titleBar.Size = UDim2.new(1, 0, 0, 45)
    titleBar.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    titleBar.BackgroundTransparency = 0.2
    titleBar.BorderSizePixel = 0
    titleBar.Parent = mainFrame
    
    local titleCorner = Instance.new("UICorner")
    titleCorner.CornerRadius = UDim.new(0, 16)
    titleCorner.Parent = titleBar
    
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(1, 0, 1, 0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = "🎭 Copi Avatar"
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.TextScaled = true
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.Parent = titleBar
    
    -- Кнопка закрытия (большая для пальца)
    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 50, 0, 50)
    closeBtn.Position = UDim2.new(1, -55, 0, -2)
    closeBtn.BackgroundTransparency = 1
    closeBtn.Text = "✕"
    closeBtn.TextColor3 = Color3.fromRGB(255, 80, 80)
    closeBtn.TextScaled = true
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.Parent = titleBar
    closeBtn.MouseButton1Click:Connect(function()
        screenGui:Destroy()
    end)
    
    -- Вкладки (увеличенные для телефона)
    local tabContainer = Instance.new("Frame")
    tabContainer.Size = UDim2.new(1, 0, 0, 50)
    tabContainer.Position = UDim2.new(0, 0, 0, 45)
    tabContainer.BackgroundTransparency = 1
    tabContainer.Parent = mainFrame
    
    local tabs = {"👤 Персонаж", "📋 Copy", "⚙️ Настройки"}
    local tabButtons = {}
    local contentFrames = {}
    
    for i, name in ipairs(tabs) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1/3, 0, 1, 0)
        btn.Position = UDim2.new((i-1)/3, 0, 0, 0)
        btn.BackgroundTransparency = 0.8
        btn.Text = name
        btn.TextColor3 = Color3.fromRGB(200, 200, 200)
        btn.TextScaled = true
        btn.Font = Enum.Font.GothamMedium
        btn.Parent = tabContainer
        btn.MouseButton1Click:Connect(function()
            for _, frame in ipairs(contentFrames) do
                frame.Visible = false
            end
            contentFrames[i].Visible = true
            for _, button in ipairs(tabButtons) do
                button.BackgroundTransparency = 0.8
                button.TextColor3 = Color3.fromRGB(200, 200, 200)
            end
            btn.BackgroundTransparency = 0.3
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        end)
        table.insert(tabButtons, btn)
    end
    
    -- Контент
    local contentArea = Instance.new("Frame")
    contentArea.Size = UDim2.new(1, 0, 1, -95)
    contentArea.Position = UDim2.new(0, 0, 0, 95)
    contentArea.BackgroundTransparency = 1
    contentArea.Parent = mainFrame
    
    -- Вкладка "Персонаж"
    local charTab = Instance.new("Frame")
    charTab.Size = UDim2.new(1, 0, 1, 0)
    charTab.BackgroundTransparency = 1
    charTab.Parent = contentArea
    table.insert(contentFrames, charTab)
    
    -- Функция создания переключателя (увеличенного для пальца)
    local function createToggle(labelText, defaultState, callback)
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(1, -20, 0, 50)
        frame.Position = UDim2.new(0, 10, 0, 5)
        frame.BackgroundTransparency = 0.6
        frame.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
        frame.Parent = charTab
        
        local corner2 = Instance.new("UICorner")
        corner2.CornerRadius = UDim.new(0, 10)
        corner2.Parent = frame
        
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(0.6, 0, 1, 0)
        label.BackgroundTransparency = 1
        label.Text = labelText
        label.TextColor3 = Color3.fromRGB(230, 230, 230)
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.TextScaled = true
        label.Font = Enum.Font.GothamMedium
        label.Parent = frame
        
        local toggle = Instance.new("TextButton")
        toggle.Size = UDim2.new(0, 70, 0, 35)
        toggle.Position = UDim2.new(0.75, 0, 0.5, -17.5)
        toggle.BackgroundColor3 = defaultState and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(100, 100, 100)
        toggle.Text = defaultState and "Вкл" or "Выкл"
        toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
        toggle.TextScaled = true
        toggle.Font = Enum.Font.GothamBold
        toggle.Parent = frame
        
        local corner3 = Instance.new("UICorner")
        corner3.CornerRadius = UDim.new(0, 8)
        corner3.Parent = toggle
        
        local state = defaultState
        toggle.MouseButton1Click:Connect(function()
            state = not state
            toggle.BackgroundColor3 = state and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(100, 100, 100)
            toggle.Text = state and "Вкл" or "Выкл"
            callback(state)
        end)
        return {toggle = toggle, setState = function(s) state = s end}
    end
    
    -- Переменные для функций
    local noclipActive = false
    local cameraNoclipActive = false
    local flying = false
    local flySpeed = 40
    local infiniteJumpActive = false
    
    -- Noclip
    createToggle("🔓 Noclip", false, function(state)
        noclipActive = state
        if state and player.Character then
            for _, part in ipairs(player.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        elseif player.Character then
            for _, part in ipairs(player.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
        end
    end)
    
    -- Noclip Camera
    createToggle("🎥 Noclip Camera", false, function(state)
        cameraNoclipActive = state
        local cam = workspace.CurrentCamera
        cam.CameraType = state and Enum.CameraType.Scriptable or Enum.CameraType.Custom
    end)
    
    -- Flight
    createToggle("✈️ Полет", false, function(state)
        flying = state
        local char = player.Character
        if char and char:FindFirstChild("Humanoid") then
            char.Humanoid.PlatformStand = state
            if state then
                char.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing, false)
                char.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                char.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
            else
                char.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
                char.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
                char.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
                char.Humanoid.PlatformStand = false
            end
        end
    end)
    
    -- Регулятор скорости (увеличенный для пальца)
    local speedFrame = Instance.new("Frame")
    speedFrame.Size = UDim2.new(1, -20, 0, 50)
    speedFrame.Position = UDim2.new(0, 10, 0, 115)
    speedFrame.BackgroundTransparency = 0.6
    speedFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
    speedFrame.Parent = charTab
    
    local speedCorner = Instance.new("UICorner")
    speedCorner.CornerRadius = UDim.new(0, 10)
    speedCorner.Parent = speedFrame
    
    local speedLabel = Instance.new("TextLabel")
    speedLabel.Size = UDim2.new(0.4, 0, 1, 0)
    speedLabel.BackgroundTransparency = 1
    speedLabel.Text = "🚀 40"
    speedLabel.TextColor3 = Color3.fromRGB(230, 230, 230)
    speedLabel.TextXAlignment = Enum.TextXAlignment.Left
    speedLabel.TextScaled = true
    speedLabel.Font = Enum.Font.GothamMedium
    speedLabel.Parent = speedFrame
    
    local speedSlider = Instance.new("Frame")
    speedSlider.Size = UDim2.new(0.45, 0, 0.4, 0)
    speedSlider.Position = UDim2.new(0.45, 0, 0.3, 0)
    speedSlider.BackgroundColor3 = Color3.fromRGB(80, 80, 100)
    speedSlider.Parent = speedFrame
    
    local speedCorner2 = Instance.new("UICorner")
    speedCorner2.CornerRadius = UDim.new(0, 6)
    speedCorner2.Parent = speedSlider
    
    local speedFill = Instance.new("Frame")
    speedFill.Size = UDim2.new(0.4, 0, 1, 0)
    speedFill.BackgroundColor3 = Color3.fromRGB(0, 180, 255)
    speedFill.Parent = speedSlider
    
    local speedCorner3 = Instance.new("UICorner")
    speedCorner3.CornerRadius = UDim.new(0, 6)
    speedCorner3.Parent = speedFill
    
    -- Обработка касаний для слайдера
    local function updateSpeed(input)
        local relative = input.Position.X - speedSlider.AbsolutePosition.X
        local percent = math.clamp(relative / speedSlider.AbsoluteSize.X, 0, 1)
        flySpeed = math.floor(percent * 100)
        speedFill.Size = UDim2.new(percent, 0, 1, 0)
        speedLabel.Text = "🚀 " .. flySpeed
    end
    
    speedSlider.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            updateSpeed(input)
        end
    end)
    
    speedSlider.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch and input.Position then
            updateSpeed(input)
        end
    end)
    
    -- Бесконечный прыжок
    createToggle("🦘 Бесконечный прыжок", false, function(state)
        infiniteJumpActive = state
        local char = player.Character
        if char and char:FindFirstChild("Humanoid") then
            if state then
                char.Humanoid.JumpPower = 70
            else
                char.Humanoid.JumpPower = 50
            end
        end
    end)
    
    -- Вкладка "Copy Players" (увеличенные кнопки для пальца)
    local copyTab = Instance.new("Frame")
    copyTab.Size = UDim2.new(1, 0, 1, 0)
    copyTab.BackgroundTransparency = 1
    copyTab.Parent = contentArea
    copyTab.Visible = false
    table.insert(contentFrames, copyTab)
    
    local playerList = Instance.new("ScrollingFrame")
    playerList.Size = UDim2.new(1, 0, 1, 0)
    playerList.BackgroundTransparency = 1
    playerList.CanvasSize = UDim2.new(0, 0, 0, 0)
    playerList.ScrollBarThickness = 5
    playerList.Parent = copyTab
    
    local playerButtons = {}
    
    function updatePlayerList()
        for _, btn in ipairs(playerButtons) do
            btn:Destroy()
        end
        playerButtons = {}
        local yPos = 5
        for _, plr in ipairs(game:GetService("Players"):GetPlayers()) do
            if plr ~= player then
                local btn = Instance.new("TextButton")
                btn.Size = UDim2.new(0.9, 0, 0, 50)
                btn.Position = UDim2.new(0.05, 0, 0, yPos)
                btn.BackgroundColor3 = Color3.fromRGB(50, 50, 75)
                btn.BackgroundTransparency = 0.4
                btn.Text = "👤 " .. plr.Name
                btn.TextColor3 = Color3.fromRGB(255, 255, 255)
                btn.TextScaled = true
                btn.Font = Enum.Font.GothamMedium
                btn.Parent = playerList
                
                local btnCorner = Instance.new("UICorner")
                btnCorner.CornerRadius = UDim.new(0, 10)
                btnCorner.Parent = btn
                
                btn.MouseButton1Click:Connect(function()
                    local target = plr
                    if target and target.Character then
                        -- Копирование скина
                        local newChar = target.Character:Clone()
                        newChar.Parent = workspace
                        player.Character = newChar
                        player.Character:BreakJoints()
                    end
                end)
                table.insert(playerButtons, btn)
                yPos = yPos + 55
            end
        end
        playerList.CanvasSize = UDim2.new(0, 0, 0, yPos + 10)
    end
    
    updatePlayerList()
    
    -- Вкладка "Настройки"
    local settingsTab = Instance.new("Frame")
    settingsTab.Size = UDim2.new(1, 0, 1, 0)
    settingsTab.BackgroundTransparency = 1
    settingsTab.Parent = contentArea
    settingsTab.Visible = false
    table.insert(contentFrames, settingsTab)
    
    -- Информация о режиме
    local infoLabel = Instance.new("TextLabel")
    infoLabel.Size = UDim2.new(0.9, 0, 0.2, 0)
    infoLabel.Position = UDim2.new(0.05, 0, 0.1, 0)
    infoLabel.BackgroundTransparency = 0.5
    infoLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    infoLabel.Text = "📱 Режим: Телефон\nВерсия: 2.0 Mobile"
    infoLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    infoLabel.TextScaled = true
    infoLabel.Font = Enum.Font.GothamMedium
    infoLabel.Parent = settingsTab
    
    local infoCorner = Instance.new("UICorner")
    infoCorner.CornerRadius = UDim.new(0, 10)
    infoCorner.Parent = infoLabel
    
    -- Кнопка управления (для телефона)
    local controlBtn = Instance.new("TextButton")
    controlBtn.Size = UDim2.new(0.8, 0, 0, 55)
    controlBtn.Position = UDim2.new(0.1, 0, 0.4, 0)
    controlBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
    controlBtn.Text = "🎮 Управление для телефона"
    controlBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    controlBtn.TextScaled = true
    controlBtn.Font = Enum.Font.GothamBold
    controlBtn.Parent = settingsTab
    
    local controlCorner = Instance.new("UICorner")
    controlCorner.CornerRadius = UDim.new(0, 10)
    controlCorner.Parent = controlBtn
    
    -- Скрыть вкладки кроме первой
    for i = 2, #contentFrames do
        contentFrames[i].Visible = false
    end
    tabButtons[1].BackgroundTransparency = 0.3
    tabButtons[1].TextColor3 = Color3.fromRGB(255, 255, 255)
    
    -- Основной цикл для телефона
    RunService.Stepped:Connect(function()
        -- Noclip
        if noclipActive and player.Character then
            for _, part in ipairs(player.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end
        
        -- Полет (управление через джойстик или клавиши)
        if flying and player.Character then
            local char = player.Character
            local hrp = char:FindFirstChild("HumanoidRootPart")
            local hum = char:FindFirstChild("Humanoid")
            if hrp and hum then
                -- Используем клавиши WASD или стрелки
                local moveDir = Vector3.new()
                if UserInputService:IsKeyDown(Enum.KeyCode.D) or UserInputService:IsKeyDown(Enum.KeyCode.Right) then
                    moveDir = moveDir + hrp.CFrame.RightVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) or UserInputService:IsKeyDown(Enum.KeyCode.Left) then
                    moveDir = moveDir - hrp.CFrame.RightVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.W) or UserInputService:IsKeyDown(Enum.KeyCode.Up) then
                    moveDir = moveDir + hrp.CFrame.LookVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) or UserInputService:IsKeyDown(Enum.KeyCode.Down) then
                    moveDir = moveDir - hrp.CFrame.LookVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                    moveDir = moveDir + Vector3.new(0, 1, 0)
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                    moveDir = moveDir - Vector3.new(0, 1, 0)
                end
                
                if moveDir.Magnitude > 0 then
                    hrp.Velocity = moveDir.Unit * flySpeed
                else
                    hrp.Velocity = Vector3.new(0, 0, 0)
                end
            end
        end
        
        -- Бесконечный прыжок
        if infiniteJumpActive and player.Character then
            local hum = player.Character:FindFirstChild("Humanoid")
            if hum and hum:GetState() == Enum.HumanoidStateType.Jumping then
                hum.JumpPower = 70
            end
        end
    end)
    
    -- Обновление списка игроков каждые 3 секунды
    spawn(function()
        while wait(3) do
            updatePlayerList()
        end
    end)
end

-- Запуск
pcall(createUI)
