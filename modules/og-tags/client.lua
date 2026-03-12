-- ox_inventory/modules/gangfooter/client.lua
-- Gang Footer NUI callback handlers

if GetResourceState('og-gangwar') ~= 'started' then
    return -- Only load if og-gangwar is running
end

local function sendConfigToNUI(config)
    -- SendNUIMessage is a native function, not an export
    SendNUIMessage({
        action = 'setGangFooterConfig',
        data = config
    })
end

-- NUI Callback: Request gang footer config
RegisterNUICallback('og-gangwar:requestGangFooterConfig', function(data, cb)
    -- Request config from og-gangwar
    if GetResourceState('og-gangwar') == 'started' then
        local config = exports['og-gangwar']:GetGangFooterConfig()
        if config then
            sendConfigToNUI(config)
        end
    end
    cb('ok')
end)

-- NUI Callback: Close inventory (handle from the gangfooter component)
RegisterNUICallback('ox_inventory:closeInventory', function(data, cb)
    -- Close the ox_inventory
    exports.ox_inventory:closeInventory()
    cb('ok')
end)

-- NUI Callback: View Rankings
RegisterNUICallback('gangwar:viewRankings', function(data, cb)
    if GetResourceState('og-gangwar') == 'started' then
        -- Close inventory first
        exports.ox_inventory:closeInventory()
        -- Small delay to ensure inventory closes
        Wait(100)
        -- Trigger the leaderboard event
        TriggerEvent('og-gangwar:client:openLeaderboard')
    end
    cb('ok')
end)

-- NUI Callback: Open Tag Sack  
RegisterNUICallback('gangwar:openTagSack', function(data, cb)
    if GetResourceState('og-gangwar') == 'started' then
        -- Close inventory first
        exports.ox_inventory:closeInventory()
        -- Small delay to ensure inventory closes
        Wait(100)
        -- Trigger server event to open tag bag (target if provided, otherwise self)
        local targetServerId = tonumber(data and data.targetServerId) or GetPlayerServerId(PlayerId())
        TriggerServerEvent('og-gangwar:server:opentagbag', targetServerId)
    end
    cb('ok')
end)

-- Listen for config updates from og-gangwar
RegisterNetEvent('og-gangwar:updateGangFooterUI', function(config)
    sendConfigToNUI(config)
end)

-- Update config when inventory opens
AddEventHandler('ox_inventory:openInventory', function()
    if GetResourceState('og-gangwar') == 'started' then
        local config = exports['og-gangwar']:GetGangFooterConfig()
        if config then
            sendConfigToNUI(config)
        end
    end
end)