/**************************************************************
                       RPG-7 Projectile
https://github.com/buu342/GMod-FarCry3SWEPsRE
**************************************************************/

-- Entity information
ENT.Type = "anim"
ENT.Name = "Rocket Projectile"


/*-----------------------------
    Draw
    Draws the entity
-----------------------------*/

function ENT:Draw()
    local attid = self:LookupAttachment("muzzle")
    local attachment = self:GetAttachment(attid)

    -- Draw the rocket
    self:DrawModel()
    
    -- Emit a muzzle effect
    if (!game.SinglePlayer() || !gui.IsGameUIVisible()) then
        local effectdata = EffectData()
        effectdata:SetOrigin(self:GetPos())
        effectdata:SetEntity(self)
        effectdata:SetAngles(attachment.Ang)
        effectdata:SetStart(self:GetPos())
        effectdata:SetNormal(self:GetAngles():Forward())
        effectdata:SetAttachment(attid)
        effectdata:SetScale(1)
        util.Effect("buu_fc3_rockettrail", effectdata, true, true)
    end
end