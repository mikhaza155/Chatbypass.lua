
local function a()

-- Wait until the map is fully loaded

local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

-- Utility function to check if the map is "ready"
local function isMapLoaded()
    -- Consider the map loaded if Workspace has more than X children (adjust as needed)
    if #Workspace:GetChildren() > 5 then
        -- Optional: check that important objects exist
        if Workspace:FindFirstChild("Baseplate") or Workspace:FindFirstChild("Terrain") then
            return true
        end
    end
    return false
end

-- Wait loop
while not isMapLoaded() do
    RunService.Heartbeat:Wait() -- wait a frame
end

-- Optional small delay to ensure everything replicates to client
wait(0.5)

-- Map is now fully loaded
local StarterGui = game:GetService("StarterGui")

StarterGui:SetCore("SendNotification", {
    Title = "New Notification",
    Text = "The map is fully loaded.",
    Duration = 7.003
})
end






-- Executor Whitelist (English Version)

local function b()

local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local player = Players.LocalPlayer

-- Utility: send notification (silent if not supported)
local function notify(title, text, dur)
    pcall(function()
        if StarterGui and StarterGui.SetCore then
            StarterGui:SetCore("SendNotification", {
                Title = title or "Info",
                Text = text or "",
                Duration = dur or 4
            })
        end
    end)
end

-- List of heuristic indicators per executor
local indicators = {
    solara = { globals = {"solara", "Solara", "SOLARA", "Sol"}, funcs = {"sol_request", "solara_request"} },
    hydrogen = { globals = {"Hydrogen", "hydrogen", "Hyrdrogen"}, funcs = {"hydrogen_request"} },
    arceus = { globals = {"Arceus", "ArceusX", "arceus", "ArceusUI"}, funcs = {"arceus_request"} },
    delta = { globals = {"Delta", "delta", "DELTA_LOADED", "DeltaExecutor"}, funcs = {"delta_request"} },
    wave  = { globals = {"Wave", "wave", "WaveExecutor"}, funcs = {"wave_request"} },
}

-- Utility: check if a name exists in global environments
local function globalExists(name)
    local ok, value = pcall(function()
        if type(_G) == "table" and _G[name] ~= nil then return true end
        if type(getgenv) == "function" and type(getgenv()) == "table" and getgenv()[name] ~= nil then return true end
        if type(shared) == "table" and shared[name] ~= nil then return true end
        if _ENV and _ENV[name] ~= nil then return true end
        return false
    end)
    return ok and value or false
end

-- Utility: check if any indicator in a list exists
local function anyIndicatorPresent(list)
    for _, name in ipairs(list or {}) do
        if globalExists(name) then return true end
        local ok, v = pcall(function()
            if _G and _G[name] then return true end
            if getgenv and getgenv()[name] then return true end
            if shared and shared[name] then return true end
            if _ENV and _ENV[name] then return true end
            return false
        end)
        if ok and v then return true end
        local ok2, val2 = pcall(function()
            return tostring((_G and _G[name]) or (getgenv and getgenv()[name]) or (shared and shared[name]))
        end)
        if ok2 and val2 and val2 ~= "nil" then
            return true
        end
    end
    return false
end

-- Detect executor using combined heuristics
local function detectExecutor()
    local found = {}
    for name, info in pairs(indicators) do
        local okGlobals = anyIndicatorPresent(info.globals)
        local okFuncs = anyIndicatorPresent(info.funcs)
        if okGlobals or okFuncs then
            table.insert(found, name)
        end
    end

    -- Additional heuristics: check getgenv keys
    local gg = (type(getgenv) == "function" and getgenv()) or {}
    for k,_ in pairs(gg) do
        local kl = tostring(k):lower()
        if kl:find("sol") then return "solara" end
        if kl:find("hydrogen") or kl:find("hyd") then return "hydrogen" end
        if kl:find("arceus") then return "arceus" end
        if kl:find("delta") then return "delta" end
        if kl:find("wave") then return "wave" end
    end

    for _, v in ipairs(found) do
        if v == "solara" or v == "hydrogen" or v == "arceus" or v == "delta" or v == "wave" then
            return v
        end
    end

    return nil -- not detected
