local FC3WeaponModPanel = nil
local ModOrder = {["Supressors"] = 1, ["Magazines"] = 2, ["Barrels"] = 3, ["Sights"] = 4}
local SightsOrder = {["Night Sight"] = 1, ["Red Dot Sight"] = 2, ["Reflex Sight"] = 3, ["Optical Sight"] = 4, ["Marksman Sight"] = 5, ["Illuminated Scope"] = 6, ["High Power Scope"] = 7}

local function SortModTable(originaltbl, ordertbl)
    local sortedtable = {}

    for key, value in pairs(originaltbl) do
        table.insert(sortedtable, {
            key = key,
            value = value,
            order = ordertbl[key] or math.huge
        })
    end

    table.sort(sortedtable, function(a, b)
        if a.order ~= b.order then
            return a.order < b.order
        end

        return a.key < b.key
    end)

    for _, entry in ipairs(sortedtable) do
        entry.order = nil
    end

    return sortedtable
end

local function FC3WeaponModPanel_RefreshWeaponMods()
    if (FC3WeaponModPanel.Mods == nil) then return end
    FC3WeaponModPanel.Mods:Clear()

    FC3WeaponModPanel.Mods.EmptyText = FC3WeaponModPanel.Mods:Add("DLabel")
    FC3WeaponModPanel.Mods.EmptyText:SetFont("Trebuchet18")
    FC3WeaponModPanel.Mods.EmptyText:SetColor(Color(0, 0, 0, 255))
    FC3WeaponModPanel.Mods.EmptyText:SetText("This weapon has no mods")
    FC3WeaponModPanel.Mods.EmptyText:SizeToContents()
    FC3WeaponModPanel.Mods.EmptyText:Hide()

    if (IsValid(LocalPlayer()) && IsValid(LocalPlayer():GetActiveWeapon()) && LocalPlayer():GetActiveWeapon().IsBuu342FC3SWEP) then

        local wep = LocalPlayer():GetActiveWeapon()
        if (wep.Mods != nil && wep.CanChangeMods) then
            local buttons = {}

            -- Helper function for setting the button text
            local function SetButtonText(button, wep, equipped)
                local text = "  " .. button.ModName .. "\n\n"
                if (BuuFC3_PlayerOwnsMod(LocalPlayer(), wep, button.ModName)) then
                    if (equipped) then
                        text = text .. "  Equipped"
                    else
                        text = text .. "  Owned"
                    end
                end
                button:SetText(text)
            end

            -- Find out which mod icon is the widest so we can center them
            local widest = 0
            for _, cat in pairs(wep.Mods) do
                for _, mod in pairs(cat) do
                    local mat = Material(mod.icon)
                    widest = math.max(widest, mat:Width())
                end
            end

            -- Create the buttons in order
            local sortedcats = SortModTable(wep.Mods, ModOrder)
            for _, cats in pairs(sortedcats) do
                local category = cats.key
                local mods
                if (category == "Sights") then
                    mods = SortModTable(cats.value, SightsOrder)
                else
                    mods = SortModTable(cats.value, {})
                end
                FC3WeaponModPanel.Mods:InvalidateLayout(true)
                for _, mod in pairs(mods) do
                    local modname = mod.key
                    local moddata = mod.value
                    if (!moddata.extramod || (moddata.extramod && GetConVar("sv_buu_fc3_extramods"):GetBool())) then 
                        local curmods = util.JSONToTable(wep:GetBuu_FC3_Mods()) or {}
                        local ModButton = FC3WeaponModPanel.Mods:Add("DButton")
                        ModButton:Dock(TOP)
                        ModButton:DockMargin(0, 0, 0, 8)
                        ModButton:SetContentAlignment(4)
                        ModButton:SetSize(FC3WeaponModPanel.Mods:GetWide(), FC3WeaponModPanel:GetTall()/10)
                        ModButton:SetFont("HudSelectionText")
                        ModButton.ModName = modname
                        ModButton.Buttons = buttons
                        SetButtonText(ModButton, wep, table.HasValue(curmods, modname))
                        buttons[modname] = ModButton

                        local ModIcon = ModButton:Add("DImage")
                        ModIcon:SetImage(moddata.icon)
                        ModButton.PerformLayout = function(pnl, w, h)
                            local assumedsize = 64
                            local mult = h/assumedsize
                            local mat = ModIcon:GetMaterial()
                            local finalw = mat:Width()*mult
                            local finalh = mat:Height()*mult
                            ModIcon:SetSize(finalw, finalh)
                            ModIcon:SetPos(w - finalw - (widest*mult - finalw)/2, (h - finalh)/2)
                        end
                    end
                end
            end

            if (table.Count(buttons) == 0) then
                if (FC3WeaponModPanel.Mods.EmptyText) then
                    FC3WeaponModPanel.Mods.EmptyText:Show()
                end
            end

            -- Add the click functions to the buttons
            for _, v in pairs(buttons) do
                v.DoClick = function()
                    if (!wep.IsBuu342FC3SWEP) then return end
                    if (!BuuFC3_PlayerOwnsMod(LocalPlayer(), self, v.ModName)) then return end
                    local curmods = util.JSONToTable(wep:GetBuu_FC3_Mods()) or {}
                    local modtoequip = v.ModName
                    local modchange = false

                    -- Add this mod if it's not already equipped
                    if (!table.HasValue(curmods, modtoequip)) then
                        local modcattbl
                        local allmods = wep.Mods

                        -- Find the category of this mod
                        for cat, mods in pairs(allmods) do
                            for modname, _ in pairs(mods) do
                                if (modname == modtoequip) then
                                    modcattbl = mods
                                    break
                                end
                            end
                            if (modcattbl != nil) then break end
                        end

                        -- If the table already has a mod in this category, remove it so we can add this mod
                        if (modcattbl != nil) then
                            for modname, moddata in pairs(modcattbl) do
                                if (table.HasValue(curmods, modname)) then
                                    table.RemoveByValue(curmods, modname)
                                    SetButtonText(v.Buttons[modname], wep, false)
                                    break
                                end
                            end
                        end

                        -- Equip the mod
                        if (!GetConVar("sv_buu_fc3_modlimit"):GetBool() || table.Count(curmods) < wep.MaxMods) then
                            table.insert(curmods, modtoequip)
                            surface.PlaySound("FarCry3/weapons/attach_on.wav")
                            modchange = true
                            SetButtonText(v.Buttons[modtoequip], wep, true)
                        end
                    else -- Unequip the mod if pressing the button for an already equipped mod
                        table.RemoveByValue(curmods, modtoequip)
                        surface.PlaySound("FarCry3/weapons/attach_off.wav")
                        modchange = true
                        SetButtonText(v.Buttons[modtoequip], wep, false)
                    end

                    -- Send mod changes to the weapon
                    if (modchange) then
                        wep:SetMods(curmods)
                        net.Start("BuuFC3_SetMods")
                            net.WriteEntity(wep)
                            net.WriteString(util.TableToJSON(curmods))
                            net.WriteBool(false)
                        net.SendToServer()

                        if (IsValid(wep) && GetConVar("sv_buu_fc3_modlimit"):GetBool() && wep.CanChangeMods && wep.Mods != nil && table.Count(wep.Mods) > 0) then
                            FC3WeaponModPanel.Model.AttachmentCountText:SetText("Attachments: " .. table.Count(curmods) .. "/" .. wep.MaxMods)
                        else
                            FC3WeaponModPanel.Model.AttachmentCountText:SetText("")
                        end
                        FC3WeaponModPanel.Model.AttachmentCountText:SizeToContents()
                    end
                end
            end
        end

        if (wep.Mods == nil || table.Count(wep.Mods) == 0 || !wep.CanChangeMods) then
            if (FC3WeaponModPanel.Mods.EmptyText) then
                FC3WeaponModPanel.Mods.EmptyText:Show()
            end
        end
    end
