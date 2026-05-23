function CanRunJobAction(source)
    local now = GetGameTimer()
    local last = ActionCooldowns[source] or 0

    if now - last < Config.Security.actionCooldown then
        return false
    end

    ActionCooldowns[source] = now

    return true
end

function PlayerCoords(source)
    local ped = GetPlayerPed(source)

    if not ped or ped == 0 then
        return nil
    end

    return GetEntityCoords(ped)
end

function IsNear(source, coords, distance)
    local playerCoords = PlayerCoords(source)

    if not playerCoords then
        return false
    end

    return #(playerCoords - coords) <= (distance or Config.Security.maxActionDistance)
end
