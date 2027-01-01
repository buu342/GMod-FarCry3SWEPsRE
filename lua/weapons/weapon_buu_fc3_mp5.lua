AddCSLuaFile()
CLASSNAME = "weapon_buu_fc3_mp5"

SWEP.PrintName   = "MP5"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "SMGs"
SWEP.Purpose     = "The MP5 is renowned for solid accuracy, good handling, and a high rate of fire."

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 2
SWEP.SlotPos = 0

SWEP.ViewModel  = "models/weapons/FarCry3/c_mp5.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_mp5.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "rifle"
SWEP.ViewModelFOV = 48

SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/mp5/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/mp5/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/mp5/exterior/shoot-03.wav"),
    Sound("^FarCry3/weapons/mp5/exterior/shoot-04.wav"),
    Sound("^FarCry3/weapons/mp5/exterior/shoot-05.wav"),
    Sound("^FarCry3/weapons/mp5/exterior/shoot-06.wav"),
    Sound("^FarCry3/weapons/mp5/exterior/shoot-07.wav"),
    Sound("^FarCry3/weapons/mp5/exterior/shoot-08.wav"),
    Sound("^FarCry3/weapons/mp5/exterior/shoot-09.wav"),
    Sound("^FarCry3/weapons/mp5/exterior/shoot-10.wav"),
    Sound("^FarCry3/weapons/mp5/exterior/shoot-11.wav"),
    Sound("^FarCry3/weapons/mp5/exterior/shoot-12.wav"),
    Sound("^FarCry3/weapons/mp5/exterior/shoot-13.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/mp5/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/mp5/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/mp5/interior/shoot-03.wav"),
    Sound("^FarCry3/weapons/mp5/interior/shoot-04.wav"),
    Sound("^FarCry3/weapons/mp5/interior/shoot-05.wav"),
    Sound("^FarCry3/weapons/mp5/interior/shoot-06.wav"),
    Sound("^FarCry3/weapons/mp5/interior/shoot-07.wav"),
    Sound("^FarCry3/weapons/mp5/interior/shoot-08.wav"),
    Sound("^FarCry3/weapons/mp5/interior/shoot-09.wav"),
    Sound("^FarCry3/weapons/mp5/interior/shoot-10.wav"),
    Sound("^FarCry3/weapons/mp5/interior/shoot-11.wav"),
    Sound("^FarCry3/weapons/mp5/interior/shoot-12.wav"),
    Sound("^FarCry3/weapons/mp5/interior/shoot-13.wav")
}
SWEP.Primary.SoundSilenced = {
    Sound("FarCry3/weapons/mp5/silenced/shoot-01.wav"),
    Sound("FarCry3/weapons/mp5/silenced/shoot-02.wav"),
    Sound("FarCry3/weapons/mp5/silenced/shoot-03.wav"),
    Sound("FarCry3/weapons/mp5/silenced/shoot-04.wav"),
    Sound("FarCry3/weapons/mp5/silenced/shoot-05.wav"),
    Sound("FarCry3/weapons/mp5/silenced/shoot-06.wav"),
    Sound("FarCry3/weapons/mp5/silenced/shoot-07.wav"),
    Sound("FarCry3/weapons/mp5/silenced/shoot-08.wav"),
    Sound("FarCry3/weapons/mp5/silenced/shoot-09.wav"),
    Sound("FarCry3/weapons/mp5/silenced/shoot-10.wav"),
    Sound("FarCry3/weapons/mp5/silenced/shoot-11.wav"),
    Sound("FarCry3/weapons/mp5/silenced/shoot-12.wav"),
    Sound("FarCry3/weapons/mp5/silenced/shoot-13.wav")
}
SWEP.Primary.Recoil      = 0.2
SWEP.Primary.Damage      = 20
SWEP.Primary.NumShots    = 1
SWEP.Primary.Cone        = 0.03
SWEP.Primary.ClipSize    = 24
SWEP.Primary.Delay       = 0.072
SWEP.Primary.DefaultClip = 48
SWEP.Primary.Automatic   = true
SWEP.Primary.Ammo        = "smg1"
SWEP.Primary.BurstTime   = 0.08

