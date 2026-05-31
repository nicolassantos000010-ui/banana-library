-- // Nexus UI Library v1.0 - Fast & Beautiful //
-- Desenvolvida para máxima leveza e resposta instantânea.
-- Requer executor com suporte à API Drawing.

local Library = {}
Library.Flags = {}
Library.Windows = {}

local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local function create(name, props)
    local obj = Drawing.new(name)
    for k, v in pairs(props) do
        obj[k] = v
    end
    return obj
end

-- ================== Window ==================
local Window = {}
Window.__index = Window

function Library:CreateWindow(options)
    options = options or {}
    local title = options.Title or "Nexus UI"
    local width = options.Width or 600
    local height = options.Height or 400
    local posX = options.Position and options.Position.X or (workspace.CurrentCamera.ViewportSize.X/2 - width/2)
    local posY = options.Position and options.Position.Y or (workspace.CurrentCamera.ViewportSize.Y/2 - height/2)

    local self = setmetatable({}, Window)
    self.Title = title
    self.Width = width
    self.Height = height
    self.Position = Vector2.new(posX, posY)
    self.TargetPosition = self.Position
    self.Visible = false
    self.Tabs = {}
    self.ActiveTab = nil
    self.DrawingObjects = {}
    self.IsDragging = false
    self.DragStart = nil
    self.DragOffset = nil

    -- Background principal
    self.MainBg = create("Square", {
        Size = Vector2.new(width, height),
        Position = self.Position,
        Color = Color3.fromRGB(20, 20, 20),
        Transparency = 0.15,
        ZIndex = 10,
        CornerRadius = 8,
        Visible = false
    })
    table.insert(self.DrawingObjects, self.MainBg)

    -- Barra de título
    self.TitleBar = create("Square", {
        Size = Vector2.new(width, 30),
        Position = self.Position,
        Color = Color3.fromRGB(30, 30, 30),
        Transparency = 0.1,
        ZIndex = 11,
        CornerRadius = 8,
        Visible = false
    })
    table.insert(self.DrawingObjects, self.TitleBar)

    -- Texto do título
    self.TitleText = create("Text", {
        Text = title,
        Size = 18,
        Position = self.Position + Vector2.new(10, 5),
        Color = Color3.fromRGB(255, 255, 255),
        Transparency = 0,
        ZIndex = 12,
        Font = 3,
        Center = false,
        Visible = false
    })
    table.insert(self.DrawingObjects, self.TitleText)

    -- Botão fechar
    self.CloseButton = create("Text", {
        Text = "X",
        Size = 18,
        Position = self.Position + Vector2.new(width - 25, 5),
        Color = Color3.fromRGB(255, 100, 100),
        Transparency = 0,
        ZIndex = 12,
        Font = 3,
        Center = true,
        Visible = false
    })
    table.insert(self.DrawingObjects, self.CloseButton)

    -- Fundo da barra de abas
    self.TabBarBg = create("Square", {
        Size = Vector2.new(width, 28),
        Position = self.Position + Vector2.new(0, 30),
        Color = Color3.fromRGB(35, 35, 35),
        Transparency = 0.1,
        ZIndex = 11,
        CornerRadius = 6,
        Visible = false
    })
    table.insert(self.DrawingObjects, self.TabBarBg)

    -- Área do container
    self.ContainerBg = create("Square", {
        Size = Vector2.new(width - 10, height - 68),
        Position = self.Position + Vector2.new(5, 63),
        Color = Color3.fromRGB(25, 25, 25),
        Transparency = 0.2,
        ZIndex = 10,
        CornerRadius = 4,
        Visible = false
    })
    table.insert(self.DrawingObjects, self.ContainerBg)

    -- Animação de entrada
    self._animConn = nil
    self:_startTween()

    -- Conexões de input
    self.InputConn = UIS.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        self:_handleInput(input)
    end)

    self.UpdateConn = RunService.Heartbeat:Connect(function()
        self:_updatePositions()
    end)

    table.insert(Library.Windows, self)
    return self
end

function Window:_startTween()
    self.Visible = false
    local offX = -self.Width
    self.Position = Vector2.new(offX, self.TargetPosition.Y)
    self.TargetPosition = Vector2.new(workspace.CurrentCamera.ViewportSize.X/2 - self.Width/2, self.TargetPosition.Y)
    self._animConn = RunService.Heartbeat:Connect(function()
        local pos = self.Position
        local dx = self.TargetPosition.X - pos.X
        if math.abs(dx) <= 1 then
            self.Position = self.TargetPosition
            self.Visible = true
            self:_setVisible(true)
            self._animConn:Disconnect()
            self._animConn = nil
        else
            pos = pos + Vector2.new(dx * 0.2, 0)
            self.Position = pos
            self:_setVisible(true)
            self:_updateDrawings()
        end
    end)
