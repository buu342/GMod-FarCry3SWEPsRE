AddCSLuaFile()
DEFINE_BASECLASS("weapon_buu_fc3_mkg")
CLASSNAME = "weapon_buu_fc3_sig_ripper"

SWEP.PrintName   = "Ripper"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Signature"
SWEP.Purpose     = "A customized MKG with optical scope, extended magazine, and custom paint. Enhanced for accuracy, damage, and low recoil."

SWEP.Base = "weapon_buu_fc3_mkg"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255, 255, 255))
end

SWEP.CanChangePaintJobs = false
SWEP.DefaultPaintJob = 7

SWEP.CanChangeMods = false
SWEP.MaxMods = 2
SWEP.DefaultMods = {"Extended Magazine", "Optical Sight"}