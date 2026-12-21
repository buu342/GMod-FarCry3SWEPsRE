/**************************************************************
                        Thrown Grenade
https://github.com/buu342/GMod-FarCry3SWEPsRE
**************************************************************/

-- Entity information
ENT.Type = "anim"
ENT.Name = "Thrown Grenade"

if (CLIENT) then
    killicon.Add("ent_buu_fc3_grenade_thrown", "VGUI/entities/killicons/weapon_buu_fc3_grenade", Color(255, 255, 255))
end

/*-----------------------------
    Draw
    Draws the entity
-----------------------------*/

function ENT:Draw()
    self:SetBodygroup(1, 1)
    self:SetBodygroup(2, 1)
    self:DrawModel()
end