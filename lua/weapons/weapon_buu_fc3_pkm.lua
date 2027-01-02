AddCSLuaFile()
DEFINE_BASECLASS("weapon_buu_fc3_base")
CLASSNAME = "weapon_buu_fc3_pkm"

SWEP.PrintName   = "PKM"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "LMGs"
SWEP.Purpose     = "The PKM is a powerful, light-machinegun with solid accuracy and range. It carries a massive 100-round box of ammo, but takes time to reload."

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 3
SWEP.SlotPos = 1

SWEP.ViewModel  = "models/weapons/FarCry3/c_pkm.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_pkm.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "smg"
SWEP.ViewModelFOV = 35

SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/PKM/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/PKM/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/PKM/exterior/shoot-03.wav"),
    Sound("^FarCry3/weapons/PKM/exterior/shoot-04.wav"),
    Sound("^FarCry3/weapons/PKM/exterior/shoot-05.wav"),
    Sound("^FarCry3/weapons/PKM/exterior/shoot-06.wav"),
    Sound("^FarCry3/weapons/PKM/exterior/shoot-07.wav"),
    Sound("^FarCry3/weapons/PKM/exterior/shoot-08.wav"),
    Sound("^FarCry3/weapons/PKM/exterior/shoot-09.wav"),
    Sound("^FarCry3/weapons/PKM/exterior/shoot-10.wav"),
    Sound("^FarCry3/weapons/PKM/exterior/shoot-11.wav"),
    Sound("^FarCry3/weapons/PKM/exterior/shoot-12.wav"),
    Sound("^FarCry3/weapons/PKM/exterior/shoot-13.wav"),
    Sound("^FarCry3/weapons/PKM/exterior/shoot-14.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/PKM/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/PKM/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/PKM/interior/shoot-03.wav"),
    Sound("^FarCry3/weapons/PKM/interior/shoot-04.wav"),
    Sound("^FarCry3/weapons/PKM/interior/shoot-05.wav"),
    Sound("^FarCry3/weapons/PKM/interior/shoot-06.wav"),
    Sound("^FarCry3/weapons/PKM/interior/shoot-07.wav"),
    Sound("^FarCry3/weapons/PKM/interior/shoot-08.wav"),
    Sound("^FarCry3/weapons/PKM/interior/shoot-09.wav"),
    Sound("^FarCry3/weapons/PKM/interior/shoot-10.wav"),
    Sound("^FarCry3/weapons/PKM/interior/shoot-11.wav"),
    Sound("^FarCry3/weapons/PKM/interior/shoot-12.wav"),
    Sound("^FarCry3/weapons/PKM/interior/shoot-13.wav"),
    Sound("^FarCry3/weapons/PKM/interior/shoot-14.wav")
}
SWEP.Primary.Recoil      = 0.9
SWEP.Primary.Damage      = 40
SWEP.Primary.NumShots    = 1
SWEP.Primary.Cone        = 0.03
SWEP.Primary.ClipSize    = 100
SWEP.Primary.Delay       = 0.07
SWEP.Primary.DefaultClip = 200
SWEP.Primary.Automatic   = true
SWEP.Primary.Ammo        = "ar2"

SWEP.MuzzleEffectScale = 1.7

SWEP.PenetrateCount = 2
SWEP.PenetrateMax   = 16

SWEP.IronsightSound = 3
SWEP.DrawSound      = { Sound("FarCry3/weapons/deploy_lmg1.wav"), Sound("FarCry3/weapons/deploy_lmg2.wav") }
SWEP.HolsterSound   = { Sound("FarCry3/weapons/holster_lmg1.wav"), Sound("FarCry3/weapons/holster_lmg2.wav") }

SWEP.IronSightsPos = Vector(-2.725, -7.21, 1.139)
SWEP.IronSightsAng = Vector(-0.491, -0.187, -1.604)

SWEP.IronSightsShootPos = Vector(-2.701, -10.903, 1.139)
SWEP.IronSightsShootAng = Vector(-0.491, -0.186, -2.904)

SWEP.RunArmPos   = Vector(11.668, -1.466, -1.737)
SWEP.RunArmAngle = Vector(-10, 47.325, -17.587)

SWEP.ReloadAmmoTime = 0.85

SWEP.DrawAnimEmpty         = -1
SWEP.Primary.AnimEmpty     = -1
SWEP.Primary.AnimIronEmpty = -1
SWEP.ReloadAnimEmpty       = -1
SWEP.HolsterAnimEmpty      = -1
SWEP.TwitchAnimEmpty       = -1

SWEP.MagModel          = "models/weapons/FarCry3/w_pkm_mag.mdl"
SWEP.MagDropTime       = 0.15
SWEP.MagEmptyBodygroup = 1
SWEP.WorldMagBodygroup = 2

