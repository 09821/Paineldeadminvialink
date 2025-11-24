-- Script de Admin Panel por PROJECT BRANZZ
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Variáveis globais
local Whitelist = {}
local SelectedPlayers = {}

-- Função para criar elementos de UI
function CreateElement(properties)
    local element = Instance.new(properties.ClassName)
    for property, value in pairs(properties) do
        if property ~= "ClassName" and property ~= "Parent" then
            element[property] = value
        end
    end
    if properties.Parent then
        element.Parent = properties.Parent
    end
    return element
end

-- GUI inicial para inserir link do servidor
local MainFrame = CreateElement({
    ClassName = "ScreenGui",
    Name = "ProjectBranzzAdmin",
    Parent = playerGui
})

local DragFrame = CreateElement({
    ClassName = "Frame",
    Name = "DragFrame",
    Parent = MainFrame,
    Size = UDim2.new(0, 350, 0, 200),
    Position = UDim2.new(0.5, -175, 0.5, -100),
    BackgroundColor3 = Color3.fromRGB(40, 40, 40),
    BorderSizePixel = 0,
    Active = true,
    Draggable = true
})

CreateElement({
    ClassName = "TextLabel",
    Name = "Title",
    Parent = DragFrame,
    Size = UDim2.new(1, 0, 0, 30),
    BackgroundColor3 = Color3.fromRGB(30, 30, 30),
    Text = "PROJECT BRANZZ - ADMIN PANEL",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextScaled = true,
    Font = Enum.Font.GothamBold
})

local ServerLinkBox = CreateElement({
    ClassName = "TextBox",
    Name = "ServerLink",
    Parent = DragFrame,
    Size = UDim2.new(0.8, 0, 0, 40),
    Position = UDim2.new(0.1, 0, 0.3, 0),
    BackgroundColor3 = Color3.fromRGB(60, 60, 60),
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Text = "Cole o link do servidor privado aqui",
    PlaceholderText = "Link do servidor privado",
    TextScaled = true,
    ClearTextOnFocus = false
})

local EnterButton = CreateElement({
    ClassName = "TextButton",
    Name = "EnterButton",
    Parent = DragFrame,
    Size = UDim2.new(0.6, 0, 0, 40),
    Position = UDim2.new(0.2, 0, 0.6, 0),
    BackgroundColor3 = Color3.fromRGB(0, 100, 0),
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Text = "ENTER",
    TextScaled = true,
    Font = Enum.Font.GothamBold
})

-- Tela de carregamento
local LoadingScreen = CreateElement({
    ClassName = "ScreenGui",
    Name = "LoadingScreen",
    Parent = playerGui,
    Enabled = false
})

local LoadingFrame = CreateElement({
    ClassName = "Frame",
    Name = "LoadingFrame",
    Parent = LoadingScreen,
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
    BorderSizePixel = 0
})

CreateElement({
    ClassName = "TextLabel",
    Name = "LoadingTitle",
    Parent = LoadingFrame,
    Size = UDim2.new(1, 0, 0, 100),
    Position = UDim2.new(0, 0, 0.3, 0),
    BackgroundTransparency = 1,
    Text = "☣️ ADMIN PANEL YOUR SERVER🔰\nBy PROJECT BRANZZ",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextScaled = true,
    Font = Enum.Font.GothamBold,
    TextYAlignment = Enum.TextYAlignment.Bottom
})

CreateElement({
    ClassName = "TextLabel",
    Name = "DiscordLink",
    Parent = LoadingFrame,
    Size = UDim2.new(1, 0, 0, 50),
    Position = UDim2.new(0, 0, 0.4, 0),
    BackgroundTransparency = 1,
    Text = "https://discord.gg/9mgeETXVj",
    TextColor3 = Color3.fromRGB(0, 100, 255),
    TextScaled = true,
    Font = Enum.Font.Gotham
})

local ProgressBar = CreateElement({
    ClassName = "Frame",
    Name = "ProgressBarBack",
    Parent = LoadingFrame,
    Size = UDim2.new(0.6, 0, 0, 30),
    Position = UDim2.new(0.2, 0, 0.6, 0),
    BackgroundColor3 = Color3.fromRGB(60, 60, 60),
    BorderSizePixel = 0
})

local ProgressBarFill = CreateElement({
    ClassName = "Frame",
    Name = "ProgressBarFill",
    Parent = ProgressBar,
    Size = UDim2.new(0, 0, 1, 0),
    BackgroundColor3 = Color3.fromRGB(0, 200, 0),
    BorderSizePixel = 0
})

