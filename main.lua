-- Tsunami Brainrots | HUB V2 | Mobile | No Key
-- Inspired by Maru Hub (UI + Logic)

if getgenv().BrainrotHubLoaded then return end
getgenv().BrainrotHubLoaded = true

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local function getChar()
    return LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
end

-- === UI LIB (leve, mobile) ===
local Gui = Instance.new("ScreenGui", game.CoreGui)
Gui.Name = "BrainrotHubV2"

local Main = Instance.new("Frame", Gui)
Main.Size = UDim2.fromScale(0.45,0.55)
Main.Position = UDim2.fromScale(0.275,0.22)
Main.BackgroundColor3 = Color3.fromRGB(20,20,20)
Main.Active, Main.Draggable = true, true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0,14)

local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1,0,0,45)
Title.Text = "🌊 Brainrot Hub V2"
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.BackgroundTransparency = 1

local Content = Instance.new("Frame", Main)
Content.Position = UDim2.new(0,0,0,50)
Content.Size = UDim2.new(1,0,1,-55)
Content.BackgroundTransparency = 1

local UIList = Instance.new("UIListLayout", Content)
UIList.Padding = UDim.new(0,8)

local function toggleBtn(txt, callback)
    local b = Instance.new("TextButton", Content)
    b.Size = UDim2.new(1,-20,0,42)
    b.Position = UDim2.new(0,10,0,0)
    b.Text = txt.." [OFF]"
    b.Font = Enum.Font.Gotham
    b.TextSize = 14
    b.TextColor3 = Color3.new(1,1,1)
    b.BackgroundColor3 = Color3.fromRGB(35,35,35)
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,10)

    local state = false
    b.MouseButton1Click:Connect(function()
        state = not state
        b.Text = txt.." ["..(state and "ON" or "OFF").."]"
        callback(state)
    end)
end

-- === FUNÇÕES REAIS ===
local AutoWin = false
local HoverHeight = 300
local HoverConn

toggleBtn("Auto Win (Hover Seguro)", function(v)
    AutoWin = v
    if v then
        HoverConn = RunService.Stepped:Connect(function()
            local char = getChar()
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.AssemblyLinearVelocity = Vector3.zero
                hrp.CFrame = CFrame.new(hrp.Position.X, HoverHeight, hrp.Position.Z)
            end
        end)
    else
        if HoverConn then HoverConn:Disconnect() end
    end
end)

toggleBtn("Anti Knockback REAL", function(v)
    RunService.Stepped:Connect(function()
        if v then
            local hrp = getChar():FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.AssemblyLinearVelocity = Vector3.zero
            end
        end
    end)
end)

toggleBtn("Fly Livre (Mobile)", function(v)
    local hrp = getChar():WaitForChild("HumanoidRootPart")
    if v then
        local bv = Instance.new("BodyVelocity", hrp)
        bv.MaxForce = Vector3.new(9e9,9e9,9e9)
        bv.Velocity = Vector3.new(0,60,0)
        bv.Name = "FlyV2"
    else
        if hrp:FindFirstChild("FlyV2") then
            hrp.FlyV2:Destroy()
        end
    end
end)
