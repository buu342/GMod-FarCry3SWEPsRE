matproxy.Add({
    name = "FC3_ScopeGlow",

    init = function(self, mat, values)
        self.OriginalCol = mat:GetVector(values.result)
        self.OriginalCol2 = mat:GetFloat(values.result2)
        self.Result = values.result
        self.Result2 = values.result2
    end,

    bind = function(self, mat, ent)
        if  (!IsValid(ent) || !IsValid(ent:GetOwner()) || !IsValid(ent:GetOwner():GetActiveWeapon()) || !ent:GetOwner():GetActiveWeapon().IsBuu342FC3SWEP) then return end

        local wep = ent:GetOwner():GetActiveWeapon()
        if (wep.TimeToScope == nil) then
            wep.TimeToScope = 0
        end
        if (wep.TimeToScope == 0) then
            if (self.OriginalCol) then
                mat:SetVector(self.Result, self.OriginalCol)
            end
            if (self.OriginalCol2) then
                mat:SetFloat(self.Result2, self.OriginalCol2)
            end
        else
            local transtime = 0
            if (wep.Sniper) then
                transtime = (wep:GetBuu_TimeToScope() - UnPredictedCurTime())/wep.IronScopeSpeed
            else
                transtime = (wep:GetBuu_TimeToScope() - UnPredictedCurTime())/wep.IronsightSpeed
                
            end
            if (self.OriginalCol) then
                mat:SetVector(self.Result, LerpVector(1 - transtime, self.OriginalCol, Vector(0, 0, 0)))
            end
            if (self.OriginalCol2) then
                mat:SetFloat(self.Result2,  Lerp(1 - transtime, self.OriginalCol2, 0))
            end
        end
    end
})

local function GetViewPunchScreenOffset()
    local punch = LocalPlayer():GetViewPunchAngles()
    local fov = LocalPlayer():GetFOV()
    local fovRad = math.rad(fov)
    local pixelsPerRadian = ScrH() / (2 * math.tan(fovRad * 0.5))
    local x = -math.tan(math.rad(punch.y)) * pixelsPerRadian
    local y =  math.tan(math.rad(punch.p)) * pixelsPerRadian
    return x, y
end

hook.Add("PostDrawViewModel", "FC3_ScopeParallaxDot", function(vm, ply, wep)

    local ply = LocalPlayer()
    local wep = ply:GetActiveWeapon()

    if (IsValid(wep) && wep.IsBuu342FC3SWEP) then

        local debugScope = false

        if ( wep:GetBuu_Ironsights() && wep.IronParallaxDot_Mat)then

            -- Calculate scope position
            local vm = ply:GetViewModel()
            if (!IsValid(vm)) then return end
            local bone = vm:LookupBone("ATTACH_SCOPE")
            if (!bone) then return end
            local bonePos, boneAng = vm:GetBonePosition(bone)
            local worldPos = LocalToWorld(
                wep.IronParallaxDot_ScopePos,
                angle_zero,
                bonePos,
                boneAng
            )

            -- Enable stencil
            render.ClearStencil()
            render.SetStencilEnable(true)
            render.SetStencilWriteMask(255)
            render.SetStencilTestMask(255)
            render.SetStencilReferenceValue(1)
            render.SetStencilCompareFunction(STENCIL_ALWAYS)
            render.SetStencilPassOperation(STENCIL_REPLACE)
            render.SetStencilFailOperation(STENCIL_KEEP)
            render.SetStencilZFailOperation(STENCIL_KEEP)

            -- Write scope geometry to stencil
            render.OverrideColorWriteEnable(true, false)
            render.OverrideDepthEnable(true, false)
            render.SetColorMaterial()
            if (!wep.IronParallaxDot_ScopeBox) then
                render.DrawSphere(
                    worldPos,
                    wep.IronParallaxDot_ScopeSize,
                    24,
                    24,
                    color_white
                )
            else
                render.DrawBox(
                    worldPos,
                    boneAng,
                    Vector(-1, -1, -1)*wep.IronParallaxDot_ScopeBox*wep.IronParallaxDot_ScopeSize,
                    Vector(1, 1, 1)*wep.IronParallaxDot_ScopeBox*wep.IronParallaxDot_ScopeSize,
                    color_white
                )
            end
            render.OverrideColorWriteEnable(false)
            render.OverrideDepthEnable(false, false)

            -- Only render where stencil equals 1
            render.SetStencilCompareFunction(STENCIL_EQUAL)
            render.SetStencilPassOperation(STENCIL_KEEP)
            render.SetStencilFailOperation(STENCIL_KEEP)
            render.SetStencilZFailOperation(STENCIL_KEEP)

            -- Calculate the screen billboard position
            local size = wep.IronParallaxDot_DotSize
            local punchx, punchy = GetViewPunchScreenOffset()
            local ang = EyeAngles()
            local x = (-size)*(ScrW()/1920)/2 - math.Clamp(punchx, -10, 10)*2
            local y = (-size)*(ScrH()/1080)/2 - math.Clamp(punchy, -4, 4)*2

            -- Convert screen-space offsets into world-space offsets
            local distance = 20
            local pos = EyePos()
                + ang:Forward()*distance
                + ang:Right()*(x*0.01)
                - ang:Up()*(y*0.01)

            -- Draw VertexLitGeneric billboard
            render.SetMaterial(wep.IronParallaxDot_Mat)
            render.DrawQuadEasy(
                EyePos() + EyeAngles():Forward()*20,
                -EyeAngles():Forward(),
                size*(ScrW()/1920)*0.007,
                size*(ScrH()/1080)*0.007,
                color_white,
                180
            )
            -- Disable stencil
            render.SetStencilEnable(false)
            render.OverrideColorWriteEnable(false)
            render.OverrideDepthEnable(false, false)

            -- Debug visualization
            if (debugScope) then
                render.SetColorMaterial()
                if (!wep.IronParallaxDot_ScopeBox) then
                    render.DrawSphere(
                        worldPos,
                        wep.IronParallaxDot_ScopeSize,
                        24,
                        24,
                        color_white
                    )
                else
                    render.DrawBox(
                        worldPos,
                        boneAng,
                        Vector(-1, -1, -1)*wep.IronParallaxDot_ScopeBox*wep.IronParallaxDot_ScopeSize,
                        Vector(1, 1, 1)*wep.IronParallaxDot_ScopeBox*wep.IronParallaxDot_ScopeSize,
                        color_white
                    )
                end
            end
        end
    end
end)