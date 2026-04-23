-- Использовать через Executor (LocalScript)
-- Скрипт автоматически создаст все необходимые GUI элементы

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Создаем главный ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "DraggableGUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- ================== СОЗДАНИЕ ПЕРЕТАСКИВАЕМОГО КВАДРАТА ==================
local dragButton = Instance.new("ImageButton")
dragButton.Name = "DragButton"
dragButton.Size = UDim2.new(0, 60, 0, 60)
dragButton.Position = UDim2.new(1, -70, 1, -70)
dragButton.BackgroundColor3 = Color3.fromRGB(52, 152, 219)
dragButton.BorderSizePixel = 0
dragButton.AutoButtonColor = true
dragButton.AnchorPoint = Vector2.new(0, 0)
dragButton.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = dragButton

local buttonText = Instance.new("TextLabel")
buttonText.Size = UDim2.new(1, 0, 1, 0)
buttonText.BackgroundTransparency = 1
buttonText.Text = "≡"
buttonText.TextColor3 = Color3.fromRGB(255, 255, 255)
buttonText.TextSize = 24
buttonText.Font = Enum.Font.SourceSansBold
buttonText.Parent = dragButton

-- ================== СОЗДАНИЕ СЕРОГО GUI ==================
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 300, 0, 400)
mainFrame.Position = UDim2.new(0.5, -150, 0.5, -200)
mainFrame.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
mainFrame.BorderSizePixel = 0
mainFrame.Visible = false
mainFrame.Parent = screenGui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 8)
frameCorner.Parent = mainFrame

-- Заголовок окна
local titleBar = Instance.new("TextButton")
titleBar.Size = UDim2.new(1, 0, 0, 40)
titleBar.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
titleBar.BorderSizePixel = 0
titleBar.Text = ""
titleBar.AutoButtonColor = false
titleBar.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 8)
titleCorner.Parent = titleBar

-- Текст заголовка
local titleText = Instance.new("TextLabel")
titleText.Size = UDim2.new(1, -80, 1, 0)
titleText.Position = UDim2.new(0, 15, 0, 0)
titleText.BackgroundTransparency = 1
titleText.Text = "Меню"
titleText.TextColor3 = Color3.fromRGB(200, 200, 200)
titleText.TextSize = 16
titleText.Font = Enum.Font.SourceSansBold
titleText.TextXAlignment = Enum.TextXAlignment.Left
titleText.Parent = titleBar

-- Кнопка закрытия
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 30, 0, 30)
closeButton.Position = UDim2.new(1, -70, 0, 5)
closeButton.BackgroundColor3 = Color3.fromRGB(180, 60, 60)
closeButton.Text = "✕"
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.TextSize = 16
closeButton.Font = Enum.Font.SourceSansBold
closeButton.BorderSizePixel = 0
closeButton.Parent = titleBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 4)
closeCorner.Parent = closeButton

-- Кнопка удаления скрипта
local deleteButton = Instance.new("TextButton")
deleteButton.Size = UDim2.new(0, 30, 0, 30)
deleteButton.Position = UDim2.new(1, -35, 0, 5)
deleteButton.BackgroundColor3 = Color3.fromRGB(180, 60, 60)
deleteButton.Text = "🗑️"
deleteButton.TextColor3 = Color3.fromRGB(255, 255, 255)
deleteButton.TextSize = 16
deleteButton.Font = Enum.Font.SourceSansBold
deleteButton.BorderSizePixel = 0
deleteButton.Parent = titleBar

local deleteCorner = Instance.new("UICorner")
deleteCorner.CornerRadius = UDim.new(0, 4)
deleteCorner.Parent = deleteButton

-- Содержимое окна
local contentFrame = Instance.new("Frame")
contentFrame.Size = UDim2.new(1, 0, 1, -40)
contentFrame.Position = UDim2.new(0, 0, 0, 40)
contentFrame.BackgroundTransparency = 1
contentFrame.Parent = mainFrame

