-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\ActivityPop\ActivityPopHelper.lua
local ScenarioSeasonManageHelper = require("CommonHelper.ScenarioSeasonManageHelper")
local TimeLineHelper = require("TimeLine.TimeLineHelper")
local ActivityHuofengUtils = require("Activity.ActivityHuofeng.ActivityHuofengUtils")
local DualMeritHelper = require("CommonHelper.DualMeritHelper")
local Act_LotteryHelper = require("Activity.SingleActivityHelper.Act_LotteryHelper")
local GetOpenQiXiHeroSkinCardActivityId = function()
    local activityIds = { [1] = ClientProxy:GetActivityIDByClientActivityType(activity_ClientActivityType.QiXi2026SignIn.content), ClientProxy:GetActivityIDByClientActivityType(activity_ClientActivityType.Qixi25SignIn.content) }
    for v_4, v_5 in ipairs(activityIds) do
        if v_5 and ActivityMgr:IsShowActivityPopById(v_5) then
            return v_5
        end
    end
end
local ActivityPopHelper = { GetCurPopList = function(self)
    local pop = {}
    for v_5, v_6 in pairs(activity_pop_pop) do
        if FeatureUnlockMgr:CheckUnlock(CommonConst.FeatureId.ActivityArea) and self:CheckPopShow(v_6.id) and self:CheckPopSettingShow(v_6.id) then
            table.insert(pop, v_6)
        end
    end
    for v_5, v_6 in pairs(activity_pop_custom_pop) do
        if v_6.check_func then
            if self[v_6.check_func] then
                if self[v_6.check_func]() then
                    table.insert(pop, v_6)
                end
            else
                LogMgr:error("[ActivityPopHelper]      check_func not nil but not function!    id is    %s", v_6.id)
            end
        else
            table.insert(pop, v_6)
        end
    end
    table.sort(pop, function(a, b)
        local aSort = self:GetPopSort(a.id)
        local bSort = self:GetPopSort(b.id)
        return bSort < aSort
    end)
    return pop
end, CheckIsSimplePop = function(self, popId)
    return popId <= CommonConst.ActivitySimplePopIdBorder
end, GetPopSort = function(self, popId)
    return (activity_pop_sort[popId] and activity_pop_sort[popId].sort or 1)
end, GetPopUIName = function(self, popId)
    local uiName = ""
    local cfg = activity_pop_pop[popId]
    if not cfg then
        return uiName
    end
    if cfg.type == CommonConst.ActivityPopType.CommonPic then
        uiName = "Activity_PopUI"
    end
    return uiName
end, CheckPopShow = function(self, popId)
    local cfg = activity_pop_pop[popId]
    if not cfg then
        return false
    end
    if cfg.only_app == 0 and not MINIGAME then
        return false
    else
        if cfg.only_minigame == 0 and MINIGAME then
            return false
        end
    end
    if table.contains((cfg.ban_scenarios or {}), G_SCENARIO_ID) then
        return false
    end
    local inTime = true
    if cfg.start_time and cfg.end_time then
        inTime = cfg.start_time <= Util.GetCurTimestamp() and Util.GetCurTimestamp() < cfg.end_time
    else
        if cfg.start_time and not cfg.end_time then
            inTime = cfg.start_time <= Util.GetCurTimestamp()
        else
        end
    end
    if not inTime then
        return false
    end
    local isPowerOk = cfg.max_power_limit <= ClientProxy.maxPower and cfg.history_max_power_limit <= ClientProxy:GetHistoryMaxPower()
    if not isPowerOk then
        return false
    end
    if cfg.server_range then
        local isServer = false
        for v_9, v_10 in ipairs(cfg.server_range) do
            local startServer = v_10[1]
            local endServer = v_10[2]
            local serverId = CS.GameReloginData.serverId
            if startServer <= serverId and serverId <= endServer then
                isServer = true
                break
            end
        end
        if not isServer then
            return false
        end
    end
    if cfg.common_switch then
        local isGlobalSwitchOpen = true
        isGlobalSwitchOpen = ClientProxy:IsGlobalSwitchOpen(cfg.common_switch)
        if not isGlobalSwitchOpen then
            return false
        end
    end
    if cfg.extra_condition then
        return load("return " .. cfg.extra_condition)()
    end
    local success = true
    return success
end, CheckPopSettingShow = function(self, popId)
    local cfg = activity_pop_pop[popId]
    if not cfg then
        return false
    end
    if cfg.skip_option == CommonConst.ActivityPopSkipType.OptionDay then
        local lastSettingTimeKey = "ActivityPop_" .. popId .. "_lastTime"
        local lastTime = UserData:GetPlayerInt(lastSettingTimeKey, 0)
        if 0 < lastTime then
            local nextDayTime = TimeHelper:GetNextDayTimestamp(lastTime)
            if Util.GetCurTimestamp() < nextDayTime then
                return false
            end
        end
    else
        if cfg.skip_option == CommonConst.ActivityPopSkipType.Every then
            return true
        else
            if cfg.skip_option == CommonConst.ActivityPopSkipType.Once then
                local key = "ActivityPop_" .. popId .. "_showed"
                local isShowed = UserData:GetPlayerBool(key, false)
                if isShowed then
                    return false
                end
            end
        end
    end
    return true
end, CheckReturnGuidePop = function(self)
    return ActivityMgr:IsShowActivityPop(activity_ActivityType.ReturnGuide.content) and FeatureUnlockMgr:CheckUnlock(CommonConst.FeatureId.ActivityArea)
end, DoReturnGuidePop = function(self)
    local activityId = ActivityMgr:GetActivityIdsByType(activity_ActivityType.ReturnGuide.content)[1]
    if activityId then
        local request = { activityId = activityId, actionId = CommonConst.ActivityAction.ReturnGuide_PopUp }
        ClientProxy:RPCActivityAction(request)
    end
    UIMgr:ShowUI("Activity_ReturnGuideUI", function(uiCls)
        uiCls:SetData(true)
    end)
end, CheckGuideNewPop = function(self)
    r1, r2 = ActivityPopHelper:IsShowRookiePopGuideNew()
    return r1
end, DoGuideNewPop = function(self)
    local _, isNextPop = ActivityPopHelper:IsShowRookiePopGuideNew()
    UIMgr:ShowUI("GuideNewUI", function(ui)
        ui:SetData(isNextPop)
    end)
end, IsShowRookiePopGuideNew = function(self)
    if not GuideMgr:IsEnableGuide() then
        return false
    end
    local needDay = tonumber(game_config_common_config.rookie_popup_think_old_player.content)
    local playerDay = ClientProxy:GetSelfPlayerDays()
    if needDay < playerDay then
        return false
    end
    if not RookiePopupMgr.rookiePopupCfgDic or not RookiePopupMgr.rookiePopupCfgDic.pop_new_god_wnd then
        return false
    end
    if not RookiePopupMgr:CheckEventIsCompleted(CommonConst.GuideNewPopupMainEventId) then
        return true, false
    end
    if not RookiePopupMgr.rookiePopupCfgDic or not RookiePopupMgr.rookiePopupCfgDic.pop_next_god_wnd then
        return false
    end
    if not ClientProxy:IsNewPlayer() and not RookiePopupMgr:CheckEventIsCompleted(CommonConst.GuideNextPopupMainEventId) then
        return true, true
    end
    return false
end, CheckReturnActivityPop = function(self)
    return ActivityMgr:IsShowActivityPop(activity_ActivityType.ReturnActivity.content) and FeatureUnlockMgr:CheckUnlock(CommonConst.FeatureId.ActivityArea)
end, DoReturnActivityPop = function(self)
    local activityId = ActivityMgr:GetActivityIdsByType(activity_ActivityType.ReturnActivity.content)[1]
    UIMgr:ShowUI("Activity_ResourceReturnUI", function(uiCls)
        local configInfo = table.DeepCopyCfg(_G["activity_" .. activity_info[activityId].tabname])
        uiCls:SetData(activityId, configInfo)
    end)
end, CheckSevenDaysSignInPop = function(self)
    return ActivityMgr:IsShowActivityPop(activity_ActivityType.SevenDaysSignIn.content) and FeatureUnlockMgr:CheckUnlock(CommonConst.FeatureId.ActivityArea)
end, DoSevenDaysSignInPop = function(self)
    ActivityMgr:ShowActivityByType(activity_ActivityType.SevenDaysSignIn.content)
end, CheckAppearanceLotterySignInPop = function(self)
    if not FeatureUnlockMgr:CheckUnlock(CommonConst.FeatureId.ActivityArea) then
        return false
    end
    local activityId = ClientProxy:GetActivityIDByClientActivityType(activity_ClientActivityType.AppearanceSignIn.content)
    return ActivityMgr:IsShowActivityPopById(activityId)
end, DoAppearanceLotterySignInPop = function(self)
    ActivityMgr:ShowActivityByClientType(activity_ClientActivityType.AppearanceSignIn.content)
end, CheckGlobalTaskPop = function(self)
    local curTaskId = ClientProxy:GetCurGlobalTaskId()
    local lastPopTaskId = UserData:GetPlayerInt("lastPopTaskId", 1)
    return 0 < lastPopTaskId and lastPopTaskId < curTaskId
end, DoGlobalTaskPop = function(self)
    local curTaskId = ClientProxy:GetCurGlobalTaskId()
    if global_task_global_task[curTaskId] and not global_task_global_task[curTaskId].hide_pop then
        UIMgr:ShowUI("ChapterTipsUI", function(cls)
            cls:SetData(curTaskId)
        end)
        GameEvent:Fire(GameEvent.ON_TRIGGER_ROOKIE_POPUP, "global_task_complete")
    end
end, CheckFactionUnionPop = function(self)
    local hasUnlockFeature = ClientProxy:IsShowUnionFeatureUnlockPop()
    return hasUnlockFeature
end, DoFactionUnionPop = function(self)
    local hasUnlockFeature = ClientProxy:IsShowUnionFeatureUnlockPop()
    if hasUnlockFeature then
        UIMgr:ShowUI("PromotionUnionFeatureUnlockUI", function(cls)
            cls:SetData(hasUnlockFeature)
        end)
    end
end, CheckNewSkinRecommendPop = function(self)
    return ActivityMgr:IsShowActivityPop(activity_ActivityType.NewSkinRecommend.content) and FeatureUnlockMgr:CheckUnlock(CommonConst.FeatureId.ActivityArea)
end, DoNewSkinRecommendPop = function(self)
    local activityId = ActivityMgr:GetActivityIdsByType(activity_ActivityType.NewSkinRecommend.content, true)[1]
    UIMgr:ShowUI("Activity_HeroSkinUI", function(cls)
        cls:SetData(activityId)
    end)
end, CheckNewSkillAppearancePop = function(self)
    return ActivityMgr:IsShowActivityPop(activity_ActivityType.NewSkillAppearance.content) and FeatureUnlockMgr:CheckUnlock(CommonConst.FeatureId.ActivityArea)
end, DoNewSkillAppearancePop = function(self)
    local activityId = ActivityMgr:GetActivityIdsByType(activity_ActivityType.NewSkillAppearance.content, true)[1]
    UIMgr:ShowUI("Activity_NewSkillAppearancePopUI", function(cls)
        cls:SetData(activityId)
    end)
end, CheckTreasureRenewNoticePop = function(self)
    return ActivityMgr:IsShowActivityPop(activity_ActivityType.TreasureRenewNotice.content) and FeatureUnlockMgr:CheckUnlock(CommonConst.FeatureId.ActivityArea)
end, DoTreasureRenewNoticePop = function(self)
    local activityId = ActivityMgr:GetActivityIdsByType(activity_ActivityType.TreasureRenewNotice.content, true)[1]
    if activityId then
        local activityInfo = activity_info[activityId]
        local batchKey = (activityInfo and activityInfo.param1 or 0)
        UserData:SetPlayerBool("TreasureRenewNotice_Pop_" .. batchKey, true)
    end
    UIMgr:ShowUI("TreasureRenewNoticeWndUI", function(cls)
        cls:SetData(activityId)
    end)
end, CheckHalfYearAnniversaryPop = function(self)
    local activityId = ClientProxy:GetActivityIDByClientActivityType(activity_ClientActivityType.HalfYearAnniversary.content)
    return activityId and ActivityMgr:IsShowActivityPopById(activityId) and FeatureUnlockMgr:CheckUnlock(CommonConst.FeatureId.ActivityArea)
end, DoHalfYearAnniversaryPop = function(self) end, CheckSeasonTeamPop = function(self)
    if not FeatureUnlockMgr:CheckUnlock(CommonConst.FeatureId.ActivityArea) then
        return false
    end
    local currentProcess = ClientProxy:GetCurSeasonProcessId()
    if currentProcess < CommonConst.SeasonProcess.LockUnion or CommonConst.SeasonProcess.CrossCreateTeam < currentProcess then
        return false
    end
    if ClientProxy:HasSeasonTeam() or ClientProxy:IsAutoJionTeam() then
        return false
    end
    local popProcess = UserData:GetPlayerInt("SeasonTeamAutoJoinUIPopProcess", 0)
    if popProcess == currentProcess then
        return false
    end
    local feat = tonumber(season_process_season_config.auto_join_team_pop_feat.content)
    return not ClientProxy:CheckJoinedUnion() or ClientProxy.accFeatNum < feat
end, DoSeasonTeamPop = function(self)
    UserData:SetPlayerInt("SeasonTeamAutoJoinUIPopProcess", ClientProxy:GetCurSeasonProcessId())
    UIMgr:ShowUI("SeasonTeamAutoJoinUI")
end, CheckLaborLotterySignInPop = function(self)
    local activityId = ClientProxy:GetActivityIDByClientActivityType(activity_ClientActivityType.LaborLotterySignIn.content)
    return ActivityMgr:IsShowActivityPopById(activityId) and FeatureUnlockMgr:CheckUnlock(CommonConst.FeatureId.ActivityArea)
end, DoLaborLotterySignInPop = function(self)
    ActivityMgr:ShowActivityByClientType(activity_ClientActivityType.LaborLotterySignIn.content)
end, CheckAnniversaryLotterySignInPop = function(self)
    local activityId = ClientProxy:GetActivityIDByClientActivityType(activity_ClientActivityType.AnniversaryLotterySignIn.content)
    return ActivityMgr:IsShowActivityPopById(activityId) and FeatureUnlockMgr:CheckUnlock(CommonConst.FeatureId.ActivityArea)
end, DoAnniversaryLotterySignInPop = function(self)
    ActivityMgr:ShowActivityByClientType(activity_ClientActivityType.AnniversaryLotterySignIn.content)
end, CheckAnniversary26SignInPop = function(self)
    local activityId = ClientProxy:GetActivityIDByClientActivityType(activity_ClientActivityType.Anniversary26SignIn.content)
    return activityId and ActivityMgr:IsShowActivityPopById(activityId) and FeatureUnlockMgr:CheckUnlock(CommonConst.FeatureId.ActivityArea)
end, DoAnniversary26SignInPop = function(self)
    ActivityMgr:ShowActivityByClientType(activity_ClientActivityType.Anniversary26SignIn.content)
end, CheckMG_ShareRewardPop = function(self)
    return (not WX_MINIGAME or TT_MINIGAME) and ActivityMgr:IsShowActivityPop(activity_ActivityType.MG_ShareReward.content) and FeatureUnlockMgr:CheckUnlock(CommonConst.FeatureId.ActivityArea)
end, DoMG_ShareRewardPop = function(self)
    if WX_MINIGAME or TT_MINIGAME then
        ActivityMgr:ShowActivityByType(activity_ActivityType.MG_ShareReward.content)
    end
end, CheckShowIcePop = function(self)
    return ClientProxy:NeedShowIceTips()
end, DoShowIcePop = function(self)
    ClientProxy:CheckShowIceTips()
end, CheckShowTidePop = function(self)
    local ScenarioSeasonManageHelper = require("CommonHelper.ScenarioSeasonManageHelper")
    if not ScenarioSeasonManageHelper:CheckFuncOpenInScenario("tide_changes") then
        return false
    end
    if GuideMgr and not GuideMgr:IsFinishNewComerGuide() then
        return false
    end
    if GuideMgr and GuideMgr:HasRuningGuide() then
        return false
    end
    if not SceneController:IsNSLGScene() and not SceneController:IsManorScene() then
        return false
    end
    local step = DynamicTerrainUtils:GetTideStep()
    if step == DynamicTerrainUtils.TideStep.None then
        return false
    end
    return not (UserData:GetPlayerBool("SHOW_FIRST_TIDE_TIPS", false))
end, DoShowTidePop = function(self)
    local fordList = MapHelper:GetDynamicTerrainTideList()
    if 0 < #fordList then
        UIMgr:ShowUI("TidePopUI", function(uiCls)
            uiCls:SetTargetPos(fordList[1][1])
        end)
    end
end, CheckCommonOfflinePop = function(self)
    local setting = SettingMgr:GetValue("btnKeyOfflineTipsSwitchSRender")
    local isDay = UserData:GetPlayerInt("CommonOfflineUIDayShowTime", 0) <= TimeHelper:GetCurTimestamp()
    local isData = ClientProxy:GetOfflineRecordInfo()
    return setting and isDay and isData
end, DoCommonOfflinePop = function(self)
    UIMgr:ShowUI("CommonOfflineTipsUI")
end, CheckInvitationGroupPop = function(self)
    return ActivityMgr:IsShowActivityPop(activity_ActivityType.InvitationGroup.content)
end, DoInvitationGroupPop = function(self)
    ActivityMgr:ShowActivityByType(activity_ActivityType.InvitationGroup.content)
end, CheckReturnHelpPop = function(self)
    if ActivityMgr:IsShowActivityPop(activity_ActivityType.InvitationGroup.content) then
        local data = ClientProxy:GetActivityData().invitationGroupInfo
        if data then
            local isResReward = not table.IsEmpty(data.resourceReward)
            local isBuildingReward = not table.IsEmpty(data.buildingReward)
            local isTechnologyReward = not table.IsEmpty(data.technologyReward)
            return (isResReward or (isBuildingReward or isTechnologyReward))
        end
    end
    return false
end, DoReturnHelpPop = function(self)
    local activityId = ActivityMgr:GetActivityIdsByType(activity_ActivityType.InvitationGroup.content)[1]
    if activityId then
        UIMgr:ShowUI("Activity_ReturnHelpWndUI", function(uiCls)
            uiCls:SetData(activityId)
        end)
    end
end, CheckMonthlyCardPop = function(self)
    if not ClientProxy.showWelfarePage then
        return ClientProxy:NeedMonthlyCardRewardPop()
    end
    return true
end, DoMonthlyCardPop = function(self)
    if ClientProxy.showWelfarePage then
        ClientProxy:CheckToShowWelfareMonthlyCardPopUI()
    else
        ClientProxy:SafeTryShowWelfareMonthlyCardPopUI()
        UserData:SetPlayerInt(ClientProxy.MonthlyCardRewardPopTimeKey, Util.GetCurTimestamp())
    end
end, CheckEighteenPackagePop = function(self)
    return false
end, DoEighteenPackagePop = function(self)
    ClientProxy.hasShowEighteenPackage = true
    local welfareIds = WelfareMgr:GetWelfareIdsByType(welfare_WelfareType.DirectPayPackageEighteen.content)
    UIMgr:ShowUI("Welfare_GiftPack18yuanWndUI", function(cls)
        cls:SetData(welfareIds[1])
    end)
end, CheckHeroSkinCardPop = function(self)
    local activityId = GetOpenQiXiHeroSkinCardActivityId()
    if activityId and FeatureUnlockMgr:CheckUnlock(CommonConst.FeatureId.ActivityArea) then
        return true
    end
end, DoHeroSkinCardPop = function(self)
    local activityId = GetOpenQiXiHeroSkinCardActivityId()
    if not activityId then
    else
        UIMgr:ShowUI("Activity_HeroSkinCardUI", function(cls)
            cls:SetData(activityId)
        end)
        return
    end
end, HuofengPopKey = "HuofengPopKey", LinlangPopKey = "LinlangPopKey", CheckHuofengPop = function(self)
    local ActivityHuofengUtils = require("Activity.ActivityHuofeng.ActivityHuofengUtils")
    local isOpen = ActivityHuofengUtils.CheckHuofengMainOpen()
    if not isOpen then
        return false
    end
    return UserData:GetPlayerBool(ActivityPopHelper.HuofengPopKey, true)
end, DoHuofengPop = function(self)
    UserData:SetPlayerBool(ActivityPopHelper.HuofengPopKey, false)
    UIMgr:ShowUI("Activity_Huofeng_MainShareUI")
end, CheckHuofengSignInPhaseTwoPop = function(self)
    local activityId = ClientProxy:GetActivityIDByClientActivityType(activity_ClientActivityType.HuofengSignInPhaseTwo.content)
    if not activityId then
        return false
    end
    if not ActivityMgr:CheckOpenByActivityID(activityId) then
        return false
    end
    return not ActivityHuofengUtils.IsPhaseTwoPopDone()
end, DoHuofengSignInPhaseTwoPop = function(self)
    ActivityHuofengUtils.SetPhaseTwoPopDone()
    UIMgr:ShowUI("Activity_Huofeng_SignIn_PhaseTwoPopUI")
end, CheckLinlangPop = function(self)
    if not ActivityMgr:CheckOpenByClientType(activity_ClientActivityType.LinlangActivityMain.content) then
        return false
    end
    local switch1 = ClientProxy:IsGlobalSwitchOpen(common_switch_switchType.GoldJadeSignIn.content)
    local switch2 = ClientProxy:IsGlobalSwitchOpen(common_switch_switchType.GoldJadeTask.content)
    if not switch1 or not switch2 then
        return false
    end
    return UserData:GetPlayerBool(ActivityPopHelper.LinlangPopKey, true)
end, DoLinlangPop = function(self)
    UserData:SetPlayerBool(ActivityPopHelper.LinlangPopKey, false)
    UIMgr:ShowUI("Activity_GoldenJadePopUI")
end, CheckBackServerPop = function(self)
    return ClientProxy:CheckIsBackPlayerServer()
end, DoBackServerPop = function(self)
    UIMgr:ShowUI("SeasonReturnIntroduceMixUI")
end, CheckGoldRecyclePop = function(self)
    local timestamp = UserData:GetPlayerInt("Activity_GoldRecycle_PopUI_Showed", 0)
    if not ActivityMgr:CheckOpenByActivityType(activity_ActivityType.GoldRecycle.content) then
        return false
    end
    if TimeHelper:IsToday(timestamp) then
        return false
    end
    if not ActivityMgr:CheckPowerLimitByActivityID(CommonConst.ActivityID.GoldRecycle) then
        return false
    end
    local switch1 = ClientProxy:IsGlobalSwitchOpen(common_switch_switchType.GoldRecycle_Lottery.content)
    local switch2 = ClientProxy:IsGlobalSwitchOpen(common_switch_switchType.GoldRecycle_Settle.content)
    if not switch1 or not switch2 then
        return false
    end
    local startTime = ActivityMgr:GetActivityTime(CommonConst.ActivityID.GoldRecycle)
    startTime = TimeHelper:GetTodayTimestamp(startTime)
    local today = TimeHelper:GetTodayTimestamp()
    return (tonumber(activity_gold_recycle.pop_days.content) * TimeHelper:GetDaySeconds()) > (today - startTime)
end, DoGoldRecyclePop = function(self)
    UIMgr:ShowUI("Activity_GoldRecycle_PopUI")
    UserData:SetPlayerInt("Activity_GoldRecycle_PopUI_Showed", TimeHelper:GetTodayTimestamp())
end, CheckAreaResetFogPop = function(self)
    return ClientProxy:IsShowAreaResetFogPop()
end, DoAreaResetFogPop = function(self)
    UIMgr:ShowUI("FogWeatherUI")
end, CheckTeamSwapRequestPop = function(self)
    local selfTeamSwapInfo = ClientProxy:GetSelfTeamSwapInfo()
    return selfTeamSwapInfo and not table.IsEmpty(selfTeamSwapInfo.receiveSwapRequest)
end, DoTeamSwapRequestPop = function(self)
    UIMgr:ShowUI("TeamSwapRequestReceiveWndUI")
end, CheckNewYear26Pop = function(self)
    local activityId = ClientProxy:GetActivityIDByClientActivityType(activity_ClientActivityType.NewYear26SignIn.content)
    if not activityId then
        return false
    end
    if not FeatureUnlockMgr:CheckUnlock(CommonConst.FeatureId.ActivityArea) then
        return false
    end
    if not ActivityMgr:CheckOpenByActivityID(activityId) then
        return false
    end
    if not ActivityMgr:IsShowActivityPopById(activityId) then
        return false
    end
    local startTime, _ = ActivityMgr:GetActivityTime(activityId)
    local curTime = TimeHelper:GetCurTimestamp()
    local threeDaysInSeconds = (3 * TimeHelper:GetDaySeconds())
    if (startTime + threeDaysInSeconds) < curTime then
        return false
    end
    local popClosedKey = "NewYear26_PopClosed_TodayRed"
    local lastClosedTime = UserData:GetPlayerInt(popClosedKey, 0)
    return not TimeHelper:IsToday(lastClosedTime)
end, DoNewYear26Pop = function(self)
    UIMgr:ShowUI("Activity_NewYear26PopUI")
end, CheckAntiquitiesActivityPop = function(self)
    if not GoToMgr:CheckTaskOverChapter(tonumber(activity_cultural_relics_define.pop_unlock_taskId.content)) then
        return false
    end
    if not ActivityMgr:CheckOpenByClientType(activity_ClientActivityType.Antiquities_Permanent.content) and not ActivityMgr:CheckOpenByClientType(activity_ClientActivityType.Antiquities.content) then
        return false
    end
    local popClosedKey = "AntiquitiesActivity_Pop"
    local lastClosedTime = UserData:GetPlayerInt(popClosedKey, 0)
    if TimeHelper:IsToday(lastClosedTime) then
        return false
    end
    local AntiquitiesHelper = require("Helper.AntiquitiesHelper")
    return not AntiquitiesHelper:CloseForcedReminder()
end, DoAntiquitiesActivityPop = function(self)
    UIMgr:ShowUI("Activity_AntiquitiesPopUI")
end, CheckLaborDay26LotteryPop = function(self)
    local activityId = CommonConst.ActivityID.LaborDay26Lottery
    if not ActivityMgr:CheckOpenByActivityID(activityId) then
        return false
    end
    local isPop = UserData:GetPlayerBool("LaborDay26LotteryPop_lastTime", false)
    return not isPop
end, CheckWorldCup26Pop = function(self)
    if not FeatureUnlockMgr:CheckUnlock(CommonConst.FeatureId.ActivityArea) then
        return false
    end
    if not ActivityMgr:CheckOpenByClientType(activity_ClientActivityType.WorldCup26.content) then
        return false
    end
    return not (UserData:GetPlayerBool("WorldCup26_PopClosed_Red", false))
end, DoLaborDay26LotteryPop = function(self)
    local activityId = CommonConst.ActivityID.LaborDay26Lottery
    UIMgr:ShowUI("Activity_LaborDay26_LotteryPopUI", function(cls)
        cls:SetData(activityId)
    end)
end, CheckNationalDay26LotteryPop = function(self)
    if not FeatureUnlockMgr:CheckUnlock(CommonConst.FeatureId.ActivityArea) then
        return false
    end
    local activityId = Act_LotteryHelper:GetNationalDay26LotteryActivityId()
    if not activityId or not ActivityMgr:CheckOpenByActivityID(activityId) then
        return false
    end
    local popClosedKey = Act_LotteryHelper:GetNationalDay26LotteryPopClosedKey(activityId)
    return not (UserData:GetPlayerBool(popClosedKey, false))
end, DoNationalDay26LotteryPop = function(self)
    local activityId = Act_LotteryHelper:GetNationalDay26LotteryActivityId()
    if not activityId or not ActivityMgr:CheckOpenByActivityID(activityId) then
        LogMgr:error("ActivityPopHelper:DoNationalDay26LotteryPop " .. "activity is not open")
    else
        UIMgr:ShowUI("Activity_NationalDay26_LotteryPopUI", function(ui)
            ui:SetData(activityId)
        end)
        return
    end
end, CheckDYSideBarPop = function(self)
    if not ActivityMgr:IsDYSideBarActivityShow() then
        return false
    end
    if not GoToMgr:CheckTaskOverChapter(tonumber(game_config_common_config.side_bar_pop_unlock_taskId.content)) then
        return false
    end
    return not (UserData:GetPlayerBool("DYSideBarPop_lastTime", false))
end, DoDYSideBarPop = function(self)
    UserData:SetPlayerBool("DYSideBarPop_lastTime", true)
    ActivityMgr:ShowActivityByID(CommonConst.ActivityID.DY_Slider)
end, CheckFactionPublishPop = function(self)
    if UserData:GetPlayerBool("FactionPublishPopShown", false) then
        return false
    end
    local node = TimeLineHelper:GetNextNodeByType(0, TimeLineHelper.NodeType.Client_FinalBattle)
    local time = TimeLineHelper:GetNodeStartTime(node)
    if time <= TimeHelper:GetCurTimestamp() then
        return false
    end
    return ClientProxy:FactionSelect_IsPublic()
end, DoFactionPublishPop = function(self)
    UserData:SetPlayerBool("FactionPublishPopShown", true)
    UIMgr:ShowUI("FactionPublishTipsUI")
end, DoWorldCup26Pop = function(self)
    UIMgr:ShowUI("Activity_WorldCup26PopUI")
end, CheckTeamCombatStrugglePop = function(self)
    if not DualMeritHelper:IsOpen() then
        return false
    end
    local node1 = TimeLineHelper:GetNextNodeByType(0, TimeLineHelper.NodeType.StartTeamCombatAdd)
    local node2 = TimeLineHelper:GetNextNodeByType(0, TimeLineHelper.NodeType.EndTeamCombat)
    local currentId = ClientProxy:GetCurrentTimeLineId()
    if node1 <= currentId and currentId < node2 then
        local shown = UserData:GetPlayerBool("TeamCombatStrugglePopUIShown", false)
        if not shown then
            return true
        end
    end
    return false
end, DoTeamCombatStrugglePop = function(self)
    UIMgr:ShowUI("TeamCombatStrugglePopUI")
    UserData:SetPlayerBool("TeamCombatStrugglePopUIShown", true)
end, CheckTeamCombatResultPop = function(self)
    if not DualMeritHelper:IsOpen() then
        return false
    end
    local node = TimeLineHelper:GetNextNodeByType(0, TimeLineHelper.NodeType.Client_ShowTeamCombatResult)
    local currentId = ClientProxy:GetCurrentTimeLineId()
    local state, round = ClientProxy:DualMeritGetBattleRoundInfo()
    if node <= currentId and round <= 0 then
        local shown = UserData:GetPlayerBool("TeamCombatResultPopUI", false)
        if not shown then
            return true
        end
    end
    return false
end, DoTeamCombatResultPop = function(self)
    UIMgr:ShowUI("TeamCombatResultPopUI")
    UserData:SetPlayerBool("TeamCombatResultPopUI", true)
end, CheckDualMeritStrategyPop = function(self)
    if not DualMeritHelper:IsOpen() then
        return false
    end
    local state = ClientProxy:DualMeritStrategyGetState()
    if state == ClientConst.DualMeritStrategyState.Select or state == ClientConst.DualMeritStrategyState.Result then
        local shown = UserData:GetPlayerBool("DualMeritStrategyPopShown", false)
        if not shown then
            return true
        end
    end
    return false
end, DoDualMeritStrategyPop = function(self)
    UIMgr:ShowUI("StrategyCompetitionPopUI")
    UserData:SetPlayerBool("DualMeritStrategyPopShown", true)
end, CheckDualMeritSRPop = function(self)
    if not DualMeritHelper:IsOpen() then
        return false
    end
    local atkFaction = ClientProxy:DualMeritGetFactionBySide(DualMeritHelper.ATTACK_SIDE)
    if atkFaction <= 0 then
        return false
    end
    local state, round, order = ClientProxy:DualMeritSRGetRoundInfo()
    local bState, bRound = ClientProxy:DualMeritGetBattleRoundInfo()
    if 0 < round and (bState ~= ClientConst.DualMeritBattleState.Settle or ClientProxy:DualMeritSRIsInSelect()) then
        local shown = UserData:GetPlayerBool("DualMeritSRPopShown_" .. round, false)
        if not shown then
            return true
        end
    end
    return false
end, DoDualMeritSRPop = function(self)
    UIMgr:ShowUI("DualMeritSelectRegionPopWndUI")
    local state, round, order = ClientProxy:DualMeritSRGetRoundInfo()
    UserData:SetPlayerBool("DualMeritSRPopShown_" .. round, true)
end, CheckS17ResultOverviewPop = function(self)
    local data = ClientProxy:SeasonSettle_GetS17ResultOverview()
    if table.IsEmpty(data) or not data.isReady then
        return false
    end
    local shown = UserData:GetPlayerBool("S17ResultOverviewPopShown", false)
    return not shown
end, DoS17ResultOverviewPop = function(self)
    UIMgr:ShowUI("DualMeritMeleeResultWndUI")
    UserData:SetPlayerBool("S17ResultOverviewPopShown", true)
end, CheckShangJinPop = function(self)
    local activityId = ClientProxy:GetActivityIDByClientActivityType(activity_ClientActivityType.ShangJin.content)
    return activityId and ActivityMgr:CheckOpenByActivityID(activityId) and not (UserData:GetPlayerBool("ShangJinPop_" .. activityId, false))
end, DoShangJinPop = function(self)
    local activityId = ClientProxy:GetActivityIDByClientActivityType(activity_ClientActivityType.ShangJin.content)
    if activityId then
        UIMgr:ShowUI("Activity_MoneyRewardNoticeUI")
        UserData:SetPlayerBool("ShangJinPop_" .. activityId, true)
    end
end, CheckSPHeroSkinLotteryPop = function(self)
    if not ActivityMgr:CheckOpenByClientType(activity_ClientActivityType.SPHeroSkinLottery.content) then
        return false
    end
    local isPop = UserData:GetPlayerBool("SPHeroSkinLotteryPop_lastTime", false)
    return not isPop
end, DoSPHeroSkinLotteryPop = function(self)
    local lotteryId = CommonConst.PermanentLotteryId.SPZhouyuSkin
    if not ClientProxy:GetPermanentLotteryData(lotteryId) or not ActivityMgr:CheckOpenByClientType(activity_ClientActivityType.SPHeroSkinLottery.content) then
    else
        local activityId = ClientProxy:GetActivityIDByClientActivityType(activity_ClientActivityType.SPHeroSkinLottery.content)
        if not activityId then
            return
        end
        UIMgr:ShowUI("Activity_SPHeroSkinLotteryWindowUI", function(cls)
            cls:SetData(activityId)
        end)
        return
    end
end }
return ActivityPopHelper
