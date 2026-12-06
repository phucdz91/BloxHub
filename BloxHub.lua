-- BloxHub - Blox Fruit Hack Ultimate Edition
-- Delta Executor Edition v2.0

-- Chờ game load
local success = false
local attempts = 0

while not success and attempts < 200 do
    pcall(function()
        if game and game.Players and game.Players.LocalPlayer then
            success = true
        end
    end)
    attempts = attempts + 1
    wait(0.1)
end

if not success then
    print("❌ Không thể kết nối đến game!")
    return
end

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

-- Tạo GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = player:WaitForChild("PlayerGui")
ScreenGui.Name = "BloxHubUltimateGUI"

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 300, 0, 600)
MainFrame.Position = UDim2.new(0, 10, 0, 10)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 30)
Title.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
Title.Text = "🔥 BloxHub Ultimate - Delta"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 16
Title.Parent = MainFrame

-- Hàm tạo nút
local function createButton(parent, text, yPos, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0.9, 0, 0, 28)
    button.Position = UDim2.new(0.05, 0, 0, yPos)
    button.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    button.Text = text
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.TextSize = 13
    button.Parent = parent
    button.MouseButton1Click:Connect(callback)
    return button
end

-- Hàm tạo TextBox
local function createTextBox(parent, placeholder, yPos)
    local box = Instance.new("TextBox")
    box.Size = UDim2.new(0.9, 0, 0, 25)
    box.Position = UDim2.new(0.05, 0, 0, yPos)
    box.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    box.Text = ""
    box.PlaceholderText = placeholder
    box.TextColor3 = Color3.fromRGB(255, 255, 255)
    box.TextSize = 13
    box.Parent = parent
    return box
end

-- Biến trạng thái
local autoFarmOn = false
local godModeOn = false
local infJumpOn = false
local invisibleOn = false
local noclipOn = false
local speedOn = false
local antiBanOn = false
local autoQuestOn = false
local autoRaceOn = false

-- ==== TELEPORT TÙY CHỈNH ====
createButton(MainFrame, "📍 Teleport Tùy Chỉnh", 40, function()
    local teleportGUI = Instance.new("ScreenGui")
    teleportGUI.Parent = player:WaitForChild("PlayerGui")
    
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 250, 0, 150)
    frame.Position = UDim2.new(0.5, -125, 0.5, -75)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    frame.Active = true
    frame.Draggable = true
    frame.Parent = teleportGUI
    
    local xBox = createTextBox(frame, "X coordinate", 10)
    local yBox = createTextBox(frame, "Y coordinate", 40)
    local zBox = createTextBox(frame, "Z coordinate", 70)
    
    createButton(frame, "✅ Teleport", 100, function()
        local x = tonumber(xBox.Text) or 0
        local y = tonumber(yBox.Text) or 20
        local z = tonumber(zBox.Text) or 0
        
        pcall(function()
            local char = player.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                char.HumanoidRootPart.CFrame = CFrame.new(x, y, z)
            end
        end)
        teleportGUI:Destroy()
    end)
end)

-- ==== CHỈNH LEVEL ====
createButton(MainFrame, "⬆️ Chỉnh Level", 78, function()
    local levelGUI = Instance.new("ScreenGui")
    levelGUI.Parent = player:WaitForChild("PlayerGui")
    
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 250, 0, 100)
    frame.Position = UDim2.new(0.5, -125, 0.5, -50)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    frame.Active = true
    frame.Draggable = true
    frame.Parent = levelGUI
    
    local levelBox = createTextBox(frame, "Nhập level muốn đạt (1-2550)", 10)
    
    createButton(frame, "✅ Set Level", 45, function()
        local targetLevel = tonumber(levelBox.Text) or 1
        targetLevel = math.clamp(targetLevel, 1, 2550)
        
        pcall(function()
            local data = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
            if data then
                -- Tìm remote để set level
                for _, remote in ipairs(data:GetChildren()) do
                    if string.find(remote.Name:lower(), "level") or string.find(remote.Name:lower(), "exp") then
                        remote:InvokeServer("AddLevel", targetLevel)
                        break
                    end
                end
            end
            
            -- Cách khác: tự tăng stats
            local stats = player:FindFirstChild("Data")
            if stats then
                local level = stats:FindFirstChild("Level")
                if level then
                    level.Value = targetLevel
                end
            end
        end)
        
        print("✅ Đã set level thành: " .. targetLevel)
        levelGUI:Destroy()
    end)
