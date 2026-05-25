Citizen.CreateThread(function()
    while true do
        Citizen.Wait(250)

        local playerPed = PlayerPedId()

        if DoesEntityExist(playerPed) then
            local rawHealth = GetEntityHealth(playerPed)
            local health = rawHealth - 100
            if health < 0 then health = 0 end
            if health > 100 then health = 100 end

            local armor = GetPedArmour(playerPed)
            if armor < 0 then armor = 0 end
            if armor > 100 then armor = 100 end

            local ammo = 0
            local currentWeapon = GetSelectedPedWeapon(playerPed)

            if currentWeapon and currentWeapon ~= GetHashKey("WEAPON_UNARMED") then
                local _, ammoInClip = GetAmmoInPedWeapon(playerPed, currentWeapon)
                ammo = ammoInClip
                if ammo == 0 or ammo == nil then
                    ammo = GetAmmoInPedWeapon(playerPed, currentWeapon)
                end
            else
                ammo = 0
            end

            SendNUIMessage({
                action = "update",
                health = health,
                armor = armor,
                ammo = ammo
            })
        end
    end
end)

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)

        local playerPed = PlayerPedId()
        if IsPedShooting(playerPed) then
            local currentWeapon = GetSelectedPedWeapon(playerPed)
            if currentWeapon and currentWeapon ~= GetHashKey("WEAPON_UNARMED") then
                local _, ammoInClip = GetAmmoInPedWeapon(playerPed, currentWeapon)
                local ammo = ammoInClip

                if ammo == 0 or ammo == nil then
                    ammo = GetAmmoInPedWeapon(playerPed, currentWeapon)
                end

                SendNUIMessage({
                    action = "update_ammo",
                    ammo = ammo
                })
            end
            Citizen.Wait(50)
        end
    end
end)

RegisterCommand('arm', function()
    local playerPed = PlayerPedId()
    if DoesEntityExist(playerPed) then
        SetPedArmour(playerPed, 90)
    end
end, false)

SatNav = {
    ["NONE"] = {icon = 0},
    ["UP"] = {icon = 1},
    ["DOWN"] = {icon = 2},
    ["LEFT"] = {icon = 3},
    ["RIGHT"] = {icon = 4},
    ["EXIT_LEFT"] = {icon = 5},
    ["EXIT_RIGHT"] = {icon = 6},
    ["UP_LEFT"] = {icon = 7},
    ["UP_RIGHT"] = {icon = 8},
    ["MERGE_RIGHT"] = {icon = 9},
    ["MERGE_LEFT"] = {icon = 10},
    ["UTURN"] = {icon = 11},
}

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        HideHudComponentThisFrame(3)
        HideHudComponentThisFrame(4)
    end
end)
