StoryLabel.TextSize = 13
StoryLabel.TextWrapped = true
StoryLabel.TextXAlignment = Enum.TextXAlignment.Left
StoryLabel.TextYAlignment = Enum.TextYAlignment.Top
StoryLabel.Text = "История создания Rocket Hub:\n\nМы начинали с простого вопроса: 'Как сделать менюшку?'. Прошли через блокировки GitHub, ошибки 70,70 и нерабочий Noclip.\n\nНо мы справились и создали этот хаб. Спасибо тебе! 💜"

-- ==========================================
-- ОКНО УДАЛЕНИЯ
-- ==========================================
local ConfirmFrame = Instance.new("Frame", ScreenGui)
ConfirmFrame.Size = UDim2.new(0, 250, 0, 120)
ConfirmFrame.Position = UDim2.new(0.5, -125, 0.5, -60)
ConfirmFrame.BackgroundColor3 = Color3.fromRGB(20, 10, 30)
ConfirmFrame.Visible = false
ConfirmFrame.ZIndex = 50
Instance.new("UICorner", ConfirmFrame).CornerRadius = UDim.new(0, 10)

local ConfirmText = Instance.new("TextLabel", ConfirmFrame)
ConfirmText.Size = UDim2.new(1, 0, 0.5, 0)
ConfirmText.BackgroundTransparency = 1
ConfirmText.Text = "Вы уверены?"
ConfirmText.TextColor3 = Color3.fromRGB(255, 255, 255)
ConfirmText.Font = Enum.Font.Antique
ConfirmText.TextSize = 22
ConfirmText.ZIndex = 51

local YesBtn = Instance.new("TextButton", ConfirmFrame)
YesBtn.Size = UDim2.new(0.4, 0, 0, 35)
YesBtn.Position = UDim2.new(0.05, 0, 0.6, 0)
YesBtn.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
YesBtn.Text = "ДА"
YesBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
YesBtn.Font = Enum.Font.GothamBold
YesBtn.TextSize = 16
YesBtn.ZIndex = 52
Instance.new("UICorner", YesBtn).CornerRadius = UDim.new(0, 5)

local NoBtn = Instance.new("TextButton", ConfirmFrame)
NoBtn.Size = UDim2.new(0.4, 0, 0, 35)
NoBtn.Position = UDim2.new(0.55, 0, 0.6, 0)
NoBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
NoBtn.Text = "НЕТ"
NoBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
NoBtn.Font = Enum.Font.GothamBold
NoBtn.TextSize = 16
NoBtn.ZIndex = 52
Instance.new("UICorner", NoBtn).CornerRadius = UDim.new(0, 5)

-- ==========================================
-- КНОПКА УДАЛЕНИЯ (Страница 5)
-- ==========================================
local DeleteBtn = Instance.new("TextButton", Pages[5])
DeleteBtn.Size = UDim2.new(0.9, 0, 0, 40)
DeleteBtn.Position = UDim2.new(0.05, 0, 0, 10)
DeleteBtn.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
DeleteBtn.Text = "УДАЛИТЬ МЕНЮ"
DeleteBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
DeleteBtn.Font = Enum.Font.Antique
Instance.new("UICorner", DeleteBtn).CornerRadius = UDim.new(0, 5)

-- ==========================================
-- ВКЛАДКА "НАГРАДА" (Страница 6)
-- ==========================================
local RewardBg = Instance.new("Frame", Pages[6])
RewardBg.Size = UDim2.new(1, 0, 1, 0)
RewardBg.BackgroundColor3 = Color3.fromRGB(40, 20, 10)
RewardBg.BorderSizePixel = 0
Instance.new("UICorner", RewardBg).CornerRadius = UDim.new(0, 10)

local Glow = Instance.new("TextLabel", RewardBg)
Glow.Size = UDim2.new(1, 0, 1, 0)
Glow.BackgroundTransparency = 1
Glow.Text = "✨"
Glow.TextColor3 = Color3.fromRGB(255, 215, 0)
Glow.TextSize = 300
Glow.TextTransparency = 0.5
Glow.ZIndex = 1

