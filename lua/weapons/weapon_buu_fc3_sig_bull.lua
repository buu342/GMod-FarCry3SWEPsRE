AddCSLuaFile()
DEFINE_BASECLASS("weapon_buu_fc3_m133")
CLASSNAME = "weapon_buu_fc3_sig_bull"

SWEP.PrintName   = "Bull"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Signature"
SWEP.Purpose     = "A customized M133 shotgun with extended shell capacity, and custom paint. Enhanced for damage."

SWEP.Base = "weapon_buu_fc3_m133"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
end

SWEP.Primary.Damage      = 12

SWEP.CanChangePaintJobs = false
SWEP.DefaultPaintJob = 7

SWEP.CanChangeMods = false
SWEP.MaxMods = 2
SWEP.DefaultMods = {"Extended Magazine", "Reflex Sight"}