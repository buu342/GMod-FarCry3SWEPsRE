AddCSLuaFile()
CLASSNAME = "weapon_buu_fc3_spas12"

SWEP.PrintName   = "SPAS-12"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Shotguns"
SWEP.Purpose     = "This Italian semi-automatic shotgun can be fired quickly, but requires the user to be more diligent with their aim than other shotguns."

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 3
SWEP.SlotPos = 0

SWEP.ViewModel  = "models/weapons/FarCry3/c_spas12.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_spas12.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "shotgun"
SWEP.ViewModelFOV = 44

SWEP.Primary.SingleShotSound = true
SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/spas12/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/spas12/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/spas12/exterior/shoot-03.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/spas12/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/spas12/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/spas12/interior/shoot-03.wav"),
}
SWEP.Primary.Recoil      = 6
SWEP.Primary.Damage      = 9
SWEP.Primary.NumShots    = 12
SWEP.Primary.Cone        = 0.075
SWEP.Primary.ClipSize    = 7
SWEP.Primary.Delay       = 0.2
SWEP.Primary.DefaultClip = 14
SWEP.Primary.Automatic   = false
SWEP.Primary.Ammo        = "buckshot"

SWEP.IronsightSound = 3
SWEP.DrawSound      = { Sound("FarCry3/weapons/deploy_shotgun1.wav"), Sound("FarCry3/weapons/deploy_shotgun2.wav") }
SWEP.HolsterSound   = { Sound("FarCry3/weapons/holster_shotgun1.wav"), Sound("FarCry3/weapons/holster_shotgun2.wav") }
SWEP.CrosshairType  = 3

SWEP.IronSightsPos = Vector(-2.37, -1.27, 1.289)
SWEP.IronSightsAng = Vector(0.848, -0.26, -2.35)

SWEP.IronSightsShootPos = Vector(-2.36, -7.699, 1.309)
SWEP.IronSightsShootAng = Vector(0.848, -0.26, -2.35)

SWEP.RunArmPos   = Vector(7.92, -1.228, -2.22)
SWEP.RunArmAngle = Vector(-5.554, 44.167, -10)

SWEP.ReloadAmmoTime      = 0.6
SWEP.ReloadAmmoTimeEmpty = 0.7

SWEP.DrawAnimEmpty         = -1
SWEP.Primary.AnimEmpty     = -1
SWEP.Primary.AnimIronEmpty = -1
SWEP.HolsterAnimEmpty      = -1
SWEP.TwitchAnimEmpty       = -1

SWEP.CasingEffect = "buu_fc3_shell_12g"

SWEP.Shotgun     = true
SWEP.DestroyDoor = true

SWEP.ModMenu_Zoom = 0.75

SWEP.MaxMods = 2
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
            ironpos   = Vector(-2.36, 2.326, 0.379),
            ironang   = Vector(0, 0, -2.33),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_03"),
            dotsize   = 150,
            scopesize = 0.39,
            scopepos  = Vector(0, 1, 1.38),
            scopebox  = Vector(1.5, 1, 1)
        },
        ["Reflex Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reflex.png",
            bodygroup = {group = 1, sub = 3},
            ironpos   = Vector(-2.381, 1.866, 0.4),
            ironang   = Vector(0, 0, -2.33),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_02"),
            dotsize   = 150,
            scopesize = 0.49,
            scopepos  = Vector(0, 1, 1.37)
        },
        ["Optical Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/optical.png",
            bodygroup = {group = 1, sub = 4},
            ironpos   = Vector(-2.461, 6.847, 0.439),
            ironang   = Vector(0.209, -0.273, -2.33),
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
            ironpos   = Vector(-2.451, 6.849, 0.4),
            ironang   = Vector(0, -0.281, -2.33),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_01"),
            dotsize   = 125,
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
    "Deep Jungle",
    "Sand",
    "Hazard"
}

SWEP.FireModes = {
    {
        name = "Automatic",
        data = {
            ["Delay"] = SWEP.Primary.Delay,
            ["Anim"] = ACT_VM_PRIMARYATTACK,
            ["AnimIron"] = SWEP.Primary.AnimIron
        }
    },
    {
        name = "Pump",
        data = {
            ["Delay"] = 1,
            ["Anim"] = ACT_VM_PRIMARYATTACK_DEPLOYED_1,
            ["AnimIron"] = ACT_VM_PRIMARYATTACK_DEPLOYED_2,
        }
    },
    
}

-- Register for NPCs
list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})