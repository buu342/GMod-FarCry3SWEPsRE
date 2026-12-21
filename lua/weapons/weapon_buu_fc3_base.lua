/**************************************************************
                  Far Cry 3 SWEPs Weapon Base
This is the weapon base used by Far Cry 3 SWEPs. It is an 
extension of Buu342's Weapon Base 2, providing things like 
weapon modifications, paint jobs, and looping firing sounds.
https://github.com/buu342/GMod-FarCry3SWEPsRE
**************************************************************/

/*------------------------------------------------------------
TODO:
    CODE BUGS
        - Reloading while ironsighting should work
        - 3D Scope needs 2 balls
            - Review all scope pos and sizes
        - Sprint animation spamming shift, skips draw anim
        - Fix weapon equip taking a while to add bodygroups and skins
        - Spawned/dropped guns should have paintjobs and mods on the worldmodel
        - Context menu prevent shoot when open (becomes impossible to click)
        - Remove $surfaceprop from everything
        - Finger visible through MS16 during nearwall
    FEATURES
        - Z93 Muzzle Break Attachment
        - Modify paintjob system for selecting specific skins and/or functions (then make dlc sniper)
        - Add a function for people to register custom paintjobs
        - Add option for bow speed upgrade (50% faster (Combat Archery))
        - FC3 Ammo and HL2 Ammo
        - Ammo pickup
        - Falling hands and Swimming hands
        - FC3 Healing anims
        - Comment code
    EFFECT
        - Check effects are attaching properly when multiple
        - Custom bullet shell ejection with smoke
        - PKM Eject belt links too
        - Muzzleflash thirdperson in both single and multi
        - Bullet ejection worldmodel direction
    VM
        - 44M Left arm ironsight
        - Close left hand on MP5 to hide the gap
        - Check left thumb bend on all viewmodels
        - Better sprint in and out anim for pistols
        - Double check ironshight shoot animations along with idle, needs StudioMDL++ December Build
------------------------------------------------------------*/

AddCSLuaFile()
DEFINE_BASECLASS("weapon_buu_base2")

SWEP.Category = "Far Cry 3"

SWEP.Base = "weapon_buu_base2"

SWEP.Primary.ForceMultiplier = 0.1

SWEP.ShootPos           = Vector(0, -5, 0)
SWEP.AdditiveFireOffset = Vector(0, -1, 0)

SWEP.Primary.AnimIron      = ACT_VM_DEPLOYED_IRON_FIRE
SWEP.DrawAnimEmpty         = ACT_VM_DRAW_EMPTY
SWEP.IdleAnim              = -1
SWEP.IdleAnimEmpty         = -1
SWEP.Primary.AnimEmpty     = ACT_VM_PRIMARYATTACK_EMPTY
SWEP.Primary.AnimIronEmpty = ACT_VM_DEPLOYED_IRON_DRYFIRE
SWEP.ReloadAnimEmpty       = ACT_VM_RELOAD_EMPTY
SWEP.HolsterAnim           = ACT_VM_HOLSTER
SWEP.HolsterAnimEmpty      = ACT_VM_HOLSTER_EMPTY
SWEP.TwitchAnim            = ACT_VM_IDLE
SWEP.TwitchAnimEmpty       = ACT_VM_IDLE_EMPTY
SWEP.TwitchAnimIron        = -1
SWEP.TwitchAnimIronEmpty   = -1

SWEP.MuzzleEffect                   = "buu_fc3_muzzle"
SWEP.MuzzleEffectS                  = "buu_fc3_muzzle_silenced"
SWEP.MuzzleEffectSparks             = true
SWEP.MuzzleEffectScale              = 2
SWEP.MuzzleEffectAttachment         = 1
SWEP.MuzzleEffectAttachmentSilenced = 3

SWEP.DrawSound         = { Sound("FarCry3/weapons/deploy1.wav"), Sound("FarCry3/weapons/deploy2.wav") }
SWEP.HolsterSound      = { Sound("FarCry3/weapons/holster1.wav"), Sound("FarCry3/weapons/holster2.wav") }
SWEP.LowAmmoClickSound = Sound("FarCry3/weapons/lowammo.wav") 
SWEP.NoAmmoClickSound  = { Sound("FarCry3/weapons/noammo1.wav"), Sound("FarCry3/weapons/noammo2.wav"), Sound("FarCry3/weapons/noammo3.wav") }

SWEP.Primary.SingleShotSound = false -- Use for guns without looping firing sounds

SWEP.SniperZoom2     = -1                                       -- Second zoom level
SWEP.ZoomChangeSound = Sound("FarCry3/weapons/zoom_change.wav") -- Zoom change sound

SWEP.CanPenetrate           = true
SWEP.PenetrateCount         = 1
SWEP.PenetrateMax           = 8
SWEP.PenetrateDamageFalloff = 0.5

-- Weapon customization
SWEP.IsBuu342FC3SWEP    = true -- Don't touch, used to mark FC3 SWEPs in other code
SWEP.CanChangeMods      = true -- Allow the weapon to have its mods changed
SWEP.CanChangePaintJobs = true -- Allow the weapon to have its paintjob changed
SWEP.Mods               = nil  -- Table of available mods
SWEP.PaintJobs          = nil  -- Table of available paint jobs
SWEP.DefaultMods        = nil  -- Table of default activated mods
SWEP.DefaultPaintJob    = 0    -- Default paint job number
SWEP.MaxMods            = 0    -- Maximum number of mods that can be equipped

SWEP.MagEmptyBodygroup = 1     -- Bodygroup for empty dropped mag (without a bullet)
SWEP.WorldMagBodygroup = -1    -- Bodygroup that hides mag during reloading in worldmodel

SWEP.ModMenu_Pos  = Vector(0, 0, 0)  -- Mod menu model preview offset
SWEP.ModMenu_Ang  = Angle(20, 90, 0) -- Mod menu model preview angle
SWEP.ModMenu_Zoom = 0.60             -- Mod menu model preview zoom (works backwards)

SWEP.FireModes = nil -- Table of weapon firemodes

SWEP.HUDAmmoCount        = ""
SWEP.HUDAmmoCountBack    = ""
SWEP.HUDAmmoCountMat     = nil
SWEP.HUDAmmoCountBackMat = nil

local THROWSTATE_NONE     = 0
local THROWSTATE_START    = 1
local THROWSTATE_PRIME    = 2
local THROWSTATE_COOKING  = 3
local THROWSTATE_THROWING = 4
local THROWSTATE_THROWN   = 5

local THROWTIME_START     = 0.3
local THROWTIME_PRIME     = 0.4333
local THROWTIME_COOKING   = 3
local THROWTIME_THROWING  = 0.5
local THROWTIME_THROW     = 0.1333 -- When the throw happens in the animation
local THROWTIME_THROWN    = 0.3


/*-----------------------------
    SetupDataTables
    Initializes predicted variables
-----------------------------*/

function SWEP:SetupDataTables()

    -- Call the weapon base's version of this function
    BaseClass.SetupDataTables(self)
    
    -- I'm starting the values at 20 so that weapons that derive this one
    -- don't need to worry about overriding the NetworkVars
    self:NetworkVar("Int",    20, "Buu_FC3_PaintJob")
    self:NetworkVar("Int",    21, "Buu_FC3_ZoomState")
    self:NetworkVar("String", 3,  "Buu_FC3_Mods") -- String only goes up to 3
    self:NetworkVar("Float",  20, "Buu_FC3_NextTwitch")
