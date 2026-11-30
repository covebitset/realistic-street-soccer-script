-- Realistic Street Soccer (v3.0.8) — Luau Module Loader (build fb2deb21)
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local HubConfig = {
    Title = "Realistic Street Soccer",
    Version = "v3.0.8",
    BuildHash = "fb2deb21",
    AutoFarm = true,
    EspBoxes = true,
    SafeTeleportSpeed = 201,
}

local function InitializeModule()
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end
    local lp = Players.LocalPlayer
    if lp and HubConfig.AutoFarm then
        RunService.Heartbeat:Connect(function() end)
    end
end

InitializeModule()
return HubConfig