end

-- Main flow
local detected = detectExecutor()
local supported = false
if detected then
if detected == "solara" or "hydrogen" or detected == "arceus" or detected == "delta" or detected == "wave" then
        supported = true
    end
end

if supported then
    notify("Executor Allowed", "Detected executor: "..tostring(detected)..". Welcome!")
else
    notify("Executor Not Supported", "Your executor is not supported. You will be kicked in 4 seconds.")
    delay(4, function()
        pcall(function()
            if player and player.Kick then
                player:Kick("Your executor is not supported") -- reason "a", you can change later
            end
        end)
    end)
end
end

local function c()

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local StarterGui = game:GetService("StarterGui")

StarterGui:SetCore("SendNotification", {
    Title = "New Notification!",
    Text = "Loading...",
    Duration = 7,
    Icon = "rbxassetid://121106070017957"  -- ID da imagem do ícone
})

wait(0.3)

-- Serviços
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")

-- Criando a tela preta
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = PlayerGui
ScreenGui.ResetOnSpawn = false

local Background = Instance.new("Frame")
Background.Size = UDim2.new(1,0,1,0)
Background.Position = UDim2.new(0,0,0,0)
Background.BackgroundColor3 = Color3.new(0,0,0)
Background.BackgroundTransparency = 0.2
Background.Parent = ScreenGui

-- Criando a barra de loading
local LoadingBarFrame = Instance.new("Frame")
LoadingBarFrame.Size = UDim2.new(0.5,0,0.05,0)
LoadingBarFrame.Position = UDim2.new(0.25,0,0.45,0)
LoadingBarFrame.BackgroundColor3 = Color3.fromRGB(50,50,50)
LoadingBarFrame.Parent = Background

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0.2,0)
UICorner.Parent = LoadingBarFrame

-- Barra de preenchimento vermelho
local LoadingBar = Instance.new("Frame")
LoadingBar.Size = UDim2.new(0,0,1,0)
LoadingBar.Position = UDim2.new(0,0,0,0)
LoadingBar.BackgroundColor3 = Color3.fromRGB(255,0,0)
LoadingBar.BorderSizePixel = 0
LoadingBar.Parent = LoadingBarFrame

-- Texto "Loading..."
local LoadingText = Instance.new("TextLabel")
LoadingText.Size = UDim2.new(1,0,0.4,0)
LoadingText.Position = UDim2.new(0,0,-0.5,0)
LoadingText.BackgroundTransparency = 1
LoadingText.TextColor3 = Color3.new(1,1,1)
LoadingText.Font = Enum.Font.SourceSansBold
LoadingText.TextScaled = true
LoadingText.Text = "Loading."
LoadingText.Parent = LoadingBarFrame

-- Texto porcentagem
local PercentageText = Instance.new("TextLabel")
PercentageText.Size = UDim2.new(1,0,0.4,0)
PercentageText.Position = UDim2.new(0,0,1.1,0)
PercentageText.BackgroundTransparency = 1
PercentageText.TextColor3 = Color3.new(1,1,1)
PercentageText.Font = Enum.Font.SourceSans
PercentageText.TextScaled = true
PercentageText.Text = "0%"
PercentageText.Parent = LoadingBarFrame

-- Função para animar "Loading..."
spawn(function()
    local dots = 1
    while true do
        LoadingText.Text = "Loading" .. string.rep(".", dots)
        dots = dots + 1
        if dots > 3 then dots = 1 end
        wait(0.5)
    end
end)

