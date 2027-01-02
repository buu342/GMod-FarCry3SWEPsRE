/**************************************************************
            Far Cry 3 SWEPs Client+Server Settings
https://github.com/buu342/GMod-RAGESWEPS
**************************************************************/

if CLIENT then

    local function Buu_FC3_Settings()
    
        spawnmenu.AddToolMenuOption("Options", "Far Cry 3 SWEPs Settings", "FC3SWEPsSettings_Client", "Client", "", "", function(panel)

            local FC3SWEPsSettings = {
                Options = {}, 
                CVars = {}, 
                Label = "#Presets", 
                MenuButton = "1", 
                Folder = "Far Cry 3 SWEPs Settings"
            }
            
            FC3SWEPsSettings.Options["#Default"] = {
                cl_buu_fc3_modmenubind = "",
                cl_buu_fc3_hud = "1",
                cl_buu_fc3_heatwave = "1",
                cl_buu_fc3_3dscope = "1",
                cl_buu_fc3_scopehints = "1",
            }

            panel:AddControl("ComboBox", FC3SWEPsSettings)
            
            panel:AddControl( "Numpad", { Label = "Mod Menu Key", Command = "cl_buu_fc3_modmenubind", ButtonSize = 22 } )
            
            panel:AddControl("Label", {Text = ""})

            panel:AddControl("CheckBox", {
                Label = "Use Far Cry 3 style ammo display",
                Command = "cl_buu_fc3_hud",
            })

            panel:AddControl("CheckBox", {
                Label = "3D sniper scope",
                Command = "cl_buu_fc3_3dscope",
            })

            panel:AddControl("CheckBox", {
                Label = "Show controls in scopes",
                Command = "cl_buu_fc3_scopehints",
            })

            panel:AddControl("Label", {Text = ""})

            panel:AddControl("CheckBox", {
                Label = "Heatwave Effect",
                Command = "cl_buu_fc3_heatwave",
            })

            panel:AddControl("Label", {Text = ""})
            
            panel:AddControl( "Numpad", { Label = "Grenade Key", Command = "cl_buu_fc3_grenadebutton", ButtonSize = 22 } )
            /*
            panel:AddControl( "Numpad", { Label = "Ammo Swap Key (Forward)", Command = "cl_buu_rage_ammobutton", ButtonSize = 22 } )
            panel:AddControl( "Numpad", { Label = "Ammo Swap Key (Backward)", Command = "cl_buu_rage_ammobuttonback", ButtonSize = 22 } )
            
            panel:AddControl("Label", {Text = ""})
            
            panel:AddControl("CheckBox", {
                Label = "Show wingsticks on the HUD",
                Command = "cl_buu_rage_showwingsticks",
            })
            
            panel:AddControl("CheckBox", {
                Label = "Always show wingsticks on the HUD",
                Command = "cl_buu_rage_alwaysshowwingsticks",
            })
            
            panel:AddControl("Label", {Text = ""})
            
            panel:AddControl("CheckBox", {
                Label = "Show special ammo types",
                Command = "cl_buu_rage_showammo",
            })
            
            panel:AddControl("CheckBox", {
                Label = "Only display ammo if it's not 0",
                Command = "cl_buu_rage_nonemptyammo",
            })
            
            panel:AddControl("CheckBox", {
                Label = "Include clip in ammo count",
                Command = "cl_buu_rage_clipincount",
            })
            
            panel:AddControl("CheckBox", {
                Label = "Highlight selected ammo type",
                Command = "cl_buu_rage_showcurrammo",
            })
            
            panel:AddControl("Label", {Text = ""})
            
            panel:AddControl("Slider", {
                Label     = "Ammo Display x",
                Command     = "cl_buu_rage_ammox",
                Type         = "Float",
                Min         = "0",
                Max         = "1",
            })
            
            panel:AddControl("Slider", {
                Label     = "Ammo Display Y",
                Command     = "cl_buu_rage_ammoy",
                Type         = "Float",
                Min         = "0",
                Max         = "1",
            })
            
            panel:AddControl("Slider", {
                Label     = "Ammo Display Transparency",
                Command     = "cl_buu_rage_ammotrans",
                Type         = "Integer",
                Min         = "0",
                Max         = "255",
            })
            */
            
            panel:AddControl("Label", {Text = ""})
            panel:AddControl("Label", {Text = ""})
            panel:AddControl("Label", {Text = "By buu342"})
        end)
    
        spawnmenu.AddToolMenuOption("Options", "Far Cry 3 SWEPs Settings", "FC3SWEPsSettings_Server", "Server", "", "", function(panel)

            local FC3SWEPsSettings = {
                Options = {}, 
                CVars = {}, 
                Label = "#Presets", 
                MenuButton = "1", 
                Folder = "Far Cry 3 SWEPs Settings"
            }
            
            FC3SWEPsSettings.Options["#Default"] = {
                sv_buu_fc3_nimblefingers  = "0",
                sv_buu_fc3_nimblehands    = "0",
                sv_buu_fc3_instantholster = "0",
                sv_buu_fc3_grenadealways  = "1",
                sv_buu_fc3_modlimit       = "0",
                sv_buu_fc3_extramods      = "1",
                sv_buu_fc3_hl2ammo        = "0",
                sv_buu_fc3_firemodes      = "0",
                sv_buu_fc3_damageply      = "1",
                sv_buu_fc3_damagenpc      = "1",
                sv_buu_fc3_bullettracers  = "0",
                sv_buu_fc3_npctracers     = "1",
            }

            panel:AddControl("ComboBox", FC3SWEPsSettings)
            
            panel:AddControl("CheckBox", {
                Label = "Nimble Fingers Upgrade",
                Command = "sv_buu_fc3_nimblefingers",
            })
            
            panel:AddControl("CheckBox", {
                Label = "Nimble Hands Upgrade",
                Command = "sv_buu_fc3_nimblehands",
            })
            
            panel:AddControl("CheckBox", {
                Label = "Instant Holster",
                Command = "sv_buu_fc3_instantholster",
            })
            
            panel:AddControl("CheckBox", {
                Label = "Allow grenades with all weapons",
                Command = "sv_buu_fc3_grenadealways",
            })

            panel:AddControl("Label", {Text = ""})
            
            panel:AddControl("CheckBox", {
                Label = "Enforce weapon mod limit",
                Command = "sv_buu_fc3_modlimit",
            })
            
            panel:AddControl("CheckBox", {
                Label = "Enable extra weapon mods",
                Command = "sv_buu_fc3_extramods",
            })

            panel:AddControl("Label", {Text = ""})
            
            panel:AddControl("CheckBox", {
                Label = "Allow firemode switching (USE+FIRE)",
                Command = "sv_buu_fc3_firemodes",
            })

            panel:AddControl("Label", {Text = ""})
            
            panel:AddControl("CheckBox", {
                Label = "Use HL2 ammo for the weapons",
                Command = "sv_buu_fc3_hl2ammo",
            })

            panel:AddControl("Label", {Text = ""})

            panel:AddControl("Slider", {
                Label   = "NPC Damage scaling",
                Command = "sv_buu_fc3_damagenpc",
                Type    = "Float",
                Min     = "0",
                Max     = "2",
            })

            panel:AddControl("Slider", {
                Label   = "Player Damage scaling",
                Command = "sv_buu_fc3_damageply",
                Type    = "Float",
                Min     = "0",
                Max     = "2",
            })

            panel:AddControl("Label", {Text = ""})
            
            panel:AddControl("CheckBox", {
                Label = "Bullet Tracers",
                Command = "sv_buu_fc3_bullettracers",
            })
            
            panel:AddControl("CheckBox", {
                Label = "NPCs always use bullet tracers",
                Command = "sv_buu_fc3_npctracers",
            })

            /*
            panel:AddControl("Label", {Text = ""})

            panel:AddControl("CheckBox", {
                Label = "Drop unused upgrades on death",
                Command = "sv_buu_rage_dropupgradesondeath",
            })
            
            panel:AddControl("Label", {Text = "Dropped upgrade despawn time (0 for no despawn)"})

            panel:AddControl("Slider", {
                Label     = "Seconds",
                Command     = "sv_buu_rage_droppedupgradetime",
                Type         = "Integer",
                Min         = "0",
                Max         = "600",
            })
            */
            
            panel:AddControl("Label", {Text = ""})
            panel:AddControl("Label", {Text = ""})
            panel:AddControl("Label", {Text = "By buu342"})
        end)
    
    end
    hook.Add("PopulateToolMenu", "FC3SWEPsSettings", Buu_FC3_Settings)
    