-- ScrollingFrame для кнопок
local scrollFrame = Instance.new("ScrollingFrame")
scrollFrame.Size = UDim2.new(1, 0, 1, 0)
scrollFrame.Position = UDim2.new(0, 0, 0, 0)
scrollFrame.BackgroundTransparency = 1
scrollFrame.BorderSizePixel = 0
scrollFrame.ScrollBarThickness = 6
scrollFrame.ScrollBarImageColor3 = Color3.fromRGB(100, 100, 100)
scrollFrame.CanvasSize = UDim2.new(0, 0, 0, 350)
scrollFrame.Parent = contentFrame

-- Кнопка Noclip
local noclipButton = Instance.new("TextButton")
noclipButton.Size = UDim2.new(1, -20, 0, 35)
noclipButton.Position = UDim2.new(0, 10, 0, 10)
noclipButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
noclipButton.Text = "Noclip: ВЫКЛ"
noclipButton.TextColor3 = Color3.fromRGB(255, 255, 255)
noclipButton.TextSize = 14
noclipButton.Font = Enum.Font.SourceSansBold
noclipButton.BorderSizePixel = 0
noclipButton.Parent = scrollFrame

local noclipCorner = Instance.new("UICorner")
noclipCorner.CornerRadius = UDim.new(0, 5)
noclipCorner.Parent = noclipButton

-- Фрейм для ESP с дополнительной кнопкой
local espMainFrame = Instance.new("Frame")
espMainFrame.Size = UDim2.new(1, -20, 0, 35)
espMainFrame.Position = UDim2.new(0, 10, 0, 55)
espMainFrame.BackgroundTransparency = 1
espMainFrame.Parent = scrollFrame

-- Основная кнопка ESP
local espButton = Instance.new("TextButton")
espButton.Size = UDim2.new(1, -45, 1, 0)
espButton.Position = UDim2.new(0, 0, 0, 0)
espButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
espButton.Text = "ESP: ВЫКЛ"
espButton.TextColor3 = Color3.fromRGB(255, 255, 255)
espButton.TextSize = 14
espButton.Font = Enum.Font.SourceSansBold
espButton.BorderSizePixel = 0
espButton.Parent = espMainFrame

local espCorner = Instance.new("UICorner")
espCorner.CornerRadius = UDim.new(0, 5)
espCorner.Parent = espButton

-- Кнопка показа названий предметов
local showItemsButton = Instance.new("TextButton")
showItemsButton.Size = UDim2.new(0, 35, 1, 0)
showItemsButton.Position = UDim2.new(1, -35, 0, 0)
showItemsButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
showItemsButton.Text = "⛏️"
showItemsButton.TextColor3 = Color3.fromRGB(255, 255, 255)
showItemsButton.TextSize = 18
showItemsButton.Font = Enum.Font.SourceSansBold
showItemsButton.BorderSizePixel = 0
showItemsButton.Parent = espMainFrame

local showItemsCorner = Instance.new("UICorner")
showItemsCorner.CornerRadius = UDim.new(0, 5)
showItemsCorner.Parent = showItemsButton

-- Кнопка Fly
local flyButton = Instance.new("TextButton")
flyButton.Size = UDim2.new(1, -20, 0, 35)
flyButton.Position = UDim2.new(0, 10, 0, 100)
flyButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
flyButton.Text = "Fly: ВЫКЛ"
flyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
flyButton.TextSize = 14
flyButton.Font = Enum.Font.SourceSansBold
flyButton.BorderSizePixel = 0
flyButton.Parent = scrollFrame

local flyCorner = Instance.new("UICorner")
flyCorner.CornerRadius = UDim.new(0, 5)
flyCorner.Parent = flyButton

-- Кнопка TP to Player
local tpFrame = Instance.new("Frame")
tpFrame.Size = UDim2.new(1, -20, 0, 35)
tpFrame.Position = UDim2.new(0, 10, 0, 145)
tpFrame.BackgroundTransparency = 1
tpFrame.Parent = scrollFrame

