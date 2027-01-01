AddCSLuaFile()
DEFINE_BASECLASS("weapon_buu_fc3_base")
CLASSNAME = "weapon_buu_fc3_44m"

SWEP.PrintName   = ".44 Magnum"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Handguns"
SWEP.Purpose     = "An American-made revolver that packs some serious punch at close range but has limited ammo capacity. It can be used while on the Zipline."

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 1
SWEP.SlotPos = 1

SWEP.ViewModel  = "models/weapons/FarCry3/c_44m.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_44m.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "pistol"
SWEP.ViewModelFOV = 36

SWEP.Primary.SingleShotSound = true
SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/44M/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/44M/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/44M/exterior/shoot-03.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/44M/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/44M/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/44M/interior/shoot-03.wav"),
}
SWEP.Primary.Recoil      = 3
SWEP.Primary.Damage      = 50
SWEP.Primary.NumShots    = 1
SWEP.Primary.Cone        = 0.004
SWEP.Primary.ClipSize    = 6
SWEP.Primary.Delay       = 0.2
SWEP.Primary.DefaultClip = 12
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

SWEP.IronSightsPos = Vector(-3.28, 16.468, 0.8)
SWEP.IronSightsAng = Vector(-0.244, -0.371, -2.02)

SWEP.RunArmPos   = Vector(0.101, -16.855, -18.104)
SWEP.RunArmAngle = Vector(70, -11.935, -3.793)

SWEP.ReloadAmmoTime      = 0.85

SWEP.IronsightInAnim       = ACT_VM_IIN
SWEP.IronsightOutAnim      = ACT_VM_IOUT
SWEP.ReloadAnimEmpty       = -1
SWEP.DrawAnimEmpty         = -1
SWEP.Primary.AnimEmpty     = -1
SWEP.Primary.AnimIronEmpty = -1
SWEP.HolsterAnimEmpty      = -1
SWEP.TwitchAnimEmpty       = -1
SWEP.TwitchAnimIron        = ACT_VM_IDLE_EMPTY
SWEP.ReloadIronAnim        = ACT_VM_RELOAD_END
SWEP.SprintAnimStart       = ACT_VM_UNDEPLOY
SWEP.SprintAnim            = ACT_VM_SPRINT_IDLE
SWEP.SprintAnimEnd         = ACT_VM_DEPLOY

SWEP.CasingEffect      = "buu_fc3_shell_45"
SWEP.MagModel          = -1
SWEP.WorldMagBodygroup = 4

SWEP.ModMenu_Pos  = Vector(0, 1, 2)
SWEP.ModMenu_Zoom = 0.5

SWEP.MaxMods = 2
SWEP.Mods    = {
    ["Barrels"] = {
        ["Extended Barrel"] = {
            icon            = "vgui/icons/FarCry3/attachments/longbarrel.png",
            bodygroup       = {group = 1, sub = 1},
            menuoffset      = Vector(0, 2, 0),
            silencer_attach = true,
            bodygroup_mod   = {modifier = "Night Sight", group = 3, offset = 1},
            accuracy        = 0.001
        }
    },
    ["Sights"] = {
        ["Night Sight"] = {
            icon          = "vgui/icons/FarCry3/attachments/nightsight.png",
            bodygroup     = {group = 3, sub = 2},
        },
        ["Red Dot Sight"] = {
            icon       = "vgui/icons/FarCry3/attachments/reddot.png",
            bodygroup  = {group = 2, sub = 1},
            ironpos    = Vector(-3.228, 8.175, -0.071),
            ironang    = Vector(-0.394, -0.371, -1.897),
            dotmat     = Material("models/FarCry3/weapons/common/Sight_03"),
            dotsize    = 60,
            scopesize  = 0.39,
            scopepos   = Vector(0.000, 1.000, 1.371),
            scopebox   = Vector(1.500, 1.000, 1.035),
            menuoffset = Vector(-0.8, 0, -0.3)
        },
        ["Reflex Sight"] = {
            icon       = "vgui/icons/FarCry3/attachments/reflex.png",
            bodygroup  = {group = 2, sub = 2},
            ironpos    = Vector(-3.29, 18.51, 0.009),
            ironang    = Vector(-0.39, -0.371, -1.9),
            ironfov    = 60,
            dotmat     = Material("models/FarCry3/weapons/common/Sight_02"),
            dotsize    = 75,
            scopesize  = 0.5,
            scopepos   = Vector(0.000, 1.000, 1.370),
            menuoffset = Vector(-0.8, 0, -0.3)
        },
        ["Optical Sight"] = {
            icon       = "vgui/icons/FarCry3/attachments/optical.png",
            bodygroup  = {group = 2, sub = 3},
            ironpos    = Vector(-3.35, 30, 0.209),
            ironang    = Vector(-0.39, -0.371, -1.9),
            ironfov    = 55,
            dotmat     = Material("models/FarCry3/weapons/common/Sight_04"),
            dotsize    = 50,
            scopesize  = 0.5,
            scopepos   = Vector(0.000, 1.000, 1.255),
            menuoffset = Vector(-0.8, 0, -0.3),
            extramod   = true
        },
        ["Marksman Sight"] = {
            icon       = "vgui/icons/FarCry3/attachments/acog.png",
            bodygroup  = {group = 2, sub = 4},
            ironpos    = Vector(-3.391, 30, 0.07),
            ironang    = Vector(-0.35, -0.401, -1.9),
            ironfov    = 55,
            dotmat     = Material("models/FarCry3/weapons/common/Sight_01"),
            dotsize    = 50,
            scopesize  = 0.5,
            scopepos   = Vector(0.000, 0.000, 1.360),
            menuoffset = Vector(-0.8, 0, -0.3),
            extramod   = true
        }
    }
}

SWEP.PaintJobs = {
    "Dry Lands",
    "Jungle",
    "Fire",
    "Fierce",
    "2-Tone Black",
    "Deep Jungle",
}

-- Register for NPCs
list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})

function SWEP:PreDrawViewModel(vm, weapon, ply, flags)

    local showbullet = (weapon:Clip1() == 6) || (weapon:GetBuu_Reloading() && vm:GetCycle() > 0.45)
    if (showbullet) then
        vm:SetBodygroup(4, 0)
    else
        vm:SetBodygroup(4, 6-weapon:Clip1())
    end

    if (BaseClass.PreDrawViewModel) then
        return BaseClass.PreDrawViewModel(self, vm, weapon, ply, flags)
    else
        return false
    end
end