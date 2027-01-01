AddCSLuaFile()
CLASSNAME = "weapon_buu_fc3_m133"

SWEP.PrintName   = "M133"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Shotguns"
SWEP.Purpose     = "The M133 is a pump-action shotgun with a shorter barrel that disperses buckshot in a wider pattern. It excels at clearing out rooms and hits hard close up."

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 3
SWEP.SlotPos = 0

SWEP.ViewModel  = "models/weapons/FarCry3/c_m133.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_m133.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "shotgun"
SWEP.ViewModelFOV = 50

SWEP.Primary.SingleShotSound = true
SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/M133/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/M133/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/M133/exterior/shoot-03.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/M133/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/M133/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/M133/interior/shoot-03.wav"),
}
SWEP.Primary.Recoil      = 6
SWEP.Primary.Damage      = 25
SWEP.Primary.NumShots    = 12
SWEP.Primary.Cone        = 0.1
SWEP.Primary.ClipSize    = 7
SWEP.Primary.Delay       = 1.3
SWEP.Primary.DefaultClip = 14
SWEP.Primary.Automatic   = false
SWEP.Primary.Ammo        = "buckshot"

SWEP.IronsightSound = 3
SWEP.DrawSound      = { Sound("FarCry3/weapons/deploy_shotgun1.wav"), Sound("FarCry3/weapons/deploy_shotgun2.wav") }
SWEP.HolsterSound   = { Sound("FarCry3/weapons/holster_shotgun1.wav"), Sound("FarCry3/weapons/holster_shotgun2.wav") }
SWEP.CrosshairType  = 3

SWEP.IronSightsPos = Vector(-2.161, -2.553, 1.417)
SWEP.IronSightsAng = Vector(0.259, -0.21, -0.009)

SWEP.RunArmPos   = Vector(10.439, -1.81, -2.54)
SWEP.RunArmAngle = Vector(-5.554, 49.867, -10)

SWEP.ReloadAmmoTime      = 0.6
SWEP.ReloadAmmoTimeEmpty = 0.7

SWEP.DrawAnimEmpty         = -1
SWEP.HolsterAnimEmpty      = -1
SWEP.TwitchAnimEmpty       = -1

SWEP.CasingEffect = "buu_fc3_shell_12g"

SWEP.Shotgun     = true
SWEP.DestroyDoor = true

SWEP.ModMenu_Pos  = Vector(0, -1.7, 0)
SWEP.ModMenu_Zoom = 0.65

SWEP.MaxMods = 0
SWEP.Mods    = {
    ["Magazines"] = {
        ["Extended Magazine"] = {
            icon      = "vgui/icons/FarCry3/attachments/extendedmag.png",
            magextend = 4,
            extramod = true
        }
    },
    ["Sights"] = {
        ["Night Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/nightsight.png",
            bodygroup = {group = 1, sub = 1},
            extramod = true
        },
        ["Red Dot Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reddot.png",
            bodygroup = {group = 1, sub = 2},
            ironpos   = Vector(-2.181, -0.664, 0.28),
            ironang   = Vector(0.07, -0.26, 0.564),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_03"),
            dotsize   = 100,
            scopesize = 0.39,
            scopepos  = Vector(0, 1, 1.38),
            scopebox  = Vector(1.5, 1, 1),
            extramod = true
        },
        ["Reflex Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reflex.png",
            bodygroup = {group = 1, sub = 3},
            ironpos   = Vector(-2.161, 0, 0.3),
            ironang   = Vector(-0.071, -0.141, 0.514),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_02"),
            dotsize   = 150,
            scopesize = 0.49,
            scopepos  = Vector(0, 1, 1.37),
            extramod = true
        },
        ["Optical Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/optical.png",
            bodygroup = {group = 1, sub = 4},
            ironpos   = Vector(-2.181, 2.66, 0.43),
            ironang   = Vector(-0.13, -0.201, 0.56),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_04"),
            dotsize   = 150,
            scopesize = 0.5,
            scopepos  = Vector(0, 1, 1.29),
            extramod  = true
        },
        ["Marksman Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/acog.png",
            bodygroup = {group = 1, sub = 5},
            ironpos   = Vector(-2.181, 2.66, 0.33),
            ironang   = Vector(-0.06, -0.201, 0.56),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_01"),
            dotsize   = 150,
            scopesize = 0.48,
            scopepos  = Vector(0, 0, 1.38),
            extramod  = true
        }
    }
}

SWEP.PaintJobs = {
    "Dry Lands",
    "Jungle",
    "Fire",
    "Wood",
    "White",
    "Black"
}

-- Register for NPCs
list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})