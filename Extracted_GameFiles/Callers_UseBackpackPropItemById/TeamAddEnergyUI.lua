-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\UI\Control\TeamAddEnergyUI.lua
local TeamAddEnergyBaseUI = require("UI.Control.BaseControl.TeamAddEnergyBaseUI")
local HubenCheckHelper = require("Huben.HubenCheckHelper")
local TeamAddEnergyUI = BaseClass("TeamAddEnergyUI", TeamAddEnergyBaseUI)
TeamAddEnergyUI.OnInit = function(self)
    self.useCallback = { [CommonConst.ItemEffectType.AddArmyEnergy] = "UseAddArmyEnergyCB", [CommonConst.ItemEffectType.AddArmyRedif] = "UseAddArmyRedifCB", [CommonConst.ItemEffectType.DelInjuredState] = "UseDelInjuredStateCB", [CommonConst.ItemEffectType.DelInjuredAndAddRedif] = "UseCheck_DelInjuredAndAddRedif", [CommonConst.ItemEffectType.AddArmyMorale] = "UseAddArmyMoraleCB" }
    self._armyDirty = false
    GameEvent:Register(GameEvent.ON_TEAM_HERO_CHANGED, self, self.Refresh)
    GameEvent:Register(GameEvent.ON_ITEM_CHANGED, self, self.OnUsedSuccess)
    GameEvent:Register(GameEvent.TEAM_OR_HERO_INFO, self, self.OnDataRefresh)
    GameEvent:Register(GameEvent.ON_UPDATE_ARMY, self, self.SetArmyDirty)
end
TeamAddEnergyUI.OnShow = function(self)
    self:Refresh()
end
TeamAddEnergyUI.OnHide = function(self) end
TeamAddEnergyUI.OnUnInit = function(self) end
TeamAddEnergyUI.SetArmyDirty = function(self)
    self._armyDirty = true
end
TeamAddEnergyUI.Update = function(self)
    if self._armyDirty then
        self:Refresh()
        self._armyDirty = false
    end
end
TeamAddEnergyUI.SetData = function(self, effectType, data)
    self.effectType = effectType
    self.data = data
    self.curSelectArmyTeamType = CommonConst.ArmyTeamType.MainCity
end
TeamAddEnergyUI.OnTeamHeroUpdate = function(self)
    self:Refresh()
end
TeamAddEnergyUI.IsHubenArmy = function(self)
    return self.curSelectArmyTeamType == CommonConst.ArmyTeamType.Huben
end
TeamAddEnergyUI.NeedSwitcher = function(self)
    return HubenCheckHelper:CanEffectOnHuben(self.effectType)
end
TeamAddEnergyUI.Refresh = function(self)
    local teamList = {}
    self.lastAllEnergy = {}
    self.lastRedif = {}
    for i_5 = 1, CommonConst.ARMY_TEAM_MAX_NUM do
        local renderData = {}
        local team = self:GetArmyTeam(i_5)
        if not self:IsHubenArmy() or team then
            local energy = {}
            local redif = {}
            for i_13 = 1, 3 do
                local hero = team:GetHeroByIndex(i_13)
                if hero then
                    table.insert(energy, (hero:GetEnergy() + hero:GetExEnergy()))
                    table.insert(redif, hero:GetTroopNum())
                else
                    table.insert(energy, -1)
                    table.insert(redif, -1)
                end
            end
            table.insert(self.lastAllEnergy, energy)
            table.insert(self.lastRedif, redif)
            renderData.team = team
            renderData.showState = ClientProxy:IsShowTeamStateInUI(self.effectType)
            renderData.showMorale = self.effectType == CommonConst.ItemEffectType.AddArmyMorale
            renderData.useCallback = Util.BindSelf(self, self.UseCallback)
            renderData.panel = self
            table.insert(teamList, renderData)
        end
    end
    self.ui.teamListCList:SetData({})
    self.ui.teamListCList:SetData(teamList)
    self:RefreshArmyTeamTypeSwitcher()
