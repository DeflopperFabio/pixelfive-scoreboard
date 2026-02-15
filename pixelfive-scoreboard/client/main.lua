ESX = exports['es_extended']:getSharedObject()

RegisterCommand('statusmenu', function()
    TriggerServerEvent('pixelflivedeflopper:statusmenu:requestCounts')
end)

RegisterKeyMapping('statusmenu', 'Open Status Menu', 'keyboard', 'DELETE')

RegisterNetEvent('pixelflivedeflopper:statusmenu:sendCounts', function(jobCounts)
    SendNUIMessage({
        action = 'showMenu',
        policeCount = jobCounts.police or 0,
        ambulanceCount = jobCounts.ambulance or 0,
        anwbCount = jobCounts.mechanic or 0,
        playerCount = jobCounts.totalPlayers or 0
    })
    SetNuiFocus(false, false)
end)

RegisterNetEvent('pixelflivedeflopper:statusmenu:updateCounts', function(jobCounts)
    SendNUIMessage({
        action = 'updateCounts',
        policeCount = jobCounts.police or 0,
        ambulanceCount = jobCounts.ambulance or 0,
        anwbCount = jobCounts.mechanic or 0,
        playerCount = jobCounts.totalPlayers or 0
    })
end)

RegisterNUICallback('closeMenu', function(data, cb)
    SetNuiFocus(false, false)
    cb('ok')
end)

Citizen.CreateThread(function()
    SetNuiFocus(false, false)
end)