end

function Window:_setVisible(state)
    for _, obj in ipairs(self.DrawingObjects) do
        obj.Visible = state
    end
end

function Window:_updateDrawings()
    local pos = self.Position
    self.MainBg.Position = pos
    self.TitleBar.Position = pos
    self.TitleText.Position = pos + Vector2.new(10, 5)
    self.CloseButton.Position = pos + Vector2.new(self.Width - 25, 5)
    self.TabBarBg.Position = pos + Vector2.new(0, 30)
    self.ContainerBg.Position = pos + Vector2.new(5, 63)
    for _, tab in ipairs(self.Tabs) do
        tab:_updatePositions(pos)
    end
end

function Window:_handleInput(input)
    if not self.Visible then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        local mousePos = UIS:GetMouseLocation()
        -- Fechar
        local closePos = self.CloseButton.Position - Vector2.new(15, 0)
        if mousePos.X >= closePos.X and mousePos.X <= closePos.X + 30 and
           mousePos.Y >= closePos.Y and mousePos.Y <= closePos.Y + 30 then
            self:Toggle()
            return
        end
        -- Arrastar
        local titlePos = self.TitleBar.Position
        if mousePos.X >= titlePos.X and mousePos.X <= titlePos.X + self.Width and
           mousePos.Y >= titlePos.Y and mousePos.Y <= titlePos.Y + 30 then
            self.IsDragging = true
            self.DragStart = mousePos
            self.DragOffset = self.Position - mousePos
        end
        -- Abas
        for _, tab in ipairs(self.Tabs) do
            tab:_handleClick(mousePos)
        end
        if self.ActiveTab then
            self.ActiveTab:_handleClick(mousePos)
        end
    end
end

function Window:_updatePositions()
    if self.IsDragging then
        local mousePos = UIS:GetMouseLocation()
        self.Position = mousePos + self.DragOffset
        self.TargetPosition = self.Position
        self:_updateDrawings()
    end
end

function Window:NewTab(name)
    local tab = setmetatable({
        Window = self,
        Name = name,
        Elements = {},
        DrawingObjects = {},
        Visible = false
    }, Tab)
    tab:_createTabButton()
    table.insert(self.Tabs, tab)
    if #self.Tabs == 1 then
        self:SwitchTab(tab)
    end
    return tab
end

function Window:SwitchTab(tab)
    if self.ActiveTab then
        self.ActiveTab:SetVisible(false)
    end
    self.ActiveTab = tab
    tab:SetVisible(true)
    self:_updateDrawings()
end

function Window:Toggle()
    if self.Visible then
        self.Visible = false
        self:_setVisible(false)
    else
        self.Visible = true
        self:_setVisible(true)
        self:_updateDrawings()
    end
end

-- ================== Tab ==================
local Tab = {}
Tab.__index = Tab

function Tab:_createTabButton()
    local win = self.Window
    local idx = #win.Tabs + 1
    local btnWidth = 100
    local xOffset = 10 + (idx-1) * (btnWidth + 5)
    local bg = create("Square", {
        Size = Vector2.new(btnWidth, 22),
        Position = win.Position + Vector2.new(xOffset, 34),
        Color = Color3.fromRGB(40, 40, 40),
        Transparency = 0.1,
        ZIndex = 12,
        CornerRadius = 4,
        Visible = false
    })
    local txt = create("Text", {
        Text = self.Name,
        Size = 14,
        Position = win.Position + Vector2.new(xOffset + btnWidth/2, 36),
        Color = Color3.fromRGB(200, 200, 200),
        Transparency = 0,
        ZIndex = 13,
        Font = 3,
        Center = true,
        Visible = false
    })
    self.TabButtonBg = bg
    self.TabButtonText = txt
    table.insert(self.DrawingObjects, bg)
    table.insert(self.DrawingObjects, txt)
end

