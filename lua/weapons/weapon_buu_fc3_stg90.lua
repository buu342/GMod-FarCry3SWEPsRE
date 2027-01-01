AddCSLuaFile()
CLASSNAME = "weapon_buu_fc3_stg90"

SWEP.PrintName   = "STG-90"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Assault Rifles"
SWEP.Purpose     = "This Swiss-made assault rifle has a higher-than-average rate of fire along with decent accuracy and average damage."

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 2
SWEP.SlotPos = 1

SWEP.ViewModel  = "models/weapons/FarCry3/c_stg90.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_stg90.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "smg"
SWEP.ViewModelFOV = 42

SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/STG90/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/STG90/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/STG90/exterior/shoot-03.wav"),
    Sound("^FarCry3/weapons/STG90/exterior/shoot-04.wav"),
    Sound("^FarCry3/weapons/STG90/exterior/shoot-05.wav"),
    Sound("^FarCry3/weapons/STG90/exterior/shoot-06.wav"),
    Sound("^FarCry3/weapons/STG90/exterior/shoot-07.wav"),
    Sound("^FarCry3/weapons/STG90/exterior/shoot-08.wav"),
    Sound("^FarCry3/weapons/STG90/exterior/shoot-09.wav"),
    Sound("^FarCry3/weapons/STG90/exterior/shoot-10.wav"),
    Sound("^FarCry3/weapons/STG90/exterior/shoot-11.wav"),
    Sound("^FarCry3/weapons/STG90/exterior/shoot-12.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/STG90/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/STG90/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/STG90/interior/shoot-03.wav"),
    Sound("^FarCry3/weapons/STG90/interior/shoot-04.wav"),
    Sound("^FarCry3/weapons/STG90/interior/shoot-05.wav"),
    Sound("^FarCry3/weapons/STG90/interior/shoot-06.wav"),
    Sound("^FarCry3/weapons/STG90/interior/shoot-07.wav"),
    Sound("^FarCry3/weapons/STG90/interior/shoot-08.wav"),
    Sound("^FarCry3/weapons/STG90/interior/shoot-09.wav"),
    Sound("^FarCry3/weapons/STG90/interior/shoot-10.wav"),
    Sound("^FarCry3/weapons/STG90/interior/shoot-11.wav"),
    Sound("^FarCry3/weapons/STG90/interior/shoot-12.wav")
}
SWEP.Primary.SoundSilenced = {
    Sound("FarCry3/weapons/STG90/silenced/shoot-01.wav"),
    Sound("FarCry3/weapons/STG90/silenced/shoot-02.wav"),
    Sound("FarCry3/weapons/STG90/silenced/shoot-03.wav"),
    Sound("FarCry3/weapons/STG90/silenced/shoot-04.wav"),
    Sound("FarCry3/weapons/STG90/silenced/shoot-05.wav"),
    Sound("FarCry3/weapons/STG90/silenced/shoot-06.wav"),
    Sound("FarCry3/weapons/STG90/silenced/shoot-07.wav"),
    Sound("FarCry3/weapons/STG90/silenced/shoot-08.wav"),
    Sound("FarCry3/weapons/STG90/silenced/shoot-09.wav"),
    Sound("FarCry3/weapons/STG90/silenced/shoot-10.wav"),
    Sound("FarCry3/weapons/STG90/silenced/shoot-11.wav"),
    Sound("FarCry3/weapons/STG90/silenced/shoot-12.wav")
}
SWEP.Primary.Recoil      = 0.7
SWEP.Primary.Damage      = 20
SWEP.Primary.NumShots    = 1
SWEP.Primary.Cone        = 0.02
SWEP.Primary.ClipSize    = 30
SWEP.Primary.Delay       = 0.076
SWEP.Primary.DefaultClip = 60
SWEP.Primary.Automatic   = true
SWEP.Primary.Ammo        = "ar2"

SWEP.MuzzleEffectScale = 1.4

SWEP.PenetrateCount = 2
SWEP.PenetrateMax   = 16

SWEP.IronsightSound = 3

SWEP.IronSightsPos = Vector(-2.395, -4.139, 1.179)
SWEP.IronSightsAng = Vector(-0.072, -0.142, -2.132)

SWEP.IronSightsShootPos = Vector(-2.221, -4.833, 1.129)
SWEP.IronSightsShootAng = Vector(-0.071, -0.141, -2.132)

SWEP.RunArmPos   = Vector(6.78, -2.096, -1.426)
SWEP.RunArmAngle = Vector(-10, 47.325, -17.587)

SWEP.ReloadAmmoTime      = 0.80
SWEP.ReloadAmmoTimeEmpty = 0.78

SWEP.CasingEffect = "buu_fc3_shell_556"

SWEP.MagModel          = "models/weapons/FarCry3/w_stg90_mag.mdl"
SWEP.MagDropTime       = 0.4
SWEP.MagEmptyBodygroup = 1
SWEP.WorldMagBodygroup = 3

SWEP.ModMenu_Pos  = Vector(0, -3, 0)
SWEP.ModMenu_Ang  = Angle(20, 90, 0)
SWEP.ModMenu_Zoom = 0.5

SWEP.MaxMods = 1
SWEP.Mods    = {
    ["Supressors"] = {
        ["Sound Suppressor"] = {
            icon       = "vgui/icons/FarCry3/attachments/supressor.png",
            bodygroup  = {group = 1, sub = 1},
            silencer   = true,
            menuoffset = Vector(-5, 4, 0),
            extramod  = true
        }
    },
    ["Magazines"] = {
        ["Extended Magazine"] = {
            icon      = "vgui/icons/FarCry3/attachments/extendedmag.png",
            magextend = 10,
        }
    },
    ["Sights"] = {
        ["Red Dot Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reddot.png",
            bodygroup = {group = 2, sub = 1},
            ironpos   = Vector(-2.451, 0.939, 0.56),
            ironang   = Vector(-0, -0.171, -2.131),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_03"),
            dotsize   = 100,
            scopesize = 0.39,
            scopepos  = Vector(0, 1, 1.38),
            scopebox  = Vector(1.5, 1, 1)
        },
        ["Reflex Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reflex.png",
            bodygroup = {group = 2, sub = 2},
            ironpos   = Vector(-2.431, 0.899, 0.56),
            ironang   = Vector(0, -0.101, -1.912),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_02"),
            dotsize   = 150,
            scopesize = 0.49,
            scopepos  = Vector(0, 1, 1.37)
        },
        ["Optical Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/optical.png",
            bodygroup = {group = 2, sub = 3},
            ironpos   = Vector(-2.491, 20, 0.56),
            ironang   = Vector(0.194, -0.16, -2.131),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_04"),
            dotsize   = 100,
            scopesize = 0.5,
            scopepos  = Vector(0, 1, 1.29),
            extramod  = true
        },
        ["Marksman Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/acog.png",
            bodygroup = {group = 2, sub = 4},
            ironpos   = Vector(-2.491, 19.885, 0.563),
            ironang   = Vector(-0.002, -0.169, -2.131),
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
    "Deep Jungle",
    "Black",
    "Red",
    "Hazard",
}

-- Register for NPCs
list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})