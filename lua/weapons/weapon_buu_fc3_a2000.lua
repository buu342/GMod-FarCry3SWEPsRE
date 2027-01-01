AddCSLuaFile()
CLASSNAME = "weapon_buu_fc3_a2000"

SWEP.PrintName   = "A2000"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "SMGs"
SWEP.Purpose     = "The A2000 is an average performer across the board, neither excelling nor faltering in any category when compared to other weapons in its class."

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 2
SWEP.SlotPos = 0

SWEP.ViewModel  = "models/weapons/FarCry3/c_a2000.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_a2000.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "smg"
SWEP.ViewModelFOV = 51

SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/A2000/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/A2000/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/A2000/exterior/shoot-03.wav"),
    Sound("^FarCry3/weapons/A2000/exterior/shoot-04.wav"),
    Sound("^FarCry3/weapons/A2000/exterior/shoot-05.wav"),
    Sound("^FarCry3/weapons/A2000/exterior/shoot-06.wav"),
    Sound("^FarCry3/weapons/A2000/exterior/shoot-07.wav"),
    Sound("^FarCry3/weapons/A2000/exterior/shoot-08.wav"),
    Sound("^FarCry3/weapons/A2000/exterior/shoot-09.wav"),
    Sound("^FarCry3/weapons/A2000/exterior/shoot-10.wav"),
    Sound("^FarCry3/weapons/A2000/exterior/shoot-11.wav"),
    Sound("^FarCry3/weapons/A2000/exterior/shoot-12.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/A2000/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/A2000/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/A2000/interior/shoot-03.wav"),
    Sound("^FarCry3/weapons/A2000/interior/shoot-04.wav"),
    Sound("^FarCry3/weapons/A2000/interior/shoot-05.wav"),
    Sound("^FarCry3/weapons/A2000/interior/shoot-06.wav"),
    Sound("^FarCry3/weapons/A2000/interior/shoot-07.wav"),
    Sound("^FarCry3/weapons/A2000/interior/shoot-08.wav"),
    Sound("^FarCry3/weapons/A2000/interior/shoot-09.wav"),
    Sound("^FarCry3/weapons/A2000/interior/shoot-10.wav"),
    Sound("^FarCry3/weapons/A2000/interior/shoot-11.wav"),
    Sound("^FarCry3/weapons/A2000/interior/shoot-12.wav")
}
SWEP.Primary.SoundSilenced = {
    Sound("FarCry3/weapons/A2000/silenced/shoot-01.wav"),
    Sound("FarCry3/weapons/A2000/silenced/shoot-02.wav"),
    Sound("FarCry3/weapons/A2000/silenced/shoot-03.wav"),
    Sound("FarCry3/weapons/A2000/silenced/shoot-04.wav"),
    Sound("FarCry3/weapons/A2000/silenced/shoot-05.wav"),
    Sound("FarCry3/weapons/A2000/silenced/shoot-06.wav"),
    Sound("FarCry3/weapons/A2000/silenced/shoot-07.wav"),
    Sound("FarCry3/weapons/A2000/silenced/shoot-08.wav"),
    Sound("FarCry3/weapons/A2000/silenced/shoot-09.wav"),
    Sound("FarCry3/weapons/A2000/silenced/shoot-10.wav"),
    Sound("FarCry3/weapons/A2000/silenced/shoot-11.wav"),
    Sound("FarCry3/weapons/A2000/silenced/shoot-12.wav"),
    Sound("FarCry3/weapons/A2000/silenced/shoot-13.wav"),
    Sound("FarCry3/weapons/A2000/silenced/shoot-14.wav")
}
SWEP.Primary.Recoil      = 0.2
SWEP.Primary.Damage      = 16
SWEP.Primary.NumShots    = 1
SWEP.Primary.Cone        = 0.03
SWEP.Primary.ClipSize    = 24
SWEP.Primary.Delay       = 0.072
SWEP.Primary.DefaultClip = 48
SWEP.Primary.Automatic   = true
SWEP.Primary.Ammo        = "smg1"

SWEP.MuzzleEffectScale = 0.8

SWEP.IronsightSound = 2
SWEP.DrawSound      = { Sound("FarCry3/weapons/deploy_smg1.wav"), Sound("FarCry3/weapons/deploy_smg2.wav") }
SWEP.HolsterSound   = { Sound("FarCry3/weapons/holster_smg1.wav"), Sound("FarCry3/weapons/holster_smg2.wav") }

SWEP.IronSightsPos = Vector(-3.491, -3.97, 1.238)
SWEP.IronSightsAng = Vector(-0.292, 0.05, 2.388)

SWEP.IronSightsShootPos = Vector(-3.651, -7.545, 1.22)
SWEP.IronSightsShootAng = Vector(0.181, 0.035, 2.388)

SWEP.RunArmPos   = Vector(4.53, -3.039, -2.099)
SWEP.RunArmAngle = Vector(-10, 39.069, -20)

SWEP.ReloadAmmoTime      = 0.73
SWEP.ReloadAmmoTimeEmpty = 0.77

SWEP.Primary.AnimIronEmpty = -1

SWEP.CasingEffect      = "buu_fc3_shell_9mm"
SWEP.MagModel          = "models/weapons/FarCry3/w_a2000_mag.mdl"
SWEP.MagDropTime       = 0.3
SWEP.WorldMagBodygroup = 3

SWEP.ModMenu_Pos  = Vector(0, 0.1, -0.5)
SWEP.ModMenu_Zoom = 0.46

SWEP.MaxMods = 2
SWEP.Mods    = {
    ["Supressors"] = {
        ["Sound Suppressor"] = {
            icon       = "vgui/icons/FarCry3/attachments/supressor.png",
            bodygroup  = {group = 1, sub = 1},
            silencer   = true,
            menuoffset = Vector(-2, 4, -1)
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
            ironpos   = Vector(-3.491, -3.001, 0.189),
            ironang   = Vector(-0.151, -0.11, 2.39),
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
            ironpos   = Vector(-3.491, -3.501, 0.209),
            ironang   = Vector(-0.22, -0.11, 2.39),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_02"),
            dotsize   = 125,
            scopesize = 0.49,
            scopepos  = Vector(0, 1, 1.37)
        },
        ["Optical Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/optical.png",
            bodygroup = {group = 2, sub = 3},
            ironpos   = Vector(-3.5, 7.389, 0.354),
            ironang   = Vector(-0.188, -0.11, 2.39),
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
            ironpos   = Vector(-3.491, 7.389, 0.266),
            ironang   = Vector(-0.222, -0.11, 2.39),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_01"),
            dotsize   = 100,
            scopesize = 0.48,
            scopepos  = Vector(0, 0, 1.38),
            extramod  = true
        },
    }
}

SWEP.PaintJobs = {
    "Dry Lands",
    "Jungle",
    "Fire",
    "Black",
    "2-Tone Black",
    "Deep Jungle"
}

-- Register for NPCs
list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})