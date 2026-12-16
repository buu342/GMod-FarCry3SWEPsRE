AddCSLuaFile()
DEFINE_BASECLASS("weapon_buu_fc3_z93")
CLASSNAME = "weapon_buu_fc3_sig_amr"

SWEP.PrintName   = "AMR"
SWEP.Category    = "Far Cry 3"
SWEP.SubCategory = "Signature"
SWEP.Purpose     = "A customized Z93 with extended magazine, high power scope, and custom paint. Fires an explosive, penetrating round. Enhanced for damage at long range. "

SWEP.Base = "weapon_buu_fc3_z93"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.KillIcon = "VGUI/entities/killicons/"..CLASSNAME
if (CLIENT) then
    killicon.Add(CLASSNAME, SWEP.KillIcon, Color(255,255,255))
end

SWEP.CanChangePaintJobs = false
SWEP.DefaultPaintJob = 7

SWEP.CanChangeMods = false
SWEP.MaxMods = 2
SWEP.DefaultMods = {"Extended Magazine", "High Power Scope"}

function SWEP:BulletCallback(attacker, tr, dmginfo, pencount)
    BaseClass.BulletCallback(self, attacker, tr, dmginfo, pencount)

    -- Trace to see if we can penetrate this target
    local PenDir = dmginfo:GetDamageForce():GetNormalized()*self.PenetrateMax
    local trace  = {}
    trace.endpos = tr.HitPos
    trace.start  = tr.HitPos + PenDir
    trace.mask   = MASK_SHOT
    trace.filter = {self.Owner}
    trace        = util.TraceLine(trace)

    -- Explode where we stopped penetrating
    if (pencount == self.PenetrateCount || trace.Fraction == 1 || trace.Fraction == 0) then
        local effectdata = EffectData()
        effectdata:SetOrigin(tr.HitPos)
        util.Effect("Explosion", effectdata)
        util.BlastDamage(self, self.Owner, tr.HitPos, 150, 150, DMG_BLAST)
    end
end