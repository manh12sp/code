-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\UI\Control\AgainCityUI.lua
local AgainCityBaseUI = require("UI.Control.BaseControl.AgainCityBaseUI")
local AgainCityUI = BaseClass("AgainCityUI", AgainCityBaseUI)
local ScenarioSeasonManageHelper = require("CommonHelper.ScenarioSeasonManageHelper")
local GlobalTaskConfigHelper = require("CommonHelper.GlobalTaskConfigHelper")
local PhaseOneCrossStateRebornHelper = require("CommonHelper.PhaseOneCrossStateRebornHelper")
AgainCityUI.OnInit = function(self)
    self:ShowLines(self.ui.LeftLinesCList, "own_region_rebuild_info")
    self:ShowLines(self.ui.RightLinesCList, "select_region_rebuild_info")
    self:InitCountDownData()
    self:AddListener(self.ui.txtRemainTimeCDText.onCountdownEnd, self.OnRebornCdEnd)
    self:AddListener(self.ui.txtRemainTime2CDText.onCountdownEnd, self.OnRebornCdEnd)
    self:AddListener(self.ui.txtTimeLimitCDText.onCountdownEnd, self.OnCrossStateRebornCountdownEnd)
    self:AddListener(self.ui.txtRemainTime3CDText.onCountdownEnd, self.OnCrossStateRebornCountdownEnd)
    GameEvent:Register(GameEvent.ON_CROSS_STATE_REBORN_QUOTA_UPDATE, self, self.OnCrossStateRebornQuotaUpdate)
end
AgainCityUI.OnShow = function(self)
    self.ui.btnInviteBtn.gameObject:SetActive(ClientProxy:IsUnionRecruitUnlock())
    if self:IsPhaseOneCrossStateReborn() then
        ClientProxy:DRPC_UnionFactionSystem_GetCrossStateRebornQuotaInfo()
    end
    self:InitCountDownData()
    self:UpdateSelectStateTitle()
end
AgainCityUI.OnHide = function(self) end
AgainCityUI.OnUnInit = function(self)
    GameEvent:Deregister(GameEvent.ON_CROSS_STATE_REBORN_QUOTA_UPDATE, self, self.OnCrossStateRebornQuotaUpdate)
end
AgainCityUI.InitCountDownData = function(self)
    local nowTime = Util.GetCurTimestamp()
    local rebornEndTime = ClientProxy:GetLocalRebornCDEndTime()
    local inCD = nowTime < rebornEndTime
    self.ui.imgTimeBg1RTrans.gameObject:SetActive(inCD)
    if inCD then
        self.ui.txtRemainTimeCDText:SetCountFormat(MessageMgr:FormatMessageByName("common_in_cd_time"))
        self.ui.txtRemainTimeCDText:SetEndTime(rebornEndTime)
    end
    local noLocalRebornEndTime = ClientProxy:GetNoLocalRebornCDEndTime()
    inCD = nowTime < noLocalRebornEndTime
    self.ui.imgTimeBg2RTrans.gameObject:SetActive(nowTime < noLocalRebornEndTime)
    if inCD then
        self.ui.txtRemainTime2CDText:SetCountFormat(MessageMgr:FormatMessageByName("common_in_cd_time"))
        self.ui.txtRemainTime2CDText:SetEndTime(noLocalRebornEndTime)
    end
    self:RefreshPhaseOneCrossStateRebornView()
    self:RefreshBtn()
end
AgainCityUI.ShouldApplyNonNewPlayerCrossStateRebornTimesLimit = function(self)
    return (not ClientProxy:IsNewPlayer() and ScenarioSeasonManageHelper:CheckFuncOpenInScenario("not_new_player_cross_state_reborn_limit"))
end
AgainCityUI.GetCrossStateRebornPhase = function(self)
    return PhaseOneCrossStateRebornHelper:GetPhase(ClientProxy:IsUnionFactionReady())
