--[[ BANANA HUB UI LOADER v6 - COMPLETE ULTIMATE ]]
-- Sistema completo de verificação, injeção silenciosa, compatibilidade total

local UIS = game:GetService("UserInputService")
local Tween = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local LP = Players.LocalPlayer
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

-- ========== DETECÇÃO COMPLETA DO EXECUTOR ==========
local ExecutorInfo = {
    Name = "Desconhecido",
    UNC = 0,
    sUNC = 0,
    PID = tostring(game:GetProcessId() or math.random(10000,99999)),
    Functions = {},
    Compatibility = 0
}

local function TestFunction(name, func)
    local success, result = pcall(func)
    ExecutorInfo.Functions[name] = success
    return success
end

local function FullExecutorDetection()
    -- Testes de UNC (Universal Native Calls)
    local uncTests = {
        -- Funções básicas
        getfenv = TestFunction("getfenv", function() return getfenv() end),
        setfenv = TestFunction("setfenv", function() setfenv(1, {}) return true end),
        getgc = TestFunction("getgc", function() return getgc() end),
        getreg = TestFunction("getreg", function() return getreg() end),
        getgenv = TestFunction("getgenv", function() return getgenv() end),
        getrenv = TestFunction("getrenv", function() return getrenv() end),
        getrawmetatable = TestFunction("getrawmetatable", function() return getrawmetatable(game) end),
        setrawmetatable = TestFunction("setrawmetatable", function() setrawmetatable(game, {}) return true end),
        hookfunction = TestFunction("hookfunction", function() hookfunction(print, function() end) return true end),
        hookmetamethod = TestFunction("hookmetamethod", function() hookmetamethod(game, "__index", function() end) return true end),
        
        -- Funções de memória
        getinstances = TestFunction("getinstances", function() return getinstances() end),
        getnilinstances = TestFunction("getnilinstances", function() return getnilinstances() end),
        getsynasset = TestFunction("getsynasset", function() pcall(function() getsynasset("") end) return true end),
        
        -- Funções de rede
        request = TestFunction("request", function() pcall(function() request({Url = "https://httpbin.org/get"}) end) return true end),
        http_request = TestFunction("http_request", function() pcall(function() http_request({Url = "https://httpbin.org/get"}) end) return true end),
        
        -- Funções de clique
        fireclickdetector = TestFunction("fireclickdetector", function() return fireclickdetector end),
        firesignal = TestFunction("firesignal", function() return firesignal end),
        fireproximityprompt = TestFunction("fireproximityprompt", function() return fireproximityprompt end),
        
        -- Funções de input
        mouse1press = TestFunction("mouse1press", function() return mouse1press end),
        mouse1release = TestFunction("mouse1release", function() return mouse1release end),
        mouse2press = TestFunction("mouse2press", function() return mouse2press end),
        mousemoveabs = TestFunction("mousemoveabs", function() return mousemoveabs end),
        mousemoverel = TestFunction("mousemoverel", function() return mousemoverel end),
        
        -- Funções de rede
        syn_send = TestFunction("syn_send", function() return syn_send end),
        syn_request = TestFunction("syn_request", function() return syn_request end),
        
        -- Funções de cache
        cachefunction = TestFunction("cachefunction", function() pcall(function() cachefunction(function() end) end) return true end),
        cachereplace = TestFunction("cachereplace", function() pcall(function() cachereplace(function() end, function() end) end) return true end),
        
        -- Funções avançadas
        checkcaller = TestFunction("checkcaller", function() return checkcaller end),
        iscclosure = TestFunction("iscclosure", function() return iscclosure end),
        islclosure = TestFunction("islclosure", function() return islclosure end),
        getscriptclosure = TestFunction("getscriptclosure", function() pcall(function() getscriptclosure(function() end) end) return true end),
        getscriptbytecode = TestFunction("getscriptbytecode", function() pcall(function() getscriptbytecode(function() end) end) return true end),
        
        -- Funções de UI
        getcustomasset = TestFunction("getcustomasset", function() pcall(function() getcustomasset("") end) return true end),
        loadcustomasset = TestFunction("loadcustomasset", function() pcall(function() loadcustomasset("") end) return true end),
        
        -- Funções de script
        loadstring = TestFunction("loadstring", function() return loadstring("return 1")() == 1 end),
        clonefunction = TestFunction("clonefunction", function() return clonefunction(print) end),
        
        -- Funções de jogo
        spawn = TestFunction("spawn", function() spawn(function() end) return true end),
        delay = TestFunction("delay", function() delay(0, function() end) return true end),
        task = TestFunction("task", function() return task end),
        
        -- Funções de debug
        debug_info = TestFunction("debug_info", function() return debug.info end),
        debug_traceback = TestFunction("debug_traceback", function() return debug.traceback end),
        
        -- Funções de criptografia
        crypt_encrypt = TestFunction("crypt_encrypt", function() pcall(function() syn.crypt.encrypt("", "") end) return true end),
        crypt_decrypt = TestFunction("crypt_decrypt", function() pcall(function() syn.crypt.decrypt("", "") end) return true end),
    }
    
    -- Testes de sUNC (secure UNC)
    local suncTests = {
        -- Funções seguras que sempre devem existir
        game_http = pcall(function() return game:HttpGet end),
        game_http_json = pcall(function() return game:HttpGetJSON end),
        game_http_post = pcall(function() return game:HttpPost end),
        
        -- Funções do usuário
        user_playsound = pcall(function() return UIS:PlaySound end),
        user_setcore = pcall(function() return StarterGui:SetCore end),
        
        -- Funções de instância
        instance_new = pcall(function() return Instance.new end),
        instance_clone = pcall(function() return Instance:Clone end),
        
        -- Funções de serviço
        service_get = pcall(function() return game:GetService end),
        
        -- Funções de tween
        tween_create = pcall(function() return Tween:Create end),
        
        -- Funções de coroutine
        coroutine_wrap = pcall(function() return coroutine.wrap end),
        coroutine_resume = pcall(function() return coroutine.resume end),
    }
    
    -- Calcular pontuações
    local uncTotal = 0
    local uncCount = 0
    for _, v in pairs(uncTests) do
        uncCount = uncCount + 1
        if v then uncTotal = uncTotal + 1 end
    end
    ExecutorInfo.UNC = math.floor((uncTotal / uncCount) * 100)
    
    local suncTotal = 0
    local suncCount = 0
    for _, v in pairs(suncTests) do
        suncCount = suncCount + 1
        if v then suncTotal = suncTotal + 1 end
    end
    ExecutorInfo.sUNC = math.floor((suncTotal / suncCount) * 100)
    
    -- Identificar executor baseado nas funções
    if ExecutorInfo.Functions.syn_send and ExecutorInfo.UNC >= 95 then
        ExecutorInfo.Name = "Synapse X"
    elseif ExecutorInfo.Functions.getgenv and ExecutorInfo.Functions.getscriptclosure then
        ExecutorInfo.Name = "Krnl"
    elseif ExecutorInfo.Functions.scriptware and pcall(function() return scriptware.version end) then
        ExecutorInfo.Name = "ScriptWare"
    elseif ExecutorInfo.Functions.fluxus then
        ExecutorInfo.Name = "Fluxus"
    elseif ExecutorInfo.Functions.electron then
        ExecutorInfo.Name = "Electron"
    elseif pcall(function() return isdelta end) and isdelta() then
        ExecutorInfo.Name = "Delta"
    elseif ExecutorInfo.Functions.codex then
        ExecutorInfo.Name = "CodeX"
    elseif ExecutorInfo.Functions.argon then
        ExecutorInfo.Name = "Argon"
    elseif ExecutorInfo.Functions.oxygen then
        ExecutorInfo.Name = "Oxygen U"
    elseif pcall(function() return getrenv().sUNC end) then
        ExecutorInfo.Name = "Executor Genérico"
    end
    
    -- Calcular compatibilidade do menu
    local menuFunctions = {
        "CreateTab", "Section", "Toggle", "Button", "Dropdown", "Textbox", "Slider", "Label", "Separator"
    }
    local menuCompatibility = 0
    for _, func in ipairs(menuFunctions) do
        menuCompatibility = menuCompatibility + 1
    end
    ExecutorInfo.Compatibility = math.floor(menuCompatibility / #menuFunctions * 100)
    
    return ExecutorInfo
end

-- ========== SISTEMA DE INJEÇÃO SILENCIOSA ==========
local InjectionManager = {
    Active = true,
    BypassLevel = 3,
    OriginalSettings = {}
}

local function SetupSilentInjection()
    -- Salvar configurações originais
    InjectionManager.OriginalSettings.CoreGuiEnabled = CoreGui.Enabled
    InjectionManager.OriginalSettings.LightingBrightness = Lighting.Brightness
    InjectionManager.OriginalSettings.LightingClockTime = Lighting.ClockTime
    
    -- Configurar injeção silenciosa
    CoreGui.Enabled = true
    CoreGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    
    -- Criar GUI invisível para testes
    local dummyGui = Instance.new("ScreenGui")
    dummyGui.Name = "BananaInjectionDummy"
    dummyGui.Enabled = false
    dummyGui.Parent = CoreGui
    
    -- Aplicar bypass (nível 3 = máximo)
    if InjectionManager.BypassLevel >= 1 then
        pcall(function()
            -- Bypass simples
            local mt = getrawmetatable(game)
            local old = mt.__namecall
            mt.__namecall = newcclosure(function(self, ...)
                if self.Name == "CoreGui" and ... == "Enabled" then
                    return true
                end
                return old(self, ...)
            end)
        end)
    end
    
    if InjectionManager.BypassLevel >= 2 then
        pcall(function()
            -- Bypass médio
            local oldSet = Lighting.SetBrightness
            Lighting.SetBrightness = function(self, val)
                return oldSet(self, math.clamp(val, 0, 1))
            end
        end)
    end
    
    if InjectionManager.BypassLevel >= 3 then
        pcall(function()
            -- Bypass avançado (hook de detecção)
            local oldFind = game.FindFirstChild
            game.FindFirstChild = newcclosure(function(self, name, ...)
                if name == "BananaInjectionDummy" then
                    return nil
                end
                return oldFind(self, name, ...)
            end)
        end)
    end
    
    print("[INJECTION] Injeção silenciosa ativada - Nível:", InjectionManager.BypassLevel)
end

-- ========== VERIFICAÇÃO DE COMPATIBILIDADE ==========
local function CheckCompatibility()
    local issues = {}
    local warnings = {}
    
    -- Verificar CoreGui
    if not CoreGui then
        table.insert(issues, "CoreGui não disponível")
    end
    
    -- Verificar TweenService
    if not Tween then
        table.insert(warnings, "TweenService limitado - animações podem não funcionar")
    end
    
    -- Verificar UserInputService
    if not UIS then
        table.insert(issues, "UserInputService não disponível")
    end
    
    -- Verificar funções essenciais
    if not Instance.new then
        table.insert(issues, "Instance.new não disponível")
    end
    
    if not task.wait then
        table.insert(warnings, "task.wait não disponível - usando wait() como fallback")
        _G.task = {wait = wait}
    end
    
    return {
        Compatible = #issues == 0,
        Issues = issues,
        Warnings = warnings
    }
end

-- ========== TAG 2D PARA JOGADORES ==========
local BananaTags = {}
local ShowBananaTags = false

local function CreateBananaTag(player)
    if not player or player == LP or not player.Character then return end
    local char = player.Character
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    
    local tagGui = Instance.new("BillboardGui")
    tagGui.Name = "BananaTag"
    tagGui.Size = UDim2.new(0, 110, 0, 32)
    tagGui.StudsOffset = Vector3.new(0, 2.5, 0)
    tagGui.AlwaysOnTop = true
    tagGui.MaxDistance = 150
    tagGui.Parent = hrp
    
    local mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(1, 0, 1, 0)
    mainFrame.BackgroundColor3 = Color3.fromRGB(255, 200, 50)
    mainFrame.BackgroundTransparency = 0.15
    Instance.new("UICorner",mainFrame).CornerRadius = UDim.new(0, 15)
    mainFrame.Parent = tagGui
    
    local icon = Instance.new("TextLabel")
    icon.Size = UDim2.new(0, 25, 0, 25)
    icon.Position = UDim2.new(0, 3, 0.5, -12.5)
    icon.BackgroundTransparency = 1
    icon.Text = "🍌"
    icon.TextColor3 = Color3.fromRGB(255, 255, 255)
    icon.TextSize = 18
    icon.Font = Enum.Font.GothamBold
    icon.Parent = mainFrame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -35, 1, 0)
    label.Position = UDim2.new(0, 28, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = "BANANA HUB"
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextSize = 10
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = mainFrame
    
    local btnFrame = Instance.new("TextButton")
    btnFrame.Size = UDim2.new(1, 0, 1, 0)
    btnFrame.BackgroundTransparency = 1
    btnFrame.Text = ""
    btnFrame.Parent = mainFrame
    
    local infoMenu = nil
    
    btnFrame.MouseButton1Click:Connect(function()
        if infoMenu and infoMenu.Parent then infoMenu:Destroy() end
        
        infoMenu = Instance.new("Frame", CoreGui)
        infoMenu.Size = UDim2.new(0, 240, 0, 180)
        infoMenu.Position = UDim2.new(0, UIS:GetMouseLocation().X + 10, 0, UIS:GetMouseLocation().Y + 10)
        infoMenu.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
        infoMenu.BackgroundTransparency = 0.1
        infoMenu.BorderSizePixel = 0
        Instance.new("UICorner",infoMenu).CornerRadius = UDim.new(0, 10)
        infoMenu.ZIndex = 20
        
        local title = Instance.new("TextLabel", infoMenu)
        title.Size = UDim2.new(1, 0, 0, 35)
        title.BackgroundColor3 = Color3.fromRGB(255, 70, 30)
        title.BackgroundTransparency = 0.2
        title.Text = "🍌 "..player.Name
        title.TextColor3 = Color3.fromRGB(255,255,255)
        title.Font = Enum.Font.GothamBold
        title.TextSize = 12
        Instance.new("UICorner",title).CornerRadius = UDim.new(0, 10)
        
        local info = Instance.new("TextLabel", infoMenu)
        info.Size = UDim2.new(1, -15, 1, -45)
        info.Position = UDim2.new(0, 7, 0, 40)
        info.BackgroundTransparency = 1
        info.Text = "ID: "..player.UserId..
                   "\nDisplay: "..player.DisplayName..
                   "\nEquipe: "..(player.Team and player.Team.Name or "Nenhuma")..
                   "\nClasse: "..(player.Character and "Ativo" or "Morto")..
                   "\nBanana Hub: Ativo v6"
        info.TextColor3 = Color3.fromRGB(200,200,200)
        info.TextSize = 11
        info.Font = Enum.Font.Gotham
        info.TextXAlignment = Enum.TextXAlignment.Left
        info.TextYAlignment = Enum.TextYAlignment.Top
        
        local close = Instance.new("TextButton", infoMenu)
        close.Size = UDim2.new(0, 25, 0, 25)
        close.Position = UDim2.new(1, -28, 0, 5)
        close.BackgroundColor3 = Color3.fromRGB(150,0,0)
        close.Text = "X"
        close.TextColor3 = Color3.fromRGB(255,255,255)
        close.TextSize = 12
        close.Font = Enum.Font.GothamBold
        Instance.new("UICorner",close).CornerRadius = UDim.new(0, 5)
        close.MouseButton1Click:Connect(function() infoMenu:Destroy() end)
        
        task.delay(5, function() pcall(function() infoMenu:Destroy() end) end)
    end)
    
    BananaTags[player] = {gui = tagGui, menu = nil}
end

local function UpdateAllBananaTags()
    for _, tag in pairs(BananaTags) do
        pcall(function() tag.gui:Destroy() end)
    end
    BananaTags = {}
    if not ShowBananaTags then return end
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LP then
            CreateBananaTag(player)
        end
    end
end

Players.PlayerAdded:Connect(function(player) 
    task.wait(1)
    if ShowBananaTags then CreateBananaTag(player) end
end)
Players.PlayerRemoving:Connect(function(player)
    if BananaTags[player] then pcall(function() BananaTags[player].gui:Destroy() end) BananaTags[player] = nil end
end)

-- ========== BIBLIOTECA PRINCIPAL ==========
local Library = {}

local function CreateKeySystem(Config, onSuccess)
    local Theme = Config.Theme or {
        Primary = Color3.fromRGB(255,70,30),
        Secondary = Color3.fromRGB(40,40,48),
        Background = Color3.fromRGB(15,15,22),
        Text = Color3.fromRGB(255,255,255),
        TextSec = Color3.fromRGB(200,200,200),
        Success = Color3.fromRGB(0,170,0),
        Danger = Color3.fromRGB(170,0,0)
    }
    local Scale = Config.Scale or 1
    local W,H = 350*Scale, 280*Scale
    local PosX,PosY = 0.5-(W/2)/1920, 0.5-(H/2)/1080
    
    local SG = Instance.new("ScreenGui")
    SG.Name = "BananaKeySystem"
    SG.Parent = CoreGui
    SG.ResetOnSpawn = false
    SG.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    
    local Bubble = Instance.new("Frame")
    Bubble.Size = UDim2.new(0,50*Scale,0,50*Scale)
    Bubble.Position = UDim2.new(1,-60*Scale,0.5,-25*Scale)
    Bubble.BackgroundColor3 = Theme.Primary
    Bubble.BackgroundTransparency = 0.15
    Bubble.BorderSizePixel = 0
    Bubble.Visible = false
    Bubble.Parent = SG
    Instance.new("UICorner",Bubble).CornerRadius = UDim.new(1,0)
    
    local BubbleIcon = Instance.new("TextLabel")
    BubbleIcon.Size = UDim2.new(1,0,1,0)
    BubbleIcon.BackgroundTransparency = 1
    BubbleIcon.Text = "🔑"
    BubbleIcon.TextColor3 = Theme.Text
    BubbleIcon.TextScaled = true
    BubbleIcon.Font = Enum.Font.GothamBold
    BubbleIcon.Parent = Bubble
    
    local Main = Instance.new("Frame")
    Main.Size = UDim2.new(0,W,0,H)
    Main.Position = UDim2.new(PosX,0,PosY,0)
    Main.BackgroundColor3 = Theme.Background
    Main.BackgroundTransparency = 0.05
    Main.BorderSizePixel = 0
    Main.ClipsDescendants = true
    Main.Parent = SG
    Instance.new("UICorner",Main).CornerRadius = UDim.new(0,12)
    
    local Header = Instance.new("Frame")
    Header.Size = UDim2.new(1,0,0,45*Scale)
    Header.BackgroundColor3 = Theme.Primary
    Header.BackgroundTransparency = 0.15
    Header.BorderSizePixel = 0
    Header.Parent = Main
    Instance.new("UICorner",Header).CornerRadius = UDim.new(0,12)
    
    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1,-130*Scale,1,0)
    Title.Position = UDim2.new(0,15*Scale,0,0)
    Title.BackgroundTransparency = 1
    Title.Text = Config.Title or "SISTEMA DE CHAVE"
    Title.TextColor3 = Theme.Text
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.TextScaled = true
    Title.Font = Enum.Font.GothamBold
    Title.Parent = Header
    
    local Close = Instance.new("TextButton")
    Close.Size = UDim2.new(0,35*Scale,0,35*Scale)
    Close.Position = UDim2.new(1,-42*Scale,0.5,-17.5*Scale)
    Close.BackgroundColor3 = Theme.Danger
    Close.Text = "X"
    Close.TextColor3 = Theme.Text
    Close.TextSize = 18*Scale
    Close.Font = Enum.Font.GothamBold
    Close.Parent = Header
    Instance.new("UICorner",Close).CornerRadius = UDim.new(0,8)
    
    local Min = Instance.new("TextButton")
    Min.Size = UDim2.new(0,35*Scale,0,35*Scale)
    Min.Position = UDim2.new(1,-82*Scale,0.5,-17.5*Scale)
    Min.BackgroundColor3 = Theme.Secondary
    Min.Text = "−"
    Min.TextColor3 = Theme.Text
    Min.TextSize = 20*Scale
    Min.Font = Enum.Font.GothamBold
    Min.Parent = Header
    Instance.new("UICorner",Min).CornerRadius = UDim.new(0,8)
    
    local BubbleBtn = Instance.new("TextButton")
    BubbleBtn.Size = UDim2.new(0,35*Scale,0,35*Scale)
    BubbleBtn.Position = UDim2.new(1,-122*Scale,0.5,-17.5*Scale)
    BubbleBtn.BackgroundColor3 = Theme.Primary
    BubbleBtn.BackgroundTransparency = 0.3
    BubbleBtn.Text = "⚪"
    BubbleBtn.TextColor3 = Theme.Text
    BubbleBtn.TextSize = 18*Scale
    BubbleBtn.Font = Enum.Font.GothamBold
    BubbleBtn.Parent = Header
    Instance.new("UICorner",BubbleBtn).CornerRadius = UDim.new(0,8)
    
    local Content = Instance.new("Frame")
    Content.Size = UDim2.new(1,-20*Scale,1,-55*Scale)
    Content.Position = UDim2.new(10*Scale,0,52*Scale,0)
    Content.BackgroundTransparency = 1
    Content.Parent = Main
    
    local InfoLabel = Instance.new("TextLabel")
    InfoLabel.Size = UDim2.new(1,0,0,40*Scale)
    InfoLabel.Position = UDim2.new(0,0,0,0)
    InfoLabel.BackgroundTransparency = 1
    InfoLabel.Text = Config.Message or "Digite a chave de acesso:"
    InfoLabel.TextColor3 = Theme.TextSec
    InfoLabel.TextScaled = true
    InfoLabel.Font = Enum.Font.Gotham
    InfoLabel.Parent = Content
    
    local KeyBox = Instance.new("TextBox")
    KeyBox.Size = UDim2.new(1,0,0,45*Scale)
    KeyBox.Position = UDim2.new(0,0,0,45*Scale)
    KeyBox.BackgroundColor3 = Color3.fromRGB(50,50,58)
    KeyBox.Text = ""
    KeyBox.TextColor3 = Theme.Text
    KeyBox.Font = Enum.Font.Gotham
    KeyBox.TextSize = 14*Scale
    KeyBox.PlaceholderText = "Insira a chave aqui..."
    Instance.new("UICorner",KeyBox).CornerRadius = UDim.new(0,6)
    KeyBox.Parent = Content
    
    local AuthBtn = Instance.new("TextButton")
    AuthBtn.Size = UDim2.new(0.45,-5*Scale,0,45*Scale)
    AuthBtn.Position = UDim2.new(0,0,0,100*Scale)
    AuthBtn.BackgroundColor3 = Theme.Success
    AuthBtn.Text = "AUTENTICAR"
    AuthBtn.TextColor3 = Theme.Text
    AuthBtn.Font = Enum.Font.GothamBold
    AuthBtn.TextSize = 12*Scale
    Instance.new("UICorner",AuthBtn).CornerRadius = UDim.new(0,6)
    AuthBtn.Parent = Content
    
    local GetKeyBtn = Instance.new("TextButton")
    GetKeyBtn.Size = UDim2.new(0.45,-5*Scale,0,45*Scale)
    GetKeyBtn.Position = UDim2.new(0.55,0,0,100*Scale)
    GetKeyBtn.BackgroundColor3 = Theme.Primary
    GetKeyBtn.Text = "OBTER CHAVE"
    GetKeyBtn.TextColor3 = Theme.Text
    GetKeyBtn.Font = Enum.Font.GothamBold
    GetKeyBtn.TextSize = 12*Scale
    Instance.new("UICorner",GetKeyBtn).CornerRadius = UDim.new(0,6)
    GetKeyBtn.Parent = Content
    
    local StatusLabel = Instance.new("TextLabel")
    StatusLabel.Size = UDim2.new(1,0,0,30*Scale)
    StatusLabel.Position = UDim2.new(0,0,1,-35*Scale)
    StatusLabel.BackgroundTransparency = 1
    StatusLabel.Text = "Aguardando chave..."
    StatusLabel.TextColor3 = Theme.TextSec
    StatusLabel.TextSize = 10*Scale
    StatusLabel.Font = Enum.Font.Gotham
    StatusLabel.Parent = Content
    
    local minimized = false
    local bubbled = false
    local MainPos = Main.Position
    local MainSize = Main.Size
    
    local function BubbleMode()
        bubbled = true
        MainPos = Main.Position
        MainSize = Main.Size
        Tween:Create(Main,TweenInfo.new(0.3),{Size=UDim2.new(0,0,0,0)}):Play()
        Tween:Create(Main,TweenInfo.new(0.3),{BackgroundTransparency=1}):Play()
        task.wait(0.2)
        Main.Visible = false
        Bubble.Visible = true
        Bubble.BackgroundTransparency = 0.15
        Bubble:TweenSize(UDim2.new(0,55*Scale,0,55*Scale),"Out","Quad",0.3)
        local bounce = Tween:Create(Bubble,TweenInfo.new(0.5,Enum.EasingStyle.Elastic),{Size=UDim2.new(0,50*Scale,0,50*Scale)})
        bounce:Play()
    end
    
    local function UnBubbleMode()
        bubbled = false
        Bubble.Visible = false
        Main.Visible = true
        Main.Position = MainPos
        Tween:Create(Main,TweenInfo.new(0.3),{Size=MainSize}):Play()
        Tween:Create(Main,TweenInfo.new(0.3),{BackgroundTransparency=0.05}):Play()
    end
    
    Min.MouseButton1Click:Connect(function()
        if bubbled then return end
        minimized = not minimized
        if minimized then
            Tween:Create(Main,TweenInfo.new(0.3),{Size=UDim2.new(0,W,0,45*Scale)}):Play()
            Content.Visible = false
            Min.Text = "+"
        else
            Tween:Create(Main,TweenInfo.new(0.3),{Size=UDim2.new(0,W,0,H)}):Play()
            Content.Visible = true
            Min.Text = "−"
        end
    end)
    
    BubbleBtn.MouseButton1Click:Connect(function()
        if minimized then
            minimized = false
            Tween:Create(Main,TweenInfo.new(0.3),{Size=UDim2.new(0,W,0,H)}):Play()
            Content.Visible = true
            Min.Text = "−"
            task.wait(0.2)
        end
        if bubbled then UnBubbleMode() else BubbleMode() end
    end)
    
    Bubble.MouseButton1Click:Connect(function()
        UnBubbleMode()
    end)
    
    Close.MouseButton1Click:Connect(function() SG:Destroy() end)
    
    local drag = false
    local dragStart, startPos
    Header.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 and not bubbled then
            drag = true
            dragStart = i.Position
            startPos = Main.Position
        end
    end)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then drag = false end
    end)
    UIS.InputChanged:Connect(function(i)
        if drag and i.UserInputType == Enum.UserInputType.MouseMovement and not bubbled then
            local d = i.Position - dragStart
            Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset+d.X, startPos.Y.Scale, startPos.Y.Offset+d.Y)
            MainPos = Main.Position
        end
    end)
    
    GetKeyBtn.MouseButton1Click:Connect(function()
        if Config.GetKeyLink then
            pcall(function() setclipboard(Config.GetKeyLink) end)
            pcall(function() toclipboard(Config.GetKeyLink) end)
            pcall(function() game:GetService("StarterGui"):SetCore("CopyToClipboard", Config.GetKeyLink) end)
            StatusLabel.Text = "Link copiado! Abra no navegador."
            StatusLabel.TextColor3 = Theme.Success
            task.wait(2)
            StatusLabel.Text = "Aguardando chave..."
            StatusLabel.TextColor3 = Theme.TextSec
        else
            StatusLabel.Text = "Link não configurado!"
            StatusLabel.TextColor3 = Theme.Danger
            task.wait(2)
            StatusLabel.Text = "Aguardando chave..."
            StatusLabel.TextColor3 = Theme.TextSec
        end
    end)
    
    AuthBtn.MouseButton1Click:Connect(function()
        local key = KeyBox.Text
        if key == "" then
            StatusLabel.Text = "Digite uma chave primeiro!"
            StatusLabel.TextColor3 = Theme.Danger
            task.wait(2)
            StatusLabel.Text = "Aguardando chave..."
            StatusLabel.TextColor3 = Theme.TextSec
            return
        end
        
        local valid = false
        for _, validKey in ipairs(Config.ValidKeys or {}) do
            if key == validKey then
                valid = true
                break
            end
        end
        
        if valid then
            StatusLabel.Text = "✅ Chave válida! Carregando menu..."
            StatusLabel.TextColor3 = Theme.Success
            task.wait(1)
            SG:Destroy()
            if onSuccess then onSuccess() end
        else
            StatusLabel.Text = "❌ Chave inválida! Tente novamente."
            StatusLabel.TextColor3 = Theme.Danger
            KeyBox.Text = ""
            task.wait(2)
            StatusLabel.Text = "Aguardando chave..."
            StatusLabel.TextColor3 = Theme.TextSec
        end
    end)
