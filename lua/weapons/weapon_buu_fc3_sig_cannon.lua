AddCSLuaFile()
DEFINE_BASECLASS("weapon_buu_fc3_44m")
CLASSNAME = "weapon_buu_fc3_sig_cannon"

SWEP.PrintName   = "Cannon"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Signature"
SWEP.Purpose     = "A customized .44 Magnum with extended barrel, optical sight, 6 round chamber, and custom paint. Enhanced for accuracy and damage."

SWEP.Base = "weapon_buu_fc3_44m"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
end

SWEP.Primary.Damage      = 90
SWEP.Primary.Cone        = 0.002

SWEP.CanChangePaintJobs = false
SWEP.DefaultPaintJob = 7

SWEP.CanChangeMods = false
SWEP.MaxMods = 2
SWEP.DefaultMods = {"Extended Barrel", "Marksman Sight"}