end)

-- ==== NHẬN TRÁI MUỐN ====
createButton(MainFrame, "🍎 Nhận Trái Muốn", 116, function()
    local fruitGUI = Instance.new("ScreenGui")
    fruitGUI.Parent = player:WaitForChild("PlayerGui")
    
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 300, 0, 100)
    frame.Position = UDim2.new(0.5, -150, 0.5, -50)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    frame.Active = true
    frame.Draggable = true
    frame.Parent = fruitGUI
    
    local fruitBox = createTextBox(frame, "Nhập tên trái (VD: Dragon, Buddha, Rumble...)", 10)
    
    createButton(frame, "✅ Nhận Trái", 45, function()
        local fruitName = fruitBox.Text
        
        pcall(function()
            local data = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
            if data then
                for _, remote in ipairs(data:GetChildren()) do
                    if string.find(remote.Name:lower(), "fruit") or string.find(remote.Name:lower(), "devil") then
                        remote:InvokeServer("GiveFruit", fruitName)
                        break
                    end
                end
            end
            
            -- Tìm trong ReplicatedStorage
            local fruits = game:GetService("ReplicatedStorage"):FindFirstChild("Fruits")
            if fruits then
                for _, fruit in ipairs(fruits:GetChildren()) do
                    if string.lower(fruit.Name) == string.lower(fruitName) then
                        local clone = fruit:Clone()
                        clone.Parent = player.Backpack
                        break
                    end
                end
            end
        end)
        
        print("✅ Đã nhận trái: " .. fruitName)
        fruitGUI:Destroy()
    end)
end)

-- ==== AUTO LÀM NHIỆM VỤ ====
local autoQuestBtn = createButton(MainFrame, "📋 Auto Quest: OFF", 154, function()
    autoQuestOn = not autoQuestOn
    autoQuestBtn.Text = autoQuestOn and "📋 Auto Quest: ON" or "📋 Auto Quest: OFF"
    
    if autoQuestOn then
        spawn(function()
            while autoQuestOn do
                pcall(function()
                    -- Tìm NPC nhiệm vụ
                    local npcs = workspace:FindFirstChild("NPCs")
                    if npcs then
                        for _, npc in ipairs(npcs:GetChildren()) do
                            if npc:FindFirstChild("HumanoidRootPart") and npc:FindFirstChild("Quest") then
                                local char = player.Character
                                if char and char:FindFirstChild("HumanoidRootPart") then
                                    -- Teleport đến NPC
                                    char.HumanoidRootPart.CFrame = npc.HumanoidRootPart.CFrame * CFrame.new(0, 5, 0)
                                    
                                    -- Tương tác với NPC
                                    local remote = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
                                    if remote then
                                        for _, r in ipairs(remote:GetChildren()) do
                                            if string.find(r.Name:lower(), "quest") or string.find(r.Name:lower(), "start") then
                                                r:InvokeServer(npc.Name)
                                                break
                                            end
                                        end
                                    end
                                end
                                break
                            end
                        end
                    end
                end)
                wait(5)
            end
        end)
    end
end)

-- ==== AUTO LẤY TỘC ====
local autoRaceBtn = createButton(MainFrame, "🧬 Auto Race: OFF", 192, function()
    autoRaceOn = not autoRaceOn
    autoRaceBtn.Text = autoRaceOn and "🧬 Auto Race: ON" or "🧬 Auto Race: OFF"
    
    if autoRaceOn then
        spawn(function()
            while autoRaceOn do
                pcall(function()
                    -- Tìm NPC tộc
                    local npcs = workspace:FindFirstChild("NPCs")
                    if npcs then
                        for _, npc in ipairs(npcs:GetChildren()) do
                            if npc:FindFirstChild("HumanoidRootPart") and (string.find(npc.Name:lower(), "race") or string.find(npc.Name:lower(), "tribe")) then
                                local char = player.Character
                                if char and char:FindFirstChild("HumanoidRootPart") then
                                    char.HumanoidRootPart.CFrame = npc.HumanoidRootPart.CFrame * CFrame.new(0, 5, 0)
                                    
                                    local remote = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
                                    if remote then
                                        for _, r in ipairs(remote:GetChildren()) do
                                            if string.find(r.Name:lower(), "race") or string.find(r.Name:lower(), "tribe") then
                                                r:InvokeServer(npc.Name)
                                                break
                                            end
                                        end
                                    end
                                end
                                break
                            end
                        end
                    end
                end)
                wait(5)
            end
        end)
    end
end)