end

local function FC3WeaponModPanel_RefreshPaintJobs()
    if (FC3WeaponModPanel.PaintJobs == nil) then return end
    FC3WeaponModPanel.PaintJobs:Clear()

    FC3WeaponModPanel.PaintJobs.EmptyText = FC3WeaponModPanel.PaintJobs:Add("DLabel")
    FC3WeaponModPanel.PaintJobs.EmptyText:SetFont("Trebuchet18")
    FC3WeaponModPanel.PaintJobs.EmptyText:SetColor(Color(0, 0, 0, 255))
    FC3WeaponModPanel.PaintJobs.EmptyText:SetText("This weapon has no paint jobs")
    FC3WeaponModPanel.PaintJobs.EmptyText:SizeToContents()
    FC3WeaponModPanel.PaintJobs.EmptyText:Hide()

    if (IsValid(LocalPlayer()) && IsValid(LocalPlayer():GetActiveWeapon()) && LocalPlayer():GetActiveWeapon().IsBuu342FC3SWEP) then
        local wep = LocalPlayer():GetActiveWeapon()
        if (wep.PaintJobs != nil && wep.CanChangePaintJobs) then
            local buttons = {}

            -- Helper function for setting the button text
            local function SetButtonText(button, wep, equipped)
                local text = "  " .. button.SkinName .. "\n\n"
                if (BuuFC3_PlayerOwnsPaintJob(LocalPlayer(), wep, button.SkinName)) then
                    if (equipped) then
                        text = text .. "  Equipped"
                    else
                        text = text .. "  Owned"
                    end
                end
                button:SetText(text)
            end

            -- Create the paintjob buttons
            for k, v in pairs(wep.PaintJobs) do
                local PaintJobButton = FC3WeaponModPanel.PaintJobs:Add("DButton")
                PaintJobButton:Dock(TOP)
                PaintJobButton:DockMargin(0, 0, 0, 8)
                PaintJobButton:SetContentAlignment(4)
                PaintJobButton:SetSize(FC3WeaponModPanel.PaintJobs:GetWide(), FC3WeaponModPanel:GetTall()/10)
                PaintJobButton:SetFont("HudSelectionText")
                PaintJobButton.SkinName = v
                PaintJobButton.Buttons = buttons
                SetButtonText(PaintJobButton, wep, wep:GetBuu_FC3_PaintJob() == k)
                buttons[k] = PaintJobButton
            end

            if (table.Count(buttons) == 0) then
                if (FC3WeaponModPanel.PaintJobs.EmptyText) then
                    FC3WeaponModPanel.PaintJobs.EmptyText:Show()
                end
            end

            -- Add the click functions to the buttons
            for k, v in pairs(buttons) do
                v.DoClick = function()
                    if (!BuuFC3_PlayerOwnsPaintJob(LocalPlayer(), wep, v.SkinName)) then return end

                    local lastPaint = wep:GetBuu_FC3_PaintJob()
                    if (lastPaint != 0) then -- Remove previous paint job
                        SetButtonText(v.Buttons[lastPaint], wep, false)
                    end

                    if (k == wep:GetBuu_FC3_PaintJob()) then -- Unequip if we selected our existing paintjob
                        SetButtonText(v.Buttons[lastPaint], wep, false)
                        wep:SetPaintJob(0)
                        net.Start("BuuFC3_SetNewPaintJob")
                            net.WriteEntity(wep)
                            net.WriteInt(0, 32)
                        net.SendToServer()
                        surface.PlaySound("FarCry3/weapons/paint.wav")
                    else
                        SetButtonText(v, wep, true)
                        wep:SetPaintJob(k)
                        net.Start("BuuFC3_SetNewPaintJob")
                            net.WriteEntity(wep)
                            net.WriteInt(k, 32)
                        net.SendToServer()
                        surface.PlaySound("FarCry3/weapons/paint.wav")
                    end
                end
            end
        end

        if (wep.PaintJobs == nil || table.Count(wep.PaintJobs) == 0 || !wep.CanChangePaintJobs) then
            if (FC3WeaponModPanel.PaintJobs.EmptyText) then
                FC3WeaponModPanel.PaintJobs.EmptyText:Show()
            end
        end
    end