function Tab:_updatePositions(winPos)
    local idx = table.find(self.Window.Tabs, self)
    if not idx then return end
    local btnWidth = 100
    local xOffset = 10 + (idx-1) * (btnWidth + 5)
    self.TabButtonBg.Position = winPos + Vector2.new(xOffset, 34)
    self.TabButtonText.Position = winPos + Vector2.new(xOffset + btnWidth/2, 36)
    local containerPos = winPos + Vector2.new(10, 68)
    local y = 5
    for _, elem in ipairs(self.Elements) do
        elem:_updatePosition(containerPos, y)
        y = y + elem.Height + 5
    end
end

function Tab:_handleClick(mousePos)
    local bg = self.TabButtonBg
    if bg.Visible then
        local pos = bg.Position
        local size = bg.Size
        if mousePos.X >= pos.X and mousePos.X <= pos.X + size.X and
           mousePos.Y >= pos.Y and mousePos.Y <= pos.Y + size.Y then
            self.Window:SwitchTab(self)
            return
        end
    end
    if self.Visible then
        for _, elem in ipairs(self.Elements) do
            elem:_handleClick(mousePos)
        end
    end
end

function Tab:SetVisible(state)
    self.Visible = state
    for _, obj in ipairs(self.DrawingObjects) do
        obj.Visible = state
    end
    for _, elem in ipairs(self.Elements) do
        elem:SetVisible(state)
    end
end

-- ================== Elementos ==================
local Element = {}
Element.__index = Element

function Element:SetVisible(state)
    for _, obj in ipairs(self.DrawingObjects) do
        obj.Visible = state
    end
end

-- Button
local Button = {}
Button.__index = setmetatable(Button, Element)
Button.Height = 30

function Button:Create(parent, text, callback)
    local self = setmetatable({}, Button)
    self.Parent = parent
    self.Text = text
    self.Callback = callback
    self.DrawingObjects = {}
    self.Height = 30
    self.Bg = create("Square", {
        Size = Vector2.new(parent.Window.Width - 30, 24),
        Color = Color3.fromRGB(45, 45, 45),
        Transparency = 0.1,
        ZIndex = 12,
        CornerRadius = 4,
        Visible = false
    })
    self.TextDraw = create("Text", {
        Text = text,
        Size = 14,
        Color = Color3.fromRGB(255, 255, 255),
        Transparency = 0,
        ZIndex = 13,
        Font = 3,
        Center = true,
        Visible = false
    })
    table.insert(self.DrawingObjects, self.Bg)
    table.insert(self.DrawingObjects, self.TextDraw)
    return self
end

function Button:_updatePosition(containerPos, y)
    self.Bg.Position = containerPos + Vector2.new(5, y)
    local xCenter = containerPos.X + 5 + self.Bg.Size.X/2
    self.TextDraw.Position = Vector2.new(xCenter, containerPos.Y + y + 5)
end

function Button:_handleClick(mousePos)
    local bg = self.Bg
    if not bg.Visible then return end
    local pos = bg.Position
    local size = bg.Size
    if mousePos.X >= pos.X and mousePos.X <= pos.X + size.X and
       mousePos.Y >= pos.Y and mousePos.Y <= pos.Y + size.Y then
        if self.Callback then self.Callback() end
    end
end

-- Toggle
local Toggle = {}
Toggle.__index = setmetatable(Toggle, Element)
Toggle.Height = 24

function Toggle:Create(parent, text, default, flag, callback)
    local self = setmetatable({}, Toggle)
    self.Parent = parent
    self.Text = text
    self.Value = default or false
    self.Flag = flag
    self.Callback = callback
    self.DrawingObjects = {}
    self.Height = 24
    self.Bg = create("Square", {
        Size = Vector2.new(40, 20),
        Color = self.Value and Color3.fromRGB(0, 170, 255) or Color3.fromRGB(60, 60, 60),
        Transparency = 0.1,
        ZIndex = 12,
        CornerRadius = 10,
        Visible = false
    })
    self.Knob = create("Square", {
        Size = Vector2.new(16, 16),
        Color = Color3.fromRGB(255, 255, 255),
        Transparency = 0,
        ZIndex = 13,
        CornerRadius = 8,
        Visible = false
    })
    self.TextDraw = create("Text", {
        Text = text,
        Size = 14,
        Color = Color3.fromRGB(200, 200, 200),
        Transparency = 0,
        ZIndex = 13,
        Font = 3,
        Center = false,
        Visible = false
    })
    table.insert(self.DrawingObjects, self.Bg)
    table.insert(self.DrawingObjects, self.Knob)
    table.insert(self.DrawingObjects, self.TextDraw)
    if flag then Library.Flags[flag] = self.Value end
    return self