-- ==== AUTO FARM ====
local autoFarmBtn = createButton(MainFrame, "⚔️ Auto Farm: OFF", 230, function()
    autoFarmOn = not autoFarmOn
    autoFarmBtn.Text = autoFarmOn and "⚔️ Auto Farm: ON" or "⚔️ Auto Farm: OFF"
    
    if autoFarmOn then
        spawn(function()
            while autoFarmOn do
                pcall(function()
                    local char = player.Character
                    if char and char:FindFirstChild("HumanoidRootPart") then
                        local enemies = workspace:FindFirstChild("Enemies")
                        if enemies then
                            for _, enemy in ipairs(enemies:GetChildren()) do
                                if enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 then
                                    local enemyRoot = enemy:FindFirstChild("HumanoidRootPart")
                                    if enemyRoot then
                                        char.HumanoidRootPart.CFrame = enemyRoot.CFrame * CFrame.new(0, 5, 0)
                                        
                                        local weapon = char:FindFirstChildOfClass("Tool")
                                        if weapon then
                                            weapon:Activate()
                                        end
                                        break
                                    end
                                end
                            end
                        end
                    end
                end)
                wait(0.1)
            end
        end)
    end
end)

-- ==== GOD MODE ====
local godModeBtn = createButton(MainFrame, "🛡️ God Mode: OFF", 268, function()
    godModeOn = not godModeOn
    godModeBtn.Text = godModeOn and "🛡️ God Mode: ON" or "🛡️ God Mode: OFF"
    
    if godModeOn then
        spawn(function()
            while godModeOn do
                pcall(function()
                    local char = player.Character
                    if char and char:FindFirstChild("Humanoid") then
                        char.Humanoid.MaxHealth = 999999
                        char.Humanoid.Health = 999999
                        char.Humanoid.BreakJointsOnDeath = false
                    end
                end)
                wait(0.1)
            end
        end)
    end
end)

-- ==== INFINITE JUMP ====
local infJumpBtn = createButton(MainFrame, "🦘 Infinite Jump: OFF", 306, function()
    infJumpOn = not infJumpOn
    infJumpBtn.Text = infJumpOn and "🦘 Infinite Jump: ON" or "🦘 Infinite Jump: OFF"
    
    if infJumpOn then
        game:GetService("UserInputService").JumpRequest:Connect(function()
            if infJumpOn then
                pcall(function()
                    local char = player.Character
                    if char and char:FindFirstChild("Humanoid") then
                        char.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                    end
                end)
            end
        end)
    end
end)

-- ==== INVISIBLE ====
local invisibleBtn = createButton(MainFrame, "👻 Invisible: OFF", 344, function()
    invisibleOn = not invisibleOn
    invisibleBtn.Text = invisibleOn and "👻 Invisible: ON" or "👻 Invisible: OFF"
    
    if invisibleOn then
        spawn(function()
            while invisibleOn do
                pcall(function()
                    local char = player.Character
                    if char then
                        for _, part in ipairs(char:GetDescendants()) do
                            if part:IsA("BasePart") then
                                part.Transparency = 1
                            end
                            if part:IsA("Accessory") or part:IsA("Hat") then
                                part.Handle.Transparency = 1
                            end
                        end
                    end
                end)
                wait(0.5)
            end
        end)
    else
        pcall(function()
            local char = player.Character
            if char then
                for _, part in ipairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.Transparency = 0
                    end
                    if part:IsA("Accessory") or part:IsA("Hat") then
                        part.Handle.Transparency = 0
                    end
                end
            end
        end)
    end
end)