local GoldCat = Instance.new("TextLabel", RewardBg)
GoldCat.Size = UDim2.new(1, 0, 0.6, 0)
GoldCat.Position = UDim2.new(0, 0, 0.05, 0)
GoldCat.BackgroundTransparency = 1
GoldCat.Text = "🐱"
GoldCat.TextColor3 = Color3.fromRGB(255, 215, 0)
GoldCat.TextSize = 120
GoldCat.ZIndex = 2
GoldCat.Font = Enum.Font.Antique

local Pedestal = Instance.new("Frame", RewardBg)
Pedestal.Size = UDim2.new(0.6, 0, 0.15, 0)
Pedestal.Position = UDim2.new(0.2, 0, 0.6, 0)
Pedestal.BackgroundColor3 = Color3.fromRGB(180, 140, 50)
Pedestal.BorderSizePixel = 0
Pedestal.ZIndex = 2
Instance.new("UICorner", Pedestal).CornerRadius = UDim.new(0, 5)

local PedestalText = Instance.new("TextLabel", Pedestal)
PedestalText.Size = UDim2.new(1, 0, 1, 0)
PedestalText.BackgroundTransparency = 1
PedestalText.Text = "КОТОСТЬ"
PedestalText.TextColor3 = Color3.fromRGB(60, 30, 0)
PedestalText.Font = Enum.Font.Antique
PedestalText.TextSize = 20
PedestalText.ZIndex = 3

local RewardText = Instance.new("TextLabel", RewardBg)
RewardText.Size = UDim2.new(1, 0, 0.2, 0)
RewardText.Position = UDim2.new(0, 0, 0.8, 0)
RewardText.BackgroundTransparency = 1
RewardText.Text = "2-ой создатель"
RewardText.TextColor3 = Color3.fromRGB(255, 255, 255)
RewardText.Font = Enum.Font.Antique
RewardText.TextSize = 24
RewardText.ZIndex = 3

-- ==========================================
-- ОБРАБОТЧИКИ
-- ==========================================
JumpBtn.MouseButton1Click:Connect(function()
    jumpEnabled = not jumpEnabled
    JumpBtn.Text = jumpEnabled and "Выкл прыжок" or "Беск. прыжок"
    JumpBtn.BackgroundColor3 = jumpEnabled and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(45, 25, 60)
end)

EspBtn.MouseButton1Click:Connect(function()
    espEnabled = not espEnabled
    EspBtn.Text = espEnabled and "Выкл ESP" or "Вкл ESP"
    EspBtn.BackgroundColor3 = espEnabled and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(45, 25, 60)
    if not espEnabled then
        for _, v in pairs(game.Players:GetPlayers()) do
            if v.Character then
                if v.Character:FindFirstChild("Highlight") then v.Character.Highlight:Destroy() end
                if v.Character:FindFirstChild("Head") and v.Character.Head:FindFirstChild("NG") then v.Character.Head.NG:Destroy() end
            end
        end
    end
end)

NicksBtn.MouseButton1Click:Connect(function()
    espNicks = not espNicks
    NicksBtn.Text = espNicks and "Показывать ники: ВКЛ" or "Показывать ники: ВЫКЛ"
    NicksBtn.BackgroundColor3 = espNicks and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(45, 25, 60)
end)

SpeedBtn.MouseButton1Click:Connect(function()
    speedEnabled = not speedEnabled
    SpeedBtn.Text = speedEnabled and "Выкл Speed" or "Вкл Speed"
    SpeedBtn.BackgroundColor3 = speedEnabled and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(45, 25, 60)
end)

SpeedBox.Focused:Connect(function()
    SpeedBox.Text = tostring(currentSpeed)
end)
SpeedBox.FocusLost:Connect(function()
    local num = tonumber(SpeedBox.Text)
    currentSpeed = num and num > 0 and num or 50
    SpeedBox.Text = "Скорость: " .. currentSpeed
end)