end

function Toggle:_updatePosition(containerPos, y)
    self.Bg.Position = containerPos + Vector2.new(5, y+2)
    self.Knob.Position = self.Bg.Position + Vector2.new(self.Value and 21 or 3, 2)
    self.TextDraw.Position = containerPos + Vector2.new(50, y+2)
end

function Toggle:_handleClick(mousePos)
    local bg = self.Bg
    if not bg.Visible then return end
    local pos = bg.Position
    local size = bg.Size
    if mousePos.X >= pos.X and mousePos.X <= pos.X + size.X and
       mousePos.Y >= pos.Y and mousePos.Y <= pos.Y + size.Y then
        self.Value = not self.Value
        self.Bg.Color = self.Value and Color3.fromRGB(0, 170, 255) or Color3.fromRGB(60, 60, 60)
        self.Knob.Position = bg.Position + Vector2.new(self.Value and 21 or 3, 2)
        if self.Flag then Library.Flags[self.Flag] = self.Value end
        if self.Callback then self.Callback(self.Value) end
    end
end

-- Slider
local Slider = {}
Slider.__index = setmetatable(Slider, Element)
Slider.Height = 30

function Slider:Create(parent, text, min, max, default, flag, callback)
    local self = setmetatable({}, Slider)
    self.Parent = parent
    self.Text = text
    self.Min = min
    self.Max = max
    self.Value = default or min
    self.Flag = flag
    self.Callback = callback
    self.DrawingObjects = {}
    self.Height = 30
    self.Bar = create("Square", {
        Size = Vector2.new(parent.Window.Width - 80, 6),
        Color = Color3.fromRGB(50, 50, 50),
        Transparency = 0.1,
        ZIndex = 12,
        CornerRadius = 3,
        Visible = false
    })
    self.Fill = create("Square", {
        Size = Vector2.new(0, 6),
        Color = Color3.fromRGB(0, 170, 255),
        Transparency = 0,
        ZIndex = 13,
        CornerRadius = 3,
        Visible = false
    })
    self.Knob = create("Square", {
        Size = Vector2.new(12, 12),
        Color = Color3.fromRGB(255, 255, 255),
        Transparency = 0,
        ZIndex = 14,
        CornerRadius = 6,
        Visible = false
    })
    self.TextDraw = create("Text", {
        Text = text,
        Size = 14,
        Color = Color3.fromRGB(200, 200, 200),
        Transparency = 0,
        ZIndex = 13,
        Font = 3,
        Center = false,
        Visible = false
    })
    self.ValueText = create("Text", {
        Text = tostring(self.Value),
        Size = 12,
        Color = Color3.fromRGB(200, 200, 200),
        Transparency = 0,
        ZIndex = 13,
        Font = 3,
        Center = true,
        Visible = false
    })
    table.insert(self.DrawingObjects, self.Bar)
    table.insert(self.DrawingObjects, self.Fill)
    table.insert(self.DrawingObjects, self.Knob)
    table.insert(self.DrawingObjects, self.TextDraw)
    table.insert(self.DrawingObjects, self.ValueText)
    self.Dragging = false
    if flag then Library.Flags[flag] = self.Value end
    self:_updateValue(self.Value)
    return self
end

function Slider:_updateValue(val)
    self.Value = math.clamp(val, self.Min, self.Max)
    local percent = (self.Value - self.Min) / (self.Max - self.Min)
    self.Fill.Size = Vector2.new(self.Bar.Size.X * percent, 6)
    self.Knob.Position = self.Bar.Position + Vector2.new(self.Bar.Size.X * percent - 6, -3)
    self.ValueText.Text = tostring(math.floor(self.Value * 100) / 100)
    if self.Flag then Library.Flags[self.Flag] = self.Value end
    if self.Callback then self.Callback(self.Value) end
end

function Slider:_updatePosition(containerPos, y)
    self.Bar.Position = containerPos + Vector2.new(50, y+10)
    self.Fill.Position = self.Bar.Position
    self.Knob.Position = self.Bar.Position + Vector2.new(self.Bar.Size.X * ((self.Value - self.Min)/(self.Max - self.Min)) - 6, -3)
    self.TextDraw.Position = containerPos + Vector2.new(5, y+5)
    self.ValueText.Position = containerPos + Vector2.new(self.Parent.Window.Width - 50, y+5)
end

