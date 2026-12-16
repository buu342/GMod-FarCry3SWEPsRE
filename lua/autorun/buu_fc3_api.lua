function BuuFC3_PlayerOwnsMod(ply, weapon, modname)
    return true
end

function BuuFC3_PlayerOwnsPaintJob(ply, weapon, paintname)
    return true
end

function BuuFC3_OpenCustomizationMenu(ply)
    if (CLIENT) then
        BuuFC3_CreateCustomizationMenu()
    else
        net.Start("BuuFC3_OpenCustomizationMenu")
        net.Send(ply)
    end
end

function BuuFC3_RefreshCustomizationMenu(ply)
    if (CLIENT) then
        BuuFC3_RefreshCustomizationMenu()
    else
        net.Start("BuuFC3_RefreshCustomizationMenu")
        net.Send(ply)
    end
end

if (SERVER) then
    util.AddNetworkString("BuuFC3_OpenCustomizationMenu")
    util.AddNetworkString("BuuFC3_RefreshCustomizationMenu")
end