end


/*===============================================================
                            Clientside
===============================================================*/

if (!ConVarExists("cl_buu_fc3_hud")) then
    CreateClientConVar("cl_buu_fc3_hud", '1', true)
end

if (!ConVarExists("cl_buu_fc3_modmenubind")) then
    CreateClientConVar("cl_buu_fc3_modmenubind", "", true)
end

if (!ConVarExists("cl_buu_fc3_3dscope")) then
    CreateClientConVar("cl_buu_fc3_3dscope", '1', true)
end

if (!ConVarExists("cl_buu_fc3_heatwave")) then
    CreateClientConVar("cl_buu_fc3_heatwave", '1', true)
end

if (!ConVarExists("cl_buu_fc3_scopehints")) then
    CreateClientConVar("cl_buu_fc3_scopehints", '1', true)
end

if (!ConVarExists("cl_buu_fc3_grenadebutton")) then
    CreateClientConVar("cl_buu_fc3_grenadebutton", tostring(KEY_G), FCVAR_ARCHIVE)
end

/*===============================================================
                            Serverside
===============================================================*/

if (!ConVarExists("sv_buu_fc3_nimblefingers")) then
    CreateConVar("sv_buu_fc3_nimblefingers", '0', FCVAR_ARCHIVE + FCVAR_NOTIFY + FCVAR_REPLICATED)
