AddCSLuaFile()
CLASSNAME = "weapon_buu_fc3_ms16"

SWEP.PrintName   = "MS16"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Assault Rifles"
SWEP.Purpose     = "The MS16 has exceptional range, power. and accuracy for an assault rifle, but it requires a skilled user to deploy it effectively due to its semi- automatic action."

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 2
SWEP.SlotPos = 1

SWEP.ViewModel  = "models/weapons/FarCry3/c_ms16.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_ms16.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "rifle"
SWEP.ViewModelFOV = 48

SWEP.Primary.SingleShotSound = true
SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/ms16/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/ms16/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/ms16/exterior/shoot-03.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/ms16/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/ms16/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/ms16/interior/shoot-03.wav")
}
SWEP.Primary.SoundSilenced = {
    Sound("FarCry3/weapons/ms16/silenced/shoot-01.wav"),
    Sound("FarCry3/weapons/ms16/silenced/shoot-02.wav"),
    Sound("FarCry3/weapons/ms16/silenced/shoot-03.wav")
}
SWEP.Primary.Recoil      = 0.7
SWEP.Primary.Damage      = 50
SWEP.Primary.NumShots    = 1
SWEP.Primary.Cone        = 0.005
SWEP.Primary.ClipSize    = 15
SWEP.Primary.Delay       = 0.066
SWEP.Primary.DefaultClip = 30
SWEP.Primary.Automatic   = false
SWEP.Primary.Ammo        = "ar2"

SWEP.MuzzleEffectScale = 1.4

SWEP.PenetrateCount = 2
SWEP.PenetrateMax   = 16

SWEP.IronsightSound = 3

SWEP.IronSightsPos = Vector(-2.665, -4.5, 2.15)
SWEP.IronSightsAng = Vector(-0.151, 0.048, -1.543)

SWEP.IronSightsShootPos = Vector(-2.665, -12, 2.15)
SWEP.IronSightsShootAng = Vector(-0.151, 0.048, -1.543)

SWEP.RunArmPos   = Vector(9.46, -3.454, -2.221)
SWEP.RunArmAngle = Vector(-10, 47.325, -17.587)

SWEP.ReloadAmmoTime      = 0.75
SWEP.ReloadAmmoTimeEmpty = 0.80

SWEP.DrawAnimEmpty         = -1
SWEP.Primary.AnimEmpty     = -1
SWEP.Primary.AnimIronEmpty = -1
SWEP.HolsterAnimEmpty      = -1
SWEP.TwitchAnimEmpty       = -1

SWEP.MagModel          = "models/weapons/FarCry3/w_ms16_mag.mdl"
SWEP.MagDropTime       = 0.2
SWEP.MagEmptyBodygroup = 1
SWEP.WorldMagBodygroup = 3

SWEP.ModMenu_Pos  = Vector(0, -2, 0)
SWEP.ModMenu_Ang  = Angle(20, 90, 0)
SWEP.ModMenu_Zoom = 0.6

SWEP.MaxMods = 2
SWEP.Mods    = {
    ["Supressors"] = {
        ["Sound Suppressor"] = {
            icon       = "vgui/icons/FarCry3/attachments/supressor.png",
            bodygroup  = {group = 1, sub = 1},
            silencer   = true,
            menuoffset = Vector(-4, 3, 0)
        }
    }, 
    ["Magazines"] = {
        ["Extended Magazine"] = {
            icon      = "vgui/icons/FarCry3/attachments/extendedmag.png",
            magextend = 5
        }
    },
    ["Sights"] = {
        ["Red Dot Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reddot.png",
            bodygroup = {group = 2, sub = 1},
            ironpos   = Vector(-2.681, -3.398, 1.23),
            ironang   = Vector(-0.537, -0.02, -1.54),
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
            ironpos   = Vector(-2.641, -2.957, 1.23),
            ironang   = Vector(-0.527, 0.212, -1.54),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_02"),
            dotsize   = 125,
            scopesize = 0.49,
            scopepos  = Vector(0, 1, 1.37)
        },
        ["Optical Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/optical.png",
            bodygroup = {group = 2, sub = 3},
            ironpos   = Vector(-2.641, 7.961, 1.391),
            ironang   = Vector(-0.399, 0.1, -1.54),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_04"),
            dotsize   = 100,
            scopesize = 0.5,
            scopepos  = Vector(0, 1, 1.29)
        },
        ["Marksman Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/acog.png",
            bodygroup = {group = 2, sub = 4},
            ironpos   = Vector(-2.677, 7.379, 1.225),
            ironang   = Vector(-0.19, -0.019, -1.54),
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
    "Wood",
    "Old School",
    "Deep Jungle",
    "Black",
}

-- Register for NPCs
list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})