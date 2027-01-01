AddCSLuaFile()
CLASSNAME = "weapon_buu_fc3_svd"

SWEP.PrintName   = "SVD"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Sniper Rifles"
SWEP.Purpose     = "This battle-tested Soviet Bloc semi-automatic sniper rifle allows for quick follow-up shots at the expense of some accuracy and range. "

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 3
SWEP.SlotPos = 2

SWEP.ViewModel  = "models/weapons/FarCry3/c_svd.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_svd.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "rifle"
SWEP.ViewModelFOV = 60

SWEP.Primary.SingleShotSound = true
SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/SVD/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/SVD/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/SVD/exterior/shoot-03.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/SVD/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/SVD/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/SVD/interior/shoot-03.wav")
}
SWEP.Primary.SoundSilenced = {
    Sound("FarCry3/weapons/SVD/silenced/shoot-01.wav"),
    Sound("FarCry3/weapons/SVD/silenced/shoot-02.wav"),
    Sound("FarCry3/weapons/SVD/silenced/shoot-03.wav")
}

SWEP.Primary.Damage      = 70
SWEP.Primary.Recoil      = 5
SWEP.Primary.NumShots    = 1
SWEP.Primary.Cone        = 0.0007
SWEP.Primary.ClipSize    = 5
SWEP.Primary.Delay       = 0.2
SWEP.Primary.DefaultClip = 10
SWEP.Primary.Automatic   = false
SWEP.Primary.Ammo        = "XBowBolt"

SWEP.Sniper      = true
SWEP.ScopeScale  = 0.5
SWEP.SniperZoom  = 40
SWEP.SniperZoom2 = 30
SWEP.AutoSniper  = true

SWEP.IronsightFOV = 65

SWEP.PenetrateCount = 3
SWEP.PenetrateMax   = 32

SWEP.IronsightSound = 3
SWEP.DrawSound      = { Sound("FarCry3/weapons/deploy_shotgun1.wav"), Sound("FarCry3/weapons/deploy_shotgun2.wav") }
SWEP.HolsterSound   = { Sound("FarCry3/weapons/holster_shotgun1.wav"), Sound("FarCry3/weapons/holster_shotgun2.wav") }
SWEP.CrosshairType  = 2

SWEP.Scope3DModel    = "models/weapons/FarCry3/c_svd_scope.mdl"
SWEP.Scope3DZoom     = 0.5
SWEP.Scope3DPos      = Vector(0, 0.0022, 0.019)
SWEP.SniperTexture   = "scope/FC3Scope3"
SWEP.ScopeScale      = 0.7
SWEP.IronsightReload = true

SWEP.IronSightsPos = Vector(-2.921, -4.1, 0.159)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.IronSightsShootPos = SWEP.IronSightsPos
SWEP.IronSightsShootAng = SWEP.IronSightsAng

SWEP.RunArmPos   = Vector(7.205, -7.242, -5.232)
SWEP.RunArmAngle = Vector(-1.752, 70, -17.4)

SWEP.ReloadAmmoTime      = 0.75
SWEP.ReloadAmmoTimeEmpty = 0.8

SWEP.DrawAnimEmpty         = -1
SWEP.Primary.AnimIronEmpty = -1
SWEP.HolsterAnimEmpty      = -1
SWEP.TwitchAnimEmpty       = -1

SWEP.Primary.AnimIron = ACT_VM_PRIMARYATTACK
SWEP.Primary.AnimIronEmpty = ACT_VM_PRIMARYATTACK

SWEP.MagModel    = "models/weapons/FarCry3/w_svd_mag.mdl"
SWEP.MagDropTime = 0.25

SWEP.ModMenu_Pos  = Vector(0, 8, 0)
SWEP.ModMenu_Ang  = Angle(20, 90, 0)
SWEP.ModMenu_Zoom = 0.6

SWEP.MaxMods = 0
SWEP.Mods    = {
    ["Supressors"] = {
        ["Sound Suppressor"] = {
            icon       = "vgui/icons/FarCry3/attachments/supressor.png",
            bodygroup  = {group = 1, sub = 1},
            silencer   = true,
            menuoffset = Vector(0, 2.5, 0),
            extramod = true
        }
    }, 
    ["Magazines"] = {
        ["Extended Magazine"] = {
            icon      = "vgui/icons/FarCry3/attachments/extendedmag.png",
            magextend = 5,
            extramod = true
        }
    },
    ["Sights"] = {
        ["Illuminated Scope"] = {
            icon       = "vgui/icons/FarCry3/attachments/illuminatedscope.png",
            bodygroup  = {group = 2, sub = 1},
            snipertex  = "scope/FC3Scope3_Illuminated",
            sniperskin = 1,
            extramod = true
        },
        ["High Power Scope"] = {
            icon       = "vgui/icons/FarCry3/attachments/highpowerscope.png",
            bodygroup  = {group = 2, sub = 2},
            sniperzoom  = 35,
            sniperzoom2 = 20,
            extramod = true
        }
    }
}

SWEP.PaintJobs = {
    "Dry Lands",
    "Jungle",
    "Deep Jungle",
    "Wood",
    "Chrome",
    "Green",
}

-- Register for NPCs
list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})