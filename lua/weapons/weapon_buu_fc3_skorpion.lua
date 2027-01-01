AddCSLuaFile()
CLASSNAME = "weapon_buu_fc3_skorpion"

SWEP.PrintName   = "Skorpion"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "SMGs"
SWEP.Purpose     = "This small machine pistol rapidly fires low caliber rounds with minimal recoil. It can be also be used while on a zipline."

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 2
SWEP.SlotPos = 0

SWEP.ViewModel  = "models/weapons/FarCry3/c_skorpion.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_skorpion.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "pistol"
SWEP.ViewModelFOV = 45

SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/Skorpion/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/Skorpion/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/Skorpion/exterior/shoot-03.wav"),
    Sound("^FarCry3/weapons/Skorpion/exterior/shoot-04.wav"),
    Sound("^FarCry3/weapons/Skorpion/exterior/shoot-05.wav"),
    Sound("^FarCry3/weapons/Skorpion/exterior/shoot-06.wav"),
    Sound("^FarCry3/weapons/Skorpion/exterior/shoot-07.wav"),
    Sound("^FarCry3/weapons/Skorpion/exterior/shoot-08.wav"),
    Sound("^FarCry3/weapons/Skorpion/exterior/shoot-09.wav"),
    Sound("^FarCry3/weapons/Skorpion/exterior/shoot-10.wav"),
    Sound("^FarCry3/weapons/Skorpion/exterior/shoot-11.wav"),
    Sound("^FarCry3/weapons/Skorpion/exterior/shoot-12.wav"),
    Sound("^FarCry3/weapons/Skorpion/exterior/shoot-13.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/Skorpion/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/Skorpion/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/Skorpion/interior/shoot-03.wav"),
    Sound("^FarCry3/weapons/Skorpion/interior/shoot-04.wav"),
    Sound("^FarCry3/weapons/Skorpion/interior/shoot-05.wav"),
    Sound("^FarCry3/weapons/Skorpion/interior/shoot-06.wav"),
    Sound("^FarCry3/weapons/Skorpion/interior/shoot-07.wav"),
    Sound("^FarCry3/weapons/Skorpion/interior/shoot-08.wav"),
    Sound("^FarCry3/weapons/Skorpion/interior/shoot-09.wav"),
    Sound("^FarCry3/weapons/Skorpion/interior/shoot-10.wav"),
    Sound("^FarCry3/weapons/Skorpion/interior/shoot-11.wav"),
    Sound("^FarCry3/weapons/Skorpion/interior/shoot-12.wav"),
    Sound("^FarCry3/weapons/Skorpion/interior/shoot-13.wav")
}
SWEP.Primary.SoundSilenced = {
    Sound("FarCry3/weapons/Skorpion/silenced/shoot-01.wav"),
    Sound("FarCry3/weapons/Skorpion/silenced/shoot-02.wav"),
    Sound("FarCry3/weapons/Skorpion/silenced/shoot-03.wav"),
    Sound("FarCry3/weapons/Skorpion/silenced/shoot-04.wav"),
    Sound("FarCry3/weapons/Skorpion/silenced/shoot-05.wav"),
    Sound("FarCry3/weapons/Skorpion/silenced/shoot-06.wav"),
    Sound("FarCry3/weapons/Skorpion/silenced/shoot-07.wav"),
    Sound("FarCry3/weapons/Skorpion/silenced/shoot-08.wav"),
    Sound("FarCry3/weapons/Skorpion/silenced/shoot-09.wav"),
    Sound("FarCry3/weapons/Skorpion/silenced/shoot-10.wav"),
    Sound("FarCry3/weapons/Skorpion/silenced/shoot-11.wav"),
    Sound("FarCry3/weapons/Skorpion/silenced/shoot-12.wav"),
    Sound("FarCry3/weapons/Skorpion/silenced/shoot-13.wav"),
    Sound("FarCry3/weapons/Skorpion/silenced/shoot-14.wav")
}
SWEP.Primary.Recoil      = 0.15
SWEP.Primary.Damage      = 16
SWEP.Primary.NumShots    = 1
SWEP.Primary.Cone        = 0.04
SWEP.Primary.ClipSize    = 24
SWEP.Primary.Delay       = 0.071
SWEP.Primary.DefaultClip = 48
SWEP.Primary.Automatic   = true
SWEP.Primary.Ammo        = "smg1"

