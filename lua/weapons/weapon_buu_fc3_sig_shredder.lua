AddCSLuaFile()
DEFINE_BASECLASS("weapon_buu_fc3_vector")
CLASSNAME = "weapon_buu_fc3_sig_shredder"

SWEP.PrintName   = "Shredder"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Signature"
SWEP.Purpose     = "A customized Vector .45 ACP with reflex sight, suppressor, extended magazine, and custom paint. Enhanced for accuracy and damage."

SWEP.Base = "weapon_buu_fc3_vector"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
end

SWEP.Primary.Damage      = 55
SWEP.Primary.Cone        = 0.01

SWEP.CanChangePaintJobs = false
SWEP.DefaultPaintJob = 7

SWEP.CanChangeMods = false
SWEP.MaxMods = 3
SWEP.DefaultMods = {"Sound Suppressor", "Extended Magazine", "Optical Sight"}