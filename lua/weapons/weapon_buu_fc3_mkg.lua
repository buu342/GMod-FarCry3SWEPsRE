AddCSLuaFile()
CLASSNAME = "weapon_buu_fc3_mkg"

SWEP.PrintName   = "MKG"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "LMGs"
SWEP.Purpose     = "The MKG has an incredible rate of fire and excels at sending as much lead downrange as possible."

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 3
SWEP.SlotPos = 1

SWEP.ViewModel  = "models/weapons/FarCry3/c_mkg.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_mkg.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "rifle"
SWEP.ViewModelFOV = 52

SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/MKG/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/MKG/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/MKG/exterior/shoot-03.wav"),
    Sound("^FarCry3/weapons/MKG/exterior/shoot-04.wav"),
    Sound("^FarCry3/weapons/MKG/exterior/shoot-05.wav"),
    Sound("^FarCry3/weapons/MKG/exterior/shoot-06.wav"),
    Sound("^FarCry3/weapons/MKG/exterior/shoot-07.wav"),
    Sound("^FarCry3/weapons/MKG/exterior/shoot-08.wav"),
    Sound("^FarCry3/weapons/MKG/exterior/shoot-09.wav"),
    Sound("^FarCry3/weapons/MKG/exterior/shoot-10.wav"),
    Sound("^FarCry3/weapons/MKG/exterior/shoot-11.wav"),
    Sound("^FarCry3/weapons/MKG/exterior/shoot-12.wav"),
    Sound("^FarCry3/weapons/MKG/exterior/shoot-13.wav"),
    Sound("^FarCry3/weapons/MKG/exterior/shoot-14.wav"),
    Sound("^FarCry3/weapons/MKG/exterior/shoot-15.wav"),
    Sound("^FarCry3/weapons/MKG/exterior/shoot-16.wav"),
    Sound("^FarCry3/weapons/MKG/exterior/shoot-17.wav"),
    Sound("^FarCry3/weapons/MKG/exterior/shoot-18.wav"),
    Sound("^FarCry3/weapons/MKG/exterior/shoot-19.wav"),
    Sound("^FarCry3/weapons/MKG/exterior/shoot-20.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/MKG/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/MKG/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/MKG/interior/shoot-03.wav"),
    Sound("^FarCry3/weapons/MKG/interior/shoot-04.wav"),
    Sound("^FarCry3/weapons/MKG/interior/shoot-05.wav"),
    Sound("^FarCry3/weapons/MKG/interior/shoot-06.wav"),
    Sound("^FarCry3/weapons/MKG/interior/shoot-07.wav"),
    Sound("^FarCry3/weapons/MKG/interior/shoot-08.wav"),
    Sound("^FarCry3/weapons/MKG/interior/shoot-09.wav"),
    Sound("^FarCry3/weapons/MKG/interior/shoot-10.wav"),
    Sound("^FarCry3/weapons/MKG/interior/shoot-11.wav"),
    Sound("^FarCry3/weapons/MKG/interior/shoot-12.wav"),
    Sound("^FarCry3/weapons/MKG/interior/shoot-13.wav"),
    Sound("^FarCry3/weapons/MKG/interior/shoot-14.wav"),
    Sound("^FarCry3/weapons/MKG/interior/shoot-15.wav"),
    Sound("^FarCry3/weapons/MKG/interior/shoot-16.wav"),
    Sound("^FarCry3/weapons/MKG/interior/shoot-17.wav"),
    Sound("^FarCry3/weapons/MKG/interior/shoot-18.wav"),
    Sound("^FarCry3/weapons/MKG/interior/shoot-19.wav"),
    Sound("^FarCry3/weapons/MKG/interior/shoot-20.wav")
}
SWEP.Primary.Recoil      = 0.9
SWEP.Primary.Damage      = 55
SWEP.Primary.NumShots    = 1
SWEP.Primary.Cone        = 0.007
SWEP.Primary.ClipSize    = 80
SWEP.Primary.Delay       = 0.06
SWEP.Primary.DefaultClip = 160
SWEP.Primary.Automatic   = true
SWEP.Primary.Ammo        = "ar2"

