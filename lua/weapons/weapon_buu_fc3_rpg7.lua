AddCSLuaFile()
CLASSNAME = "weapon_buu_fc3_rpg7"

SWEP.PrintName   = "RPG-7"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Launchers"
SWEP.Purpose     = "A classic .45 caliber semi-automatic handgun that can be used while on a Zipline. It's a solid all-around performer at short range."

SWEP.Base = "weapon_buu_fc3_base"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.Slot    = 4
SWEP.SlotPos = 1

SWEP.ViewModel  = "models/weapons/FarCry3/c_rpg7.mdl"
SWEP.WorldModel = "models/weapons/FarCry3/w_rpg7.mdl"

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
    SWEP.WepSelectIcon = surface.GetTextureID("VGUI/entities/"..CLASSNAME)
end

SWEP.HoldType     = "rpg"
SWEP.ViewModelFOV = 45

SWEP.Primary.SingleShotSound = true
SWEP.Primary.Sound = {
    Sound("^FarCry3/weapons/RPG7/shoot-01.wav"),
    Sound("^FarCry3/weapons/RPG7/shoot-02.wav"),
    Sound("^FarCry3/weapons/RPG7/shoot-03.wav")
}
SWEP.Primary.Projectile      = "ent_buu_fc3_rpg7_shot"
SWEP.Primary.ProjectileForce = 50000
SWEP.Primary.Recoil          = 5
SWEP.Primary.NumShots        = 1
SWEP.Primary.ClipSize        = 1
SWEP.Primary.Cone            = 0.01
SWEP.Primary.Delay           = 1
SWEP.Primary.DefaultClip     = 2
SWEP.Primary.Automatic       = false
SWEP.Primary.Ammo            = "RPG_Round"

SWEP.IronsightSound   = 3
SWEP.CrosshairType    = 3
SWEP.CrosshairGap     = 1.1
SWEP.CrosshairMove    = 5
SWEP.PlayFullIronAnim = true

SWEP.BuuSwayScale = 200

SWEP.IronSightsPos = Vector(-0.06, 1.82, -0.12)
SWEP.IronSightsAng = Vector(0.07, -0.002, 0)

SWEP.RunArmPos   = Vector(0.25, 5.868, 0.162)
SWEP.RunArmAngle = Vector(-18.612, 1.363, 0)

SWEP.CrouchPos = Vector(-0.4, -1, 0.2)
SWEP.CrouchAng = Vector(0, 0, 0)

SWEP.ReloadAmmoTime      = 0.7

SWEP.DrawSound         = Sound("FarCry3/weapons/RPG7/draw.wav")
SWEP.HolsterSound      = Sound("FarCry3/weapons/RPG7/holster.wav")
SWEP.LowAmmoClickSound = -1
SWEP.NoAmmoClickSound  = -1

SWEP.Primary.AnimEmpty     = -1
SWEP.Primary.AnimIronEmpty = -1
SWEP.ReloadAnimEmpty       = -1
SWEP.IronsightInAnim       = ACT_VM_IIN
SWEP.IronsightOutAnim      = ACT_VM_IOUT
SWEP.IronsightInAnimEmpty  = ACT_VM_IIN_EMPTY
SWEP.IronsightOutAnimEmpty = ACT_VM_IOUT_EMPTY
SWEP.TwitchAnimIron        = ACT_VM_IDLE_DEPLOYED
SWEP.TwitchAnimIronEmpty   = ACT_VM_IDLE_DEPLOYED_EMPTY

SWEP.ModMenu_Pos  = Vector(0, -12, 0)
SWEP.ModMenu_Zoom = 0.6

SWEP.HUDAmmoCount        = "vgui/hud/farcry3/rocket_ammo"
SWEP.HUDAmmoCountBack    = "vgui/hud/farcry3/rocket"
SWEP.HUDAmmoCountMat     = Material(SWEP.HUDAmmoCount)
SWEP.HUDAmmoCountBackMat = Material(SWEP.HUDAmmoCountBack)

function SWEP:DrawWorldModel(flags)
    if (self:Clip1() == 0) then
        self:SetBodygroup(1, 1)
    else
        self:SetBodygroup(1, 0)
    end
    self:DrawModel(flags)
end

-- Prevent the NPC from blowing himself up
local MIN_FIRE_DISTANCE = 600
function SWEP:CanNPCFire(enemy)
    if (!IsValid(enemy)) then return false end
    if (!IsValid(self:GetOwner())) then return false end
    local distance = self:GetOwner():GetPos():Distance(enemy:GetPos())
    return distance >= MIN_FIRE_DISTANCE
end

-- Register for NPCs
list.Add("NPCUsableWeapons", {class = CLASSNAME, title = SWEP.Category.." "..SWEP.PrintName})