-- Основная кнопка TP
local tpMainButton = Instance.new("TextButton")
tpMainButton.Size = UDim2.new(1, -45, 1, 0)
tpMainButton.Position = UDim2.new(0, 0, 0, 0)
tpMainButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
tpMainButton.Text = "TP to Player"
tpMainButton.TextColor3 = Color3.fromRGB(255, 255, 255)
tpMainButton.TextSize = 14
tpMainButton.Font = Enum.Font.SourceSansBold
tpMainButton.BorderSizePixel = 0
tpMainButton.Parent = tpFrame

local tpMainCorner = Instance.new("UICorner")
tpMainCorner.CornerRadius = UDim.new(0, 5)
tpMainCorner.Parent = tpMainButton

-- Кнопка выбора игрока
local tpSelectButton = Instance.new("TextButton")
tpSelectButton.Size = UDim2.new(0, 35, 1, 0)
tpSelectButton.Position = UDim2.new(1, -35, 0, 0)
tpSelectButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
tpSelectButton.Text = "👤"
tpSelectButton.TextColor3 = Color3.fromRGB(255, 255, 255)
tpSelectButton.TextSize = 18
tpSelectButton.Font = Enum.Font.SourceSansBold
tpSelectButton.BorderSizePixel = 0
tpSelectButton.Parent = tpFrame

local tpSelectCorner = Instance.new("UICorner")
tpSelectCorner.CornerRadius = UDim.new(0, 5)
tpSelectCorner.Parent = tpSelectButton

-- ================== СОЗДАНИЕ ОКНА ВЫБОРА ИГРОКА ==================
local playerSelectFrame = Instance.new("Frame")
playerSelectFrame.Name = "PlayerSelectFrame"
playerSelectFrame.Size = UDim2.new(0, 200, 0, 300)
playerSelectFrame.Position = UDim2.new(0, 310, 0.5, -150)
playerSelectFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
playerSelectFrame.BorderSizePixel = 0
playerSelectFrame.Visible = false
playerSelectFrame.Parent = screenGui

local playerSelectCorner = Instance.new("UICorner")
playerSelectCorner.CornerRadius = UDim.new(0, 8)
playerSelectCorner.Parent = playerSelectFrame

local playerSelectTitle = Instance.new("TextLabel")
playerSelectTitle.Size = UDim2.new(1, 0, 0, 30)
playerSelectTitle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
playerSelectTitle.BorderSizePixel = 0
playerSelectTitle.Text = "Выбор игрока"
playerSelectTitle.TextColor3 = Color3.fromRGB(200, 200, 200)
playerSelectTitle.TextSize = 14
playerSelectTitle.Font = Enum.Font.SourceSansBold
playerSelectTitle.Parent = playerSelectFrame

local playerSelectTitleCorner = Instance.new("UICorner")
playerSelectTitleCorner.CornerRadius = UDim.new(0, 8)
playerSelectTitleCorner.Parent = playerSelectTitle

local playerList = Instance.new("ScrollingFrame")
playerList.Size = UDim2.new(1, 0, 1, -30)
playerList.Position = UDim2.new(0, 0, 0, 30)
playerList.BackgroundTransparency = 1
playerList.BorderSizePixel = 0
playerList.ScrollBarThickness = 5
playerList.ScrollBarImageColor3 = Color3.fromRGB(100, 100, 100)
playerList.CanvasSize = UDim2.new(0, 0, 0, 0)
playerList.Parent = playerSelectFrame

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 5)
listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
listLayout.SortOrder = Enum.SortOrder.Name
listLayout.Parent = playerList

-- ================== СОЗДАНИЕ ОКНА ПОДТВЕРЖДЕНИЯ ==================
local confirmFrame = Instance.new("Frame")
confirmFrame.Name = "ConfirmFrame"
confirmFrame.Size = UDim2.new(0, 280, 0, 150)
confirmFrame.Position = UDim2.new(0.5, -140, 0.5, -75)
confirmFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
confirmFrame.BorderSizePixel = 0
confirmFrame.Visible = false
confirmFrame.ZIndex = 10
confirmFrame.Parent = screenGui

