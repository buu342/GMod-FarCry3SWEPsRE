AddCSLuaFile()
DEFINE_BASECLASS("weapon_buu_fc3_m700")
CLASSNAME = "weapon_buu_fc3_sig_predator"

SWEP.PrintName   = "Predator"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Signature"
SWEP.Purpose     = "An M-700 decked out with all the latest modifications to make it more stable, more accurate, and more powerful."

SWEP.Base = "weapon_buu_fc3_m700"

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
SWEP.DefaultMods = {"Sound Suppressor", "Extended Magazine", "Illuminated Scope"}