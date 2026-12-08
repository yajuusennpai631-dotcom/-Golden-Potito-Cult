local Players = game:GetService("Players")

local FarmService = require(script.Parent.Services.FarmService)

local function assignFarm(player)
    local farm = FarmService.AssignFarm(player)

    if not farm then
        warn("[GoldenPotitoFarm] No available farm for " .. player.Name)
    end
end

Players.PlayerAdded:Connect(assignFarm)
Players.PlayerRemoving:Connect(FarmService.ReleaseFarm)

for _, player in Players:GetPlayers() do
    assignFarm(player)
end

print("[GoldenPotitoFarm] Server initialized")
