AddCSLuaFile()
CLASSNAME = "weapon_buu_fc3_ace"

SWEP.PrintName   = "ACE"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Assault Rifles"
SWEP.Purpose     = "This rugged rifle is essentially an Israeli version of the venerable AK47. It has the same solid all-around performance with a slightly faster rate of fire and a bigger punch."

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 2
SWEP.SlotPos = 1

SWEP.ViewModel  = "models/weapons/FarCry3/c_ace.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_ace.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "rifle"
SWEP.ViewModelFOV = 48

SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/ace/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/ace/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/ace/exterior/shoot-03.wav"),
    Sound("^FarCry3/weapons/ace/exterior/shoot-04.wav"),
    Sound("^FarCry3/weapons/ace/exterior/shoot-05.wav"),
    Sound("^FarCry3/weapons/ace/exterior/shoot-06.wav"),
    Sound("^FarCry3/weapons/ace/exterior/shoot-07.wav"),
    Sound("^FarCry3/weapons/ace/exterior/shoot-08.wav"),
    Sound("^FarCry3/weapons/ace/exterior/shoot-09.wav"),
    Sound("^FarCry3/weapons/ace/exterior/shoot-10.wav"),
    Sound("^FarCry3/weapons/ace/exterior/shoot-11.wav"),
    Sound("^FarCry3/weapons/ace/exterior/shoot-12.wav"),
    Sound("^FarCry3/weapons/ace/exterior/shoot-13.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/ace/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/ace/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/ace/interior/shoot-03.wav"),
    Sound("^FarCry3/weapons/ace/interior/shoot-04.wav"),
    Sound("^FarCry3/weapons/ace/interior/shoot-05.wav"),
    Sound("^FarCry3/weapons/ace/interior/shoot-06.wav"),
    Sound("^FarCry3/weapons/ace/interior/shoot-07.wav"),
    Sound("^FarCry3/weapons/ace/interior/shoot-08.wav"),
    Sound("^FarCry3/weapons/ace/interior/shoot-09.wav"),
    Sound("^FarCry3/weapons/ace/interior/shoot-10.wav"),
    Sound("^FarCry3/weapons/ace/interior/shoot-11.wav"),
    Sound("^FarCry3/weapons/ace/interior/shoot-12.wav"),
    Sound("^FarCry3/weapons/ace/interior/shoot-13.wav")
}
SWEP.Primary.SoundSilenced = {
    Sound("FarCry3/weapons/ace/silenced/shoot-01.wav"),
    Sound("FarCry3/weapons/ace/silenced/shoot-02.wav"),
    Sound("FarCry3/weapons/ace/silenced/shoot-03.wav"),
    Sound("FarCry3/weapons/ace/silenced/shoot-04.wav"),
    Sound("FarCry3/weapons/ace/silenced/shoot-05.wav"),
    Sound("FarCry3/weapons/ace/silenced/shoot-06.wav"),
    Sound("FarCry3/weapons/ace/silenced/shoot-07.wav"),
    Sound("FarCry3/weapons/ace/silenced/shoot-08.wav"),
    Sound("FarCry3/weapons/ace/silenced/shoot-09.wav"),
    Sound("FarCry3/weapons/ace/silenced/shoot-10.wav"),
    Sound("FarCry3/weapons/ace/silenced/shoot-11.wav"),
    Sound("FarCry3/weapons/ace/silenced/shoot-12.wav"),
    Sound("FarCry3/weapons/ace/silenced/shoot-13.wav")
}
SWEP.Primary.Recoil      = 0.7
SWEP.Primary.Damage      = 70
SWEP.Primary.NumShots    = 1
SWEP.Primary.Cone        = 0.005
SWEP.Primary.ClipSize    = 30
SWEP.Primary.Delay       = 0.092
SWEP.Primary.DefaultClip = 60
SWEP.Primary.Automatic   = true
SWEP.Primary.Ammo        = "ar2"

SWEP.MuzzleEffectScale = 1.4

SWEP.PenetrateCount = 2
SWEP.PenetrateMax   = 16

SWEP.IronsightSound = 3

SWEP.IronSightsPos = Vector(-2.651, -4.803, 1.08)
SWEP.IronSightsAng = Vector(-0.088, -0.03, -0.562)

SWEP.IronSightsShootPos = Vector(-2.652, -8.54, 1.08)
SWEP.IronSightsShootAng = Vector(-0.088, -0.03, -0.562)

SWEP.RunArmPos   = Vector(8.815, -4.351, -2.043)
SWEP.RunArmAngle = Vector(-10, 47.325, -17.587)

SWEP.ReloadAmmoTime      = 0.73
SWEP.ReloadAmmoTimeEmpty = 0.77

SWEP.DrawAnimEmpty         = -1
SWEP.Primary.AnimEmpty     = -1
SWEP.Primary.AnimIronEmpty = -1
SWEP.HolsterAnimEmpty      = -1
SWEP.TwitchAnimEmpty       = -1

SWEP.MagModel          = "models/weapons/FarCry3/w_ace_mag.mdl"
SWEP.MagDropTime       = 0.4
SWEP.MagEmptyBodygroup = 1
SWEP.WorldMagBodygroup = 3

SWEP.ModMenu_Pos  = Vector(0, 1, 0)
SWEP.ModMenu_Ang  = Angle(20, 90, 0)
SWEP.ModMenu_Zoom = 0.65

SWEP.MaxMods = 2
SWEP.Mods    = {
    ["Supressors"] = {
        ["Sound Suppressor"] = {
            icon       = "vgui/icons/FarCry3/attachments/supressor.png",
            bodygroup  = {group = 1, sub = 1},
            silencer   = true,
            menuoffset = Vector(0, 3.5, 0),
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
            ironpos   = Vector(-2.651, -7.005, 0.409),
            ironang   = Vector(-0.02, -0.03, -0.838),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_03"),
            dotsize   = 150,
            scopesize = 0.39,
            scopepos  = Vector(0, 1, 1.38),
            scopebox  = Vector(1.5, 1, 1)
        },
        ["Reflex Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reflex.png",
            bodygroup = {group = 2, sub = 2},
            ironpos   = Vector(-2.661, -6.781, 0.389),
            ironang   = Vector(-0.02, -0.03, -0.838),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_02"),
            dotsize   = 150,
            scopesize = 0.49,
            scopepos  = Vector(0, 1, 1.37)
        },
        ["Optical Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/optical.png",
            bodygroup = {group = 2, sub = 3},
            ironpos   = Vector(-2.651, 3.98, 0.469),
            ironang   = Vector(0.109, 0.019, -0.838),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_04"),
            dotsize   = 125,
            scopesize = 0.5,
            scopepos  = Vector(0, 1, 1.29)
        },
        ["Marksman Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/acog.png",
            bodygroup = {group = 2, sub = 4},
            ironpos   = Vector(-2.651, 3.976, 0.407),
            ironang   = Vector(-0.019, -0.03, -0.838),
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
    "Striped",
}

-- Register for NPCs
list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})