SWEP.MuzzleEffectScale = 1

SWEP.IronsightSound = 2
SWEP.DrawSound      = { Sound("FarCry3/weapons/deploy_pistol1.wav"), Sound("FarCry3/weapons/deploy_pistol2.wav") }
SWEP.HolsterSound   = { Sound("FarCry3/weapons/holster_pistol1.wav"), Sound("FarCry3/weapons/holster_pistol2.wav") }

SWEP.IronSightsPos = Vector(-6.167, 4.809, 0.8)
SWEP.IronSightsAng = Vector(0.589, -0.301, -2.392)

SWEP.IronSightsShootPos = Vector(-6.167, 0, 0.8)
SWEP.IronSightsShootAng = Vector(0.68, -0.352, -2.391)

SWEP.RunArmPos = Vector(0.72, -11.789, -19.337)
SWEP.RunArmAngle = Vector(70, -13.391, -3.793)

SWEP.ReloadAmmoTime      = 0.73
SWEP.ReloadAmmoTimeEmpty = 0.85

SWEP.SprintAnimStart      = ACT_VM_UNDEPLOY
SWEP.SprintAnimStartEmpty = ACT_VM_UNDEPLOY_EMPTY
SWEP.SprintAnim           = ACT_VM_SPRINT_IDLE
SWEP.SprintAnimEmpty      = ACT_VM_SPRINT_LEAVE
SWEP.SprintAnimEnd        = ACT_VM_DEPLOY
SWEP.SprintAnimEndEmpty   = ACT_VM_DEPLOY_EMPTY

SWEP.CasingEffect      = "buu_fc3_shell_45"
SWEP.MagModel          = "models/weapons/FarCry3/w_skorpion_mag.mdl"
SWEP.MagDropTime       = 0.3
SWEP.WorldMagBodygroup = 3

SWEP.ModMenu_Pos  = Vector(0, -0.3, -0.5)
SWEP.ModMenu_Zoom = 0.5

SWEP.MaxMods = 1
SWEP.Mods    = {
    ["Supressors"] = {
        ["Sound Suppressor"] = {
            icon       = "vgui/icons/FarCry3/attachments/supressor.png",
            bodygroup  = {group = 1, sub = 1},
            silencer   = true,
            menuoffset = Vector(-2, 4.5, -1)
        }
    },
    ["Magazines"] = {
        ["Extended Magazine"] = {
            icon      = "vgui/icons/FarCry3/attachments/extendedmag.png",
            magextend = 6
        }
    },
    ["Sights"] = {
        ["Red Dot Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reddot.png",
            bodygroup = {group = 2, sub = 1},
            ironpos   = Vector(-6.171, -2.309, 0.014),
            ironang   = Vector(0.043, -0.231, -2.181),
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
            bodygroup = {group = 2, sub = 2},
            ironpos   = Vector(-6.171, -3.908, 0.119),
            ironang   = Vector(-0.385, -0.294, -2.181),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_02"),
            dotsize   = 150,
            scopesize = 0.49,
            scopepos  = Vector(0, 1, 1.37),
            extramod  = true
        },
        ["Optical Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/optical.png",
            bodygroup = {group = 2, sub = 3},
            ironpos   = Vector(-6.281, 7.519, 0.2),
            ironang   = Vector(-0.11, -0.413, -2.181),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_04"),
            dotsize   = 125,
            scopesize = 0.5,
            scopepos  = Vector(0, 1, 1.29),
            extramod  = true
        },
        ["Marksman Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/acog.png",
            bodygroup = {group = 2, sub = 4},
            ironpos   = Vector(-6.171, 7.524, 0.123),
            ironang   = Vector(-0.105, -0.16, -2.181),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_01"),
            dotsize   = 100,
            scopesize = 0.48,
            scopepos  = Vector(0, 0, 1.38),
            extramod  = true
        }
    }
}

SWEP.PaintJobs = {
    "Dry Lands",
    "Jungle",
    "Red",
    "Fire",
    "Deep Jungle",
    "Black"
}

-- Register for NPCs
list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})