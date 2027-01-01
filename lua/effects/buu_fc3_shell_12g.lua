local VMTIME   = 0.7
local LIFETIME = 5
local FADETIME = 1
local MODEL = "models/effects/farcry3/casing_12g.mdl"


/*-----------------------------
    Init
    Initializes the effect
    @Param Effect data
-----------------------------*/

function EFFECT:Init(data)

    local weapon = data:GetEntity()
    local plyvel = Vector(0, 0, 0)
    if (IsValid(weapon:GetOwner())) then
        plyvel = weapon:GetOwner():GetVelocity()
    end

    -- Generate some smoke from the ejection port
    local correctorigin = data:GetOrigin()
    if (weapon:ViewModelIndex() != nil) then -- Bodge fix for viewmodel position shenanigans
        correctorigin = weapon:GetOwner():GetViewModel():GetAttachment(2).Pos
    end
    local emitter = ParticleEmitter(correctorigin)
    if (IsValid(emitter)) then
        for i = 1, 5 do
            local mat = string.format("particle/particle_smokegrenade")
            local particle = emitter:Add(mat, correctorigin + VectorRand()*0.5)
            if (particle) then
                particle:SetStartAlpha(math.random(30, 45))
                particle:SetEndAlpha(0)
                particle:SetStartSize(math.Rand(0.3, 0.5))
                particle:SetEndSize(math.Rand(1.0, 2.5))
                particle:SetDieTime(math.Rand(0.3, 0.5)*2*i)
                particle:SetRoll(math.Rand(-180, 180))
                particle:SetRollDelta(math.Rand(-1.5, 1.5))
                local vel = data:GetAngles():Forward() * math.random(5, 10) + 
                            data:GetAngles():Right() * math.Rand(-2, 2) +
                            data:GetAngles():Up() * math.Rand(4, 8) +
                            plyvel
                particle:SetVelocity(vel)
                particle:SetGravity(Vector(0, 0, 12))
                particle:SetAirResistance(70)
                particle:SetColor(240, 240, 240)
            end
        end
        emitter:Finish()
    end

    -- Create the bullet model
    local weaponang = data:GetEntity():GetAngles()
    self.Ent = ClientsideModel(MODEL, RENDERGROUP_VIEWMODEL_TRANSLUCENT)
    if (!IsValid(self.Ent)) then return end
    self.Ent:SetPos(data:GetOrigin())
    self.Ent:SetAngles(weaponang)
    self.Ent:PhysicsInit(SOLID_VPHYSICS)
    self.Ent:SetMoveType(MOVETYPE_VPHYSICS)
    self.Ent:SetSolid(SOLID_VPHYSICS)
    self.Ent:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
    self.Ent:AddEffects(EF_NOSHADOW)
    if (weapon:ViewModelIndex() != nil) then
        self.Ent:SetNoDraw(true)
    end
    self.WorldVisibleTime = CurTime() + VMTIME

    -- Set the velocity on the shell
    local phys = self.Ent:GetPhysicsObject()
    if (IsValid(phys)) then
        phys:Wake()
        phys:SetMaterial("Gmod_Silent")
        local dir = data:GetAngles():Forward() * math.random(60, 100) + 
                    data:GetAngles():Right() * math.random(-10, 10) + 
                    data:GetAngles():Up() * math.random(10, 20)
        phys:SetVelocity(dir + plyvel)
        phys:AddAngleVelocity(VectorRand() * 500)
    end

    -- Make the shell bounce
    self.Ent:AddCallback("PhysicsCollide", function(ent, colData)
        local phys = colData.PhysObject
        if (IsValid(phys) and colData.Speed > 25) then
            local lastvel = colData.OurOldVelocity
            local normal = colData.HitNormal
            
            -- Ensure the normal points away from the surface we hit
            if (lastvel:Dot(normal) > 0) then
                normal = -normal
            end

            -- Reduce the velocity with every bounce
            local bounce = (lastvel - 2 * lastvel:Dot(normal) * normal) * 0.65

            -- Apply on the next tick so VPhysics doesn't overwrite it
            timer.Simple(0, function()
                if (!IsValid(ent)) then return end
                local phys = ent:GetPhysicsObject()
                if (IsValid(phys)) then
                    phys:Wake()
                    phys:SetVelocity(bounce)
                    phys:AddAngleVelocity(VectorRand() * 400)
                end
            end)
        end

        -- Bullet casing bounce sound
        if (colData.Speed > 40 and (!ent.NextSound or CurTime() > ent.NextSound)) then
            ent.NextSound = CurTime() + 0.15
            ent:EmitSound("Bounce.ShotgunShell", 55)
        end
    end)

    -- Create the viewmodel casing
    if (weapon:ViewModelIndex() != nil) then
        self.VMCasing = ClientsideModel(MODEL, RENDERGROUP_OPAQUE)
        if (!IsValid(self.VMCasing)) then return end
        self.VMCasing:SetNoDraw(true)
        self.VMCasing:SetPos(data:GetOrigin())
        self.VMCasing:SetAngles(weaponang)
        table.insert(FC3EjectedVMCasings, {
            Ent = self.VMCasing,
            PhysicsEnt = self.Ent,
            DieTime = CurTime() + VMTIME
        })
    end

    self.LifeTime = LIFETIME
    self.FadeDuration = FADETIME
    self.DieTime = CurTime() + self.LifeTime
end


/*-----------------------------
    Think
    Handles effect logic every tick
    @Return Whether the effect should live
-----------------------------*/

function EFFECT:Think()
    if !IsValid(self.Ent) then return false end

    local time = self.DieTime - CurTime()

    if (time <= 0) then
        SafeRemoveEntity(self.Ent)
        return false
    end

    if (CurTime() >= self.WorldVisibleTime) then
        self.Ent:SetNoDraw(false)
    end

    if (time < self.FadeDuration) then
        if (!self.Fading) then
            self.Fading = true
            self.Ent:SetRenderMode(RENDERMODE_TRANSCOLOR)
        end

        local alpha = math.Clamp((time/self.FadeDuration)*255, 0, 255)
        self.Ent:SetColor(Color(255, 255, 255, alpha))
    end

    return true
end


/*-----------------------------
    Render
    Renders the effect
-----------------------------*/

function EFFECT:Render()
end