local confirmCorner = Instance.new("UICorner")
confirmCorner.CornerRadius = UDim.new(0, 8)
confirmCorner.Parent = confirmFrame

local confirmTitle = Instance.new("TextLabel")
confirmTitle.Size = UDim2.new(1, 0, 0, 35)
confirmTitle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
confirmTitle.BorderSizePixel = 0
confirmTitle.Text = "Подтверждение"
confirmTitle.TextColor3 = Color3.fromRGB(220, 220, 220)
confirmTitle.TextSize = 16
confirmTitle.Font = Enum.Font.SourceSansBold
confirmTitle.ZIndex = 11
confirmTitle.Parent = confirmFrame

local confirmTitleCorner = Instance.new("UICorner")
confirmTitleCorner.CornerRadius = UDim.new(0, 8)
confirmTitleCorner.Parent = confirmTitle

local confirmText = Instance.new("TextLabel")
confirmText.Size = UDim2.new(1, -20, 0, 40)
confirmText.Position = UDim2.new(0, 10, 0, 45)
confirmText.BackgroundTransparency = 1
confirmText.Text = "Вы точно хотите деактивировать скрипт?"
confirmText.TextColor3 = Color3.fromRGB(200, 200, 200)
confirmText.TextSize = 14
confirmText.Font = Enum.Font.SourceSans
confirmText.TextWrapped = true
confirmText.ZIndex = 11
confirmText.Parent = confirmFrame

local yesButton = Instance.new("TextButton")
yesButton.Size = UDim2.new(0, 100, 0, 35)
yesButton.Position = UDim2.new(0.5, -110, 0, 100)
yesButton.BackgroundColor3 = Color3.fromRGB(180, 60, 60)
yesButton.Text = "Да"
yesButton.TextColor3 = Color3.fromRGB(255, 255, 255)
yesButton.TextSize = 16
yesButton.Font = Enum.Font.SourceSansBold
yesButton.BorderSizePixel = 0
yesButton.ZIndex = 11
yesButton.Parent = confirmFrame

local yesCorner = Instance.new("UICorner")
yesCorner.CornerRadius = UDim.new(0, 5)
yesCorner.Parent = yesButton

local noButton = Instance.new("TextButton")
noButton.Size = UDim2.new(0, 100, 0, 35)
noButton.Position = UDim2.new(0.5, 10, 0, 100)
noButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
noButton.Text = "Нет"
noButton.TextColor3 = Color3.fromRGB(255, 255, 255)
noButton.TextSize = 16
noButton.Font = Enum.Font.SourceSansBold
noButton.BorderSizePixel = 0
noButton.ZIndex = 11
noButton.Parent = confirmFrame

local noCorner = Instance.new("UICorner")
noCorner.CornerRadius = UDim.new(0, 5)
noCorner.Parent = noButton

local backgroundFade = Instance.new("Frame")
backgroundFade.Size = UDim2.new(1, 0, 1, 0)
backgroundFade.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
backgroundFade.BackgroundTransparency = 1
backgroundFade.BorderSizePixel = 0
backgroundFade.Visible = false
backgroundFade.ZIndex = 9
backgroundFade.Parent = screenGui

-- ================== ПЕРЕМЕННЫЕ ==================
local selectedPlayer = nil
local playerButtons = {}
local showItemNames = false
local itemLabels = {}

