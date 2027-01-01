AddCSLuaFile()
CLASSNAME = "weapon_buu_fc3_type10"

SWEP.PrintName   = "Type 10"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Handguns"
SWEP.Purpose     = "This is a Japanese flare pistol that was used in World War II, probably as a beacon of retreat. The design was modified to fire shot shells and/or turtle shells. Gotta love the Japanese."

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 1
SWEP.SlotPos = 0

SWEP.ViewModel  = "models/weapons/FarCry3/c_type10.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_type10.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "pistol"
SWEP.ViewModelFOV = 45

SWEP.Primary.SingleShotSound = true
SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/Type10/exterior/shoot-01.wav"),
    Sound("^FarCry3/weapons/Type10/exterior/shoot-02.wav"),
    Sound("^FarCry3/weapons/Type10/exterior/shoot-03.wav")
}
SWEP.Primary.SoundInterior = {
    Sound("^FarCry3/weapons/Type10/interior/shoot-01.wav"),
    Sound("^FarCry3/weapons/Type10/interior/shoot-02.wav"),
    Sound("^FarCry3/weapons/Type10/interior/shoot-03.wav"),
}
SWEP.Primary.Recoil      = 6
SWEP.Primary.Damage      = 9
SWEP.Primary.NumShots    = 12
SWEP.Primary.Cone        = 0.075
SWEP.Primary.ClipSize    = 1
SWEP.Primary.Delay       = 0.2
SWEP.Primary.DefaultClip = 2
SWEP.Primary.Automatic   = false
SWEP.Primary.Ammo        = "buckshot"

SWEP.IronsightSpeed  = 0.01
SWEP.IronsightSound  = 1
SWEP.DrawSound       = { Sound("FarCry3/weapons/deploy_pistol1.wav"), Sound("FarCry3/weapons/deploy_pistol2.wav") }
SWEP.HolsterSound    = { Sound("FarCry3/weapons/holster_pistol1.wav"), Sound("FarCry3/weapons/holster_pistol2.wav") }
SWEP.CrosshairType   = 3
SWEP.IronsightReload = false
SWEP.PistolSprint    = true
SWEP.CanLowAmmoClick = false

SWEP.IronSightsPos = Vector(-6.16, 0, 2.079)
SWEP.IronSightsAng = Vector(1.052, 0.068, -1.908)

SWEP.RunArmPos   = Vector(-0.473, -20, -16.196)
SWEP.RunArmAngle = Vector(67.092, -13.415, -3.793)

SWEP.ReloadAmmoTime      = 0.9

SWEP.Primary.AnimEmpty     = -1
SWEP.Primary.AnimIronEmpty = -1
SWEP.ReloadAnimEmpty       = -1
SWEP.SprintAnimStart       = ACT_VM_UNDEPLOY
SWEP.SprintAnim            = ACT_VM_SPRINT_IDLE
SWEP.SprintAnimEnd         = ACT_VM_DEPLOY

SWEP.CasingEffect = "buu_fc3_shell_12g"

SWEP.ModMenu_Pos  = Vector(-2, -0.1, 0)
SWEP.ModMenu_Zoom = 0.5

-- Register for NPCs
list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})