-- ======================
-- SBS HUB COMPLETO FINAL (FIX TOTAL)
-- ======================
repeat task.wait() until game:IsLoaded()

-- ======================
-- SERVICIOS
-- ======================
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- ======================
-- GUI PRINCIPAL
-- ======================
local screenGui = Instance.new("ScreenGui", PlayerGui)
screenGui.Name = "SBS_HUB"
screenGui.ResetOnSpawn = false

local mainFrame = Instance.new("Frame", screenGui)
mainFrame.Size = UDim2.new(0,500,0,350)
mainFrame.Position = UDim2.new(0.5,-250,0.5,-175)
mainFrame.BackgroundColor3 = Color3.fromRGB(0,0,0)
mainFrame.BorderSizePixel = 0

local stroke = Instance.new("UIStroke", mainFrame)
stroke.Color = Color3.fromRGB(255,255,255)
stroke.Thickness = 2

-- ======================
-- DRAG MAIN FRAME
-- ======================
do
    local dragging, dragStart, startPos, dragInput
    local function update(input)
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end

    mainFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = mainFrame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)

    mainFrame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then update(input) end
    end)
end

-- ======================
-- TITULO
-- ======================
local title = Instance.new("TextLabel", mainFrame)
title.Size = UDim2.new(1,0,0,50)
title.BackgroundColor3 = Color3.fromRGB(0,0,0)
title.Text = "SBS HUB | Scary Shawarma"
title.TextColor3 = Color3.fromRGB(255,255,255)
title.Font = Enum.Font.GothamBold
title.TextScaled = true

local line = Instance.new("Frame", mainFrame)
line.Size = UDim2.new(1,0,0,2)
line.Position = UDim2.new(0,0,0,50)
line.BackgroundColor3 = Color3.fromRGB(255,255,255)

-- ======================
-- FRAMES
-- ======================
local leftFrame = Instance.new("ScrollingFrame", mainFrame)
leftFrame.Size = UDim2.new(0,150,1,-52)
leftFrame.Position = UDim2.new(0,0,0,52)
leftFrame.BackgroundColor3 = Color3.fromRGB(0,0,0)
leftFrame.BorderSizePixel = 0
leftFrame.ScrollBarThickness = 6
leftFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y

local rightFrame = Instance.new("ScrollingFrame", mainFrame)
rightFrame.Size = UDim2.new(1,-150,1,-52)
rightFrame.Position = UDim2.new(0,150,0,52)
rightFrame.BackgroundColor3 = Color3.fromRGB(0,0,0)
rightFrame.BorderSizePixel = 0

local midLine = Instance.new("Frame", mainFrame)
midLine.Size = UDim2.new(0,2,1,-52)
midLine.Position = UDim2.new(0,150,0,52)
midLine.BackgroundColor3 = Color3.fromRGB(255,255,255)

-- ======================
-- BOTONES
-- ======================
local function createButton(parent,text,y,callback)
    local b = Instance.new("TextButton", parent)
    b.Size = UDim2.new(1,-20,0,30)
    b.Position = UDim2.new(0,10,0,y)
    b.BackgroundColor3 = Color3.fromRGB(20,20,20)
    b.TextColor3 = Color3.fromRGB(255,255,255)
    b.Text = text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.BorderSizePixel = 0
    b.MouseButton1Click:Connect(callback)
end

local function clearFrame(frame)
    for _,v in pairs(frame:GetChildren()) do
        if v:IsA("TextButton") or v:IsA("TextLabel") then
            v:Destroy()
        end
    end
    frame.CanvasPosition = Vector2.new(0,0)
end

-- ======================
-- SCROLL POR SUBMENU
-- ======================
local scrollConfig = {
    ["MAIN"] = false,
    ["SHAWARMA"] = false,
    ["ESP"] = true,
    ["OP"] = true,
    ["TELEPORT"] = true,
    ["PROXIMITY PROMPT"] = false,
    ["ANTIS"] = false,
    ["AUTO FARM"] = false,
    ["UPDATES"] = false,
    ["LOBBY"] = false,
    ["Fps"] = false,
    ["YOUTUBE"] = false
}

-- ======================
-- MENUS
-- ======================
local menuOrder = {"MAIN","SHAWARMA","ESP","OP","TELEPORT","PROXIMITY PROMPT","ANTIS","AUTO FARM","UPDATES","LOBBY","Fps","YOUTUBE"}

