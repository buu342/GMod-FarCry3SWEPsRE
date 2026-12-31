AddCSLuaFile()
CLASSNAME = "weapon_buu_fc3_ak47"

SWEP.PrintName   = "AK47"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Assault Rifles"
SWEP.Purpose     = "A workhorse of armies, militias and terror groups all over the world, the AK47 is an incredible reliable weapon that neither falters nor excels in any one category."

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 2
SWEP.SlotPos = 1

SWEP.ViewModel  = "models/weapons/FarCry3/c_ak47.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_ak47.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "rifle"
SWEP.ViewModelFOV = 48

SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/ak47/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/ak47/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/ak47/exterior/shoot-03.wav"),
    Sound("^FarCry3/weapons/ak47/exterior/shoot-04.wav"),
    Sound("^FarCry3/weapons/ak47/exterior/shoot-05.wav"),
    Sound("^FarCry3/weapons/ak47/exterior/shoot-06.wav"),
    Sound("^FarCry3/weapons/ak47/exterior/shoot-07.wav"),
    Sound("^FarCry3/weapons/ak47/exterior/shoot-08.wav"),
    Sound("^FarCry3/weapons/ak47/exterior/shoot-09.wav"),
    Sound("^FarCry3/weapons/ak47/exterior/shoot-10.wav"),
    Sound("^FarCry3/weapons/ak47/exterior/shoot-11.wav"),
    Sound("^FarCry3/weapons/ak47/exterior/shoot-12.wav"),
    Sound("^FarCry3/weapons/ak47/exterior/shoot-13.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/ak47/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/ak47/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/ak47/interior/shoot-03.wav"),
    Sound("^FarCry3/weapons/ak47/interior/shoot-04.wav"),
    Sound("^FarCry3/weapons/ak47/interior/shoot-05.wav"),
    Sound("^FarCry3/weapons/ak47/interior/shoot-06.wav"),
    Sound("^FarCry3/weapons/ak47/interior/shoot-07.wav"),
    Sound("^FarCry3/weapons/ak47/interior/shoot-08.wav"),
    Sound("^FarCry3/weapons/ak47/interior/shoot-09.wav"),
    Sound("^FarCry3/weapons/ak47/interior/shoot-10.wav"),
    Sound("^FarCry3/weapons/ak47/interior/shoot-11.wav"),
    Sound("^FarCry3/weapons/ak47/interior/shoot-12.wav"),
    Sound("^FarCry3/weapons/ak47/interior/shoot-13.wav")
}
SWEP.Primary.SoundSilenced = {
    Sound("FarCry3/weapons/ak47/silenced/shoot-01.wav"),
    Sound("FarCry3/weapons/ak47/silenced/shoot-02.wav"),
    Sound("FarCry3/weapons/ak47/silenced/shoot-03.wav"),
    Sound("FarCry3/weapons/ak47/silenced/shoot-04.wav"),
    Sound("FarCry3/weapons/ak47/silenced/shoot-05.wav"),
    Sound("FarCry3/weapons/ak47/silenced/shoot-06.wav"),
    Sound("FarCry3/weapons/ak47/silenced/shoot-07.wav"),
    Sound("FarCry3/weapons/ak47/silenced/shoot-08.wav"),
    Sound("FarCry3/weapons/ak47/silenced/shoot-09.wav"),
    Sound("FarCry3/weapons/ak47/silenced/shoot-10.wav"),
    Sound("FarCry3/weapons/ak47/silenced/shoot-11.wav"),
    Sound("FarCry3/weapons/ak47/silenced/shoot-12.wav"),
    Sound("FarCry3/weapons/ak47/silenced/shoot-13.wav")
}
SWEP.Primary.Recoil      = 0.8
SWEP.Primary.Damage      = 35
SWEP.Primary.NumShots    = 1
SWEP.Primary.Cone        = 0.009
SWEP.Primary.ClipSize    = 30
SWEP.Primary.Delay       = 0.1
SWEP.Primary.DefaultClip = 60
SWEP.Primary.Automatic   = true
SWEP.Primary.Ammo        = "ar2"