end
AgainCityUI.IsCrossStateRebornStarted = function(self)
    local enableTaskId = GlobalTaskConfigHelper:GetTaskIdByFunction("RPCStartCrossStateReborn", 0)
    return enableTaskId <= ClientProxy:GetCurGlobalTaskId()
end
AgainCityUI.IsOpenUnionFactionSystem = function(self)
    return (ScenarioSeasonManageHelper:CheckFuncOpenInScenario("union_faction_system") and (self:IsCrossStateRebornStarted() and self:GetCrossStateRebornPhase() < PhaseOneCrossStateRebornHelper.Phase.PhaseTwo))
end
AgainCityUI.IsPhaseOneCrossStateReborn = function(self)
    return (self:IsOpenUnionFactionSystem() and self:GetCrossStateRebornPhase() == PhaseOneCrossStateRebornHelper.Phase.PhaseOne)
end
AgainCityUI.UpdateSelectStateTitle = function(self)
    if self:IsOpenUnionFactionSystem() then
        local rebornPhase = self:GetCrossStateRebornPhase()
        local titleContent = MessageMgr:FormatMessageByName("again_city_state_reborn_title1")
        local isShowOtherTog = true
        local openTime = 0
        if rebornPhase == PhaseOneCrossStateRebornHelper.Phase.WaitPhaseTwo then
            titleContent = MessageMgr:FormatMessageByName("again_city_state_reborn_title8")
            isShowOtherTog = false
            openTime = PhaseOneCrossStateRebornHelper:GetWaitPhaseTwoEndTime()
        else
            if rebornPhase == PhaseOneCrossStateRebornHelper.Phase.PhaseOne then
                local outLeftNum = self:GetPhaseOneRebornOutQuotaLeft()
                if outLeftNum == nil then
                    titleContent = MessageMgr:FormatMessageByName("again_city_state_reborn_title8")
                    isShowOtherTog = false
                else
                    if outLeftNum <= 0 then
                        titleContent = MessageMgr:FormatMessageByName("again_city_state_reborn_title8")
                        isShowOtherTog = false
                        openTime = PhaseOneCrossStateRebornHelper:GetWaitPhaseTwoEndTime()
                    end
                end
            end
        end
        self.ui.selectStateTitleTxt.text = titleContent
        self:SetCrossStateRebornToggleVisible(isShowOtherTog)
        self:RefreshPhaseOneCrossStateRebornView()
        self:RefreshCrossStateRebornOpenCountdown(openTime)
        return
    end
    self:RefreshPhaseOneCrossStateRebornView()
    local curTaskId = ClientProxy:GetCurGlobalTaskId()
    local nowTime = Util.GetCurTimestamp()
    local enableTaskId = GlobalTaskConfigHelper:GetTaskIdByFunction("RPCStartCrossStateReborn", 0)
    if curTaskId < enableTaskId then
        self:SetCrossStateRebornToggleVisible(false)
        self.ui.selectStateTitleTxt.text = MessageMgr:FormatMessageByName("again_city_state_reborn_title6", { name = Util.GetGlobalTaskName(enableTaskId) })
        self:RefreshCrossStateRebornOpenTimeByTaskId(enableTaskId)
        return
    end
    local forbidTaskId = GlobalTaskConfigHelper:GetTaskIdByFunction("RPCForbitCrossStateReborn")
    local forbidTime = ClientProxy:GetOpenTimeByTaskId(forbidTaskId)
    if forbidTaskId <= curTaskId or 0 < forbidTime and forbidTime <= nowTime then
        self:SetCrossStateRebornToggleVisible(false)
        self.ui.selectStateTitleTxt.text = MessageMgr:FormatMessageByName("again_city_state_reborn_title4", { name = Util.GetGlobalTaskName(forbidTaskId) })
        return
    end
    local titleContent = MessageMgr:FormatMessageByName("again_city_state_reborn_title1")
    local isShowOtherTog = true
    if self:ShouldApplyNonNewPlayerCrossStateRebornTimesLimit() then
        if ClientProxy:IsOpenFaction() then
            titleContent = MessageMgr:FormatMessageByName("again_city_state_reborn_title5")
        else
            if tonumber(game_config_common_config.not_new_player_cross_state_reborn_limit_times.content) <= ClientProxy.notNewPlayerRebornCrossStateTimes then
                titleContent = MessageMgr:FormatMessageByName("again_city_state_reborn_title2")
                isShowOtherTog = false
            else
                titleContent = MessageMgr:FormatMessageByName("again_city_state_reborn_title3")
            end
        end
    end
    self.ui.selectStateTitleTxt.text = titleContent
    self:SetCrossStateRebornToggleVisible(isShowOtherTog)
