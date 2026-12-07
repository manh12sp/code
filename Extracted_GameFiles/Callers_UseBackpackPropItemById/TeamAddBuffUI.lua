-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\UI\Control\TeamAddBuffUI.lua
local TeamAddEnergyBaseUI = require("UI.Control.BaseControl.TeamAddEnergyBaseUI")
local TeamAddBuffUI = BaseClass("TeamAddBuffUI", TeamAddEnergyBaseUI)
TeamAddBuffUI.OnInit = function(self)
    GameEvent:Register(GameEvent.ON_TEAM_HERO_CHANGED, self, self.Refresh)
    GameEvent:Register(GameEvent.ON_ITEM_CHANGED, self, self.OnAddBuffSuccess)
end
TeamAddBuffUI.OnShow = function(self)
    self:Refresh()
end
TeamAddBuffUI.OnHide = function(self) end
TeamAddBuffUI.OnUnInit = function(self) end
TeamAddBuffUI.SetData = function(self, data)
    self.data = data
end
TeamAddBuffUI.OnTeamHeroUpdate = function(self)
    self:Refresh()
end
TeamAddBuffUI.Refresh = function(self)
    local teamList = {}
    self.lastAllEnergy = {}
    for i_5 = 1, CommonConst.ARMY_TEAM_MAX_NUM do
        local renderData = {}
        local team = ClientProxy:GetArmyTeamByNumber(i_5)
        local energy = {}
        for i_12 = 1, 3 do
            local hero = team:GetHeroByIndex(i_12)
            if hero then
                table.insert(energy, (hero:GetEnergy() + hero:GetExEnergy()))
            else
                table.insert(energy, -1)
            end
        end
        table.insert(self.lastAllEnergy, energy)
        renderData.team = team
        renderData.useCallback = Util.BindSelf(self, self.UseCallback)
        table.insert(teamList, renderData)
    end
    self.ui.teamListCList:SetData({})
    self.ui.teamListCList:SetData(teamList)
end
TeamAddBuffUI.OnImgBgBtnClick = function(self)
    self:Hide()
end
TeamAddBuffUI.OnCloseBtnBtnClick = function(self)
    self:Hide()
end
TeamAddBuffUI.PlayEffect = function(self, teamIndex)
    local addEnergyTeamRender = self.ui.teamListCList:GetRenderByIdx(teamIndex)
    self:AddTimer(0, function()
        addEnergyTeamRender:PlayAddBuffEffect()
        self:AddTimer(5000, function()
            self:Refresh()
        end)
    end)
end
TeamAddBuffUI.OnAddBuffSuccess = function(self, chooseIndex_num)
    if not chooseIndex_num then
        return
    end
    local id = chooseIndex_num[1].key
    if id == 0 then
        return
    end
    local armyTeam = ClientProxy:GetArmyTeamById(id)
    if armyTeam then
        self:PlayEffect(armyTeam.number)
    end
end
TeamAddBuffUI.UseCallback = function(self, teamIndex)
    local team = ClientProxy:GetArmyTeamByNumber(teamIndex)
    local itemConfig = item_item[self.data.id]
    local _tbl_1 = {}
    _tbl_1.buffId = (itemConfig.effect_args and itemConfig.effect_args[1] or 0)
    MessageMgr:ShowMessageBox(nil, MessageMgr:FormatMessageByName("MessageBoxUI_use_item_add_buff_for_team", _tbl_1), function()
        local armyTeam = ClientProxy:GetArmyTeamByNumber(teamIndex)
        ClientProxy:UseBackpackPropItemById(self.data.id, nil, { [1] = { val = 1, key = armyTeam.ID } })
    end, function() end, MessageMgr:FormatMessageByName("common_confirm"), MessageMgr:FormatMessageByName("common_cancel"))
end
return TeamAddBuffUI
