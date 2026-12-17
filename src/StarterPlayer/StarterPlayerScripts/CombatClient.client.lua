local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local attackEvent = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("BasicAttack")

local function attack()
    attackEvent:FireServer()
end

UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.F then
        attack()
    end
end)

if UserInputService.TouchEnabled then
    local gui = Instance.new("ScreenGui")
    gui.Name = "JoyPieceCombat"
    gui.ResetOnSpawn = false
    gui.Parent = player:WaitForChild("PlayerGui")

    local button = Instance.new("TextButton")
    button.Name = "AttackButton"
    button.Text = "ATTACK"
    button.Size = UDim2.fromOffset(120, 55)
    button.Position = UDim2.new(1, -145, 1, -115)
    button.BackgroundColor3 = Color3.fromRGB(35, 35, 55)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextScaled = true
    button.Parent = gui

    button.Activated:Connect(attack)
end
