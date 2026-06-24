-- TP to Player GUI
local Players = game:GetService("Players")
local LP = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TPGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LP.PlayerGui

-- Frame principale
local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 200, 0, 280)
Frame.Position = UDim2.new(0.5, -100, 0.5, -140)
Frame.BackgroundColor3 = Color3.fromRGB(17, 17, 17)
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui
Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 8)

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 36)
Header.BackgroundTransparency = 1
Header.Parent = Frame

local Title = Instance.new("TextLabel")
Title.Text = "TP to Player"
Title.Size = UDim2.new(1, -70, 1, 0)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.TextColor3 = Color3.fromRGB(107, 184, 232)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.GothamMedium
Title.TextSize = 13
Title.Parent = Header

-- Bouton rétrécir
local minimized = false
local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 24, 0, 18)
MinBtn.Position = UDim2.new(1, -56, 0.5, -9)
MinBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MinBtn.Text = "—"
MinBtn.TextColor3 = Color3.fromRGB(120, 120, 120)
MinBtn.Font = Enum.Font.Gotham
MinBtn.TextSize = 11
MinBtn.BorderSizePixel = 0
MinBtn.Parent = Header
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 4)

-- Bouton fermer
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 24, 0, 18)
CloseBtn.Position = UDim2.new(1, -28, 0.5, -9)
CloseBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(120, 120, 120)
CloseBtn.Font = Enum.Font.Gotham
CloseBtn.TextSize = 11
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = Header
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 4)

-- Séparateur
local Sep = Instance.new("Frame")
Sep.Size = UDim2.new(1, 0, 0, 1)
Sep.Position = UDim2.new(0, 0, 0, 36)
Sep.BackgroundColor3 = Color3.fromRGB(34, 34, 34)
Sep.BorderSizePixel = 0
Sep.Parent = Frame

-- Contenu scrollable
local Content = Instance.new("ScrollingFrame")
Content.Size = UDim2.new(1, 0, 1, -37)
Content.Position = UDim2.new(0, 0, 0, 37)
Content.BackgroundTransparency = 1
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 0
Content.Parent = Frame

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, 4)
Layout.Parent = Content

local Padding = Instance.new("UIPadding")
Padding.PaddingTop = UDim.new(0, 8)
Padding.PaddingLeft = UDim.new(0, 8)
Padding.PaddingRight = UDim.new(0, 8)
Padding.Parent = Content

-- Message TP
local Msg = Instance.new("TextLabel")
Msg.Size = UDim2.new(1, -16, 0, 24)
Msg.Position = UDim2.new(0, 8, 1, -28)
Msg.BackgroundTransparency = 1
Msg.TextColor3 = Color3.fromRGB(107, 184, 232)
Msg.Font = Enum.Font.Gotham
Msg.TextSize = 11
Msg.Text = ""
Msg.Parent = Frame

-- Drag
local UserInputService = game:GetService("UserInputService")
local dragging, dragStart, startPos
Frame.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = i.Position
        startPos = Frame.Position
    end
end)
UserInputService.InputChanged:Connect(function(i)
    if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
        local d = i.Position - dragStart
        Frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)
UserInputService.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
end)

-- Boutons logique
MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    Content.Visible = not minimized
    Sep.Visible = not minimized
    Msg.Visible = not minimized
    Frame.Size = minimized and UDim2.new(0, 200, 0, 36) or UDim2.new(0, 200, 0, 280)
    MinBtn.Text = minimized and "+" or "—"
end)

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Liste joueurs
local function refresh()
    for _, c in ipairs(Content:GetChildren()) do
        if c:IsA("TextButton") then c:Destroy() end
    end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP then
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1, 0, 0, 32)
            btn.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
            btn.Text = p.Name
            btn.TextColor3 = Color3.fromRGB(192, 192, 192)
            btn.Font = Enum.Font.Gotham
            btn.TextSize = 12
            btn.BorderSizePixel = 0
            btn.Parent = Content
            Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

            btn.MouseButton1Click:Connect(function()
                local char = LP.Character
                local target = p.Character
                if char and target then
                    local hrp = char:FindFirstChild("HumanoidRootPart")
                    local thrp = target:FindFirstChild("HumanoidRootPart")
                    if hrp and thrp then
                        hrp.CFrame = thrp.CFrame + Vector3.new(2, 0, 0)
                        Msg.Text = "téléporté vers " .. p.Name
                        task.delay(2, function() Msg.Text = "" end)
                    end
                end
            end)
        end
    end
    Content.CanvasSize = UDim2.new(0, 0, 0, (#Content:GetChildren() - 2) * 36 + 16)
end

refresh()
Players.PlayerAdded:Connect(refresh)
Players.PlayerRemoving:Connect(refresh)
