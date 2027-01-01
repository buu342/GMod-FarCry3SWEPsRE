AddCSLuaFile()
CLASSNAME = "weapon_buu_fc3_f1"

SWEP.PrintName   = "F1"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Assault Rifles"
SWEP.Purpose     = "The F1 is a bullpup assault rifle from France that fires in 3-round bursts. It has above average accuracy and is ideal for those who prefer a high rate of fire over raw power."

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 2
SWEP.SlotPos = 1

SWEP.ViewModel  = "models/weapons/FarCry3/c_f1.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_f1.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "rifle"
SWEP.ViewModelFOV = 48

SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/f1/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/f1/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/f1/exterior/shoot-03.wav"),
    Sound("^FarCry3/weapons/f1/exterior/shoot-04.wav"),
    Sound("^FarCry3/weapons/f1/exterior/shoot-05.wav"),
    Sound("^FarCry3/weapons/f1/exterior/shoot-06.wav"),
    Sound("^FarCry3/weapons/f1/exterior/shoot-07.wav"),
    Sound("^FarCry3/weapons/f1/exterior/shoot-08.wav"),
    Sound("^FarCry3/weapons/f1/exterior/shoot-09.wav"),
    Sound("^FarCry3/weapons/f1/exterior/shoot-10.wav"),
    Sound("^FarCry3/weapons/f1/exterior/shoot-11.wav"),
    Sound("^FarCry3/weapons/f1/exterior/shoot-12.wav"),
    Sound("^FarCry3/weapons/f1/exterior/shoot-13.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/f1/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/f1/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/f1/interior/shoot-03.wav"),
    Sound("^FarCry3/weapons/f1/interior/shoot-04.wav"),
    Sound("^FarCry3/weapons/f1/interior/shoot-05.wav"),
    Sound("^FarCry3/weapons/f1/interior/shoot-06.wav"),
    Sound("^FarCry3/weapons/f1/interior/shoot-07.wav"),
    Sound("^FarCry3/weapons/f1/interior/shoot-08.wav"),
    Sound("^FarCry3/weapons/f1/interior/shoot-09.wav"),
    Sound("^FarCry3/weapons/f1/interior/shoot-10.wav"),
    Sound("^FarCry3/weapons/f1/interior/shoot-11.wav"),
    Sound("^FarCry3/weapons/f1/interior/shoot-12.wav"),
    Sound("^FarCry3/weapons/f1/interior/shoot-13.wav")
}
SWEP.Primary.SoundSilenced = {
    Sound("FarCry3/weapons/f1/silenced/shoot-01.wav"),
    Sound("FarCry3/weapons/f1/silenced/shoot-02.wav"),
    Sound("FarCry3/weapons/f1/silenced/shoot-03.wav"),
    Sound("FarCry3/weapons/f1/silenced/shoot-04.wav"),
    Sound("FarCry3/weapons/f1/silenced/shoot-05.wav"),
    Sound("FarCry3/weapons/f1/silenced/shoot-06.wav"),
    Sound("FarCry3/weapons/f1/silenced/shoot-07.wav"),
    Sound("FarCry3/weapons/f1/silenced/shoot-08.wav"),
    Sound("FarCry3/weapons/f1/silenced/shoot-09.wav"),
    Sound("FarCry3/weapons/f1/silenced/shoot-10.wav"),
    Sound("FarCry3/weapons/f1/silenced/shoot-11.wav"),
    Sound("FarCry3/weapons/f1/silenced/shoot-12.wav"),
    Sound("FarCry3/weapons/f1/silenced/shoot-13.wav"),
    Sound("FarCry3/weapons/f1/silenced/shoot-14.wav")
}
SWEP.Primary.Recoil      = 0.7
SWEP.Primary.Damage      = 20
SWEP.Primary.NumShots    = 1
SWEP.Primary.Cone        = 0.007
SWEP.Primary.ClipSize    = 30
SWEP.Primary.Delay       = 0.06
SWEP.Primary.DefaultClip = 60
SWEP.Primary.Automatic   = false
SWEP.Primary.Ammo        = "ar2"
SWEP.Primary.BurstFire   = true
SWEP.Primary.BurstTime   = 0.065