-- Função para aumentar porcentagem e preencher barra
spawn(function()
    local percent = 0
    local speed = 3
    local timeCounter = 0

    while percent < 100 do
        wait(1)
        percent = percent + speed
        if percent > 100 then percent = 100 end
        LoadingBar.Size = UDim2.new(percent/100,0,1,0)
        PercentageText.Text = percent.."%"

        timeCounter = timeCounter + 1
        if timeCounter % 6 == 0 then
            -- alterna a velocidade entre 3 e 4 a cada 6 segundos
            if speed == 3 then
                speed = 4
            else
                speed = 3
            end
        end
    end

    -- Fade out do loading
    for i = 0,1,0.05 do
        Background.BackgroundTransparency = 0.2 + i*0.8
        LoadingBarFrame.BackgroundTransparency = i
        LoadingBar.BackgroundTransparency = i
        LoadingText.TextTransparency = i
        PercentageText.TextTransparency = i
        wait(0.03)
    end
    ScreenGui:Destroy()
end)
wait(30,6)
StarterGui:SetCore("SendNotification", {
    Title = "New Notification!",
    Text = "Script loaded, enjoy!",
    Duration = 7,
    Icon = "rbxassetid://121106070017957"  -- ID da imagem do ícone
})

wait(0.1)

loadstring(game:HttpGet("https://raw.githubusercontent.com/mikhaza155/intro1/refs/heads/main/intro1", true))()

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local ChatService = game:GetService("Chat")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

-- Helper para pegar a Head
local function getHead()
    local char = player.Character or player.CharacterAdded:Wait()
    return char:WaitForChild("Head", 5)
end

-- Criar GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FatalityChatBypasser"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 380, 0, 220)
frame.Position = UDim2.new(0.5, -190, 0.5, -110)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.BackgroundTransparency = 0.3
frame.BorderSizePixel = 0
frame.Parent = screenGui

local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 12)
uiCorner.Parent = frame

-- Top title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -16, 0, 36)
title.Position = UDim2.new(0, 8, 0, 6)
title.BackgroundTransparency = 1
title.Text = "Fatality"
title.TextColor3 = Color3.fromRGB(220, 40, 40)
title.Font = Enum.Font.FredokaOne
title.TextSize = 24
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextYAlignment = Enum.TextYAlignment.Center
title.Parent = frame

-- Texto principal
local mainText = Instance.new("TextLabel")
mainText.Size = UDim2.new(1, -24, 0, 40)
mainText.Position = UDim2.new(0, 12, 0, 56)
mainText.BackgroundTransparency = 1
mainText.Text = "chat bypasser v1.1"
mainText.TextColor3 = Color3.fromRGB(240,240,240)
mainText.Font = Enum.Font.FredokaOne
mainText.TextSize = 20
mainText.TextXAlignment = Enum.TextXAlignment.Center
mainText.TextYAlignment = Enum.TextYAlignment.Center
mainText.Parent = frame

-- Assinatura
local byText = Instance.new("TextLabel")
byText.Size = UDim2.new(1, -24, 0, 18)
byText.Position = UDim2.new(0, 12, 1, -26)
byText.BackgroundTransparency = 1
byText.Text = "by saiko scripts"
byText.TextColor3 = Color3.fromRGB(170,170,170)
byText.Font = Enum.Font.FredokaOne
byText.TextSize = 14
byText.TextXAlignment = Enum.TextXAlignment.Center
byText.TextYAlignment = Enum.TextYAlignment.Center
byText.Parent = frame

-- TextBox
local textBox = Instance.new("TextBox")
textBox.Size = UDim2.new(1, -40, 0, 44)
textBox.Position = UDim2.new(0, 20, 0, 110)
textBox.BackgroundColor3 = Color3.fromRGB(10,10,10)
textBox.BackgroundTransparency = 0.15
textBox.Text = ""
textBox.PlaceholderText = "Digite a mensagem e pressione Enter..."
textBox.ClearTextOnFocus = false
textBox.Font = Enum.Font.FredokaOne
textBox.TextSize = 18
textBox.TextColor3 = Color3.fromRGB(230,230,230)
textBox.TextXAlignment = Enum.TextXAlignment.Left
textBox.TextYAlignment = Enum.TextYAlignment.Center
textBox.Parent = frame