local menuData = {
    ["MAIN"] = {
        "LOCALPLAYER",
        "DESYNC",
        "INVISIBLE",
        "FULL BRIGHT",
        "SERVER BROWSER"
    },
    ["SHAWARMA"] = {
        "MAKE SHAWARMA",
        "AUTO MAKE SHAWARMA",
    },
    ["ESP"] = {
        "ESP PLAYERS",
        "ESP ANOMALY",
        "ESP NO ANOMALY",
        "ESP SCREAM",
        "ESP CLOWN",
        "ESP MIKE",
        "ESP DEER",
        "ESP LITE_YAMI",
        "ESP INTERNT",
        "ESP CAT",
        "ESP TALL_MAN"
    },
    ["OP"] = {
        "SEMI-GODMODE",
        "REVIVIR",
        "METER AEL INSPECTOR",
        "DETECTOR",
        "TODOS LOS PROMPT ACTIVOS",
        "AUTO DAR SHAWARMA A TODOS",
        "DAR SHAWARMA A TODOS"
    },   
    ["TELEPORT"] = {
        "TP A END (DIE)",
        "TP DENTRO DE LA TIENDA",
        "TP ARRIBA DE LA TIENDA",
        "TP A JUGADOR Y NPC (gui)"
    },
    ["PROXIMITY PROMPT"] = {
        "INSTANT PROMPT",
        "Proximity prompt Noclip",
        "set the prompt range to 20",
        "activar prompt (Click)",
        "TODOS LOS PROMPT ACTIVOS"
    },
    ["ANTIS"] = {
        "ANTI SCREAM",
        "ANTI INSPECTOR (BUG)",
        "ANTI FLOOR INSPECTOR"
    },
    ["AUTO FARM"] = {
        "AUTO FARM INCOME + DAYS"
    },
    ["UPDATES"] = {
        "ESP Cupid",
        "AUTO RECOGER HEART"
    },
    ["LOBBY"] = {
        "Touch Fling",
        "Fuerza de el Fling",
        "Anti Fling",
        "Meterte a una partida"
    },
    ["Fps"] = {
        "Fps Boost"
    },
    ["YOUTUBE"] = {
        "YOUTUBE:SBS HUB",
        "SUSCRIBETE:)"
    }
}

