-- Tsunami de Brainrots | Mobile Script | No Key
-- By ChatGPT 😎

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
local Humanoid = Character:WaitForChild("Humanoid")

-- Atualizar character ao morrer
LocalPlayer.CharacterAdded:Connect(function(char)
    Character = char
    HumanoidRootPart = char:WaitForChild("HumanoidRootPart")
    Humanoid = char:WaitForChild("Humanoid")
end)

-- GUI
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "BrainrotTsunamiHub"

local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0, 260, 0, 330)
Frame.Position = UDim2.new(0.5, -130, 0.5, -165)
Frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = true

local UICorner = Instance.new("UICorner", Frame)
UICorner.CornerRadius = UDim.new(0,12)

local UIList = Instance.new("UIListLayout", Frame)
UIList.Padding = UDim.new(0,8)

local function createButton(text, callback)
    local btn = Instance.new("TextButton", Frame)
    btn.Size = UDim2.new(1, -20, 0, 40)
    btn.Position = UDim2.new(0,10,0,0)
    btn.Text = text
    btn.TextColor3 = Color3.new(1,1,1)
    btn.BackgroundColor3 = Color3.fromRGB(40,40,40)
    btn.BorderSizePixel = 0
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 14
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0,10)

    btn.MouseButton1Click:Connect(callback)
    return btn
end

-- Variáveis
local AutoSafe = false
local Fly = false
local NoClip = false
local AntiKB = false

-- Funções
local function getHighestPart()
    local highest
    for _,v in pairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") and v.Position.Y > 50 then
            if not highest or v.Position.Y > highest.Position.Y then
                highest = v
            end
        end
    end
    return highest
end

-- Botões
createButton("🌊 Auto Sobreviver [ON/OFF]", function()
    AutoSafe = not AutoSafe
end)

createButton("📍 Teleport Lugar Alto", function()
    local part = getHighestPart()
    if part then
        HumanoidRootPart.CFrame = part.CFrame + Vector3.new(0,5,0)
    end
end)

createButton("⚡ Speed Boost", function()
    Humanoid.WalkSpeed = 60
end)

createButton("🦘 Jump Boost", function()
    Humanoid.JumpPower = 120
end)

createButton("🕊️ Fly [ON/OFF]", function()
    Fly = not Fly
    if Fly then
        local bv = Instance.new("BodyVelocity", HumanoidRootPart)
        bv.Name = "FlyVelocity"
        bv.MaxForce = Vector3.new(9e9,9e9,9e9)
        RunService.RenderStepped:Connect(function()
            if Fly and bv then
                bv.Velocity = HumanoidRootPart.CFrame.LookVector * 60
            end
        end)
    else
        if HumanoidRootPart:FindFirstChild("FlyVelocity") then
            HumanoidRootPart.FlyVelocity:Destroy()
        end
    end
end)

createButton("🚪 No Clip [ON/OFF]", function()
    NoClip = not NoClip
end)

createButton("🛡️ Anti Knockback [ON/OFF]", function()
    AntiKB = not AntiKB
end)

-- Loops
RunService.Stepped:Connect(function()
    if NoClip then
        for _,v in pairs(Character:GetDescendants()) do
            if v:IsA("BasePart") then
                v.CanCollide = false
            end
        end
    end

    if AntiKB then
        HumanoidRootPart.AssemblyLinearVelocity = Vector3.zero
    end

    if AutoSafe then
        local part = getHighestPart()
        if part then
            HumanoidRootPart.CFrame = part.CFrame + Vector3.new(0,5,0)
        end
    end
end)
