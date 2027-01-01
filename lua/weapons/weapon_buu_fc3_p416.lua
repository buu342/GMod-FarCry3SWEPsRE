AddCSLuaFile()
CLASSNAME = "weapon_buu_fc3_p416"

SWEP.PrintName   = "P416"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Assault Rifles"
SWEP.Purpose     = "The P416 is a modern take on a classic weapon. It has a blistering rate of fire and solid accuracy."

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 2
SWEP.SlotPos = 1

SWEP.ViewModel  = "models/weapons/FarCry3/c_p416.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_p416.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "rifle"
SWEP.ViewModelFOV = 48

SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/p416/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/p416/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/p416/exterior/shoot-03.wav"),
    Sound("^FarCry3/weapons/p416/exterior/shoot-04.wav"),
    Sound("^FarCry3/weapons/p416/exterior/shoot-05.wav"),
    Sound("^FarCry3/weapons/p416/exterior/shoot-06.wav"),
    Sound("^FarCry3/weapons/p416/exterior/shoot-07.wav"),
    Sound("^FarCry3/weapons/p416/exterior/shoot-08.wav"),
    Sound("^FarCry3/weapons/p416/exterior/shoot-09.wav"),
    Sound("^FarCry3/weapons/p416/exterior/shoot-10.wav"),
    Sound("^FarCry3/weapons/p416/exterior/shoot-11.wav"),
    Sound("^FarCry3/weapons/p416/exterior/shoot-12.wav"),
    Sound("^FarCry3/weapons/p416/exterior/shoot-13.wav"),
    Sound("^FarCry3/weapons/p416/exterior/shoot-14.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/p416/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/p416/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/p416/interior/shoot-03.wav"),
    Sound("^FarCry3/weapons/p416/interior/shoot-04.wav"),
    Sound("^FarCry3/weapons/p416/interior/shoot-05.wav"),
    Sound("^FarCry3/weapons/p416/interior/shoot-06.wav"),
    Sound("^FarCry3/weapons/p416/interior/shoot-07.wav"),
    Sound("^FarCry3/weapons/p416/interior/shoot-08.wav"),
    Sound("^FarCry3/weapons/p416/interior/shoot-09.wav"),
    Sound("^FarCry3/weapons/p416/interior/shoot-10.wav"),
    Sound("^FarCry3/weapons/p416/interior/shoot-11.wav"),
    Sound("^FarCry3/weapons/p416/interior/shoot-12.wav"),
    Sound("^FarCry3/weapons/p416/interior/shoot-13.wav"),
    Sound("^FarCry3/weapons/p416/interior/shoot-14.wav")
}
SWEP.Primary.SoundSilenced = {
    Sound("FarCry3/weapons/p416/silenced/shoot-01.wav"),
    Sound("FarCry3/weapons/p416/silenced/shoot-02.wav"),
    Sound("FarCry3/weapons/p416/silenced/shoot-03.wav"),
    Sound("FarCry3/weapons/p416/silenced/shoot-04.wav"),
    Sound("FarCry3/weapons/p416/silenced/shoot-05.wav"),
    Sound("FarCry3/weapons/p416/silenced/shoot-06.wav"),
    Sound("FarCry3/weapons/p416/silenced/shoot-07.wav"),
    Sound("FarCry3/weapons/p416/silenced/shoot-08.wav"),
    Sound("FarCry3/weapons/p416/silenced/shoot-09.wav"),
    Sound("FarCry3/weapons/p416/silenced/shoot-10.wav"),
    Sound("FarCry3/weapons/p416/silenced/shoot-11.wav"),
    Sound("FarCry3/weapons/p416/silenced/shoot-12.wav"),
    Sound("FarCry3/weapons/p416/silenced/shoot-13.wav")
}
SWEP.Primary.Recoil      = 0.7
SWEP.Primary.Damage      = 40
SWEP.Primary.NumShots    = 1
SWEP.Primary.Cone        = 0.007
SWEP.Primary.ClipSize    = 30
SWEP.Primary.Delay       = 0.066
SWEP.Primary.DefaultClip = 60
SWEP.Primary.Automatic   = true
SWEP.Primary.Ammo        = "ar2"

SWEP.MuzzleEffectScale = 1.4

SWEP.PenetrateCount = 2
SWEP.PenetrateMax   = 16

SWEP.IronsightSound = 3

SWEP.IronSightsPos = Vector(-3.559, -8.594, 0.36)
SWEP.IronSightsAng = Vector(0.079, -0.04, -2.954)

SWEP.IronSightsShootPos = Vector(-3.594, -9.594, 0.46)
SWEP.IronSightsShootAng = Vector(0.079, -0.02, -2.954)

SWEP.RunArmPos   = Vector(6.82, -3.454, -2.02)
SWEP.RunArmAngle = Vector(-10, 47.325, -17.587)

SWEP.ReloadAmmoTime      = 0.7
SWEP.ReloadAmmoTimeEmpty = 0.80

SWEP.DrawAnimEmpty         = -1
SWEP.Primary.AnimEmpty     = -1
SWEP.Primary.AnimIronEmpty = -1
SWEP.HolsterAnimEmpty      = -1
SWEP.TwitchAnimEmpty       = -1

SWEP.CasingEffect = "buu_fc3_shell_556"

SWEP.MagModel          = "models/weapons/FarCry3/w_p416_mag.mdl"
SWEP.MagDropTime       = 0.35
SWEP.MagEmptyBodygroup = 1
SWEP.WorldMagBodygroup = 3

SWEP.ModMenu_Pos  = Vector(0, -3.7, 0)
SWEP.ModMenu_Ang  = Angle(20, 90, 0)
SWEP.ModMenu_Zoom = 0.55

SWEP.MaxMods = 2
SWEP.Mods    = {
    ["Supressors"] = {
        ["Sound Suppressor"] = {
            icon       = "vgui/icons/FarCry3/attachments/supressor.png",
            bodygroup  = {group = 1, sub = 1},
            silencer   = true,
            menuoffset = Vector(-4, 3, 0),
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
            ironpos   = Vector(-3.56, -6.198, 0.36),
            ironang   = Vector(-0.06, -0.04, -2.951),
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
            ironpos   = Vector(-3.56, -6.028, 0.36),
            ironang   = Vector(-0.065, -0.02, -2.951),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_02"),
            dotsize   = 125,
            scopesize = 0.49,
            scopepos  = Vector(0, 1, 1.37)
        },
        ["Optical Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/optical.png",
            bodygroup = {group = 2, sub = 3},
            ironpos   = Vector(-3.56, 0.728, 0.46),
            ironang   = Vector(0.079, 0, -2.951),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_04"),
            dotsize   = 125,
            scopesize = 0.5,
            scopepos  = Vector(0, 1, 1.29)
        },
        ["Marksman Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/acog.png",
            bodygroup = {group = 2, sub = 4},
            ironpos   = Vector(-3.56, 2.023, 0.36),
            ironang   = Vector(0.079, -0.04, -2.951),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_01"),
            dotsize   = 100,
            scopesize = 0.48,
            scopepos  = Vector(0, 0, 1.38)
        }
    }
}


SWEP.PaintJobs = {
    "Dry Lands",
    "Jungle",
    "Fire",
    "Deep Jungle",
    "Black",
    "Sand",
}

-- Register for NPCs
list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})