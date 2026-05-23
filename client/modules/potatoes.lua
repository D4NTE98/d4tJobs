CreateThread(function()
    while true do
        local sleep = 800

        if JobState.active == 'potatoes' then
            sleep = 0

            local coords = GetEntityCoords(PlayerPedId())

            for index, spot in ipairs(Jobs.potatoes.field) do
                if #(coords - spot) < Config.DrawDistance then
                    DrawMarker(2, spot.x, spot.y, spot.z + 0.1, 0.0, 0.0, 0.0, 0.0, 180.0, 0.0, 0.28, 0.28, 0.28, 170, 110, 60, 180, false, true, 2)
                end

                if #(coords - spot) < Config.InteractDistance then
                    BeginTextCommandDisplayHelp('STRING')
                    AddTextComponentSubstringPlayerName('Press ~INPUT_CONTEXT~ to collect potatoes')
                    EndTextCommandDisplayHelp(0, false, true, -1)

                    if IsControlJustPressed(0, 38) then
                        TaskStartScenarioInPlace(PlayerPedId(), 'WORLD_HUMAN_GARDENER_PLANT', 0, true)
                        Wait(2500)
                        ClearPedTasks(PlayerPedId())
                        TriggerServerEvent('d4tJobs:server:collectPotato', index)
                    end
                end
            end
        end

        Wait(sleep)
    end
end)
