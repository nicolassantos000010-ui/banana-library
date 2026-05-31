--[[ BANANA HUB UI LOADER v4 - COM KEY SYSTEM ]]

local UIS = game:GetService("UserInputService")
local Tween = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")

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
            setclipboard or toclipboard = function(text)
                local success, result = pcall(function()
                    game:GetService("StarterGui"):SetCore("CopyToClipboard", text)
                end)
                if not success then
                    print("Não foi possível copiar o link. Copie manualmente: " .. text)
                end
            end
            pcall(function() setclipboard(Config.GetKeyLink) end)
            pcall(function() toclipboard(Config.GetKeyLink) end)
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
        DF.ZIndex = 10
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
    if Config.KeySystem and Config.KeySystem.Enabled then
        CreateKeySystem(Config.KeySystem, function()
            local UI = CreateUI(Config.Settings or {})
            for _,cmd in ipairs(Config.Commands or {}) do
                local tab = UI.CreateTab(cmd.tab or "Principal")
                for _,item in ipairs(cmd.elements or {}) do
                    if item.type == "section" then UI.Section(tab, item.text)
                    elseif item.type == "toggle" then UI.Toggle(tab, item.text, item.default or false, item.callback)
                    elseif item.type == "button" then UI.Button(tab, item.text, item.callback)
                    elseif item.type == "dropdown" then UI.Dropdown(tab, item.text, item.options or {}, item.callback)
                    elseif item.type == "textbox" then UI.Textbox(tab, item.text, item.placeholder or "", item.callback)
                    elseif item.type == "slider" then UI.Slider(tab, item.text, item.min or 0, item.max or 100, item.default or 50, item.callback)
                    elseif item.type == "label" then UI.Label(tab, item.text, item.color)
                    elseif item.type == "separator" then UI.Separator(tab)
                    end
                end
            end
        end)
    else
        local UI = CreateUI(Config.Settings or {})
        for _,cmd in ipairs(Config.Commands or {}) do
            local tab = UI.CreateTab(cmd.tab or "Principal")
            for _,item in ipairs(cmd.elements or {}) do
                if item.type == "section" then UI.Section(tab, item.text)
                elseif item.type == "toggle" then UI.Toggle(tab, item.text, item.default or false, item.callback)
                elseif item.type == "button" then UI.Button(tab, item.text, item.callback)
                elseif item.type == "dropdown" then UI.Dropdown(tab, item.text, item.options or {}, item.callback)
                elseif item.type == "textbox" then UI.Textbox(tab, item.text, item.placeholder or "", item.callback)
                elseif item.type == "slider" then UI.Slider(tab, item.text, item.min or 0, item.max or 100, item.default or 50, item.callback)
                elseif item.type == "label" then UI.Label(tab, item.text, item.color)
                elseif item.type == "separator" then UI.Separator(tab)
                end
            end
        end
    end
end

return Library