local ProgressText = CreateElement({
    ClassName = "TextLabel",
    Name = "ProgressText",
    Parent = ProgressBar,
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Text = "0%",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextScaled = true,
    Font = Enum.Font.GothamBold
})

-- GUI principal do admin
local AdminGUI = CreateElement({
    ClassName = "ScreenGui",
    Name = "AdminMainGUI",
    Parent = playerGui,
    Enabled = false
})

local MainAdminFrame = CreateElement({
    ClassName = "Frame",
    Name = "MainAdminFrame",
    Parent = AdminGUI,
    Size = UDim2.new(0, 500, 0, 400),
    Position = UDim2.new(0.5, -250, 0.5, -200),
    BackgroundColor3 = Color3.fromRGB(40, 40, 40),
    BorderSizePixel = 0,
    Active = true,
    Draggable = true
})

-- Barra de título
local TitleBar = CreateElement({
    ClassName = "Frame",
    Name = "TitleBar",
    Parent = MainAdminFrame,
    Size = UDim2.new(1, 0, 0, 30),
    BackgroundColor3 = Color3.fromRGB(30, 30, 30),
    BorderSizePixel = 0
})

CreateElement({
    ClassName = "TextLabel",
    Name = "Title",
    Parent = TitleBar,
    Size = UDim2.new(0.7, 0, 1, 0),
    BackgroundTransparency = 1,
    Text = "Project Branzz",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextScaled = true,
    Font = Enum.Font.GothamBold
})

local MinimizeBtn = CreateElement({
    ClassName = "TextButton",
    Name = "MinimizeBtn",
    Parent = TitleBar,
    Size = UDim2.new(0, 30, 1, 0),
    Position = UDim2.new(0.7, 0, 0, 0),
    BackgroundColor3 = Color3.fromRGB(50, 50, 50),
    Text = "-",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextScaled = true
})

local MaximizeBtn = CreateElement({
    ClassName = "TextButton",
    Name = "MaximizeBtn",
    Parent = TitleBar,
    Size = UDim2.new(0, 30, 1, 0),
    Position = UDim2.new(0.8, 0, 0, 0),
    BackgroundColor3 = Color3.fromRGB(50, 50, 50),
    Text = "+",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextScaled = true
})

local CloseBtn = CreateElement({
    ClassName = "TextButton",
    Name = "CloseBtn",
    Parent = TitleBar,
    Size = UDim2.new(0, 30, 1, 0),
    Position = UDim2.new(0.9, 0, 0, 0),
    BackgroundColor3 = Color3.fromRGB(200, 0, 0),
    Text = "X",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextScaled = true
})

-- Abas
local TabContainer = CreateElement({
    ClassName = "Frame",
    Name = "TabContainer",
    Parent = MainAdminFrame,
    Size = UDim2.new(1, 0, 1, -30),
    Position = UDim2.new(0, 0, 0, 30),
    BackgroundColor3 = Color3.fromRGB(50, 50, 50),
    BorderSizePixel = 0
})

-- Aba 1: Rules
local RulesTab = CreateElement({
    ClassName = "ScrollingFrame",
    Name = "RulesTab",
    Parent = TabContainer,
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundColor3 = Color3.fromRGB(50, 50, 50),
    ScrollBarThickness = 8,
    Visible = true
})

local WhitelistBtn = CreateElement({
    ClassName = "TextButton",
    Name = "WhitelistBtn",
    Parent = RulesTab,
    Size = UDim2.new(0.8, 0, 0, 40),
    Position = UDim2.new(0.1, 0, 0, 10),
    BackgroundColor3 = Color3.fromRGB(0, 100, 0),
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Text = "1: WHITE LIST",
    TextScaled = true,
    Font = Enum.Font.GothamBold
})

local AntiLagBtn = CreateElement({
    ClassName = "TextButton",
    Name = "AntiLagBtn",
    Parent = RulesTab,
    Size = UDim2.new(0.8, 0, 0, 40),
    Position = UDim2.new(0.1, 0, 0, 60),
    BackgroundColor3 = Color3.fromRGB(0, 100, 0),
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Text = "2: ANTI-LAG",
    TextScaled = true,
    Font = Enum.Font.GothamBold
})

-- Aba 2: Functions
local FunctionsTab = CreateElement({
    ClassName = "ScrollingFrame",
    Name = "FunctionsTab",
    Parent = TabContainer,
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundColor3 = Color3.fromRGB(50, 50, 50),
    ScrollBarThickness = 8,
    Visible = false
})