end
AgainCityUI.SetCrossStateRebornToggleVisible = function(self, isVisible)
    self.ui.otherTog.gameObject:SetActive(isVisible)
    if isVisible then
        return
    end
    self.ui.otherTog:SetIsOnWithoutNotify(false)
    self.ui.currentTog:SetIsOnWithoutNotify(true)
    self:RefreshBtn()
end
AgainCityUI.CanPassCrossStateRebornRule = function(self)
    if not self:IsOpenUnionFactionSystem() then
        return true
    end
    if self:GetCrossStateRebornPhase() == PhaseOneCrossStateRebornHelper.Phase.WaitPhaseTwo then
        return false
    end
    local outLeftNum = self:GetPhaseOneRebornOutQuotaLeft()
    if outLeftNum == nil then
        ClientProxy:DRPC_UnionFactionSystem_GetCrossStateRebornQuotaInfo()
        return false
    end
    return outLeftNum > 0
end
AgainCityUI.RefreshPhaseOneCrossStateRebornView = function(self)
    self.ui.txtTimeLimitCDText:Stop(false)
    self.ui.txtTimeLimitCDText:SetActive(false)
    self.ui.imgLimitBgRTrans.gameObject:SetActive(false)
    self.ui.btnMoreBtn.gameObject:SetActive(false)
    self.ui.btnTimeLimitTipsBtn.gameObject:SetActive(false)
    self.ui.btnRemainNumTipsBtn.gameObject:SetActive(false)
    self.ui.txtRemainNumCDText:SetActive(false)
    self.ui.txtRemainTime3CDText:Stop(false)
    self.ui.txtRemainTime3CDText:SetActive(false)
    if not self:IsPhaseOneCrossStateReborn() then
        return
    end
    local nowTime = Util.GetCurTimestamp()
    local phaseOneEndTime = PhaseOneCrossStateRebornHelper:GetCrossStateRebornPhaseOneEndTime()
    if phaseOneEndTime <= nowTime then
        return
    end
    self.ui.imgTimeBg2RTrans.gameObject:SetActive(false)
    local noLocalRebornEndTime = ClientProxy:GetNoLocalRebornCDEndTime()
    if nowTime < noLocalRebornEndTime then
        self.ui.imgTimeBg2RTrans.gameObject:SetActive(true)
        return
    end
    if not self:HasPhaseOneRebornOutQuota() then
        return
    end
    self.ui.imgTimeBg2RTrans.gameObject:SetActive(false)
    self.ui.imgLimitBgRTrans.gameObject:SetActive(true)
    self.ui.btnRemainNumTipsBtn.gameObject:SetActive(true)
    self.ui.txtRemainTime3CDText:SetActive(true)
    self.ui.txtRemainTime3CDText:SetCountFormat(MessageMgr:FormatMessageByName("again_city_cross_state_reborn_left_time_format"))
    self.ui.txtRemainTime3CDText:SetEndTime(phaseOneEndTime)
    self:RefreshPhaseOneRebornOutRemainNum()
end
AgainCityUI.RefreshCrossStateRebornOpenTimeByTaskId = function(self, taskId)
    local openTime = ClientProxy:GetOpenTimeByTaskId(taskId)
    self:RefreshCrossStateRebornOpenCountdown(openTime)