-- ================== ФУНКЦИЯ ОБНОВЛЕНИЯ СПИСКА ИГРОКОВ ==================
local function updatePlayerList()
    for _, btn in pairs(playerButtons) do
        btn:Destroy()
    end
    playerButtons = {}
    
    local yPos = 0
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= player then
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1, -10, 0, 30)
            btn.Position = UDim2.new(0, 5, 0, yPos)
            btn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
            btn.Text = plr.Name
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            btn.TextSize = 14
            btn.Font = Enum.Font.SourceSans
            btn.BorderSizePixel = 0
            btn.Parent = playerList
            
            local btnCorner = Instance.new("UICorner")
            btnCorner.CornerRadius = UDim.new(0, 4)
            btnCorner.Parent = btn
            
            if selectedPlayer == plr then
                btn.BackgroundColor3 = Color3.fromRGB(60, 140, 60)
            end
            
            btn.MouseButton1Click:Connect(function()
                selectedPlayer = plr
                tpSelectButton.BackgroundColor3 = Color3.fromRGB(60, 140, 60)
                updatePlayerList()
                playerSelectFrame.Visible = false
            end)
            
            table.insert(playerButtons, btn)
            yPos = yPos + 35
        end
    end
    
    playerList.CanvasSize = UDim2.new(0, 0, 0, yPos)
end

-- ================== ФУНКЦИЯ ТЕЛЕПОРТАЦИИ ==================
local function teleportToPlayer(targetPlayer)
    if not targetPlayer then return end
    
    local targetChar = targetPlayer.Character
    if not targetChar then return end
    
    local targetRoot = targetChar:FindFirstChild("HumanoidRootPart")
    if not targetRoot then return end
    
    local myChar = player.Character
    if not myChar then return end
    
    local myRoot = myChar:FindFirstChild("HumanoidRootPart")
    if not myRoot then return end
    
    -- Запоминаем было ли включено noclip
    local wasNoclipEnabled = noclipEnabled
    
    -- Включаем noclip для телепортации
    if not noclipEnabled then
        enableNoclip()
    end
    
    -- Получаем позицию цели
    local targetPos = targetRoot.Position
    
    -- Быстро перемещаем персонажа
    local tweenInfo = TweenInfo.new(0.1, Enum.EasingStyle.Linear)
    local tween = TweenService:Create(myRoot, tweenInfo, {CFrame = CFrame.new(targetPos + Vector3.new(0, 3, 0))})
    tween:Play()
    
    -- Ждем завершения телепортации
    tween.Completed:Wait()
    
    -- Выключаем noclip если оно не было включено ранее
    if not wasNoclipEnabled then
        disableNoclip()
    end
end

-- ================== ЛОГИКА ПЕРЕТАСКИВАНИЯ КВАДРАТА ==================
local draggingButton = false
local dragStartPos = nil
local objectStartPos = nil

dragButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        draggingButton = true
        dragStartPos = input.Position
        objectStartPos = dragButton.Position
    end
end)

