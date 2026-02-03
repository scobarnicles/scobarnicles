local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

-- UI Reference (Assumes you named your buttons accordingly)
local frame = script.Parent.Frame -- Your main menu frame
local godBtn = frame.GodModeButton
local ammoBtn = frame.AmmoButton
local cooldownBtn = frame.CooldownButton

-- Feature Toggles
local godModeActive = false
local unliAmmoActive = false
local noCooldownActive = false

-- --- GOD MODE FUNCTION ---
local function applyGodMode(char)
    local hum = char:WaitForChild("Humanoid")
    hum.BreakJointsOnDeath = false
    hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
end

godBtn.MouseButton1Click:Connect(function()
    godModeActive = not godModeActive
    godBtn.BackgroundColor3 = godModeActive and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
    if godModeActive and player.Character then applyGodMode(player.Character) end
end)

-- --- MAIN LOOP (AMMO & COOLDOWN) ---
RunService.Heartbeat:Connect(function()
    local char = player.Character
    if not char then return end
    
    local tool = char:FindFirstChildOfClass("Tool")
    if tool then
        -- Unlimited Ammo
        if unliAmmoActive then
            local ammo = tool:FindFirstChild("Ammo") or tool:FindFirstChild("Clip")
            if ammo then ammo.Value = 999 end
        end
        
        -- No Cooldown
        if noCooldownActive then
            for _, v in pairs(tool:GetDescendants()) do
                if v:IsA("NumberValue") or v:IsA("IntValue") then
                    local n = v.Name:lower()
                    if n:find("cooldown") or n:find("wait") or n:find("delay") then
                        v.Value = 0
                    end
                end
            end
        end
    end
end)

-- Persistence: Re-apply God Mode on Respawn if toggled ON
player.CharacterAdded:Connect(function(char)
    if godModeActive then applyGodMode(char) end
end)

-- Button Click Listeners for Ammo/Cooldown
ammoBtn.MouseButton1Click:Connect(function()
    unliAmmoActive = not unliAmmoActive
    ammoBtn.BackgroundColor3 = unliAmmoActive and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
end)

cooldownBtn.MouseButton1Click:Connect(function()
    noCooldownActive = not noCooldownActive
    cooldownBtn.BackgroundColor3 = noCooldownActive and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
end)