end
TeamAddEnergyUI.GetCurNumber = function(self, i)
    return ((CommonConst.ArmyTeamType2StartNumber[self.curSelectArmyTeamType] + i) - 1)
end
TeamAddEnergyUI.GetArmyTeam = function(self, i)
    local number = self:GetCurNumber(i)
    return ClientProxy:GetArmyTeamByNumber(number)
end
TeamAddEnergyUI.RefreshArmyTeamTypeSwitcher = function(self)
    local isHubenOpen = ClientProxy:IsHubenOpen()
    local needSwitcher = self:NeedSwitcher()
    self.ui.panelChangeCityImg.gameObject:SetActive((isHubenOpen and needSwitcher))
    UIUtil:SetYellowTeamSwitcherState(self.ui.btnMainCityTog, self.ui.imgMainCityIconImg, self.curSelectArmyTeamType == CommonConst.ArmyTeamType.MainCity)
    UIUtil:SetYellowTeamSwitcherState(self.ui.btnOtherCityTog, self.ui.imgOtherCityIconImg, self.curSelectArmyTeamType == CommonConst.ArmyTeamType.Huben)
end
TeamAddEnergyUI.OnImgBgBtnClick = function(self)
    self:Hide()
end
TeamAddEnergyUI.OnBtnCloseBtnClick = function(self)
    self:Hide()
end
TeamAddEnergyUI.PlayEffect = function(self, teamIndex, teamNumber)
    local teamRender = self.ui.teamListCList:GetRenderByIdx(teamIndex)
    if self.effectType == CommonConst.ItemEffectType.AddArmyEnergy then
        if teamRender then
            self:AddTimer(0, function()
                local lastEnergy = self.lastAllEnergy[teamIndex]
                local team = ClientProxy:GetArmyTeamByNumber(teamNumber)
                local ret = {}
                for v_6, v_7 in pairs((lastEnergy or {})) do
                    local hero = team:GetHeroByIndex(v_6)
                    if v_7 == -1 then
                        table.insert(ret, -1)
                    else
                        table.insert(ret, ((hero:GetEnergy() + hero:GetExEnergy()) - v_7))
                    end
                end
                teamRender:PlayAddEnergyEffect(ret)
                self:AddTimer(1000, function()
                    self:Refresh()
                end)
            end)
        end
    else
        if self.effectType == CommonConst.ItemEffectType.DelInjuredState then
        else
            if self.effectType == CommonConst.ItemEffectType.AddArmyRedif then
            else
                if self.effectType ~= CommonConst.ItemEffectType.DelInjuredAndAddRedif then return end
            end
        end
    end
end
TeamAddEnergyUI.OnDataRefresh = function(self)
    if self.effectType == CommonConst.ItemEffectType.DelInjuredState then
        self:Refresh()
    else
        if self.effectType == CommonConst.ItemEffectType.AddArmyRedif then
            self:Refresh()
        else
            if self.effectType == CommonConst.ItemEffectType.AddArmyMorale then
                self:Refresh()
            else
                if self.effectType == CommonConst.ItemEffectType.DelInjuredAndAddRedif then
                    self:Refresh()
                end
            end
        end
    end
end
TeamAddEnergyUI.OnUsedSuccess = function(self, chooseIndex_num)
    if not chooseIndex_num then
        return
    end
    local id = chooseIndex_num[1].key
    if id == 0 then
        return
    end
    local armyTeam = ClientProxy:GetArmyTeamById(id)
    if armyTeam then
        local index = ((armyTeam.number - CommonConst.ArmyTeamType2StartNumber[self.curSelectArmyTeamType]) + 1)
        self:PlayEffect(index, armyTeam.number)
    end
end
TeamAddEnergyUI.UseCallback = function(self, teamIndex)
    if self.useCallback[self.effectType] then
        local teamNumber = self:GetCurNumber(teamIndex)
        self[self.useCallback[self.effectType]](self, teamNumber)
    end
