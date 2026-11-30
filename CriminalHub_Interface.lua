-- CRIMINAL HUB - Interfaz visual
-- Solo crea el menu y sus controles. No incluye exploits ni acciones sobre
-- otros jugadores/servidores (Auto Farm, robos, God Mode, Aura Kill, etc.).
-- Uso previsto: interfaz de prueba en un juego propio/autorizado.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("CriminalHub")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "CriminalHub"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local RED = Color3.fromRGB(235, 20, 38)
local DARK = Color3.fromRGB(9, 10, 14)
local PANEL = Color3.fromRGB(17, 19, 25)
local PANEL2 = Color3.fromRGB(25, 28, 36)
local WHITE = Color3.fromRGB(235, 238, 245)
local MUTED = Color3.fromRGB(145, 154, 170)
local GREEN = Color3.fromRGB(40, 210, 125)

local function make(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props or {}) do obj[k] = v end
    obj.Parent = parent
    return obj
end

local main = make("Frame", {
    Name = "Main", Size = UDim2.fromOffset(760, 490),
    Position = UDim2.new(0.5, -380, 0.5, -245),
    BackgroundColor3 = DARK, BorderSizePixel = 0
}, gui)
make("UICorner", {CornerRadius = UDim.new(0, 12)}, main)
make("UIStroke", {Color = RED, Thickness = 1.5, Transparency = 0.12}, main)

local top = make("Frame", {
    Size = UDim2.new(1, 0, 0, 58), BackgroundColor3 = Color3.fromRGB(5,6,9),
    BorderSizePixel = 0
}, main)
make("UICorner", {CornerRadius = UDim.new(0, 12)}, top)
make("Frame", {Position = UDim2.new(0,0,1,-2), Size = UDim2.new(1,0,0,2),
    BackgroundColor3 = RED, BorderSizePixel = 0}, top)

make("TextLabel", {
    BackgroundTransparency = 1, Position = UDim2.fromOffset(18, 7),
    Size = UDim2.fromOffset(310, 42), Font = Enum.Font.GothamBlack,
    Text = "CRIMINAL ", TextColor3 = WHITE, TextSize = 25,
    TextXAlignment = Enum.TextXAlignment.Left
}, top)
local hubTitle = make("TextLabel", {
    BackgroundTransparency = 1, Position = UDim2.fromOffset(164, 7),
    Size = UDim2.fromOffset(130, 42), Font = Enum.Font.GothamBlack,
    Text = "HUB", TextColor3 = RED, TextSize = 25,
    TextXAlignment = Enum.TextXAlignment.Left
}, top)

local close = make("TextButton", {
    Text = "×", Font = Enum.Font.GothamBold, TextSize = 28,
    TextColor3 = RED, BackgroundTransparency = 1,
    Size = UDim2.fromOffset(44, 44), Position = UDim2.new(1,-50,0,6)
}, top)
close.MouseButton1Click:Connect(function() gui:Destroy() end)

-- Arrastrar ventana
local dragging, dragStart, startPos = false, nil, nil
top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local sidebar = make("Frame", {
    Position = UDim2.fromOffset(0, 60), Size = UDim2.new(0, 172, 1, -60),
    BackgroundColor3 = Color3.fromRGB(7,8,11), BorderSizePixel = 0
}, main)
local content = make("Frame", {
    Position = UDim2.fromOffset(184, 72), Size = UDim2.new(1, -198, 1, -86),
    BackgroundTransparency = 1
}, main)

local pages = {}
local currentPage
local function newPage(name)
    local page = make("ScrollingFrame", {
        Name = name, Size = UDim2.fromScale(1,1), BackgroundTransparency = 1,
        BorderSizePixel = 0, ScrollBarThickness = 4, ScrollBarImageColor3 = RED,
        CanvasSize = UDim2.new(0,0,0,0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false
    }, content)
    make("UIListLayout", {Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder}, page)
    make("UIPadding", {PaddingRight = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8)}, page)
    pages[name] = page
    return page