-- ==== NOCLIP ====
local noclipBtn = createButton(MainFrame, "🧱 Noclip: OFF", 382, function()
    noclipOn = not noclipOn
    noclipBtn.Text = noclipOn and "🧱 Noclip: ON" or "🧱 Noclip: OFF"
    
    if noclipOn then
        spawn(function()
            while noclipOn do
                pcall(function()
                    local char = player.Character
                    if char then
                        for _, part in ipairs(char:GetDescendants()) do
                            if part:IsA("BasePart") then
                                part.CanCollide = false
                            end
                        end
                    end
                end)
                wait(0.1)
            end
        end)
    else
        pcall(function()
            local char = player.Character
            if char then
                for _, part in ipairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = true
                    end
                end
            end
        end)
    end
end)

-- ==== SPEED HACK ====
local speedBtn = createButton(MainFrame, "⚡ Speed: OFF", 420, function()
    speedOn = not speedOn
    speedBtn.Text = speedOn and "⚡ Speed: ON" or "⚡ Speed: OFF"
    
    if speedOn then
        spawn(function()
            while speedOn do
                pcall(function()
                    local char = player.Character
                    if char and char:FindFirstChild("Humanoid") then
                        char.Humanoid.WalkSpeed = 100
                        char.Humanoid.JumpPower = 100
                    end
                end)
                wait(0.1)
            end
        end)
    else
        pcall(function()
            local char = player.Character
            if char and char:FindFirstChild("Humanoid") then
                char.Humanoid.WalkSpeed = 16
                char.Humanoid.JumpPower = 50
            end
        end)
    end
end)

-- ==== ANTI BAN ====
local antiBanBtn = createButton(MainFrame, "🛡️ Anti Ban: OFF", 458, function()
    antiBanOn = not antiBanOn
    antiBanBtn.Text = antiBanOn and "🛡️ Anti Ban: ON" or "🛡️ Anti Ban: OFF"
    
    if antiBanOn then
        spawn(function()
            while antiBanOn do
                pcall(function()
                    local mt = getrawmetatable(game)
                    local old = mt.__namecall
                    mt.__namecall = newcclosure(function(self, ...)
                        local args = {...}
                        local method = getnamecallmethod()
                        
                        if method == "Kick" or method == "kick" then
                            return
                        end
                        
                        return old(self, ...)
                    end)
                    
                    local char = player.Character
                    if char and char:FindFirstChild("HumanoidRootPart") then
                        char.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
                    end
                end)
                wait(0.1)
            end
        end)
    end
end)

-- ==== RESET ALL ====
createButton(MainFrame, "📴 Reset All", 496, function()
    autoFarmOn = false
    godModeOn = false
    infJumpOn = false
    invisibleOn = false
    noclipOn = false
    speedOn = false
    antiBanOn = false
    autoQuestOn = false
    autoRaceOn = false
    
    autoFarmBtn.Text = "⚔️ Auto Farm: OFF"
    godModeBtn.Text = "🛡️ God Mode: OFF"
    infJumpBtn.Text = "🦘 Infinite Jump: OFF"
    invisibleBtn.Text = "👻 Invisible: OFF"
    noclipBtn.Text = "🧱 Noclip: OFF"
    speedBtn.Text = "⚡ Speed: OFF"
    antiBanBtn.Text = "🛡️ Anti Ban: OFF"
    autoQuestBtn.Text = "📋 Auto Quest: OFF"
    autoRaceBtn.Text = "🧬 Auto Race: OFF"
    
    pcall(function()
        local char = player.Character
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.Transparency = 0
                    part.CanCollide = true
                end
            end
            if char:FindFirstChild("Humanoid") then
                char.Humanoid.WalkSpeed = 16
                char.Humanoid.JumpPower = 50
                char.Humanoid.MaxHealth = 100
                char.Humanoid.Health = 100
            end
        end
    end)
    
    print("✅ Đã reset tất cả tính năng!")
end)

print("✅ BloxHub Ultimate loaded! Chúc bạn chơi game vui vẻ!")