function Slider:_handleClick(mousePos)
    local bar = self.Bar
    if not bar.Visible then return end
    local pos = bar.Position
    local size = bar.Size
    if mousePos.X >= pos.X and mousePos.X <= pos.X + size.X and
       mousePos.Y >= pos.Y - 5 and mousePos.Y <= pos.Y + size.Y + 5 then
        self.Dragging = true
        self:_updateFromMouse(mousePos)
    end
end

function Slider:_handleMouseMove(mousePos)
    if self.Dragging and self.Bar.Visible then
        self:_updateFromMouse(mousePos)
    end
end

function Slider:_handleMouseRelease()
    self.Dragging = false
end

function Slider:_updateFromMouse(mousePos)
    local barX = self.Bar.Position.X
    local barWidth = self.Bar.Size.X
    local relativeX = math.clamp(mousePos.X - barX, 0, barWidth)
    local percent = relativeX / barWidth
    local val = self.Min + percent * (self.Max - self.Min)
    self:_updateValue(val)
end

-- Dropdown
local Dropdown = {}
Dropdown.__index = setmetatable(Dropdown, Element)
Dropdown.Height = 24

function Dropdown:Create(parent, text, options, default, flag, callback)
    local self = setmetatable({}, Dropdown)
    self.Parent = parent
    self.Text = text
    self.Options = options
    self.Value = default or options[1]
    self.Flag = flag
    self.Callback = callback
    self.DrawingObjects = {}
    self.Height = 24
    self.Open = false
    self.OptionsList = {}
    self.ListContainer = {}
    self.Bg = create("Square", {
        Size = Vector2.new(parent.Window.Width - 100, 22),
        Color = Color3.fromRGB(45, 45, 45),
        Transparency = 0.1,
        ZIndex = 12,
        CornerRadius = 4,
        Visible = false
    })
    self.TextDraw = create("Text", {
        Text = text .. ": " .. self.Value,
        Size = 13,
        Color = Color3.fromRGB(200, 200, 200),
        Transparency = 0,
        ZIndex = 13,
        Font = 3,
        Center = false,
        Visible = false
    })
    table.insert(self.DrawingObjects, self.Bg)
    table.insert(self.DrawingObjects, self.TextDraw)
    if flag then Library.Flags[flag] = self.Value end
    return self
end

function Dropdown:_createOptionList()
    for _, obj in ipairs(self.ListContainer) do obj:Remove() end
    self.ListContainer = {}
    self.OptionsList = {}
    local listY = self.Bg.Position.Y + 24
    for i, opt in ipairs(self.Options) do
        local bg = create("Square", {
            Size = Vector2.new(self.Bg.Size.X, 20),
            Position = Vector2.new(self.Bg.Position.X, listY + (i-1)*20),
            Color = Color3.fromRGB(50, 50, 50),
            Transparency = 0.1,
            ZIndex = 15,
            CornerRadius = 2,
            Visible = self.Open
        })
        local txt = create("Text", {
            Text = opt,
            Size = 13,
            Position = bg.Position + Vector2.new(5, 2),
            Color = Color3.fromRGB(220, 220, 220),
            Transparency = 0,
            ZIndex = 16,
            Font = 3,
            Center = false,
            Visible = self.Open
        })
        table.insert(self.ListContainer, bg)
        table.insert(self.ListContainer, txt)
        table.insert(self.OptionsList, {Bg = bg, Text = txt, Value = opt})
    end
end

function Dropdown:SetVisible(state)
    Element.SetVisible(self, state)
    if not state then
        self.Open = false
        self:_createOptionList()
    end
end

function Dropdown:_updatePosition(containerPos, y)
    self.Bg.Position = containerPos + Vector2.new(100, y)
    self.TextDraw.Position = containerPos + Vector2.new(105, y+2)
    if self.Open then self:_createOptionList() end
end

function Dropdown:_handleClick(mousePos)
    local bg = self.Bg
    if not bg.Visible then return end
    local pos = bg.Position
    local size = bg.Size
    if mousePos.X >= pos.X and mousePos.X <= pos.X + size.X and
       mousePos.Y >= pos.Y and mousePos.Y <= pos.Y + size.Y then
        self.Open = not self.Open
        self:_createOptionList()
        return
    end
    if self.Open then
        for _, item in ipairs(self.OptionsList) do
            local ibg = item.Bg
            if ibg.Visible then
                if mousePos.X >= ibg.Position.X and mousePos.X <= ibg.Position.X + ibg.Size.X and
                   mousePos.Y >= ibg.Position.Y and mousePos.Y <= ibg.Position.Y + ibg.Size.Y then
                    self.Value = item.Value
                    self.TextDraw.Text = self.Text .. ": " .. self.Value
                    self.Open = false
                    self:_createOptionList()
                    if self.Flag then Library.Flags[self.Flag] = self.Value end
                    if self.Callback then self.Callback(self.Value) end
                    return
                end
            end
        end
        self.Open = false
        self:_createOptionList()
    end