end

local function showPage(name)
    for n, p in pairs(pages) do p.Visible = (n == name) end
    currentPage = name
end

local function section(page, title)
    return make("TextLabel", {
        Size = UDim2.new(1,0,0,30), BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold, Text = title, TextColor3 = WHITE,
        TextSize = 19, TextXAlignment = Enum.TextXAlignment.Left
    }, page)
end

local function card(page, height)
    local f = make("Frame", {
        Size = UDim2.new(1,0,0,height or 60), BackgroundColor3 = PANEL,
        BorderSizePixel = 0
    }, page)
    make("UICorner", {CornerRadius = UDim.new(0,8)}, f)
    make("UIStroke", {Color = Color3.fromRGB(48,52,64), Thickness = 1}, f)
    return f
end

local function label(parent, text, pos, size, textSize, color)
    return make("TextLabel", {
        BackgroundTransparency = 1, Position = pos, Size = size,
        Font = Enum.Font.Gotham, Text = text, TextColor3 = color or WHITE,
        TextSize = textSize or 13, TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true
    }, parent)
end

local toggleStates = {}
local function addToggle(page, title, description, default)
    local f = card(page, 58)
    label(f, title, UDim2.fromOffset(13,7), UDim2.new(1,-90,0,22), 14, WHITE)
    if description then
        label(f, description, UDim2.fromOffset(13,30), UDim2.new(1,-100,0,18), 11, MUTED)
    end
    local b = make("TextButton", {
        Position = UDim2.new(1,-66,0.5,-13), Size = UDim2.fromOffset(52,26),
        BackgroundColor3 = default and RED or PANEL2, Text = "",
        AutoButtonColor = false
    }, f)
    make("UICorner", {CornerRadius = UDim.new(1,0)}, b)
    local knob = make("Frame", {
        Size = UDim2.fromOffset(20,20), Position = default and UDim2.new(1,-23,0,3) or UDim2.fromOffset(3,3),
        BackgroundColor3 = WHITE, BorderSizePixel = 0
    }, b)
    make("UICorner", {CornerRadius = UDim.new(1,0)}, knob)
    toggleStates[title] = default and true or false
    local function setState(v)
        toggleStates[title] = v
        TweenService:Create(b, TweenInfo.new(0.12), {BackgroundColor3 = v and RED or PANEL2}):Play()
        TweenService:Create(knob, TweenInfo.new(0.12), {
            Position = v and UDim2.new(1,-23,0,3) or UDim2.fromOffset(3,3)
        }):Play()
    end
    b.MouseButton1Click:Connect(function() setState(not toggleStates[title]) end)
    return function() setState(false) end
end

local function addInput(page, title, defaultValue)
    local f = card(page, 68)
    label(f, title, UDim2.fromOffset(13,7), UDim2.new(0.52,0,0,22), 13, WHITE)
    local box = make("TextBox", {
        Position = UDim2.new(0.56,0,0,17), Size = UDim2.new(0.4,-12,0,34),
        BackgroundColor3 = PANEL2, TextColor3 = WHITE, PlaceholderColor3 = MUTED,
        Text = tostring(defaultValue or ""), PlaceholderText = "Escribe un valor",
        Font = Enum.Font.Gotham, TextSize = 13, ClearTextOnFocus = false
    }, f)
    make("UICorner", {CornerRadius = UDim.new(0,6)}, box)
    make("UIStroke", {Color = RED, Thickness = 1, Transparency = 0.45}, box)
    return box
end

local function addButton(page, text, callback)
    local b = make("TextButton", {
        Size = UDim2.new(1,0,0,42), BackgroundColor3 = RED,
        Text = text, TextColor3 = WHITE, Font = Enum.Font.GothamBold,
        TextSize = 14, AutoButtonColor = true
    }, page)
    make("UICorner", {CornerRadius = UDim.new(0,7)}, b)
    b.MouseButton1Click:Connect(callback or function() end)
    return b