SWEP.PenetrateCount = 2
SWEP.PenetrateMax   = 16

SWEP.IronsightSound = 3

SWEP.IronSightsPos = Vector(-2.619, -8.075, 0.98)
SWEP.IronSightsAng = Vector(-0.216, -0.097, -0.424)

SWEP.IronSightsShootPos = Vector(-2.619, -9.775, 0.98)
SWEP.IronSightsShootAng = Vector(-0.216, -0.097, -0.424)

SWEP.RunArmPos   = Vector(6.662, -3.454, -2.064)
SWEP.RunArmAngle = Vector(-10, 47.325, -17.587)

SWEP.ReloadAmmoTime      = 0.7
SWEP.ReloadAmmoTimeEmpty = 0.85

SWEP.DrawAnimEmpty         = -1
SWEP.Primary.AnimEmpty     = -1
SWEP.Primary.AnimIronEmpty = -1
SWEP.HolsterAnimEmpty      = -1
SWEP.TwitchAnimEmpty       = -1

SWEP.MagModel          = "models/weapons/FarCry3/w_ak47_mag.mdl"
SWEP.MagDropTime       = 0.3
SWEP.MagEmptyBodygroup = 1
SWEP.WorldMagBodygroup = 3

SWEP.ModMenu_Pos  = Vector(0, -0.5, 0)
SWEP.ModMenu_Ang  = Angle(20, 90, 0)
SWEP.ModMenu_Zoom = 0.7

SWEP.MaxMods = 0
SWEP.Mods    = {
    ["Supressors"] = {
        ["Sound Suppressor"] = {
            icon       = "vgui/icons/FarCry3/attachments/supressor.png",
            bodygroup  = {group = 1, sub = 1},
            silencer   = true,
            menuoffset = Vector(0, 3, 0),
            extramod  = true
        }
    }, 
    ["Magazines"] = {
        ["Extended Magazine"] = {
            icon      = "vgui/icons/FarCry3/attachments/extendedmag.png",
            magextend = 10,
            extramod  = true
        }
    },
    ["Sights"] = {
        ["Red Dot Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reddot.png",
            bodygroup = {group = 2, sub = 1},
            ironpos   = Vector(-2.661, -2.299, -0.311),
            ironang   = Vector(0.597, -0.13, 0),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_03"),
            dotsize   = 100,
            scopesize = 0.39,
            scopepos  = Vector(0.000, 1.000, 1.328),
            scopebox  = Vector(1.500, 1.000, 1.145),
            extramod  = true
        },
        ["Reflex Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reflex.png",
            bodygroup = {group = 2, sub = 2},
            ironpos   = Vector(-2.641, -2.931, -0.171),
            ironang   = Vector(0.017, -0.055, 0),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_02"),
            dotsize   = 150,
            scopesize = 0.556,
            scopepos  = Vector(0.000, 0.213, 1.339),
            extramod  = true
        },
        ["Optical Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/optical.png",
            bodygroup = {group = 2, sub = 3},
            ironpos   = Vector(-2.681, 9.475, -0.06),
            ironang   = Vector(0.046, -0.13, -0.35),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_04"),
            dotsize   = 100,
            scopesize = 0.4,
            scopepos  = Vector(0.000, 1.000, 1.252),
            extramod  = true
        },
        ["Marksman Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/acog.png",
            bodygroup = {group = 2, sub = 4},
            ironpos   = Vector(-2.661, 8.128, -0.171),
            ironang   = Vector(0.079, -0.13, -0.35),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_01"),
            dotsize   = 100,
            scopesize = 0.3,
            scopepos  = Vector(0.011, -0.090, 1.330),
            extramod  = true
        }
    }
}


SWEP.PaintJobs = {
    "Dry Lands",
    "Jungle",
    "Fire",
    "Black",
    "Striped",
    "Deep Jungle"
}

-- Register for NPCs
list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})