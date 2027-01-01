AddCSLuaFile()
CLASSNAME = "weapon_buu_fc3_vector"

SWEP.PrintName   = "Vector .45 ACP "
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "SMGs"
SWEP.Purpose     = "The Vector .45 ACP is a more recent design that enables an extremely high rate of fire without all the troublesome recoil. It's accurate and handles well in close quarters combat."

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 2
SWEP.SlotPos = 0

SWEP.ViewModel  = "models/weapons/FarCry3/c_vector.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_vector.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "smg"
SWEP.ViewModelFOV = 47

SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/Vector/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/Vector/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/Vector/exterior/shoot-03.wav"),
    Sound("^FarCry3/weapons/Vector/exterior/shoot-04.wav"),
    Sound("^FarCry3/weapons/Vector/exterior/shoot-05.wav"),
    Sound("^FarCry3/weapons/Vector/exterior/shoot-06.wav"),
    Sound("^FarCry3/weapons/Vector/exterior/shoot-07.wav"),
    Sound("^FarCry3/weapons/Vector/exterior/shoot-08.wav"),
    Sound("^FarCry3/weapons/Vector/exterior/shoot-09.wav"),
    Sound("^FarCry3/weapons/Vector/exterior/shoot-10.wav"),
    Sound("^FarCry3/weapons/Vector/exterior/shoot-11.wav"),
    Sound("^FarCry3/weapons/Vector/exterior/shoot-12.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/Vector/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/Vector/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/Vector/interior/shoot-03.wav"),
    Sound("^FarCry3/weapons/Vector/interior/shoot-04.wav"),
    Sound("^FarCry3/weapons/Vector/interior/shoot-05.wav"),
    Sound("^FarCry3/weapons/Vector/interior/shoot-06.wav"),
    Sound("^FarCry3/weapons/Vector/interior/shoot-07.wav"),
    Sound("^FarCry3/weapons/Vector/interior/shoot-08.wav"),
    Sound("^FarCry3/weapons/Vector/interior/shoot-09.wav"),
    Sound("^FarCry3/weapons/Vector/interior/shoot-10.wav"),
    Sound("^FarCry3/weapons/Vector/interior/shoot-11.wav"),
    Sound("^FarCry3/weapons/Vector/interior/shoot-12.wav")
}
SWEP.Primary.SoundSilenced = {
    Sound("FarCry3/weapons/Vector/silenced/shoot-01.wav"),
    Sound("FarCry3/weapons/Vector/silenced/shoot-02.wav"),
    Sound("FarCry3/weapons/Vector/silenced/shoot-03.wav"),
    Sound("FarCry3/weapons/Vector/silenced/shoot-04.wav"),
    Sound("FarCry3/weapons/Vector/silenced/shoot-05.wav"),
    Sound("FarCry3/weapons/Vector/silenced/shoot-06.wav"),
    Sound("FarCry3/weapons/Vector/silenced/shoot-07.wav"),
    Sound("FarCry3/weapons/Vector/silenced/shoot-08.wav"),
    Sound("FarCry3/weapons/Vector/silenced/shoot-09.wav"),
    Sound("FarCry3/weapons/Vector/silenced/shoot-10.wav"),
    Sound("FarCry3/weapons/Vector/silenced/shoot-11.wav")
}
SWEP.Primary.Recoil      = 0.15
SWEP.Primary.Damage      = 16
SWEP.Primary.NumShots    = 1
SWEP.Primary.Cone        = 0.015
SWEP.Primary.ClipSize    = 30
SWEP.Primary.Delay       = 0.045
SWEP.Primary.DefaultClip = 60
SWEP.Primary.Automatic   = true
SWEP.Primary.Ammo        = "smg1"

SWEP.MuzzleEffectScale = 1.2

SWEP.IronsightSound = 2
SWEP.DrawSound      = { Sound("FarCry3/weapons/deploy_pistol1.wav"), Sound("FarCry3/weapons/deploy_pistol2.wav") }
SWEP.HolsterSound   = { Sound("FarCry3/weapons/holster_pistol1.wav"), Sound("FarCry3/weapons/holster_pistol2.wav") }

SWEP.IronSightsPos = Vector(-3.421, -7.969, 0.898)
SWEP.IronSightsAng = Vector(-0.626, -0.139, -2.839)

SWEP.IronSightsShootPos = Vector(-3.406, -10.52, 0.898)
SWEP.IronSightsShootAng = Vector(-0.626, -0.139, -2.839)

SWEP.RunArmPos   = Vector(4.237, -4.304, -1.489)
SWEP.RunArmAngle = Vector(-10, 39.069, -20)

SWEP.ReloadAmmoTime      = 0.70
SWEP.ReloadAmmoTimeEmpty = 0.77

SWEP.Primary.AnimIronEmpty = -1

SWEP.CasingEffect      = "buu_fc3_shell_45"
SWEP.MagModel          = "models/weapons/FarCry3/w_vector_mag.mdl"
SWEP.MagDropTime       = 0.3
SWEP.WorldMagBodygroup = 3

SWEP.ModMenu_Pos  = Vector(0, -1.6, 1)
SWEP.ModMenu_Zoom = 0.5

SWEP.MaxMods = 3
SWEP.Mods    = {
    ["Supressors"] = {
        ["Sound Suppressor"] = {
            icon       = "vgui/icons/FarCry3/attachments/supressor.png",
            bodygroup  = {group = 1, sub = 1},
            silencer   = true,
            menuoffset = Vector(-3.5, 4, 0)
        }
    },
    ["Magazines"] = {
        ["Extended Magazine"] = {
            icon      = "vgui/icons/FarCry3/attachments/extendedmag.png",
            magextend = 20
        }
    },
    ["Sights"] = {
        ["Red Dot Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reddot.png",
            bodygroup = {group = 2, sub = 1},
            ironpos   = Vector(-3.421, -5.884, 0.899),
            ironang   = Vector(-0.422, -0.141, -2.84),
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
            ironpos   = Vector(-3.421, -7.363, 0.899),
            ironang   = Vector(-0.491, -0.072, -2.84),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_02"),
            dotsize   = 150,
            scopesize = 0.49,
            scopepos  = Vector(0, 1, 1.37)
        },
        ["Optical Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/optical.png",
            bodygroup = {group = 2, sub = 3},
            ironpos   = Vector(-3.461, 11.508, 1.161),
            ironang   = Vector(-0.42, -0.12, -2.84),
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
            ironpos   = Vector(-3.421, 10.614, 0.899),
            ironang   = Vector(-0.138, -0.03, -2.84),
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
    "Striped",
    "Hazard",
    "Sand",
    "2-Tone Black"
}

-- Register for NPCs
list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})