end
AgainCityUI.RefreshCrossStateRebornOpenCountdown = function(self, openTime)
    if openTime <= Util.GetCurTimestamp() then
        return
    end
    self.ui.txtTimeLimitCDText:SetActive(true)
    self.ui.btnTimeLimitTipsBtn.gameObject:SetActive(true)
    self.ui.txtTimeLimitCDText:SetCountFormat(MessageMgr:FormatMessageByName("again_city_cross_state_reborn_open_time_format"))
    self.ui.txtTimeLimitCDText:SetEndTime(openTime)
end
AgainCityUI.RefreshPhaseOneRebornOutRemainNum = function(self)
    local remainNum = self:GetPhaseOneRebornOutQuotaLeft()
    if remainNum == nil then
        self.ui.txtRemainNumCDText:SetActive(false)
        return
    end
    self.ui.txtRemainNumCDText:SetActive(true)
    self.ui.txtRemainNumCDText:Stop(false)
    self.ui.txtRemainNumCDText.uiText.text = MessageMgr:FormatMessageByName("again_city_cross_state_reborn_remain_num", { num = remainNum })
end
AgainCityUI.GetPhaseOneRebornOutQuotaLeft = function(self)
    if not self:IsPhaseOneCrossStateReborn() then
        return nil
    end
    return ClientProxy:GetCrossStateRebornTransferOutLeft(ClientProxy:GetBornStateId())
end
AgainCityUI.HasPhaseOneRebornOutQuota = function(self)
    local outLeftNum = self:GetPhaseOneRebornOutQuotaLeft()
    return outLeftNum ~= nil and 0 < outLeftNum
end
AgainCityUI.RefreshCrossStateRebornState = function(self)
    self:UpdateSelectStateTitle()
    self:RefreshBtn()
end
AgainCityUI.ShowLines = function(self, lineList, srcText)
    local leftText = game_config_common_config[srcText].content
    local leftData = {}
    for v_8 in string.gmatch(leftText, "[^|]+") do
        table.insert(leftData, { text = MessageMgr:FormatMessageByName(v_8) })
    end
    lineList:SetData(leftData)
end
AgainCityUI.GetCurEndTime = function(self)
    local endTime = ClientProxy:GetLocalRebornCDEndTime()
    return endTime
end
AgainCityUI.RefreshBtn = function(self)
    self.ui.btnRebornImg.isGray = Util.GetCurTimestamp() < self:GetCurEndTime()
end
AgainCityUI.OnRebornCdEnd = function(self)
    self:InitCountDownData()
end
AgainCityUI.OnCrossStateRebornCountdownEnd = function(self)
    if ScenarioSeasonManageHelper:CheckFuncOpenInScenario("union_faction_system") and self:GetCrossStateRebornPhase() == PhaseOneCrossStateRebornHelper.Phase.WaitPhaseTwo then
        ClientProxy:DRPC_UnionFactionSystem_SyncBornState2FactionInfo()
    end
    self:InitCountDownData()
    self:UpdateSelectStateTitle()
end
AgainCityUI.OnCrossStateRebornQuotaUpdate = function(self)
    if not ScenarioSeasonManageHelper:CheckFuncOpenInScenario("union_faction_system") then
        return
    end
    self:RefreshCrossStateRebornState()
end
AgainCityUI.OnImgBgBtnClick = function(self)
    self:Hide()
end
AgainCityUI.OnBtnCloseBtnClick = function(self)
    self:Hide()
