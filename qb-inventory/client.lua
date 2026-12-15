-- qb-inventory compat shim (client). qb scripts that still call qb-inventory on the client get answers from pdd_inventory's
-- read-only mirror (client/mirror.lua). Do not put logic here.

local function count(name)
    local ok, n = pcall(function() return exports.pdd_inventory:Search('count', name) end)
    return ok and tonumber(n) or 0
end

exports('HasItem', function(items, amount)
    amount = tonumber(amount) or 1
    if type(items) == 'string' then return count(items) >= amount end
    if type(items) == 'table' then
        for k, v in pairs(items) do
            local name, need
            if type(k) == 'string' then name, need = k, tonumber(v) or amount else name, need = v, amount end
            if count(name) < need then return false end
        end
        return true
    end
    return false
end)

exports('GetItemCount', function(name) return count(name) end)

-- qb-inventory shows an item box when something is added or removed; pdd_inventory has its own toasts, so these are no-ops.
RegisterNetEvent('qb-inventory:client:ItemBox', function() end)
RegisterNetEvent('inventory:client:ItemBox', function() end)