DeleteBtn.MouseButton1Click:Connect(function() ConfirmFrame.Visible = true end)
NoBtn.MouseButton1Click:Connect(function() ConfirmFrame.Visible = false end)
YesBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

UserInputService.JumpRequest:Connect(function()
    if jumpEnabled then
        local h = player.Character and player.Character:FindFirstChild("Humanoid")
        if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

RunService.Stepped:Connect(function()
    if player.Character and speedEnabled then
        local h = player.Character:FindFirstChild("Humanoid")
        if h then h.WalkSpeed = currentSpeed end
    end
end)

task.spawn(function()
    while task.wait(2) do
        if espEnabled then
            for _, v in pairs(game.Players:GetPlayers()) do
                if v ~= player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
                    if not v.Character:FindFirstChild("Highlight") then
                        local hl = Instance.new("Highlight", v.Character)
                        hl.FillColor = Color3.fromRGB(255, 0, 0)
                        hl.FillTransparency = 0.5
                        hl.OutlineColor = Color3.fromRGB(255, 0, 0)
                        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    end
                    if espNicks and v.Character:FindFirstChild("Head") and not v.Character.Head:FindFirstChild("NG") then
                        local bg = Instance.new("BillboardGui", v.Character.Head)
                        bg.Name = "NG"
                        bg.Size = UDim2.new(0, 100, 0, 50)
                        bg.StudsOffset = Vector3.new(0, 2, 0)
                        bg.AlwaysOnTop = true
                        local tl = Instance.new("TextLabel", bg)
                        tl.Size = UDim2.new(1, 0, 1, 0)
                        tl.BackgroundTransparency = 1
                        tl.Text = v.Name
                        tl.TextColor3 = Color3.fromRGB(255, 0, 0)
                        tl.Font = Enum.Font.Antique
                    end
                end
            end
        end
    end
end)

-- ==========================================
-- ТЕЛЕПОРТ
-- ==========================================
local updateTeleportList
updateTeleportList = function()
    for _, v in pairs(Pages[3]:GetChildren()) do
        if v:IsA("TextButton") then v:Destroy() end
    end
    local y = 0
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= player then
            local btn = Instance.new("TextButton", Pages[3])
            btn.Size = UDim2.new(0.9, 0, 0, 35)
            btn.Position = UDim2.new(0.05, 0, 0, y)
            btn.BackgroundColor3 = Color3.fromRGB(45, 25, 60)
            btn.Text = "ТП к: " .. v.Name
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            btn.Font = Enum.Font.Antique
            Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
            btn.MouseButton1Click:Connect(function()
                if v.Character and v.Character:FindFirstChild("HumanoidRootPart") and player.Character then
                    player.Character.HumanoidRootPart.CFrame = v.Character.HumanoidRootPart.CFrame + Vector3.new(0, 2, 0)
                end
            end)
            y = y + 40
        end
    end
end

-- ==========================================
-- АНИМАЦИИ
-- ==========================================
local isOpen = false
local function OpenMenu()
    isOpen = true
    Main.Visible = true
    TweenService:Create(Main, TweenInfo.new(0.3, Enum.EasingStyle.Back), {Size = UDim2.new(0, 420, 0, 380)}):Play()
end

local function CloseMenu()
    isOpen = false
    local tw = TweenService:Create(Main, TweenInfo.new(0.2), {Size = UDim2.new(0, 0, 0, 0)})
    tw:Play()
    tw.Completed:Connect(function() Main.Visible = false end)
end

BtnR.MouseButton1Click:Connect(function()
    if isOpen then CloseMenu() else OpenMenu() end
end)
CloseBtn.MouseButton1Click:Connect(CloseMenu)

-- Запуск заставки
task.delay(2, function()
    TweenService:Create(Intro, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
    TweenService:Create(Cat, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
    TweenService:Create(Txt, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
    TweenService:Create(Sub, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
    task.wait(0.5)
    Intro:Destroy()
    OpenMenu()
end)