end


/*-----------------------------
    PrecacheStuff
    Precaches things to prevent lag spikes when
    using the weapon
-----------------------------*/

function SWEP:PrecacheStuff()

    -- List of sounds
    local soundlist = {
        self.Primary.Sound,
        self.Primary.SoundInterior,
        self.Primary.SoundSilenced,
    }
    
    -- Precache all the sounds in that list
    -- PrecacheSound doesn't do anything on clients so a bodge is required
    for k, v in pairs(soundlist) do
        if (v != nil && v != -1) then
            if (istable(v)) then
                for _, snd in pairs(v) do
                    if (CLIENT) then
                        local dummySound = CreateSound(LocalPlayer(), snd)
                        if dummySound then
                            dummySound:PlayEx(0.02, 1)
                            timer.Simple(0, function() if IsValid(self) then dummySound:Stop() end end)
                        end
                    else
                        util.PrecacheSound(snd)
                    end
                end
            else
                if (CLIENT) then
                    local dummySound = CreateSound(LocalPlayer(), v)
                    if dummySound then
                        dummySound:PlayEx(0.02, 1)
                        timer.Simple(0, function() if IsValid(self) then dummySound:Stop() end end)
                    end
                else
                    util.PrecacheSound(v)
                end
            end
        end
    end
    return BaseClass.PrecacheStuff(self)
end


/*-----------------------------
    Initialize
    Initializes the weapon
-----------------------------*/

function SWEP:Initialize()
    self:SetBuu_FC3_Mods(util.TableToJSON(self.DefaultMods or {}), true)
    self:SetBuu_FC3_PaintJob(self.DefaultPaintJob)
    self:SetBuu_FC3_ZoomState(0)
    self.UnmoddedPrimaryClipSize = self.Primary.ClipSize
    self.UnmoddedCone = self.Primary.Cone
    self.UnmoddedIronPos = self.IronSightsPos
    self.UnmoddedIronAng = self.IronSightsAng
    self.UnmoddedIronFOV = self.IronsightFOV
    self.UnmoddedIronShootPos = self.IronSightsShootPos
    self.UnmoddedIronShootAng = self.IronSightsShootAng
    self.UnmoddedSniperZoom = self.SniperZoom
    self.UnmoddedSniperZoom2 = self.SniperZoom2
    self.UnmoddedSniperTexture = self.SniperTexture
    self.UnmoddedSniperSkin = self.SniperSkin
    if (self.FireModes != nil) then
        self.ChangeFireModes = true -- Handling a Buu Base2 feature here to keep weapon code as small as possible
    end
    if (GetConVar("sv_buu_fc3_nimblefingers"):GetBool() && (self.SubCategory == "Handguns" || self.SubCategory == "SMGs" || self.SubCategory == "Shotguns")) then
        self.ReloadSpeed = 1.25
    end
    if (GetConVar("sv_buu_fc3_nimblehands"):GetBool() && (self.SubCategory == "Assault Rifles" || self.SubCategory == "LMGs" || self.SubCategory == "Sniper Rifles")) then
        self.ReloadSpeed = 1.25
    end
    if (GetConVar("sv_buu_fc3_instantholster"):GetBool()) then
        self.HolsterAnim = -1
        self.HolsterAnimEmpty = -1
    end
    return BaseClass.Initialize(self)
end


/*-----------------------------
    Deploy
    Called when the weapon is deployed
    @Return Whether to allow switching away from this weapon
-----------------------------*/

function SWEP:Deploy()
    self:SetMods(util.JSONToTable(self:GetBuu_FC3_Mods()), true)
    self:SetPaintJob(self:GetBuu_FC3_PaintJob())
    return BaseClass.Deploy(self)
end


/*-----------------------------
    ShootCode
    Handles bullet shooting logic
    @Param The firemode to use
-----------------------------*/

function SWEP:ShootCode(mode)
    if (self.Owner:IsPlayer()) then
        if (GetConVar("sv_buu_fc3_bullettracers"):GetBool()) then
            mode.Tracer = "Tracer"
        else
            mode.Tracer = -1
        end
    else
        if (GetConVar("sv_buu_fc3_npctracers"):GetBool()) then
            mode.Tracer = "Tracer"
        else
            mode.Tracer = -1
        end
    end
    BaseClass.ShootCode(self, mode)
end


/*-----------------------------
    Cleanup
    Fixes anything due to suddenly being removed, like
    flashlight and viewmodel colors
    @Param the weapon we're holstering to (if relevant)
-----------------------------*/

function SWEP:Cleanup(holsterto)
    if (IsValid(self.Owner) && IsValid(self.Owner:GetActiveWeapon())) then
        if (self.Owner:IsPlayer()) then
            local vm = self.Owner:GetViewModel()
            if (CLIENT) then
                for i=0, vm:GetBoneCount() do
                    vm:ManipulateBonePosition(i, Vector(0, 0, 0))
                end
            end
            vm:SetBodyGroups("000000000")
            vm:SetSkin(0)
        end
        self.ModsInited = false
    end
    return BaseClass.Cleanup(self, holsterto)
end


/*-----------------------------
    Think
    Logic that runs every tick
-----------------------------*/

function SWEP:Think()

    -- Because deploy doesn't always properly get called on the client, this bodge is required
    -- Trust me, I tried networking the data properly, but it would result in the weapon being
    -- NULL on the client in multiplayer when equipping it after pressing the weapon in the Q
    -- menu. 
    if (!self.ModsInited) then
        self:SetMods(util.JSONToTable(self:GetBuu_FC3_Mods()), true)
        self:SetPaintJob(self:GetBuu_FC3_PaintJob())
    end
    BaseClass.Think(self)
end


/*-----------------------------
    HandleIdle
    Handles going into idle state
-----------------------------*/
/*
function SWEP:HandleIdle()

    if (self.TwitchAnim != -1) then
        if (self:GetBuu_GotoIdle() == 0 && !self:GetBuu_Sprinting() && !self:GetBuu_Reloading() && self:GetBuu_SpecialState() == self.SPECIALSTATE_NONE) then
            if (self:GetBuu_FC3_NextTwitch() < CurTime()) then
                if (self:GetBuu_FC3_NextTwitch() != 0) then
                    if (self.TwitchAnimEmpty != -1 && self:Clip1() == 0) then
                        if (self.TwitchAnimIronEmpty != -1 && self:GetBuu_Ironsights()) then
                            self:SendWeaponAnim(self.TwitchAnimIronEmpty)
                        else
                            self:SendWeaponAnim(self.TwitchAnimEmpty)
                        end
                    else
                        if (self.TwitchAnimIron != -1 && self:GetBuu_Ironsights()) then
                            self:SendWeaponAnim(self.TwitchAnimIron)
                        else
                            self:SendWeaponAnim(self.TwitchAnim)
                        end
                    end
                end
                --self:SetBuu_FC3_NextTwitch(CurTime() + math.Rand(5, 10))
                self:SetBuu_FC3_NextTwitch(CurTime() + 1.5)
            end
        else
            self:SetBuu_FC3_NextTwitch(0)
        end
    end

    BaseClass.HandleIdle(self)
end
*/


/*-----------------------------
    HandleGunShootSound
    Far Cry 3 uses a collection of shoot sounds that play in a 
    specific order when the shoot key is held down. It also has
    variants for being indoors and outdoors. This code handles
    both cases, as well as silencer sounds.
    @Param The firing mode (SWEP.Primary, SWEP.Secondary, etc...)
-----------------------------*/

