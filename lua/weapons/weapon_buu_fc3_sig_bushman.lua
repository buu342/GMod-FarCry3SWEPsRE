AddCSLuaFile()
DEFINE_BASECLASS("weapon_buu_fc3_p416")
CLASSNAME = "weapon_buu_fc3_sig_bushman"

SWEP.PrintName   = "Bushman"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Signature"
SWEP.Purpose     = "A customized P416 with optical scope, extended magazine, suppressor, and custom paint. Enhanced for accuracy and damage."

SWEP.Base = "weapon_buu_fc3_p416"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
end

SWEP.Primary.Damage      = 50
SWEP.Primary.Cone        = 0.005

SWEP.CanChangePaintJobs = false
SWEP.DefaultPaintJob = 7

SWEP.CanChangeMods = false
SWEP.MaxMods = 3
SWEP.DefaultMods = {"Sound Suppressor", "Extended Magazine", "Marksman Sight"}