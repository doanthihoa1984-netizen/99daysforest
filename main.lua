--[[
  Cheat script for 99 Days in Forest - by ChatGPT
  Key system: test123
  Features: UI, ESP, fullbright, infinite stamina, auto gather trees, tp to kids & chests, kill aura, hitbox expander, auto rescue
]]

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- KEY SYSTEM
local keyRequired = "test123"
local userKey = tostring(game:HttpGet("https://pastebin.com/raw/XXXXXXX")) -- <- Bạn có thể thay bằng key động nếu muốn
if userKey ~= keyRequired then
    game.Players.LocalPlayer:Kick("Sai key! Vui lòng thử lại.")
    return
end

-- UI LIB
local lib = loadstring(game:HttpGet("https://raw.githubusercontent.com/linelogs/release/main/ui/linelogs.lua"))()
local win = lib:Window("99 Days In Forest", "by ChatGPT", Color3.fromRGB(44, 120, 224), Enum.KeyCode.RightControl)

-- MAIN
local main = win:Tab("Main")

main:Button("Infinite Stamina", function()
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then
        hum:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
            hum.WalkSpeed = 20
        end)
        hum.WalkSpeed = 20
    end
end)

main:Button("Full Bright", function()
    game:GetService("Lighting").Brightness = 5
    game:GetService("Lighting").ClockTime = 14
    game:GetService("Lighting").FogEnd = 100000
    game:GetService("Lighting").GlobalShadows = false
end)

-- AUTO
local auto = win:Tab("Auto")

auto:Button("Auto Farm Tree", function()
    while task.wait(1) do
        for _, tree in pairs(workspace:GetDescendants()) do
            if tree:IsA("Model") and tree.Name == "Tree" then
                fireproximityprompt(tree:FindFirstChildOfClass("ProximityPrompt"))
            end
        end
    end
end)

auto:Button("Auto Rescue Kids", function()
    while task.wait(1) do
        for _, kid in pairs(workspace:GetDescendants()) do
            if kid:IsA("Model") and kid.Name:lower():find("kid") then
                LocalPlayer.Character:PivotTo(kid:GetPivot())
                task.wait(0.5)
            end
        end
    end
end)

-- TELEPORT
local tp = win:Tab("Teleport")

tp:Button("Teleport to All Kids", function()
    for _, kid in pairs(workspace:GetDescendants()) do
        if kid:IsA("Model") and kid.Name:lower():find("kid") then
            LocalPlayer.Character:PivotTo(kid:GetPivot())
            task.wait(0.5)
        end
    end
end)

tp:Button("Teleport to All Chests", function()
    for _, chest in pairs(workspace:GetDescendants()) do
        if chest:IsA("Model") and chest.Name:lower():find("chest") then
            LocalPlayer.Character:PivotTo(chest:GetPivot())
            task.wait(0.5)
        end
    end
end)

-- ESP
local esp = win:Tab("ESP")

esp:Button("ESP - Kids", function()
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("Model") and v.Name:lower():find("kid") then
            local billboard = Instance.new("BillboardGui", v)
            billboard.Size = UDim2.new(0,100,0,40)
            billboard.AlwaysOnTop = true
            local label = Instance.new("TextLabel", billboard)
            label.Size = UDim2.new(1,0,1,0)
            label.Text = "👶 Kid"
            label.BackgroundTransparency = 1
            label.TextColor3 = Color3.new(1,1,1)
        end
    end
end)

esp:Button("ESP - Chests", function()
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("Model") and v.Name:lower():find("chest") then
            local billboard = Instance.new("BillboardGui", v)
            billboard.Size = UDim2.new(0,100,0,40)
            billboard.AlwaysOnTop = true
            local label = Instance.new("TextLabel", billboard)
            label.Size = UDim2.new(1,0,1,0)
            label.Text = "💰 Chest"
            label.BackgroundTransparency = 1
            label.TextColor3 = Color3.new(1,1,0)
        end
    end
end)

-- COMBAT
local combat = win:Tab("Combat")

combat:Button("Kill Aura", function()
    local range = 15
    game:GetService("RunService").RenderStepped:Connect(function()
        for _, plr in pairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("Humanoid") then
                local mag = (plr.Character.HumanoidRootPart.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
                if mag < range then
                    game:GetService("ReplicatedStorage").Events.Damage:FireServer(plr.Character.Humanoid)
                end
            end
        end
    end)
end)

combat:Button("Expand Hitbox", function()
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            for _, part in pairs(plr.Character:GetChildren()) do
                if part:IsA("BasePart") then
                    part.Size = Vector3.new(10, 10, 10)
                    part.Transparency = 0.7
                end
            end
        end
    end
end)
