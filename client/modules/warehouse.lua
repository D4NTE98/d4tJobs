function DeleteCarriedPackage()
    if JobState.carryingObject then
        DeleteEntity(JobState.carryingObject)
        JobState.carryingObject = nil
    end
end

local function createPackage()
    DeleteCarriedPackage()

    local ped = PlayerPedId()
    local model = joaat('prop_cs_cardbox_01')

    RequestModel(model)

    while not HasModelLoaded(model) do
        Wait(10)
    end

    local object = CreateObject(model, GetEntityCoords(ped), true, true, true)

    AttachEntityToEntity(object, ped, GetPedBoneIndex(ped, 28422), 0.0, -0.08, -0.12, 0.0, 0.0, 0.0, true, true, false, true, 1, true)

    JobState.carryingObject = object
end

RegisterNetEvent('d4tJobs:client:warehouseCarrying', function(state)
    if state then
        createPackage()
    else
        DeleteCarriedPackage()
    end
end)

CreateThread(function()
    while true do
        local sleep = 800

        if JobState.active == 'warehouse' then
            sleep = 0

            local ped = PlayerPedId()
            local coords = GetEntityCoords(ped)
            local job = Jobs.warehouse

            draw = #(coords - job.pickup) < Config.DrawDistance

            if #(coords - job.pickup) < Config.DrawDistance then
                DrawMarker(2, job.pickup.x, job.pickup.y, job.pickup.z + 0.15, 0.0, 0.0, 0.0, 0.0, 180.0, 0.0, 0.35, 0.35, 0.35, 80, 255, 120, 180, false, true, 2)
            end

            if #(coords - job.dropoff) < Config.DrawDistance then
                DrawMarker(2, job.dropoff.x, job.dropoff.y, job.dropoff.z + 0.15, 0.0, 0.0, 0.0, 0.0, 180.0, 0.0, 0.35, 0.35, 0.35, 255, 180, 80, 180, false, true, 2)
            end

            if #(coords - job.pickup) < Config.InteractDistance and not JobState.data.carrying then
                BeginTextCommandDisplayHelp('STRING')
                AddTextComponentSubstringPlayerName('Press ~INPUT_CONTEXT~ to pick up package')
                EndTextCommandDisplayHelp(0, false, true, -1)

                if IsControlJustPressed(0, 38) then
                    TriggerServerEvent('d4tJobs:server:warehousePickup')
                end
            end

            if #(coords - job.dropoff) < Config.InteractDistance and JobState.data.carrying then
                BeginTextCommandDisplayHelp('STRING')
                AddTextComponentSubstringPlayerName('Press ~INPUT_CONTEXT~ to deliver package')
                EndTextCommandDisplayHelp(0, false, true, -1)

                if IsControlJustPressed(0, 38) then
                    DeleteCarriedPackage()
                    TriggerServerEvent('d4tJobs:server:warehouseDropoff')
                end
            end
        end

        Wait(sleep)
    end
end)