function SWEP:HandleGunShootSound(mode)
    if (!mode.SingleShotSound) then
        if (self.LastSound == nil) then
            self.LastSound = 1
        end
        if (CurTime() - self:GetNextPrimaryFire() > mode.Delay) then
            self.LastSound = 1
        end
    end
    local sound = mode.Sound
    local volume = 100
    
    if (mode.Silenced) then
        sound = mode.SoundSilenced
        volume = 60
    elseif (mode.SoundInterior) then
        local traceData = {
            start = self.Owner:GetShootPos(),
            endpos = self.Owner:GetShootPos() + Vector(0, 0, 256),
            filter = self.Owner
        }
        if (util.TraceLine(traceData).Hit && !util.TraceLine(traceData).HitSky) then
            sound = mode.SoundInterior
        end
    end

    if (istable(sound)) then
        if (!mode.SingleShotSound) then
            sound = sound[self.LastSound]
        else
            sound = sound[math.random(1, #sound)]
        end
    end

    -- SND_DELAY is super important here, it fixes inconsistencies with audio playback.
    -- https://github.com/Facepunch/garrysmod-issues/issues/4578
    -- Don't believe me? Try emptying out the magazine of the Skorpion with this disabled.
    self:EmitSound(sound, volume, 100, 1, CHAN_WEAPON, SND_DELAY) 

    if (!mode.SingleShotSound) then
        self.LastSound = 1 + self.LastSound
        if ((mode.Silenced && self.LastSound > #mode.SoundSilenced) || (!mode.Silenced && self.LastSound > #mode.Sound)) then
            self.LastSound = 2
        end
    end
end


/*-----------------------------
    GetFireModeTable
    Returns the fire mode table
    Overriding Buu Base2 to simplify the firemode feature
    Since it's not a thing in FC3 and it's more of a vanity
    feature, I'm not going to use the base's proper firemode
    handling code
    @Returns SWEP.Primary data always
-----------------------------*/

function SWEP:GetFireModeTable()
    return self.Primary
end


/*-----------------------------
    HandleFireModeChange
    Code that runs when the fire mode is changed.
    Overriding my base to have the code a bit simpler
-----------------------------*/

function SWEP:HandleFireModeChange()
    if (self.FireModes == nil) then return end
    if (!GetConVar("sv_buu_fc3_firemodes"):GetBool()) then return end
    local time = 0.5
    local anim = self.ModeAnim
    local newmode = (self:GetBuu_FireMode()+1)%(#self.FireModes)
    local mode = self.FireModes[newmode+1]

    -- Change the firemode
    self:SetBuu_FireMode(newmode%(#self.FireModes))
    self.Owner:PrintMessage(HUD_PRINTCENTER, "Fire Mode Set To "..mode.name)

    for k, v in pairs(mode.data) do
        if (k == "Automatic") then
            self.Primary.Automatic = v
        elseif (k == "BurstFire") then
            self.Primary.BurstFire = v
        elseif (k == "Delay") then
            self.Primary.Delay = v
        elseif (k == "Anim") then
            self.Primary.Anim = v
        elseif (k == "AnimIron") then
            self.Primary.AnimIron = v
        end
    end

    -- Play a sound effect
    if (newmode == 0) then
        self:EmitSound("weapons/smg1/switch_burst.wav", 40, 100, 1, CHAN_ITEM)
    else
        self:EmitSound("weapons/smg1/switch_single.wav", 40, 100, 1, CHAN_ITEM)
    end
    
    -- Delay the next action for some time
    self:SetNextPrimaryFire(CurTime() + time)
end

/*-----------------------------
    HandleIronsights
    Handles ironsight logic
-----------------------------*/

-- Initialize a lookup table for sounds
function SWEP:HandleIronsights()

    -- Handle zoom level changing
    if (self:GetBuu_Ironsights() && self.Sniper && self.SniperZoom2 != -1 && self.Owner:KeyPressed(IN_USE)) then
        if (self:GetBuu_FC3_ZoomState() == 0) then
            self:SetBuu_FC3_ZoomState(1)
        else
            self:SetBuu_FC3_ZoomState(0)
        end
        self:EmitSound(self.ZoomChangeSound, 40, 100, 1, CHAN_ITEM)
    end

    -- Do the base's ironsight/zoom code
    BaseClass.HandleIronsights(self)

    -- Handle zoom levels
    if (self.TimeToScope == nil) then
        self.TimeToScope = 0
    end
    if (self.Sniper && self.TimeToScope < UnPredictedCurTime() && self.TimeToScope != 0) then
        if (self:GetBuu_FC3_ZoomState() == 0) then
            self.Owner:SetFOV(self.SniperZoom, 0.05)
        else
            self.Owner:SetFOV(self.SniperZoom2, 0.05)
        end
    end
end


/*-----------------------------
    PostDrawScope
    Allows extra stuff after drawing the scope
-----------------------------*/

function SWEP:PostDrawScope()

    -- Draw controls on sniper scope
    if (GetConVar("cl_buu_fc3_scopehints"):GetBool()) then
        local helptext = ""

        -- Find the breath keybind
        local breathbind = input.LookupBinding("+walk", true)
        local breathkeyname = "Unbound" 
        if (breathbind) then 
            breathkeyname = input.GetKeyName(input.GetKeyCode(breathbind))
        end

        -- Make the final text
        helptext = "Hold breath: "..breathkeyname
        if (self.SniperZoom2 != -1) then
            local zoombind = input.LookupBinding("+use", true)
            local zoomkeyname = "Unbound" 
            if (zoombind) then 
                zoomkeyname = input.GetKeyName(input.GetKeyCode(zoombind))
            end
            helptext = helptext.."\n".."Zoom: "..zoomkeyname
        end

        draw.DrawText(helptext, "Trebuchet24", ScrW()*0.5, ScrH()*0.75, Color(255, 255, 255, 255), TEXT_ALIGN_CENTER)
    end
end


/*-----------------------------
    SetMods
    Sets and removes mods on the weapon
    @Param The table of mods the weapon should have equipped
    @Param Whether this is weapon initialization or not
-----------------------------*/

function SWEP:SetMods(mods, init)
    if (!IsValid(self) && !IsValid(self.Owner)) then return end

    local vm = nil
    local oldlist = util.JSONToTable(self:GetBuu_FC3_Mods())
    local newlist = mods or {}

    local removedmods = {}
    local addedmods = {}

    if (init) then
        oldlist = {}
        self.ModsInited = true
    end
    if (IsValid(self.Owner) && self.Owner:IsPlayer() && IsValid(self.Owner:GetViewModel())) then
        vm = self.Owner:GetViewModel()
    end

    -- Find the differences
    for k, v in pairs(newlist) do
        if (!table.HasValue(oldlist, v)) then
            for cat, mods in pairs(self.Mods) do
                if (mods[v] != nil && BuuFC3_PlayerOwnsMod(self.Owner, self, mods[v]) && (!mods[v].extramod || (mods[v].extramod && GetConVar("sv_buu_fc3_extramods"):GetBool()) || init)) then
                    table.insert(addedmods, mods[v])
                    break
                end
            end
        end
    end
    for k, v in pairs(oldlist) do
        if (!table.HasValue(newlist, v)) then
            for cat, mods in pairs(self.Mods) do
                if (mods[v] != nil) then
                    table.insert(removedmods, mods[v])
                    break
                end
            end
        end
    end

    -- Verify we aren't going past the mod limit if it's enabled
    if (GetConVar("sv_buu_fc3_modlimit"):GetBool() && (table.Count(oldlist) + table.Count(addedmods) - table.Count(removedmods) > self.MaxMods)) then
        return
    end

    -- Clean up the viewmodel on initialization since in Deploy isn't always called on CLIENT
    if (init && vm) then
        vm:SetBodyGroups("000000000")
        vm:SetSkin(0)
        if CLIENT then
            for i=0, vm:GetBoneCount() do
                vm:ManipulateBonePosition(i, Vector(0, 0, 0))
            end
        end
    end

    -- Remove old mod functionality
    for _, moddata in pairs(removedmods) do
        if (moddata.bodygroup_mod) then
            self.BarrelBGOffset = {modifier = moddata.bodygroup_mod.modifier, group = moddata.bodygroup_mod.group, offset = 0}
        end
        if (moddata.bodygroup) then
            self:SetBodygroup(moddata.bodygroup.group, 0)
            if (vm) then
                vm:SetBodygroup(moddata.bodygroup.group, 0)
            end
        end
        if (moddata.silencer_attach) then
            self.Primary.UseSilencerAttachment = false
        end
        if (moddata.silencer) then
            self.Primary.Silenced = false
        end
        if (moddata.magextend) then
            self.Primary.ClipSize = self.UnmoddedPrimaryClipSize
            if (self:Clip1() > self.Primary.ClipSize) then
                if (SERVER) then
                    self.Owner:GiveAmmo(self:Clip1() - self.Primary.ClipSize, self:GetPrimaryAmmoType(), true)
                end
                self:SetClip1(self.Primary.ClipSize)
            end 
        end
        if (moddata.ironpos) then
            self.IronSightsPos = self.UnmoddedIronPos
            self.IronSightsShootPos = self.UnmoddedIronShootPos
        end
        if (moddata.ironang) then
            self.IronSightsAng = self.UnmoddedIronAng
            self.IronSightsShootAng = self.UnmoddedIronShootAng
        end
        if (moddata.dotmat) then
            self.IronParallaxDot_Mat = nil
        end
        if (moddata.ironfov) then
            self.IronsightFOV = self.UnmoddedIronFOV
        end
        if (moddata.sniperzoom) then
            self.SniperZoom = self.UnmoddedSniperZoom
        end
        if (moddata.sniperzoom2) then
            self.SniperZoom2 = self.UnmoddedSniperZoom2
        end
        if (moddata.snipertex) then
            self.SniperTexture = self.UnmoddedSniperTexture
        end
        if (moddata.sniperskin) then
            self.SniperSkin = self.UnmoddedSniperSkin
        end
        if (moddata.accuracy) then
            self.Primary.Cone = self.UnmoddedCone
        end
    end

    -- Add new mod functionality
    for _, moddata in pairs(addedmods) do
        if (moddata.bodygroup_mod) then
            self.BarrelBGOffset = {modifier = moddata.bodygroup_mod.modifier, group = moddata.bodygroup_mod.group, offset = moddata.bodygroup_mod.offset}
        end
        if (moddata.bodygroup) then
            self:SetBodygroup(moddata.bodygroup.group, moddata.bodygroup.sub)
            if (vm) then
                vm:SetBodygroup(moddata.bodygroup.group, moddata.bodygroup.sub)
            end
        end
        if (moddata.silencer) then
            self.Primary.Silenced = true
        end
        if (moddata.silencer_attach) then
            self.Primary.UseSilencerAttachment = true
        end
        if (moddata.magextend) then
            if (self:Clip1() == self.UnmoddedPrimaryClipSize) then
                local maxgive = math.min(moddata.magextend, self.Owner:GetAmmoCount(self:GetPrimaryAmmoType()))
                self:SetClip1(self.UnmoddedPrimaryClipSize + maxgive)
                self.Owner:RemoveAmmo(maxgive, self:GetPrimaryAmmoType())
            end 
            self.Primary.ClipSize = self.UnmoddedPrimaryClipSize + moddata.magextend
        end
        if (moddata.ironpos) then
            self.IronSightsPos = moddata.ironpos
            if (self.IronSightsShootPos && self.IronSightsShootPos != -1) then
                local diff = (moddata.ironpos - self.UnmoddedIronPos)
                self.IronSightsShootPos = self.UnmoddedIronShootPos + diff - Vector(0, diff.y/1.4, 0)
            end
        end
        if (moddata.ironang) then
            self.IronSightsAng = moddata.ironang
            if (self.IronSightsShootAng && self.IronSightsShootAng != -1) then
                local diff = (moddata.ironang - self.UnmoddedIronAng)
                self.IronSightsShootAng = self.UnmoddedIronShootAng + diff
            end
        end
        if (moddata.ironfov) then
            self.IronsightFOV = moddata.ironfov
        end
        if (moddata.sniperzoom) then
            self.SniperZoom = moddata.sniperzoom
        end
        if (moddata.sniperzoom2) then
            self.SniperZoom2 = moddata.sniperzoom2
        end
        if (moddata.snipertex) then
            self.SniperTexture = moddata.snipertex
        end
        if (moddata.sniperskin) then
            self.SniperSkin = moddata.sniperskin
        end
        if (moddata.dotmat) then
            self.IronParallaxDot_Mat = moddata.dotmat
            self.IronParallaxDot_DotSize = moddata.dotsize
            self.IronParallaxDot_ScopeSize = moddata.scopesize
            self.IronParallaxDot_ScopePos = moddata.scopepos
            self.IronParallaxDot_ScopeBox = moddata.scopebox
        end
        if (moddata.accuracy) then
            self.Primary.Cone = self.UnmoddedCone - moddata.accuracy
        end
    end

    -- Barrel offset needs a second pass
    if (self.BarrelBGOffset) then
        local moddata = nil
        if (table.HasValue(mods, self.BarrelBGOffset.modifier)) then
            for _, mods in pairs(self.Mods) do
                for modname, data in pairs(mods) do
                    if (modname == self.BarrelBGOffset.modifier) then
                        moddata = data
                        break
                    end
                end
                if (moddata) then
                    break
                end
            end
        end
        if (moddata) then
            self:SetBodygroup(self.BarrelBGOffset.group, moddata.bodygroup.sub + self.BarrelBGOffset.offset)
            if (vm) then
                vm:SetBodygroup(self.BarrelBGOffset.group, moddata.bodygroup.sub + self.BarrelBGOffset.offset)
            end
        else
            self:SetBodygroup(self.BarrelBGOffset.group, self.BarrelBGOffset.offset)
            if (vm) then
                vm:SetBodygroup(self.BarrelBGOffset.group, self.BarrelBGOffset.offset)
            end
        end
    end

    self:SetBuu_FC3_Mods(util.TableToJSON(newlist))
end


/*-----------------------------
    SetPaintJob
    Sets paint jobs on the weapon
    @Param The index of the paint job
-----------------------------*/

function SWEP:SetPaintJob(paint)
    if (!IsValid(self) && !IsValid(self.Owner)) then return end
    if (self.PaintJobs != nil && !BuuFC3_PlayerOwnsPaintJob(self.Owner, self, self.PaintJobs[paint])) then return end
    self:SetBuu_FC3_PaintJob(paint)
    self:SetSkin(paint)
    self.Owner:GetViewModel():SetSkin(paint)
end


/*-----------------------------
    DrawWorldModel
    Called when we are about to draw the opaque 
    parts of the weapon's world model.
    @Param The STUDIO_ flags for this render operation.
-----------------------------*/

function SWEP:DrawWorldModel(flags)

    if (IsValid(self.Owner) && self.Owner:IsPlayer() && self.Owner.FC3_ThrowState != THROWSTATE_NONE) then
        if (self.Owner.FC3_ThrowState != nil && self.Owner.FC3_ThrowState < THROWSTATE_THROWING) then
            local boneid = self.Owner:LookupBone("ValveBiped.Bip01_R_Hand")
            if !boneid then return end

            local matrix = self.Owner:GetBoneMatrix(boneid)
            if !matrix then return end

            mdl = ClientsideModel("models/weapons/FarCry3/w_grenade.mdl")
            mdl:SetParent(self.Owner)
            mdl:AddEffects(EF_BONEMERGE)
            mdl:DrawModel()
            mdl:Remove()
        end
    else
        if (self.WorldMagBodygroup != -1) then
            if (self.reloadstart == nil) then
                self.reloadstart = 0
            end
            if (!self:GetBuu_Reloading()) then
                self.reloadstart = CurTime()
            end
            if (self:GetBuu_ReloadAmmoTime() > CurTime()) then
                if (self.reloadstart < CurTime() && self.reloadstart+self.MagDropTime < CurTime()) then
                    self:SetBodygroup(self.WorldMagBodygroup, 1)
                end
            else
                self:SetBodygroup(self.WorldMagBodygroup, 0)
            end
        end
        self:DrawModel(flags)
    end

end


/*-----------------------------
    HandleBarrelSmoke
    Handles emitting smoke from the barrel
-----------------------------*/

function SWEP:HandleBarrelSmoke()
    if (GetConVar("cl_buu_barrelsmoke"):GetBool() && self.CanSmoke && (SERVER || IsFirstTimePredicted())) then
    
        -- Initialize the variables if they aren't already
        if (self.Smoke == nil) then
            self.Smoke = 0
            self.NextSmoke = 0
        end
        
        -- Calculate the smoke value based on the firing delay
        local mode = self:GetFireModeTable()
        if (self:GetBuu_FireTime()+0.2 > CurTime()) then
            self.Smoke = self.Smoke + mode.Delay*2
        end
        self.Smoke = math.max(self.Smoke-mode.Delay/10, 0)
        
        -- If we hit a arbitrary firing amount, and the player stopped firing, emit the smoke effect
        if (self.Smoke >= mode.Delay*100 && self.NextSmoke < CurTime() && (!self.Owner:KeyDown(IN_ATTACK) || self:Clip1() == 0) && self:GetBuu_FireTime()+0.5 < CurTime()) then
            self.Smoke = 0
            self.NextSmoke = CurTime()+3
            
            -- Emit the smoke effect on the gun's barrel
            local pos = self.Owner:GetShootPos()
            local ang
            local attachment = 1
            if (self.Primary.Silenced || self.Primary.UseSilencerAttachment) then
                local bone = self:LookupBone("FX_FIRE_SILENCER")
                if (bone) then
                    pos, ang = self:GetBonePosition(bone)
                    attachment = 3
                end
            end
            local fx = EffectData()
            fx:SetOrigin(pos)
            fx:SetEntity(self.Owner:GetActiveWeapon())
            fx:SetStart(pos)
            fx:SetNormal(self.Owner:GetAimVector())
            fx:SetAttachment(attachment)
            util.Effect("buu_smoketrail", fx)
        end
    end
end


/*-----------------------------
    MuzzleFlashEffect
    Handles the muzzleflash effect emission
    @Param Where to attach the effect to
-----------------------------*/

local FLAG_SPARKS    = 1
function SWEP:MuzzleFlashEffect(attachment)
    if (self.Primary.Silenced || self.Primary.UseSilencerAttachment) then
        local bone = self:LookupBone("FX_FIRE_SILENCER")
        if (bone) then
            local pos, ang = self:GetBonePosition(bone)
            attachment.Pos = pos
            attachment.Ang = ang
            attachment.Num = self.MuzzleEffectAttachmentSilenced
        end
    end

    -- Select which muzzle effect to use
    local effect = self.MuzzleEffect
    if (self:GetFireModeTable().Silenced) then
        effect = self.MuzzleEffectS
    end

    -- Emit the effect if it exists
    if (effect) then
        local flags = 0
        local fx = EffectData()
        fx:SetOrigin(attachment.Pos)
        fx:SetStart(attachment.Pos)
        fx:SetNormal(attachment.Ang:Forward())
        fx:SetAngles(attachment.Ang)
        fx:SetScale(self.MuzzleEffectScale)
        if (self.Owner == LocalPlayer() && !self.Owner:ShouldDrawLocalPlayer()) then
            fx:SetEntity(LocalPlayer():GetViewModel())
        else
            fx:SetEntity(self)
        end
        if (self.MuzzleEffectSparks) then
            flags = bit.bor(flags, FLAG_SPARKS)
        end
        fx:SetFlags(flags)
        if (!self.Primary.Silenced) then
            fx:SetAttachment(self.MuzzleEffectAttachment)
        end
        util.Effect(effect, fx)
    end
end


net.Receive("BuuFC3_SetNewPaintJob", function(len, pl)
    local wep = net.ReadEntity()
    local paint = net.ReadInt(32)
    local ply
    if (CLIENT) then
        ply = LocalPlayer()
    else
        ply = pl
    end
    if IsValid(wep) && wep.IsBuu342FC3SWEP && (wep.CanChangePaintJobs  || game.SinglePlayer()) then
        wep:SetPaintJob(paint)
    end
end)


net.Receive("BuuFC3_SetMods", function(len, pl)
    local wep = net.ReadEntity()
    local mods = net.ReadString()
    local init = net.ReadBool()
    local ply
    if (CLIENT) then
        ply = LocalPlayer()
    else
        ply = pl
    end
    if IsValid(wep) && wep.IsBuu342FC3SWEP && (wep.CanChangeMods || init || game.SinglePlayer()) then
        wep:SetMods(util.JSONToTable(mods), init)
    end
end)


if SERVER then
    util.AddNetworkString("BuuFC3_SetNewPaintJob")
    util.AddNetworkString("BuuFC3_SetMods")
end


function SWEP:DrawScope()
    if (!GetConVar("cl_buu_fc3_3dscope"):GetBool()) then
        BaseClass.DrawScope(self)
    end
end

hook.Add("PlayerCanPickupWeapon", "BuuFC3_PickupWeapons", function(ply, weapon)
    if (weapon.IsBuu342FC3SWEP) then
        local groundgun = weapon:GetCreationTime()+0.1 < CurTime()

        if (groundgun) then
            local ammotype = weapon:GetPrimaryAmmoType()
            local ammoleft = weapon:Clip1()

            ply:GiveAmmo(ammoleft, ammotype)
            weapon:SetClip1(0)

            if (!ply:KeyDown(IN_USE)) then
                return false
            end
        end

        return true
    end
end)





if CLIENT then
    hook.Add("PostDrawOpaqueRenderables", "BuuFC3_Scope3D", function(depth, skybox)

        if (GetConVar("cl_buu_fc3_3dscope"):GetBool()) then
            if depth or skybox then return end

            local ply = LocalPlayer()
            if not IsValid(ply) then return end

            local wep = ply:GetActiveWeapon()
            if not IsValid(wep) or not wep.IsBuu342FC3SWEP then return end
            if not wep:IsScoped() then return end

            if not IsValid(wep.ScopeModel) then
                wep.ScopeModel = ClientsideModel(
                    wep.Scope3DModel,
                    RENDERGROUP_OPAQUE
                )

                if not IsValid(wep.ScopeModel) then return end

                wep.ScopeModel:SetNoDraw(true)
                wep.ScopeModel:SetPlaybackRate(1)
            end

            local sequenceMap = {
                ["shoot"]        = "shoot_iron",
                ["shoot_empty"]  = "shoot_iron",
                ["reload"]       = "reload_iron",
                ["reload_empty"] = "reload_iron_empty",
                ["idle1"]        = "idle_iron",
                ["idle2"]        = "idle_iron",
                ["idle3"]        = "idle_iron",
            }

            local mdl = wep.ScopeModel
            local vm = ply:GetViewModel()
            local vmseq = vm:GetSequenceName(vm:GetSequence())
            local targetName = sequenceMap[vmseq] or "idle_iron"

            local targetSequence = mdl:LookupSequence(targetName)

            if targetSequence >= 0 then
                if mdl:GetSequence() ~= targetSequence then
                    mdl:ResetSequence(targetSequence)
                    mdl:SetPlaybackRate(vm:GetPlaybackRate())
                end
                mdl:SetCycle(vm:GetCycle())
            end

            local eyePos = EyePos()
            local eyeAng = EyeAngles()

            cam.Start3D(
                eyePos,
                eyeAng,
                10,
                nil,
                nil,
                nil,
                nil,
                0.1,
                10
            )

                cam.IgnoreZ(true)

                    mdl:SetPos(eyePos - eyeAng:Forward() * wep.Scope3DZoom
                        + eyeAng:Forward()*wep.Scope3DPos.x
                        + eyeAng:Right()*wep.Scope3DPos.y
                        + eyeAng:Up()*wep.Scope3DPos.z
                    )
                    mdl:SetAngles(eyeAng)

                    mdl:SetupBones()

                    -- Because of how MDL files are compiled, there seems to be some precision loss.
                    -- And since the scope model is super close to the screen, jitter becomes super
                    -- visible. This block of code smoothly translates the SCOPE_HI bone used in the
                    -- 3D scopes to the final position.
                    local startCycle = 0.8
                    local endCycle = 0.99
                    local cycle = mdl:GetCycle()
                    if cycle >= startCycle and cycle <= endCycle then
                        local bone = mdl:LookupBone("SCOPE_HI")
                        local from = mdl:GetBoneMatrix(bone)
                        local fromPos, fromAng = from:GetTranslation(), from:GetAngles()

                        mdl:SetCycle(1)
                        mdl:InvalidateBoneCache()
                        mdl:SetupBones()

                        local target = mdl:GetBoneMatrix(bone)
                        local targetPos, targetAng = target:GetTranslation(), target:GetAngles()

                        mdl:SetCycle(cycle)
                        mdl:InvalidateBoneCache()
                        mdl:SetupBones()

                        local t = (cycle - startCycle) / (endCycle - startCycle)
                        local result = mdl:GetBoneMatrix(bone)
                        result:SetTranslation(LerpVector(t, fromPos, targetPos))
                        result:SetAngles(LerpAngle(t, fromAng, targetAng))
                        mdl:SetBoneMatrix(bone, result)
                    elseif cycle > endCycle and cycle < 1 then
                        mdl:SetCycle(1)
                        mdl:InvalidateBoneCache()
                        mdl:SetupBones()
                    end
                    mdl:SetSkin(wep.SniperSkin or 0)
                    mdl:DrawModel()

                cam.IgnoreZ(false)

            cam.End3D()
        end
    end)

    local BlurMat = Material( "effects/farcry3/scopeblur" )
    hook.Add("RenderScreenspaceEffects", "BuuFC3_Scope3DBlur", function()

        if (GetConVar("cl_buu_fc3_3dscope"):GetBool()) then
            local ply = LocalPlayer()
            if not IsValid(ply) then return end

            local wep = ply:GetActiveWeapon()
            if not IsValid(wep) or not wep.IsBuu342FC3SWEP then return end
            if not wep:IsScoped() then return end

            local BlurSize = 3
            cam.Start2D()
                surface.SetMaterial(BlurMat)
                surface.SetDrawColor(255, 255, 255, 255)
                for i = 1, BlurSize do
                    render.CopyRenderTargetToTexture(render.GetScreenEffectTexture())
                    surface.DrawTexturedRect(0, 0, ScrW(), ScrH())
                end
            cam.End2D()
        end
    end)


    /*-----------------------------
        Buu_FC3_ThrowingViewModelLower
        Lowers the viewmodel when throwing a Grenade
        @Param The weapon
        @Param The viewmodel
        @Param The old viewmodel position (before we change it)
        @Param The old viewmodel angle (before we change it)
        @Param The new viewmodel position
        @Param The new viewmodel angle
    -----------------------------*/

    local function Buu_FC3_ThrowingViewModelLower(wep, vm, oldpos, oldang, pos, ang) 
    
        -- If a Grenade is currently being thrown
        if (LocalPlayer().FC3_ThrowState != nil && LocalPlayer().FC3_ThrowState >= THROWSTATE_START) then
            -- Calculate how much change to make
            local change = 1
            local mult = 1
            if (LocalPlayer().FC3_ThrowState == THROWSTATE_START) then
                change = 1-(LocalPlayer().FC3_ThrowTime - CurTime())/THROWTIME_START
            elseif (LocalPlayer().FC3_ThrowState < THROWSTATE_THROWN) then
                change = 1
                mult = 2
            elseif (LocalPlayer().FC3_ThrowState == THROWSTATE_THROWN) then
                change = (LocalPlayer().FC3_ThrowTime - CurTime())/THROWTIME_THROWN
            end
            change = (change/2)*math.pi
            if change < 0 then
                change = 0
            end
            local newpos = pos + Vector(0,0,math.sin(change*2)*2)
            local newang = ang + Angle(math.sin(change)*30,0,0)*mult
            
            -- Rotate the viewmodel
            if (weapons.IsBasedOn(wep:GetClass(), "mg_base")) then -- Workaround for Mushroom Guy's Modern Warfare Base
                wep.m_ViewModel:SetPos(newpos)
                wep.m_ViewModel:SetAngles(newang)
            else
                vm:SetRenderOrigin(newpos)
                vm:SetRenderAngles(newang)
            end
        end
    end
    hook.Add("CalcViewModelView", "Buu_FC3_ThrowingViewModelLower", Buu_FC3_ThrowingViewModelLower)


    /*-----------------------------
        Buu_FC3_ThrowingAnimation
        Creates a fake viewmodel that plays the Grenade throwing animation
    -----------------------------*/

    local function Buu_FC3_ThrowingAnimation() 
        local ply = LocalPlayer()
    
        -- If a Grenade is currently being thrown
        if (ply.FC3_ThrowState != nil && ply.FC3_ThrowState > THROWSTATE_START && ply.FC3_ThrowState <= THROWSTATE_THROWING && GetViewEntity() == LocalPlayer() && !LocalPlayer():ShouldDrawLocalPlayer()) then

            -- Create a 3D camera, and iterate through all the entities
            cam.Start3D(EyePos(), EyeAngles(), 50) 
            cam.IgnoreZ(true)
                for k, v in pairs(ents.GetAll()) do
                
                    -- If we found our viewmodel
                    if (v:GetClass() == "viewmodel") then
                    
                        -- Don't manipulate our current viewmodel model
                        v:SetRenderOrigin(EyePos())
                        v:SetRenderAngles(EyeAngles())
                        
                        -- Get the player's c_hands, and make sure they exist
                        local simplemodel = player_manager.TranslateToPlayerModelName( ply:GetModel() )
                        local info = player_manager.TranslatePlayerHands( simplemodel )
                        if (!info) then return end
                        
                        -- If the Grenade throw clientside model doesn't exist, create it
                        if (!IsValid(ply.Grenade)) then
                            ply.Grenade = ClientsideModel("models/weapons/FarCry3/c_grenade.mdl")
                        end
                        
                        -- Set stuff on the Grenade throwing viewmodel, but don't render it
                        ply.Grenade:SetRenderOrigin(v:GetPos())
                        ply.Grenade:SetRenderAngles(v:GetAngles())
                        if (ply.FC3_ThrowState == THROWSTATE_PRIME) then
                            ply.Grenade:ResetSequence("prime")
                            ply.Grenade:SetCycle(1 - (ply.FC3_ThrowTime-CurTime())/THROWTIME_PRIME)
                        elseif (ply.FC3_ThrowState == THROWSTATE_COOKING) then
                            ply.Grenade:ResetSequence("cook")
                            ply.Grenade:SetCycle(1 - (ply.FC3_ThrowLife-CurTime())/THROWTIME_COOKING)
                        elseif (ply.FC3_ThrowState == THROWSTATE_THROWING) then
                            ply.Grenade:ResetSequence("throw")
                            ply.Grenade:SetCycle(1 - (ply.FC3_ThrowTime-CurTime())/THROWTIME_THROWING)
                        end
                        ply.Grenade:SetupBones()
                        ply.Grenade:DrawModel()
                        ply.Grenade:SetNoDraw(true)
                        
                        -- If the viewmodel hands don't exist, create them
                        if (!IsValid(ply.GrenadeHands)) then
                            ply.GrenadeHands = ClientsideModel(info.model)
                        end
                        
                        -- Get the player's color
                        local playerColor = v:GetOwner():GetPlayerColor()
                        ply.GrenadeHands.GetPlayerColor = function()
                            return playerColor
                        end
                        
                        -- Draw the Grenade throwing hands by bonemerging them to the Grenade throw viewmodel
                        ply.GrenadeHands:SetSkin(info.skin)
                        ply.GrenadeHands:SetBodyGroups(info.body)
                        ply.GrenadeHands:AddEffects(EF_BONEMERGE)
                        ply.GrenadeHands:SetParent(ply.Grenade)
                        ply.GrenadeHands:DrawModel()
                        ply.GrenadeHands:SetNoDraw(true)
                    end
                end
            cam.IgnoreZ(false)
            cam.End3D() 
        end
        
        -- If we're not throwing anymore, or the player is dead, then remove the clientside model
        if (!IsValid(ply) || !ply:Alive() || (ply.FC3_ThrowState == nil || ply.FC3_ThrowState == 0)) then
            if (ply.Grenade != nil) then
                ply.Grenade:Remove()
                ply.Grenade = nil
                ply.GrenadeHands:Remove()
                ply.GrenadeHands = nil
            end
        end
    end
    hook.Add("RenderScreenspaceEffects", "Buu_FC3_ThrowingAnimation", Buu_FC3_ThrowingAnimation)
end

/*-----------------------------
    Buu_FC3_BindChecks
    Checks if the player pressed specific binds used by the FC3 SWEPs
    @Param The player to check
    @Param The button that was pressed
-----------------------------*/

local function Buu_FC3_BindChecks(ply, button)
    local wep = ply:GetActiveWeapon()
    
    -- If the player pressed the Grenade button, and they can use Grenades
    if (button == GetConVar("cl_buu_fc3_grenadebutton"):GetInt() && ply:GetAmmoCount("Grenade") > 0 && (ply.FC3_ThrowState == nil || ply.FC3_ThrowState == THROWSTATE_NONE)) then
        local throwing = false
        
        -- Ensure that the player can use Grenades
        if (IsValid(wep) && wep.IsBuu342FC3SWEP) then
            throwing = (!wep:GetBuu_Sprinting() && !wep:GetBuu_NearWall() && !wep:GetBuu_Ironsights() && !wep:GetBuu_Reloading() && wep:GetNextPrimaryFire() < CurTime())
        elseif (GetConVar("sv_buu_fc3_grenadealways"):GetBool()) then
            throwing = (wep:GetNextPrimaryFire() < CurTime())
        end
        
        -- If they can, throw the Grenade
        if (throwing && SERVER) then
            ply.FC3_ThrowState = THROWSTATE_START
            ply.FC3_ThrowCooking = true
            ply.FC3_ThrowTime = CurTime() + THROWTIME_START
            ply.FC3_ThrowLife = 0
            if (IsValid(ply:GetActiveWeapon())) then
                ply:GetActiveWeapon():SetNextPrimaryFire(CurTime() + THROWTIME_START + THROWTIME_PRIME + THROWTIME_COOKING + THROWTIME_THROWING + THROWTIME_THROWN)
            end
            
            -- Network the throw to the client
            net.Start("Buu_FC3_ClientsideGrenadeThrow")
                net.WriteBool(ply.FC3_ThrowCooking)
                net.WriteInt(ply.FC3_ThrowState, 32)
                net.WriteFloat(ply.FC3_ThrowTime)
                net.WriteFloat(ply.FC3_ThrowLife)
                net.WriteBool(ply.FC3_ThrowHappened)
            net.Send(ply)
        end
    end
end
hook.Add("PlayerButtonDown", "Buu_FC3_BindChecks", Buu_FC3_BindChecks)

local function Buu_FC3_BindChecksUp(ply, button)
    if (button == GetConVar("cl_buu_fc3_grenadebutton"):GetInt()) then
        if (ply.FC3_ThrowState != nil && ply.FC3_ThrowState > THROWSTATE_NONE) then
            ply.FC3_ThrowCooking = false

            -- Network the throw to the client
            net.Start("Buu_FC3_ClientsideGrenadeThrow")
                net.WriteBool(ply.FC3_ThrowCooking)
                net.WriteInt(ply.FC3_ThrowState, 32)
                net.WriteFloat(ply.FC3_ThrowTime)
                net.WriteFloat(ply.FC3_ThrowLife)
                net.WriteBool(ply.FC3_ThrowHappened)
            net.Send(ply)
        end
    end
end
hook.Add("PlayerButtonUp", "Buu_FC3_BindChecksUp", Buu_FC3_BindChecksUp)


/*-----------------------------
    Buu_FC3_ThrowNade
    Throws the Grenade
    @Param The player that threw the Grenade
    @Param The move data
-----------------------------*/

local lastsoundtick = 0
local function Buu_FC3_ThrowNade(ply, mv)

    local networkchange = false

    if (ply.FC3_ThrowState == THROWSTATE_START && ply.FC3_ThrowTime < CurTime()) then
        ply.FC3_ThrowState = THROWSTATE_PRIME
        ply.FC3_ThrowTime = CurTime() + THROWTIME_PRIME
        ply.FC3_ThrowHappened = false
        ply:RemoveAmmo(1, "Grenade")
        networkchange = true
    end

    if (ply.FC3_ThrowState == THROWSTATE_PRIME && ply.FC3_ThrowTime < CurTime()) then
        if (ply.FC3_ThrowCooking) then
            ply.FC3_ThrowState = THROWSTATE_COOKING
        else
            ply.FC3_ThrowState = THROWSTATE_THROWING
            ply.FC3_ThrowTime = CurTime() + THROWTIME_THROWING
        end
        ply.FC3_ThrowLife = CurTime() + THROWTIME_COOKING
        networkchange = true
    end

    if (ply.FC3_ThrowState != nil && ply.FC3_ThrowState >= THROWSTATE_COOKING && ply.FC3_ThrowState <= THROWSTATE_THROWING) then
        if (lastsoundtick == nil || math.floor(CurTime()/0.35) != lastsoundtick) then
            ply:EmitSound("FarCry3/weapons/Grenade/active.wav", 40, 100, 1, CHAN_ITEM)
            lastsoundtick = math.floor(CurTime()/0.35)
        end
    end

    if (ply.FC3_ThrowState == THROWSTATE_COOKING) then

        if (!ply.FC3_ThrowCooking) then
            ply.FC3_ThrowState = THROWSTATE_THROWING
            ply.FC3_ThrowTime = CurTime() + THROWTIME_THROWING
            ply:SetAnimation(PLAYER_ATTACK1)
            networkchange = true
        end
        
        if (ply.FC3_ThrowLife < CurTime()) then
            -- Explode in the player's hand
        end
    end

    if (ply.FC3_ThrowState == THROWSTATE_THROWING && !ply.FC3_ThrowCooking) then
    
        -- Reset the timer and play a throwing sound
        if (ply.FC3_ThrowTime-CurTime() < (THROWTIME_THROWING-THROWTIME_THROW)) then
            if IsValid(ply:GetActiveWeapon()) then
                ply:GetActiveWeapon():SetNextPrimaryFire(CurTime() + THROWTIME_THROWING + THROWTIME_THROWN)
            end
            
            -- Throw the Grenade serverside
            if (SERVER && !ply.FC3_ThrowHappened) then
                ply.FC3_ThrowHappened = true
                        
                -- Create the Grenade
                local ent = ents.Create("ent_buu_fc3_grenade_thrown")
                local pos = ply:GetShootPos()
                pos = pos + ply:GetForward()*5 
                pos = pos + ply:GetRight()*(-2)
                pos = pos + ply:GetUp()*(-4)
                ent:SetPos(pos)
                ent:SetAngles(Angle(ply:GetAngles().p, ply:GetAngles().y, 0))
                ent:SetOwner(ply)
                ent.Fuse = ply.FC3_ThrowLife-CurTime()
                ent.Owner = ply
                ent:Spawn()
                ent:Activate()
                 
                 -- Apply velocity to the Grenade
                local phys = ent:GetPhysicsObject()
                local dir = ply:GetAimVector()
                phys:ApplyForceCenter(dir*6000)
            end
            
        end

        if (ply.FC3_ThrowTime < CurTime()) then
            ply.FC3_ThrowTime = CurTime() + THROWTIME_THROWN
            ply.FC3_ThrowState = THROWSTATE_THROWN
            networkchange = true
        end
    end

    if (ply.FC3_ThrowState == THROWSTATE_THROWN && ply.FC3_ThrowTime < CurTime()) then
        ply.FC3_ThrowState = THROWSTATE_NONE
        networkchange = true
    end

    if (networkchange) then
        net.Start("Buu_FC3_ClientsideGrenadeThrow")
            net.WriteBool(ply.FC3_ThrowCooking)
            net.WriteInt(ply.FC3_ThrowState, 32)
            net.WriteFloat(ply.FC3_ThrowTime)
            net.WriteFloat(ply.FC3_ThrowLife)
            net.WriteBool(ply.FC3_ThrowHappened)
        net.Send(ply)
    end
end
hook.Add("PlayerTick", "Buu_FC3_ThrowNade", Buu_FC3_ThrowNade)


/*-----------------------------
    Buu_FC3_ClientsideGrenadeThrow
    Receives indication that we're throwing a Grenade from the server
    @Param The length of incoming network data
    @Param The player to check
-----------------------------*/

local function Buu_FC3_ClientsideGrenadeThrow(len, ply)
    local oldstate = LocalPlayer().FC3_ThrowState
    LocalPlayer().FC3_ThrowCooking = net.ReadBool()
    LocalPlayer().FC3_ThrowState = net.ReadInt(32)
    LocalPlayer().FC3_ThrowTime = net.ReadFloat()
    LocalPlayer().FC3_ThrowLife = net.ReadFloat()
    LocalPlayer().FC3_ThrowHappened = net.ReadBool()
    if (oldstate != THROWSTATE_START && LocalPlayer().FC3_ThrowState == THROWSTATE_START) then
        local SoundList = {Sound("FarCry3/weapons/holster1.wav"), Sound("FarCry3/weapons/holster2.wav")}
        LocalPlayer():EmitSound(SoundList[math.random(1, #SoundList)], 40, 100, 1, CHAN_ITEM)
    elseif (oldstate != THROWSTATE_PRIME && LocalPlayer().FC3_ThrowState == THROWSTATE_PRIME) then
        LocalPlayer():EmitSound("Weapon_FC3_Grenade.PullPin", 40, 100, 1, CHAN_ITEM)
    elseif (oldstate != THROWSTATE_THROWING && LocalPlayer().FC3_ThrowState == THROWSTATE_THROWING) then
        LocalPlayer():EmitSound("Weapon_FC3_Grenade.Throw", 40, 100, 1, CHAN_ITEM)
        LocalPlayer():SetAnimation(PLAYER_ATTACK1)
    elseif (oldstate != THROWSTATE_THROWN && LocalPlayer().FC3_ThrowState == THROWSTATE_THROWN && !LocalPlayer().FC3_ThrowHappened) then
        local SoundList = {Sound("FarCry3/weapons/deploy1.wav"), Sound("FarCry3/weapons/deploy2.wav")}
        LocalPlayer():EmitSound(SoundList[math.random(1, #SoundList)], 40, 100, 1, CHAN_ITEM)
    end
end
net.Receive("Buu_FC3_ClientsideGrenadeThrow", Buu_FC3_ClientsideGrenadeThrow)

if SERVER then
util.AddNetworkString("Buu_FC3_ClientsideGrenadeThrow")
end

function SWEP:HandleHoldtypes(anim)
    BaseClass.HandleHoldtypes(self, anim)
    if (IsValid(self.Owner) && self.Owner:IsPlayer() && self.Owner.FC3_ThrowState != THROWSTATE_NONE) then
        self:SetHoldType("grenade")
        self:SetWeaponHoldType(self:GetHoldType())
    end
end


                                                                                 
function SWEP:GetNPCBurstSettings()
    -- Minimum shots per burst, Maximum shots per burst, Delay between each shot
    return 1, math.ceil(self.Primary.ClipSize/7), self.Primary.Delay
end


hook.Add("EntityTakeDamage", "BuuFC3_DmgScaling", function(target, dmginfo)
    if (IsValid(dmginfo:GetWeapon()) && dmginfo:GetWeapon().IsBuu342FC3SWEP) then
        local attacker = dmginfo:GetAttacker()
        if (IsValid(attacker)) then
            if (attacker:IsPlayer()) then
                dmginfo:ScaleDamage(GetConVar("sv_buu_fc3_damageply"):GetFloat())
            elseif (attacker:IsNPC()) then
                dmginfo:ScaleDamage(GetConVar("sv_buu_fc3_damagenpc"):GetFloat())
            end
        end
    end
end)