end

-- Textbox (somente display, sem entrada por teclado)
local Textbox = {}
Textbox.__index = setmetatable(Textbox, Element)
Textbox.Height = 28

function Textbox:Create(parent, text, default, flag, callback)
    local self = setmetatable({}, Textbox)
    self.Parent = parent
    self.Text = text
    self.Value = default or ""
    self.Flag = flag
    self.Callback = callback
    self.DrawingObjects = {}
    self.Height = 28
    self.Bg = create("Square", {
        Size = Vector2.new(parent.Window.Width - 100, 22),
        Color = Color3.fromRGB(35, 35, 35),
        Transparency = 0.1,
        ZIndex = 12,
        CornerRadius = 4,
        Visible = false
    })
    self.Label = create("Text", {
        Text = text,
        Size = 14,
        Color = Color3.fromRGB(200, 200, 200),
        Transparency = 0,
        ZIndex = 13,
        Font = 3,
        Center = false,
        Visible = false
    })
    self.ValueText = create("Text", {
        Text = self.Value,
        Size = 14,
        Color = Color3.fromRGB(255, 255, 255),
        Transparency = 0,
        ZIndex = 13,
        Font = 3,
        Center = false,
        Visible = false
    })
    table.insert(self.DrawingObjects, self.Bg)
    table.insert(self.DrawingObjects, self.Label)
    table.insert(self.DrawingObjects, self.ValueText)
    if flag then Library.Flags[flag] = self.Value end
    return self
end

function Textbox:_updatePosition(containerPos, y)
    self.Bg.Position = containerPos + Vector2.new(100, y+2)
    self.Label.Position = containerPos + Vector2.new(5, y+2)
    self.ValueText.Position = containerPos + Vector2.new(105, y+4)
end

function Textbox:_handleClick(mousePos) end

-- Label
local Label = {}
Label.__index = setmetatable(Label, Element)
Label.Height = 20

function Label:Create(parent, text)
    local self = setmetatable({}, Label)
    self.Parent = parent
    self.Text = text
    self.DrawingObjects = {}
    self.Height = 20
    self.TextDraw = create("Text", {
        Text = text,
        Size = 14,
        Color = Color3.fromRGB(180, 180, 180),
        Transparency = 0,
        ZIndex = 13,
        Font = 3,
        Center = false,
        Visible = false
    })
    table.insert(self.DrawingObjects, self.TextDraw)
    return self
end

function Label:_updatePosition(containerPos, y)
    self.TextDraw.Position = containerPos + Vector2.new(10, y)
end

function Label:_handleClick(mousePos) end

-- ================== Handlers globais ==================
local moveConn = UIS.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        local mousePos = UIS:GetMouseLocation()
        for _, win in ipairs(Library.Windows) do
            if win.ActiveTab then
                for _, elem in ipairs(win.ActiveTab.Elements) do
                    if elem._handleMouseMove then elem:_handleMouseMove(mousePos) end
                end
            end
        end
    end
end)

local endConn = UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        for _, win in ipairs(Library.Windows) do
            win.IsDragging = false
            if win.ActiveTab then
                for _, elem in ipairs(win.ActiveTab.Elements) do
                    if elem._handleMouseRelease then elem:_handleMouseRelease() end
                end
            end
        end
    end
end)

Library.Cleanup = function()
    moveConn:Disconnect()
    endConn:Disconnect()
    for _, win in ipairs(Library.Windows) do
        win.InputConn:Disconnect()
        win.UpdateConn:Disconnect()
        if win._animConn then win._animConn:Disconnect() end
        for _, tab in ipairs(win.Tabs) do
            for _, elem in ipairs(tab.Elements) do
                for _, obj in ipairs(elem.DrawingObjects) do obj:Remove() end
            end
            for _, obj in ipairs(tab.DrawingObjects) do obj:Remove() end
        end
        for _, obj in ipairs(win.DrawingObjects) do obj:Remove() end
    end
end

return Library