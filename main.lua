-- Blox Fruits Hub | No Key | Mobile Friendly
-- Inspired by Maru / Banana Hub
-- By ChatGPT 😎

if getgenv().BloxHubLoaded then return end
getgenv().BloxHubLoaded = true

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

-- ===================== UTIL =====================
local function Char()
    return LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
end

local function HRP()
    return Char():WaitForChild("HumanoidRootPart")
end

-- ===================== UI =====================
local Gui = Instance.new("ScreenGui", game.CoreGui)
Gui.Name = "BloxHub"

local Main = Instance.new("Frame", Gui)
Main.Size = UDim2.fromScale(0.45,0.55)
Main.Position = UDim2.fromScale(0.275,0.22)
Main.BackgroundColor3 = Color3.fromRGB(18,18,18)
Main.Active, Main.Draggable = true, true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0,16)

local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1,0,0,45)
Title.Text = "🍎 Blox Fruits Hub"
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.TextColor3 = Color3.new(1,1,1)
Title.BackgroundTransparency = 1

local Content = Instance.new("Frame", Main)
Content.Position = UDim2.new(0,0,0,50)
Content.Size = UDim2.new(1,0,1,-55)
Content.BackgroundTransparency = 1

local UIList = Instance.new("UIListLayout", Content)
UIList.Padding = UDim.new(0,8)

local function Toggle(text, callback)
    local btn = Instance.new("TextButton", Content)
    btn.Size = UDim2.new(1,-20,0,42)
    btn.Position = UDim2.new(0,10,0,0)
    btn.Text = text.." [OFF]"
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 14
    btn.TextColor3 = Color3.new(1,1,1)
    btn.BackgroundColor3 = Color3.fromRGB(35,35,35)
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0,10)

    local state = false
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.Text = text.." ["..(state and "ON" or "OFF").."]"
        callback(state)
    end)
end

-- ===================== VARS =====================
local AutoFarm = false
local AutoChest = false
local AutoCollect = false
local KillAura = false
local NoClip = false

-- ===================== FEATURES =====================

-- Auto Farm Mob Simples
Toggle("Auto Farm (Basic)", function(v)
    AutoFarm = v
    task.spawn(function()
        while AutoFarm do
            pcall(function()
                for _,mob in pairs(workspace.Enemies:GetChildren()) do
                    if mob:FindFirstChild("HumanoidRootPart") and mob.Humanoid.Health > 0 then
                        HRP().CFrame = mob.HumanoidRootPart.CFrame * CFrame.new(0,0,3)
                        ReplicatedStorage.Remotes.CommF_:InvokeServer("Attack")
                    end
                end
            end)
            task.wait()
        end
    end)
end)

-- Kill Aura
Toggle("Kill Aura", function(v)
    KillAura = v
    RunService.Stepped:Connect(function()
        if KillAura then
            ReplicatedStorage.Remotes.CommF_:InvokeServer("Attack")
        end
    end)
end)

-- Auto Chest
Toggle("Auto Chest", function(v)
    AutoChest = v
    task.spawn(function()
        while AutoChest do
            for _,v in pairs(workspace:GetDescendants()) do
                if v.Name:lower():find("chest") and v:IsA("Model") then
                    HRP().CFrame = v:GetModelCFrame()
                    task.wait(0.5)
                end
            end
            task.wait(1)
        end
    end)
end)

-- Auto Collect Drops
Toggle("Auto Collect Drops", function(v)
    AutoCollect = v
    RunService.Stepped:Connect(function()
        if AutoCollect then
            for _,v in pairs(workspace:GetDescendants()) do
                if v:IsA("Tool") and v:FindFirstChild("Handle") then
                    HRP().CFrame = v.Handle.CFrame
                end
            end
        end
    end)
end)

-- No Clip
Toggle("No Clip", function(v)
    NoClip = v
end)

RunService.Stepped:Connect(function()
    if NoClip then
        for _,v in pairs(Char():GetDescendants()) do
            if v:IsA("BasePart") then
                v.CanCollide = false
            end
        end
    end
end)
