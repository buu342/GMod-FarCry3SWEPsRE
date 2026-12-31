local Mat_AmmoBar = Material("vgui/hud/FarCry3/ammobar")
local Mat_GrenadeIcon = Material("vgui/entities/killicons/weapon_buu_fc3_grenade")
function FC3HUD()
    if (GetConVar("cl_buu_fc3_hud"):GetBool()) then
        local ply = LocalPlayer()
        if IsValid(ply) && ply:Alive() && IsValid(ply:GetActiveWeapon()) && ply:GetActiveWeapon().IsBuu342FC3SWEP then
            local wep = ply:GetActiveWeapon()
            local clipsize = wep:GetMaxClip1()
            local clipleft = wep:Clip1()
            local ammoleft = ply:GetAmmoCount(wep:GetPrimaryAmmoType())
            local maxbullets = 50
            local wratio = (ScrW()/1920)
            local hratio = (ScrH()/1080)

            local startx = ScrW()-46
            local starty = ScrH()-78
            local ammobarw = 128*1.8
            local ammobarh = 32*1.5

            surface.SetDrawColor(255, 255, 255, 255)
            surface.SetMaterial(Mat_AmmoBar)
            surface.DrawTexturedRect(startx-ammobarw, starty, ammobarw, ammobarh)

            local textw = 0
            surface.SetFont("DermaLarge")
            if (ammoleft != 0) then
                textw, _ = surface.GetTextSize(ammoleft)
                draw.SimpleTextOutlined(ammoleft, "DermaLarge", startx - 16, starty + 11, Color(255, 255, 255, 255), TEXT_ALIGN_RIGHT, 0, 1, Color(0, 0, 0, 255))
            end

            if clipsize != -1 then
                if (wep.HUDAmmoCountMat == nil) then
                    local backcol = Color(0, 0, 0, 200)
                    local emptycol = Color(55, 55, 55, 200)
                    local ammocol = Color(240, 240, 240, 200)
                    local w = 8
                    local h = 26
                    local y = starty + 13.5
                    if (clipsize < maxbullets) then
                        for i=0, clipsize-1 do
                            local x = startx - 30 - textw - i*(w-1)

                            surface.SetDrawColor(backcol)
                            surface.DrawRect(x, y, w, h)
                            surface.SetDrawColor(emptycol)
                            surface.DrawRect(x+1, y+1, w-2, h-2)

                            if (clipleft == 0) then
                                ammocol = Color(240, 0, 0, math.max(0, 150*math.sin((CurTime()%5*math.pi)*2)))
                            elseif (i > clipleft-1) then
                                ammocol = Color(0, 0, 0, 0)
                            elseif (clipleft < clipsize/4) then
                                ammocol = Color(240, 0, 0, math.max(0, 150*math.sin((CurTime()%4*math.pi)*4)))
                            end

                            surface.SetDrawColor(ammocol)
                            surface.DrawRect(x+1, y+1, w-2, h-2)
                        end
                    else
                        local x = startx - 30 - textw - 28*(w-1)
                        w = 200

                        if (clipleft < clipsize/4) then
                            ammocol = Color(240, 0, 0, math.max(0, 150*math.sin((CurTime()%4*math.pi)*4)))
                        end

                        surface.SetDrawColor(backcol)
                        surface.DrawRect(x, y, w, h)
                        surface.SetDrawColor(emptycol)
                        surface.DrawRect(x+1, y+1, w-2, h-2)

                        if (clipleft > 0) then
                            surface.SetDrawColor(ammocol)
                            surface.DrawRect(x+1 + math.Round(w*(1-(clipleft/clipsize))), y+1, math.Round(w*(clipleft/clipsize))-2, h-2)
                        else
                            ammocol = Color(240, 0, 0, math.max(0, 150*math.sin((CurTime()%5*math.pi)*2)))
                            surface.SetDrawColor(ammocol)   
                            surface.DrawRect(x+1, y+1, w-2, h-2)
                        end
                    end
                else
                    local w, h = surface.GetTextureSize(surface.GetTextureID(wep.HUDAmmoCount))
                    local startx = ScrW()-135*wratio
                    local starty = ScrH()-60*hratio
                    for i=0, clipsize-1 do
                        surface.SetDrawColor(255, 255, 255, 255)
                        surface.SetMaterial(wep.HUDAmmoCountBackMat)
                        surface.DrawTexturedRect(startx - w*wratio*i - textw, starty, w*wratio, h*hratio)
                        if (clipleft == 0) then
                            surface.SetDrawColor(240, 0, 0, math.max(0, 150*math.sin((CurTime()%4*math.pi)*2)))
                            surface.SetMaterial(wep.HUDAmmoCountMat)
                            surface.DrawTexturedRect(startx - w*wratio*i - textw, starty, w*wratio, h*hratio)
                        elseif (i <= clipleft-1) then
                            surface.SetDrawColor(255, 255, 255, 255)
                            surface.SetMaterial(wep.HUDAmmoCountMat)
                            surface.DrawTexturedRect(startx - w*wratio*i - textw, starty, w*wratio, h*hratio)
                        end
                    end
                end
            end

            surface.SetFont("DermaLarge")
            ammoleft = ply:GetAmmoCount("Grenade")
            textw, texth = surface.GetTextSize(ammoleft)
            draw.SimpleTextOutlined(ammoleft, "DermaLarge", startx - 16, starty - 34*hratio, Color(255, 255, 255, 255), TEXT_ALIGN_RIGHT, 0, 1, Color(0, 0, 0, 255))
            surface.SetDrawColor(255, 255, 255, 255)
            surface.SetMaterial(Mat_GrenadeIcon)
            surface.DrawTexturedRect(startx - 60*wratio - textw, starty - 43*hratio, 33*wratio, 50*hratio)
        end
    end
end
hook.Add("HUDPaint", "BuuFC3_DrawHUD", FC3HUD)
 
function FC3HUD_HideHL2HUD(name)
    if (GetConVar("cl_buu_fc3_hud"):GetBool()) then
        if IsValid(LocalPlayer()) && LocalPlayer():Alive() && IsValid(LocalPlayer():GetActiveWeapon()) && LocalPlayer():GetActiveWeapon().IsBuu342FC3SWEP then
            if ( name == "CHudAmmo" ) then return false end
            if ( name == "CHudSecondaryAmmo" ) then return false end
        end
        return true
    end
end
hook.Add("HUDShouldDraw", "BuuFC3_HideHL2HUD", FC3HUD_HideHL2HUD)