local FakeKickBtn = CreateElement({
    ClassName = "TextButton",
    Name = "FakeKickBtn",
    Parent = FunctionsTab,
    Size = UDim2.new(0.8, 0, 0, 40),
    Position = UDim2.new(0.1, 0, 0, 10),
    BackgroundColor3 = Color3.fromRGB(200, 100, 0),
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Text = "🚫 Fake Kick",
    TextScaled = true,
    Font = Enum.Font.GothamBold
})

local LagServerBtn = CreateElement({
    ClassName = "TextButton",
    Name = "LagServerBtn",
    Parent = FunctionsTab,
    Size = UDim2.new(0.8, 0, 0, 40),
    Position = UDim2.new(0.1, 0, 0, 60),
    BackgroundColor3 = Color3.fromRGB(200, 100, 0),
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Text = "📣 Lag Serv",
    TextScaled = true,
    Font = Enum.Font.GothamBold
})

-- Aba 3: Admin Server
local AdminServerTab = CreateElement({
    ClassName = "ScrollingFrame",
    Name = "AdminServerTab",
    Parent = TabContainer,
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundColor3 = Color3.fromRGB(50, 50, 50),
    ScrollBarThickness = 8,
    Visible = false
})

local SelectKickBtn = CreateElement({
    ClassName = "TextButton",
    Name = "SelectKickBtn",
    Parent = AdminServerTab,
    Size = UDim2.new(0.8, 0, 0, 40),
    Position = UDim2.new(0.1, 0, 0, 10),
    BackgroundColor3 = Color3.fromRGB(200, 0, 0),
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Text = "1: Select Kick Player",
    TextScaled = true,
    Font = Enum.Font.GothamBold
})

local ServerOffBtn = CreateElement({
    ClassName = "TextButton",
    Name = "ServerOffBtn",
    Parent = AdminServerTab,
    Size = UDim2.new(0.8, 0, 0, 40),
    Position = UDim2.new(0.1, 0, 0, 60),
    BackgroundColor3 = Color3.fromRGB(100, 0, 0),
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Text = "📴 Server Off visual",
    TextScaled = true,
    Font = Enum.Font.GothamBold
})

-- GUI da Whitelist
local WhitelistGUI = CreateElement({
    ClassName = "ScreenGui",
    Name = "WhitelistGUI",
    Parent = playerGui,
    Enabled = false
})

local WhitelistFrame = CreateElement({
    ClassName = "Frame",
    Name = "WhitelistFrame",
    Parent = WhitelistGUI,
    Size = UDim2.new(0, 300, 0, 400),
    Position = UDim2.new(0.5, -150, 0.5, -200),
    BackgroundColor3 = Color3.fromRGB(40, 40, 40),
    BorderSizePixel = 0,
    Active = true,
    Draggable = true
})

CreateElement({
    ClassName = "TextLabel",
    Name = "WhitelistTitle",
    Parent = WhitelistFrame,
    Size = UDim2.new(1, 0, 0, 30),
    BackgroundColor3 = Color3.fromRGB(30, 30, 30),
    Text = "WHITELIST - PLAYERS",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextScaled = true,
    Font = Enum.Font.GothamBold
})

local WhitelistScroll = CreateElement({
    ClassName = "ScrollingFrame",
    Name = "WhitelistScroll",
    Parent = WhitelistFrame,
    Size = UDim2.new(1, 0, 1, -70),
    Position = UDim2.new(0, 0, 0, 30),
    BackgroundColor3 = Color3.fromRGB(50, 50, 50),
    ScrollBarThickness = 8
})

local CloseWhitelistBtn = CreateElement({
    ClassName = "TextButton",
    Name = "CloseWhitelistBtn",
    Parent = WhitelistFrame,
    Size = UDim2.new(0.6, 0, 0, 30),
    Position = UDim2.new(0.2, 0, 1, -40),
    BackgroundColor3 = Color3.fromRGB(200, 0, 0),
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Text = "FECHAR",
    TextScaled = true,
    Font = Enum.Font.GothamBold
})

-- GUI de seleção de players para kick
local SelectKickGUI = CreateElement({
    ClassName = "ScreenGui",
    Name = "SelectKickGUI",
    Parent = playerGui,
    Enabled = false
})

