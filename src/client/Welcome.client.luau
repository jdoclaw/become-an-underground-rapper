-- Welcome.client.luau: runs on each player's own device.
-- Rojo turns this file into a LocalScript in StarterPlayer.StarterPlayerScripts.Client.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local GameConfig = require(ReplicatedStorage.Shared.GameConfig)

print("Welcome to " .. GameConfig.GameName .. "! Watch your Fame grow on the leaderboard.")