SWEP.ModMenu_Pos  = Vector(0, -0.5, 0)
SWEP.ModMenu_Ang  = Angle(20, 90, 0)
SWEP.ModMenu_Zoom = 0.7

SWEP.MaxMods = 0
SWEP.Mods    = {
    ["Magazines"] = {
        ["Extended Magazine"] = {
            icon      = "vgui/icons/FarCry3/attachments/extendedmag.png",
            magextend = 100,
            extramod  = true
        }
    },
    ["Sights"] = {
        ["Red Dot Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reddot.png",
            bodygroup = {group = 1, sub = 1},
            ironpos   = Vector(-2.8, 0.335, 0.361),
            ironang   = Vector(-0.071, -0.22, -1.601),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_03"),
            dotsize   = 100,
            scopesize = 0.39,
            scopepos  = Vector(0, 1, 1.38),
            scopebox  = Vector(1.5, 1, 1),
            extramod  = true
        },
        ["Reflex Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reflex.png",
            bodygroup = {group = 1, sub = 2},
            ironpos   = Vector(-2.82, 0.538, 0.4),
            ironang   = Vector(-0.138, -0.22, -1.601),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_02"),
            dotsize   = 150,
            scopesize = 0.49,
            scopepos  = Vector(0, 1, 1.37),
            extramod  = true
        },
        ["Optical Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/optical.png",
            bodygroup = {group = 1, sub = 3},
            ironpos   = Vector(-2.921, 25, 0.6),
            ironang   = Vector(-0.143, -0.24, -1.601),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_04"),
            dotsize   = 100,
            scopesize = 0.5,
            scopepos  = Vector(0, 1, 1.29),
            extramod  = true
        },
        ["Marksman Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/acog.png",
            bodygroup = {group = 1, sub = 4},
            ironpos   = Vector(-2.84, 8.885, 0.4),
            ironang   = Vector(-0.071, -0.22, -1.601),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_01"),
            dotsize   = 125,
            scopesize = 0.48,
            scopepos  = Vector(0, 0, 1.38),
            extramod  = true
        }
    }
}

SWEP.PaintJobs = {
    "Dry Lands",
    "Jungle",
    "Sand",
    "Deep Jungle",
    "Fire",
    "Old School",
}

list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})

/*-----------------------------
    PlayViewmodelAnim
    Plays an animation on the viewmodel
    Separate function so that custom SWEPs can override animation logic
    @Param The ACT to play
-----------------------------*/

function SWEP:PlayViewmodelAnim(anim)
    if (self:Clip1() == self.Primary.ClipSize) then
        if (anim == ACT_VM_IDLE) then
            anim = ACT_VM_IDLE_M203
        elseif (anim == ACT_VM_DRAW) then
            anim = ACT_VM_DRAWFULL_M203
        elseif (anim == ACT_VM_HOLSTER) then
            anim = ACT_VM_HOLSTERFULL_M203
        end
    end
    BaseClass.PlayViewmodelAnim(self, anim)
end


/*-----------------------------
    ShellEjectEffect
    Handles the (thirdperson) shell effect emission
    @Param Where to attach the effect to
-----------------------------*/

function SWEP:ShellEjectEffect(effect, attachment, isvm)

    -- Emit the normal bullet shell
    BaseClass.ShellEjectEffect(self, effect, attachment, isvm)

    -- Emit bullet link
    if (isvm) then
        attachment = self.Owner:GetViewModel():GetAttachment(3)
    else
        attachment = self:GetAttachment(3)
    end
    local fx = EffectData()
    local pos = attachment.Pos
    if (isvm) then
        pos = self:FormatViewModelAttachment(pos)
    end
    fx:SetOrigin(pos)
    if (isvm) then
        fx:SetEntity(self.Owner:GetViewModel())
    else
        fx:SetEntity(self)
    end
    fx:SetStart(attachment.Pos)
    fx:SetNormal(attachment.Ang:Forward())
    fx:SetAngles(attachment.Ang)
    fx:SetAttachment(3)
    util.Effect("buu_fc3_shell_link", fx)
end

function SWEP:PreDrawViewModel(vm, weapon, ply, flags)

    for i=1, 7 do
        local showbullet = (weapon:Clip1() >= i) || (weapon:GetBuu_Reloading() && vm:GetCycle() > 0.15)
        if (showbullet) then
            vm:SetBodygroup(1+i, 0)
        else
            vm:SetBodygroup(1+i, 1)
        end
    end

    if (BaseClass.PreDrawViewModel) then
        return BaseClass.PreDrawViewModel(self, vm, weapon, ply, flags)
    else
        return false
    end
end