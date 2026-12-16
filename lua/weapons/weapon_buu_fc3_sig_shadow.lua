AddCSLuaFile()
DEFINE_BASECLASS("weapon_buu_fc3_1911")
CLASSNAME = "weapon_buu_fc3_sig_shadow"

SWEP.PrintName   = "Shadow"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Signature"
SWEP.Purpose     = "A customized 1911 with a larger magazine, silencer, and custom paint. Enhanced for accuracy and stealth."

SWEP.Base = "weapon_buu_fc3_1911"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255,255,255))
end

SWEP.Primary.Damage      = 31
SWEP.Primary.Cone        = 0.002
SWEP.Primary.Delay       = 0.2

SWEP.CanChangePaintJobs = false
SWEP.DefaultPaintJob = 7

SWEP.CanChangeMods = false
SWEP.MaxMods = 3
SWEP.DefaultMods = {"Sound Suppressor", "Red Dot Sight", "Extended Magazine"}