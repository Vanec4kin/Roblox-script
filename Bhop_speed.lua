-- BHOP Speed Script for Delta
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

-- Настройки
local speedBoost = 0.5
local baseSpeed = 16
local isBhopping = false
local currentBoost = 0

local function onJumpRequest()
    if not isBhopping then
        isBhopping = true
        currentBoost = 0
    end
end

local function onLanded()
    if isBhopping then
        currentBoost += speedBoost
        humanoid.WalkSpeed = baseSpeed + currentBoost
    end
end

local function resetSpeed()
    isBhopping = false
    currentBoost = 0
    if humanoid and humanoid.Parent then
        humanoid.WalkSpeed = baseSpeed
    end
end

UserInputService.JumpRequest:Connect(onJumpRequest)

humanoid.StateChanged:Connect(function(oldState, newState)
    if newState == Enum.HumanoidStateType.Landed then
        onLanded()
    end
end)

RunService.Heartbeat:Connect(function()
    if isBhopping then
        if humanoid.FloorMaterial ~= Enum.Material.Air and not humanoid.Jump then
            task.wait(0.3)
            if humanoid.FloorMaterial ~= Enum.Material.Air and not humanoid.Jump then
                resetSpeed()
            end
        end
    end
end)

humanoid.Died:Connect(resetSpeed)

player.CharacterAdded:Connect(function(newCharacter)
    character = newCharacter
    humanoid = character:WaitForChild("Humanoid")
    rootPart = character:WaitForChild("HumanoidRootPart")
    resetSpeed()
end)

print("BHOP Speed Script загружен!")
