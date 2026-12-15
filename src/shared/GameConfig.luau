-- GameConfig: settings shared by the server and the client.
-- Rojo turns this file into a ModuleScript at ReplicatedStorage.Shared.GameConfig.

local GameConfig = {}

GameConfig.GameName = "Become an Underground Rapper"

-- Every player starts with this much Fame.
GameConfig.StartingFame = 0

-- How much Fame a player earns each time the timer ticks, and how often (in seconds).
GameConfig.FamePerTick = 1
GameConfig.TickSeconds = 5

return GameConfig
