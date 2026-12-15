-- Fame.server.luau: the example script for this starter project.
-- Rojo turns this file into a Script at ServerScriptService.Server.Fame.
-- It gives each player a "Fame" stat that shows on the leaderboard and slowly goes up.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local GameConfig = require(ReplicatedStorage.Shared.GameConfig)

local function onPlayerAdded(player: Player)
	-- A folder named "leaderstats" makes Roblox show its values on the in-game leaderboard.
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	leaderstats.Parent = player

	local fame = Instance.new("IntValue")
	fame.Name = "Fame"
	fame.Value = GameConfig.StartingFame
	fame.Parent = leaderstats

	print(player.Name .. " joined the underground scene!")
end

Players.PlayerAdded:Connect(onPlayerAdded)

-- Players who joined before this script started (common when testing in Studio).
for _, player in Players:GetPlayers() do
	onPlayerAdded(player)
end

-- Every few seconds, give everyone a little more Fame.
while true do
	task.wait(GameConfig.TickSeconds)
	for _, player in Players:GetPlayers() do
		local leaderstats = player:FindFirstChild("leaderstats")
		local fame = leaderstats and leaderstats:FindFirstChild("Fame")
		if fame then
			fame.Value += GameConfig.FamePerTick
		end
	end
end
