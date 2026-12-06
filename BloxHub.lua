-- Blox Fruit Hack - Delta Edition (Ngắn gọn)
local p = game.Players.LocalPlayer
local c = p.Character or p.CharacterAdded:Wait()
local g = Instance.new("ScreenGui", p:WaitForChild("PlayerGui"))
local f = Instance.new("Frame", g)
f.Size = UDim2.new(0,200,0,300)
f.Position = UDim2.new(0,10,0,10)
f.BackgroundColor3 = Color3.fromRGB(30,30,30)
f.Active = true
f.Draggable = true

local t = Instance.new("TextLabel", f)
t.Size = UDim2.new(1,0,0,25)
t.Text = "Blox Fruit Hack"
t.TextColor3 = Color3.new(1,1,1)

local function btn(text, y, cb)
    local b = Instance.new("TextButton", f)
    b.Size = UDim2.new(0.9,0,0,25)
    b.Position = UDim2.new(0.05,0,0,y)
    b.Text = text
    b.BackgroundColor3 = Color3.fromRGB(60,60,60)
    b.TextColor3 = Color3.new(1,1,1)
    b.MouseButton1Click:Connect(cb)
end

-- Auto Farm
local af = false
btn("Auto Farm: OFF", 30, function()
    af = not af
    b.Text = af and "Auto Farm: ON" or "Auto Farm: OFF"
    if af then
        spawn(function()
            while af do
                pcall(function()
                    local char = p.Character
                    if char and char:FindFirstChild("HumanoidRootPart") then
                        local enemies = workspace:FindFirstChild("Enemies")
                        if enemies then
                            for _, e in ipairs(enemies:GetChildren()) do
                                if e:FindFirstChild("Humanoid") and e.Humanoid.Health > 0 then
                                    local er = e:FindFirstChild("HumanoidRootPart")
                                    if er then
                                        char.HumanoidRootPart.CFrame = er.CFrame * CFrame.new(0,5,0)
                                        local w = char:FindFirstChildOfClass("Tool")
                                        if w then w:Activate() end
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

-- God Mode
local gm = false
btn("God Mode: OFF", 65, function()
    gm = not gm
    b.Text = gm and "God Mode: ON" or "God Mode: OFF"
    if gm then
        spawn(function()
            while gm do
                pcall(function()
                    local char = p.Character
                    if char and char:FindFirstChild("Humanoid") then
                        char.Humanoid.MaxHealth = 999999
                        char.Humanoid.Health = 999999
                    end
                end)
                wait(0.1)
            end
        end)
    end
end)

-- Speed
btn("Speed x2", 100, function()
    pcall(function()
        local char = p.Character
        if char and char:FindFirstChild("Humanoid") then
            char.Humanoid.WalkSpeed = 32
        end
    end)
end)

btn("Speed x5", 135, function()
    pcall(function()
        local char = p.Character
        if char and char:FindFirstChild("Humanoid") then
            char.Humanoid.WalkSpeed = 80
        end
    end)
end)

-- Teleport
btn("Teleport Bãi biển", 170, function()
    pcall(function()
        local char = p.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            char.HumanoidRootPart.CFrame = CFrame.new(-100,20,50)
        end
    end)
end)

btn("Teleport Rừng", 205, function()
    pcall(function()
        local char = p.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            char.HumanoidRootPart.CFrame = CFrame.new(500,20,300)
        end
    end)
end)

-- Full Bright
btn("Full Bright", 240, function()
    pcall(function()
        game.Lighting.Brightness = 2
        game.Lighting.ClockTime = 12
        game.Lighting.FogEnd = 100000
    end)
end)

print("✅ Loaded!")