dragButton.InputChanged:Connect(function(input)
    if draggingButton and (input.UserInputType == Enum.UserInputType.MouseMovement or 
                           input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStartPos
        dragButton.Position = UDim2.new(
            objectStartPos.X.Scale,
            objectStartPos.X.Offset + delta.X,
            objectStartPos.Y.Scale,
            objectStartPos.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        draggingButton = false
        dragStartPos = nil
        objectStartPos = nil
    end
end)

-- ================== ЛОГИКА ПЕРЕТАСКИВАНИЯ GUI ==================
local draggingGUI = false
local guiDragStartPos = nil
local guiObjectStartPos = nil

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        draggingGUI = true
        guiDragStartPos = input.Position
        guiObjectStartPos = mainFrame.Position
    end
end)

titleBar.InputChanged:Connect(function(input)
    if draggingGUI and (input.UserInputType == Enum.UserInputType.MouseMovement or 
                        input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - guiDragStartPos
        mainFrame.Position = UDim2.new(
            guiObjectStartPos.X.Scale,
            guiObjectStartPos.X.Offset + delta.X,
            guiObjectStartPos.Y.Scale,
            guiObjectStartPos.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        draggingGUI = false
        guiDragStartPos = nil
        guiObjectStartPos = nil
    end
end)

-- ================== ОТКРЫТИЕ/ЗАКРЫТИЕ GUI ==================
dragButton.MouseButton1Click:Connect(function()
    mainFrame.Visible = not mainFrame.Visible
    if not mainFrame.Visible then
        playerSelectFrame.Visible = false
    end
end)

closeButton.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
    playerSelectFrame.Visible = false
end)

-- ================== TP TO PLAYER ==================
tpSelectButton.MouseButton1Click:Connect(function()
    updatePlayerList()
    playerSelectFrame.Visible = not playerSelectFrame.Visible
end)

tpMainButton.MouseButton1Click:Connect(function()
    if selectedPlayer then
        teleportToPlayer(selectedPlayer)
    end
end)

-- ================== NOCLIP СИСТЕМА ==================
local noclipEnabled = false
local character = player.Character or player.CharacterAdded:Wait()
local noclipConnection = nil

function enableNoclip()
    noclipEnabled = true
    noclipButton.Text = "Noclip: ВКЛ"
    noclipButton.BackgroundColor3 = Color3.fromRGB(60, 140, 60)
    
    local function setNoclip(char)
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide == true then
                part.CanCollide = false
            end
        end
    end
    
    setNoclip(character)
    
    noclipConnection = RunService.Stepped:Connect(function()
        if noclipEnabled and character then
            for _, part in pairs(character:GetDescendants()) do
                if part:IsA("BasePart") and part.CanCollide == true then
                    part.CanCollide = false
                end
            end
        end
    end)
end

function disableNoclip()
    noclipEnabled = false
    noclipButton.Text = "Noclip: ВЫКЛ"
    noclipButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    
    if noclipConnection then
        noclipConnection:Disconnect()
        noclipConnection = nil
    end
    
    if character then
        for _, part in pairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = true
            end
        end
    end
end

noclipButton.MouseButton1Click:Connect(function()
    if noclipEnabled then
        disableNoclip()
    else
        enableNoclip()
    end
end)

-- ================== ESP СИСТЕМА С НАЗВАНИЯМИ ПРЕДМЕТОВ ==================
local espEnabled = false
local espConnections = {}
local highlightFolder = Instance.new("Folder")
highlightFolder.Name = "ESPHighlights"
highlightFolder.Parent = workspace

local function updateItemLabel(targetPlayer, label)
    local char = targetPlayer.Character
    if not char then 
        label.Text = ""
        return
    end
    
    local items = {}
    for _, child in pairs(char:GetChildren()) do
        if child:IsA("Tool") then
            table.insert(items, child.Name)
        end
    end
    
    if #items > 0 then
        label.Text = table.concat(items, "\n")
    else
        label.Text = ""
    end
end

local function createESP(targetPlayer)
    if targetPlayer == player then return end
    
    local highlight = Instance.new("Highlight")
    highlight.Name = targetPlayer.Name
    highlight.FillColor = Color3.fromRGB(255, 255, 255)
    highlight.FillTransparency = 1
    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    highlight.OutlineTransparency = 0
    highlight.Parent = highlightFolder
    
    local toolHighlight = Instance.new("Highlight")
    toolHighlight.Name = targetPlayer.Name .. "_Tool"
    toolHighlight.FillColor = Color3.fromRGB(255, 255, 0)
    toolHighlight.FillTransparency = 1
    toolHighlight.OutlineColor = Color3.fromRGB(255, 255, 0)
    toolHighlight.OutlineTransparency = 0
    toolHighlight.Parent = highlightFolder
    
    -- Создаем BillboardGui для названий предметов
    local billboard = Instance.new("BillboardGui")
    billboard.Name = targetPlayer.Name .. "_Items"
    billboard.Size = UDim2.new(0, 200, 0, 100)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = highlightFolder
    
    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(1, 0, 1, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.Text = ""
    textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    textLabel.TextSize = 14
    textLabel.Font = Enum.Font.SourceSansBold
    textLabel.TextStrokeTransparency = 0
    textLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    textLabel.Parent = billboard
    
    itemLabels[targetPlayer] = textLabel
    
    local function updateHighlight()
        local char = targetPlayer.Character
        if char then
            highlight.Adornee = char
            billboard.Adornee = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
            
            local tool = nil
            for _, child in pairs(char:GetChildren()) do
                if child:IsA("Tool") then
                    tool = child
                    break
                end
            end
            
            if tool then
                local handle = tool:FindFirstChild("Handle")
                if handle then
                    toolHighlight.Adornee = handle
                else
                    toolHighlight.Adornee = tool
                end
            else
                toolHighlight.Adornee = nil
            end
            
            if showItemNames then
                updateItemLabel(targetPlayer, textLabel)
            else
                textLabel.Text = ""
            end
        else
            highlight.Adornee = nil
            toolHighlight.Adornee = nil
            billboard.Adornee = nil
            textLabel.Text = ""
        end
    end
    
    updateHighlight()
    
    local connection = targetPlayer.CharacterAdded:Connect(updateHighlight)
    table.insert(espConnections, connection)
    
    local toolConnection = nil
    connection = targetPlayer.CharacterAdded:Connect(function(char)
        if toolConnection then
            toolConnection:Disconnect()
        end
        toolConnection = char.ChildAdded:Connect(function(child)
            if child:IsA("Tool") then
                updateHighlight()
            end
        end)
        char.ChildRemoved:Connect(function(child)
            if child:IsA("Tool") then
                updateHighlight()
            end
        end)
    end)
    table.insert(espConnections, connection)
    
    -- Обновление предметов каждый кадр
    local updateConnection = RunService.RenderStepped:Connect(function()
        if espEnabled and showItemNames and targetPlayer.Character then
            updateItemLabel(targetPlayer, textLabel)
        end
    end)
    table.insert(espConnections, updateConnection)
    
    return highlight
end

local function enableESP()
    espEnabled = true
    espButton.Text = "ESP: ВКЛ"
    espButton.BackgroundColor3 = Color3.fromRGB(60, 140, 60)
    
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= player then
            createESP(plr)
        end
    end
    
    local playerAddedConn = Players.PlayerAdded:Connect(function(plr)
        if espEnabled and plr ~= player then
            createESP(plr)
        end
    end)
    table.insert(espConnections, playerAddedConn)
end

local function disableESP()
    espEnabled = false
    espButton.Text = "ESP: ВЫКЛ"
    espButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    showItemsButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    showItemNames = false
    
    for _, conn in pairs(espConnections) do
        conn:Disconnect()
    end
    espConnections = {}
    itemLabels = {}
    
    highlightFolder:ClearAllChildren()
end

espButton.MouseButton1Click:Connect(function()
    if espEnabled then
        disableESP()
    else
        enableESP()
    end
end)

showItemsButton.MouseButton1Click:Connect(function()
    if not espEnabled then return end
    
    showItemNames = not showItemNames
    if showItemNames then
        showItemsButton.BackgroundColor3 = Color3.fromRGB(60, 140, 60)
        -- Обновляем все лейблы
        for plr, label in pairs(itemLabels) do
            updateItemLabel(plr, label)
        end
    else
        showItemsButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
        for _, label in pairs(itemLabels) do
            label.Text = ""
        end
    end
end)

-- ================== FLY СИСТЕМА ==================
local flyEnabled = false
local flyConnection = nil
local flySpeed = 50
local bodyVelocity = nil
local bodyGyro = nil

local function enableFly()
    flyEnabled = true
    flyButton.Text = "Fly: ВКЛ"
    flyButton.BackgroundColor3 = Color3.fromRGB(60, 140, 60)
    
    local function setupFly(char)
        local humanoid = char:WaitForChild("Humanoid")
        local rootPart = char:WaitForChild("HumanoidRootPart")
        
        if bodyVelocity then bodyVelocity:Destroy() end
        if bodyGyro then bodyGyro:Destroy() end
        
        bodyGyro = Instance.new("BodyGyro")
        bodyGyro.MaxTorque = Vector3.new(400000, 400000, 400000)
        bodyGyro.P = 3000
        bodyGyro.CFrame = rootPart.CFrame
        bodyGyro.Parent = rootPart
        
        bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.MaxForce = Vector3.new(400000, 400000, 400000)
        bodyVelocity.Velocity = Vector3.new(0, 0, 0)
        bodyVelocity.P = 3000
        bodyVelocity.Parent = rootPart
        
        humanoid.PlatformStand = true
    end
    
    if character then
        setupFly(character)
    end
    
    flyConnection = RunService.RenderStepped:Connect(function()
        if flyEnabled and character and character:FindFirstChild("HumanoidRootPart") then
            local rootPart = character.HumanoidRootPart
            
            if bodyGyro then
                local camera = workspace.CurrentCamera
                if camera then
                    bodyGyro.CFrame = CFrame.new(rootPart.Position, rootPart.Position + camera.CFrame.LookVector)
                end
            end
            
            if bodyVelocity then
                local moveDirection = Vector3.new(0, 0, 0)
                
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                    moveDirection = moveDirection + workspace.CurrentCamera.CFrame.LookVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                    moveDirection = moveDirection - workspace.CurrentCamera.CFrame.LookVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                    moveDirection = moveDirection - workspace.CurrentCamera.CFrame.RightVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                    moveDirection = moveDirection + workspace.CurrentCamera.CFrame.RightVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                    moveDirection = moveDirection + Vector3.new(0, 1, 0)
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
                    moveDirection = moveDirection - Vector3.new(0, 1, 0)
                end
                
                if moveDirection.Magnitude > 0 then
                    bodyVelocity.Velocity = moveDirection.Unit * flySpeed
                else
                    bodyVelocity.Velocity = Vector3.new(0, 0, 0)
                end
            end
        end
    end)
end

local function disableFly()
    flyEnabled = false
    flyButton.Text = "Fly: ВЫКЛ"
    flyButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    
    if flyConnection then
        flyConnection:Disconnect()
        flyConnection = nil
    end
    
    if bodyVelocity then
        bodyVelocity:Destroy()
        bodyVelocity = nil
    end
    
    if bodyGyro then
        bodyGyro:Destroy()
        bodyGyro = nil
    end
    
    if character then
        local humanoid = character:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.PlatformStand = false
        end
    end
end

flyButton.MouseButton1Click:Connect(function()
    if flyEnabled then
        disableFly()
    else
        enableFly()
    end
end)

-- ================== ОБРАБОТЧИК РЕСПАВНА ==================
player.CharacterAdded:Connect(function(newChar)
    character = newChar
    
    if noclipEnabled then
        wait(0.1)
        for _, part in pairs(newChar:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
    
    if flyEnabled then
        wait(0.1)
        disableFly()
        enableFly()
    end
end)

Players.PlayerAdded:Connect(updatePlayerList)
Players.PlayerRemoving:Connect(function(plr)
    if selectedPlayer == plr then
        selectedPlayer = nil
        tpSelectButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    end
    updatePlayerList()
end)

-- ================== ФУНКЦИЯ ДЕАКТИВАЦИИ СКРИПТА ==================
local function deactivateScript()
    if noclipEnabled then disableNoclip() end
    if espEnabled then disableESP() end
    if flyEnabled then disableFly() end
    
    screenGui:Destroy()
end

-- ================== ЛОГИКА ОКНА ПОДТВЕРЖДЕНИЯ ==================
deleteButton.MouseButton1Click:Connect(function()
    confirmFrame.Visible = true
    backgroundFade.Visible = true
    backgroundFade.BackgroundTransparency = 0.7
    mainFrame.Visible = false
    playerSelectFrame.Visible = false
end)

yesButton.MouseButton1Click:Connect(function()
    deactivateScript()
end)

noButton.MouseButton1Click:Connect(function()
    confirmFrame.Visible = false
    backgroundFade.Visible = false
    mainFrame.Visible = true
end)

backgroundFade.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        confirmFrame.Visible = false
        backgroundFade.Visible = false
        mainFrame.Visible = true
    end
end)

updatePlayerList()