-- ======================
-- CREAR MENU LATERAL
-- ======================
for i,menu in ipairs(menuOrder) do
    createButton(leftFrame, menu, 10+(i-1)*35, function()
        clearFrame(rightFrame)

        -- aplicar scroll SOLO a este submenu
        if scrollConfig[menu] then
            rightFrame.ScrollBarThickness = 6
            rightFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
        else
            rightFrame.ScrollBarThickness = 0
            rightFrame.AutomaticCanvasSize = Enum.AutomaticSize.None
            rightFrame.CanvasSize = UDim2.new(0,0,0,0)
        end

        local titleLabel = Instance.new("TextLabel", rightFrame)
        titleLabel.Size = UDim2.new(1,0,0,30)
        titleLabel.BackgroundTransparency = 1
        titleLabel.Text = menu
        titleLabel.TextColor3 = Color3.fromRGB(255,255,255)
        titleLabel.Font = Enum.Font.GothamBold
        titleLabel.TextSize = 18

        local oy = 40
        for _,opt in ipairs(menuData[menu]) do
            createButton(rightFrame,opt,oy,function()
                -- BOTONES CON SU FUNCION
                 if opt == "TP DENTRO DE LA TIENDA" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text278/refs/heads/main/Text278.lua"))()
                    elseif opt == "TP A END (DIE)" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text276/refs/heads/main/Text276.lua"))()
                    elseif opt == "ANTI FLOOR INSPECTOR" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text287/refs/heads/main/Text287.lua"))()
                    elseif opt == "ANTI INSPECTOR (BUG)" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text295/refs/heads/main/Text295.lua"))()
                    elseif opt == "ANTI SCREAM" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text296/refs/heads/main/Text296.lua"))()
                    elseif opt == "TP ARRIBA DE LA TIENDA" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text277/refs/heads/main/Text277.lua"))()
                    elseif opt == "AUTO FARM INCOME + DAYS" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text293/refs/heads/main/Text293.lua"))()
                    elseif opt == "METER AEL INSPECTOR" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text275/refs/heads/main/Text275.lua"))()
                    elseif opt == "REVIVIR" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text275/refs/heads/main/Text275.lua"))()
                elseif opt == "SERVER BROWSER" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text297/refs/heads/main/Text297.lua"))()
                elseif opt == "TP A JUGADOR Y NPC (gui)" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text300/refs/heads/main/Text300.lua"))()
                elseif opt == "AUTO RECOGER HEART" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text299/refs/heads/main/Text299.lua"))()
                elseif opt == "AUTO DAR SHAWARMA A TODOS" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text273/refs/heads/main/Text273.lua"))()
                    elseif opt == "DAR SHAWARMA A TODOS" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text274/refs/heads/main/Text274.lua"))()
                elseif opt == "INSTANT PROMPT" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text265/refs/heads/main/Text265.lua"))()
                elseif opt == "Proximity prompt Noclip" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text269/refs/heads/main/Text269.lua"))()
                elseif opt == "set the prompt range to 20" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text270/refs/heads/main/Text270.lua"))()
                elseif opt == "TODOS LOS PROMPT ACTIVOS" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text272/refs/heads/main/Text272.lua"))()
                elseif opt == "INVISIBLE" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text25/refs/heads/main/Text25.lua",true))()
                elseif opt == "DESYNC" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text24/refs/heads/main/Text23.lua",true))()
                elseif opt == "FULL BRIGHT" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text279/refs/heads/main/Text279.lua"))()
                elseif opt == "Anti Fling" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text280/refs/heads/main/Text280.lua"))()
                elseif opt == "Touch Fling" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text281/refs/heads/main/Text281.lua"))()
                elseif opt == "Fuerza de el Fling" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text282/refs/heads/main/Text282.lua"))()
                elseif opt == "Fps Boost" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Fps-Boost-/refs/heads/main/FPS_BOOST_UNIVERSAL.lua"))()
                elseif opt == "Meterte a una partida" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text283/refs/heads/main/Text283.lua"))()
                elseif opt == "MAKE SHAWARMA" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text284/refs/heads/main/Text284.lua"))()
                elseif opt == "AUTO MAKE SHAWARMA" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text285/refs/heads/main/Text285.lua"))()
                elseif opt == "SEMI-GODMODE" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text298/refs/heads/main/Text298.lua"))()
                elseif opt == "ESP Cupid" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text266/refs/heads/main/Text266.lua"))()
                elseif opt == "DETECTOR" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text301/refs/heads/main/Text301.lua"))()
                elseif opt == "AUTO SKILL" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text246/refs/heads/main/Text246.lua"))()
                elseif opt == "AUTO ULT" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/G/refs/heads/main/G.lua"))()
                elseif opt == "AUTO FARM" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Seguir-a-jugadores-/refs/heads/main/.lua"))()
                elseif opt == "ESP PLAYERS" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text255/refs/heads/main/Text255.lua"))()
                elseif opt == "ESP ANOMALY" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text256/refs/heads/main/Text256.lua"))()
                    elseif opt == "ESP SCREAM" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text258/refs/heads/main/Text258.lua"))()
                    elseif opt == "ESP CLOWN" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text259/refs/heads/main/Text259.lua"))()
                    elseif opt == "ESP TALL_MAN" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text268/refs/heads/main/Text268.lua"))()
                    elseif opt == "ESP MIKE" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text260/refs/heads/main/Text260.lua"))()
                    elseif opt == "ESP DEER" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text261/refs/heads/main/Text261.lua"))()
                    elseif opt == "ESP LITE_YAMI" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text262/refs/heads/main/Text262.lua"))()
                    elseif opt == "ESP CAT" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text267/refs/heads/main/Text267.lua"))()
                    elseif opt == "ESP INTERNT" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text263/refs/heads/main/Text263.lua"))()
                    elseif opt == "ESP OLDMNA" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text264/refs/heads/main/Text264.lua"))()
                    elseif opt == "activar prompt (Click)" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text271/refs/heads/main/Text271.lua"))()
                elseif opt == "LOCALPLAYER" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text8/refs/heads/main/Text8.lua"))()
                elseif opt == "ESP NO ANOMALY" then
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text257/refs/heads/main/Text257.lua"))()
                end
            end)
            oy += 40
        end
    end)
end

-- ======================
-- ICONO SBS PARA ABRIR/CERRAR (MOVIBLE)
-- ======================
local toggle = Instance.new("TextButton", screenGui)
toggle.Size = UDim2.new(0,60,0,60)
toggle.Position = UDim2.new(1,-80,0,20)
toggle.BackgroundColor3 = Color3.fromRGB(20,20,20)
toggle.Text = "SBS"
toggle.TextColor3 = Color3.fromRGB(255,255,255)
toggle.Font = Enum.Font.GothamBold
toggle.TextSize = 24
toggle.BorderSizePixel = 0

local corner = Instance.new("UICorner", toggle)
corner.CornerRadius = UDim.new(0.3,0)

do
    local dragging, dragStart, startPos, dragInput
    local function update(input)
        local delta = input.Position - dragStart
        toggle.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end

    toggle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = toggle.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)

    toggle.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then update(input) end
    end)
end

local open = true
toggle.MouseButton1Click:Connect(function()
    open = not open
    mainFrame.Visible = open
end)
