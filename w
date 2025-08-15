-- AI Aimbot V1 (No GUI)
-- Executor-ready

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- Configuration
local Aimbot = {}
Aimbot.Settings = {
    Enabled = true,       -- Toggle on/off
    FOV = 100,            -- Field of view radius
    Smoothness = 0.25,    -- Lower is faster
    TargetPart = "Head",  -- Part to aim at
}

-- Utility: Get closest target
function Aimbot:GetClosestTarget()
    local closestPlayer
    local shortestDistance = Aimbot.Settings.FOV

    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild(Aimbot.Settings.TargetPart) then
            local targetPos = Camera:WorldToViewportPoint(player.Character[Aimbot.Settings.TargetPart].Position)
            local mousePos = game.Players.LocalPlayer:GetMouse().Hit.p
            local dist = (Vector2.new(targetPos.X, targetPos.Y) - Vector2.new(mousePos.X, mousePos.Y)).Magnitude
            if dist < shortestDistance then
                shortestDistance = dist
                closestPlayer = player
            end
        end
    end

    return closestPlayer
end

-- Main aimbot loop
RunService.RenderStepped:Connect(function()
    if Aimbot.Settings.Enabled then
        local target = Aimbot:GetClosestTarget()
        if target and target.Character and target.Character:FindFirstChild(Aimbot.Settings.TargetPart) then
            local targetPos = target.Character[Aimbot.Settings.TargetPart].Position
            local currentCameraCFrame = Camera.CFrame
            local newCFrame = CFrame.new(currentCameraCFrame.Position, targetPos)
            -- Smooth aim
            Camera.CFrame = currentCameraCFrame:Lerp(newCFrame, Aimbot.Settings.Smoothness)
        end
    end
end)

-- Toggle example: toggle via global function
getgenv().ToggleAimbot = function(state)
    Aimbot.Settings.Enabled = state
end

print("AI Aimbot V1 Loaded. Use ToggleAimbot(true/false) to enable or disable.")
