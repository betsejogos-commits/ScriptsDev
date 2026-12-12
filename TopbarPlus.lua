local Library = "https://raw.githubusercontent.com/MemberLol/TopBarPlus/refs/heads/main/Library"

local genv = (getgenv and getgenv()) or _G
genv.TopbarPlusLibrary = nil

local source = game:HttpGet(Library)
local Icon = loadstring(source)()

local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Função para notificações
local function say(title, text)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = title,
            Text = text,
            Duration = 3,
        })
    end)
end

-- ============================================================
-- UI DE UPDATE LOG (FUNÇÃO)
-- ============================================================
local function ShowUpdateLog()
    -- Se já estiver aberto, fecha (Toggle)
    local existing = playerGui:FindFirstChild("UpdateLogGui")
    if existing then
        existing:Destroy()
        return
    end

    -- Cores Principais
    local colorBg = Color3.fromRGB(30, 15, 15)
    local colorRed = Color3.fromRGB(200, 30, 30)
    local colorDarkRed = Color3.fromRGB(80, 15, 15)
    local colorText = Color3.fromRGB(255, 255, 255)

    -- Criar a ScreenGui
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "UpdateLogGui"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = playerGui

    -- Frame Principal
    local mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(0, 650, 0, 420)
    mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    mainFrame.BackgroundColor3 = colorBg
    mainFrame.BorderSizePixel = 0
    mainFrame.Parent = screenGui
    Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 10)
    Instance.new("UIStroke", mainFrame).Color = Color3.fromRGB(255, 100, 100)
    Instance.new("UIStroke", mainFrame).Thickness = 2

    -- Top Bar (Cabeçalho)
    local topBar = Instance.new("Frame")
    topBar.Size = UDim2.new(1, 0, 0, 50)
    topBar.BackgroundColor3 = Color3.fromRGB(20, 10, 10)
    topBar.BorderSizePixel = 0
    topBar.Parent = mainFrame
    Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 10)
    Instance.new("UIStroke", topBar).Color = Color3.fromRGB(255, 100, 100)
    Instance.new("UIStroke", topBar).Thickness = 2

    local newsIcon = Instance.new("TextLabel")
    newsIcon.Size = UDim2.new(0, 60, 0, 30)
    newsIcon.Position = UDim2.new(0, 10, 0, 10)
    newsIcon.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
    newsIcon.Text = "NEWS"
    newsIcon.TextColor3 = colorRed
    newsIcon.Font = Enum.Font.GothamBlack
    newsIcon.TextSize = 14
    newsIcon.Parent = topBar
    Instance.new("UICorner", newsIcon).CornerRadius = UDim.new(0, 4)

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(0, 200, 1, 0)
    title.Position = UDim2.new(0, 80, 0, 0)
    title.BackgroundTransparency = 1
    title.Text = "Update Log"
    title.TextColor3 = colorText
    title.Font = Enum.Font.GothamBlack
    title.TextSize = 28
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = topBar

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 35, 0, 35)
    closeBtn.Position = UDim2.new(1, -45, 0, 7)
    closeBtn.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
    closeBtn.Text = "X"
    closeBtn.TextColor3 = colorText
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 20
    closeBtn.Parent = topBar
    Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)
    Instance.new("UIStroke", closeBtn).Color = Color3.fromRGB(255, 150, 150)

    closeBtn.MouseButton1Click:Connect(function()
        screenGui:Destroy()
    end)

    -- Container de Conteúdo
    local contentFrame = Instance.new("Frame")
    contentFrame.Size = UDim2.new(1, -20, 1, -70)
    contentFrame.Position = UDim2.new(0, 10, 0, 60)
    contentFrame.BackgroundTransparency = 1
    contentFrame.Parent = mainFrame

    -- Painel Esquerdo (Conteúdo)
    local leftPanel = Instance.new("Frame")
    leftPanel.Size = UDim2.new(0.65, -5, 1, 0)
    leftPanel.BackgroundColor3 = Color3.fromRGB(20, 15, 15)
    leftPanel.BorderSizePixel = 0
    leftPanel.Parent = contentFrame
    Instance.new("UICorner", leftPanel).CornerRadius = UDim.new(0, 6)
    Instance.new("UIStroke", leftPanel).Color = Color3.fromRGB(255, 100, 100)

    local leftHeader = Instance.new("Frame")
    leftHeader.Size = UDim2.new(1, 0, 0, 40)
    leftHeader.BackgroundColor3 = colorDarkRed
    leftHeader.BorderSizePixel = 0
    leftHeader.Parent = leftPanel
    Instance.new("UICorner", leftHeader).CornerRadius = UDim.new(0, 6)

    local leftHeaderText = Instance.new("TextLabel")
    leftHeaderText.Size = UDim2.new(1, 0, 1, 0)
    leftHeaderText.BackgroundTransparency = 1
    leftHeaderText.Text = "Update 1"
    leftHeaderText.TextColor3 = colorText
    leftHeaderText.Font = Enum.Font.GothamBold
    leftHeaderText.TextSize = 22
    leftHeaderText.Parent = leftHeader

    -- Lista de Texto do Painel Esquerdo
    local textList = Instance.new("Frame")
    textList.Size = UDim2.new(1, -20, 1, -60)
    textList.Position = UDim2.new(0, 10, 0, 50)
    textList.BackgroundTransparency = 1
    textList.Parent = leftPanel

    local listLayout = Instance.new("UIListLayout")
    listLayout.Padding = UDim.new(0, 5)
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    listLayout.Parent = textList

    -- Função para atualizar o texto da esquerda
    local function UpdateLeftPanel(headerText, notes)
        leftHeaderText.Text = headerText
        for _, child in ipairs(textList:GetChildren()) do
            if child:IsA("Frame") then child:Destroy() end
        end
        
        for i, text in ipairs(notes) do
            local textBg = Instance.new("Frame")
            textBg.Size = UDim2.new(1, 0, 0, 30)
            textBg.BackgroundColor3 = (i % 2 == 0) and Color3.fromRGB(35, 15, 15) or Color3.fromRGB(25, 10, 10)
            textBg.BorderSizePixel = 0
            textBg.LayoutOrder = i
            textBg.Parent = textList

            local textLabel = Instance.new("TextLabel")
            textLabel.Size = UDim2.new(1, -10, 1, 0)
            textLabel.Position = UDim2.new(0, 10, 0, 0)
            textLabel.BackgroundTransparency = 1
            textLabel.Text = text
            textLabel.TextColor3 = colorText
            textLabel.Font = Enum.Font.GothamBold
            textLabel.TextSize = 14
            textLabel.TextXAlignment = Enum.TextXAlignment.Left
            textLabel.Parent = textBg
        end
    end

    -- Inicializa com o Update 1
    UpdateLeftPanel("Update 1", {
        "Fluent UI adicionada.",
        "Auto Farm Level refeito.",
        "Fast Attack 6x implementado.",
        "Melhorias no Bring Mob."
    })

    -- Painel Direito (Abas)
    local rightPanel = Instance.new("Frame")
    rightPanel.Size = UDim2.new(0.35, -5, 1, 0)
    rightPanel.Position = UDim2.new(0.65, 5, 0, 0)
    rightPanel.BackgroundTransparency = 1
    rightPanel.Parent = contentFrame

    local rightLayout = Instance.new("UIListLayout")
    rightLayout.Padding = UDim.new(0, 10)
    rightLayout.SortOrder = Enum.SortOrder.LayoutOrder
    rightLayout.Parent = rightPanel

    -- Função para criar as abas
    local function createTab(text, order, callback)
        local tab = Instance.new("TextButton")
        tab.Size = UDim2.new(1, 0, 0, 100)
        tab.BackgroundColor3 = colorRed
        tab.Text = ""
        tab.BorderSizePixel = 0
        tab.LayoutOrder = order
        tab.Parent = rightPanel
        Instance.new("UICorner", tab).CornerRadius = UDim.new(0, 6)
        Instance.new("UIStroke", tab).Color = Color3.fromRGB(255, 150, 150)

        local gradient = Instance.new("UIGradient")
        gradient.Color = ColorSequence.new{
            ColorSequenceKeypoint.new(0, Color3.fromRGB(180, 20, 20)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(100, 10, 10))
        }
        gradient.Rotation = 90
        gradient.Parent = tab

        local bottomStrip = Instance.new("Frame")
        bottomStrip.Size = UDim2.new(1, 0, 0, 35)
        bottomStrip.Position = UDim2.new(0, 0, 1, -35)
        bottomStrip.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
        bottomStrip.BorderSizePixel = 0
        bottomStrip.Parent = tab
        Instance.new("UICorner", bottomStrip).CornerRadius = UDim.new(0, 6)

        local tabText = Instance.new("TextLabel")
        tabText.Size = UDim2.new(1, 0, 1, 0)
        tabText.BackgroundTransparency = 1
        tabText.Text = text
        tabText.TextColor3 = colorText
        tabText.Font = Enum.Font.GothamBold
        tabText.TextSize = 16
        tabText.ZIndex = 2
        tabText.Parent = tab

        -- Animação e Clique
        tab.MouseEnter:Connect(function()
            TweenService:Create(tab, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(255, 60, 60)}):Play()
        end)
        
        tab.MouseLeave:Connect(function()
            TweenService:Create(tab, TweenInfo.new(0.2), {BackgroundColor3 = colorRed}):Play()
        end)
        
        tab.MouseButton1Click:Connect(function()
            if callback then callback() end
        end)
    end

    -- Criar as abas com conteúdos diferentes
    createTab("Update 1 -- Fluent", 1, function()
        UpdateLeftPanel("Update 1", {
            "Fluent UI adicionada.",
            "Auto Farm Level refeito.",
            "Fast Attack 6x implementado.",
            "Melhorias no Bring Mob."
        })
    end)
    
    createTab("Update 2 -- More Things", 2, function()
        UpdateLeftPanel("Update 2", {
            "Adicionado Auto V3 e Auto Haki.",
            "Novas opções na Shop.",
            "Sistema de Key removido.",
            "Melhorias no script mobile."
        })
    end)
    
    createTab("Update 3 -- TopbBarPlus", 3, function()
        UpdateLeftPanel("Update 3", {
            "Nova interface no TopbarPlus.",
            "Botões Updates, Version e Credits.",
            "UI de Update Log adicionada.",
            "Script otimizado para mobile."
        })
    end)
end

-- ============================================================
-- BOTÕES DO TOPBAR (LADO ESQUERDO)
-- ============================================================

-- Botão 1: Updates
Icon.new()
    :setName("UpdatesButton")
    :setLabel("Updates 🔥")
    :setCaption("Ver o log de atualizações")
    :setLeft()
    :oneClick()
    .selected:Connect(function()
        ShowUpdateLog()
    end)

-- Botão 2: Version
Icon.new()
    :setName("VersionButton")
    :setLabel("Version")
    :setCaption("Versão atual do script")
    :setLeft()
    :oneClick()
    .selected:Connect(function()
        say("Version", "W-Nickz Hub | v1.0.0 (Beta)")
    end)

-- Botão 3: Credits
Icon.new()
    :setName("CreditsButton")
    :setLabel("Credits")
    :setCaption("Criadores do Hub")
    :setLeft()
    :oneClick()
    .selected:Connect(function()
        say("Credits", "Criado por AXREX & W-Nickz")
    end)