local tbCorner = Instance.new("UICorner")
tbCorner.CornerRadius = UDim.new(0, 8)
tbCorner.Parent = textBox

-- Botão enviar
local sendBtn = Instance.new("TextButton")
sendBtn.Size = UDim2.new(0, 84, 0, 36)
sendBtn.Position = UDim2.new(1, -96, 0, 164)
sendBtn.BackgroundColor3 = Color3.fromRGB(200,50,50)
sendBtn.Text = "Enviar"
sendBtn.Font = Enum.Font.FredokaOne
sendBtn.TextSize = 16
sendBtn.TextColor3 = Color3.fromRGB(255,255,255)
sendBtn.AutoButtonColor = true
sendBtn.Parent = frame

local sendCorner = Instance.new("UICorner")
sendCorner.CornerRadius = UDim.new(0, 8)
sendCorner.Parent = sendBtn

-- Função para enviar mensagem usando Chat:Chat
local function sendMessage(msg)
    if not msg or msg == "" then return end
    local head = getHead()
    if head and head.Parent then
        pcall(function()
            ChatService:Chat(head, tostring(msg), Enum.ChatColor.Blue)
        end)
    end
end

-- Eventos de envio
textBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        sendMessage(textBox.Text)
        textBox.Text = ""
    end
end)

sendBtn.MouseButton1Click:Connect(function()
    sendMessage(textBox.Text)
    textBox.Text = ""
end)

-- DRAG DA GUI
local dragging = false
local dragInput, mousePos, framePos

frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        mousePos = input.Position
        framePos = frame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

frame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - mousePos
        frame.Position = UDim2.new(framePos.X.Scale, framePos.X.Offset + delta.X, framePos.Y.Scale, framePos.Y.Offset + delta.Y)
    end
end)

-- TOGGLE MINIMIZAR/RESTORE COM ANIMAÇÃO (TECLA G)
local minimized = false
local tweenTime = 0.25

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.G then
        minimized = not minimized

        -- Frame tamanho e transparência
        local goalFrame = {}
        if minimized then
            goalFrame.Size = UDim2.new(0, 380, 0, 36)
            goalFrame.BackgroundTransparency = 1
        else
            goalFrame.Size = UDim2.new(0, 380, 0, 220)
            goalFrame.BackgroundTransparency = 0.3
        end
        TweenService:Create(frame, TweenInfo.new(tweenTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), goalFrame):Play()

        -- Textos fade
        for _, obj in pairs(frame:GetChildren()) do
            if obj:IsA("TextLabel") then
                TweenService:Create(obj, TweenInfo.new(tweenTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = minimized and 1 or 0}):Play()
            end
        end

        -- TextBox e botão: slide + fade
        local boxGoal = {TextTransparency = minimized and 1 or 0, BackgroundTransparency = minimized and 1 or 0}
        local btnGoal = {TextTransparency = minimized and 1 or 0, BackgroundTransparency = minimized and 1 or 0}

        if minimized then
            boxGoal.Position = UDim2.new(0, 20, 0, -60) -- sai para cima
            btnGoal.Position = UDim2.new(1, -96, 0, -80)
        else
            boxGoal.Position = UDim2.new(0, 20, 0, 110)
            btnGoal.Position = UDim2.new(1, -96, 0, 164)
        end

        TweenService:Create(textBox, TweenInfo.new(tweenTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), boxGoal):Play()
        TweenService:Create(sendBtn, TweenInfo.new(tweenTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), btnGoal):Play()
    end
end)

for i = 1, 800 do
    print("Fatality on top! " .. i)
end
wait(0.003)

StarterGui:SetCore("SendNotification", {
    Title = "New Notification!",
    Text = "Press G to minimize the GUI!",
    Duration = 7,
    Icon = "rbxassetid://121106070017957"  -- ID da imagem do ícone
})
end
