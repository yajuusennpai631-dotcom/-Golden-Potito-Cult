local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local FarmConfig = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("FarmConfig"))

local assignments = {}

local FarmService = {}

local function getAvailableFarms()
    local farmFolder = Workspace:FindFirstChild(FarmConfig.FarmFolderName)

    if not farmFolder then
        warn("[GoldenPotitoFarm] Workspace/" .. FarmConfig.FarmFolderName .. " was not found")
        return {}
    end

    local farms = {}

    for _, instance in farmFolder:GetChildren() do
        if instance:IsA("Model") then
            table.insert(farms, instance)
        end
    end

    table.sort(farms, function(a, b)
        return a.Name < b.Name
    end)

    return farms
end

function FarmService.AssignFarm(player)
    local currentFarm = assignments[player]

    if currentFarm then
        return currentFarm
    end

    local farms = getAvailableFarms()

    if #farms < FarmConfig.FarmCount then
        warn(string.format(
            "[GoldenPotitoFarm] Expected %d farm models, found %d",
            FarmConfig.FarmCount,
            #farms
        ))
    end

    for index = 1, math.min(#farms, FarmConfig.FarmCount) do
        local farm = farms[index]
        local ownerUserId = farm:GetAttribute("OwnerUserId")

        if ownerUserId == nil then
            farm:SetAttribute("OwnerUserId", player.UserId)
            assignments[player] = farm
            return farm
        end
    end

    return nil
end

function FarmService.GetFarm(player)
    return assignments[player]
end

function FarmService.ReleaseFarm(player)
    local farm = assignments[player]

    if not farm then
        return
    end

    if farm:GetAttribute("OwnerUserId") == player.UserId then
        farm:SetAttribute("OwnerUserId", nil)
    end

    assignments[player] = nil
end

return FarmService