local SelectKickFrame = CreateElement({
    ClassName = "Frame",
    Name = "SelectKickFrame",
    Parent = SelectKickGUI,
    Size = UDim2.new(0, 300, 0, 400),
    Position = UDim2.new(0.5, -150, 0.5, -200),
    BackgroundColor3 = Color3.fromRGB(40, 40, 40),
    BorderSizePixel = 0,
    Active = true,
    Draggable = true
})

CreateElement({
    ClassName = "TextLabel",
    Name = "SelectKickTitle",
    Parent = SelectKickFrame,
    Size = UDim2.new(1, 0, 0, 30),
    BackgroundColor3 = Color3.fromRGB(30, 30, 30),
    Text = "SELECT PLAYERS TO KICK",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextScaled = true,
    Font = Enum.Font.GothamBold
})

local SelectKickScroll = CreateElement({
    ClassName = "ScrollingFrame",
    Name = "SelectKickScroll",
    Parent = SelectKickFrame,
    Size = UDim2.new(1, 0, 1, -70),
    Position = UDim2.new(0, 0, 0, 30),
    BackgroundColor3 = Color3.fromRGB(50, 50, 50),
    ScrollBarThickness = 8
})

local ConfirmKickBtn = CreateElement({
    ClassName = "TextButton",
    Name = "ConfirmKickBtn",
    Parent = SelectKickFrame,
    Size = UDim2.new(0.6, 0, 0, 30),
    Position = UDim2.new(0.2, 0, 1, -40),
    BackgroundColor3 = Color3.fromRGB(200, 0, 0),
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Text = "CONFIRMAR KICK",
    TextScaled = true,
    Font = Enum.Font.GothamBold
})

-- Funções
function ShowLoadingScreen()
    LoadingScreen.Enabled = true
    local progress = 0
    local connection
    
    connection = RunService.Heartbeat:Connect(function(delta)
        progress = progress + (delta / 3)
        if progress >= 1 then
            progress = 1
            connection:Disconnect()
            
            wait(0.5)
            LoadingScreen.Enabled = false
            AdminGUI.Enabled = true
        end
        
        ProgressBarFill.Size = UDim2.new(progress, 0, 1, 0)
        ProgressText.Text = math.floor(progress * 100) .. "%"
    end)
end