SWEP.MuzzleEffectScale = 1.7

SWEP.PenetrateCount = 2
SWEP.PenetrateMax   = 16

SWEP.IronsightSound = 3
SWEP.DrawSound      = { Sound("FarCry3/weapons/deploy_lmg1.wav"), Sound("FarCry3/weapons/deploy_lmg2.wav") }
SWEP.HolsterSound   = { Sound("FarCry3/weapons/holster_lmg1.wav"), Sound("FarCry3/weapons/holster_lmg2.wav") }

SWEP.IronSightsPos = Vector(-3.34, -4.45, 2.078)
SWEP.IronSightsAng = Vector(-0.281, -0.281, -0.518)

SWEP.IronSightsShootPos = Vector(-3.35, -6.718, 2.079)
SWEP.IronSightsShootAng = Vector(-0.281, -0.281, -1.02)

SWEP.RunArmPos   = Vector(9.909, -2.931, -2.211)
SWEP.RunArmAngle = Vector(-10, 47.325, -17.587)

SWEP.ReloadAmmoTime = 0.9

SWEP.DrawAnimEmpty         = -1
SWEP.Primary.AnimEmpty     = -1
SWEP.Primary.AnimIronEmpty = -1
SWEP.HolsterAnimEmpty      = -1
SWEP.TwitchAnimEmpty       = -1

SWEP.MagModel          = "models/weapons/FarCry3/w_mkg_mag.mdl"
SWEP.MagDropTime       = 0.28
SWEP.MagEmptyBodygroup = 1
SWEP.WorldMagBodygroup = 2

SWEP.ModMenu_Pos  = Vector(0, -3.5, 0)
SWEP.ModMenu_Zoom = 0.55

SWEP.MaxMods = 2
SWEP.Mods    = {
    ["Magazines"] = {
        ["Extended Magazine"] = {
            icon      = "vgui/icons/FarCry3/attachments/extendedmag.png",
            magextend = 10,
        }
    },
    ["Sights"] = {
        ["Red Dot Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reddot.png",
            bodygroup = {group = 1, sub = 1},
            ironpos   = Vector(-3.3, -12.754, 1.169),
            ironang   = Vector(-0.281, -0.281, -0.35),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_03"),
            dotsize   = 150,
            scopesize = 0.39,
            scopepos  = Vector(0, 1, 1.38),
            scopebox  = Vector(1.5, 1, 1)
        },
        ["Reflex Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reflex.png",
            bodygroup = {group = 1, sub = 2},
            ironpos   = Vector(-3.32, -10.096, 1.169),
            ironang   = Vector(-0.281, -0.281, -0.35),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_02"),
            dotsize   = 150,
            scopesize = 0.49,
            scopepos  = Vector(0, 1, 1.37)
        },
        ["Optical Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/optical.png",
            bodygroup = {group = 1, sub = 3},
            ironpos   = Vector(-3.3, -10.391, 1.309),
            ironang   = Vector(-0.42, -0.21, 0.054),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_04"),
            dotsize   = 150,
            scopesize = 0.5,
            scopepos  = Vector(0, 1, 1.29)
        },
        ["Marksman Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/acog.png",
            bodygroup = {group = 1, sub = 4},
            ironpos   = Vector(-3.3, -11.051, 1.21),
            ironang   = Vector(-0.281, -0.281, -0.355),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_01"),
            dotsize   = 150,
            scopesize = 0.48,
            scopepos  = Vector(0, 0, 1.38)
        }
    }
}


SWEP.PaintJobs = {
    "Dry Lands",
    "Jungle",
    "Deep Jungle",
    "Sand",
    "Old School",
    "Fire",
}

list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})