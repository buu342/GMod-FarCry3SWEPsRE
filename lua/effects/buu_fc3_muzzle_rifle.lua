/*-----------------------------
    Init
    Initializes the effect
    @Param Effect data
-----------------------------*/

local FLAG_SPARKS    = 1
function EFFECT:Init(data)
    -- Initialize the effect with the effect data
    self:SetRenderMode(RENDERMODE_TRANSALPHA)
    local WeaponEnt = data:GetEntity()
    local Attachment = data:GetAttachment()
    local Scale = data:GetScale() or 1
    local Flags = data:GetFlags()
    
    -- Store some variables with our position and direction
    local Position
    local AtData = WeaponEnt:GetAttachment(Attachment)
    if (AtData) then
        Position = AtData.Pos
    else
        Position = data:GetOrigin()
    end
    local Forward = data:GetNormal()
    local Angle = Forward:Angle()
    local Right = Angle:Right()

    -- Ensure the weapon exists
    if (!IsValid(WeaponEnt) || WeaponEnt:GetOwner() == nil) then return end
    
    -- Create the muzzle effect itself
    local AddVel = Vector(0, 0, 0)
    if (WeaponEnt && WeaponEnt:GetOwner():IsPlayer()) then
        AddVel = WeaponEnt:GetOwner():GetVelocity()
    end
    local emitter = ParticleEmitter(Position)
    for i=1,2 do 
        local particle = emitter:Add("effects/farcry3/muzzle"..math.random(1, 8), Position)
        if (particle != nil) then
            particle:SetDieTime(math.Rand(0.05, 0.1))
            particle:SetStartAlpha(255)
            particle:SetEndAlpha(math.Rand(0, 255))
            particle:SetStartSize(math.Rand(1, 6)*Scale)
            particle:SetEndSize(math.Rand(5, 9)*Scale)
            particle:SetRoll(math.Rand(180, 480))
            particle:SetRollDelta(math.Rand(-1, 1))
            particle:SetAirResistance(160)
            particle:SetNextThink(CurTime())
            particle:SetThinkFunction(function(p)
                if (IsValid(WeaponEnt)) then
                    local data = WeaponEnt:GetAttachment(Attachment)
                    if data then
                        p:SetPos(data.Pos)
                    end
                end
                p:SetNextThink(CurTime())
            end)
        end
    end

    -- Create smoke from the muzzleflash
    for i=1,3 do 
        local particle = emitter:Add("particle/particle_smokegrenade", Position)
        if (particle != nil) then
            particle:SetVelocity(Vector(math.random(-20,20),math.random(-20,20),math.random(-20,20)))
            particle:SetDieTime(math.Rand(0.5,1))
            particle:SetStartAlpha(math.Rand(50,155))
            particle:SetStartSize(math.random(0.5,1)*i*Scale)
            particle:SetEndSize(math.Rand(2,3)*i)
            particle:SetRoll(math.Rand(180,480))
            particle:SetRollDelta(math.Rand(-1,1))
            particle:SetColor(200,200,200)
            particle:SetAirResistance(140)
        end
    end

    -- Heat refraction
    if (GetConVar("cl_buu_fc3_heatwave"):GetBool()) then
        for i=1,3 do 
            local particle = emitter:Add("effects/farcry3/refract", Position)
            if (particle != nil) then
                particle:SetVelocity(Vector(math.random(-20,20),math.random(-20,20),math.random(-20,20)))
                particle:SetDieTime(math.Rand(0.1,0.5))
                particle:SetStartAlpha(math.Rand(50,155))
                particle:SetStartSize(math.random(0.5,1)*i*Scale)
                particle:SetEndSize(math.Rand(2,3)*i)
                particle:SetRoll(math.Rand(180,480))
                particle:SetRollDelta(math.Rand(-1,1))
                particle:SetColor(200,200,200)
                particle:SetAirResistance(140)
            end
        end
    end

    if (bit.band(Flags, FLAG_SPARKS)) then
        local sparkcount = math.random(2, 5)
        for i = 1, 4 do
            local particle = emitter:Add("effects/farcry3/spark"..math.random(1, 4), Position)
            if (particle != nil) then
                local velocity = Vector(
                    math.Rand(-30, 30),
                    math.Rand(-30, 30),
                    math.Rand(-20, 120)
                )
                local roll = math.deg(math.atan2(velocity.y, velocity.x))
                particle:SetVelocity(velocity + AddVel)
                particle:SetLifeTime(0)
                particle:SetStartLength(math.Rand(2, 5))
                particle:SetDieTime(math.Rand(0.1, 0.2))
                particle:SetStartSize(math.Rand(0.3, 1)*(Scale/2))
                particle:SetEndSize(0)
                particle:SetColor(255, 200, 100)
                particle:SetGravity(Vector(0, 0, -600))
                particle:SetCollide(true)
                particle:SetBounce(0.5)
                particle:SetThinkFunction(function(p)
                    local velocity = p:GetVelocity()
                    p:SetNextThink(CurTime())
                end)
            end
        end
    end
    
    -- Kill the emitter
    emitter:Finish()
end


/*-----------------------------
    Think
    Handles effect logic every tick
    @Return Whether the effect should live
-----------------------------*/

function EFFECT:Think()
    return false
end


/*-----------------------------
    Render
    Renders the effect
-----------------------------*/

function EFFECT:Render()
end