end

local function FC3WeaponModPanel_RefreshModel()
    if (FC3WeaponModPanel.Model == nil) then return end
    local mdl = FC3WeaponModPanel.Model

    if (IsValid(LocalPlayer()) && IsValid(LocalPlayer():GetActiveWeapon()) && LocalPlayer():GetActiveWeapon().IsBuu342FC3SWEP) then
        local wep = LocalPlayer():GetActiveWeapon()
        FC3WeaponModPanel:SetTitle("Weapon Customization (" .. LocalPlayer():GetActiveWeapon().PrintName .. ")")

        mdl:SetAnimated(false)
        mdl.Angles = angle_zero
        mdl:SetModel(LocalPlayer():GetActiveWeapon().WorldModel)
        function mdl:LayoutEntity(ent)
            local pos = wep.ModMenu_Pos --+ Vector(0, math.sin(CurTime()/5)/4, 0) + Vector(0, 0.5, 0)
            local ang = wep.ModMenu_Ang --+ Angle(0, math.cos(CurTime()/10)*10, 0)
            local zoom = wep.ModMenu_Zoom
            local hasoffset = false
            if (self.curpos == nil) then
                self.curpos = pos
                self.targetpos = pos
            end

            -- Add mod bodygroups and skins
            local addedmods = util.JSONToTable(wep:GetBuu_FC3_Mods()) or {}
            ent:SetSkin(wep:GetBuu_FC3_PaintJob())
            ent:SetBodyGroups("000000000")
            self.targetpos = pos
            for _, cat in pairs(addedmods) do
                for _, mods in pairs(wep.Mods) do
                    local moddata = mods[cat]
                    if (moddata != nil && moddata.bodygroup) then
                        ent:SetBodygroup(moddata.bodygroup.group, moddata.bodygroup.sub)
                        if (moddata.menuoffset) then
                            self.targetpos = self.targetpos + moddata.menuoffset
                            hasoffset = true
                        end
                        break
                    end
                end
            end
            
            -- Dynamically lerp the model offset if applicable
            if (!hasoffset) then
                self.targetpos = pos
            end
            self.curpos = Lerp(0.5, self.curpos, self.targetpos)

            -- Position the model
            ent:SetAngles(ang)
            ent:SetPos(self.curpos)

            -- Get basic model info
            local mins, maxs = ent:GetRenderBounds()
            local center = (mins + maxs)*0.5
            local halfSize = (maxs - mins)*0.5
            local radius = halfSize:Length()
            local fov = math.rad(self:GetFOV())
            local w, h = self:GetSize()

            -- Account for the narrower dimension of the panel.
            local aspect = w/h
            local horizontalFov = 2*math.atan(math.tan(fov*0.5)*aspect)
            local limitingFov = math.min(fov, horizontalFov)

            -- Fit the entire bounding sphere within the camera frustum.
            local offset = self.curpos:Length()
            local distance = (radius + offset)/math.sin(limitingFov*0.5)*zoom

            self:SetLookAt(vector_origin)
            self:SetCamPos(Vector(distance, 0, 0))
        end
    end