end
TeamAddEnergyUI.UseAddArmyEnergyCB = function(self, teamIndex)
    local getItemLimitLevel = function()
        local itemConfig = item_item[self.data.id]
        if itemConfig.effect_args[2] then
            local level_limit = itemConfig.effect_args[2]
            if CommonConst.HeroMaxLevel <= level_limit then
                return nil
            end
            return level_limit
        end
    end
    local findHeroMaxLv = function()
        local maxLevel = nil
        local team = ClientProxy:GetArmyTeamByNumber(teamIndex)
        for v_5, v_6 in pairs(team:GetHeroList()) do
            if not maxLevel or maxLevel < v_6:GetLevel() then
                maxLevel = v_6:GetLevel()
            end
        end
        return maxLevel
    end
    local checkEnergyWillOver = function(itemId)
        local itemConfig = item_item[itemId]
        local addEnergy = itemConfig.effect_args[1]
        local team = ClientProxy:GetArmyTeamByNumber(teamIndex)
        for v_7, v_8 in pairs(team:GetHeroList()) do
            if v_8:GetMaxEnergy() < (v_8:GetEnergy() + addEnergy) then
                return true
            end
        end
        return false
    end
    local realDoConfirm = function(messageKey)
        local _tbl_1 = {}
        _tbl_1.recoverEnergy = (item_item[self.data.id].effect_args and item_item[self.data.id].effect_args[1] or 0)
        _tbl_1.id = self.data.id
        MessageMgr:ShowMessageBox(nil, MessageMgr:FormatMessageByName((messageKey or "MessageBoxUI_energy_use_tips_content"), _tbl_1), function()
            local armyTeam = ClientProxy:GetArmyTeamByNumber(teamIndex)
            ClientProxy:UseBackpackPropItemById(self.data.id, nil, { [1] = { val = 1, key = armyTeam.ID } })
        end, function() end, MessageMgr:FormatMessageByName("common_confirm"), MessageMgr:FormatMessageByName("common_cancel"))
    end
    local limitLevel = getItemLimitLevel()
    if limitLevel then
        local maxLevel = findHeroMaxLv()
        local energyWillOver = checkEnergyWillOver(self.data.id)
        if limitLevel < maxLevel then
            MessageMgr:ShowErrorCode(ErrCode.ENERGY_ITEM_CAN_NOT_USE)
            return
        elseif maxLevel == limitLevel then
            if energyWillOver then
                realDoConfirm("TeamAddEnergyUI_energy_will_over_confirm_tips")
                return
            end
        elseif energyWillOver then
            MessageMgr:ShowMessageByName("TeamAddEnergyUI_energy_will_over_cant_use")
            return
        end
    end
    local energyWillOver = checkEnergyWillOver(self.data.id)
    if energyWillOver then
        realDoConfirm("TeamAddEnergyUI_energy_will_over_confirm_tips")
    else
        realDoConfirm()
    end
end
TeamAddEnergyUI.UseAddArmyRedifCB = function(self, teamIndex)
    local team = ClientProxy:GetArmyTeamByNumber(teamIndex)
    local itemConfig = item_item[self.data.id]
    local addTroopNum = itemConfig.effect_args[1]
    local needTip = false
    local level_limit = itemConfig.effect_args[2]
    for v_10, v_11 in pairs(team:GetHeroList()) do
        if level_limit and level_limit < v_11:GetLevel() then
            MessageMgr:ShowErrorCode(ErrCode.ENERGY_ITEM_CAN_NOT_USE)
            return
        end
        if ClientProxy:GetHeroMaxTroopNum(v_11:GetID()) < (v_11:GetTroopNum() + addTroopNum) then
            needTip = true
        end
    end
    if team:GetArmyStatus() == CommonConst.SCENEARMYSTATUS.CONSCRIPT or team:GetArmyStatus() == CommonConst.SCENEARMYSTATUS.BATTLEING then
        MessageMgr:ShowErrorCode(ErrCode.REDIF_ITEM_CAN_NOT_USE)
    elseif needTip then
        local content = MessageMgr:FormatMessageByName("use_addredif_item_tip")
        MessageMgr:ShowMessageBox(nil, content, function()
            local team = ClientProxy:GetArmyTeamByNumber(teamIndex)
            ClientProxy:UseBackpackPropItemById(self.data.id, nil, { [1] = { val = 1, key = team.ID } })
        end, function() end)
        return
    else
        ClientProxy:UseBackpackPropItemById(self.data.id, nil, { [1] = { val = 1, key = team.ID } })
        return
    end
