-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\UI\Control\MainUIData.lua
local MainUIData = {}
local PermanentSkinShopHelper = require("Activity.SingleActivityHelper.PermanentSkinShopHelper")
local TowerHelper = require("Tower.TowerHelper")
local PolicyHelper = require("Policy.PolicyHelper")
local ScenarioSeasonManageHelper = require("CommonHelper.ScenarioSeasonManageHelper")
local WeatherCfgHelper = require("Weather.WeatherCfgHelper")
local CustomHeroHelper = require("CustomHero.CustomHeroHelper")
local WxMiniGameModeHelper = require("WxMiniGameHelper.WxMiniGameModeHelper")
local SeasonProcessConfigHelper = require("CommonHelper.SeasonProcessConfigHelper")
local CommandPlatformUtil = require("CommandPlatform.CommandPlatformUtil")
local GVGHelper = require("GVG.GVGHelper")
local ActivityHelper = require("Helper.ActivityHelper")
local TimeLineHelper = require("TimeLine.TimeLineHelper")
local OverseasHelper = require("OverseasHelper.OverseasHelper")
local WorldCupHelper = require("CommonHelper.WorldCupHelper")
local GVGMajorHelper = require("GVGMajor.GVGMajorHelper")
local DualMeritHelper = require("CommonHelper.DualMeritHelper")
local UnionJoinRewardPopupHelper = require("Helper.UnionJoinRewardPopupHelper")
local PersonalAbilityHelper = require("Helper.PersonalAbilityHelper")
local AreaChooseUIHelper = require("CommonHelper.AreaChooseUIHelper")
MainUIData.activityDefaultUpColor = { "#FFFFFF", "#FFEFC2" }
MainUIData.activityDefaultBottomDiColor = "#12141A7F"
MainUIData.activityDataList = {}
MainUIData.bottomFuncDataList = {}
MainUIData.partShowNum = 4
MainUIData.InitActivityDataList = function(self)
    self.activityDataList = { [1] = { key = "monthly_card", redDotName = "seasonWeather", keyFunc = function()
        return WeatherCfgHelper:GetWeatherSeasonTopKey()
    end, clickFunc = function()
        UIMgr:ShowUI("WeatherSeasonMainUI")
        ClientRedDotMgr:SetValue("seasonChange", nil, 0)
    end, isShow = function()
        return WeatherMgr:IsWeatherSeasonOpening()
    end, Bottom_Data = function()
        local nextChangeTimestamp = WeatherMgr:GetNextSeasonTime()
        if nextChangeTimestamp then
            local deltaTime = (nextChangeTimestamp - TimeHelper:GetCurTimestamp())
            if 0 < deltaTime and deltaTime < WeatherCfgHelper:GetShowSeasonChangeCDThresholdTime() then
                return nextChangeTimestamp
            end
        end
        return nil
    end }, [2] = { key = "net_bar_gift", clickFunc = function()
        SDKMgr:ClickNetBarGift()
    end, isShow = function()
        return SDKMgr:IsShowNetBarGift()
    end }, [3] = { key = "monthly_card", redDotName = "monthlycard", clickFunc = function()
        ClientRedDotMgr:SetWelfareMonthlyCardTrackDayEnterTime()
        UIMgr:ShowUI("WelfareMonthlyCardObtainUI")
    end, isShow = function()
        if PIONEER_TEST then
            return false
        end
        if WelfareMgr:IsGetWelfareMonthlyCardReward() or WelfareMgr:GetWelfareMonthlyCardState() ~= CommonConst.WelfareMonthlyCardState.All or not ClientProxy:IsAnyMonthlyCardLeftDayEnough() then
            if ClientProxy:IsGlobalSwitchOpen(common_switch_switchType.MonthlyCardType.content) then
                -- [if PIONEER_TEST then goto pc_44 end]
            end
        else
            return false
        end
        return WelfareMgr:IsGetWelfareMonthlyCardReward()
    end }, [4] = { key = "worldcup", redDotName = "worldCup", clickFunc = function()
        if OverseasHelper:GetOverseasRegion() ~= OverseasHelper.OverseasRegion.KR then
            UIMgr:ShowUI("Activity_WorldCup26OverviewUI")
        else
            local reasons = ActivityMgr:GetActivityCloseReason(WorldCupHelper:GetActivityId())
            if next(reasons) then
                MessageMgr:ShowMessageByName(reasons[1].str1)
            else
                ActivityMgr:ShowActivityByClientType(activity_ClientActivityType.WorldCup26.content)
            end
        end
    end, Bottom_Data = function()
        r0, r1 = ActivityMgr:GetActivityTimeByClientType(activity_ClientActivityType.WorldCup26.content)
        return r1
    end, isShow = function()
        return WorldCupHelper:CheckMainActivityOpen()
    end, isLight = function()
        return 0 < ClientRedDotMgr:GetValue("worldCup")
    end }, [5] = { key = "new_player", clickFunc = function()
        UIMgr:ShowUI("NewPlayerUI")
    end, Bottom_Data = function()
        return (ClientProxy.personalInfo.createTimestamp + (tonumber(game_config_common_config.new_player_time.content) * Util.GetOneHourSeconds()))
    end, isShow = function()
        return ClientProxy:IsNewPlayer()
    end }, [6] = { key = "newplayer_guide", clickFunc = function()
        UIMgr:ShowUI("NewPlayersUI")
    end, isShow = function()
        local endTime = (ClientProxy.personalInfo.createTimestamp + (tonumber(game_config_common_config.newplayer_guide_duration.content) * Util.GetOneDaySeconds()))
        return Util.GetCurTimestamp() < endTime and G_SEASON_ID == 1
    end }, [7] = { redDotName = "activity", key = "activity", clickFunc = function()
        local jumpIndex = -1
        local qingmingActivityId = ActivityMgr:GetActivityIdsByType(activity_ActivityType.Qingming.content, true)[1]
        if qingmingActivityId and ActivityMgr:CheckRealOpenByActivityID(qingmingActivityId) then
            local activityInfo = ClientProxy:GetActivityInfoById(qingmingActivityId)
            local data = (activityInfo and activityInfo.springFestivalOtherInfo)
            local startTime, endTime = ActivityMgr:GetActivityTime(qingmingActivityId)
            if (data or not data.receiveSharedReward) and (endTime - TimeHelper:GetCurTimestamp()) <= TimeHelper:GetDaySeconds() then
                local allActivitys, mainActivitys, notMainActivitys = ActivityMgr:GetOpenActivityConfigInfo()
                for v_12, v_13 in ipairs(mainActivitys) do
                    if v_13.type == activity_ActivityType.Qingming.content then
                        jumpIndex = v_12
                    end
                end
            end
        else
            local newYear26ActivityId = ClientProxy:GetActivityIDByClientActivityType(activity_ClientActivityType.NewYear26SignIn.content)
            if newYear26ActivityId and ActivityMgr:CheckRealOpenByActivityID(newYear26ActivityId) then
                local _, endTime = ActivityMgr:GetActivityTime(newYear26ActivityId)
                if ActivityMgr:IsShowActivityPopById(newYear26ActivityId) and (endTime - TimeHelper:GetCurTimestamp()) <= TimeHelper:GetDaySeconds() then
                    local allActivitys, mainActivitys, notMainActivitys = ActivityMgr:GetOpenActivityConfigInfo()
                    for v_11, v_12 in ipairs(mainActivitys) do
                        if v_12.ID == newYear26ActivityId then
                            jumpIndex = v_11
                        end
                    end
                end
            end
        end
        UIMgr:ShowUI("ActivityUI", function(uiCls)
            if jumpIndex ~= -1 then
                uiCls:SetTagIndex(jumpIndex)
            end
        end)
    end, isShow = function()
        return (0 < table.Length(ActivityMgr:GetOpenActivityConfigInfo()) and FeatureFuncCheckHelper:IsTopActivityFuncOpen())
    end, isLight = function()
        return ActivityMgr:IsShowMainActIconLight()
    end, Bottom_Data = function()
        local countdown = ClientProxy:ActivityCountdown()
        if countdown then
            return countdown
        end
        return nil
    end }, [8] = { key = "live_open", redDotName = "live", clickFunc = function()
        SDKMgr:RealShowLiveVideo()
    end, isShow = function()
        return (SDKMgr:IsOpenLive() and SDKMgr:GetLiveState() == CommonConst.LiveAction.Open)
    end }, [9] = { key = "live_listen", clickFunc = function()
        SDKMgr:RealShowLiveVideo()
    end, isLight = function()
        return true
    end, isShow = function()
        return (SDKMgr:IsOpenLive() and SDKMgr:GetLiveState() == CommonConst.LiveAction.Listen)
    end }, [10] = { key = "live_watching", clickFunc = function()
        SDKMgr:RealShowLiveVideo()
    end, isLight = function()
        return true
    end, isShow = function()
        return (SDKMgr:IsOpenLive() and SDKMgr:GetLiveState() == CommonConst.LiveAction.Watching)
    end }, [11] = { redDotName = "auction", key = "auction", clickFunc = function()
        UIMgr:ShowUI("UnionAuctionUI")
    end, isShow = function()
        local hvUnion = ClientProxy:CheckJoinedUnion()
        return (hvUnion and ClientProxy.unionInfo.UnionAuctionState == CommonConst.UnionAuctionState.PreLook)
    end, isLight = function()
        return true
    end }, [12] = { key = "auction_countdown", redDotName = "auction", Bottom_Data = function()
        return ClientProxy:GetUnionAuctionStartTime()
    end, clickFunc = function()
        UIMgr:ShowUI("UnionAuctionUI")
    end, isShow = function()
        local hvUnion = ClientProxy:CheckJoinedUnion()
        return (hvUnion and ClientProxy.unionInfo.UnionAuctionState == CommonConst.UnionAuctionState.OnAuction and Util.GetCurTimestamp() < ClientProxy:GetUnionAuctionStartTime())
    end, isLight = function()
        return true
    end }, [13] = { key = "auction_effect", redDotName = "auction", clickFunc = function()
        UIMgr:ShowUI("UnionAuctionUI")
    end, isShow = function()
        local hvUnion = ClientProxy:CheckJoinedUnion()
        return (hvUnion and ClientProxy.unionInfo.UnionAuctionState == CommonConst.UnionAuctionState.OnAuction and ClientProxy:GetUnionAuctionStartTime() <= Util.GetCurTimestamp())
    end }, [14] = { key = "question_paper", redDotName = "question", clickFunc = function()
        local questionData, questionList = ClientProxy:GetCurQuestionPaperData()
        if questionData == nil then
            MessageMgr:ShowMessageByName("common_is_expiration")
            return
        end
        if 2 <= #questionList then
            UIMgr:ShowUI("QuestionnaireWndUI")
        else
            ClientProxy:ClickQuestionPaperImpl(questionData)
        end
    end, isShow = function()
        local questionData, questionList = ClientProxy:GetCurQuestionPaperData()
        local isShowRedDot = false
        for v_6, v_7 in ipairs(questionList) do
            if UserData:GetPlayerInt("question_paperClickTime" .. tostring(v_7.id), -1) < 0 then
                isShowRedDot = true
                break
            end
        end
        if isShowRedDot then
            ClientRedDotMgr:SetValue("question", nil, 1)
        else
            ClientRedDotMgr:SetValue("question", nil, 0)
        end
        return questionData
    end }, [15] = { key = "night_war", clickFunc = function(uiTrans)
        UIMgr:ShowUI("CommonRuleUI", function(ui)
            ui:SetRule(game_config_mainui_activity_config.night_war.Title, ClientProxy:GetNightBattleTipDesc())
        end)
    end, Bottom_Data = function()
        return ClientProxy:GetNightBattleEndTime()
    end, isShow = function()
        return ClientProxy:IsShowNightBattleTime()
    end }, [16] = { key = "union_strategy", clickFunc = function()
        UIMgr:ShowUI("UnionStrategyTipsUI")
    end, isShow = function()
        return ClientProxy:IsUnionStrategyEffect()
    end }, [17] = { key = "knock_off_buff", Bottom_Data = function()
        return ClientProxy:GetKnockOffProtectTime()
    end, clickFunc = function(uiTrans)
        UIMgr:ShowUI("TipsUI", function(cls)
            local tipsData = { tipsType = CommonConst.TipsType.CommonInfo, commonInfo = { title = "", desc = MessageMgr:FormatMessageByName("Knock_Off_Protect_Time_Rule_Tips") }, tipsDirection = CommonConst.TipsDirection.RightDown }
            cls:InitTips(tipsData, uiTrans.transform)
        end)
    end, isShow = function()
        local nowTime = Util.GetCurTimestamp()
        local endTime = ClientProxy:GetKnockOffProtectTime()
        return nowTime < endTime
    end }, [18] = { key = "remake_weak_buff", clickFunc = function()
        UIMgr:ShowUI("RemakeWndUI")
    end, Bottom_Data = function()
        local buffId = tonumber(game_config_common_config.rebuild_weak_buff.content)
        local buff = ClientProxy:GetBuff(buffId)
        if buff then
            return buff.endTime
        end
    end, isShow = function()
        local buffId = tonumber(game_config_common_config.rebuild_weak_buff.content)
        return ClientProxy:HasBuff(buffId)
    end }, [19] = { key = "homeless_buff", clickFunc = function(uiTrans)
        UIMgr:ShowUI("TipsUI", function(cls)
            local tipsData = { tipsType = CommonConst.TipsType.CommonInfo, commonInfo = { title = "", desc = MessageMgr:FormatMessageByName("player_homeless_desc") }, tipsDirection = CommonConst.TipsDirection.RightDown }
            cls:InitTips(tipsData, uiTrans.transform)
        end)
    end, Bottom_Data = function()
        local buffId = tonumber(game_config_common_config.homeless_buff_cfg_id.content)
        local buff = ClientProxy:GetBuff(buffId)
        if buff then
            return buff.endTime
        end
    end, isShow = function()
        local buffId = tonumber(game_config_common_config.homeless_buff_cfg_id.content)
        return ClientProxy:HasBuff(buffId)
    end }, [20] = { key = "talent_skill_effect", clickFunc = function()
        UIMgr:ShowUI("RoleTalentTipsUI")
    end, Bottom_Data = function()
        local leastTime = ClientProxy:GetSkillEffectIconLeastTimeInMainUI()
        if leastTime and 0 < leastTime then
            return leastTime
        end
    end, isShow = function()
        return ClientProxy:IsShowSkillEffectIconInMainUI()
    end }, [21] = { key = "union_recruit", clickFunc = function()
        UIMgr:ShowUI("UnionMemberRecruitWndUI")
    end, isShow = function()
        local taskId = ClientProxy:GetTaskIdByFunction("RPCOnOpenUnionRecruit")
        return (FeatureFuncCheckHelper:IsUnionFuncOpen() and (taskId <= ClientProxy:GetCurGlobalTaskId() and not ClientProxy:CheckJoinedUnion()))
    end, isLight = function()
        return not ClientProxy:CheckJoinedUnion()
    end }, [22] = { key = "welfare", redDotName = "welfare", clickFunc = function()
        UIMgr:ShowUI("WelfareUI")
    end, isShow = function()
        return WelfareMgr:CheckIsMainUIShow()
    end }, [23] = { key = "cafe_community", clickFunc = function()
        local url = Util.GetUrlByKey("cafe_community_url")
        if not url then
            return
        end
        SDKMgr:OpenWebContainer(url)
    end, isShow = function()
        return OverseasHelper:GetAppPackageRegion() == OverseasHelper.AppPackageRegion.Korea and tonumber(game_config_common_config.cafe_global_task_limit.content) <= ClientProxy:GetCurGlobalTaskId()
    end }, [24] = { key = "celebration", redDotName = "celebration", clickFunc = function()
        UIMgr:ShowUI("UnionNationActivityUI")
    end, Bottom_Data = function()
        return ClientProxy:GetCelebStageEndTime(CommonConst.NationCelebrationStage.Stage4, ClientProxy.nationCelebOpenTime)
    end, isShow = function()
        return ClientProxy.nationCelebOpening
    end, isLight = function()
        local celebrationValue = ClientRedDotMgr:GetValue("celebration")
        return 0 < celebrationValue
    end }, [25] = { key = "hero_energy_recover", clickFunc = function(uiTrans)
        UIMgr:ShowUI("TipsUI", function(cls)
            local tipsData = { tipsType = CommonConst.TipsType.CommonInfo, commonInfo = { title = "", desc = MessageMgr:FormatMessageByName("hero_energy_recover_tip") }, tipsDirection = CommonConst.TipsDirection.RightDown }
            cls:InitTips(tipsData, uiTrans.transform)
        end)
    end, isShow = function()
        return ClientProxy:GetHeroEnergyRecoverStartTime() ~= nil
    end, Bottom_Data = function()
        return ClientProxy:GetHeroEnergyRecoverStartTime()
    end }, [26] = { key = "activity_season_1", redDotName = "teamPreMatch", clickFunc = function()
        UIMgr:ShowUI("SeasonMemberLockWndUI")
    end, isShow = function()
        local seasonProcessId = ClientProxy.seasonProcessId
        return not ClientProxy:CheckIsBackPlayerServer() and seasonProcessId and seasonProcessId == CommonConst.SeasonProcess.LockUnion
    end, Bottom_Data = function()
        return ClientProxy.seasonProcessEndTime
    end }, [27] = { key = "activity_season_2", redDotName = "teamPreMatch", clickFunc = function()
        UIMgr:ShowUI("SeasonRewardPreviewWndUI")
    end, isShow = function()
        local seasonProcessId = ClientProxy.seasonProcessId
        return not ClientProxy:CheckIsBackPlayerServer() and seasonProcessId and seasonProcessId == CommonConst.SeasonProcess.RewardPreview
    end, Bottom_Data = function()
        return ClientProxy.seasonProcessEndTime
    end }, [28] = { key = "activity_season_3", clickFunc = function()
        ClientProxy:RPCGetSeasonSettleInfo()
    end, isShow = function()
        if ClientProxy:CheckIsBackPlayerServer() then
            return false
        end
        local seasonProcessId = ClientProxy.seasonProcessId
        return seasonProcessId and CommonConst.SeasonProcess.RewardPreview < seasonProcessId and seasonProcessId < CommonConst.SeasonProcess.Close
    end }, [29] = { key = "activity_season_4", redDotName = "team", clickFunc = function()
        UIAgent:OpenSeasonTeamUI()
    end, isShow = function()
        local seasonProcessId = ClientProxy.seasonProcessId
        return seasonProcessId and (seasonProcessId == CommonConst.SeasonProcess.LocalCreateTeam or seasonProcessId == CommonConst.SeasonProcess.CrossCreateTeam)
    end, Bottom_Data = function()
        return ClientProxy.seasonProcessEndTime
    end }, [30] = { key = "activity_season_3_1", clickFunc = function()
        UIAgent:OpenSeasonTeamUI()
    end, isShow = function()
        local seasonProcessId = ClientProxy.seasonProcessId
        return seasonProcessId and seasonProcessId == CommonConst.SeasonProcess.Match and ClientProxy:HasSeasonTeam()
    end, Bottom_Data = function()
        return MessageMgr:FormatMessageByName("login_get_back_lost_player_matching")
    end, isLight = function()
        return true
    end }, [31] = { key = "activity_season_5_1", redDotName = "preSelectState", clickFunc = function()
        if ClientProxy:IsSeasonTeamCrossZone() then
            MessageMgr:ShowMessageByName("season_team_please_mail_result")
            return
        end
        if not ClientProxy:IsSeasonTeamCrossZone() and ScenarioSeasonManageHelper:CheckTeamRegionGroupOpen() and ClientProxy:GetRegionGroup() <= 0 then
            ClientProxy:RPCGetRegionGroupInfo(true)
            return
        end
        UIAgent:OpenPreselectStateUI()
    end, isShow = function()
        local seasonProcessId = ClientProxy.seasonProcessId
        return seasonProcessId and seasonProcessId == CommonConst.SeasonProcess.Wait
    end, isLight = function()
        return true
    end, Bottom_Data = function()
        return ClientProxy.seasonProcessEndTime
    end }, [32] = { key = "activity_season_5", redDotName = "seasonBag", clickFunc = function()
        UIMgr:ShowUI("SeasonCountDownWndUI")
    end, isShow = function()
        local seasonProcessId = ClientProxy.seasonProcessId
        return seasonProcessId and CommonConst.SeasonProcess.LocalCreateTeam <= seasonProcessId and seasonProcessId < CommonConst.SeasonProcess.Close
    end, Bottom_Data = function()
        return ClientProxy:GetNextSeasonStartTime()
    end }, [33] = { key = "season_rule", clickFunc = function()
        local scenarioId = ClientProxy:GetNextSeasonScenarioId()
        if scenarioId == 0 then
            MessageMgr:ShowMessageByName("season_next_scenario_not_find")
        else
            UIMgr:ShowUI("ScenarioOverviewUI", function(uiCls)
                uiCls:SetData(scenarioId, true, 4)
            end)
        end
    end, isShow = function()
        local seasonProcessId = ClientProxy.seasonProcessId
        if seasonProcessId and CommonConst.SeasonProcess.RewardPreview <= seasonProcessId and seasonProcessId < CommonConst.SeasonProcess.Close then
            return G_SEASON_ID == 1
        end
        return false
    end }, [34] = { key = "arena", redDotName = "arena", clickFunc = function()
        local configId = ClientProxy:GetGlobalArenaConfigId()
        if YanWuHelper:CheckCanSignUpYanWu(configId, ClientProxy:GetBornStateId()) and not ClientProxy:CheckIfArenaSignUp() then
            UIMgr:ShowUI("ArenaStartWndUI")
        else
            UIMgr:ShowUI("ArenaMainFlowUI")
        end
    end, isShow = function()
        return ClientProxy:IsArenaActShow()
    end, isLight = function()
        return ClientProxy:GetArenaActIsLight()
    end }, [35] = { key = "arena_countdown", redDotName = "arena", clickFunc = function()
        UIMgr:ShowUI("ArenaMainFlowUI")
    end, isShow = function()
        return ClientProxy:IsArenaActShow(true)
    end, Bottom_Data = function()
        return ClientProxy:GetArenaCloseCountDown()
    end, isLight = function()
        return ClientProxy:GetArenaActIsLight()
    end }, [36] = { key = "season_storage", redDotName = "seasonStorage", clickFunc = function()
        UIMgr:ShowUI("SeasonStorageUI")
        if ClientRedDotMgr:GetValue("seasonStorage") == 1 then
            ClientRedDotMgr:SetValue("seasonStorage", nil, 0)
            UserData:SetPlayerBool("seasonStorageClick" .. tostring(G_SEASON_ID), true)
        end
    end, isShow = function()
        return ClientProxy:CheckCanDoSeasonStorage()
    end, Bottom_Data = function()
        return ClientProxy:GetSeasonStorageEndTime()
    end }, [37] = { key = "season_shop", redDotName = "seasonShop", clickFunc = function()
        UIMgr:ShowUI("ManorShopUI", function(ui)
            local data = ClientProxy:GetShopDataList()
            ui:SetData(data, (ClientProxy:IsSeasonShopOpen() and CommonConst.ShopType.SeasonShop or CommonConst.ShopType.CrossSeasonShop))
        end)
        if ClientRedDotMgr:GetValue("seasonShopClick") == 1 then
            ClientRedDotMgr:SetValue("seasonShopClick", nil, 0)
            UserData:SetPlayerBool("seasonShopClick" .. tostring(G_SEASON_ID), true)
        end
    end, isShow = function()
        if ClientProxy:IsSeasonShopOpen() or ClientProxy:IsCrossSeasonShopOpen() then
        end
        return ClientProxy:IsSeasonShopOpen()
    end, Bottom_Data = function()
        local duration = (shop_shoplist[CommonConst.ShopType.SeasonShop] and shop_shoplist[CommonConst.ShopType.SeasonShop].open_condition[1][2] or 0)
        return (ClientProxy.accountCreateTime + duration)
    end }, [38] = { key = "exp_pursue_after", clickFunc = function(uiTrans)
        UIMgr:ShowUI("TipsUI", function(cls)
            local tipsData = { tipsType = CommonConst.TipsType.CommonInfo, commonInfo = { title = "", desc = MessageMgr:FormatMessageByName("exp_pursue_after_mainui_desc") }, tipsDirection = CommonConst.TipsDirection.RightDown }
            cls:InitTips(tipsData, uiTrans.transform)
        end)
    end, isShow = function()
        return ClientProxy:IfShowExpPursueAfterRatio()
    end }, [39] = { key = "union_manager_strategy", clickFunc = function()
        if WX_MINIGAME then
            local wxInfo = Util.Split(game_config_common_config.union_manager_strategy_wx_appid_path.content, ";")
            SDKMgr:OneSDK_OpenMiniProgramFromMiniProgram(wxInfo[1], wxInfo[2])
        else
            local url = Util.GetUrlByKey("union_manager_strategy_url")
            if not url then
                return
            end
            SDKMgr:OpenWebContainer(url)
        end
    end, isShow = function()
        local isShowStrategyStation = CS.GameReloginData.GetServerExtraData("IsShowStrategyStation") == "true"
        local isUnionOffice = ClientProxy:CheckIsUnionOffice(ClientProxy:GetAvatarId())
        local isOpen = Util.GetCurTimestamp() < (ClientProxy:GetOpenServerTimestamp() + (tonumber(game_config_common_config.union_manager_strategy_duration.content) * 86400))
        return (isShowStrategyStation and (isUnionOffice and (isOpen and not TT_MINIGAME)))
    end }, [40] = { key = "hero_story_preview", redDotName = "heroStoryPreview", clickFunc = function()
        UIMgr:ShowUI("HeroStoryPreviewUI", function(ui)
            local storyIds = ClientProxy:GetPreviewStoryIds()
            ui:SetStoryIds(storyIds)
        end)
        ClientProxy:SRPC_HeroStoryClickHabitsBIReport(0)
    end, isShow = function()
        return ClientProxy:GetPreviewStoryIds() ~= nil
    end }, [41] = { key = "season_introduce", redDotName = "seasonIntroduce", clickFunc = function()
        UIMgr:ShowUI("ScenarioOverviewUI")
    end, isShow = function()
        if MINIGAME then
            return false
        end
        local scenarioCfg = scenario_season_manage_scenario[G_SCENARIO_ID]
        if not scenarioCfg or scenarioCfg.introduce_id == 0 then
            return false
        end
        return (ClientProxy.accountCreateTime + tonumber(game_config_common_config.season_introduce_icon_show_time.content)) >= TimeHelper:GetCurTimestamp()
    end }, [42] = { key = "app_update", redDotName = "appUpdate", clickFunc = function()
        AppDownloadHelper:DoClickUpdateIcon()
    end, isShow = function()
        return AppDownloadHelper:IsShow()
    end, Bottom_Data = function()
        return AppDownloadHelper:GetActiveEndTime()
    end }, [43] = { key = "activity_policy", redDotName = "policy", clickFunc = function()
        UIMgr:ShowUI("PolicyMainUI")
    end, isShow = function()
        if not PolicyHelper:HasPolicy() then
            return false
        end
        if not PolicyHelper:IsUnlock() then
            return true
        end
        local curTs = Util.GetCurTimestamp()
        local nextTs = PolicyHelper:GetNextRefreshTs(curTs)
        if (nextTs - curTs) <= TimeHelper:GetDaySeconds() then
            return true
        end
        local lastTs = PolicyHelper:GetLastRefreshTs(curTs)
        local curDayZeroTs = TimeHelper:GetTodayTimestamp(curTs)
        local nextDayZeroTs = TimeHelper:GetNextDayTimestamp(curTs)
        return curDayZeroTs <= lastTs and lastTs <= nextDayZeroTs
    end, Bottom_Data = function()
        if not PolicyHelper:HasPolicy() then
            return
        end
        if not PolicyHelper:IsUnlock() then
            return PolicyHelper:GetSlotUnlockTime(1)
        end
        local curTs = Util.GetCurTimestamp()
        local nextTs = PolicyHelper:GetNextRefreshTs(curTs)
        if (nextTs - curTs) <= TimeHelper:GetDaySeconds() then
            return nextTs
        end
    end }, [44] = { key = "national_parliament", redDotName = "nationalParliament", clickFunc = function()
        ClientProxy:TryEnterNationalParliament(function()
            UIMgr:ShowUI("NationMeetingMainUI")
        end)
    end, isShow = function()
        return (ClientProxy:IsNationalParliamentPreview() or ClientProxy:IsNationalParliamentStatusOpening())
    end, isLight = function()
        return ClientProxy:IsNationalParliamentStatusChoose()
    end, Bottom_Data = function()
        if ClientProxy:IsNationalParliamentStatusOpening() or not ClientProxy:GetNationalParliamentStartOpenTime() then
        end
        return ClientProxy:IsNationalParliamentStatusOpening()
    end }, [45] = { key = "sixparty_parliament", redDotName = "sixPartyParliament", clickFunc = function()
        UserData:SetPlayerInt("SixPartyParliamentPreview", 1)
        UIMgr:ShowUI("ParliamentMainUI")
    end, isShow = function()
        return ClientProxy:IsSixPartyParliamentOpen()
    end, isLight = function()
        return ClientProxy:GetUnionId() ~= 0 and ClientProxy:GetCurSixPartyParliamentOperator() == ClientProxy:GetUnionId()
    end, Bottom_Data = function()
        return ClientProxy:GetSixPartyParliamentBottomTime()
    end }, [46] = { redDotName = "jnmjMainUI", key = "JNMJ", clickFunc = function()
        ClientProxy:OpenJNMJMainUI()
    end, isLight = function()
        local stratagemList = ClientProxy:GetJNMJStratagemList()
        if #stratagemList == 1 then
            local stratagem = stratagemList[1]
            return (stratagem and stratagem:GetLocked() == false)
        else
            return 1 < #stratagemList
        end
    end, isShow = function()
        return ClientProxy:CheckIsShowJnmjEntrance()
    end }, [47] = { key = "half_year_activity", redDotName = "halfYearActivity", clickFunc = function()
        ActivityMgr:ShowActivityByClientType(activity_ClientActivityType.HalfYearAnniversary.content)
    end, isShow = function()
        return (ActivityMgr:CheckOpenByClientType(activity_ClientActivityType.HalfYearAnniversary.content) and ClientProxy:IsGlobalSwitchOpen(common_switch_switchType.HalfYearActivityType.content))
    end }, [48] = { key = "return_guide_activity", redDotName = "returnGuideActivity", clickFunc = function()
        UIMgr:ShowUI("Activity_ReturnGuideUI", function(uiCls)
            uiCls:SetData(false)
        end)
    end, isShow = function()
        local activityId = ActivityMgr:GetActivityIdsByType(activity_ActivityType.ReturnGuide.content)[1]
        local data = ClientProxy:GetActivityData().returnGuideInfo
        return (activityId and (data and not data.ifNewServerReward))
    end }, [49] = { key = "bagua_draw", redDotName = "baguaDivination", clickFunc = function()
        UIMgr:ShowUI("TrigramMainUI")
    end, isShow = function()
        return (ClientProxy:CheckBaGuaIsUnlock() and not ClientProxy:IsTodayDivinationed())
    end }, [50] = { key = "influence", redDotName = "influence", clickFunc = function()
        if not ClientProxy.influenceTalentInit then
            ClientProxy:DRPC_InfluenceSpecial_RPCGetTalentInfo()
            return
        end
        if not ClientProxy.influenceAwardInit then
            ClientProxy:DRPC_InfluenceSpecial_RPCGetGlobalTaskRewardList()
            return
        end
        UIMgr:ShowUI("InfluenceMainUI")
    end, isShow = function()
        return Util.IsOpenInfluenceTalent()
    end, isLight = function()
        return ClientProxy:IsTalentCanUseRemained()
    end }, [51] = { key = "custom_hero", redDotName = "customHeroMain", clickFunc = function()
        local info = ClientProxy:GetCustomHeroInfo()
        if info and info.heroId and 0 < info.heroId then
            UIMgr:ShowUI("CustomHeroMainUI")
        else
            UIMgr:ShowUI("CustomHeroStartUI")
        end
    end, isShow = function()
        return CustomHeroHelper:IsOpen()
    end }, [52] = { key = "activity_anniversary_main", redDotName = "activity_anniversary_main_redDot", clickFunc = function()
        local ActivityAnniversaryUtils = require("Activity.ActivityAnniversary.ActivityAnniversaryUtils")
        UserData:SetBool(ActivityAnniversaryUtils.SaveIsEnterAnniversaryKey, true)
        ActivityAnniversaryUtils.GenerateAnniversaryRedDotRelation()
        ActivityAnniversaryUtils.OnEnterAnniversaryMain()
    end, isShow = function()
        local ActivityAnniversaryUtils = require("Activity.ActivityAnniversary.ActivityAnniversaryUtils")
        return ActivityAnniversaryUtils.CheckAnniversaryMainOpen()
    end, isLight = function()
        return true
    end }, [53] = { key = "huofeng_activity", redDotName = "activity_huofeng_main_redDot", clickFunc = function()
        ActivityMgr:ShowActivityByClientType(activity_ClientActivityType.HuofengMain.content)
    end, isShow = function()
        local ActivityHuofengUtils = require("Activity.ActivityHuofeng.ActivityHuofengUtils")
        return ActivityHuofengUtils.CheckHuofengMainOpen()
    end, isLight = function()
        local ActivityHuofengUtils = require("Activity.ActivityHuofeng.ActivityHuofengUtils")
        return ActivityHuofengUtils.IsShowLightAnim()
    end }, [54] = { key = "activity_antiquities", redDotName = "activity_antiquities_main_redDot", clickFunc = function()
        ActivityMgr:ShowActivityByClientType(activity_ClientActivityType.Antiquities.content)
    end, isShow = function()
        return ActivityMgr:CheckOpenByClientType(activity_ClientActivityType.Antiquities.content)
    end, isLight = function()
        local startTime, endTime = ActivityMgr:GetActivityTimeByClientType(activity_ClientActivityType.Antiquities.content)
        local curTime = TimeHelper:GetCurTimestamp()
        return (Util.CheckTimestampIsSameDay(curTime, startTime) or Util.CheckTimestampIsSameDay(curTime, (endTime - 1)))
    end, Bottom_Data = function()
        local _, endTime = ActivityMgr:GetActivityTimeByClientType(activity_ClientActivityType.Antiquities.content)
        if TimeHelper:GetDaySeconds() < (endTime - TimeHelper:GetCurTimestamp()) then
            return nil
        else
            return endTime
        end
    end }, [55] = { key = "activity_antiquities", redDotName = "activity_antiquities_main_redDot", clickFunc = function()
        ActivityMgr:ShowActivityByClientType(activity_ClientActivityType.Antiquities_Permanent.content)
    end, isShow = function()
        return ActivityMgr:CheckOpenByClientType(activity_ClientActivityType.Antiquities_Permanent.content)
    end, isLight = function()
        local startTime, endTime = ActivityMgr:GetActivityTimeByClientType(activity_ClientActivityType.Antiquities_Permanent.content)
        local curTime = TimeHelper:GetCurTimestamp()
        return (Util.CheckTimestampIsSameDay(curTime, startTime) or Util.CheckTimestampIsSameDay(curTime, (endTime - 1)))
    end, Bottom_Data = function()
        local _, endTime = ActivityMgr:GetActivityTimeByClientType(activity_ClientActivityType.Antiquities_Permanent.content)
        if TimeHelper:GetDaySeconds() < (endTime - TimeHelper:GetCurTimestamp()) then
            return nil
        else
            return endTime
        end
    end }, [56] = { key = "activity_nationalday26_lottery", redDotName = "activity_nationalday26_lottery_main_redDot", clickFunc = function()
        ActivityMgr:ShowActivityByClientType(activity_ClientActivityType.NationalDay26Lottery.content)
    end, isShow = function()
        return ActivityMgr:CheckOpenByClientType(activity_ClientActivityType.NationalDay26Lottery.content)
    end, isLight = function()
        return true
    end, Bottom_Data = function()
        local activityId = ClientProxy:GetActivityIDByClientActivityType(activity_ClientActivityType.NationalDay26Lottery.content)
        if not activityId then
            return nil
        end
        local _, endTime = ActivityMgr:GetActivityTime(activityId)
        local activityInfo = activity_info[activityId]
        local realEndTime = (endTime + activityInfo.end_time[2])
        if TimeHelper:GetDaySeconds() < (realEndTime - TimeHelper:GetCurTimestamp()) then
            return nil
        else
            return realEndTime
        end
    end }, [57] = { key = "activity_laborday26_lottery", redDotName = "activity_laborday26_lottery_main_redDot", clickFunc = function()
        if ActivityMgr:CheckOpenByClientType(activity_ClientActivityType.NationalDay26LotteryReturn.content) then
            ActivityMgr:ShowActivityByClientType(activity_ClientActivityType.NationalDay26LotteryReturn.content)
            return
        end
        ActivityMgr:ShowActivityByClientType(activity_ClientActivityType.LaborDay26Lottery.content)
    end, isShow = function()
        return (ActivityMgr:CheckOpenByClientType(activity_ClientActivityType.LaborDay26Lottery.content) or ActivityMgr:CheckOpenByClientType(activity_ClientActivityType.NationalDay26LotteryReturn.content))
    end, isLight = function()
        return true
    end, Bottom_Data = function()
        local activityId = (ClientProxy:GetActivityIDByClientActivityType(activity_ClientActivityType.NationalDay26LotteryReturn.content) or ClientProxy:GetActivityIDByClientActivityType(activity_ClientActivityType.LaborDay26Lottery.content))
        if not activityId then
            return nil
        end
        local _, endTime = ActivityMgr:GetActivityTime(activityId)
        local activityInfo = activity_info[activityId]
        local realEndTime = (endTime + activityInfo.end_time[2])
        if TimeHelper:GetDaySeconds() < (realEndTime - TimeHelper:GetCurTimestamp()) then
            return nil
        else
            return realEndTime
        end
    end }, [58] = { key = "activity_laborday26_return_lottery", redDotName = "activity_laborday26_return_lottery_main_redDot", clickFunc = function()
        ActivityMgr:ShowActivityByClientType(activity_ClientActivityType.LaborDay26LotteryReturn.content)
    end, isShow = function()
        return ActivityMgr:CheckOpenByClientType(activity_ClientActivityType.LaborDay26LotteryReturn.content)
    end, isLight = function()
        return true
    end, Bottom_Data = function()
        local activityId = ClientProxy:GetActivityIDByClientActivityType(activity_ClientActivityType.LaborDay26LotteryReturn.content)
        if not activityId then
            return nil
        end
        local _, endTime = ActivityMgr:GetActivityTime(activityId)
        local activityInfo = activity_info[activityId]
        local realEndTime = (endTime + activityInfo.end_time[2])
        if TimeHelper:GetDaySeconds() < (realEndTime - TimeHelper:GetCurTimestamp()) then
            return nil
        else
            return realEndTime
        end
    end }, [59] = { redDotName = "activity_linlang_main_redDot", key = "linlang_activity", clickFunc = function()
        ActivityMgr:ShowActivityByClientType(activity_ClientActivityType.LinlangActivityMain.content)
        SDKMgr:OneSDK_TrackEvent("game_pageview.api", "", "", rapidJson.encode({ page_id = 1 }))
    end, isShow = function()
        return (ClientProxy:IsGlobalSwitchOpen(common_switch_switchType.GoldJadeMain.content) and ActivityMgr:CheckOpenByClientType(activity_ClientActivityType.LinlangActivityMain.content))
    end, isLight = function()
        return ActivityMgr:CheckOpenByClientType(activity_ClientActivityType.LinlangActivityMain.content)
    end }, [60] = { key = "activity_community", redDotName = "activity_community_main_redDot", clickFunc = function()
        ClientProxy:JumpToCommunityWeChatMiniProgram()
    end, isShow = function()
        return ClientProxy:CheckShowCommunityWeChat()
    end }, [61] = { key = "world_history", redDotName = "worldHistory", clickFunc = function()
        UIMgr:ShowUI("WorldHistoryUI")
    end, isShow = function()
        return ClientProxy:IsOpenCommonLegend()
    end }, [62] = { key = "PeoplesKillDong", redDotName = "PeoplesKillDongRedDot", clickFunc = function()
        if ClientProxy:IsOpenNewS1Main() then
            ClientProxy:OpenS1MainUIHandle()
        else
            ClientProxy:OpenS13MainUIHandle()
        end
    end, isShow = function()
        return (ClientProxy:IsOpenPeoplesKillsDong() or ClientProxy:IsOpenNewS1Main())
    end }, [63] = { key = "RedCliffs", redDotName = "redCliffs", clickFunc = function()
        ClientProxy:OpenRedCliffsMainUIHandle()
    end, isShow = function()
        return ScenarioSeasonManageHelper:CheckFuncOpenInScenario("RedCliffsBattle")
    end }, [64] = { key = "pre_season_settle_done_time", clickFunc = function()
        UIUtil:ShowMapBattleFieldUI()
        UserData:SetPlayerBool("MainUI_Pre_Settle_Click", true)
        GameEvent:Fire(GameEvent.ON_ACTIVITY_UI_REFRESH)
    end, isShow = function()
        if ScenarioSeasonManageHelper:GetSettleRewardRuleId() == CommonConst.SeasonSettleRewardType.DependOnFactionCenterCity and not SeasonProcessConfigHelper:IsPreSeasonSpecialSettle() and not ClientProxy:CheckPreSeasonDone() then
            local doneTime = SeasonProcessConfigHelper:GetPreSeasonSettleTs()
            local config = (tonumber(season_process_season_config.pre_season_settle_icon_time.content) or 0)
            local delta = (doneTime - TimeHelper:GetCurTimestamp())
            if 0 < config and 0 < delta and delta <= config then
                return true
            end
        end
        return false
    end, Bottom_Data = function()
        return SeasonProcessConfigHelper:GetPreSeasonSettleTs()
    end, isLight = function()
        return not (UserData:GetPlayerBool("MainUI_Pre_Settle_Click", false))
    end }, [65] = { key = "mg_card_bundle", redDotName = "mg_card_bundle", clickFunc = function()
        UIMgr:ShowUI("Activity_MiniGameCardBundleUI")
    end, isShow = function()
        local openCheck = ClientProxy:IsCardBundleOpen()
        local needShow = ClientProxy:HasRemainedCardBundleOrRecharge()
        -- [if not openCheck then goto pc_30 end]
        -- [if not needShow then goto pc_30 end]
        if ScenarioSeasonManageHelper:CheckFuncOpenInScenario("mixed_server_mode") or WxMiniGameModeHelper:CheckWxMiniGameModeOpen() then
        end
        return ScenarioSeasonManageHelper:CheckFuncOpenInScenario("mixed_server_mode")
    end }, [66] = { key = "changsha", redDotName = "shTower", clickFunc = function()
        UIMgr:ShowUI("W7_MiniTower_MainUI")
    end, isShow = function()
        return ClientProxy:IsSHTowerFunctionOpen()
    end, isLight = function()
        return 0 < ClientRedDotMgr:GetValue("shTower")
    end }, [67] = { key = "command_platform_buff", clickFunc = function()
        UIMgr:ShowUI("CommandPlatformBuffListWndUI")
    end, isShow = function()
        return CommandPlatformUtil.CheckShowMainUIEnterCommandBuff()
    end }, [68] = { key = "pve_crusade", redDotName = "pve_crusade_select_personal_buff", clickFunc = function()
        ClientProxy:TryShowPVECrusadeMainUI()
    end, isShow = function()
        return ClientProxy:CheckPVECrusadeShowMainUIBtn()
    end, Bottom_Data = function()
        local isShow, appointTime = ClientProxy:CheckPVECrusadeShowMainUIBtn()
        if isShow and appointTime and TimeHelper:GetCurTimestamp() < appointTime then
            return appointTime
        end
        return nil
    end, isLight = function()
        return true
    end }, [69] = { redDotName = "tower_defense_endless_complete", key = "tower_defence", clickFunc = function()
        local TowerDefenseEndlessUnreadKey = "TowerDefenseEndlessCompleteUnread"
        local mgr = ClientProxy:GetTowerDefenseMgr()
        if mgr:IsEndlessRunning() then
            UIMgr:ShowUI("TowerDefence_BattleUI")
        else
            if UserData:GetPlayerBool(TowerDefenseEndlessUnreadKey, false) then
                UserData:SetPlayerBool(TowerDefenseEndlessUnreadKey, false)
                ClientRedDotMgr:RefreshTowerDefenseRedDot()
                GameEvent:Fire(GameEvent.ON_ACTIVITY_UI_REFRESH)
                UIMgr:ShowUI("TowerDefence_BattleResultUI", function(ui)
                    ui:SetData({ lastRecord = mgr:GetLastRecord(), reward = mgr:TakePendingEndlessReward() })
                end)
                return
            end
            UIMgr:ShowUI("TowerDefence_BattleUI")
            return
        end
    end, isShow = function()
        local TowerDefenseEndlessUnreadKey = "TowerDefenseEndlessCompleteUnread"
        local mgr = ClientProxy:GetTowerDefenseMgr()
        return (ClientProxy:IsTowerDefenseOpen() and (mgr:IsEndlessRunning() or UserData:GetPlayerBool(TowerDefenseEndlessUnreadKey, false)))
    end, isLight = function()
        return ClientProxy:GetTowerDefenseMgr():IsEndlessRunning()
    end }, [70] = { key = "back_player", redDotName = "backplayer", clickFunc = function()
        UIMgr:ShowUI("SeasonReturnIntroduceMixUI")
    end, isShow = function()
        return ClientProxy:CheckIsBackPlayerServer()
    end, isLight = function()
        return (ClientProxy:CheckHasNewServer() or ClientProxy:CheckHasReturnServer())
    end }, [71] = { key = "struggle", keyFunc = function()
        return AreaChooseUIHelper:GetMainEntryConfigKey(AreaChooseUIHelper.MainEntryType.Normal)
    end, clickFunc = function()
        AreaChooseUIHelper:OpenMainEntry()
    end, ["redDotNameFunc"] = function()
        return AreaChooseUIHelper:GetMainEntryRedDotName()
    end, isShow = function()
        return AreaChooseUIHelper:GetMainEntryType() == AreaChooseUIHelper.MainEntryType.Normal
    end, Bottom_Data = function()
        return AreaChooseUIHelper:GetMainEntryBottomData(AreaChooseUIHelper.MainEntryType.Normal)
    end, isLight = function()
        return AreaChooseUIHelper:IsMainEntryLight()
    end }, [72] = { key = "struggle_2", keyFunc = function()
        return AreaChooseUIHelper:GetMainEntryConfigKey(AreaChooseUIHelper.MainEntryType.Countdown)
    end, clickFunc = function()
        AreaChooseUIHelper:OpenMainEntry()
    end, ["redDotNameFunc"] = function()
        return AreaChooseUIHelper:GetMainEntryRedDotName()
    end, isShow = function()
        return AreaChooseUIHelper:GetMainEntryType() == AreaChooseUIHelper.MainEntryType.Countdown
    end, Bottom_Data = function()
        return AreaChooseUIHelper:GetMainEntryBottomData(AreaChooseUIHelper.MainEntryType.Countdown)
    end, isLight = function()
        return AreaChooseUIHelper:IsMainEntryLight()
    end }, [73] = { key = "faction_select_brawl", redDotName = "factionSelect", clickFunc = function()
        UIMgr:ShowUI("FactionAssignmentUI")
    end, isShow = function()
        return ClientProxy:IsFactionSelectShowMainUIBrawlIcon()
    end }, [74] = { key = "faction_select", redDotName = "factionSelect", clickFunc = function()
        UIMgr:ShowUI("FactionAssignmentUI")
    end, isShow = function()
        return ClientProxy:IsFactionSelectShowMainUISelectIcon()
    end, isLight = function()
        r0, r1, r2 = ClientProxy:IsFactionSelectShowMainUISelectIcon()
        return r2
    end, Bottom_Data = function()
        local _, time = ClientProxy:IsFactionSelectShowMainUISelectIcon()
        if time and 0 < time then
            -- [unhandled ISTC A=2 B=0 C=1 D=1]
        else
        end
        return ClientProxy
    end }, [75] = { key = "team_combat_struggle", redDotName = "dualMerit_teamCombat_result", clickFunc = function()
        UIMgr:ShowUI("TeamCombatStruggleUI")
        UserData:SetPlayerBool("DualMerit_CheckTeamCombatResult", true)
        ClientProxy:DualMeritRefreshRedDot()
    end, isShow = function()
        if not DualMeritHelper:IsOpen() then
            return false
        end
        local node1 = TimeLineHelper:GetNextNodeByType(0, TimeLineHelper.NodeType.StartTeamCombatAdd)
        local node2 = TimeLineHelper:GetNextNodeByType(0, TimeLineHelper.NodeType.StartStrategySubmission)
        local currentId = ClientProxy:GetCurrentTimeLineId()
        return node1 <= currentId and currentId < node2
    end, isLight = function()
        return true
    end }, [76] = { key = "dual_merit", redDotName = "dualMerit", clickFunc = function()
        ClientProxy:DualMeritStrategyDoEntry()
    end, isShow = function()
        return ClientProxy:DualMeritStrategyIsShowEntry()
    end, isLight = function()
        return true
    end }, [77] = { key = "dual_merit_select_region", redDotName = "dualMeritSR", clickFunc = function()
        ClientProxy:DualMeritSRDoEntry()
    end, isShow = function()
        return ClientProxy:DualMeritSRIsShowEntry()
    end, isLight = function()
        return true
    end }, [78] = { key = "dual_merit_melee", redDotName = "dualMeritMelee", clickFunc = function()
        ClientProxy:DualMeritMeleeDoEntry()
    end, isShow = function()
        return ClientProxy:DualMeritMeleeIsShowEntry()
    end, Bottom_Data = function()
        return ClientProxy:DualMeritMeleeGetMainUIStateTxt()
    end }, [79] = { key = "twoStratsRivalry", redDotName = "twoStratsRivalry", clickFunc = function()
        UIMgr:ShowUI("WarRoomUI")
    end, isShow = function()
        return ClientProxy:IsOpenTwoStratsRivalry()
    end }, [80] = { key = "official_seal", redDotName = "officialSeal", clickFunc = function()
        if not ClientProxy.hadReceivedOfficialSealInfo then
            ClientProxy:DRPC_OfficialSeal_GetBaseInfo()
            MessageMgr:ShowMessageByName("LoadingUI_tips_4")
        else
            if ClientProxy:GetOfficalLineType() ~= CommonConst.OFFICIAL_LINE_TYPE.None then
                UIMgr:ShowUI("ConquerMainUI")
            else
                UIMgr:ShowUI("ConquerChooseUI")
            end
        end
    end, isShow = function()
        return ClientProxy:IsOfficialSealSystemOpen()
    end }, [81] = { key = "gold_recycle", redDotName = "goldRecycle", clickFunc = function()
        if not ActivityMgr:CheckPowerLimitByActivityID(CommonConst.ActivityID.GoldRecycle) then
            local curLimit, historyLimit = ActivityMgr:GetPowerLimitByActivityID(CommonConst.ActivityID.GoldRecycle)
            if ClientProxy:GetHistoryMaxPower() < historyLimit then
                MessageMgr:ShowMessageByName("activity_gold_recycle_history_power_not_enough", { power = historyLimit })
            else
                MessageMgr:ShowMessageByName("activity_gold_recycle_cur_power_not_enough", { power = curLimit })
            end
            return
        end
        ActivityMgr:ShowActivityByType(activity_ActivityType.GoldRecycle.content)
    end, isShow = function()
        local switch1 = ClientProxy:IsGlobalSwitchOpen(common_switch_switchType.GoldRecycle_Lottery.content)
        local switch2 = ClientProxy:IsGlobalSwitchOpen(common_switch_switchType.GoldRecycle_Settle.content)
        if not switch1 or not switch2 then
            return false
        end
        return ActivityMgr:CheckOpenByActivityType(activity_ActivityType.GoldRecycle.content)
    end, Bottom_Data = function()
        local targetHour = tonumber(activity_gold_recycle.settlement_time.content)
        local beforeMins = tonumber(activity_gold_recycle.stop_time.content)
        local nextSettleTime = (TimeHelper:GetCurDayTargetHour(targetHour) + (TimeHelper:GetMinuteSeconds() * beforeMins))
        local timeDelta = (nextSettleTime - TimeHelper:GetCurTimestamp())
        if 0 < timeDelta and timeDelta <= 3600 then
            return nextSettleTime
        end
        return nil
    end }, [82] = { key = "militart_governance", redDotName = "military_governance", clickFunc = function()
        UIMgr:ShowUI("RuleArmyEntryUI")
    end, isShow = function()
        return ScenarioSeasonManageHelper:CheckFuncOpenInScenario("military_governance")
    end }, [83] = { key = "militart_governance_buff", clickFunc = function()
        UIMgr:ShowUI("RuleStrategyBuffListWndUI")
    end, isShow = function()
        if not ScenarioSeasonManageHelper:CheckFuncOpenInScenario("military_governance") then
            return false
        end
        local MilitaryGovernanceUtil = require("UI.Utils.MilitaryGovernance.MilitaryGovernanceUtil")
        local buffList = MilitaryGovernanceUtil.GetBuffList()
        return 0 < #buffList
    end }, [84] = { key = "s2_preview_live", clickFunc = function()
        local params = Util.Split(game_config_common_config.s2_preview_live_params.content, ";")
        if not params or not params[3] then
            return
        end
        local url = Util.GetUrlByKey(params[3])
        if not url then
            return
        end
        SDKMgr:OpenWebContainer(url)
    end, Bottom_Data = function()
        local params = Util.Split(game_config_common_config.s2_preview_live_params.content, ";")
        if not params or not params[2] or not tonumber(params[2]) then
        end
        return r1
    end, isShow = function()
        if game_config_common_config.s2_preview_live_params.content == nil or game_config_common_config.s2_preview_live_params.content == "" then
            return false
        end
        local params = Util.Split(game_config_common_config.s2_preview_live_params.content, ";")
        if not params or #params < 3 then
            return false
        end
        local curTime = Util.GetCurTimestamp()
        local endTime = (tonumber(params[2]) or 0)
        return (tonumber(params[1]) or 0) <= curTime and curTime <= endTime
    end }, [85] = { key = "s2_preview_web", clickFunc = function()
        local params = Util.Split(game_config_common_config.s2_preview_web_params.content, ";")
        if not params or not params[3] then
            return
        end
        local url = Util.GetUrlByKey(params[3])
        if not url then
            return
        end
        SDKMgr:OpenWebContainer(url)
    end, Bottom_Data = function()
        local params = Util.Split(game_config_common_config.s2_preview_web_params.content, ";")
        if not params or not params[2] or not tonumber(params[2]) then
        end
        return r1
    end, isShow = function()
        if game_config_common_config.s2_preview_web_params.content == nil or game_config_common_config.s2_preview_web_params.content == "" then
            return false
        end
        local params = Util.Split(game_config_common_config.s2_preview_web_params.content, ";")
        if not params or #params < 3 then
            return false
        end
        local curTime = Util.GetCurTimestamp()
        local endTime = (tonumber(params[2]) or 0)
        return (tonumber(params[1]) or 0) <= curTime and curTime <= endTime
    end }, [86] = { key = "one_link_web", redDotName = "oneLinkWeb", clickFunc = function()
        local params = Util.Split(game_config_common_config.one_link_web_params.content, ";")
        if not params or not params[3] then
            return
        end
        local redDotVersion = tonumber((params[4] or 0))
        UserData:SetPlayerBool("oneLinkWebRedDot" .. redDotVersion, false)
        ClientRedDotMgr:SetValueBool("oneLinkWeb", nil, false)
        local url = Util.GetUrlByKey(params[3])
        if not url then
            return
        end
        SDKMgr:OpenWebContainer(url)
    end, isShow = function()
        if not ClientProxy:IsGlobalSwitchOpen(common_switch_switchType.OneLinkWeb.content) then
            return false
        end
        if game_config_common_config.one_link_web_params.content == nil or game_config_common_config.one_link_web_params.content == "" then
            return false
        end
        local params = Util.Split(game_config_common_config.one_link_web_params.content, ";")
        if not params or #params < 3 then
            return false
        end
        local curTime = Util.GetCurTimestamp()
        local endTime = (tonumber(params[2]) or 0)
        if (tonumber(params[1]) or 0) > curTime or curTime > endTime then
            return false
        end
        local redDotVersion = tonumber((params[4] or 0))
        local showRedDot = UserData:GetPlayerBool("oneLinkWebRedDot" .. redDotVersion, true)
        ClientRedDotMgr:SetValueBool("oneLinkWeb", nil, showRedDot)
        return true
    end }, [87] = { key = "gongpushanhe", redDotName = "GongPuShanHeRedDot", clickFunc = function()
        local clientType = activity_ClientActivityType.ObtGongpushanheLottery.content
        local activityId = ClientProxy:GetActivityIDByClientActivityType(clientType)
        if activityId then
            UserData:SetPlayerBool("GongPuShanHeRedDot" .. activityId, false)
            ClientRedDotMgr:SetValueBool("GongPuShanHeRedDot", { "firstFree", [1] = activityId }, false)
            ActivityMgr:ShowActivityByClientType(clientType)
        end
    end, isShow = function()
        return (OVERSEAS and ActivityMgr:CheckOpenByClientType(activity_ClientActivityType.ObtGongpushanheLottery.content) or false)
    end }, [88] = { key = "gvg_entry", redDotName = "main_gvg_entry", clickFunc = function()
        ClientProxy:OpenGVGMainFlowUI()
    end, isShow = function()
        return ClientProxy:IsGVGShow()
    end, isLight = function()
        return (GVGHelper:GetMainFlowStage() == GVGHelper.StageType.Battle and not GVGHelper:IsInGVGWatchMode())
    end, Bottom_Data = function()
        local showTime = (GVGHelper:GetMainFlowStage() == GVGHelper.StageType.Prepare and not GVGHelper:IsInGVGWatchMode())
        if showTime then
            local startTime = ClientProxy:GetGVGSignBattleStartTime()
            if startTime and 0 < startTime and (startTime - TimeHelper:GetCurTimestamp()) <= TimeHelper:GetDaySeconds() then
                return startTime
            end
        end
        return nil
    end }, [89] = { key = "gvg_competition_training_entry", redDotName = "gvg_major_training_battle_set", clickFunc = function()
        ClientProxy:OpenGVGCompetitionTrainingFlowUI()
    end, Bottom_Data = function()
        return ClientProxy:GetGVGMajorTrainingEntryCountdownEndTime()
    end, isShow = function()
        return ClientProxy:IsShowGVGMajorTrainingEntry()
    end, isLight = function()
        return ClientProxy:IsMyMajorTrainingMatchRunning()
    end }, [90] = { redDotName = "gvg_competition_entry", key = "gvg_competition_entry", clickFunc = function()
        ClientProxy:OpenGVGCompetitionMainFlowUI()
    end, isShow = function()
        return (not ClientProxy:IsShowGVGMajorTrainingEntry() and (ClientProxy:IsShowGVGCompetitionEntry() and GVGMajorHelper:IsInEntryShowStage()))
    end, isLight = function()
        return GVGMajorHelper:IsInLightShowStage()
    end }, [91] = { key = "gvg_in_room_shop", redDotName = "gvg_in_room_shop", clickFunc = function()
        UIMgr:ShowUI("ManorShopUI", function(ui)
            ui:SetMultiType({ [1] = CommonConst.ShopType.GVGInRoomShop, [2] = CommonConst.ShopType.ScrollShop })
            ui:SetSpecifiedTopBar({ "feat" }, MessageMgr:FormatMessageByName("gvg_in_room_shop_top_bar_title"))
        end)
    end, isShow = function()
        return (GVGHelper:IsInGVGMode() and not GVGHelper:IsInGVGWatchMode())
    end }, [92] = { key = "union_strategy_in_gvg", clickFunc = function()
        UIMgr:ShowUI("UnionStrategyInGVGModeUI", function(ui)
            ui:SetToggleType(1)
        end)
    end, isShow = function()
        return (GVGHelper:IsInGVGMode() and not GVGHelper:IsInGVGWatchMode())
    end, Bottom_Data = function()
        return ClientProxy:GetMinUnionStrategyEndTime()
    end }, [93] = { key = "feature_entry_in_gvg", clickFunc = function()
        ClientProxy:OpenGVGBattleSetUI()
    end, isShow = function()
        return (GVGHelper:IsInGVGMode() and not GVGHelper:IsInGVGWatchMode())
    end }, [94] = { key = "gvg_rule", clickFunc = function()
        UIMgr:ShowUI("CampWarIntroductionWndUI")
    end, isShow = function()
        return GVGHelper:IsInGVGMode()
    end }, [95] = { key = "activity_dy_slider", redDotName = "activity_dy_slider", clickFunc = function()
        ActivityMgr:ShowActivityByID(CommonConst.ActivityID.DY_Slider)
    end, isShow = function()
        return ActivityMgr:IsDYSideBarActivityShow()
    end }, [96] = { key = "dy_game_club", redDotName = "activity_dy_game_club", clickFunc = function()
        local openTTGameStation = function()
            local info = Util.Split(game_config_common_config.dyClub_appId_path.content, ";")
            local appId = info[1]
            local path = info[2]
            SDKMgr:OneSDK_OpenMiniProgramFromMiniProgram(appId, path)
        end
        if ActivityMgr:CheckOpenByActivityID(CommonConst.ActivityID.TTGameStation) then
            local data = ClientProxy:GetActivityData().ttGameStation
            if data and data.rewardClaimed then
                openTTGameStation()
            else
                ActivityMgr:ShowActivityByID(CommonConst.ActivityID.TTGameStation)
            end
        else
            openTTGameStation()
        end
    end, isShow = function()
        return TT_MINIGAME == true
    end }, [97] = { key = "activity_number_winning_lottery", clickFunc = function()
        ActivityHelper:ShowNumberWinningLottery(true)
    end, isShow = function()
        return ActivityHelper:CheckNumberWinningLottery()
    end, Bottom_Data = function()
        return ActivityHelper:GetNumberWinningLotteryDrawEndTime()
    end }, [98] = { key = "talented_people", redDotName = "talented_people", clickFunc = function()
        UIMgr:ShowUI("VirtuousTalentMainUI")
    end, isShow = function()
        return ClientProxy:IsTalentedPeopleSystemOpen()
    end }, [99] = { key = "activity_shangjin", redDotName = "activity_shangjin_redDot", clickFunc = function()
        ActivityMgr:ShowActivityByClientType(activity_ClientActivityType.ShangJin.content)
    end, isShow = function()
        return ActivityMgr:CheckOpenByClientType(activity_ClientActivityType.ShangJin.content)
    end }, [100] = { key = "official_live", clickFunc = function()
        local params = Util.Split(game_config_common_config.official_live_params.content, ";")
        if not params or not params[3] then
            return
        end
        local url = Util.GetUrlByKey(params[3])
        if not url then
            return
        end
        SDKMgr:OpenWebContainer(url)
    end, Bottom_Data = function()
        local params = Util.Split(game_config_common_config.official_live_params.content, ";")
        if not params or not params[2] or not tonumber(params[2]) then
        end
        return r1
    end, isShow = function()
        if game_config_common_config.official_live_params.content == nil or game_config_common_config.official_live_params.content == "" then
            return false
        end
        local params = Util.Split(game_config_common_config.official_live_params.content, ";")
        if not params or #params < 3 then
            return false
        end
        local curTime = Util.GetCurTimestamp()
        local endTime = (tonumber(params[2]) or 0)
        return (tonumber(params[1]) or 0) <= curTime and curTime <= endTime
    end }, [101] = { key = "tianjibox_skill_show", redDotName = "tianjiBoxAbility", clickFunc = function()
        ClientProxy:ShowRunningTianjiBoxUI()
    end, isShow = function()
        local isOpen = ClientProxy:IsTianjiBoxSystemOpen()
        if isOpen then
            local tianjiData = ClientProxy:GetTianjiBoxAbilityShowList()
            return (tianjiData and 0 < #tianjiData)
        end
        return false
    end }, [102] = { key = "WuhouYiCe", redDotName = "wuhouYiCe", clickFunc = function()
        UIMgr:ShowUI("MechanismBoxMainUI")
    end, isShow = function()
        return ClientProxy:IsTianjiBoxSystemOpen()
    end }, [103] = { key = "NanHuaHuanJu", redDotName = "NanHuaHuanJu", clickFunc = function()
        UIMgr:ShowUI("ChessWithinArtMainUI")
    end, isShow = function()
        return ScenarioSeasonManageHelper:CheckFuncOpenInScenario("chess_within_paint")
    end }, [104] = { key = "balatro_personal_ability_buff", clickFunc = function()
        UIMgr:ShowUI("BuffListWndUI", function(ui)
            ui:SetData({ refreshOnExpire = true, titleTxt = MessageMgr:FormatMessageByName("BalatroAbilityUI_top_title"), emptyTxt = MessageMgr:FormatMessageByName("BalatroAbilityUI_buff_empty"), dataList = PersonalAbilityHelper.GetBalatroBuffRenderDataList(), refreshDataFunc = PersonalAbilityHelper.GetBalatroBuffRenderDataList })
        end)
    end, isShow = function()
        if not PersonalAbilityHelper.IsBalatroPersonalAbilityOpen() then
            return false
        end
        return not table.IsEmpty(PersonalAbilityHelper.GetBalatroBuffRenderDataList())
    end }, [105] = { key = "kr_lottery", redDotName = "kr_lottery", clickFunc = function()
        ActivityMgr:ShowActivityByClientType(activity_ClientActivityType.KrLottery.content)
    end, isShow = function()
        return ActivityMgr:CheckOpenByClientType(activity_ClientActivityType.KrLottery.content)
    end } }
    if activity_info then
        for v_4, v_5 in pairs(activity_info) do
            local mainUIConfig = game_config_mainui_activity_config[v_5["main_module_text"]]
            if mainUIConfig then
                local countDownType = CommonConst["MainActivityCountDownType"]["None"]
                if v_5["last_time"] then
                    if v_5["begin_show_in_main"] and 0 < v_5["begin_show_in_main"][1] then
                        countDownType = CommonConst["MainActivityCountDownType"]["NearEnd"]
                    else
                        countDownType = CommonConst["MainActivityCountDownType"]["Normal"]
                    end
                end
                local data = { redDotName = "root", ["key"] = v_5["main_module_text"], ["activityId"] = v_5["ID"], clickFunc = function()
                    ActivityMgr:ShowActivityByMainUI(info.type, nil, nil, info.ID)
                end, isShow = function()
                    local startTime, endTime = ActivityMgr:GetActivityTime(info.ID)
                    local realEndTime = endTime
                    if info.end_time[1] == CommonConst.ActivityBeginTimeType.AfterServerBegin then
                        realEndTime = (realEndTime + info.end_time[2])
                    end
                    return (ActivityMgr:CheckOpenByActivityID(info.ID) and (PermanentSkinShopHelper.IsMainEntranceOpen(info.ID) and countDownType == CommonConst.MainActivityCountDownType.None or countDownType == CommonConst.MainActivityCountDownType.NearEnd and (Util.GetCurTimestamp() < (startTime + info.begin_show_in_main[2]) or endTime <= Util.GetCurTimestamp() and Util.GetCurTimestamp() < realEndTime)))
                end, isLight = function()
                    if mainUIConfig.is_light_enable ~= 1 then
                        return false
                    end
                    return ActivityMgr:CheckActivityIsLight(info.ID)
                end, ["redDotNodes"] = { [1] = "activity_" .. v_5["ID"] } }
                table["insert"](MainUIData.activityDataList, data)
                if countDownType ~= CommonConst["MainActivityCountDownType"]["None"] then
                    data = table["DeepCopy"](data)
                    if countDownType == CommonConst["MainActivityCountDownType"]["NearEnd"] then
                        data["key"] = data["key"] .. "_near_end"
                    end
                    data.isShow = function()
                        local startTime, endTime = ActivityMgr:GetActivityTime(info.ID)
                        return (ActivityMgr:CheckOpenByActivityID(info.ID) and (PermanentSkinShopHelper.IsMainEntranceOpen(info.ID) and (countDownType == CommonConst.MainActivityCountDownType.NearEnd or (startTime + info.begin_show_in_main[2]) > Util.GetCurTimestamp() or Util.GetCurTimestamp() < endTime) and countDownType == CommonConst.MainActivityCountDownType.Normal))
                    end
                    data.Bottom_Data = function()
                        r0, r1 = ActivityMgr:GetActivityTime(info.ID)
                        return r1
                    end
                    table["insert"](MainUIData.activityDataList, data)
                end
            end
        end
    end
end
MainUIData.InitBottomFuncDataList = function(self)
    self.bottomFuncDataList = { [1] = { clickAudioEvent = "UI_Button_JunYan", key = "zheng_zhan", redDotName = "tower", objName = "btnPaTa", name = function()
        return MessageMgr:FormatMessageByName("MainUIData_name_tower")
    end, path = function()
        return "btn_junyan"
    end, clickFunc = function()
        UIMgr:ShowUI("TowerEntryUI")
    end, isShowRewardBox = function()
        local idleTime = (TimeHelper:GetCurTimestamp() - ClientProxy.towerMgr:GetLastRewardTime())
        return (TowerHelper.GetMainUIBoxRewardShowTime() <= idleTime and (UIUtil:CheckIsAutoRecoverResources() and FeatureFuncCheckHelper:IsTowerEntryFuncOpen()))
    end, clickRewardBoxFunc = function()
        ClientProxy:GetTowerIdleReward()
        if TT_MINIGAME then
            SDKMgr:TryRequestTTFeedSubscribeIfLastFailed()
        end
    end, featureId = CommonConst.FeatureId.Tower, isGray = function()
        return not FeatureFuncCheckHelper:IsTowerEntryFuncOpen()
    end }, [2] = { clickAudioEvent = "UI_Button_ZhiYe", key = "zhi_ye", redDotName = "mainUITalent", objName = "btnTianFu", name = function()
        return MessageMgr:FormatMessageByName("MainUIData_name_role")
    end, path = function()
        return "btn_tianfu"
    end, clickFunc = function()
        if ClientProxy.roleId == CommonConst.RoleType.None then
            MessageMgr:ShowMessageByName("MainUIData_show_message_1")
            return
        end
        ClientProxy:ShowRoleUIImpl()
    end, redDotType = CommonConst.RedDotType.CommonRedDot, featureId = CommonConst.FeatureId.Role }, [3] = { clickAudioEvent = "UI_Button_TongMeng", key = "tong_meng", redDotName = "union", objName = "btnTongMeng", name = function()
        if ClientProxy.unionInfo and ClientProxy.unionInfo.foundNationState == CommonConst.UnionNationState.IsNation then
            return MessageMgr:FormatMessageByName("MainUIData_name_nation")
        else
            return MessageMgr:FormatMessageByName("MainUIData_name_union")
        end
    end, path = function()
        if ClientProxy.unionInfo and ClientProxy.unionInfo.foundNationState == CommonConst.UnionNationState.IsNation and not ClientProxy:IsOpenUnionNationChangeSkin() then
            return "btn_guojia"
        else
            return "btn_tongmeng"
        end
    end, clickFunc = function()
        if not FeatureFuncCheckHelper:IsUnionFuncOpen(true) then
        else
            ClientRedDotMgr:SetValue("unionNewWar", nil, 0)
            local hvUnion = ClientProxy:CheckJoinedUnion()
            if not hvUnion then
                local showType = UnionJoinRewardPopupHelper:GetShowTypeForClick()
                if showType then
                    UIMgr:ShowUI("UnionJoinRewardPopupUI", function(uiCls)
                        uiCls:SetShowType(showType)
                    end)
                    return
                end
                UIMgr:ShowUI("UnionSelectUI")
                return
            end
            UIMgr:ShowUI("UnionMainUI")
            return
        end
    end, redDotType = CommonConst.RedDotType.HiddenNumRedDot, isShowRewardBox = function()
        local showType = UnionJoinRewardPopupHelper:GetShowType()
        if showType == nil then
            if GoToMgr:CheckIsCitySeat() then
                return not ClientProxy.unionCityCASR
            end
        else
        end
        return r1
    end, clickRewardBoxFunc = function()
        local showType = UnionJoinRewardPopupHelper:GetShowType()
        if showType then
            UIMgr:ShowUI("UnionJoinRewardPopupUI", function(uiCls)
                uiCls:SetShowType(showType)
            end)
            return
        end
        ClientProxy:RPCGetUnionCityAdditionSeatSignReward()
    end, featureId = CommonConst.FeatureId.Union, isGray = function()
        return not FeatureFuncCheckHelper:IsUnionFuncOpen()
    end, isShow = function()
        return not GVGHelper:IsInGVGMode() or FeatureFuncCheckHelper:IsUnionFuncOpen()
    end }, [4] = { clickAudioEvent = "UI_Button_WuJiang", key = "wu_jiang", redDotName = "mainUIHero", objName = "btnWuJiang", name = function()
        return MessageMgr:FormatMessageByName("MainUIData_name_hero")
    end, path = function()
        return "btn_wujiang"
    end, clickFunc = function()
        local node = ClientRedDotMgr:GetNode(Util.RedDotConfigFormat("mainUIHero", {}))
        if 0 < node.value then
            ClientRedDotMgr:SetValue("mainUIHero", {}, 0)
            UserData:SetPlayerBool("mainHeroRead", true)
        end
        local state = UserData:GetInt("HeroLibraryState")
        local mainUI = UIMgr:GetUIByName("MainUI")
        if state == 0 and mainUI and not UIUtil:IsVertical(mainUI) then
            local heroList = Util.SortHeroTable(ClientProxy:GetAllLegalHero(true))
            UIMgr:ShowUI("HeroDetailUI", function(hdu)
                hdu:SetHeroDetailData(heroList[1], CommonConst.HeroLibraryUsage.Library)
            end)
        else
            UIMgr:ShowUI("HeroLibraryUI")
        end
    end, featureId = CommonConst.FeatureId.Hero }, [5] = { clickAudioEvent = "UI_Button_BeiBao", key = "bei_bao", objName = "btnBackpack", name = function()
        return MessageMgr:FormatMessageByName("MainUI_title_backpack")
    end, path = function()
        return "btn_beibao"
    end, clickFunc = function()
        UIMgr:ShowUI("BackpackUI")
    end, featureId = CommonConst.FeatureId.Backpack }, [6] = { clickAudioEvent = "UI_Button_PaiHangBang", key = "pai_hang", objName = "btnRankList", name = function()
        return MessageMgr:FormatMessageByName("MainUIData_name_rank_list")
    end, path = function()
        return "btn_paihang"
    end, clickFunc = function()
        if not FeatureFuncCheckHelper:IsRankListFuncOpen(true) then
            return
        end
        UIMgr:ShowUI("PersonalListUI")
    end, featureId = CommonConst.FeatureId.RankList, isGray = function()
        return not FeatureFuncCheckHelper:IsRankListFuncOpen()
    end }, [7] = { clickAudioEvent = "UI_Button_BaYe", key = "ba_ye", redDotName = "worldTrend", objName = "btnTxds", name = function()
        return MessageMgr:FormatMessageByName("MainUIData_name_world_trend")
    end, path = function()
        return "btn_tianxia"
    end, clickFunc = function()
        if not FeatureFuncCheckHelper:IsGlobalTaskFuncOpen(true) then
            return
        end
        UIMgr:ShowUI("WorldTrendUI")
    end, featureId = CommonConst.FeatureId.WorldTrend, isGray = function()
        return not FeatureFuncCheckHelper:IsGlobalTaskFuncOpen()
    end }, [8] = { clickAudioEvent = "UI_Button_ZhanFa", key = "zhan_fa", redDotName = "skillAppearance", objName = "btnBingshu", name = function()
        return MessageMgr:FormatMessageByName("MainUIData_name_skill")
    end, path = function()
        return "btn_bingshu"
    end, clickFunc = function()
        UIMgr:ShowUI("SkillDetailInfoUI", function(sdu)
            sdu:SetShowMode(false, CommonConst.SkillUsage.Normal)
        end)
    end, featureId = CommonConst.FeatureId.Skill }, [9] = { clickAudioEvent = "UI_Button_BianDui", key = "bian_dui", objName = "btnSetTeam", name = function()
        return MessageMgr:FormatMessageByName("MainUI_title_set_team")
    end, path = function()
        return "btn_biandui"
    end, clickFunc = function()
        UIUtil:OpenTeamInfoUI(function(tiu)
            tiu:SetNumber(1, CommonConst.SkillUsage.Normal)
        end)
    end, featureId = CommonConst.FeatureId.Team }, [10] = { clickAudioEvent = "UI_Button_ZhiYe", key = "cheng_wu", redDotName = "dailyTask", objName = "btnHall", name = function()
        return MessageMgr:FormatMessageByName("MainUI_title_btnHall")
    end, path = function()
        return "btn_chengwu"
    end, clickFunc = function()
        if not FeatureFuncCheckHelper:IsThroneHallFuncOpen(true) then
            return
        end
        UIMgr:ShowUI("ThroneHallUI")
    end, featureId = CommonConst.FeatureId.Hall, isGray = function()
        return not FeatureFuncCheckHelper:IsThroneHallFuncOpen()
    end }, [11] = { clickAudioEvent = "UI_Button_SheZhi", key = "she_zhi", redDotName = "setting", objName = "btnSetting", name = function()
        return MessageMgr:FormatMessageByName("SettingUI_top_bar_title")
    end, path = function()
        return "btn_shezhi1"
    end, clickFunc = function()
        UIMgr:ShowUI("SettingUI")
    end, featureId = CommonConst.FeatureId.Setting }, [12] = { clickAudioEvent = "UI_Button_TongMeng", key = "jie_yi", redDotName = "brotherhood", objName = "btnBrotherhood", name = function()
        return MessageMgr:FormatMessageByName("SwornMainUI_top_bar_title")
    end, path = function()
        return "btn_jieyi"
    end, clickFunc = function()
        if not FeatureFuncCheckHelper:IsBrotherFuncOpen(true) then
            return
        end
        if ClientProxy:CheckIfInBrotherhood() then
            UIMgr:ShowUI("SwornMainUI")
        else
            UIMgr:ShowUI("SwornJoinUI")
        end
    end, featureId = CommonConst.FeatureId.Brotherhood, isGray = function()
        return not FeatureFuncCheckHelper:IsBrotherFuncOpen()
    end }, [13] = { clickAudioEvent = "UI_Button_ZhiYe", key = "zheng_ling", redDotName = "policy", objName = "btnPolicy", name = function()
        return MessageMgr:FormatMessageByName("policy_main_ui_name")
    end, path = function()
        return "btn_Policy1"
    end, clickFunc = function()
        UIMgr:ShowUI("PolicyMainUI")
    end, isShow = function()
        return PolicyHelper:HasPolicy()
    end, Bottom_Data = function()
        if PolicyHelper:IsUnlock() then
            local curTime = TimeHelper:GetCurTimestamp()
            local nextRefreshTime = PolicyHelper:GetNextRefreshTs(curTime)
            if TimeHelper:GetDaySeconds() < (nextRefreshTime - curTime) then
                return
            end
            return PolicyHelper:GetNextRefreshTs(curTime), MessageMgr:FormatMessageByName("common_refresh_time")
        end
        return PolicyHelper:GetSlotUnlockTime(1), MessageMgr:FormatMessageByName("common_unlock_time")
    end, featureId = CommonConst.FeatureId.Policy }, [14] = { clickAudioEvent = "UI_Button_TongMeng", redDotName = "appearanceShop", objName = "btnAppearanceShop", name = function()
        return MessageMgr:FormatMessageByName("appearance_shop_main_ui_title")
    end, path = function()
        return "btn_AppearanceShop"
    end, clickFunc = function()
        if not FeatureFuncCheckHelper:IsAppearanceShopFuncOpen(true) then
            return
        end
        local AppearanceShopHelper = require("CommonHelper.AppearanceShopHelper")
        AppearanceShopHelper.ShowShop()
    end, featureId = CommonConst.FeatureId.AppearanceShop, isGray = function()
        return not FeatureFuncCheckHelper:IsAppearanceShopFuncOpen()
    end }, [15] = { clickAudioEvent = "UI_Button_TongMeng", key = "xiao_dui", redDotName = "GVGTeam", objName = "btnGVGTeam", name = function()
        return MessageMgr:FormatMessageByName("MainUIData_name_gvg_team")
    end, path = function()
        return "btn_gvgTeam"
    end, clickFunc = function()
        UIMgr:ShowUI("CampWarTeamManageInsideUI")
    end, featureId = CommonConst.FeatureId.GVGTeam, isShow = function()
        return GVGHelper:IsInGVGMode()
    end }, [16] = { key = "competition", clickAudioEvent = "UI_Button_JunYan", redDotName = "competition_entry", objName = "btnCompetition", name = function()
        return MessageMgr:FormatMessageByName("MainUIData_name_competition")
    end, path = function()
        return "btn_competitive"
    end, clickFunc = function()
        UIMgr:ShowUI("CompetitiveEntryUI")
        UserData:SetAccountBool("ShowGVGCompetitionBubble", false)
        GameEvent:Fire(GameEvent.ON_ENTER_COMPETITION_ENTRY)
    end, featureId = CommonConst.FeatureId.Competition, isShow = function()
        return ClientProxy:IsShowCompetitionMainEntry()
    end } }
end
MainUIData.GetActivityDataList = function(self)
    if not next(self.activityDataList) then
        self:InitActivityDataList()
    end
    return self.activityDataList
end
MainUIData.GetBottomFuncDataList = function(self)
    if not next(self.bottomFuncDataList) then
        self:InitBottomFuncDataList()
    end
    return self.bottomFuncDataList
end
return MainUIData
