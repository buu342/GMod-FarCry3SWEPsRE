/**************************************************************
                        Thrown Grenade
https://github.com/buu342/GMod-FarCry3SWEPsRE
**************************************************************/

AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.Fuse = 3
ENT.LastSoundTick = 0


/*-----------------------------
    Initialize
    Called when the entity is created.
-----------------------------*/

function ENT:Initialize()
    self:SetModel("models/weapons/FarCry3/w_grenade.mdl")

    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)

    local phys = self:GetPhysicsObject()

    if IsValid(phys) then
        phys:Wake()
    end

    self.FuseLeft = CurTime() + self.Fuse
end



/*-----------------------------
    PhysicsCollide
    Handles logic when the entity collides with something
    @Param The collision data
    @Param The physics object we collided with
-----------------------------*/

function ENT:PhysicsCollide(data, phys)

    -- Make grenade bounce sound if it hit something with enough speed
    if (data.HitSpeed:LengthSqr() > 32*32) then
        self:EmitSound("Grenade.ImpactHard")
    end

    -- Reduce bounce significantly
    local velocity = phys:GetVelocity()
    if (velocity.z > 0) then
        velocity.z = velocity.z*0.3
        phys:SetVelocity(velocity)
    end

end


/*-----------------------------
    Explode
    TODO
-----------------------------*/

function ENT:Explode()

    -- Create explosion damage
    local dmg = DamageInfo()
    dmg:SetDamage(100)
    dmg:SetDamageType(bit.bor(DMG_BLAST, DMG_AIRBOAT))
    dmg:SetAttacker(self.Owner)
    dmg:SetInflictor(self)
    dmg:SetDamagePosition(self:GetPos())
    dmg:SetDamageForce(self:GetForward() * 50000)
    util.BlastDamageInfo(dmg, self:GetPos(), 200)

    -- Particle effect
    local effectdata = EffectData()
    effectdata:SetOrigin(self:GetPos())
    util.Effect("Explosion", effectdata)
    
    -- Shake the world around us
    local shake = ents.Create("env_shake")
    shake:SetOwner(self.Owner)
    shake:SetPos(self:GetPos())
    shake:SetKeyValue("amplitude", "8")
    shake:SetKeyValue("radius", "200")
    shake:SetKeyValue("duration", "1.5")
    shake:SetKeyValue("frequency", "255")
    shake:SetKeyValue("spawnflags", "28")
    shake:Spawn()
    shake:Activate()
    shake:Fire("StartShake", "", 0)
    
    -- Leave a scorch around it
    local directions = {
        Vector(0, 0, -1),
        Vector(0, 0, 1),
        Vector(1, 0, 0),
        Vector(-1, 0, 0),
        Vector(0, 1, 0),
        Vector(0, -1, 0)
    }
    for _, dir in ipairs(directions) do
        local tr = util.TraceLine({
            start = self:GetPos(),
            endpos = self:GetPos() + dir*64,
            filter = self
        })
        if tr.Hit then
            util.Decal("Scorch", tr.HitPos + tr.HitNormal, tr.HitPos - tr.HitNormal, self)
        end
    end
    
    -- Remove ourselves
    self:Remove()
end

function ENT:Think()

    -- Alert nearby NPCs to the grenade
    sound.EmitHint(SOUND_DANGER, self:GetPos(), 512, 0.5, self)

    if (self.FuseLeft <= CurTime()) then
        self:Explode()
    end

    if (self.LastSoundTick == nil || math.floor(CurTime()/0.35) != self.LastSoundTick) then
        self:EmitSound("FarCry3/weapons/Grenade/active.wav", 60, 100, 1, CHAN_ITEM)
        self.LastSoundTick = math.floor(CurTime()/0.35)
    end

    self:NextThink(CurTime())
    return true
end