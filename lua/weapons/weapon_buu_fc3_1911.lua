AddCSLuaFile()
CLASSNAME = "weapon_buu_fc3_1911"

SWEP.PrintName   = "1911"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Handguns"
SWEP.Purpose     = "A classic .45 caliber semi-automatic handgun that can be used while on a Zipline. It's a solid all-around performer at short range."

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 1
SWEP.SlotPos = 0

SWEP.ViewModel  = "models/weapons/FarCry3/c_1911.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_1911.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "pistol"
SWEP.ViewModelFOV = 45

SWEP.Primary.SingleShotSound = true
SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/1911/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/1911/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/1911/exterior/shoot-03.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/1911/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/1911/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/1911/interior/shoot-03.wav"),
}
SWEP.Primary.SoundSilenced = {
    Sound("FarCry3/weapons/1911/silenced/shoot-01.wav"),
    Sound("FarCry3/weapons/1911/silenced/shoot-02.wav"),
    Sound("FarCry3/weapons/1911/silenced/shoot-03.wav"),
}
SWEP.Primary.Recoil      = 1
SWEP.Primary.Damage      = 15
SWEP.Primary.NumShots    = 1
SWEP.Primary.Cone        = 0.015
SWEP.Primary.ClipSize    = 8
SWEP.Primary.Delay       = 0.15
SWEP.Primary.DefaultClip = 16
SWEP.Primary.Automatic   = false
SWEP.Primary.Ammo        = "pistol"

SWEP.IronsightSpeed  = 0.01
SWEP.IronsightSound  = 1
SWEP.DrawSound       = { Sound("FarCry3/weapons/deploy_pistol1.wav"), Sound("FarCry3/weapons/deploy_pistol2.wav") }
SWEP.HolsterSound    = { Sound("FarCry3/weapons/holster_pistol1.wav"), Sound("FarCry3/weapons/holster_pistol2.wav") }
SWEP.CrosshairType   = 2
SWEP.IronsightReload = true
SWEP.PistolSprint    = true

SWEP.IronSightsPos = Vector(-5.262, 3.631, 2.138)
SWEP.IronSightsAng = Vector(0.014, -0.32, -3.352)

SWEP.RunArmPos   = Vector(-0.463, -16.466, -20)
SWEP.RunArmAngle = Vector(70, -13.391, -3.793)

SWEP.ReloadAmmoTime      = 0.8
SWEP.ReloadAmmoTimeEmpty = 0.8

SWEP.ReloadIronAnim       = ACT_VM_RELOAD_END
SWEP.ReloadIronAnimEmpty  = ACT_VM_RELOAD_END_EMPTY
SWEP.SprintAnimStart      = ACT_VM_UNDEPLOY
SWEP.SprintAnimStartEmpty = ACT_VM_UNDEPLOY_EMPTY
SWEP.SprintAnim           = ACT_VM_SPRINT_IDLE
SWEP.SprintAnimEmpty      = ACT_VM_SPRINT_LEAVE
SWEP.SprintAnimEnd        = ACT_VM_DEPLOY
SWEP.SprintAnimEndEmpty   = ACT_VM_DEPLOY_EMPTY

SWEP.CasingEffect      = "buu_fc3_shell_45"
SWEP.MagModel          = "models/weapons/FarCry3/w_1911_mag.mdl"
SWEP.MagDropTime       = 0.2
SWEP.WorldMagBodygroup = 3

SWEP.ModMenu_Pos  = Vector(0, 0.5, 3)
SWEP.ModMenu_Zoom = 0.5

SWEP.MaxMods = 0
SWEP.Mods    = {
    ["Supressors"] = {
        ["Sound Suppressor"] = {
            icon       = "vgui/icons/FarCry3/attachments/supressor.png",
            bodygroup  = {group = 1, sub = 1},
            silencer   = true,
            menuoffset = Vector(0, 4, 0),
            extramod  = true
        }
    },
    ["Magazines"] = {
        ["Extended Magazine"] = {
            icon      = "vgui/icons/FarCry3/attachments/extendedmag.png",
            magextend = 2,
            extramod  = true
        }
    },
    ["Sights"] = {
        ["Night Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/nightsight.png",
            bodygroup = {group = 2, sub = 1},
            extramod  = true
        },
        ["Red Dot Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reddot.png",
            bodygroup = {group = 2, sub = 2},
            ironpos   = Vector(-5.301, -4.193, 0.779),
            ironang   = Vector(-0.04, -0.341, -2.79),
            dotmat    = Material("models/FarCry3/weapons/common/Sight_03"),
            dotsize   = 75,
            scopesize = 0.39,
            scopepos  = Vector(0.000, 1.000, 1.333),
            scopebox  = Vector(1.500, 1.000, 1.075),
            extramod  = true
        },
        ["Reflex Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reflex.png",
            bodygroup = {group = 2, sub = 3},
            ironpos   = Vector(-5.361, -1.624, 0.8),
            ironang   = Vector(-0.11, -0.41, -2.79),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_02"),
            dotsize   = 75,
            scopesize = 0.561,
            scopepos  = Vector(0.000, 1.000, 1.323),
            extramod  = true
        },
        ["Optical Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/optical.png",
            bodygroup = {group = 2, sub = 4},
            ironpos   = Vector(-5.341, 11.038, 0.86),
            ironang   = Vector(0.029, -0.271, -2.79),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_04"),
            dotsize   = 75,
            scopesize = 0.49,
            scopepos  = Vector(0.019, 1.000, 1.231),
            extramod  = true
        },
        ["Marksman Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/acog.png",
            bodygroup = {group = 2, sub = 5},
            ironpos   = Vector(-5.441, 11.039, 0.879),
            ironang   = Vector(-0.181, -0.41, -2.79),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_01"),
            dotsize   = 58,
            scopesize = 0.48,
            scopepos  = Vector(0.000, 0.000, 1.329),
            extramod  = true
        },
    }
}

SWEP.PaintJobs = {
    "Dry Lands",
    "Jungle",
    "Fire",
    "Fierce",
    "2-Tone Black",
    "Deep Jungle",
}

-- Register for NPCs
list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})