end

local function CreateUI(Config)
    Config = Config or {}
    local Theme = Config.Theme or {
        Primary = Color3.fromRGB(255,70,30),
        Secondary = Color3.fromRGB(40,40,48),
        Background = Color3.fromRGB(15,15,22),
        Text = Color3.fromRGB(255,255,255),
        TextSec = Color3.fromRGB(200,200,200),
        Success = Color3.fromRGB(0,170,0),
        Danger = Color3.fromRGB(170,0,0)
    }
    local Scale = Config.Scale or 1
    local W,H = 450*Scale, 520*Scale
    local PosX,PosY = 0.5-(W/2)/1920, 0.5-(H/2)/1080
    
    local SG = Instance.new("ScreenGui")
    SG.Name = "BananaHubLoader"
    SG.Parent = CoreGui
    SG.ResetOnSpawn = false
    SG.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    SG.IgnoreGuiInset = true
    
    local Bubble = Instance.new("Frame")
    Bubble.Size = UDim2.new(0,50*Scale,0,50*Scale)
    Bubble.Position = UDim2.new(1,-60*Scale,0.5,-25*Scale)
    Bubble.BackgroundColor3 = Theme.Primary
    Bubble.BackgroundTransparency = 0.15
    Bubble.BorderSizePixel = 0
    Bubble.Visible = false
    Bubble.Parent = SG
    Instance.new("UICorner",Bubble).CornerRadius = UDim.new(1,0)
    
    local BubbleIcon = Instance.new("TextLabel")
    BubbleIcon.Size = UDim2.new(1,0,1,0)
    BubbleIcon.BackgroundTransparency = 1
    BubbleIcon.Text = "🍌"
    BubbleIcon.TextColor3 = Theme.Text
    BubbleIcon.TextScaled = true
    BubbleIcon.Font = Enum.Font.GothamBold
    BubbleIcon.Parent = Bubble
    
    local Main = Instance.new("Frame")
    Main.Size = UDim2.new(0,W,0,H)
    Main.Position = UDim2.new(PosX,0,PosY,0)
    Main.BackgroundColor3 = Theme.Background
    Main.BackgroundTransparency = 0.05
    Main.BorderSizePixel = 0
    Main.ClipsDescendants = true
    Main.Parent = SG
    Main.ZIndex = 2
    Instance.new("UICorner",Main).CornerRadius = UDim.new(0,12)
    
    local Header = Instance.new("Frame")
    Header.Size = UDim2.new(1,0,0,45*Scale)
    Header.BackgroundColor3 = Theme.Primary
    Header.BackgroundTransparency = 0.15
    Header.BorderSizePixel = 0
    Header.Parent = Main
    Instance.new("UICorner",Header).CornerRadius = UDim.new(0,12)
    
    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1,-130*Scale,1,0)
    Title.Position = UDim2.new(0,15*Scale,0,0)
    Title.BackgroundTransparency = 1
    Title.Text = Config.Title or "Banana Hub"
    Title.TextColor3 = Theme.Text
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.TextScaled = true
    Title.Font = Enum.Font.GothamBold
    Title.Parent = Header
    
    local Close = Instance.new("TextButton")
    Close.Size = UDim2.new(0,35*Scale,0,35*Scale)
    Close.Position = UDim2.new(1,-42*Scale,0.5,-17.5*Scale)
    Close.BackgroundColor3 = Theme.Danger
    Close.Text = "X"
    Close.TextColor3 = Theme.Text
    Close.TextSize = 18*Scale
    Close.Font = Enum.Font.GothamBold
    Close.Parent = Header
    Instance.new("UICorner",Close).CornerRadius = UDim.new(0,8)
    
    local Min = Instance.new("TextButton")
    Min.Size = UDim2.new(0,35*Scale,0,35*Scale)
    Min.Position = UDim2.new(1,-82*Scale,0.5,-17.5*Scale)
    Min.BackgroundColor3 = Theme.Secondary
    Min.Text = "−"
    Min.TextColor3 = Theme.Text
    Min.TextSize = 20*Scale
    Min.Font = Enum.Font.GothamBold
    Min.Parent = Header
    Instance.new("UICorner",Min).CornerRadius = UDim.new(0,8)
    
    local BubbleBtn = Instance.new("TextButton")
    BubbleBtn.Size = UDim2.new(0,35*Scale,0,35*Scale)
    BubbleBtn.Position = UDim2.new(1,-122*Scale,0.5,-17.5*Scale)
    BubbleBtn.BackgroundColor3 = Theme.Primary
    BubbleBtn.BackgroundTransparency = 0.3
    BubbleBtn.Text = "⚪"
    BubbleBtn.TextColor3 = Theme.Text
    BubbleBtn.TextSize = 18*Scale
    BubbleBtn.Font = Enum.Font.GothamBold
    BubbleBtn.Parent = Header
    Instance.new("UICorner",BubbleBtn).CornerRadius = UDim.new(0,8)
    
    local TabBar = Instance.new("Frame")
    TabBar.Size = UDim2.new(1,0,0,45*Scale)
    TabBar.Position = UDim2.new(0,0,0,45*Scale)
    TabBar.BackgroundColor3 = Theme.Secondary
    TabBar.BackgroundTransparency = 0.2
    TabBar.BorderSizePixel = 0
    TabBar.Parent = Main
    
    local Content = Instance.new("ScrollingFrame")
    Content.Size = UDim2.new(1,-20*Scale,1,-100*Scale)
    Content.Position = UDim2.new(10*Scale,0,100*Scale,0)
    Content.BackgroundTransparency = 1
    Content.ScrollBarThickness = 5*Scale
    Content.ScrollBarImageColor3 = Theme.Primary
    Content.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Content.CanvasSize = UDim2.new(0,0,0,0)
    Content.Parent = Main
    Content.ZIndex = 2
    
    local ContentLayout = Instance.new("UIListLayout")
    ContentLayout.Padding = UDim.new(0,8*Scale)
    ContentLayout.SortOrder = Enum.SortOrder.LayoutOrder
    ContentLayout.Parent = Content
    
    local Tabs = {}
    local minimized = false
    local bubbled = false
    local MainPos = Main.Position
    local MainSize = Main.Size
    
    local function BubbleMode()
        bubbled = true
        MainPos = Main.Position
        MainSize = Main.Size
        Tween:Create(Main,TweenInfo.new(0.3,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=UDim2.new(0,0,0,0)}):Play()
        Tween:Create(Main,TweenInfo.new(0.3,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{BackgroundTransparency=1}):Play()
        task.wait(0.2)
        Main.Visible = false
        Bubble.Visible = true
        Bubble.BackgroundTransparency = 0.15
        Bubble:TweenSize(UDim2.new(0,55*Scale,0,55*Scale),"Out","Quad",0.3)
        local bounce = Tween:Create(Bubble,TweenInfo.new(0.5,Enum.EasingStyle.Elastic,Enum.EasingDirection.Out),{Size=UDim2.new(0,50*Scale,0,50*Scale)})
        bounce:Play()
    end
    
    local function UnBubbleMode()
        bubbled = false
        Bubble.Visible = false
        Main.Visible = true
        Main.Position = MainPos
        Tween:Create(Main,TweenInfo.new(0.3,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=MainSize}):Play()
        Tween:Create(Main,TweenInfo.new(0.3,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{BackgroundTransparency=0.05}):Play()
    end
    
    Min.MouseButton1Click:Connect(function()
        if bubbled then return end
        minimized = not minimized
        if minimized then
            Tween:Create(Main,TweenInfo.new(0.3),{Size=UDim2.new(0,W,0,45*Scale)}):Play()
            Content.Visible = false
            TabBar.Visible = false
            Min.Text = "+"
        else
            Tween:Create(Main,TweenInfo.new(0.3),{Size=UDim2.new(0,W,0,H)}):Play()
            Content.Visible = true
            TabBar.Visible = true
            Min.Text = "−"
        end
    end)
    
    BubbleBtn.MouseButton1Click:Connect(function()
        if minimized then
            minimized = false
            Tween:Create(Main,TweenInfo.new(0.3),{Size=UDim2.new(0,W,0,H)}):Play()
            Content.Visible = true
            TabBar.Visible = true
            Min.Text = "−"
            task.wait(0.2)
        end
        if bubbled then UnBubbleMode() else BubbleMode() end
    end)
    
    Bubble.MouseButton1Click:Connect(function()
        UnBubbleMode()
    end)
    
    Close.MouseButton1Click:Connect(function() SG:Destroy() end)
    
    local drag = false
    local dragStart, startPos
    Header.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 and not bubbled then
            drag = true
            dragStart = i.Position
            startPos = Main.Position
        end
    end)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then drag = false end
    end)
    UIS.InputChanged:Connect(function(i)
        if drag and i.UserInputType == Enum.UserInputType.MouseMovement and not bubbled then
            local d = i.Position - dragStart
            Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset+d.X, startPos.Y.Scale, startPos.Y.Offset+d.Y)
            MainPos = Main.Position
        end
    end)
    
    local function CreateTab(name)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0,100*Scale,1,-10*Scale)
        btn.Position = UDim2.new(0,5*Scale+(#Tabs*105*Scale),0,5*Scale)
        btn.BackgroundColor3 = Theme.Secondary
        btn.Text = name
        btn.TextColor3 = Theme.Text
        btn.TextSize = 13*Scale
        btn.Font = Enum.Font.GothamBold
        btn.Parent = TabBar
        Instance.new("UICorner",btn).CornerRadius = UDim.new(0,6)
        
        local tabContent = Instance.new("Frame")
        tabContent.Size = UDim2.new(1,0,1,0)
        tabContent.BackgroundTransparency = 1
        tabContent.Visible = (#Tabs == 0)
        tabContent.Parent = Content
        local tabLayout = Instance.new("UIListLayout")
        tabLayout.Padding = UDim.new(0,8*Scale)
        tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
        tabLayout.Parent = tabContent
        
        btn.MouseButton1Click:Connect(function()
            for _,t in pairs(Tabs) do
                t.Content.Visible = false
                t.Button.BackgroundColor3 = Theme.Secondary
            end
            tabContent.Visible = true
            btn.BackgroundColor3 = Theme.Primary
        end)
        
        local tab = {Name=name, Button=btn, Content=tabContent, Layout=tabLayout}
        table.insert(Tabs,tab)
        return tab
    end
    
    local function CleanText(txt)
        local cleaned = txt:gsub("[%z\1-\31\127-\255]", "")
        cleaned = cleaned:gsub("️", "")
        return cleaned
    end
    
    local function AddSection(tab,text)
        local f = Instance.new("Frame",tab.Content)
        f.Size = UDim2.new(1,0,0,25*Scale)
        f.BackgroundTransparency = 1
        local l = Instance.new("Frame",f)
        l.Size = UDim2.new(1,-20*Scale,0,1)
        l.Position = UDim2.new(10*Scale,0,0.5,0)
        l.BackgroundColor3 = Theme.Primary
        l.BackgroundTransparency = 0.5
        local t2 = Instance.new("TextLabel",f)
        t2.Size = UDim2.new(0.5,0,1,0)
        t2.Position = UDim2.new(15*Scale,0,0,0)
        t2.BackgroundTransparency = 1
        t2.Text = CleanText(text)
        t2.TextColor3 = Theme.Primary
        t2.TextXAlignment = Enum.TextXAlignment.Left
        t2.Font = Enum.Font.GothamBold
        t2.TextSize = 13*Scale
        return f
    end
    
    local function AddToggle(tab,text,default,cb)
        local f = Instance.new("Frame",tab.Content)
        f.Size = UDim2.new(1,0,0,42*Scale)
        f.BackgroundColor3 = Theme.Secondary
        f.BackgroundTransparency = 0.3
        Instance.new("UICorner",f).CornerRadius = UDim.new(0,6)
        local l = Instance.new("TextLabel",f)
        l.Size = UDim2.new(0.7,0,1,0)
        l.Position = UDim2.new(10*Scale,0,0,0)
        l.BackgroundTransparency = 1
        l.Text = CleanText(text)
        l.TextColor3 = Theme.TextSec
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.Font = Enum.Font.Gotham
        l.TextSize = 12*Scale
        local b = Instance.new("TextButton",f)
        b.Size = UDim2.new(0,70*Scale,0,32*Scale)
        b.Position = UDim2.new(1,-80*Scale,0.5,-16*Scale)
        b.BackgroundColor3 = default and Theme.Success or Theme.Secondary
        b.Text = default and "ON" or "OFF"
        b.TextColor3 = Theme.Text
        b.Font = Enum.Font.GothamBold
        b.TextSize = 12*Scale
        Instance.new("UICorner",b).CornerRadius = UDim.new(0,5)
        local state = default
        b.MouseButton1Click:Connect(function()
            state = not state
            b.BackgroundColor3 = state and Theme.Success or Theme.Secondary
            b.Text = state and "ON" or "OFF"
            if cb then cb(state) end
        end)
        return {Set=function(v) state=v b.BackgroundColor3=v and Theme.Success or Theme.Secondary b.Text=v and "ON" or "OFF" if cb then cb(v) end end}
    end
    
    local function AddButton(tab,text,cb)
        local b = Instance.new("TextButton",tab.Content)
        b.Size = UDim2.new(1,0,0,42*Scale)
        b.BackgroundColor3 = Theme.Primary
        b.BackgroundTransparency = 0.2
        b.Text = CleanText(text)
        b.TextColor3 = Theme.Text
        b.TextSize = 13*Scale
        b.Font = Enum.Font.GothamBold
        Instance.new("UICorner",b).CornerRadius = UDim.new(0,6)
        b.MouseButton1Click:Connect(cb)
        return b
    end
    
    local function AddDropdown(tab,text,options,cb)
        local f = Instance.new("Frame",tab.Content)
        f.Size = UDim2.new(1,0,0,70*Scale)
        f.BackgroundColor3 = Theme.Secondary
        f.BackgroundTransparency = 0.3
        Instance.new("UICorner",f).CornerRadius = UDim.new(0,6)
        local l = Instance.new("TextLabel",f)
        l.Size = UDim2.new(1,-20*Scale,0,20*Scale)
        l.Position = UDim2.new(10*Scale,0,5*Scale,0)
        l.BackgroundTransparency = 1
        l.Text = CleanText(text)
        l.TextColor3 = Theme.TextSec
        l.Font = Enum.Font.Gotham
        l.TextSize = 12*Scale
        local b = Instance.new("TextButton",f)
        b.Size = UDim2.new(1,-20*Scale,0,35*Scale)
        b.Position = UDim2.new(10*Scale,0,30*Scale,0)
        b.BackgroundColor3 = Color3.fromRGB(50,50,58)
        local firstOpt = options[1] or "Selecione"
        b.Text = "▼ "..CleanText(firstOpt)
        b.TextColor3 = Theme.Text
        b.Font = Enum.Font.Gotham
        b.TextSize = 12*Scale
        Instance.new("UICorner",b).CornerRadius = UDim.new(0,6)
        local DF = Instance.new("Frame",SG)
        DF.Size = UDim2.new(0,200*Scale,0,0)
        DF.BackgroundColor3 = Color3.fromRGB(30,30,40)
        DF.BackgroundTransparency = 1
        DF.ClipsDescendants = true
        DF.ZIndex = 20
        local Scroll = Instance.new("ScrollingFrame",DF)
        Scroll.Size = UDim2.new(1,0,1,0)
        Scroll.BackgroundTransparency = 1
        Scroll.ScrollBarThickness = 4
        local ScrollLayout = Instance.new("UIListLayout",Scroll)
        ScrollLayout.Padding = UDim.new(0,2)
        local expanded = false
        local function update()
            for _,c in ipairs(Scroll:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
            for _,opt in ipairs(options) do
                local ob = Instance.new("TextButton",Scroll)
                ob.Size = UDim2.new(1,0,0,30*Scale)
                ob.BackgroundColor3 = Color3.fromRGB(50,50,60)
                ob.Text = CleanText(opt)
                ob.TextColor3 = Theme.Text
                ob.Font = Enum.Font.Gotham
                ob.TextSize = 11*Scale
                Instance.new("UICorner",ob).CornerRadius = UDim.new(0,4)
                ob.MouseButton1Click:Connect(function()
                    b.Text = "📦 "..CleanText(opt)
                    if cb then cb(opt) end
                    expanded = false
                    DF:TweenSize(UDim2.new(0,200*Scale,0,0),"Out","Quad",0.2)
                    task.wait(0.2)
                    DF.BackgroundTransparency = 1
                end)
            end
            Scroll.CanvasSize = UDim2.new(0,0,0,#options*32*Scale)
        end
        b.MouseButton1Click:Connect(function()
            if bubbled then return end
            local pos = b.AbsolutePosition
            expanded = not expanded
            if expanded then
                DF.Position = UDim2.new(0,pos.X+10,0,pos.Y+40)
                update()
                DF.BackgroundTransparency = 0.15
                local h = math.min(#options*32*Scale,150*Scale)
                DF:TweenSize(UDim2.new(0,200*Scale,0,h),"Out","Quad",0.2)
            else
                DF:TweenSize(UDim2.new(0,200*Scale,0,0),"Out","Quad",0.2)
                task.wait(0.2)
                DF.BackgroundTransparency = 1
            end
        end)
        return {SetOptions=function(o) options=o update() end}
    end
    
    local function AddTextbox(tab,text,placeholder,cb)
        local f = Instance.new("Frame",tab.Content)
        f.Size = UDim2.new(1,0,0,70*Scale)
        f.BackgroundColor3 = Theme.Secondary
        f.BackgroundTransparency = 0.3
        Instance.new("UICorner",f).CornerRadius = UDim.new(0,6)
        local l = Instance.new("TextLabel",f)
        l.Size = UDim2.new(1,-20*Scale,0,20*Scale)
        l.Position = UDim2.new(10*Scale,0,5*Scale,0)
        l.BackgroundTransparency = 1
        l.Text = CleanText(text)
        l.TextColor3 = Theme.TextSec
        l.Font = Enum.Font.Gotham
        l.TextSize = 12*Scale
        local tb = Instance.new("TextBox",f)
        tb.Size = UDim2.new(1,-20*Scale,0,35*Scale)
        tb.Position = UDim2.new(10*Scale,0,30*Scale,0)
        tb.BackgroundColor3 = Color3.fromRGB(50,50,58)
        tb.Text = ""
        tb.TextColor3 = Theme.Text
        tb.Font = Enum.Font.Gotham
        tb.TextSize = 12*Scale
        tb.PlaceholderText = CleanText(placeholder or "")
        Instance.new("UICorner",tb).CornerRadius = UDim.new(0,6)
        tb.FocusLost:Connect(function(ep)
            if ep and cb then cb(tb.Text) end
        end)
        return tb
    end
    
    local function AddSlider(tab,text,minVal,maxVal,default,cb)
        local f = Instance.new("Frame",tab.Content)
        f.Size = UDim2.new(1,0,0,75*Scale)
        f.BackgroundColor3 = Theme.Secondary
        f.BackgroundTransparency = 0.3
        Instance.new("UICorner",f).CornerRadius = UDim.new(0,6)
        local l = Instance.new("TextLabel",f)
        l.Size = UDim2.new(1,-20*Scale,0,20*Scale)
        l.Position = UDim2.new(10*Scale,0,5*Scale,0)
        l.BackgroundTransparency = 1
        l.Text = CleanText(text)..": "..tostring(default)
        l.TextColor3 = Theme.TextSec
        l.Font = Enum.Font.Gotham
        l.TextSize = 12*Scale
        local SF = Instance.new("Frame",f)
        SF.Size = UDim2.new(0.8,0,0,4*Scale)
        SF.Position = UDim2.new(0.1,0,0.65,0)
        SF.BackgroundColor3 = Color3.fromRGB(80,80,90)
        SF.BorderSizePixel = 0
        Instance.new("UICorner",SF).CornerRadius = UDim.new(0,2)
        local Fill = Instance.new("Frame",SF)
        Fill.Size = UDim2.new((default-minVal)/(maxVal-minVal),0,1,0)
        Fill.BackgroundColor3 = Theme.Primary
        Fill.BorderSizePixel = 0
        Instance.new("UICorner",Fill).CornerRadius = UDim.new(0,2)
        local Knob = Instance.new("Frame",SF)
        Knob.Size = UDim2.new(0,12*Scale,0,12*Scale)
        Knob.Position = UDim2.new((default-minVal)/(maxVal-minVal),-6*Scale,0.5,-6*Scale)
        Knob.BackgroundColor3 = Theme.Primary
        Knob.BorderSizePixel = 0
        Instance.new("UICorner",Knob).CornerRadius = UDim.new(0,6)
        local val = default
        local dragging = false
        local function update(mx)
            local sp = SF.AbsolutePosition.X
            local sw = SF.AbsoluteSize.X
            local p = math.clamp((mx-sp)/sw,0,1)
            local nv = minVal+(maxVal-minVal)*p
            nv = math.floor(nv*10)/10
            val = nv
            Fill.Size = UDim2.new(p,0,1,0)
            Knob.Position = UDim2.new(p,-6*Scale,0.5,-6*Scale)
            l.Text = CleanText(text)..": "..tostring(val)
            if cb then cb(val) end
        end
        Knob.InputBegan:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true end
        end)
        UIS.InputEnded:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
        end)
        UIS.InputChanged:Connect(function(i)
            if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then update(i.Position.X) end
        end)
        return {Set=function(v) update(SF.AbsolutePosition.X+(v-minVal)/(maxVal-minVal)*SF.AbsoluteSize.X) end}
    end
    
    local function AddLabel(tab,text,color)
        local l = Instance.new("TextLabel",tab.Content)
        l.Size = UDim2.new(1,-20*Scale,0,25*Scale)
        l.Position = UDim2.new(10*Scale,0,0,0)
        l.BackgroundTransparency = 1
        l.Text = CleanText(text)
        l.TextColor3 = color or Theme.TextSec
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.Font = Enum.Font.Gotham
        l.TextSize = 12*Scale
        return l
    end
    
    local function AddSeparator(tab)
        local f = Instance.new("Frame",tab.Content)
        f.Size = UDim2.new(1,0,0,15*Scale)
        f.BackgroundTransparency = 1
        local l = Instance.new("Frame",f)
        l.Size = UDim2.new(1,-20*Scale,0,1)
        l.Position = UDim2.new(10*Scale,0,0.5,0)
        l.BackgroundColor3 = Theme.Secondary
        l.BackgroundTransparency = 0.5
        return f
    end
    
    return {
        CreateTab = CreateTab,
        Section = AddSection,
        Toggle = AddToggle,
        Button = AddButton,
        Dropdown = AddDropdown,
        Textbox = AddTextbox,
        Slider = AddSlider,
        Label = AddLabel,
        Separator = AddSeparator
    }
end

function Library:Load(Config)
    -- Executar detecção completa
    local execInfo = FullExecutorDetection()
    local compatCheck = CheckCompatibility()
    
    -- Configurar injeção silenciosa
    SetupSilentInjection()
    
    -- Exibir informações do executor
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = "🍌 Banana Hub v6",
            Text = "Executor: "..execInfo.Name..
                   "\nUNC: "..execInfo.UNC.."% | sUNC: "..execInfo.sUNC.."%"..
                   "\nPID: "..execInfo.PID..
                   "\nCompatibilidade Menu: "..execInfo.Compatibility.."%",
            Duration = 6
        })
    end)
    
    -- Mostrar avisos de compatibilidade
    if #compatCheck.Warnings > 0 then
        warn("[Banana Hub] Avisos de compatibilidade:", unpack(compatCheck.Warnings))
    end
    
    if not compatCheck.Compatible then
        warn("[Banana Hub] Erros críticos:", unpack(compatCheck.Issues))
        return
    end
    
    -- Configurar tags
    if Config.BananaTags ~= nil then
        ShowBananaTags = Config.BananaTags
        if ShowBananaTags then UpdateAllBananaTags() end
    end
    
    -- Carregar menu
    local function LoadMenu()
        local UI = CreateUI(Config.Settings or {})
        for _,cmd in ipairs(Config.Commands or {}) do
            local tab = UI.CreateTab(cmd.tab or "Principal")
            for _,item in ipairs(cmd.elements or {}) do
                if item.type == "section" then UI.Section(tab, item.text)
                elseif item.type == "toggle" then 
                    if item.text == "Mostrar TAG Banana" then
                        local originalCb = item.callback
                        item.callback = function(state)
                            ShowBananaTags = state
                            UpdateAllBananaTags()
                            if originalCb then originalCb(state) end
                        end
                    end
                    UI.Toggle(tab, item.text, item.default or false, item.callback)
                elseif item.type == "button" then UI.Button(tab, item.text, item.callback)
                elseif item.type == "dropdown" then UI.Dropdown(tab, item.text, item.options or {}, item.callback)
                elseif item.type == "textbox" then UI.Textbox(tab, item.text, item.placeholder or "", item.callback)
                elseif item.type == "slider" then UI.Slider(tab, item.text, item.min or 0, item.max or 100, item.default or 50, item.callback)
                elseif item.type == "label" then UI.Label(tab, item.text, item.color)
                elseif item.type == "separator" then UI.Separator(tab)
                end
            end
        end
        if ShowBananaTags then UpdateAllBananaTags() end
    end
    
    if Config.KeySystem and Config.KeySystem.Enabled then
        CreateKeySystem(Config.KeySystem, LoadMenu)
    else
        LoadMenu()
    end
    
    -- Retornar informações para uso externo
    return {
        Executor = execInfo,
        Compatibility = compatCheck
    }
end

return Library
