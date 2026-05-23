local npcs = {}

local function loadModel(model)
    local hash = joaat(model)

    RequestModel(hash)

    while not HasModelLoaded(hash) do
        Wait(10)
    end

    return hash
end

CreateThread(function()
    for id, job in pairs(Jobs) do
        local hash = loadModel(job.npc.model)
        local coords = job.npc.coords

        local ped = CreatePed(4, hash, coords.x, coords.y, coords.z - 1.0, coords.w, false, true)

        FreezeEntityPosition(ped, true)
        SetEntityInvincible(ped, true)
        SetBlockingOfNonTemporaryEvents(ped, true)

        npcs[id] = ped
    end
end)