end

if (!ConVarExists("sv_buu_fc3_nimblehands")) then
    CreateConVar("sv_buu_fc3_nimblehands", '0', FCVAR_ARCHIVE + FCVAR_NOTIFY + FCVAR_REPLICATED)
end

if (!ConVarExists("sv_buu_fc3_instantholster")) then
    CreateConVar("sv_buu_fc3_instantholster", '0', FCVAR_ARCHIVE + FCVAR_NOTIFY + FCVAR_REPLICATED)
end

if (!ConVarExists("sv_buu_fc3_grenadealways")) then
    CreateConVar("sv_buu_fc3_grenadealways", '1', FCVAR_ARCHIVE + FCVAR_NOTIFY + FCVAR_REPLICATED)
end

if (!ConVarExists("sv_buu_fc3_modlimit")) then
    CreateConVar("sv_buu_fc3_modlimit", '0', FCVAR_ARCHIVE + FCVAR_NOTIFY + FCVAR_REPLICATED)
end

if (!ConVarExists("sv_buu_fc3_extramods")) then
    CreateConVar("sv_buu_fc3_extramods", '1', FCVAR_ARCHIVE + FCVAR_NOTIFY + FCVAR_REPLICATED)
end

if (!ConVarExists("sv_buu_fc3_firemodes")) then
    CreateConVar("sv_buu_fc3_firemodes", '0', FCVAR_ARCHIVE + FCVAR_NOTIFY + FCVAR_REPLICATED)
end

if (!ConVarExists("sv_buu_fc3_hl2ammo")) then
    CreateConVar("sv_buu_fc3_hl2ammo", '0', FCVAR_ARCHIVE + FCVAR_NOTIFY + FCVAR_REPLICATED)
end

if (!ConVarExists("sv_buu_fc3_damagenpc")) then
    CreateConVar("sv_buu_fc3_damagenpc", '1', FCVAR_ARCHIVE + FCVAR_NOTIFY + FCVAR_REPLICATED)
end

if (!ConVarExists("sv_buu_fc3_damageply")) then
    CreateConVar("sv_buu_fc3_damageply", '1', FCVAR_ARCHIVE + FCVAR_NOTIFY + FCVAR_REPLICATED)
end

if (!ConVarExists("sv_buu_fc3_bullettracers")) then
    CreateConVar("sv_buu_fc3_bullettracers", '0', FCVAR_ARCHIVE + FCVAR_NOTIFY + FCVAR_REPLICATED)
end

if (!ConVarExists("sv_buu_fc3_npctracers")) then
    CreateConVar("sv_buu_fc3_npctracers", '1', FCVAR_ARCHIVE + FCVAR_NOTIFY + FCVAR_REPLICATED)
end