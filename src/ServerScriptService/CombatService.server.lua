local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
if not Remotes then
    Remotes = Instance.new("Folder")
    Remotes.Name = "Remotes"
    Remotes.Parent = ReplicatedStorage
end

local AttackEvent = Remotes:FindFirstChild("BasicAttack")
if not AttackEvent then
    AttackEvent = Instance.new("RemoteEvent")
    AttackEvent.Name = "BasicAttack"
    AttackEvent.Parent = Remotes
end

local DAMAGE = 12
local RANGE = 9
local COOLDOWN = 0.65
local lastAttack = {}

AttackEvent.OnServerEvent:Connect(function(player)
    local now = os.clock()

    if lastAttack[player] and now - lastAttack[player] < COOLDOWN then
        return
    end

    lastAttack[player] = now

    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root then return end

    for _, target in ipairs(workspace:GetChildren()) do
        if target:IsA("Model") and target ~= character then
            local humanoid = target:FindFirstChildOfClass("Humanoid")
            local targetRoot = target:FindFirstChild("HumanoidRootPart")

            if humanoid and targetRoot and humanoid.Health > 0 then
                local distance = (root.Position - targetRoot.Position).Magnitude

                if distance <= RANGE then
                    humanoid:TakeDamage(DAMAGE)
                end
            end
        end
    end
end)

Players.PlayerRemoving:Connect(function(player)
    lastAttack[player] = nil
end)