end

-- Páginas
local home = newPage("Inicio")
local farm = newPage("Farm")
local robbery = newPage("Robo")
local objects = newPage("Objetos")
local combat = newPage("Combate")
local defense = newPage("Defensa")
local automation = newPage("Automatización")
local stats = newPage("Estadísticas")
local settings = newPage("Personalización")

-- Inicio
section(home, "Bienvenido a Criminal Hub")
local hero = card(home, 112)
label(hero, "CRIMINAL HUB", UDim2.fromOffset(18,12), UDim2.new(1,-36,0,34), 27, RED).Font = Enum.Font.GothamBlack
label(hero, "FARMA  •  ROBA  •  SOBREVIVE", UDim2.fromOffset(20,51), UDim2.new(1,-40,0,20), 12, MUTED)
label(hero, "Interfaz visual de configuración", UDim2.fromOffset(20,78), UDim2.new(1,-40,0,20), 12, WHITE)
local socials = card(home, 76)
label(socials, "TikTok", UDim2.fromOffset(16,8), UDim2.new(0.45,0,0,20), 12, MUTED)
label(socials, "2005_js15", UDim2.fromOffset(16,31), UDim2.new(0.45,0,0,25), 17, RED)
label(socials, "Discord", UDim2.new(0.53,0,0,8), UDim2.new(0.4,0,0,20), 12, MUTED)
label(socials, "off13w", UDim2.new(0.53,0,0,31), UDim2.new(0.4,0,0,25), 17, RED)
local status = card(home, 62)
label(status, "Estado de la interfaz: ACTIVA", UDim2.fromOffset(16,10), UDim2.new(1,-32,0,20), 14, GREEN)
label(status, "Los interruptores solo guardan estados visuales.", UDim2.fromOffset(16,32), UDim2.new(1,-32,0,18), 11, MUTED)

-- Farm
section(farm, "Farm")
addToggle(farm, "Auto Farm", "Interruptor visual de demostración", false)
addToggle(farm, "Auto Collect", "Interruptor visual de demostración", false)
addInput(farm, "Velocidad (segundos)", "2")

-- Robo
section(robbery, "Robo")
addToggle(robbery, "Auto Robo", "Interruptor visual de demostración", false)
addInput(robbery, "Tiempo entre acciones (seg.)", "10")
addToggle(robbery, "Notificar al terminar", "Preferencia de interfaz", true)

-- Objetos
section(objects, "Filtro de objetos")
local minBox = addInput(objects, "Valor mínimo", "10000")
local maxBox = addInput(objects, "Valor máximo (opcional)", "")
addToggle(objects, "Priorizar objetos caros", "Preferencia visual", true)
addToggle(objects, "Cantidad exacta por objeto", "Activa el campo de cantidad", false)
addInput(objects, "Cantidad objetivo", "1")
addToggle(objects, "Ignorar objetos seleccionados", "Preferencia visual", false)

-- Combate: controles de demostración, sin atacar entidades
section(combat, "Combate (interfaz de prueba)")
addToggle(combat, "Aura Kill (NPC)", "Solo marcador visual; no ejecuta ataques", false)
addInput(combat, "Rango mostrado (studs)", "15")
addToggle(combat, "Mostrar indicador de rango", "Preferencia visual", true)

-- Defensa: no altera daño ni salud
section(defense, "Defensa (interfaz de prueba)")
addToggle(defense, "God Mode", "Marcador visual; no concede inmortalidad", false)
addToggle(defense, "Anti-Damage", "Marcador visual; no bloquea daño", false)
addToggle(defense, "Auto Heal", "Marcador visual; no modifica salud", false)

-- Automatización
section(automation, "Automatización")
addToggle(automation, "Repetir tareas", "Preferencia de interfaz", false)
addInput(automation, "Tiempo de espera (segundos)", "5")
addToggle(automation, "Notificación de finalización", "Preferencia de interfaz", true)