end
TeamAddEnergyUI.UseDelInjuredStateCB = function(self, teamIndex)
    local team = ClientProxy:GetArmyTeamByNumber(teamIndex)
    local itemConfig = item_item[self.data.id]
    local level_limit = itemConfig.effect_args[1]
    for v_8, v_9 in pairs(team:GetHeroList()) do
        if level_limit and level_limit < v_9:GetLevel() then
            MessageMgr:ShowErrorCode(ErrCode.ENERGY_ITEM_CAN_NOT_USE)
            return
        end
    end
    ClientProxy:UseBackpackPropItemById(self.data.id, nil, { [1] = { val = 1, key = team.ID } })
end
TeamAddEnergyUI.UseCheck_DelInjuredAndAddRedif = function(self, teamIndex)
    local team = ClientProxy:GetArmyTeamByNumber(teamIndex)
    if not team or #team:GetHeroList() <= 0 then
        MessageMgr:ShowErrorCode(ErrCode.OPERATE_TEAM_NOT_EXIST)
        return
    end
    if not team:IsExistTargetStateHero(CommonConst.HeroState.SeriouslyInjured) then
        MessageMgr:ShowErrorCode(ErrCode.DEL_INJURED_ITEM_CAN_NOT_USE)
        return
    end
    if team:GetArmyStatus() == CommonConst.SCENEARMYSTATUS.CONSCRIPT or team:GetArmyStatus() == CommonConst.SCENEARMYSTATUS.BATTLEING then
        MessageMgr:ShowErrorCode(ErrCode.REDIF_ITEM_CAN_NOT_USE)
        return
    end
    ClientProxy:UseBackpackPropItemById(self.data.id, nil, { [1] = { val = 1, key = team.ID } })
end
TeamAddEnergyUI.UseAddArmyMoraleCB = function(self, teamIndex)
    local team = ClientProxy:GetArmyTeamByNumber(teamIndex)
    local itemConfig = item_item[self.data.id]
    local add_morale = itemConfig.effect_args[1]
    local mapArmy = MapMgr:GetArmy(team:GetArmyId())
    if mapArmy then
        local carrier = mapArmy:GetCarrier()
        if carrier:GetCarrierMaxMorale(team:GetArmyId()) < (carrier:GetCarrierMorale(team:GetArmyId()) + add_morale) then
            local content = MessageMgr:FormatMessageByName("use_addmorale_item_tip")
            MessageMgr:ShowMessageBox(nil, content, function()
                local team = ClientProxy:GetArmyTeamByNumber(teamIndex)
                ClientProxy:UseBackpackPropItemById(self.data.id, nil, { [1] = { val = 1, key = team.ID } })
            end, function() end)
        else
            ClientProxy:UseBackpackPropItemById(self.data.id, nil, { [1] = { val = 1, key = team.ID } })
        end
    end
end
TeamAddEnergyUI.OnBtnMainCityTogChange = function(self, isOn)
    if isOn then
        self:Switch2ArmyTeamType()
    end
end
TeamAddEnergyUI.OnBtnOtherCityTogChange = function(self, isOn)
    if isOn then
        self:Switch2ArmyTeamType()
    end
end
TeamAddEnergyUI.Switch2ArmyTeamType = function(self)
    if self.curSelectArmyTeamType ~= CommonConst.ArmyTeamType.MainCity or not CommonConst.ArmyTeamType.Huben then
    end
    self.curSelectArmyTeamType = self.curSelectArmyTeamType
    self:OnShow()
end
return TeamAddEnergyUI