function PopulatePlayerList(scrollFrame, isWhitelist)
    for _, child in ipairs(scrollFrame:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end
    
    local players = Players:GetPlayers()
    local yPosition = 0
    
    for _, plr in ipairs(players) do
        local playerBtn = CreateElement({
            ClassName = "TextButton",
            Name = plr.Name,
            Parent = scrollFrame,
            Size = UDim2.new(0.9, 0, 0, 30),
            Position = UDim2.new(0.05, 0, 0, yPosition),
            BackgroundColor3 = Color3.fromRGB(60, 60, 60),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Text = plr.Name,
            TextScaled = true,
            Font = Enum.Font.Gotham
        })
        
        if isWhitelist and Whitelist[plr.Name] then
            playerBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
        elseif not isWhitelist and SelectedPlayers[plr.Name] then
            playerBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
        end
        
        playerBtn.MouseButton1Click:Connect(function()
            if isWhitelist then
                if Whitelist[plr.Name] then
                    Whitelist[plr.Name] = nil
                    playerBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
                else
                    Whitelist[plr.Name] = true
                    playerBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
                end
            else
                if SelectedPlayers[plr.Name] then
                    SelectedPlayers[plr.Name] = nil
                    playerBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
                else
                    SelectedPlayers[plr.Name] = true
                    playerBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
                end
                
                -- Atualizar estado do botão Server Off
                ServerOffBtn.BackgroundColor3 = next(SelectedPlayers) and Color3.fromRGB(200, 0, 0) or Color3.fromRGB(100, 0, 0)
            end
        end)
        
        yPosition = yPosition + 35
    end
    
    scrollFrame.CanvasSize = UDim2.new(0, 0, 0, yPosition)
end

function ApplyAntiLag()
    -- Reduz qualidade gráfica
    settings().Rendering.QualityLevel = 1
    
    -- Remove efeitos visuais
    local lighting = game:GetService("Lighting")
    lighting.Brightness = 2
    lighting.GlobalShadows = false
    lighting.FogEnd = 1000000
    
    -- Otimizações para performance
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Part") then
            obj.Material = Enum.Material.Plastic
        end
    end
end

function FakeKickNonWhitelisted()
    for _, plr in ipairs(Players:GetPlayers()) do
        if not Whitelist[plr.Name] and plr ~= player then
            -- Simula kick visual (apenas para o jogador local)
            local fakeGui = CreateElement({
                ClassName = "ScreenGui",
                Parent = plr:FindFirstChild("PlayerGui") or Instance.new("PlayerGui", plr)
            })
            
            local kickFrame = CreateElement({
                ClassName = "Frame",
                Parent = fakeGui,
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                BorderSizePixel = 0
            })
            
            CreateElement({
                ClassName = "TextLabel",
                Parent = kickFrame,
                Size = UDim2.new(1, 0, 0, 50),
                Position = UDim2.new(0, 0, 0.5, -25),
                BackgroundTransparency = 1,
                Text = "YOU HAVE BEEN KICKED FROM THE GAME",
                TextColor3 = Color3.fromRGB(255, 0, 0),
                TextScaled = true,
                Font = Enum.Font.GothamBold
            })
        end
    end
end

function LagNonWhitelisted()
    -- Simula lag para jogadores não whitelistados
    for _, plr in ipairs(Players:GetPlayers()) do
        if not Whitelist[plr.Name] and plr ~= player then
            spawn(function()
                while Whitelist[plr.Name] == nil do
                    -- Cria lixo para causar lag
                    for i = 1, 100 do
                        local part = Instance.new("Part")
                        part.Parent = workspace
                        part.Anchored = true
                        part.Position = Vector3.new(0, 1000, 0)
                        game:GetService("Debris"):AddItem(part, 0.1)
                    end
                    wait(0.1)
                end
            end)
        end
    end
end

function FindRemoteEvent()
    -- Procura por RemoteEvents no jogo
    local events = {}
    
    -- Verifica se PostieSent existe
    local postieSent = game:GetService("ReplicatedStorage"):FindFirstChild("PostieSent")
    if postieSent and postieSent:IsA("RemoteEvent") then
        table.insert(events, postieSent)
    end
    
    -- Procura por outros RemoteEvents
    for _, obj in ipairs(game:GetDescendants()) do
        if obj:IsA("RemoteEvent") and not table.find(events, obj) then
            table.insert(events, obj)
        end
    end
    
    return events
end

function ServerOffVisual()
    local events = FindRemoteEvent()
    
    for plrName, _ in pairs(SelectedPlayers) do
        local targetPlayer = Players:FindFirstChild(plrName)
        if targetPlayer then
            for _, event in ipairs(events) do
                -- Envia eventos falsos para causar o efeito visual
                for i = 1, 10 do
                    event:FireServer(math.random(), "ServerOff", targetPlayer)
                    wait(0.05)
                end
            end
        end
    end
end

-- Eventos dos botões
EnterButton.MouseButton1Click:Connect(function()
    local serverLink = ServerLinkBox.Text
    if serverLink ~= "" then
        MainFrame.Enabled = false
        ShowLoadingScreen()
    end
end)

MinimizeBtn.MouseButton1Click:Connect(function()
    MainAdminFrame.Size = UDim2.new(0, 500, 0, 30)
    TabContainer.Visible = false
end)

MaximizeBtn.MouseButton1Click:Connect(function()
    MainAdminFrame.Size = UDim2.new(0, 500, 0, 400)
    TabContainer.Visible = true
end)

CloseBtn.MouseButton1Click:Connect(function()
    AdminGUI.Enabled = false
end)

WhitelistBtn.MouseButton1Click:Connect(function()
    WhitelistGUI.Enabled = true
    PopulatePlayerList(WhitelistScroll, true)
end)

AntiLagBtn.MouseButton1Click:Connect(function()
    ApplyAntiLag()
end)

FakeKickBtn.MouseButton1Click:Connect(function()
    FakeKickNonWhitelisted()
end)

LagServerBtn.MouseButton1Click:Connect(function()
    LagNonWhitelisted()
end)

SelectKickBtn.MouseButton1Click:Connect(function()
    SelectKickGUI.Enabled = true
    PopulatePlayerList(SelectKickScroll, false)
end)

ServerOffBtn.MouseButton1Click:Connect(function()
    if next(SelectedPlayers) then
        ServerOffVisual()
    end
end)

CloseWhitelistBtn.MouseButton1Click:Connect(function()
    WhitelistGUI.Enabled = false
end)

ConfirmKickBtn.MouseButton1Click:Connect(function()
    SelectKickGUI.Enabled = false
end)

-- Inicialização
ServerOffBtn.BackgroundColor3 = Color3.fromRGB(100, 0, 0) -- Inicialmente desativado

print("PROJECT BRANZZ ADMIN PANEL CARREGADO!")
print("DISCORD: https://discord.gg/9mgeETXVj")