end
AgainCityUI.OnBtnRebornBtnClick = function(self)
    local nowTime = Util.GetCurTimestamp()
    local rebornEndTime = self:GetCurEndTime()
    if nowTime < rebornEndTime then
        MessageMgr:ShowMessageByName("city_new_sure_reborn_in_cd")
    else
        if self.ui.currentTog.isOn == true then
            local bornStateId = ClientProxy:GetBornStateId()
            local otherData = { yesCDEndTime = (Util.GetCurTimestamp() + 3), yesCDStr = MessageMgr:FormatMessageByName("AgainCity_in_cd_format") }
            if 0 < ClientProxy:GetUnionId() then
                local unionInfo = ClientProxy:GetUnionInfo()
                if unionInfo then
                    bornStateId = (unionInfo.bornStateId or bornStateId)
                end
            end
            local bornStateCfg = map_region_map_region[bornStateId]
            local content = MessageMgr:FormatMessageByName("AgainCity_in_current_city")
            if bornStateCfg then
                content = MessageMgr:FormatMessageByName("AgainCity_in_current_city_with_born", { name = bornStateCfg.name })
            end
            MessageMgr:ShowMessageBox(content, "", function()
                ClientProxy:RPCAvatarRebornAtState(0)
            end, function() end, nil, nil, nil, nil, nil, otherData)
        else
            local showCreateVersionUI = function()
                PreloadMgr:ShowCreateVersionUI(G_SCENARIO_ID, function(cvUI)
                    cvUI:SetBaseData({ ZaiQiMode = true })
                end, UIDef.EnumUILayer.Wnd)
            end
            local openCreateVersionAfterRegionsReady = function()
                ClientProxy:account_get_regions(function()
                    if ScenarioSeasonManageHelper:CheckFuncOpenInScenario("union_faction_system") and not self:CanPassCrossStateRebornRule() then
                        MessageMgr:ShowMessageByName("again_city_s16_cross_state_reborn_out_full_tips")
                        self:RefreshCrossStateRebornState()
                        return
                    end
                    showCreateVersionUI()
                end)
            end
            SettingMgr:CheckSafeLock(CommonConst.SafeLockType.CrossRegionReborn, function()
                local otherData = { yesCDEndTime = (Util.GetCurTimestamp() + 3), yesCDStr = MessageMgr:FormatMessageByName("AgainCity_in_cd_format") }
                if self:ShouldApplyNonNewPlayerCrossStateRebornTimesLimit() then
                    MessageMgr:ShowMessageBox(MessageMgr:FormatMessageByName("again_city_state_reborn_pop"), "", function()
                        openCreateVersionAfterRegionsReady()
                    end, function() end, nil, nil, nil, nil, nil, otherData)
                else
                    openCreateVersionAfterRegionsReady()
                end
            end)
        end
        return
    end
end
AgainCityUI.OnCurrentTogChange = function(self, isOn)
    self:RefreshBtn()
end
AgainCityUI.OnOtherTogChange = function(self, isOn)
    if isOn and not self:CanPassCrossStateRebornRule() then
        MessageMgr:ShowMessageByName("again_city_s16_cross_state_reborn_out_full_tips")
        self:RefreshCrossStateRebornState()
        return
    end
    self:RefreshBtn()
end
AgainCityUI.OnBtnInviteBtnClick = function(self)
    UIMgr:ShowUI("UnionMemberRecruitWndUI")
end
AgainCityUI.OnBtnTimeLimitTipsBtnClick = function(self)
    self:ShowPhaseOneCrossStateRebornTips(self.ui.btnTimeLimitTipsBtn.transform)
end
AgainCityUI.OnBtnRemainNumTipsBtnClick = function(self)
    self:ShowPhaseOneCrossStateRebornTips(self.ui.btnRemainNumTipsBtn.transform)
end
AgainCityUI.ShowPhaseOneCrossStateRebornTips = function(self, anchorTransform)
    if not ScenarioSeasonManageHelper:CheckFuncOpenInScenario("union_faction_system") then
    else
        UIMgr:ShowUI("TipsUI", function(ui)
            local tipsData = { tipsType = CommonConst.TipsType.CommonInfo, commonInfo = { title = "", desc = self:GetPhaseOneCrossStateRebornTipsDesc() } }
            ui:InitTips(tipsData, anchorTransform)
        end)
        return
    end
end
AgainCityUI.GetPhaseOneCrossStateRebornTipsDesc = function(self)
    return MessageMgr:FormatMessageByName("again_city_s16_cross_state_reborn_tips")
end
return AgainCityUI
