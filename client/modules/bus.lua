function SpawnBusVehicle()
    DeleteBusVehicle()

    local job = Jobs.bus
    local model = joaat(Config.Bus.vehicleModel)

    RequestModel(model)

    while not HasModelLoaded(model) do
        Wait(10)
    end

    JobState.busVehicle = CreateVehicle(model, job.spawn.x, job.spawn.y, job.spawn.z, job.spawn.w, true, false)

    SetVehicleOnGroundProperly(JobState.busVehicle)
    SetPedIntoVehicle(PlayerPedId(), JobState.busVehicle, -1)
end

function DeleteBusVehicle()
    if JobState.busVehicle then
        DeleteEntity(JobState.busVehicle)
        JobState.busVehicle = nil
    end
end

CreateThread(function()
    while true do
        local sleep = 800

        if JobState.active == 'bus' and JobState.data then
            sleep = 0

            local index = JobState.data.routeIndex or 1
            local stop = Jobs.bus.route[index]

            if stop then
                local coords = GetEntityCoords(PlayerPedId())
                local distance = #(coords - stop)

                DrawMarker(1, stop.x, stop.y, stop.z - 1.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, Config.Bus.stopRadius, Config.Bus.stopRadius, 1.0, 80, 160, 255, 90, false, true, 2)

                if distance <= Config.Bus.stopRadius and IsPedInAnyVehicle(PlayerPedId(), false) then
                    BeginTextCommandDisplayHelp('STRING')
                    AddTextComponentSubstringPlayerName('Stop the bus and press ~INPUT_CONTEXT~')
                    EndTextCommandDisplayHelp(0, false, true, -1)

                    if IsControlJustPressed(0, 38) then
                        local vehicle = GetVehiclePedIsIn(PlayerPedId(), false)

                        if GetEntitySpeed(vehicle) < 1.0 then
                            Wait(Config.Bus.waitTime)
                            TriggerServerEvent('d4tJobs:server:busStop', index)
                        end
                    end
                end
            end
        end

        Wait(sleep)
    end
end)