end

function BuuFC3_CreateCustomizationMenu()
    if (!IsValid(LocalPlayer()) || !IsValid(LocalPlayer():GetActiveWeapon()) || !LocalPlayer():GetActiveWeapon().IsBuu342FC3SWEP || IsValid(FC3WeaponModPanel)) then return end
    FC3WeaponModPanel = vgui.Create("DFrame")
    FC3WeaponModPanel:SetVisible(true)
    FC3WeaponModPanel:SetDeleteOnClose(true)
    FC3WeaponModPanel:MakePopup()
    FC3WeaponModPanel.Model = nil
    FC3WeaponModPanel.Mods = nil
    FC3WeaponModPanel.PaintJobs = nil
    FC3WeaponModPanel.Weapon = LocalPlayer():GetActiveWeapon()

    FC3WeaponModPanel:SetSize(math.max(ScrW() * 0.7, FC3WeaponModPanel:GetWide()), math.max(ScrH() * 0.6, FC3WeaponModPanel:GetTall()))
    FC3WeaponModPanel:SetSizable(true)
    FC3WeaponModPanel:SetDraggable(true)
    FC3WeaponModPanel:SetMinWidth(400)
    FC3WeaponModPanel:SetMinHeight(250)
    FC3WeaponModPanel:Center()
    function FC3WeaponModPanel:Think()
        -- Close the panel if the player isn't equipping a FC3 weapon anymore
        if (!IsValid(LocalPlayer()) || !IsValid(LocalPlayer():GetActiveWeapon()) || !LocalPlayer():GetActiveWeapon().IsBuu342FC3SWEP) then
            self:Close()
        end

        -- Refresh the panel on weapon change
        if (FC3WeaponModPanel && IsValid(FC3WeaponModPanel) && FC3WeaponModPanel.Weapon != LocalPlayer():GetActiveWeapon()) then
            FC3WeaponModPanel.Weapon = LocalPlayer():GetActiveWeapon()
            FC3WeaponModPanel_RefreshModel()
            FC3WeaponModPanel_RefreshWeaponMods()
            FC3WeaponModPanel_RefreshPaintJobs()
        end
    end

    local divider = FC3WeaponModPanel:Add("DHorizontalDivider")
    divider:Dock(FILL)
    divider:SetLeftWidth(FC3WeaponModPanel:GetWide()/2)
    divider:SetLeftMin(150)
    divider:SetRightMin(250)

    --
    -- Model preview
    --
    FC3WeaponModPanel.Model = divider:Add("DModelPanel")
    divider:SetLeft(FC3WeaponModPanel.Model)
    FC3WeaponModPanel_RefreshModel()
    FC3WeaponModPanel.Model.AttachmentCountText = FC3WeaponModPanel.Model:Add("DLabel")
    FC3WeaponModPanel.Model.AttachmentCountText:SetFont("Trebuchet18")
    FC3WeaponModPanel.Model.AttachmentCountText:SetText("")
    FC3WeaponModPanel.Model.AttachmentCountText:SizeToContents()
    FC3WeaponModPanel.Model.AttachmentCountText:SetContentAlignment(2)
    FC3WeaponModPanel.Model.PerformLayout = function(self, width, height)
        if (IsValid(self.AttachmentCountText)) then
            local wep = FC3WeaponModPanel.Weapon
            if (IsValid(wep) && GetConVar("sv_buu_fc3_modlimit"):GetBool() && wep.CanChangeMods && wep.Mods != nil && table.Count(wep.Mods) > 0) then
                FC3WeaponModPanel.Model.AttachmentCountText:SetText("Attachments: " .. table.Count(util.JSONToTable(wep:GetBuu_FC3_Mods())) .. "/" .. wep.MaxMods)
            else
                FC3WeaponModPanel.Model.AttachmentCountText:SetText("")
            end
            FC3WeaponModPanel.Model.AttachmentCountText:SizeToContents()
            self.AttachmentCountText:SetSize(width, 30) 
            self.AttachmentCountText:SetPos(0, height - self.AttachmentCountText:GetTall())
        end
    end

    local sheet = divider:Add("DPropertySheet")
    sheet:SetWide(FC3WeaponModPanel:GetWide()/2)
    divider:SetRight(sheet)

    --
    -- Mod List
    --
    FC3WeaponModPanel.Mods = FC3WeaponModPanel:Add("DScrollPanel")
    FC3WeaponModPanel.Mods:DockPadding(8, 8, 8, 8)
    FC3WeaponModPanel.Mods.PerformLayout = function(self, width, height)
        if (IsValid(self.EmptyText)) then
            self.EmptyText:Center()
        end
    end
    FC3WeaponModPanel_RefreshWeaponMods()
    sheet:AddSheet("Mods", FC3WeaponModPanel.Mods, "icon16/cog.png")

    --
    -- Paint Job List
    --
    FC3WeaponModPanel.PaintJobs = FC3WeaponModPanel:Add("DScrollPanel")
    FC3WeaponModPanel.PaintJobs:DockPadding(8, 8, 8, 8)
    FC3WeaponModPanel.PaintJobs.PerformLayout = function(self, width, height)
        if (IsValid(self.EmptyText)) then
            self.EmptyText:Center()
        end
    end
    FC3WeaponModPanel_RefreshPaintJobs()
    sheet:AddSheet("Paint Jobs", FC3WeaponModPanel.PaintJobs, "icon16/color_wheel.png")
