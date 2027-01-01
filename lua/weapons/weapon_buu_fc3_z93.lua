AddCSLuaFile()
CLASSNAME = "weapon_buu_fc3_z93"

SWEP.PrintName   = "Z93"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Sniper Rifles"
SWEP.Purpose     = "No rifle hits harder at long range than this .50 calibr beast. Simply put, it kills what it hits."

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 3
SWEP.SlotPos = 2

SWEP.ViewModel  = "models/weapons/FarCry3/c_z93.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_z93.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "rifle"
SWEP.ViewModelFOV = 53

SWEP.Primary.SingleShotSound = true
SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/z93/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/z93/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/z93/exterior/shoot-03.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/z93/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/z93/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/z93/interior/shoot-03.wav")
}
SWEP.Primary.SoundSilenced = {
    Sound("FarCry3/weapons/z93/silenced/shoot-01.wav"),
    Sound("FarCry3/weapons/z93/silenced/shoot-02.wav"),
    Sound("FarCry3/weapons/z93/silenced/shoot-03.wav")
}

SWEP.Primary.Damage      = 114
SWEP.Primary.Recoil      = 5
SWEP.Primary.NumShots    = 1
SWEP.Primary.Cone        = 0.0001
SWEP.Primary.ClipSize    = 5
SWEP.Primary.Delay       = 2
SWEP.Primary.DefaultClip = 10
SWEP.Primary.Automatic   = false
SWEP.Primary.Ammo        = "XBowBolt"

SWEP.Sniper      = true
SWEP.ScopeScale  = 0.5
SWEP.SniperZoom  = 30
SWEP.SniperZoom2 = 20
SWEP.AutoSniper  = true

SWEP.IronsightFOV = 65

SWEP.PenetrateCount = 3
SWEP.PenetrateMax   = 32

SWEP.IronsightSound = 3
SWEP.DrawSound      = { Sound("FarCry3/weapons/deploy_shotgun1.wav"), Sound("FarCry3/weapons/deploy_shotgun2.wav") }
SWEP.HolsterSound   = { Sound("FarCry3/weapons/holster_shotgun1.wav"), Sound("FarCry3/weapons/holster_shotgun2.wav") }
SWEP.CrosshairType  = 2

SWEP.Scope3DModel    = "models/weapons/FarCry3/c_z93_scope.mdl"
SWEP.Scope3DZoom     = 1
SWEP.Scope3DPos      = Vector(0, 0.024, 0.036)
SWEP.ScopeScale      = 0.7
SWEP.IronsightReload = true

SWEP.IronSightsPos = Vector(-2.699, -6, 0.839)
SWEP.IronSightsAng = Vector(0, 0, 3.369)

SWEP.IronSightsShootPos = SWEP.IronSightsPos
SWEP.IronSightsShootAng = SWEP.IronSightsAng

SWEP.RunArmPos   = Vector(11.09, -9.988, -6.132)
SWEP.RunArmAngle = Vector(-1.752, 70, -17.4)

SWEP.ReloadAmmoTime      = 0.8
SWEP.ReloadAmmoTimeEmpty = 0.9

SWEP.Primary.AnimIron      = ACT_VM_PRIMARYATTACK
SWEP.Primary.AnimIronEmpty = ACT_VM_PRIMARYATTACK_EMPTY
SWEP.DrawAnimEmpty         = -1
SWEP.Primary.AnimIronEmpty = -1
SWEP.HolsterAnimEmpty      = -1
SWEP.TwitchAnimEmpty       = -1

SWEP.CasingEffect = "buu_fc3_shell_50"

SWEP.MagModel          = "models/weapons/FarCry3/w_z93_mag.mdl"
SWEP.MagDropTime       = 0.25
SWEP.MagEmptyBodygroup = 1
SWEP.WorldMagBodygroup = 3

SWEP.ModMenu_Pos  = Vector(0, 8, -3)
SWEP.ModMenu_Ang  = Angle(20, 90, 0)
SWEP.ModMenu_Zoom = 0.6

SWEP.MaxMods = 3
SWEP.Mods    = {
    ["Supressors"] = {
        ["Muzzle Break"] = {
            icon       = "vgui/icons/FarCry3/attachments/muzzlebreak.png",
            bodygroup  = {group = 1, sub = 2},
            menuoffset = Vector(0, -2.5, 0),
            alwayson   = true,
            extramod   = true
        },
        ["Sound Suppressor"] = {
            icon       = "vgui/icons/FarCry3/attachments/supressor.png",
            bodygroup  = {group = 1, sub = 1},
            silencer   = true,
            menuoffset = Vector(0, 2.5, 0)
        }
    }, 
    ["Magazines"] = {
        ["Extended Magazine"] = {
            icon      = "vgui/icons/FarCry3/attachments/extendedmag.png",
            magextend = 5
        }
    },
    ["Sights"] = {
        ["Illuminated Scope"] = {
            icon       = "vgui/icons/FarCry3/attachments/illuminatedscope.png",
            bodygroup  = {group = 2, sub = 1},
            snipertex  = "scope/FC3Scope_Illuminated",
            sniperskin = 1
        },
        ["High Power Scope"] = {
            icon       = "vgui/icons/FarCry3/attachments/highpowerscope.png",
            bodygroup  = {group = 2, sub = 2},
            sniperzoom  = 25,
            sniperzoom2 = 10,
        }
    }
}

SWEP.PaintJobs = {
    "Dry Lands",
    "Jungle",
    "Hazard",
    "Deep Jungle",
    "Chrome",
    "Wood"
}

-- Register for NPCs
list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})