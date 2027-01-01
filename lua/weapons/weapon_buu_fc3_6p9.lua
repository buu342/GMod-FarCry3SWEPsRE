AddCSLuaFile()
CLASSNAME = "weapon_buu_fc3_6p9"

SWEP.PrintName   = "6P9"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Handguns"
SWEP.Purpose     = "This small calibre hand gun is ideal for stealth when fitted with a silencer. It is exceptionally accurate at close range and can be used while on a Zipline. "

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 1
SWEP.SlotPos = 0

SWEP.ViewModel  = "models/weapons/FarCry3/c_6p9.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_6p9.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "pistol"
SWEP.ViewModelFOV = 42

SWEP.Primary.SingleShotSound = true
SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/6P9/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/6P9/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/6P9/exterior/shoot-03.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/6P9/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/6P9/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/6P9/interior/shoot-03.wav"),
}
SWEP.Primary.SoundSilenced = {
    Sound("FarCry3/weapons/6P9/silenced/shoot-01.wav"),
    Sound("FarCry3/weapons/6P9/silenced/shoot-02.wav"),
    Sound("FarCry3/weapons/6P9/silenced/shoot-03.wav"),
}
SWEP.Primary.Recoil      = 1
SWEP.Primary.Damage      = 13
SWEP.Primary.NumShots    = 1
SWEP.Primary.Cone        = 0.008
SWEP.Primary.ClipSize    = 8
SWEP.Primary.Delay       = 0.1
SWEP.Primary.DefaultClip = 16
SWEP.Primary.Automatic   = false
SWEP.Primary.Ammo        = "pistol"

SWEP.MuzzleEffectScale = 1.5

SWEP.IronsightSpeed  = 0.01
SWEP.IronsightSound  = 1
SWEP.DrawSound       = { Sound("FarCry3/weapons/deploy_pistol1.wav"), Sound("FarCry3/weapons/deploy_pistol2.wav") }
SWEP.HolsterSound    = { Sound("FarCry3/weapons/holster_pistol1.wav"), Sound("FarCry3/weapons/holster_pistol2.wav") }
SWEP.CrosshairType   = 2
SWEP.IronsightReload = true
SWEP.PistolSprint    = true

SWEP.IronSightsPos = Vector(-4.47, 8.621, 2.23)
SWEP.IronSightsAng = Vector(0.31, -0.235, -6.297)

SWEP.RunArmPos   = Vector(-0.463, -13.658, -18.566)
SWEP.RunArmAngle = Vector(70, -14.403, -3.793)

SWEP.ReloadAmmoTime      = 0.75
SWEP.ReloadAmmoTimeEmpty = 0.85

SWEP.ReloadIronAnim       = ACT_VM_RELOAD_END
SWEP.ReloadIronAnimEmpty  = ACT_VM_RELOAD_END_EMPTY
SWEP.SprintAnimStart      = ACT_VM_UNDEPLOY
SWEP.SprintAnimStartEmpty = ACT_VM_UNDEPLOY_EMPTY
SWEP.SprintAnim           = ACT_VM_SPRINT_IDLE
SWEP.SprintAnimEmpty      = ACT_VM_SPRINT_LEAVE
SWEP.SprintAnimEnd        = ACT_VM_DEPLOY
SWEP.SprintAnimEndEmpty   = ACT_VM_DEPLOY_EMPTY

SWEP.CasingEffect      = "buu_fc3_shell_45"
SWEP.MagModel          = "models/weapons/FarCry3/w_6p9_mag.mdl"
SWEP.MagDropTime       = 0.2
SWEP.WorldMagBodygroup = 3

SWEP.ModMenu_Pos  = Vector(0, -1, 0)
SWEP.ModMenu_Zoom = 0.5

SWEP.MaxMods = 2
SWEP.Mods    = {
    ["Supressors"] = {
        ["Sound Suppressor"] = {
            icon       = "vgui/icons/FarCry3/attachments/supressor.png",
            bodygroup  = {group = 1, sub = 1},
            silencer   = true,
            menuoffset = Vector(-2, 4, -1),
        }
    },
    ["Magazines"] = {
        ["Extended Magazine"] = {
            icon      = "vgui/icons/FarCry3/attachments/extendedmag.png",
            magextend = 2
        }
    },
    ["Sights"] = {
        ["Night Sight"] = {
            icon      = "vgui/icons/FarCry3/attachments/nightsight.png",
            bodygroup = {group = 2, sub = 1},
        }
    }
}

SWEP.PaintJobs = {
    "Dry Lands",
    "Jungle",
    "Fire",
    "Black",
    "Green",
    "2-Tone Yellow",
}

-- Register for NPCs
list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})