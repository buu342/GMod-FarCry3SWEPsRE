AddCSLuaFile()
CLASSNAME = "weapon_buu_fc3_bz19"

SWEP.PrintName   = "BZ19"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "SMGs"
SWEP.Purpose     = "The BZ19 has solid power and accuracy. It doesn't have the fastest rate of fire in its class, but it does feature a large-capacity magazine capable of holding 64 rounds."

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 2
SWEP.SlotPos = 0

SWEP.ViewModel  = "models/weapons/FarCry3/c_bz19.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_bz19.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "rifle"
SWEP.ViewModelFOV = 43

SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/BZ19/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/BZ19/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/BZ19/exterior/shoot-03.wav"),
    Sound("^FarCry3/weapons/BZ19/exterior/shoot-04.wav"),
    Sound("^FarCry3/weapons/BZ19/exterior/shoot-05.wav"),
    Sound("^FarCry3/weapons/BZ19/exterior/shoot-06.wav"),
    Sound("^FarCry3/weapons/BZ19/exterior/shoot-07.wav"),
    Sound("^FarCry3/weapons/BZ19/exterior/shoot-08.wav"),
    Sound("^FarCry3/weapons/BZ19/exterior/shoot-09.wav"),
    Sound("^FarCry3/weapons/BZ19/exterior/shoot-10.wav"),
    Sound("^FarCry3/weapons/BZ19/exterior/shoot-11.wav"),
    Sound("^FarCry3/weapons/BZ19/exterior/shoot-12.wav"),
    Sound("^FarCry3/weapons/BZ19/exterior/shoot-13.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/BZ19/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/BZ19/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/BZ19/interior/shoot-03.wav"),
    Sound("^FarCry3/weapons/BZ19/interior/shoot-04.wav"),
    Sound("^FarCry3/weapons/BZ19/interior/shoot-05.wav"),
    Sound("^FarCry3/weapons/BZ19/interior/shoot-06.wav"),
    Sound("^FarCry3/weapons/BZ19/interior/shoot-07.wav"),
    Sound("^FarCry3/weapons/BZ19/interior/shoot-08.wav"),
    Sound("^FarCry3/weapons/BZ19/interior/shoot-09.wav"),
    Sound("^FarCry3/weapons/BZ19/interior/shoot-10.wav"),
    Sound("^FarCry3/weapons/BZ19/interior/shoot-11.wav"),
    Sound("^FarCry3/weapons/BZ19/interior/shoot-12.wav"),
    Sound("^FarCry3/weapons/BZ19/interior/shoot-13.wav")
}
SWEP.Primary.SoundSilenced = {
    Sound("FarCry3/weapons/BZ19/silenced/shoot-01.wav"),
    Sound("FarCry3/weapons/BZ19/silenced/shoot-02.wav"),
    Sound("FarCry3/weapons/BZ19/silenced/shoot-03.wav"),
    Sound("FarCry3/weapons/BZ19/silenced/shoot-04.wav"),
    Sound("FarCry3/weapons/BZ19/silenced/shoot-05.wav"),
    Sound("FarCry3/weapons/BZ19/silenced/shoot-06.wav"),
    Sound("FarCry3/weapons/BZ19/silenced/shoot-07.wav"),
    Sound("FarCry3/weapons/BZ19/silenced/shoot-08.wav"),
    Sound("FarCry3/weapons/BZ19/silenced/shoot-09.wav"),
    Sound("FarCry3/weapons/BZ19/silenced/shoot-10.wav"),
    Sound("FarCry3/weapons/BZ19/silenced/shoot-11.wav"),
    Sound("FarCry3/weapons/BZ19/silenced/shoot-12.wav"),
    Sound("FarCry3/weapons/BZ19/silenced/shoot-13.wav")
}
SWEP.Primary.Recoil      = 0.2
SWEP.Primary.Damage      = 24
SWEP.Primary.NumShots    = 1
SWEP.Primary.Cone        = 0.025
SWEP.Primary.ClipSize    = 64
SWEP.Primary.Delay       = 0.085
SWEP.Primary.DefaultClip = 128
SWEP.Primary.Automatic   = true
SWEP.Primary.Ammo        = "smg1"

SWEP.MuzzleEffectScale = 1.2

SWEP.IronsightSound = 2
SWEP.DrawSound      = { Sound("FarCry3/weapons/deploy_smg1.wav"), Sound("FarCry3/weapons/deploy_smg2.wav") }
SWEP.HolsterSound   = { Sound("FarCry3/weapons/holster_smg1.wav"), Sound("FarCry3/weapons/holster_smg2.wav") }

SWEP.IronSightsPos = Vector(-3.245, -9.311, 1.44)
SWEP.IronSightsAng = Vector(-0.301, -0.16, -1.984)

SWEP.IronSightsShootPos = Vector(-3.241, -12.249, 1.44)
SWEP.IronSightsShootAng = Vector(-0.39, -0.186, -1.984)

SWEP.RunArmPos   = Vector(6.519, -4.304, -1.851)
SWEP.RunArmAngle = Vector(-10, 39.069, -20)

SWEP.ReloadAmmoTime      = 0.73
SWEP.ReloadAmmoTimeEmpty = 0.85

SWEP.Primary.AnimIronEmpty = -1

SWEP.CasingEffect      = "buu_fc3_shell_9mm"
SWEP.MagModel          = "models/weapons/FarCry3/w_bz19_mag.mdl"
SWEP.MagDropTime       = 0.25
SWEP.WorldMagBodygroup = 3

SWEP.ModMenu_Pos = Vector(0, 1.5, 0)

SWEP.MaxMods = 2
SWEP.Mods    = {
    ["Supressors"] = {
        ["Sound Suppressor"] = {
            icon       = "vgui/icons/FarCry3/attachments/supressor.png",
            bodygroup  = {group = 1, sub = 1},
            silencer   = true,
            menuoffset = Vector(0, 4, 0)
        }
    },
    ["Sights"] = {
        ["Red Dot Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reddot.png",
            bodygroup = {group = 2, sub = 1},
            ironpos   = Vector(-3.31, -5.279, 0.49),
            ironang   = Vector(-0.35, -0.231, -1.981),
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
            ironpos   = Vector(-3.31, -6.262, 0.469),
            ironang   = Vector(-0.35, -0.231, -1.981),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_02"),
            dotsize   = 150,
            scopesize = 0.49,
            scopepos  = Vector(0, 1, 1.37)
        },
        ["Optical Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/optical.png",
            bodygroup = {group = 2, sub = 3},
            ironpos   = Vector(-3.381, 14.96, 0.639),
            ironang   = Vector(-0.181, -0.231, -1.981),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_04"),
            dotsize   = 100,
            scopesize = 0.5,
            scopepos  = Vector(0, 1, 1.29),
        },
        ["Marksman Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/acog.png",
            bodygroup = {group = 2, sub = 4},
            ironpos   = Vector(-3.381, 14.958, 0.639),
            ironang   = Vector(-0.355, -0.231, -1.981),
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
    "Hazard",
    "Fire",
    "Tribal"
}

-- Register for NPCs
list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})