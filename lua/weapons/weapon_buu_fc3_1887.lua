AddCSLuaFile()
CLASSNAME = "weapon_buu_fc3_1887"

SWEP.PrintName   = "1887"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Shotguns"
SWEP.Purpose     = "A classic lever-action shotgun that is devastating in close quarters. This variant has a 28-inch barrel which gives a slightly more range than other shotguns. "

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 3
SWEP.SlotPos = 0

SWEP.ViewModel  = "models/weapons/FarCry3/c_1887.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_1887.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "shotgun"
SWEP.ViewModelFOV = 50

SWEP.Primary.SingleShotSound = true
SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/1887/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/1887/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/1887/exterior/shoot-03.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/1887/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/1887/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/1887/interior/shoot-03.wav"),
}
SWEP.Primary.Recoil      = 6
SWEP.Primary.Damage      = 9
SWEP.Primary.NumShots    = 12
SWEP.Primary.Cone        = 0.085
SWEP.Primary.ClipSize    = 7
SWEP.Primary.Delay       = 1.7
SWEP.Primary.DefaultClip = 14
SWEP.Primary.Automatic   = false
SWEP.Primary.Ammo        = "buckshot"

SWEP.IronsightSound = 3
SWEP.DrawSound      = { Sound("FarCry3/weapons/deploy_shotgun1.wav"), Sound("FarCry3/weapons/deploy_shotgun2.wav") }
SWEP.HolsterSound   = { Sound("FarCry3/weapons/holster_shotgun1.wav"), Sound("FarCry3/weapons/holster_shotgun2.wav") }
SWEP.CrosshairType  = 3

SWEP.IronSightsPos = Vector(-3.911, -7.271, 1.759)
SWEP.IronSightsAng = Vector(1.75, 0.439, 1.835)

SWEP.RunArmPos   = Vector(7.78, -6.936, -1.76)
SWEP.RunArmAngle = Vector(-5.554, 52.256, -10)

SWEP.ReloadAmmoTime = 0.6

SWEP.DrawAnimEmpty         = -1
SWEP.Primary.AnimEmpty     = -1
SWEP.Primary.AnimIronEmpty = -1
SWEP.ReloadAnimEmpty       = -1
SWEP.HolsterAnimEmpty      = -1
SWEP.TwitchAnimEmpty       = -1

SWEP.CasingEffect = "buu_fc3_shell_12g"

SWEP.Shotgun     = true
SWEP.DestroyDoor = true

SWEP.ModMenu_Pos  = Vector(0, -2.7, 3)
SWEP.ModMenu_Ang  = Angle(25, 90, 0) 
SWEP.ModMenu_Zoom = 0.62

SWEP.MaxMods = 1
SWEP.Mods    = {
    ["Magazines"] = {
        ["Extended Magazine"] = {
            icon      = "vgui/icons/FarCry3/attachments/extendedmag.png",
            magextend = 2
        }
    },
    ["Sights"] = {
        ["Night Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/nightsight.png",
            bodygroup = {group = 1, sub = 1}
        },
        ["Red Dot Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reddot.png",
            bodygroup = {group = 1, sub = 2},
            ironpos = Vector(-3.83, -5.016, 0.43),
            ironang = Vector(1.75, 0.439, 1.835),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_03"),
            dotsize   = 100,
            scopesize = 0.39,
            scopepos  = Vector(0, 1, 1.38),
            scopebox  = Vector(1.5, 1, 1)
        },
        ["Reflex Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reflex.png",
            bodygroup = {group = 1, sub = 3},
            ironpos = Vector(-3.83, -5.02, 0.43),
            ironang = Vector(1.889, 0.509, 1.84),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_02"),
            dotsize   = 150,
            scopesize = 0.49,
            scopepos  = Vector(0, 1, 1.37)
        },
        ["Optical Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/optical.png",
            bodygroup = {group = 1, sub = 4},
            ironpos = Vector(-3.85, -3.02, 0.629),
            ironang = Vector(1.21, 0.37, 1.84),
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
            ironpos = Vector(-3.85, -3.02, 0.589),
            ironang = Vector(1, 0.37, 1.84),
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
    "Tribal",
    "Black",
    "White",
    "Striped"
}

-- Register for NPCs
list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})