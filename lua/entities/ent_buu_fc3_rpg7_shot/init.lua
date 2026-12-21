/**************************************************************
                       RPG-7 Projectile
https://github.com/buu342/GMod-FarCry3SWEPsRE
**************************************************************/

AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.StartSounds = {Sound("FarCry3/weapons/RPG7/rocket1.wav"), Sound("FarCry3/weapons/RPG7/rocket2.wav")}


/*-----------------------------
    Initialize
    Called when the entity is created.
-----------------------------*/

function ENT:Initialize()

    -- Initialize the model and physics
    self:SetModel("models/weapons/farcry3/w_rpg7_rocket.mdl")
    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)
    self:DrawShadow(false)
    
    -- Wake up the physics
    local phys = self:GetPhysicsObject()
    if (phys:IsValid()) then
        phys:Wake()
        phys:EnableGravity(false)
        phys:SetBuoyancyRatio(0)
    end
    
    -- Emit a rocket flying sound
    EmitSound(self.StartSounds[math.random(1, #self.StartSounds)], self:GetPos(), 0, CHAN_AUTO, 1, SNDLVL_140dB)
end


/*-----------------------------
    PhysicsCollide
    Handles logic when the entity collides with something
    @Param The collision data
    @Param The physics object we collided with
-----------------------------*/

function ENT:PhysicsCollide(data, collider)
    
    -- Correct for any invalid entities
    if (!IsValid(self.Inflictor)) then self.Inflictor = self end
    if (!IsValid(self.Owner)) then self.Owner = self end

    if self.Exploded then return end

    -- Don't collide with the owner
    if data.HitEntity == self.Owner then return end

    if (!data.HitSky) then
        self:Explode(data.HitPos, data.HitNormal, data.HitEntity)
    else
        self:Remove()
    end
end


/*-----------------------------
    Explode
    TODO
-----------------------------*/

function ENT:Explode(hitpos, hitnormal)

    -- Create explosion damage
    local dmg = DamageInfo()
    dmg:SetDamage(200)
    dmg:SetMaxDamage(200)
    dmg:SetDamageType(bit.bor(DMG_BLAST, DMG_AIRBOAT))
    dmg:SetAttacker(self.Owner)
    dmg:SetInflictor(self.Inflictor)
    dmg:SetDamagePosition(hitpos)
    dmg:SetDamageForce(self:GetForward() * 50000)
    util.BlastDamageInfo(dmg, self:GetPos(), 300)

    -- Particle effect
    local effectdata = EffectData()
    effectdata:SetOrigin(hitpos)
    util.Effect("Explosion", effectdata)
    
    -- Shake the world around us
    local shake = ents.Create("env_shake")
    shake:SetOwner(self.Owner)
    shake:SetPos(hitpos)
    shake:SetKeyValue("amplitude", "16")
    shake:SetKeyValue("radius", "300")
    shake:SetKeyValue("duration", "2.5")
    shake:SetKeyValue("frequency", "255")
    shake:SetKeyValue("spawnflags", "28")
    shake:Spawn()
    shake:Activate()
    shake:Fire("StartShake", "", 0)
    
    -- Leave a scorch on the floor
    local todecal1 = hitpos + hitnormal 
    local todecal2 = hitpos - hitnormal 
    util.Decal("Scorch", todecal1, todecal2)
    
    -- Remove ourselves
    self:Remove()
end

function ENT:Think()

    -- Combine gunships don't have proper collision detection so I need to perform a trace to check I collided with one
    if (self.Exploded) then return end
    local phys = self:GetPhysicsObject()
    if (!IsValid(phys)) then return end
    local velocity = phys:GetVelocity()
    if (velocity:LengthSqr() > 0) then
        local startPos = self:GetPos()
        local endPos = startPos + velocity*engine.TickInterval()
        local trace = util.TraceHull({
            start = startPos,
            endpos = endPos,
            mins = Vector(-8, -8, -8),
            maxs = Vector(8, 8, 8),
            filter = {self, self.Owner},
            mask = MASK_SHOT
        })
        if (trace.Hit && IsValid(trace.Entity)) then
            if (trace.Entity:GetClass() == "npc_combinegunship" || trace.Entity:GetClass() == "npc_strider") then
                self:Explode(trace.HitPos, trace.HitNormal, trace.Entity)
                return
            elseif (!trace.HitSky) then
                self:Remove()
                return
            end
        end
    end

    -- Alert nearby NPCs to the incoming rocket
    sound.EmitHint(SOUND_DANGER, self:GetPos(), 512, 0.5, self)

    self:NextThink(CurTime())
    return true
end


/*-----------------------------
    DisableFC3_RocketPhysicsDamage
    Disables physics damage from the entity
-----------------------------*/

local function DisableFC3_RocketPhysicsDamage(ent, dmginfo)
    if IsValid(dmginfo:GetInflictor()) && (dmginfo:GetInflictor():GetClass() == "ent_buu_fc3_rpg7_shot" || dmginfo:GetInflictor().Base == "ent_buu_fc3_rpg7_shot") then
        dmginfo:SetDamage(0)
    end
end
hook.Add("EntityTakeDamage", "DisableFC3_RocketPhysicsDamage", DisableFC3_RocketPhysicsDamage)