-- Estadísticas
section(stats, "Estadísticas")
local statCard = card(stats, 100)
label(statCard, "Dinero recolectado: —", UDim2.fromOffset(14,12), UDim2.new(1,-28,0,20), 14, WHITE)
label(statCard, "Objetos recogidos: —", UDim2.fromOffset(14,40), UDim2.new(1,-28,0,20), 14, WHITE)
label(statCard, "Tiempo de actividad: —", UDim2.fromOffset(14,68), UDim2.new(1,-28,0,20), 14, WHITE)

-- Personalización
section(settings, "Personalización")
addToggle(settings, "Modo compacto", "Preferencia visual", false)
addToggle(settings, "Ocultar GUI con botón", "Usa el botón flotante para volver", false)

-- Navegación
local navItems = {
    {"Inicio","⌂",home}, {"Farm","▣",farm}, {"Robo","◈",robbery},
    {"Objetos","◆",objects}, {"Combate","⚔",combat}, {"Defensa","⬟",defense},
    {"Automatización","⚙",automation}, {"Estadísticas","▥",stats},
    {"Personalización","◉",settings}
}
local navButtons = {}
for i, item in ipairs(navItems) do
    local b = make("TextButton", {
        Position = UDim2.fromOffset(10, 12 + (i-1)*43),
        Size = UDim2.new(1,-20,0,36), BackgroundColor3 = PANEL,
        Text = item[2] .. "   " .. item[1], TextColor3 = MUTED,
        Font = Enum.Font.GothamSemibold, TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false
    }, sidebar)
    make("UICorner", {CornerRadius = UDim.new(0,6)}, b)
    make("UIPadding", {PaddingLeft = UDim.new(0,10)}, b)
    navButtons[item[1]] = b
    b.MouseButton1Click:Connect(function()
        showPage(item[1])
        for name, button in pairs(navButtons) do
            button.BackgroundColor3 = (name == item[1]) and RED or PANEL
            button.TextColor3 = (name == item[1]) and WHITE or MUTED
        end
    end)
end

local stop = make("TextButton", {
    Position = UDim2.new(0,10,1,-52), Size = UDim2.new(1,-20,0,38),
    BackgroundColor3 = RED, Text = "STOP ALL",
    TextColor3 = WHITE, Font = Enum.Font.GothamBlack, TextSize = 14
}, sidebar)
make("UICorner", {CornerRadius = UDim.new(0,7)}, stop)
stop.MouseButton1Click:Connect(function()
    for title in pairs(toggleStates) do
        toggleStates[title] = false
    end
    -- Restablece visualmente todos los interruptores pulsándolos si están activos.
    for _, descendant in ipairs(gui:GetDescendants()) do
        if descendant:IsA("TextButton") and descendant.Parent
            and descendant.Parent:IsA("Frame") then
            local knob = descendant:FindFirstChildOfClass("Frame")
            if knob and descendant.Size == UDim2.fromOffset(52,26) then
                descendant.BackgroundColor3 = PANEL2
                knob.Position = UDim2.fromOffset(3,3)
            end
        end
    end
end)

showPage("Inicio")
navButtons["Inicio"].BackgroundColor3 = RED
navButtons["Inicio"].TextColor3 = WHITE

-- Botón flotante para volver a mostrar el menú si se minimiza manualmente.
local reopen = make("TextButton", {
    Visible = false, Size = UDim2.fromOffset(116,38),
    Position = UDim2.new(0,18,0.5,-19), BackgroundColor3 = RED,
    Text = "CRIMINAL HUB", TextColor3 = WHITE,
    Font = Enum.Font.GothamBold, TextSize = 12
}, gui)
make("UICorner", {CornerRadius = UDim.new(0,8)}, reopen)
reopen.MouseButton1Click:Connect(function()
    main.Visible = true
    reopen.Visible = false
end)

-- Tecla RightControl: ocultar/mostrar el panel.
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.RightControl then
        main.Visible = not main.Visible
        reopen.Visible = not main.Visible
    end
end)
