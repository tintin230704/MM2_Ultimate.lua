```lua
--[[
███╗   ███╗███╗   ███╗██████╗ 
████╗ ████║████╗ ████║██╔══██╗
██╔████╔██║██╔████╔██║██████╔╝
██║╚██╔╝██║██║╚██╔╝██║██╔══██╗
██║ ╚═╝ ██║██║ ╚═╝ ██║██████╔╝
╚═╝     ╚═╝╚═╝     ╚═╝╚═════╝ 
MM2 ULTIMATE - Key: ValtintinTogo23
]]

-- CONFIGURATION
local Key = "ValtintinTogo23"
local Player = game.Players.LocalPlayer
local Mouse = Player:GetMouse()
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

-- VARIABLES
local Fly = false
local Noclip = false
local AutoKill = false
local AimbotSheriff = false
local AutoFarmCoins = false
local ESP = false
local SpeedHack = false
local InfiniteJump = false
local Walkspeed = 16
local Jumppower = 50

-- KEY SYSTEM
local KeyGui = Instance.new("ScreenGui")
local KeyFrame = Instance.new("Frame")
local KeyTitle = Instance.new("TextLabel")
local KeyInput = Instance.new("TextBox")
local KeyButton = Instance.new("TextButton")
local KeyStatus = Instance.new("TextLabel")

KeyGui.Name = "KeySystem"
KeyGui.Parent = game.CoreGui

KeyFrame.Size = UDim2.new(0, 350, 0, 200)
KeyFrame.Position = UDim2.new(0.5, -175, 0.5, -100)
KeyFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
KeyFrame.BorderSizePixel = 0
KeyFrame.Active = true
KeyFrame.Draggable = true
KeyFrame.Parent = KeyGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = KeyFrame

KeyTitle.Size = UDim2.new(1, 0, 0, 40)
KeyTitle.Position = UDim2.new(0, 0, 0, 10)
KeyTitle.BackgroundTransparency = 1
KeyTitle.Text = "🔑 MM2 ULTIMATE - ENTER KEY"
KeyTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyTitle.TextSize = 18
KeyTitle.Font = Enum.Font.GothamBold
KeyTitle.Parent = KeyFrame

KeyInput.Size = UDim2.new(0, 250, 0, 35)
KeyInput.Position = UDim2.new(0.5, -125, 0.5, -17.5)
KeyInput.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
KeyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyInput.PlaceholderText = "Enter Key..."
KeyInput.TextSize = 14
KeyInput.Font = Enum.Font.Gotham
local InputCorner = Instance.new("UICorner")
InputCorner.CornerRadius = UDim.new(0, 5)
InputCorner.Parent = KeyInput
KeyInput.Parent = KeyFrame

KeyButton.Size = UDim2.new(0, 120, 0, 35)
KeyButton.Position = UDim2.new(0.5, -60, 0.7, 0)
KeyButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
KeyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyButton.Text = "✅ UNLOCK"
KeyButton.TextSize = 14
KeyButton.Font = Enum.Font.GothamBold
local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 5)
ButtonCorner.Parent = KeyButton
KeyButton.Parent = KeyFrame

KeyStatus.Size = UDim2.new(1, 0, 0, 30)
KeyStatus.Position = UDim2.new(0, 0, 0.85, 0)
KeyStatus.BackgroundTransparency = 1
KeyStatus.Text = ""
KeyStatus.TextColor3 = Color3.fromRGB(255, 0, 0)
KeyStatus.TextSize = 12
KeyStatus.Font = Enum.Font.Gotham
KeyStatus.Parent = KeyFrame

KeyButton.MouseButton1Click:Connect(function()
    if KeyInput.Text == Key then
        KeyStatus.Text = "✅ KEY ACCEPTED!"
        KeyStatus.TextColor3 = Color3.fromRGB(0, 255, 0)
        wait(0.5)
        KeyGui:Destroy()
        CreateGUI()
    else
        KeyStatus.Text = "❌ INVALID KEY!"
        KeyStatus.TextColor3 = Color3.fromRGB(255, 0, 0)
    end
end)

-- MAIN GUI
function CreateGUI()
    local GUI = Instance.new("ScreenGui")
    local MainFrame = Instance.new("Frame")
    local Title = Instance.new("TextLabel")
    local TabButtons = {}
    local Tabs = {}
    local currentTab = nil

    GUI.Name = "MM2Ultimate"
    GUI.Parent = game.CoreGui

    MainFrame.Size = UDim2.new(0, 600, 0, 450)
    MainFrame.Position = UDim2.new(0.5, -300, 0.5, -225)
    MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    MainFrame.BorderSizePixel = 0
    MainFrame.Active = true
    MainFrame.Draggable = true
    MainFrame.Parent = GUI

    local MainCorner = Instance.new("UICorner")
    MainCorner.CornerRadius = UDim.new(0, 10)
    MainCorner.Parent = MainFrame

    Title.Size = UDim2.new(1, 0, 0, 40)
    Title.BackgroundTransparency = 1
    Title.Text = "🎮 MM2 ULTIMATE - Key: ValtintinTogo23"
    Title.TextColor3 = Color3.fromRGB(0, 170, 255)
    Title.TextSize = 20
    Title.Font = Enum.Font.GothamBold
    Title.Parent = MainFrame

    -- TAB BUTTONS
    local TabNames = {"🏃 Movement", "⚔️ Combat", "👁️ ESP", "💰 Farm", "⚙️ Settings"}
    local TabColors = {
        Color3.fromRGB(0, 170, 255),
        Color3.fromRGB(255, 50, 50),
        Color3.fromRGB(50, 255, 50),
        Color3.fromRGB(255, 200, 0),
        Color3.fromRGB(150, 150, 150)
    }

    for i, name in ipairs(TabNames) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 110, 0, 35)
        btn.Position = UDim2.new(0, 10 + (i-1) * 115, 0, 45)
        btn.BackgroundColor3 = TabColors[i]
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.Text = name
        btn.TextSize = 12
        btn.Font = Enum.Font.GothamBold
        local btnCorner = Instance.new("UICorner")
        btnCorner.CornerRadius = UDim.new(0, 5)
        btnCorner.Parent = btn
        btn.Parent = MainFrame
        table.insert(TabButtons, btn)

        -- Create tab content
        local tab = Instance.new("Frame")
        tab.Size = UDim2.new(1, -20, 0, 340)
        tab.Position = UDim2.new(0, 10, 0, 90)
        tab.BackgroundTransparency = 1
        tab.Visible = false
        tab.Parent = MainFrame
        table.insert(Tabs, tab)

        btn.MouseButton1Click:Connect(function()
            for _, t in ipairs(Tabs) do
                t.Visible = false
            end
            tab.Visible = true
        end)
    end

    -- TAB 1: MOVEMENT
    local MovementTab = Tabs[1]
    MovementTab.Visible = true

    -- Fly Toggle
    local FlyToggle = CreateToggle(MovementTab, "🦅 Fly", UDim2.new(0, 10, 0, 10), function()
        Fly = not Fly
        if Fly then
            local bodyVel = Instance.new("BodyVelocity")
            bodyVel.MaxForce = Vector3.new(1, 1, 1) * 9e9
            bodyVel.Parent = Player.Character.HumanoidRootPart
            RunService.RenderStepped:Connect(function()
                if Fly then
                    local moveDir = Vector3.new()
                    if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + workspace.CurrentCamera.CFrame.LookVector end
                    if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - workspace.CurrentCamera.CFrame.LookVector end
                    if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - workspace.CurrentCamera.CFrame.RightVector end
                    if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + workspace.CurrentCamera.CFrame.RightVector end
                    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir = moveDir + Vector3.new(0, 1, 0) end
                    if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then moveDir = moveDir - Vector3.new(0, 1, 0) end
                    bodyVel.Velocity = moveDir * 50
                end
            end)
        else
            if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
                local bodyVel = Player.Character.HumanoidRootPart:FindFirstChildOfClass("BodyVelocity")
                if bodyVel then bodyVel:Destroy() end
            end
        end
    end)

    -- Noclip Toggle
    local NoclipToggle = CreateToggle(MovementTab, "👻 Noclip", UDim2.new(0, 10, 0, 50), function()
        Noclip = not Noclip
        if Noclip then
            RunService.Stepped:Connect(function()
                if Noclip and Player.Character then
                    for _, part in ipairs(Player.Character:GetDescendants()) do
                        if part:IsA("BasePart") then
                            part.CanCollide = false
                        end
                    end
                end
            end)
        end
    end)

    -- Speed Slider
    local SpeedLabel = Instance.new("TextLabel")
    SpeedLabel.Size = UDim2.new(0, 200, 0, 20)
    SpeedLabel.Position = UDim2.new(0, 10, 0, 90)
    SpeedLabel.BackgroundTransparency = 1
    SpeedLabel.Text = "🏃 Speed: 16"
    SpeedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    SpeedLabel.TextSize = 14
    SpeedLabel.Font = Enum.Font.Gotham
    SpeedLabel.Parent = MovementTab

    local SpeedSlider = Instance.new("TextBox")
    SpeedSlider.Size = UDim2.new(0, 100, 0, 25)
    SpeedSlider.Position = UDim2.new(0, 10, 0, 115)
    SpeedSlider.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    SpeedSlider.TextColor3 = Color3.fromRGB(255, 255, 255)
    SpeedSlider.Text = "16"
    SpeedSlider.TextSize = 14
    SpeedSlider.Font = Enum.Font.Gotham
    local SliderCorner = Instance.new("UICorner")
    SliderCorner.CornerRadius = UDim.new(0, 5)
    SliderCorner.Parent = SpeedSlider
    SpeedSlider.Parent = MovementTab

    SpeedSlider.FocusLost:Connect(function()
        local val = tonumber(SpeedSlider.Text) or 16
        Walkspeed = math.clamp(val, 1, 250)
        SpeedLabel.Text = "🏃 Speed: " .. Walkspeed
        if Player.Character and Player.Character:FindFirstChild("Humanoid") then
            Player.Character.Humanoid.WalkSpeed = Walkspeed
        end
    end)

    -- Jump Power Slider
    local JumpLabel = Instance.new("TextLabel")
    JumpLabel.Size = UDim2.new(0, 200, 0, 20)
    JumpLabel.Position = UDim2.new(0, 10, 0, 145)
    JumpLabel.BackgroundTransparency = 1
    JumpLabel.Text = "🦘 Jump Power: 50"
    JumpLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    JumpLabel.TextSize = 14
    JumpLabel.Font = Enum.Font.Gotham
    JumpLabel.Parent = MovementTab

    local JumpSlider = Instance.new("TextBox")
    JumpSlider.Size = UDim2.new(0, 100, 0, 25)
    JumpSlider.Position = UDim2.new(0, 10, 0, 170)
    JumpSlider.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    JumpSlider.TextColor3 = Color3.fromRGB(255, 255, 255)
    JumpSlider.Text = "50"
    JumpSlider.TextSize = 14
    JumpSlider.Font = Enum.Font.Gotham
    local JumpCorner = Instance.new("UICorner")
    JumpCorner.CornerRadius = UDim.new(0, 5)
    JumpCorner.Parent = JumpSlider
    JumpSlider.Parent = MovementTab

    JumpSlider.FocusLost:Connect(function()
        local val = tonumber(JumpSlider.Text) or 50
        Jumppower = math.clamp(val, 1, 500)
        JumpLabel.Text = "🦘 Jump Power: " .. Jumppower
        if Player.Character and Player.Character:FindFirstChild("Humanoid") then
            Player.Character.Humanoid.JumpPower = Jumppower
        end
    end)

    -- Infinite Jump
    local InfiniteJumpToggle = CreateToggle(MovementTab, "♾️ Infinite Jump", UDim2.new(0, 10, 0, 200), function()
        InfiniteJump = not InfiniteJump
        if InfiniteJump then
            UserInputService.JumpRequest:Connect(function()
                if InfiniteJump and Player.Character and Player.Character:FindFirstChild("Humanoid") then
                    Player.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                end
            end)
        end
    end)

    -- TAB 2: COMBAT
    local CombatTab = Tabs[2]

    -- Auto Kill
    local AutoKillToggle = CreateToggle(CombatTab, "🔪 Auto Kill", UDim2.new(0, 10, 0, 10), function()
        AutoKill = not AutoKill
        if AutoKill then
            spawn(function()
                while AutoKill do
                    wait(0.1)
                    if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
                        for _, player in ipairs(game.Players:GetPlayers()) do
                            if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                                local tool = Player.Character:FindFirstChildOfClass("Tool")
                                if tool and tool:FindFirstChild("Handle") then
                                    local distance = (Player.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
                                    if distance < 20 then
                                        firetouchinterest(tool.Handle, player.Character.HumanoidRootPart, 0)
                                        firetouchinterest(tool.Handle, player.Character.HumanoidRootPart, 1)
                                    end
                                end
                            end
                        end
                    end
                end
            end)
        end
    end)

    -- Aimbot Sheriff
    local AimbotSheriffToggle = CreateToggle(CombatTab, "🎯 Aimbot Sheriff", UDim2.new(0, 10, 0, 50), function()
        AimbotSheriff = not AimbotSheriff
        if AimbotSheriff then
            spawn(function()
                while AimbotSheriff do
                    wait()
                    if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
                        local tool = Player.Character:FindFirstChildOfClass("Tool")
                        if tool then
                            local target = nil
                            local closestDist = math.huge
                            for _, player in ipairs(game.Players:GetPlayers()) do
                                if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                                    local dist = (Player.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
                                    if dist < closestDist then
                                        closestDist = dist
                                        target = player
                                    end
                                end
                            end
                            if target then
                                local hrp = target.Character.HumanoidRootPart
                                local cframe = CFrame.new(Player.Character.HumanoidRootPart.Position, hrp.Position)
                                Player.Character.HumanoidRootPart.CFrame = cframe
                            end
                        end
                    end
                end
            end)
        end
    end)

    -- TP to Murder
    local TPMurderBtn = Instance.new("TextButton")
    TPMurderBtn.Size = UDim2.new(0, 150, 0, 30)
    TPMurderBtn.Position = UDim2.new(0, 10, 0, 90)
    TPMurderBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    TPMurderBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    TPMurderBtn.Text = "🔪 TP to Murder"
    TPMurderBtn.TextSize = 12
    TPMurderBtn.Font = Enum.Font.GothamBold
    local TPCorner = Instance.new("UICorner")
    TPCorner.CornerRadius = UDim.new(0, 5)
    TPCorner.Parent = TPMurderBtn
    TPMurderBtn.Parent = CombatTab

    TPMurderBtn.MouseButton1Click:Connect(function()
        for _, player in ipairs(game.Players:GetPlayers()) do
            if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                local tool = player.Character:FindFirstChildOfClass("Tool")
                if tool and tool.Name:lower():find("knife") then
                    Player.Character.HumanoidRootPart.CFrame = player.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
                    break
                end
            end
        end
    end)

    -- TP to Sheriff
    local TPSheriffBtn = Instance.new("TextButton")
    TPSheriffBtn.Size = UDim2.new(0, 150, 0, 30)
    TPSheriffBtn.Position = UDim2.new(0, 10, 0, 130)
    TPSheriffBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
    TPSheriffBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    TPSheriffBtn.Text = "⭐ TP to Sheriff"
    TPSheriffBtn.TextSize = 12
    TPSheriffBtn.Font = Enum.Font.GothamBold
    local TPSheriffCorner = Instance.new("UICorner")
    TPSheriffCorner.CornerRadius = UDim.new(0, 5)
    TPSheriffCorner.Parent = TPSheriffBtn
    TPSheriffBtn.Parent = CombatTab

    TPSheriffBtn.MouseButton1Click:Connect(function()
        for _, player in ipairs(game.Players:GetPlayers()) do
            if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                local tool = player.Character:FindFirstChildOfClass("Tool")
                if tool and tool.Name:lower():find("gun") then
                    Player.Character.HumanoidRootPart.CFrame = player.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
                    break
                end
            end
        end
    end)

    -- TAB 3: ESP
    local ESPTab = Tabs[3]

    local ESPToggle = CreateToggle(ESPTab, "👁️ ESP Players", UDim2.new(0, 10, 0, 10), function()
        ESP = not ESP
        if ESP then
            for _, player in ipairs(game.Players:GetPlayers()) do
                if player ~= Player then
                    CreateESP(player)
                end
            end
            game.Players.PlayerAdded:Connect(function(player)
                player.CharacterAdded:Connect(function()
                    CreateESP(player)
                end)
            end)
        else
            for _, v in ipairs(workspace:GetDescendants()) do
                if v:IsA("BillboardGui") and v.Name == "ESP" then
                    v:Destroy()
                end
            end
        end
    end)

    -- ESP Color Picker
    local ESPColorLabel = Instance.new("TextLabel")
    ESPColorLabel.Size = UDim2.new(0, 200, 0, 20)
    ESPColorLabel.Position = UDim2.new(0, 10, 0, 50)
    ESPColorLabel.BackgroundTransparency = 1
    ESPColorLabel.Text = "🎨 ESP Color:"
    ESPColorLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    ESPColorLabel.TextSize = 14
    ESPColorLabel.Font = Enum.Font.Gotham
    ESPColorLabel.Parent = ESPTab

    local Colors = {"Red", "Green", "Blue", "Yellow", "Purple", "White"}
    local ColorValues = {
        Color3.fromRGB(255, 0, 0),
        Color3.fromRGB(0, 255, 0),
        Color3.fromRGB(0, 0, 255),
        Color3.fromRGB(255, 255, 0),
        Color3.fromRGB(255, 0, 255),
        Color3.fromRGB(255, 255, 255)
    }
    local SelectedColor = Color3.fromRGB(255, 0, 0)

    for i, colorName in ipairs(Colors) do
        local ColorBtn = Instance.new("TextButton")
        ColorBtn.Size = UDim2.new(0, 80, 0, 25)
        ColorBtn.Position = UDim2.new(0, 10 + (i-1) * 85, 0, 75)
        ColorBtn.BackgroundColor3 = ColorValues[i]
        ColorBtn.Text = colorName
        ColorBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        ColorBtn.TextSize = 10
        ColorBtn.Font = Enum.Font.Gotham
        local ColorCorner = Instance.new("UICorner")
        ColorCorner.CornerRadius = UDim.new(0, 5)
        ColorCorner.Parent = ColorBtn
        ColorBtn.Parent = ESPTab

        ColorBtn.MouseButton1Click:Connect(function()
            SelectedColor = ColorValues[i]
        end)
    end

    -- TAB 4: FARM
    local FarmTab = Tabs[4]

    local AutoFarmCoinsToggle = CreateToggle(FarmTab, "💰 Auto Farm Coins", UDim2.new(0, 10, 0, 10), function()
        AutoFarmCoins = not AutoFarmCoins
        if AutoFarmCoins then
            spawn(function()
                while AutoFarmCoins do
                    wait(0.5)
                    for _, v in ipairs(workspace:GetDescendants()) do
                        if v:IsA("Part") and v.Name:lower():find("coin") then
                            if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
                                Player.Character.HumanoidRootPart.CFrame = v.CFrame
                                wait(0.1)
                            end
                        end
                    end
                end
            end)
        end
    end)

    -- Auto Collect Gifts
    local AutoCollectGifts = CreateToggle(FarmTab, "🎁 Auto Collect Gifts", UDim2.new(0, 10, 0, 50), function()
        local collecting = false
        collecting = not collecting
        if collecting then
            spawn(function()
                while collecting do
                    wait(0.5)
                    for _, v in ipairs(workspace:GetDescendants()) do
                        if v:IsA("Part") and v.Name:lower():find("gift") then
                            if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
                                Player.Character.HumanoidRootPart.CFrame = v.CFrame
                                wait(0.1)
                            end
                        end
                    end
                end
            end)
        end
    end)

    -- TAB 5: SETTINGS
    local SettingsTab = Tabs[5]

    -- Anti AFK
    local AntiAFKToggle = CreateToggle(SettingsTab, "💤 Anti AFK", UDim2.new(0, 10, 0, 10), function()
        local VirtualUser = game:GetService("VirtualUser")
        game:GetService("Players").LocalPlayer.Idled:Connect(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
    end)

    -- FPS Boost
    local FPSBoostBtn = Instance.new("TextButton")
    FPSBoostBtn.Size = UDim2.new(0, 150, 0, 30)
    FPSBoostBtn.Position = UDim2.new(0, 10, 0, 50)
    FPSBoostBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
    FPSBoostBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    FPSBoostBtn.Text = "⚡ FPS Boost"
    FPSBoostBtn.TextSize = 12
    FPSBoostBtn.Font = Enum.Font.GothamBold
    local FPSBoostCorner = Instance.new("UICorner")
    FPSBoostCorner.CornerRadius = UDim.new(0, 5)
    FPSBoostCorner.Parent = FPSBoostBtn
    FPSBoostBtn.Parent = SettingsTab

    FPSBoostBtn.MouseButton1Click:Connect(function()
        settings().Rendering.QualityLevel = 1
        game:GetService("Lighting").GlobalShadows = false
        game:GetService("Lighting").FogEnd = 0
        for _, v in ipairs(workspace:GetDescendants()) do
            if v:IsA("Part") or v:IsA("MeshPart") then
                v.Material = Enum.Material.Plastic
            end
        end
    end)

    -- Rejoin Server
    local RejoinBtn = Instance.new("TextButton")
    RejoinBtn.Size = UDim2.new(0, 150, 0, 30)
    RejoinBtn.Position = UDim2.new(0, 10, 0, 90)
    RejoinBtn.BackgroundColor3 = Color3.fromRGB(255, 150, 0)
    RejoinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    RejoinBtn.Text = "🔄 Rejoin Server"
    RejoinBtn.TextSize = 12
    RejoinBtn.Font = Enum.Font.GothamBold
    local RejoinCorner = Instance.new("UICorner")
    RejoinCorner.CornerRadius = UDim.new(0, 5)
    RejoinCorner.Parent = RejoinBtn
    RejoinBtn.Parent = SettingsTab

    RejoinBtn.MouseButton1Click:Connect(function()
        local ts = game:GetService("TeleportService")
        local placeId = game.PlaceId
        ts:Teleport(placeId, Player)
    end)

    -- Server Hop
    local ServerHopBtn = Instance.new("TextButton")
    ServerHopBtn.Size = UDim2.new(0, 150, 0, 30)
    ServerHopBtn.Position = UDim2.new(0, 10, 0, 130)
    ServerHopBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 200)
    ServerHopBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    ServerHopBtn.Text = "🌐 Server Hop"
    ServerHopBtn.TextSize = 12
    ServerHopBtn.Font = Enum.Font.GothamBold
    local ServerCorner = Instance.new("UICorner")
    ServerCorner.CornerRadius = UDim.new(0, 5)
    ServerCorner.Parent = ServerHopBtn
    ServerHopBtn.Parent = SettingsTab

    ServerHopBtn.MouseButton1Click:Connect(function()
        local HttpService = game:GetService("HttpService")
        local API = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?limit=100"
        local response = HttpService:JSONDecode(HttpService:GetAsync(API))
        for _, server in ipairs(response.data) do
            if server.playing < server.maxPlayers and server.id ~= game.JobId then
                game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, server.id, Player)
                break
            end
        end
    end)

    -- Close Button
    local CloseBtn = Instance.new("TextButton")
    CloseBtn.Size = UDim2.new(0, 30, 0, 30)
    CloseBtn.Position = UDim2.new(1, -35, 0, 5)
    CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    CloseBtn.Text = "✕"
    CloseBtn.TextSize = 16
    CloseBtn.Font = Enum.Font.GothamBold
    local CloseCorner = Instance.new("UICorner")
    CloseCorner.CornerRadius = UDim.new(0, 5)
    CloseCorner.Parent = CloseBtn
    CloseBtn.Parent = MainFrame

    CloseBtn.MouseButton1Click:Connect(function()
        GUI:Destroy()
    end)

    -- Minimize Button
    local MinBtn = Instance.new("TextButton")
    MinBtn.Size = UDim2.new(0, 30, 0, 30)
    MinBtn.Position = UDim2.new(1, -70, 0, 5)
    MinBtn.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
    MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    MinBtn.Text = "—"
    MinBtn.TextSize = 16
    MinBtn.Font = Enum.Font.GothamBold
    local MinCorner = Instance.new("UICorner")
    MinCorner.CornerRadius = UDim.new(0, 5)
    MinCorner.Parent = MinBtn
    MinBtn.Parent = MainFrame

    local minimized = false
    MinBtn.MouseButton1Click:Connect(function()
        minimized = not minimized
        if minimized then
            MainFrame:TweenSize(UDim2.new(0, 600, 0, 40), "Out", "Quad", 0.3)
            for _, tab in ipairs(Tabs) do
                tab.Visible = false
            end
            for _, btn in ipairs(TabButtons) do
                btn.Visible = false
            end
        else
            MainFrame:TweenSize(UDim2.new(0, 600, 0, 450), "Out", "Quad", 0.3)
            Tabs[1].Visible = true
            for _, btn in ipairs(TabButtons) do
                btn.Visible = true
            end
        end
    end)
end

-- HELPER FUNCTIONS
function CreateToggle(parent, text, position, callback)
    local ToggleBtn = Instance.new("TextButton")
    ToggleBtn.Size = UDim2.new(0, 180, 0, 30)
    ToggleBtn.Position = position
    ToggleBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    ToggleBtn.Text = text .. " ❌"
    ToggleBtn.TextSize = 12
    ToggleBtn.Font = Enum.Font.Gotham
    local ToggleCorner = Instance.new("UICorner")
    ToggleCorner.CornerRadius = UDim.new(0, 5)
    ToggleCorner.Parent = ToggleBtn
    ToggleBtn.Parent = parent

    local active = false
    ToggleBtn.MouseButton1Click:Connect(function()
        active = not active
        if active then
            ToggleBtn.Text = text .. " ✅"
            ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 50)
        else
            ToggleBtn.Text = text .. " ❌"
            ToggleBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
        end
        callback()
    end)

    return ToggleBtn
end

function CreateESP(player)
    if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        local esp = Instance.new("BillboardGui")
        esp.Name = "ESP"
        esp.Size = UDim2.new(0, 200, 0, 50)
        esp.AlwaysOnTop = true
        esp.Adornee = player.Character:FindFirstChild("Head") or player.Character:FindFirstChild("HumanoidRootPart")
        esp.Parent = player.Character

        local nameLabel = Instance.new("TextLabel")
        nameLabel.Size = UDim2.new(1, 0, 0.5, 0)
        nameLabel.BackgroundTransparency = 1
        nameLabel.Text = player.Name
        nameLabel.TextColor3 = SelectedColor or Color3.fromRGB(255, 0, 0)
        nameLabel.TextSize = 14
        nameLabel.Font = Enum.Font.GothamBold
        nameLabel.Parent = esp

        local distLabel = Instance.new("TextLabel")
        distLabel.Size = UDim2.new(1, 0, 0.5, 0)
        distLabel.Position = UDim2.new(0, 0, 0.5, 0)
        distLabel.BackgroundTransparency = 1
        distLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        distLabel.TextSize = 12
        distLabel.Font = Enum.Font.Gotham
        distLabel.Parent = esp

        spawn(function()
            while ESP and player.Character and player.Character:FindFirstChild("HumanoidRootPart") do
                wait(0.1)
                if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
                    local dist = (Player.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
                    distLabel.Text = math.floor(dist) .. " studs"
                end
            end
        end)
    end
end

-- LOADING SCREEN
local LoadingGui = Instance.new("ScreenGui")
local LoadingFrame = Instance.new("Frame")
local LoadingTitle = Instance.new("TextLabel")
local LoadingBar = Instance.new("Frame")
local LoadingFill = Instance.new("Frame")
local LoadingText = Instance.new("TextLabel")

LoadingGui.Name = "LoadingScreen"
LoadingGui.Parent = game.CoreGui

LoadingFrame.Size = UDim2.new(0, 400, 0, 150)
LoadingFrame.Position = UDim2.new(0.5, -200, 0.5, -75)
LoadingFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
LoadingFrame.BorderSizePixel = 0
local LoadingCorner = Instance.new("UICorner")
LoadingCorner.CornerRadius = UDim.new(0, 10)
LoadingCorner.Parent = LoadingFrame
LoadingFrame.Parent = LoadingGui

LoadingTitle.Size = UDim2.new(1, 0, 0, 40)
LoadingTitle.Position = UDim2.new(0, 0, 0, 10)
LoadingTitle.BackgroundTransparency = 1
LoadingTitle.Text = "🎮 MM2 ULTIMATE - Loading..."
LoadingTitle.TextColor3 = Color3.fromRGB(0, 170, 255)
LoadingTitle.TextSize = 18
LoadingTitle.Font = Enum.Font.GothamBold
LoadingTitle.Parent = LoadingFrame

LoadingBar.Size = UDim2.new(0, 300, 0, 20)
LoadingBar.Position = UDim2.new(0.5, -150, 0.5, -10)
LoadingBar.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
LoadingBar.BorderSizePixel = 0
local BarCorner = Instance.new("UICorner")
BarCorner.CornerRadius = UDim.new(0, 10)
BarCorner.Parent = LoadingBar
LoadingBar.Parent = LoadingFrame

LoadingFill.Size = UDim2.new(0, 0, 1, 0)
LoadingFill.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
LoadingFill.BorderSizePixel = 0
local FillCorner = Instance.new("UICorner")
FillCorner.CornerRadius = UDim.new(0, 10)
FillCorner.Parent = LoadingFill
LoadingFill.Parent = LoadingBar

LoadingText.Size = UDim2.new(1, 0, 0, 30)
LoadingText.Position = UDim2.new(0, 0, 0.7, 0)
LoadingText.BackgroundTransparency = 1
LoadingText.Text = "Initializing..."
LoadingText.TextColor3 = Color3.fromRGB(200, 200, 200)
LoadingText.TextSize = 12
LoadingText.Font = Enum.Font.Gotham
LoadingText.Parent = LoadingFrame

-- ANIMATE LOADING BAR
spawn(function()
    for i = 0, 100, 5 do
        LoadingFill:TweenSize(UDim2.new(0, i * 3, 1, 0), "Out", "Quad", 0.1)
        if i < 30 then
            LoadingText.Text = "🔑 Loading Key System..."
        elseif i < 60 then
            LoadingText.Text = "⚙️ Loading Features..."
        elseif i < 90 then
            LoadingText.Text = "🎨 Loading Interface..."
        else
            LoadingText.Text = "✅ Ready!"
        end
        wait(0.1)
    end
    wait(0.3)
    LoadingGui:Destroy()
end)

print("✅ MM2 ULTIMATE loaded successfully!")
print("🔑 Key: ValtintinTogo23")
```