SWEP.MuzzleEffectScale = 1.4
SWEP.ShootPos          = Vector(0, 0, 0)

SWEP.PenetrateCount = 2
SWEP.PenetrateMax   = 16

SWEP.IronsightSound = 3

SWEP.IronSightsPos = Vector(-4.678, -9.086, -0.601)
SWEP.IronSightsAng = Vector(-0.22, -0.45, -4.182)

SWEP.IronSightsShootPos = Vector(-4.608, -12.03, -0.601)
SWEP.IronSightsShootAng = Vector(-0.22, -0.45, -4.182)

SWEP.RunArmPos   = Vector(6.662, -3.454, -2.064)
SWEP.RunArmAngle = Vector(-10, 47.325, -17.587)

SWEP.ReloadAmmoTime      = 0.7
SWEP.ReloadAmmoTimeEmpty = 0.80

SWEP.DrawAnimEmpty         = -1
SWEP.Primary.AnimEmpty     = -1
SWEP.Primary.AnimIronEmpty = -1
SWEP.HolsterAnimEmpty      = -1
SWEP.TwitchAnimEmpty       = -1

SWEP.CasingEffect = "buu_fc3_shell_556"

SWEP.MagModel          = "models/weapons/FarCry3/w_f1_mag.mdl"
SWEP.MagDropTime       = 0.3
SWEP.MagEmptyBodygroup = 1
SWEP.WorldMagBodygroup = 3

SWEP.ModMenu_Pos  = Vector(0, -3, 1)
SWEP.ModMenu_Ang  = Angle(20, 90, 0)
SWEP.ModMenu_Zoom = 0.55

SWEP.MaxMods = 2
SWEP.Mods    = {
    ["Supressors"] = {
        ["Sound Suppressor"] = {
            icon       = "vgui/icons/FarCry3/attachments/supressor.png",
            bodygroup  = {group = 1, sub = 1},
            menuoffset = Vector(-4, 4, 0),
            silencer   = true
        }
    }, 
    ["Magazines"] = {
        ["Extended Magazine"] = {
            icon      = "vgui/icons/FarCry3/attachments/extendedmag.png",
            magextend = 15
        }
    },
    ["Sights"] = {
        ["Red Dot Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reddot.png",
            bodygroup = {group = 2, sub = 1},
            ironpos   = Vector(-4.74, -7.029, -1.03),
            ironang   = Vector(-0.431, -0.52, -4.18),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_03"),
            dotsize   = 125,
            scopesize = 0.39,
            scopesize = 0.483,
            scopepos  = Vector(0.000, 1.000, 1.241)
        },
        ["Reflex Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reflex.png",
            bodygroup = {group = 2, sub = 2},
            ironpos   = Vector(-4.739, -7.867, -1.05),
            ironang   = Vector(-0.431, -0.52, -4.18),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_02"),
            dotsize   = 150,
            scopesize = 0.542,
            scopepos  = Vector(0.000, 0.604, 1.328)
        },
        ["Optical Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/optical.png",
            bodygroup = {group = 2, sub = 3},
            ironpos   = Vector(-4.801, -1.101, -0.89),
            ironang   = Vector(-0.361, -0.58, -4.18),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_04"),
            dotsize   = 125,
            scopesize = 0.483,
            scopepos  = Vector(0.000, 1.000, 1.241)
        },
        ["Marksman Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/acog.png",
            bodygroup = {group = 2, sub = 4},
            ironpos   = Vector(-4.802, -1.099, -0.988),
            ironang   = Vector(-0.426, -0.52, -4.18),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_01"),
            dotsize   = 125,
            scopesize = 0.534,
            scopepos  = Vector(0.000, 0.000, 1.340),
            extramod  = true
        }
    }
}

SWEP.PaintJobs = {
    "Dry Lands",
    "Jungle",
    "Fire",
    "Deep Jungle",
    "Red",
    "White",
}

SWEP.FireModes = {
    {
        name = "Burst",
        data = {
            ["Automatic"] = false,
            ["BurstFire"] = true
        }
    },
    {
        name = "Automatic",
        data = {
            ["Automatic"] = true,
            ["BurstFire"] = false
        }
    },
}

-- Register for NPCs
list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})