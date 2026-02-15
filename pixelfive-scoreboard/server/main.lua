ESX = exports['es_extended']:getSharedObject()

local jobCounts = {
    police = 0,
    ambulance = 0,
    mechanic = 0,
    totalPlayers = 0
}

local function updateJobCounts()
    local players = ESX.GetExtendedPlayers()
    local counts = { police = 0, ambulance = 0, mechanic = 0 }
    local playerCount = 0

    for _, player in pairs(players) do
        playerCount = playerCount + 1
        if player.job.name == 'police' then
            counts.police = counts.police + 1
        elseif player.job.name == 'ambulance' then
            counts.ambulance = counts.ambulance + 1
        elseif player.job.name == 'mechanic' then
            counts.mechanic = counts.mechanic + 1
        end
    end

    jobCounts.police = counts.police
    jobCounts.ambulance = counts.ambulance
    jobCounts.mechanic = counts.mechanic
    jobCounts.totalPlayers = playerCount

    TriggerClientEvent('pixelflivedeflopper:statusmenu:updateCounts', -1, jobCounts)
end

RegisterNetEvent('pixelflivedeflopper:statusmenu:requestCounts', function()
    local src = source
    TriggerClientEvent('pixelflivedeflopper:statusmenu:sendCounts', src, jobCounts)
end)

AddEventHandler('playerDropped', function()
    Wait(1000)
    updateJobCounts()
end)

RegisterNetEvent('pixelflivedeflopper:statusmenu:setJobCustom', function(jobName)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if xPlayer then
        xPlayer.setJob(jobName, xPlayer.job.grade)
        updateJobCounts()
    end
end)

RegisterNetEvent('pixelflivedeflopper:statusmenu:playerLoaded', function()
    updateJobCounts()
end)

Citizen.CreateThread(function()
    updateJobCounts()
end)