SWEP.MuzzleEffectScale = 1.2

SWEP.IronsightSound = 2
SWEP.DrawSound      = { Sound("FarCry3/weapons/deploy_smg1.wav"), Sound("FarCry3/weapons/deploy_smg2.wav") }
SWEP.HolsterSound   = { Sound("FarCry3/weapons/holster_smg1.wav"), Sound("FarCry3/weapons/holster_smg2.wav") }

SWEP.IronSightsPos = Vector(-4.205, -5.249, 1.547)
SWEP.IronSightsAng = Vector(0.975, -0.32, -2.994)

SWEP.IronSightsShootPos = Vector(-4.17, -10.249, 1.647)
SWEP.IronSightsShootAng = Vector(0.975, -0.32, -2.994)

SWEP.RunArmPos   = Vector(4.237, -4.304, -1.489)
SWEP.RunArmAngle = Vector(-10, 39.069, -20)

SWEP.ReloadAmmoTime      = 0.8
SWEP.ReloadAmmoTimeEmpty = 0.85

SWEP.CasingEffect      = "buu_fc3_shell_9mm"
SWEP.MagModel          = "models/weapons/FarCry3/w_mp5_mag.mdl"
SWEP.MagDropTime       = 0.3
SWEP.WorldMagBodygroup = 3

SWEP.ModMenu_Pos = Vector(0, 1.5, 0)

SWEP.MaxMods = 2
SWEP.Mods    = {
    ["Supressors"] = {
        ["Sound Suppressor"] = {
            icon       = "vgui/icons/FarCry3/attachments/supressor.png",
            bodygroup  = {group = 1, sub = 1},
            silencer   = true,
            menuoffset = Vector(0, 4.5, 0)
        }
    },
    ["Magazines"] = {
        ["Extended Magazine"] = {
            icon      = "vgui/icons/FarCry3/attachments/extendedmag.png",
            magextend = 6
        }
    },
    ["Sights"] = {
        ["Night Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/nightsight.png",
            bodygroup = {group = 2, sub = 1},
            extramod  = true
        },
        ["Red Dot Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reddot.png",
            bodygroup = {group = 2, sub = 2},
            ironpos   = Vector(-4.211, -6.374, 0.879),
            ironang   = Vector(-0.253, -0.253, -2.991),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_03"),
            dotsize   = 100,
            scopesize = 0.39,
            scopepos  = Vector(0, 1, 1.38),
            scopebox  = Vector(1.5, 1, 1)
        },
        ["Reflex Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reflex.png",
            bodygroup = {group = 2, sub = 3},
            ironpos   = Vector(-4.211, -7.337, 0.879),
            ironang   = Vector(-0.353, -0.253, -2.991),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_02"),
            dotsize   = 150,
            scopesize = 0.49,
            scopepos  = Vector(0, 1, 1.37)
        },
        ["Optical Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/optical.png",
            bodygroup = {group = 2, sub = 4},
            ironpos   = Vector(-4.271, 7.86, 1.039),
            ironang   = Vector(-0.232, -0.226, -2.991),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_04"),
            dotsize   = 100,
            scopesize = 0.5,
            scopepos  = Vector(0, 1, 1.29),
            extramod  = true
        },
        ["Marksman Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/acog.png",
            bodygroup = {group = 2, sub = 5},
            ironpos   = Vector(-4.311, 7.86, 0.879),
            ironang   = Vector(-0.04, -0.32, -2.991),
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
    "Old School",
    "Fire",
    "Black"
}

SWEP.FireModes = {
    {
        name = "Automatic",
        data = {
            ["Automatic"] = true,
            ["BurstFire"] = false
        }
    },
    {
        name = "Burst",
        data = {
            ["Automatic"] = false,
            ["BurstFire"] = true
        }
    },
}

-- Register for NPCs
list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})