end

function BuuFC3_RefreshCustomizationMenu()
    if (IsValid(FC3WeaponModPanel)) then
        FC3WeaponModPanel.Weapon = LocalPlayer():GetActiveWeapon()
        FC3WeaponModPanel_RefreshModel()
        FC3WeaponModPanel_RefreshWeaponMods()
        FC3WeaponModPanel_RefreshPaintJobs()
    end
end

list.Set("DesktopWindows", "FC3WeaponCustomization_Widget", {
    title = "Weapon Customization (Far Cry 3)",
    icon = "icon16/farcry3.png",
    onewindow = true,
    init = function(icon, window)
        BuuFC3_CreateCustomizationMenu()
        window:Close()
    end
})

hook.Add("ContextMenuOpened", "FC3WeaponCustomization_ShouldShow", function()
    if not IsValid(g_ContextMenu) then return end

    local widgets = g_ContextMenu.DesktopWidgets
    if not IsValid(widgets) then return end

    timer.Simple(0, function()
        if not IsValid(widgets) then return end

        local fc3Button
        local playermodelButton

        for _, button in ipairs(widgets:GetChildren()) do
            if not IsValid(button) then continue end

            for _, child in ipairs(button:GetChildren()) do
                if not IsValid(child) or not child.GetText then continue end

                local title = child:GetText()

                if title == "Weapon Customization (Far Cry 3)" then
                    fc3Button = button
                elseif title == "Player Model" then
                    playermodelButton = button
                end
            end
        end

        if not IsValid(fc3Button) then return end

        local ply = LocalPlayer()
        local weapon = IsValid(ply) and ply:GetActiveWeapon()

        local equipped = IsValid(weapon)
            and weapon.IsBuu342FC3SWEP == true

        fc3Button:SetVisible(equipped)

        if not equipped or not IsValid(playermodelButton) then return end

        -- Move the FC3 button to the end of the layout's child list and recalculate the layout
        -- This should ensure it always appears as the last widget
        fc3Button:SetZPos(32767)
        widgets:Layout()
    end)
end)

local menukeypressed = false
hook.Add("Think", "BuuFC3_KeybindHandler", function()
    local key = GetConVar("cl_buu_fc3_modmenubind"):GetInt()
    if input.IsKeyDown(key) then
        if not menukeypressed then
            BuuFC3_CreateCustomizationMenu()
        end
        menukeypressed = true
    else
        menukeypressed = false
    end
end)

cvars.AddChangeCallback("sv_buu_fc3_extramods", function()
    BuuFC3_RefreshCustomizationMenu()
end)

net.Receive("BuuFC3_OpenCustomizationMenu", function(len, ply)
    BuuFC3_CreateCustomizationMenu()
end)

net.Receive("BuuFC3_RefreshCustomizationMenu", function(len, ply)
    BuuFC3_RefreshCustomizationMenu()
end)