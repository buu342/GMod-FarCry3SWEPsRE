AddCSLuaFile()
CLASSNAME = "weapon_buu_fc3_u100"

SWEP.PrintName   = "U100"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "LMGs"
SWEP.Purpose     = "A light-machinegun from Singapore that handles well and has even performance across the chart. It straddles the line between assault rifle and LMG and is also quick to reload."

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 3
SWEP.SlotPos = 1

SWEP.ViewModel  = "models/weapons/FarCry3/c_u100.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_u100.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "smg"
SWEP.ViewModelFOV = 48

SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/U100/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/U100/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/U100/exterior/shoot-03.wav"),
    Sound("^FarCry3/weapons/U100/exterior/shoot-04.wav"),
    Sound("^FarCry3/weapons/U100/exterior/shoot-05.wav"),
    Sound("^FarCry3/weapons/U100/exterior/shoot-06.wav"),
    Sound("^FarCry3/weapons/U100/exterior/shoot-07.wav"),
    Sound("^FarCry3/weapons/U100/exterior/shoot-08.wav"),
    Sound("^FarCry3/weapons/U100/exterior/shoot-09.wav"),
    Sound("^FarCry3/weapons/U100/exterior/shoot-10.wav"),
    Sound("^FarCry3/weapons/U100/exterior/shoot-11.wav"),
    Sound("^FarCry3/weapons/U100/exterior/shoot-12.wav"),
    Sound("^FarCry3/weapons/U100/exterior/shoot-13.wav"),
    Sound("^FarCry3/weapons/U100/exterior/shoot-14.wav"),
    Sound("^FarCry3/weapons/U100/exterior/shoot-15.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/U100/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/U100/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/U100/interior/shoot-03.wav"),
    Sound("^FarCry3/weapons/U100/interior/shoot-04.wav"),
    Sound("^FarCry3/weapons/U100/interior/shoot-05.wav"),
    Sound("^FarCry3/weapons/U100/interior/shoot-06.wav"),
    Sound("^FarCry3/weapons/U100/interior/shoot-07.wav"),
    Sound("^FarCry3/weapons/U100/interior/shoot-08.wav"),
    Sound("^FarCry3/weapons/U100/interior/shoot-09.wav"),
    Sound("^FarCry3/weapons/U100/interior/shoot-10.wav"),
    Sound("^FarCry3/weapons/U100/interior/shoot-11.wav"),
    Sound("^FarCry3/weapons/U100/interior/shoot-12.wav"),
    Sound("^FarCry3/weapons/U100/interior/shoot-13.wav"),
    Sound("^FarCry3/weapons/U100/interior/shoot-14.wav"),
    Sound("^FarCry3/weapons/U100/interior/shoot-15.wav")
}
SWEP.Primary.Recoil      = 0.9
SWEP.Primary.Damage      = 40
SWEP.Primary.NumShots    = 1
SWEP.Primary.Cone        = 0.007
SWEP.Primary.ClipSize    = 60
SWEP.Primary.Delay       = 0.09
SWEP.Primary.DefaultClip = 120
SWEP.Primary.Automatic   = true
SWEP.Primary.Ammo        = "ar2"

SWEP.MuzzleEffectScale = 1.7

SWEP.PenetrateCount = 2
SWEP.PenetrateMax   = 16

SWEP.IronsightSound = 3
SWEP.DrawSound      = { Sound("FarCry3/weapons/deploy_lmg1.wav"), Sound("FarCry3/weapons/deploy_lmg2.wav") }
SWEP.HolsterSound   = { Sound("FarCry3/weapons/holster_lmg1.wav"), Sound("FarCry3/weapons/holster_lmg2.wav") }

SWEP.IronSightsPos = Vector(-2.34, -0.179, 1.82)
SWEP.IronSightsAng = Vector(-0.003, -0.071, 0.4)

SWEP.IronSightsShootPos = Vector(-2.34, -4.79, 1.82)
SWEP.IronSightsShootAng = Vector(-0.003, -0.071, 0.4)

SWEP.RunArmPos   = Vector(7.856, -2.451, -1.782)
SWEP.RunArmAngle = Vector(-10, 47.325, -17.587)

SWEP.ReloadAmmoTime      = 0.7
SWEP.ReloadAmmoTimeEmpty = 0.85

SWEP.DrawAnimEmpty         = -1
SWEP.Primary.AnimEmpty     = -1
SWEP.Primary.AnimIronEmpty = -1
SWEP.HolsterAnimEmpty      = -1
SWEP.TwitchAnimEmpty       = -1

SWEP.MagModel          = "models/weapons/FarCry3/w_u100_mag.mdl"
SWEP.MagDropTime       = 0.4
SWEP.WorldMagBodygroup = 2

SWEP.ModMenu_Pos  = Vector(0, -0.5, 0)
SWEP.ModMenu_Ang  = Angle(20, 90, 0)
SWEP.ModMenu_Zoom = 0.7

SWEP.MaxMods = 1
SWEP.Mods    = {
    ["Magazines"] = {
        ["Extended Magazine"] = {
            icon      = "vgui/icons/FarCry3/attachments/extendedmag.png",
            magextend = 60
        }
    },
    ["Sights"] = {
        ["Red Dot Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reddot.png",
            bodygroup = {group = 1, sub = 1},
            ironpos   = Vector(-2.34, -3.001, 1.218),
            ironang   = Vector(0, -0.071, 0.4),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_03"),
            dotsize   = 125,
            scopesize = 0.39,
            scopepos  = Vector(0, 1, 1.38),
            scopebox  = Vector(1.5, 1, 1)
        },
        ["Reflex Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reflex.png",
            bodygroup = {group = 1, sub = 2},
            ironpos   = Vector(-2.34, -2.566, 1.197),
            ironang   = Vector(0, -0.071, 0.4),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_02"),
            dotsize   = 150,
            scopesize = 0.49,
            scopepos  = Vector(0, 1, 1.37)
        },
        ["Optical Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/optical.png",
            bodygroup = {group = 1, sub = 3},
            ironpos   = Vector(-2.34, 3.348, 1.32),
            ironang   = Vector(0, -0.071, 0.4),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_04"),
            dotsize   = 150,
            scopesize = 0.5,
            scopepos  = Vector(0, 1, 1.29)
        },
        ["Marksman Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/acog.png",
            bodygroup = {group = 1, sub = 4},
            ironpos   = Vector(-2.34, -0.181, 1.24),
            ironang   = Vector(-0, -0.071, 0.4),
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
    "Deep Jungle",
    "Fire",
    "Black",
    "White",
}

list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})