---

## 📋 ÉTAPE : Upload sur GitHub

1. Va sur **github.com** → **New repository** ou utilise un existant
2. Crée un fichier → `MM2_Ultimate.lua`
3. Colle le code ci-dessus
4. Commit le fichier
5. Copie le **lien raw** (clique sur "Raw" et copie l'URL)

---

## 📋 Utilisation dans Delta Executor

```lua
loadstring(game:HttpGet("TON_LIEN_GITHUB_RAW_ICI"))()
```

Remplace `TON_LIEN_GITHUB_RAW_ICI` par ton lien GitHub raw.

---

## 🎮 Fonctionnalités incluses :

| Catégorie | Fonctionnalités |
|-----------|----------------|
| 🔑 **Key System** | Clé : `ValtintinTogo23` |
| 🏃 **Movement** | Fly, Noclip, Speed (1-250), Jump Power (1-500), Infinite Jump |
| ⚔️ **Combat** | Auto Kill, Aimbot Sheriff, TP Murder, TP Sheriff |
| 👁️ **ESP** | ESP Players avec distance, 6 couleurs disponibles |
| 💰 **Farm** | Auto Farm Coins, Auto Collect Gifts |
| ⚙️ **Settings** | Anti AFK, FPS Boost, Rejoin Server, Server Hop |
| 🖥️ **Interface** | GUI complète avec 5 onglets, minimiser, fermer |
| 🎨 **Design** | Loading screen animé, interface moderne |

---

**Tu veux que je modifie quelque chose dans le script ?** (Ajouter/enlever des features, changer les couleurs, etc.)
