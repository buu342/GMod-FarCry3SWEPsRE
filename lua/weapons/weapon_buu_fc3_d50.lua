AddCSLuaFile()
CLASSNAME = "weapon_buu_fc3_d50"

SWEP.PrintName   = "D50"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Handguns"
SWEP.Purpose     = "This hand cannon gives unmatched short-range power and can be used while on a Zipline. Strong hands are needed to deal with its massive recoil."

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 1
SWEP.SlotPos = 1

SWEP.ViewModel  = "models/weapons/FarCry3/c_d50.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_d50.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "pistol"
SWEP.ViewModelFOV = 48

SWEP.Primary.SingleShotSound = true
SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/D50/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/D50/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/D50/exterior/shoot-03.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/D50/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/D50/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/D50/interior/shoot-03.wav"),
}
SWEP.Primary.Recoil      = 1.5
SWEP.Primary.Damage      = 62
SWEP.Primary.NumShots    = 1
SWEP.Primary.Cone        = 0.003
SWEP.Primary.ClipSize    = 8
SWEP.Primary.Delay       = 0.3
SWEP.Primary.DefaultClip = 16
SWEP.Primary.Automatic   = false
SWEP.Primary.Ammo        = "357"

SWEP.PenetrateCount = 2
SWEP.PenetrateMax   = 32

SWEP.IronsightSpeed  = 0.01
SWEP.IronsightSound  = 1
SWEP.DrawSound       = { Sound("FarCry3/weapons/deploy_pistol1.wav"), Sound("FarCry3/weapons/deploy_pistol2.wav") }
SWEP.HolsterSound    = { Sound("FarCry3/weapons/holster_pistol1.wav"), Sound("FarCry3/weapons/holster_pistol2.wav") }
SWEP.CrosshairType   = 2
SWEP.IronsightReload = true
SWEP.PistolSprint    = true

SWEP.IronSightsPos = Vector(-4, 0, 0.68)
SWEP.IronSightsAng = Vector(0.407, -0.21, -3.158)

SWEP.RunArmPos   = Vector(2.96, -15.638, -15.032)
SWEP.RunArmAngle = Vector(70, 1.343, 0)

SWEP.ReloadAmmoTime      = 0.6
SWEP.ReloadAmmoTimeEmpty = 0.8

SWEP.ReloadIronAnim       = ACT_VM_RELOAD_END
SWEP.ReloadIronAnimEmpty  = ACT_VM_RELOAD_END_EMPTY
SWEP.SprintAnimStart      = ACT_VM_UNDEPLOY
SWEP.SprintAnimStartEmpty = ACT_VM_UNDEPLOY_EMPTY
SWEP.SprintAnim           = ACT_VM_SPRINT_IDLE
SWEP.SprintAnimEmpty      = ACT_VM_SPRINT_LEAVE
SWEP.SprintAnimEnd        = ACT_VM_DEPLOY
SWEP.SprintAnimEndEmpty   = ACT_VM_DEPLOY_EMPTY

SWEP.CasingEffect      = "buu_fc3_shell_45"
SWEP.MagModel          = "models/weapons/FarCry3/w_d50_mag.mdl"
SWEP.MagDropTime       = 0.2
SWEP.WorldMagBodygroup = 2

SWEP.ModMenu_Pos = Vector(0, 0, 0)
SWEP.ModMenu_Zoom = 0.9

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
            bodygroup = {group = 1, sub = 1},
        },
        ["Red Dot Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reddot.png",
            bodygroup = {group = 1, sub = 2},
            ironpos   = Vector(-3.961, -2.289, -0.08),
            ironang   = Vector(0, 0, -3.53),
            dotmat    = Material("models/FarCry3/weapons/common/Sight_03"),
            dotsize   = 75,
            scopesize = 0.39,
            scopepos = Vector(0.000, 1.000, 1.320),
            scopebox = Vector(1.500, 1.000, 1.079)
        },
        ["Reflex Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/reflex.png",
            bodygroup = {group = 1, sub = 3},
            ironpos   = Vector(-3.981, 1.59, -0.06),
            ironang   = Vector(0.001, -0.03, -3.53),
            ironfov   = 60,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_02"),
            dotsize   = 75,
            scopesize = 0.54,
            scopepos  = Vector(0.000, 1.000, 1.320)
        },
        ["Optical Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/optical.png",
            bodygroup = {group = 1, sub = 4},
            ironpos   = Vector(-4.04, 18.294, 0),
            ironang   = Vector(0.079, -0.1, -3.53),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_04"),
            dotsize   = 70,
            scopesize = 0.466,
            scopepos  = Vector(0.000, 1.000, 1.230)
        },
        ["Marksman Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/acog.png",
            bodygroup = {group = 1, sub = 5},
            ironpos   = Vector(-4.111, 16.047, 0.079),
            ironang   = Vector(-0.19, -0.201, -3.53),
            ironfov   = 55,
            dotmat    = Material("models/FarCry3/weapons/common/Sight_01"),
            dotsize   = 70,
            scopesize = 0.471,
            scopepos  = Vector(0.000, 0.000, 1.340),
            extramod  = true
        }
    }
}

SWEP.PaintJobs = {
    "Dry Lands",
    "Jungle",
    "Fire",
    "Chrome",
    "Black",
    "2-Tone Black",
}

-- Register for NPCs
list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})