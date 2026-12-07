-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\Proxy\AvatarMembers\ImpInfo.lua
local CSTime = CS.UnityEngine.Time
local GameConfigHelper = require("CommonHelper.GameConfigHelper")
local ImpInfoHelper = require("Proxy.AvatarMembers.ImpInfoHelper")
local TimeHelper = require("CommonHelper.TimeHelper")
local SeasonHelper = require("CommonHelper.SeasonHelper")
local ScenarioSeasonManageHelper = require("CommonHelper.ScenarioSeasonManageHelper")
local BadgeHelper = require("Badge.BadgeHelper")
local BadgeWallHelper = require("Badge.BadgeWallHelper")
local OverseasHelper = require("OverseasHelper.OverseasHelper")
local LanguageHelper = require("CommonHelper.LanguageHelper")
local GVGHelper = require("GVG.GVGHelper")
local BadgeWallSwitchRedDotKey = "PersonalInformationBadgeWallSwitchRedDot"
local AvatarMember = {}
Property(AvatarMember, "skinToggleState", DataTypes.VariableIntToIntType, {}, Property.SyncToClientAndPersistent)
Property(AvatarMember, "freeBattleEndTime", DataTypes.Int32Type, 0, Property.SyncToClientAndPersistent)
Property(AvatarMember, "openServerTimestamp", DataTypes.Int32Type, 0, Property.SyncToClient)
Property(AvatarMember, "neutralityStep", DataTypes.Int32Type, 0, Property.SyncToClient)
Property(AvatarMember, "questionIdToReceive", DataTypes.VariableIntToIntType, {}, Property.SyncToClientAndPersistent)
Property(AvatarMember, "changedNameNum", DataTypes.Int32Type, 0, Property.SyncToClientAndPersistent)
Property(AvatarMember, "lastChangeNameTimeStamp", DataTypes.Int32Type, 0, Property.SyncToClientAndPersistent)
Property(AvatarMember, "isShowGridLevel", DataTypes.BoolType, false, Property.SyncToClientAndPersistent)
Property(AvatarMember, "isShowSupplyRange", DataTypes.BoolType, false, Property.SyncToClientAndPersistent)
Property(AvatarMember, "isShowDanmaku", DataTypes.BoolType, true, Property.SyncToClientAndPersistent)
Property(AvatarMember, "isMonthlyCardGiftNotifyUnion", DataTypes.BoolType, true, Property.SyncToClientAndPersistent)
Property(AvatarMember, "landTypeFilter", DataTypes.VariableIntToIntType, {}, Property.SyncToClientAndPersistent)
Property(AvatarMember, "landLvFilter", DataTypes.VariableIntToIntType, {}, Property.SyncToClientAndPersistent)
Property(AvatarMember, "mainCityBGM", DataTypes.StringType, "", Property.SyncToClientAndPersistent)
Property(AvatarMember, "accountReservationState", DataTypes.UInt8Type, 0, Property.SyncToClientAndPersistent)
Property(AvatarMember, "genderState", DataTypes.UInt8Type, 0, Property.SyncToClientAndPersistent)
Property(AvatarMember, "app_update_target", DataTypes.Int32Type, 0, Property.SyncToClientAndPersistent)
Property(AvatarMember, "unionChampionCount", DataTypes.Int32Type, 0, Property.SyncToClientAndPersistent)
Property(AvatarMember, "showChampionStar", DataTypes.BoolType, false, Property.SyncToClientAndPersistent)
Property(AvatarMember, "changeNameByMiniGame", DataTypes.BoolType, false, Property.SyncToClientAndPersistent)
Property(AvatarMember, "isAutoPredetermineAttackCity", DataTypes.BoolType, true, Property.SyncToClientAndPersistent)
Property(AvatarMember, "returnArmyFlagRedifDailySum", DataTypes.Int64Type, 0, Property.SyncToClientAndPersistent)
Property(AvatarMember, "playerPositionOpen", DataTypes.BoolType, true, Property.SyncToClientAndPersistent)
Property(AvatarMember, "freeChangeNameCount", DataTypes.Int32Type, 0, Property.SyncToClientAndPersistent)
Property(AvatarMember, "safePwdResetTime", DataTypes.UInt64Type, 0, Property.SyncToClientAndPersistent)
Property(AvatarMember, "playerDealState", DataTypes.Int32Type, CommonConst.PlayerDealSoulState.None, Property.SyncToClientAndPersistent)
AvatarMember.__CtorComp__ = function(self)
    self.serviceUnreadNum = 0
    self.personalInfo = {}
    self.myCarrierArmyList = {}
    self.equArmyPos2Emoji = {}
    self.equArmyPos2Word = {}
    self.equArmyId2BroadcastSkinId = {}
    self.equArmyId2MarchSkinId = {}
    self.regionIdToNum = {}
    self.regionIdToLanguageNum = {}
    self.l10nRecPercs = {}
    self.l10nFuncToOpen = 0
    self.globalSwitchMap = {}
    self.serverRedDotDic = {}
    self.mainUIChosenState = 1
    self.interfaceClickInfo = { lastTimeStamp = 0, clickCount = 0 }
    self.lastGenSandboxFlowTimeStamp = 0
    self.lastOpenHeroInfoTime = 0
    self.transportCdEndtime = 0
    self.heroStoryActTypeMap = {}
    self.lastGetBadgeDataTimestamp = {}
    self.otherBadgeDic = {}
    self.badgeHeroCntDic = {}
    self.badgeHeroNationRankDic = {}
    self.badgeHeroProvinceRankDic = {}
    self.badgeHeroCityRankDic = {}
    self.lastRequestHeroBadge = {}
    self.lastRequestHeroCntBadge = {}
    self.heroEquipBadgeDataDic = {}
    self.lastRequsetAllHeroBadgeTs = 0
    self.currentUseBadgeId = 0
    self.currentUseBadgeExtraData = {}
    self.badgeWallList = BadgeWallHelper:NormalizeShowList({})
    self.personalHomeDefaultWallType = CommonConst.PersonalHomeDefaultWallType.DataWall
    self.badgeWallAutoEquipFirstBadge = false
    self.requestHeroProficiencyLastTime = {}
    self.heroProficiencyDetailInfo = {}
    self.requestHeroRankLastTime = {}
    self.heroRankDetailInfo = {}
    self.playerAreaInfo = nil
    self.fellowShipBadgeInfo = { accLeaderBadgeData = {}, accOfficalBadgeData = {} }
    self.accOfficialData = {}
    self.dataRecordMark = {}
    self.dataRecordMarkLoaded = false
    self.simpleDataDict = {}
    self.safelockInfo = {}
    GameEvent:Register(GameEvent.ON_HOUR_REFRESH_EVENT, self, self.OnHourRefresh)
    GameEvent:Register(GameEvent.ON_SERVER_DAY_REFRESH_EVENT, self, self.OnServerDayRefresh)
    GameEvent:Register(GameEvent.ON_CONGRASTIPS_UI_HIDE, self, self.OnCongrasTipsHide)
end
AvatarMember.__DataInitComp__ = function(self, rData) end
AvatarMember.__WriteDataComp__ = function(self) end
AvatarMember.__DestroyComp__ = function(self)
    if self.nextHourFreshTimer then
        ClientTimer:CancelTimer(self.nextHourFreshTimer)
        self.nextHourFreshTimer = nil
    end
    if self.nextHourRefreshTimer then
        ClientTimer:CancelTimer(self.nextHourRefreshTimer)
        self.nextHourRefreshTimer = nil
    end
end
AvatarMember.InitInfoLoginData = function(self, rData)
    InputCollectMgr:AddCollector(CommonConst.ScreenMonitorType.Login, "00")
end
AvatarMember.GetOpenServerTimestamp = function(self)
    return self.openServerTimestamp
end
AvatarMember.OnOpenServerTimestampChanged = function(self, oldValue, newValue)
    local coverConfig = require("common_lib.ConfigCover.coverConfig")
    coverConfig:coverConfigEnd(newValue)
end
AvatarMember.GetRefreshTime = function(self)
    return math.floor(tonumber(game_config_common_config.server_refresh_time.content))
end
AvatarMember.IsOnNeutralityStep = function(self)
    return self.neutralityStep == CommonConst.NeutralitySetp.Start
end
AvatarMember.GetCurWeek = function(self)
    local refreshTime = self:GetRefreshTime()
    local firstWeekTimestamp = Util.GetLastRefreshTimestamp(self:GetOpenServerTimestamp(), refreshTime)
    local curWeekTimestamp = Util.GetWeekStartTimes(Util.GetCurTimestamp(), refreshTime)
    LogMgr:info("curWeekTimestamp:%s firstWeekTimestamp:%s curWeek:%s", curWeekTimestamp, firstWeekTimestamp, (math.floordiv((curWeekTimestamp - firstWeekTimestamp), Util.GetOneWeekSeconds()) + 1))
    return (math.floordiv((curWeekTimestamp - firstWeekTimestamp), Util.GetOneWeekSeconds()) + 1)
end
AvatarMember.GetCurDay = function(self)
    return TimeHelper:GetCurDay()
end
AvatarMember.GetDiffDHMByOpenServer = function(self, time)
    local diff = (time - self:GetOpenServerTimestamp())
    local day = math.floordiv(diff, Util.GetOneDaySeconds())
    diff = (diff - (day * Util.GetOneDaySeconds()))
    local hour = math.floordiv(diff, Util.GetOneHourSeconds())
    diff = (diff - (hour * Util.GetOneHourSeconds()))
    local min = math.floordiv(diff, 60)
    return MessageMgr:FormatMessageByName("common_time_DHM", { day = day, hour = hour, min = min })
end
AvatarMember.SetSkinToggleState = function(self, heroId, value)
    local data = { id = heroId, value = value }
    self:CallServer("RPCSetSkinToggleState", data)
end
AvatarMember.GetSkinToggleState = function(self, heroId)
    return self.skinToggleState[heroId]
end
AvatarMember.RPCCompleteSubProtocolResponse = function(self, msgId, sproto)
    LogMgr:info("AvatarMember:RPCCompleteSubProtocolResponse %s", sproto.rpcName)
end
AvatarMember.GetServerName = function(self)
    if CS.GameReloginData.serverName then
        return CS.GameReloginData.serverName
    end
    return UserData:GetString("curSvrName", "")
end
AvatarMember.GetServerListIdx = function(self)
    return UserData:GetInt("svrListIdx", 0)
end
AvatarMember.RPCGetPersonalInformation = function(self, avatarId, toHostNum)
    LogMgr:info("AvatarMember:RPCGetPersonalInformation %s %s", avatarId, toHostNum)
    self:CallServer("RPCGetPersonalInformation", { avatarId = avatarId, toHostNum = toHostNum })
end
AvatarMember.RPCGetPersonalInformationResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCGetPersonalInformationResponse %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        GameEvent:Fire(GameEvent.ON_PERSONALINFOMATION_DATA_FAILED)
        return
    end
    sproto.personalInfo.flagType = self:JudgeFlagType(sproto.personalInfo.unionChampionCount)
    if sproto.personalInfo.avatarId == ClientProxy.avatarId then
        self.personalInfo = sproto.personalInfo
        if sproto.personalInfo.badgeInfo then
            self:SetAvatarBadgeInfo(sproto.personalInfo.badgeInfo)
        end
    end
    SDKMgr:TryAddNetBarTimer()
    GameEvent:Fire(GameEvent.ON_PERSONALINFOMATION_DATA, sproto)
end
AvatarMember.RpcNotifySettleFirstGroupNumResponse = function(self, msgId, sproto)
    LogMgr:print_r("RpcNotifySettleFirstGroupNumResponse %s", sproto)
    if not self.personalInfo then
        self.personalInfo = {}
    end
    self.personalInfo.settleFirstGroupNum = sproto.settleFirstGroupNum
end
AvatarMember.GetPersonalInfo = function(self)
    return self.personalInfo
end
AvatarMember.PrepareSDKGameDataExt = function(self)
    local settleFirstGroupNum = 0
    local personalInfo = ClientProxy:GetPersonalInfo()
    local ext = { pointValue = tostring(ClientProxy:GetMoneyByField("feat")), combatValue = tostring(ClientProxy:GetMoneyByField("power")), hegemonyReward = tostring(settleFirstGroupNum) }
    return rapidJson.encode(ext)
end
AvatarMember.JudgeFlagType = function(self, count)
    local lv = 0
    count = (count or 0)
    for v_6, v_7 in pairs(union_config_top_record) do
        if v_7.count > count then break end
        lv = v_6
        -- continue
        break
    end
    return lv
end
AvatarMember.RPCSetPersonalInfoOrderSetting = function(self, list)
    LogMgr:print_r("RPCSetPersonalInfoOrderSetting %s", list)
    self:CallServer("RPCSetPersonalInfoOrderSetting", { personalInfoOrderSetting = list })
end
AvatarMember.RPCSetPersonalInfoOrderSettingResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCSetPersonalInfoOrderSettingResponse %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.personalInfo.personalInfoOrderSetting = sproto.personalInfoOrderSetting
    GameEvent:Fire(GameEvent.ON_PERSONALINFOMATION_DATA_Change, sproto.personalInfoOrderSetting)
end
AvatarMember.IsNewPlayer = function(self)
    if not GameConfigHelper:CheckOpenStartFighting() or not self.personalInfo.createTimestamp then
        return false
    end
    return Util.GetCurTimestamp() < self.freeBattleEndTime
end
AvatarMember.CheckCanFreeChangeName = function(self, use)
    if self.lastChangeNameTimeStamp == 0 and self:IsNewPlayer() then
        return true, CommonConst.FreeChangeNameReason.NewPlayerFirstChangeName
    end
    if 0 < self.freeChangeNameCount then
        return true, CommonConst.FreeChangeNameReason.UseFreeChangeNameCount
    end
    return false, CommonConst.FreeChangeNameReason.None
end
AvatarMember.CheckNextHourRefreshTime = function(self)
    if self.nextHourFreshTimer then
        ClientTimer:CancelTimer(self.nextHourFreshTimer)
        self.nextHourFreshTimer = nil
    end
    if not self:IsNewPlayer() then
    else
        local startTime = self.personalInfo.createTimestamp
        local now = Util.GetCurTimestamp()
        local next = (((math.floordiv(startTime, 3600) + 1) * 3600) - startTime)
        local diffTime = (((math.floordiv(now, 3600) + 1) * 3600) - now)
        if diffTime < next then
            diffTime = (3600 - (next - diffTime))
        elseif diffTime == next then
            diffTime = 3600
        else
            diffTime = (diffTime - next)
        end
        if diffTime < 0 then
            return
        end
        self.nextHourFreshTimer = ClientTimer:AddTimer(diffTime, function()
            self:CheckNextHourRefreshTime()
            GameEvent:Fire(GameEvent.ON_FREE_BATTLE_HOUR_REFRESH)
        end)
        return
    end
end
AvatarMember.CheckNextHourRefresh = function(self)
    if self.nextHourFreshTimer then
        ClientTimer:CancelTimer(self.nextHourFreshTimer)
        self.nextHourFreshTimer = nil
    end
    local now = Util.GetCurTimestamp()
    local diffTime = (((math.floordiv(now, 3600) + 1) * 3600) - now)
    if diffTime < 0 then
    else
        self.nextHourFreshTimer = ClientTimer:AddTimer((diffTime * 1000), function()
            self:CheckNextHourRefresh()
            GameEvent:Fire(GameEvent.ON_HOUR_REFRESH_EVENT)
            local refreshDayTimestamp = TimeHelper:GetCurDayTargetHour(TimeHelper:GetServerRefreshHour())
            if math.abs((Util.GetCurTimestamp() - refreshDayTimestamp)) <= 4 then
                GameEvent:Fire(GameEvent.ON_SERVER_DAY_REFRESH_EVENT)
            end
        end)
        return
    end
end
AvatarMember.OnHourRefresh = function(self)
    local timestamp = Util.GetCurTimestamp()
    local hour = TimeHelper:GetCurHour(timestamp)
    if Util.IsPCOrEditorPlatform() then
        local isGlobalSwitchOpen = ClientProxy:IsGlobalSwitchOpen(common_switch_switchType.PCHourTickType.content)
        if isGlobalSwitchOpen and hour == 3 and 86400 <= (timestamp - ClientProxy.loginTimestamp) then
            MessageMgr:ShowMessageBox(MessageMgr:GetErrorMessage(ErrCode.DATA_UPDATE_AND_RELOGIN), nil, function()
                GlobalRestartGame()
            end)
        end
    end
    if hour == 0 then
        ClientProxy:RPCQuerySafeLockStatus()
        if OverseasHelper:IsOverseasMode() and not (UserData:GetPlayerBool("UnionkeeperClick", false)) then
            self:RPCGetAccOfficialLv()
        end
    end
end
AvatarMember.OnServerDayRefresh = function(self)
    ClientRedDotMgr:RefreshJnmjMainUIRedDot()
end
AvatarMember.BuildPlayerHeadList = function(self, sproto)
    self.headIconList = {}
    self.headFrameList = {}
    for v_5, v_6 in ipairs(sproto.headIconList) do
        self.headIconList[v_6.id] = v_6
    end
    for v_5, v_6 in ipairs(sproto.headFrameList) do
        self.headFrameList[v_6.id] = v_6
    end
end
AvatarMember.SRPC_GetSimpleDataViaAvatarIds = function(self, avatarIdList)
    LogMgr:print_r("SRPC_GetSimpleDataViaAvatarIds avatarIdList:%s ", avatarIdList)
    ClientProxy:CallServer("SRPC_GetSimpleDataViaAvatarIds", { avatarIdList = avatarIdList })
end
AvatarMember.SRPC_GetSimpleDataViaAvatarIdsResponse = function(self, msgId, proto)
    LogMgr:print_r("SRPC_GetSimpleDataViaAvatarIdsResponse proto:%s ", proto)
    ClientPlayerInfoMgr:ReceivePlayerInfo(proto)
end
AvatarMember.SRPC_GetAvatarListAppearanceSimpleInfo = function(self, avatarIdList, appearanceId)
    LogMgr:print_r("SRPC_GetAvatarListAppearanceSimpleInfo avatarIdList:%s  appearanceId:%s", avatarIdList, appearanceId)
    ClientProxy:CallServer("SRPC_GetAvatarListAppearanceSimpleInfo", { avatarIdList = avatarIdList, appearanceId = appearanceId })
end
AvatarMember.SRPC_GetAvatarListAppearanceSimpleInfoResponse = function(self, msgId, proto)
    LogMgr:print_r("SRPC_GetAvatarListAppearanceSimpleInfoResponse proto:%s ", proto)
    ClientPlayerInfoMgr:ReceivePlayerAppearanceInfo(proto)
end
AvatarMember.RPCSetShowChampionStar = function(self, isOn)
    LogMgr:print_r("RPCSetShowChampionStar isOn:%s ", isOn)
    ClientProxy:CallServer("RPCSetShowChampionStar", { showChampionStar = isOn })
end
AvatarMember.RPCSetShowChampionStarResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCSetShowChampionStarResponse sproto:%s ", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.ON_UPDATE_PERSONAL_STAR, sproto.open)
end
AvatarMember.account_get_regions = function(self, cb)
    LogMgr:info("[AvatarMember] account_get_regions")
    if cb ~= nil then
        self.accountGetRegionsCb = cb
    end
    self:CallServer("account_get_regions", {})
end
AvatarMember.account_get_regionsResponse = function(self, msgId, sproto)
    LogMgr:print_r("[AvatarMember] account_get_regionsResponse code :%s", sproto)
    for v_6, v_7 in pairs(sproto.regionStatus) do
        self:SetRegionNum(v_7.regionId, v_7.curHoldNum, v_7.holdNumLimit)
        for v_11, v_12 in pairs((v_7.languageStatus or {})) do
            self:SetRegionLanguageNum(v_7.regionId, v_12.language, v_12.curHoldNum, v_12.holdNumLimit, v_12.defaultHoldNum)
        end
    end
    self.l10nRecPercs = {}
    self.l10nFuncToOpen = (sproto.l10nFuncToOpen or 0)
    for v_6, v_7 in pairs((sproto.l10nRecPercs or {})) do
        table.insert(self.l10nRecPercs, v_7)
    end
    table.sort(self.l10nRecPercs)
    if self.accountGetRegionsCb ~= nil then
        self.accountGetRegionsCb()
        self.accountGetRegionsCb = nil
    end
    GameEvent:Fire(GameEvent.ON_GET_REGIONS)
end
AvatarMember.SetRegionNum = function(self, region, num, holdNumLimit)
    if self.regionIdToNum[region] == nil then
        self.regionIdToNum[region] = {}
    end
    self.regionIdToNum[region].num = (num or 0)
    self.regionIdToNum[region].maxNum = (holdNumLimit or 0)
end
AvatarMember.SetRegionLanguageNum = function(self, region, language, num, holdNumLimit, defaultHoldNum)
    if self.regionIdToLanguageNum[region] == nil then
        self.regionIdToLanguageNum[region] = {}
    end
    if self.regionIdToLanguageNum[region][language] == nil then
        self.regionIdToLanguageNum[region][language] = {}
    end
    self.regionIdToLanguageNum[region][language].num = (num or 0)
    self.regionIdToLanguageNum[region][language].maxNum = (holdNumLimit or 0)
    self.regionIdToLanguageNum[region][language].defaultNum = (defaultHoldNum or 0)
end
AvatarMember.GetRegionNumById = function(self, region)
    if self.regionIdToNum[region] == nil then
        return 0, 0
    end
    return self.regionIdToNum[region].num, self.regionIdToNum[region].maxNum
end
AvatarMember.GetRegionLanguageNumById = function(self, region, language)
    if self.regionIdToLanguageNum[region] == nil or self.regionIdToLanguageNum[region][language] == nil then
        return 0, 0
    end
    return self.regionIdToLanguageNum[region][language].num, self.regionIdToLanguageNum[region][language].maxNum, self.regionIdToLanguageNum[region][language].defaultNum
end
AvatarMember.GetAvatarLanguage = function(self)
    if not OverseasHelper:IsOverseasMode() then
        return CommonConst.AvatarLanguage.Chinese
    end
    local language = LocalizeMgr:GetLanguage()
    local language2AvatarLanguage = Util.SplitString2ArrayList(game_config_common_config.avater_language_map.content, "|", ";")
    for v_6, v_7 in ipairs(language2AvatarLanguage) do
        if language == v_7[1] then
            return v_7[2]
        end
    end
    return CommonConst.AvatarLanguage.Chinese
end
AvatarMember.GetAllAvatarLanguages = function(self)
    local ret = {}
    local check = {}
    local language2AvatarLanguage = Util.SplitString2ArrayList(game_config_common_config.avater_language_map.content, "|", ";")
    for v_7, v_8 in ipairs(language2AvatarLanguage) do
        if v_8[2] and not check[v_8[2]] then
            table.insert(ret, v_8[2])
            check[v_8[2]] = true
        end
    end
    return ret
end
AvatarMember.GetL10nFuncToOpen = function(self)
    return self.l10nFuncToOpen
end
AvatarMember.GetL10nRecPercs = function(self)
    return self.l10nRecPercs
end
AvatarMember.IsMaxNumRegion = function(self, region)
    local maxNum = 0
    for v_6, v_7 in pairs((self.regionIdToNum or {})) do
        maxNum = math.max(maxNum, v_7.num)
    end
    local curNum = self:GetRegionNumById(region)
    return 0 < curNum and maxNum <= curNum
end
AvatarMember.RPCFunctionSwitch = function(self)
    self:CallServer("RPCFunctionSwitch")
end
AvatarMember.RPCFunctionSwitchResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCFunctionSwitchResponse sproto :%s", sproto)
    FuncSwitchMgr:UpdateFunctionStates(sproto.switchs)
    GameEvent:Fire(GameEvent.FUNC_SWITCH_CHANGE)
end
AvatarMember.GetQuestionReceivedById = function(self, id)
    if self.questionIdToReceive[id] == nil then
        return false
    end
    return self.questionIdToReceive[id] == 1
end
AvatarMember.GetCurQuestionPaperData = function(self)
    local firstQuestionPaper = nil
    local questionPaperList = {}
    if MINIGAME then
        return firstQuestionPaper, questionPaperList
    end
    for v_6, v_7 in pairs(game_config_questionnaire) do
        local tmpQuestionPaper = self:JudgeCfgIsOK(v_7)
        if tmpQuestionPaper then
            firstQuestionPaper = (firstQuestionPaper or tmpQuestionPaper)
            table.insert(questionPaperList, tmpQuestionPaper)
        end
    end
    self:AddTimerForQuestionPaperList(questionPaperList)
    return firstQuestionPaper, questionPaperList
end
AvatarMember.AddTimerForQuestionPaperList = function(self, questionPaperList)
    local minRefreshTimestamp = nil
    for v_6, v_7 in ipairs((questionPaperList or {})) do
        if v_7.time_control_type == CommonConst.QuestionnaireTimectrType.ByTimeStamp and (not minRefreshTimestamp or v_7.expiration_time_stamp < minRefreshTimestamp) then
            minRefreshTimestamp = v_7.expiration_time_stamp
        end
    end
    if self.questionEndHandle then
        ClientTimer:CancelTimer(self.questionEndHandle)
        self.questionEndHandle = nil
    end
    if minRefreshTimestamp then
        self.questionEndHandle = ClientTimer:AddTimer((((minRefreshTimestamp - TimeHelper:GetCurTimestamp()) + 1) * 1000), function()
            GameEvent:Fire(GameEvent.ON_ACTIVITY_UI_REFRESH)
            self.questionEndHandle = nil
        end)
    end
end
AvatarMember.JudgeCfgIsOK = function(self, cfg)
    if not cfg.is_show then
        return
    end
    if MINIGAME then
        return
    end
    if not (SeasonHelper:CheckSeasonCfgOpen(cfg.season, G_SEASON_ID)) then
        return
    end
    if cfg.scenario then
        local isOpenByScenario = false
        for v_6, v_7 in ipairs(cfg.scenario) do
            isOpenByScenario = SeasonHelper:CheckScenarioCfgOpen(v_7, G_SCENARIO_ID)
            if isOpenByScenario then
                break
            end
        end
        if isOpenByScenario == false then
            return
        end
    end
    if cfg.hostnum_range and self:CheckIsOpenByHostNumRange(cfg.hostnum_range) == false then
        return
    end
    if cfg.only_in_minigame == 1 and not MINIGAME then
        return
    end
    if cfg.time_control_type == CommonConst.QuestionnaireTimectrType.ByNaturlDay then
        local day = TimeHelper:GetCurNaturalDay()
        if day <= cfg.start_time or cfg.expiration_time ~= 0 and cfg.expiration_time < day then
            return
        end
    else
        if cfg.time_control_type == CommonConst.QuestionnaireTimectrType.ByTimeStamp then
            local curTimeStamp = TimeHelper:GetCurTimestamp()
            if curTimeStamp < cfg.start_time_stamp or cfg.expiration_time_stamp < curTimeStamp then
                return
            end
        else
            if cfg.time_control_type == CommonConst.QuestionnaireTimectrType.ByReturnActivity then
                local open = ActivityMgr:CheckOpenByActivityType(activity_ActivityType.ReturnActivity.content)
                if not open then
                    return
                end
            end
        end
    end
    if cfg.official_type ~= 0 then
        local unionPostInActivity = ClientProxy:GetUnionPostForActivty()
        if unionPostInActivity ~= cfg.official_type then
            return
        end
    end
    local power = ClientProxy.maxPower
    if power < cfg.prosperity_standard then
        return
    end
    if self:GetQuestionReceivedById(cfg.id) == true then
    else
        return cfg
    end
end
AvatarMember.IsShowNightBattleTime = function(self)
    local curTaskId = ClientProxy:GetCurGlobalTaskId()
    if curTaskId and curTaskId < ClientProxy:GetTaskIdByFunction("RPCOnNightBattle") then
        local nowTime = TimeHelper:GetCurTimestamp()
        if nowTime <= (ClientProxy:GetOpenServerTimestamp() + TimeHelper:GetDaySeconds()) and TimeHelper:CheckInTimePeriod(TimeHelper:GetCurHour(nowTime), TimeHelper:GetNightBattleHourByStage(TimeHelper.NightBattle.STAGE_TWO)) then
            return true, TimeHelper.NightBattle.STAGE_TWO
        end
        return false
    end
    local hour = Util.GetCurHour()
    local normalNight = (TimeHelper:CheckInTimePeriod(hour, TimeHelper:GetNightBattleHourByStage(TimeHelper.NightBattle.STAGE_ONE)) or TimeHelper:CheckInTimePeriod(hour, TimeHelper:GetNightBattleHourByStage(TimeHelper.NightBattle.STAGE_THREE)))
    local deepNight = TimeHelper:CheckInTimePeriod(hour, TimeHelper:GetNightBattleHourByStage(TimeHelper.NightBattle.STAGE_TWO))
    return (normalNight or deepNight), (normalNight and TimeHelper.NightBattle.STAGE_ONE or TimeHelper.NightBattle.STAGE_TWO)
end
AvatarMember.GetNightBattleEndTime = function(self)
    local hour = Util.GetCurHour()
    local _ = 0
    local endHour = 0
    if TimeHelper:CheckInTimePeriod(hour, TimeHelper:GetNightBattleHourByStage(TimeHelper.NightBattle.STAGE_ONE)) then
        r4, r5 = TimeHelper:GetNightBattleHourByStage(TimeHelper.NightBattle.STAGE_ONE)
        endHour = r5
        _ = r4
    end
    if TimeHelper:CheckInTimePeriod(hour, TimeHelper:GetNightBattleHourByStage(TimeHelper.NightBattle.STAGE_TWO)) then
        r4, r5 = TimeHelper:GetNightBattleHourByStage(TimeHelper.NightBattle.STAGE_TWO)
        endHour = r5
        _ = r4
    end
    if TimeHelper:CheckInTimePeriod(hour, TimeHelper:GetNightBattleHourByStage(TimeHelper.NightBattle.STAGE_THREE)) then
        r4, r5 = TimeHelper:GetNightBattleHourByStage(TimeHelper.NightBattle.STAGE_THREE)
        endHour = r5
        _ = r4
    end
    return Util.GetNextRefreshTimestamp(Util.GetCurTimestamp(), endHour)
end
AvatarMember.GetNightBattleTipDesc = function(self)
    local curTaskId = ClientProxy:GetCurGlobalTaskId()
    if curTaskId and curTaskId < ClientProxy:GetTaskIdByFunction("RPCOnNightBattle") then
        return MessageMgr:FormatMessageByName("Night_Battle_Rule_3")
    end
    local hour = Util.GetCurHour()
    local normalNight = (TimeHelper:CheckInTimePeriod(hour, TimeHelper:GetNightBattleHourByStage(TimeHelper.NightBattle.STAGE_ONE)) or TimeHelper:CheckInTimePeriod(hour, TimeHelper:GetNightBattleHourByStage(TimeHelper.NightBattle.STAGE_THREE)))
    if normalNight then
        return MessageMgr:FormatMessageByName("Night_Battle_Rule")
    end
    local deepNight = TimeHelper:CheckInTimePeriod(hour, TimeHelper:GetNightBattleHourByStage(TimeHelper.NightBattle.STAGE_TWO))
    if deepNight then
        return MessageMgr:FormatMessageByName("Night_Battle_Rule_2")
    end
    return ""
end
AvatarMember.RPCGetAllArmyEquMarchEmoji = function(self)
    self:CallServer("RPCGetAllArmyEquMarchEmoji")
end
AvatarMember.RPCGetAllArmyEquMarchEmojiResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCGetAllArmyEquMarchEmojiResponse sproto :%s", sproto)
    for v_6, v_7 in ipairs(sproto.equArmyPos2Emoji) do
        if v_7 ~= 0 then
            self.equArmyPos2Emoji[v_6] = v_7
        end
    end
    for v_6, v_7 in ipairs(sproto.equArmyPos2Word) do
        if v_7 ~= 0 then
            self.equArmyPos2Word[v_6] = v_7
        end
    end
    for v_6, v_7 in ipairs((sproto.equArmyId2BroadcastSkinId or {})) do
        self.equArmyId2BroadcastSkinId[v_7.key] = v_7.val
    end
    for v_6, v_7 in ipairs((sproto.equArmyId2MarchSkinId or {})) do
        self.equArmyId2MarchSkinId[v_7.key] = v_7.val
    end
    GameEvent:Fire(GameEvent.ON_CHANGE_ALL_ARMY_SINGLE_APPEARANCE)
end
AvatarMember.RPCArmyMarchEmojiCmd = function(self, id, cmd, type)
    if cmd == CommonConst.ItemUseCmd.Equip and ImpInfoHelper:IsUseArmyEmojiOrWord(id, type) == true then
        MessageMgr:ShowErrorCode(ErrCode.EMOJI_HAD_EQU)
        return
    end
    self:CallServer("RPCArmyMarchEmojiCmd", { id = id, cmd = cmd, type = type })
end
AvatarMember.RPCArmyMarchEmojiCmdResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCArmyMarchEmojiCmdResponse sproto :%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    local handlerTable = {}
    if sproto.type == CommonConst.ArmyMarchEmojiType.Emoji then
        handlerTable = self.equArmyPos2Emoji
    else
        if sproto.type == CommonConst.ArmyMarchEmojiType.Word then
            handlerTable = self.equArmyPos2Word
        end
    end
    if sproto.cmd == CommonConst.ItemUseCmd.Equip then
        handlerTable[sproto.pos] = sproto.id
    else
        if sproto.cmd == CommonConst.ItemUseCmd.Unload then
            handlerTable[sproto.pos] = nil
        end
    end
    GameEvent:Fire(GameEvent.ON_CHANGE_MAP_ARMY_MARCH, sproto)
end
AvatarMember.RPCChangeArmySkin = function(self, type, armyIds, appearanceId)
    self:CallServer("RPCChangeArmySkin", { type = type, armyIds = armyIds, appearanceId = appearanceId })
end
AvatarMember.RPCChangeArmySkinResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCChangeArmySkinResponse sproto :%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    local handlerTable = self:GetSingleArmyEquipSkinIdDict(sproto.type)
    for v_7, v_8 in ipairs((sproto.armyIds or {})) do
        handlerTable[v_8] = sproto.appearanceId
    end
    MessageMgr:ShowMessageByName("appearance_wear_success")
    GameEvent:Fire(GameEvent.ON_CHANGE_ARMY_SINGLE_APPEARANCE, sproto)
end
AvatarMember.GetSingleArmyEquipSkinIdDict = function(self, appearanceType)
    local handlerTable = {}
    if appearanceType == CommonConst.AppearanceType.KillingspreeSkin then
        handlerTable = self.equArmyId2BroadcastSkinId
    else
        if appearanceType == CommonConst.AppearanceType.MarchEffect then
            handlerTable = self.equArmyId2MarchSkinId
        end
    end
    return handlerTable
end
AvatarMember.GetArmyEquipBroadcastSkinId = function(self, armyId)
    return (self.equArmyId2BroadcastSkinId[armyId] or ClientProxy:GetDefaultAppearanceIdByType(CommonConst.AppearanceType.KillingspreeSkin))
end
AvatarMember.GetArmyEquipMarchEffectSkinId = function(self, armyId)
    return (self.equArmyId2MarchSkinId[armyId] or ClientProxy:GetDefaultAppearanceIdByType(CommonConst.AppearanceType.MarchEffect))
end
AvatarMember.SRPC_ChangeAvatarName = function(self, name)
    self:CallServer("SRPC_ChangeAvatarName", { avatarName = name })
end
AvatarMember.SRPC_ChangeAvatarNameResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    ClientProxy.personalInfo.avatarName = sproto.avatarName
    ClientProxy.name = sproto.avatarName
    SDKMgr:RealNotifyGameData()
    GameEvent:Fire(GameEvent.ON_REFRESH_AVATAR_NAME_SUCCESS, sproto.avatarName)
end
AvatarMember.SRPC_WxMiniGameNamingProcess = function(self, name)
    self:CallServer("SRPC_WxMiniGameNamingProcess", { avatarName = name })
end
AvatarMember.SRPC_WxMiniGameNamingProcessResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
    else
        ClientProxy.personalInfo.avatarName = sproto.avatarName
        ClientProxy.name = sproto.avatarName
        GameEvent:Fire(GameEvent.ON_REFRESH_AVATAR_NAME_SUCCESS, sproto.avatarName)
        if SceneController:IsManorScene() then
            MapGridMgr:JumpPostionByCoord(self.mainCityCoord, function() end, true)
        end
        return
    end
end
AvatarMember.SRPC_ChangeAvatarDesc = function(self, desc)
    self:CallServer("SRPC_ChangeAvatarDesc", { desc = desc })
end
AvatarMember.SRPC_ChangeAvatarDescResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    ClientProxy.personalInfo.instructDesc = sproto.desc
    GameEvent:Fire(GameEvent.ON_REFRESH_AVATAR_DESC_SUCCESS, sproto.desc)
end
AvatarMember.RPCGetCarrierArmyList = function(self)
    self:CallServer("RPCGetCarrierArmyList")
end
AvatarMember.RPCGetCarrierArmyListResponse = function(self, msgId, sproto)
    self.myCarrierArmyList = {}
    for v_6, v_7 in ipairs(sproto.vehicleList) do
        if v_7.cfgId then
            if self.myCarrierArmyList[v_7.cfgId] == nil then
                self.myCarrierArmyList[v_7.cfgId] = {}
            end
            table.insert(self.myCarrierArmyList[v_7.cfgId], v_7.armyId)
        end
    end
end
AvatarMember.GetMyCarrierArmyNumByCfgId = function(self, carrierCfgId)
    local ret = 0
    if self.myCarrierArmyList[carrierCfgId] ~= nil then
        ret = #self.myCarrierArmyList[carrierCfgId]
    end
    return ret
end
AvatarMember.GetMyCarrierArmyNumByCfgType = function(self, carrierCfgType)
    local ret = 0
    for v_6, v_7 in pairs(army_config_carrier) do
        if v_7.type == carrierCfgType then
            ret = (ret + self:GetMyCarrierArmyNumByCfgId(v_7.id))
        end
    end
    return ret
end
AvatarMember.RPCUpdateGridViewConfig = function(self, info)
    self:CallServer("RPCUpdateGridViewConfig", info)
end
AvatarMember.RPCUpdateGridViewConfigResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.ON_GRIDVIEW_CONFIG_CHANGE)
end
AvatarMember.SetCustomerUnreadCount = function(self, num)
    self.serviceUnreadNum = num
    ClientRedDotMgr:SetValue("service", nil, self.serviceUnreadNum)
    ClientRedDotMgr:SetValue("settingService", nil, self.serviceUnreadNum)
end
AvatarMember.RPCCustomerUnreadCount = function(self)
    self:CallServer("RPCNotifyCustomerUnreadCount")
end
AvatarMember.RPCNotifyCustomerUnreadCountResponse = function(self, msgId, sproto)
    self:SetCustomerUnreadCount(sproto.unread)
end
AvatarMember.GetQuestionPaperNeedData = function(self)
    local avatarId = tostring(ClientProxy:GetAvatarId())
    local uid = UserData:GetString("SDK_CPUID", "")
    local power = tostring(ClientProxy:GetMoneyByField("power"))
    local roleName = (occupation_Sheet1[ClientProxy.roleId] and occupation_Sheet1[ClientProxy.roleId].name or "")
    local unionName = tostring(ClientProxy:GetUnionName())
    local isNation = ClientProxy:IsNation(self:GetUnionId())
    local officialName = Util.UnionOfficialType2Str(ClientProxy:GetUnionOfficialType(ClientProxy:GetAvatarId()), nil, isNation)
    local bornStateId = ClientProxy:GetBornStateId()
    local bornStateName = (map_region_map_region[bornStateId] and map_region_map_region[bornStateId].name or "")
    local _, state = MapHelper:GetRegion(MapHelper:GetCoordByInt(ClientProxy.mainCityCoord))
    local curStateName = (map_region_map_region[state] and map_region_map_region[state].name or "")
    local playerSource = tostring(SDKMgr:GetCreateOperationPlatform())
    local serverName = ClientProxy:GetServerName()
    local unionMemberNum = ClientProxy:GetUnionMemberNum()
    return string.format("q1=%s&q2=%s&q3=%s&q4=%s&q5=%s&q6=%s&q7=%s&q8=%s&q9=%s&q10=%s&q11=%s", avatarId, uid, power, CS.System.Uri.EscapeDataString(roleName), CS.System.Uri.EscapeDataString(unionName), CS.System.Uri.EscapeDataString(officialName), CS.System.Uri.EscapeDataString(bornStateName), CS.System.Uri.EscapeDataString(curStateName), playerSource, CS.System.Uri.EscapeDataString(serverName), unionMemberNum)
end
AvatarMember.RealOpenQuestionnaire = function(self, id, fallbackUrl)
    local url = nil
    local questionCfg = game_config_questionnaire[id]
    local appPackageRegion = OverseasHelper:GetAppPackageRegion()
    if questionCfg and appPackageRegion == OverseasHelper.AppPackageRegion.Korea then
        url = questionCfg.url_kr
    elseif questionCfg and appPackageRegion == OverseasHelper.AppPackageRegion.TraditionalChinese then
        url = questionCfg.url_hmt
    elseif questionCfg and appPackageRegion == OverseasHelper.AppPackageRegion.Vietnam then
        url = questionCfg.url_vn
    elseif questionCfg then
        url = questionCfg.url
    end
    url = (url or fallbackUrl)
    if not url then
        return
    end
    local hostNum = ClientProxy:GetMyHostNum()
    local avatarId = ClientProxy:GetAvatarId()
    local str = string.format("nslgM%xM%xM%xM890787jkj", avatarId, hostNum, id)
    local needData = ClientProxy:GetQuestionPaperNeedData()
    if WX_MINIGAME or TT_MINIGAME then
        local urlInfo = Util.Split(url, "/")
        local activityId = string.sub(urlInfo[#urlInfo], 1, -6)
        local wxInfo = Util.Split(game_config_common_config.questionnaire_wx_appid_path.content, ";")
        local appId = wxInfo[1]
        local path = string.format(wxInfo[2], activityId, str, needData)
        SDKMgr:OneSDK_OpenMiniProgramFromMiniProgram(appId, path)
    else
        local url = url .. string.format("?sojumpparm=%s&%s", str, needData)
        SDKMgr:OpenWebContainer(url)
    end
end
AvatarMember.ClickQuestionPaperImpl = function(self, questionData)
    if not questionData then
    else
        if not self:JudgeCfgIsOK(questionData) then
            MessageMgr:ShowMessageByName("common_is_expiration")
            return
        end
        UserData:SetPlayerInt("question_paperClickTime" .. tostring(questionData.id), TimeHelper:GetCurNaturalDay())
        ClientRedDotMgr:SetValue("question", nil, 0)
        MessageMgr:ShowMessageBox(nil, questionData.popContent, function()
            self:RealOpenQuestionnaire(questionData.id)
        end, function() end, MessageMgr:FormatMessageByName("common_question_confirm"))
        return
    end
end
AvatarMember.RPCSearchAvatarByName = function(self, name)
    self:CallServer("RPCSearchAvatarByName", { name = name })
end
AvatarMember.RPCSearchAvatarByNameResponse = function(self, msgId, sproto)
    GameEvent:Fire(GameEvent.ON_SEARCH_AVATAR_BY_NAEM_RET, sproto.avatarInfoList)
end
AvatarMember.SetMainUIChosenState = function(self, newState)
    self.mainUIChosenState = newState
end
AvatarMember.GetMainUIChosenState = function(self)
    return self.mainUIChosenState
end
AvatarMember.RPCNotifyGlobalSwitchResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        LogMgr:error("RPCNotifyGlobalSwitchResponse error %s", sproto.code)
        return
    end
    self.switchDataList = sproto.switchDataList
    self:UpdateGlobalSwitch()
end
AvatarMember.IsGlobalSwitchOpen = function(self, switchType)
    return self.globalSwitchMap[switchType]
end
AvatarMember.UpdateGlobalSwitch = function(self, withoutNotify)
    local oldSwitchMap = (self.globalSwitchMap or {})
    local changedId = {}
    self.globalSwitchMap = {}
    for v_7, v_8 in pairs(common_switch_switchConfig) do
        self.globalSwitchMap[v_7] = v_8.default
    end
    for v_7, v_8 in pairs(self.switchDataList) do
        self.globalSwitchMap[v_8.switchType] = v_8.val
    end
    self:RefreshBadgeWallSwitchRedDot()
    if withoutNotify then
        return
    end
    for v_7, v_8 in pairs(self.globalSwitchMap) do
        if v_8 ~= oldSwitchMap[v_7] then
            changedId[v_7] = true
        end
    end
    GameEvent:Fire(GameEvent.ON_GLOBAL_SWITCH_CHANGE, changedId)
end
AvatarMember.RPCPlayerReport = function(self, info)
    self:CallServer("RPCPlayerReport", info)
end
AvatarMember.RPCPlayerReportResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    MessageMgr:ShowErrorCode(ErrCode.REPORT_SUCCESS_RET)
    GameEvent:Fire(GameEvent.ON_PLAYER_REPORT_SUCCESS)
end
AvatarMember.GetPushMessageSwitch = function(self)
    local pushState = UserData:GetString("PUSH_STATE")
    local len = #pushState
    local cfgSize = table.Length(game_config_push_config)
    local oldSize = math.min(len, cfgSize)
    local result = {}
    for i_9 = 1, oldSize do
        result[i_9] = string.sub(pushState, i_9, i_9)
    end
    for i_9 = (oldSize + 1), cfgSize do
        result[i_9] = game_config_push_config[i_9].default_value
    end
    for i_9 = 1, #game_config_push_config do
        local cfg = game_config_push_config[i_9]
        if cfg and cfg.batchControlPushTypes then
            local mainVal = result[i_9]
            for v_15, v_16 in ipairs(cfg.batchControlPushTypes) do
                result[v_16] = mainVal
            end
        end
    end
    return table.concat(result)
end
AvatarMember.GetPushMessageSwitchRequest = function(self)
    local pushState = UserData:GetString("PUSH_STATE")
    local request = { switchInfo = {} }
    if pushState == "" then
        for v_6, v_7 in ipairs(game_config_push_config) do
            pushState = pushState .. v_7.default_value
        end
    end
    if string.len(pushState) < #game_config_push_config then
        for i_6 = (#pushState + 1), #game_config_push_config do
            local cfg = game_config_push_config[i_6]
            if cfg then
                pushState = pushState .. game_config_push_config[i_6].default_value
            end
        end
    end
    local pushStateTab = {}
    for i_7 = 1, string.len(pushState) do
        pushStateTab[i_7] = string.sub(pushState, i_7, i_7)
    end
    for i_7 = 1, #game_config_push_config do
        local cfg = game_config_push_config[i_7]
        if cfg and cfg.batchControlPushTypes then
            local mainVal = pushStateTab[i_7]
            for v_13, v_14 in ipairs(cfg.batchControlPushTypes) do
                pushStateTab[v_14] = mainVal
            end
        end
    end
    for i_7 = 1, #game_config_push_config do
        local switchInfo = { type = i_7, val = tonumber(pushStateTab[i_7]) == 1 }
        table.insert(request.switchInfo, switchInfo)
    end
    UserData:SetString("PUSH_STATE", table.concat(pushStateTab, ""))
    return request
end
AvatarMember.SRPC_RPCSetPushMessageSwitch = function(self)
    local request = self:GetPushMessageSwitchRequest()
    self:CallServer("SRPC_RPCSetPushMessageSwitch", request)
end
AvatarMember.SRPC_RPCSetPushMessageSwitchResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMember["RPCInputGiftCode"] = function(self, giftCode)
    self:CallServer("RPCInputGiftCode", { giftCode = giftCode })
end
AvatarMember["RPCInputGiftCodeResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.ON_GIFT_CODE_USE_SUCCESS_RET)
end
AvatarMember["RPCInterfaceClickFlow"] = function(self, icon_name)
    local timeLimit = (tonumber(game_config_common_config.interface_click_flow_rate_limit.content) or 3)
    if self:CheckFlowFuncTimeLimit(self.interfaceClickInfo, timeLimit) then
        return
    end
    self:CallServer("RPCInterfaceClickFlow", { icon_name = icon_name })
end
AvatarMember["CheckFlowFuncTimeLimit"] = function(self, info, limitNum)
    local curTimestamp = Util.GetCurTimestamp()
    local timeDiff = (curTimestamp - info.lastTimeStamp)
    if timeDiff < 1 then
        info.clickCount = (info.clickCount + 1)
        if limitNum < info.clickCount then
            return true
        end
    else
        info.clickCount = 1
        info.lastTimeStamp = curTimestamp
    end
    return false
end
AvatarMember["RPCScreenMonitorFlow"] = function(self, proto)
    self:CallServer("RPCScreenMonitorFlow", proto)
end
AvatarMember["RPCFeedbackPopupSelected"] = function(self, request)
    self:CallServer("RPCFeedbackPopupSelected", request)
end
AvatarMember["RPCNotifyPositiveFeedbackPopupResponse"] = function(self, msgId, sproto)
    local isRatingOpen = CS.GameReloginData.GetServerExtraData("IsRatingOpen") == "true"
    if isRatingOpen then
        self.isPositiveFeedback = true
    end
end
AvatarMember["NeedOpenRating"] = function(self)
    local isRatingOpen = CS.GameReloginData.GetServerExtraData("IsRatingOpen") == "true"
    local platformCheck = Util.GetPlatform() ~= CommonConst.Platform.PC
    return (self.isPositiveFeedback and (isRatingOpen and platformCheck))
end
AvatarMember["OnCongrasTipsHide"] = function(self)
    if OverseasHelper:IsOverseasMode() and self:NeedOpenRating() and not GuideMgr:HasRuningGuide() then
        ClientProxy.isPositiveFeedback = false
        SDKMgr:ShowRating(false)
    end
end
AvatarMember["GetMyHostNum"] = function(self)
    return (tonumber(CS.GameReloginData.GetServerExtraData("SERVER_HOST_NUM")) or 0)
end
AvatarMember["GenSandboxReplayFlow"] = function(self, actType, playTime, date, speed)
    if (Util.GetCurTimestamp() - self.lastGenSandboxFlowTimeStamp) < 1 then
        return
    end
    self.lastGenSandboxFlowTimeStamp = Util.GetCurTimestamp()
    self:CallServer("RPCSandboxReplayFlow", { actType = actType, playTime = playTime, date = date, speed = speed })
end
AvatarMember["SRPC_UserSettingHabitsBIReport"] = function(self, data)
    LogMgr:print_r("SRPC_UserSettingHabitsBIReport data:%s", data)
    self:CallServer("SRPC_UserSettingHabitsBIReport", data)
end
AvatarMember["SRPC_MicrogameGuideBIReport"] = function(self, data)
    LogMgr:print_r("SRPC_MicrogameGuideBIReport data:%s", data)
    self:CallServer("SRPC_MicrogameGuideBIReport", data)
end
AvatarMember["SRPC_MicrogamePregameBIReport"] = function(self, data)
    LogMgr:print_r("SRPC_MicrogamePregameBIReport data:%s", data)
    self:CallServer("SRPC_MicrogamePregameBIReport", data)
end
AvatarMember["SRPC_UserOpenHeroInfoHabitsBIReport"] = function(self, data)
    local nowTime = CSTime.realtimeSinceStartupAsDouble
    if 0.5 < (nowTime - self.lastOpenHeroInfoTime) then
        LogMgr:print_r("SRPC_UserOpenHeroInfoHabitsBIReport data:%s", data)
        self:CallServer("SRPC_UserOpenHeroInfoHabitsBIReport", data)
        self.lastOpenHeroInfoTime = nowTime
    end
end
AvatarMember["SRPC_HeroStoryClickHabitsBIReport"] = function(self, act_type, chapter_id, text_id, auto_play, skip)
    if act_type == 0 and self.heroStoryActTypeMap[act_type] then
        return
    end
    self.heroStoryActTypeMap[act_type] = true
    local data = { act_type = act_type, text_id = text_id, chapter_id = chapter_id, auto_play = auto_play, skip = skip }
    LogMgr:print_r("SRPC_HeroStoryClickHabitsBIReport data:%s", data)
    self:CallServer("SRPC_HeroStoryClickHabitsBIReport", data)
end
AvatarMember["SRPC_ClickActivityorRechargeTabReport"] = function(self, tab_name)
    local data = { tab_name = tab_name }
    LogMgr:print_r("SRPC_ClickActivityorRechargeTabReport data:%s", data)
    self:CallServer("SRPC_ClickActivityorRechargeTabReport", data)
end
AvatarMember["SRPC_UserLoadingOpenOrCloseActivityBIReport"] = function(self, icon_name, act_type)
    local data = { icon_name = icon_name, act_type = act_type }
    LogMgr:print_r("SRPC_UserLoadingOpenOrCloseActivityBIReport data:%s", data)
    self:CallServer("SRPC_UserLoadingOpenOrCloseActivityBIReport", data)
end
AvatarMember["SRPC_UserShareInfoDetailBIReport"] = function(self, link_id, type, detail)
    local day = UserData:GetPlayerInt("SRPC_UserShareInfoDetailBIReportDay", -1)
    if day ~= TimeHelper:GetCurDay() then
        UserData:SetPlayerInt("SRPC_UserShareInfoDetailBIReport", 0)
        UserData:SetPlayerInt("SRPC_UserShareInfoDetailBIReportDay", TimeHelper:GetCurDay())
    end
    local num = UserData:GetPlayerInt("SRPC_UserShareInfoDetailBIReport", 0)
    if num < 10 then
        local data = { link_id = link_id, type = type, detail = detail }
        LogMgr:print_r("SRPC_UserShareInfoDetailBIReport data:%s", data)
        self:CallServer("SRPC_UserShareInfoDetailBIReport", data)
        UserData:SetPlayerInt("SRPC_UserShareInfoDetailBIReport", (num + 1))
    end
end
AvatarMember["RPCGetTransportCdEndtime"] = function(self)
    self:CallServer("RPCGetTransportCdEndtime")
end
AvatarMember["RPCGetTransportCdEndtimeResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCGetTransportCdEndtimeResponse %s", sproto)
    self.transportCdEndtime = (sproto.transportCdEndtime or 0)
end
AvatarMember["CurGenderState"] = function(self)
    return self.genderState
end
AvatarMember["ReqGenderConfirm"] = function(self)
    self:CallServer("RPCGenderConfirm")
end
AvatarMember["RPCGenderConfirmResponse"] = function(self, msgId, sproto)
    self.genderState = (sproto.genderState or CommonConst.GenderState.None)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        self.genderState = CommonConst.GenderState.None
    end
    ClientProxy:SRPC_GetMyBadgeData({ [1] = BadgeHelper.BadgeType2BadgeId.Gender }, true)
    GameEvent:Fire(GameEvent.ON_GENDER_CONFIRM_RET, sproto)
end
AvatarMember["ReqCancelGenderConfirm"] = function(self)
    self:CallServer("RPCCancelGenderConfirm")
end
AvatarMember["RPCCancelGenderConfirmResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.genderState = CommonConst.GenderState.None
    ClientProxy:SRPC_GetMyBadgeData({ [1] = BadgeHelper.BadgeType2BadgeId.Gender }, true)
    GameEvent:Fire(GameEvent.ON_GENDER_CONFIRM_CANCEL)
end
AvatarMember["IsGenderStateOpen"] = function(self)
    return ClientProxy:IsGlobalSwitchOpen(common_switch_switchType.GenderConfirmType.content)
end
AvatarMember["CheckIsWoman"] = function(self, genderState)
    return (self:IsGenderStateOpen() and (genderState and genderState == CommonConst.GenderState.Woman))
end
AvatarMember["GetSelfPlayerDays"] = function(self)
    return math.ceil(((Util.GetCurTimestamp() - ClientProxy.personalInfo.createTimestamp) / Util.GetOneDaySeconds()))
end
AvatarMember["GetLastAppVersionVal"] = function(self)
    return self.app_update_target
end
AvatarMember["GetCurManorBgm"] = function(self)
    if not self.mainCityBGM or self.mainCityBGM == "" then
        return "Music_City_Default"
    end
    return self.mainCityBGM
end
AvatarMember["ChangeManorBgm"] = function(self, bgmKey, skinId)
    ClientProxy:RPCUpdateGridViewConfig({ mainCityBGM = bgmKey })
    UserData:SetAccountInt("ManorBgmActiveSkinId", (skinId or 0))
    GameEvent:Fire(GameEvent.ON_MANOR_BGM_CHANGE, (skinId or 0))
end
AvatarMember["RefreshAppUpdateRedDot"] = function(self)
    if AppDownloadHelper:IsNeedUpdate() then
        local lastVersion = UserData:GetInt("AppDownloadHelperLastVersion", 0)
        if lastVersion and lastVersion == AppDownloadHelper.TargetAppVersionValue then
            ClientRedDotMgr:SetValue("appUpdate", nil, 0)
        else
            ClientRedDotMgr:SetValue("appUpdate", nil, 1)
        end
    else
        if AppDownloadHelper:HasReward() then
            ClientRedDotMgr:SetValue("appUpdate", nil, 1)
        else
            ClientRedDotMgr:SetValue("appUpdate", nil, 0)
        end
    end
end
AvatarMember["RefreshWenDingRedDot"] = function(self, star)
    if 0 < star and not GVGHelper:IsInGVGMode() then
        ClientRedDotMgr:SetValue("settingHead", { "WenDing", [1] = CommonConst.AppearanceType.ChatSkin }, (UserData:GetPlayerBool("PerSonalTouMingSetting", true) and 1 or 0))
    end
end
AvatarMember["SRPC_GetAppUpdateTargetVersionReward"] = function(self, version)
    self:CallServer("SRPC_GetAppUpdateTargetVersionReward", { version = version })
end
AvatarMember["SRPC_GetAppUpdateTargetVersionRewardResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMember["RPCUserClientSettingBIReport"] = function(self, settingDiff, biType)
    if biType then
        local i = { type = biType }
        self:CallServer("RPCUserClientSettingBIReport", i)
        return
    end
    local proto = {}
    for v_7, v_8 in pairs(settingDiff) do
        local switch_status = v_8
        if type(v_8) == "boolean" then
            if v_8 then
                switch_status = 1
            else
                switch_status = 0
            end
        end
        table.insert(proto, { switch_status = switch_status, switch_name = v_7, precision = SettingMgr:GetScreenEffect(), horizon_setting = NSLGPlayerPrefs.GetInt("ScreenOrientationType", 2) })
    end
    self:CallServer("RPCUserClientSettingBIReport", { settingBI = proto })
end
AvatarMember["CheckIsOpenByHostNumRange"] = function(self, hostnum_range)
    if hostnum_range then
        for v_5, v_6 in ipairs(hostnum_range) do
            local startServer = v_6[1]
            local endServer = v_6[2]
            local serverId = CS.GameReloginData.serverId
            if startServer <= serverId and serverId <= endServer then
                return true
            end
        end
    end
    return false
end
AvatarMember["ModifyDanmakuSwitch"] = function(self, isShowDanmaku)
    local value = (isShowDanmaku and 1 or 0)
    self:RPCUpdateSimpleSwitches({ isShowDanmaku = value })
end
AvatarMember["ModifyNotificationSwitch"] = function(self, isOpen)
    local value = (isOpen and 1 or 0)
    self:RPCUpdateSimpleSwitches({ isMonthlyCardGiftNotifyUnion = value })
end
AvatarMember["RPCUpdateSimpleSwitches"] = function(self, kvs)
    local modify = {}
    for v_6, v_7 in pairs(kvs) do
        table.insert(modify, { key = v_6, val = v_7 })
    end
    self:CallServer("RPCUpdateSimpleSwitches", { modify = modify })
end
AvatarMember["RPCUpdateSimpleSwitchesResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
    end
end
AvatarMember["SRPC_RPCGetAvatarPreviousSeasonInfo"] = function(self)
    self:CallServer("SRPC_RPCGetAvatarPreviousSeasonInfo")
end
AvatarMember["SRPC_RPCGetAvatarPreviousSeasonInfoResponse"] = function(self, msgId, sproto)
    self.previousSeasonInfo = sproto
    self.previousSeasonSettleType = sproto.previousRewardType
end
AvatarMember["GetPreviousSeasonRewardType"] = function(self)
    return (self.previousSeasonInfo and self.previousSeasonInfo.previousRewardType)
end
AvatarMember["GetPreviousSeasonIsChampion"] = function(self)
    return (self.previousSeasonInfo and ClientProxy.previousSeasonInfo.previousSeasonIsChampion)
end
AvatarMember["GetServerRedDotInfoByKey"] = function(self, key)
    return self.serverRedDotDic[key]
end
AvatarMember["RPCGetAllServerRedDotInfo"] = function(self)
    LogMgr:print_r("RPCGetAllServerRedDotInfo ")
    self:CallServer("RPCGetAllServerRedDotInfo")
end
AvatarMember["RPCGetAllServerRedDotInfoResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCGetAllServerRedDotInfoResponse sproto:%s ", sproto)
    local changeHeoNewRedDotList = {}
    for v_7, v_8 in ipairs((sproto.redDotInfoList or {})) do
        self.serverRedDotDic[v_8.key] = v_8.val
        local number, word = UIUtil:SplitStringNumWord(v_8.key)
        if word and word[1] == CommonConst.ServerRedDotName.heroNewRedDotEndTime then
            table.insert(changeHeoNewRedDotList, (number and number[1] or 0))
        end
    end
    for v_7, v_8 in ipairs(changeHeoNewRedDotList) do
        ClientProxy:RefreshHeroDetailRedDot(v_8)
    end
end
AvatarMember["RPCSetServerRedDotInfo"] = function(self, key, cfgTs)
    LogMgr:print_r("RPCSetServerRedDotInfo key:%s ", key)
    self:CallServer("RPCSetServerRedDotInfo", { key = key, cfgTs = cfgTs })
end
AvatarMember["RPCSetServerRedDotInfoResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCSetServerRedDotInfoResponse sproto:%s ", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.serverRedDotDic[sproto.key] = Util.GetCurTimestamp()
    local number, word = UIUtil:SplitStringNumWord(sproto.key)
    if word and word[1] == CommonConst.ServerRedDotName.heroNewRedDotEndTime then
        local heroId = (number and number[1] or 0)
        ClientProxy:RefreshHeroDetailRedDot(heroId)
    end
end
AvatarMember["IsCopySkillSystemOpen"] = function(self)
    return ScenarioSeasonManageHelper:CheckFuncOpenInScenario("open_select_shadow_skill")
end
AvatarMember["DRPC_ShadowCopySkill_GetBaseInfo"] = function(self)
    if not self:IsCopySkillSystemOpen() then
        return
    end
    self:CallServer("DRPC_ShadowCopySkill_GetBaseInfo")
end
AvatarMember["DRPC_ShadowCopySkill_GetBaseInfoResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.lastSelectCopySkillTimes = (self.lastSelectCopySkillTimes or {})
    for v_6, v_7 in ipairs((sproto.shadowInfo or {})) do
        self.lastSelectCopySkillTimes[v_7.dropId] = v_7.lastSelectSkillTime
    end
end
AvatarMember["GetLastSelectCopySkillTime"] = function(self, skillId)
    if not self:IsCopySkillSystemOpen() then
        return 0
    end
    if not self.lastSelectCopySkillTimes then
        return 0
    end
    local dropId = HeroAndSkillHelper:GetYingCopySkillDropId(skillId)
    if not dropId then
        return 0
    end
    return (self.lastSelectCopySkillTimes[dropId] or 0)
end
AvatarMember["DRPC_ShadowCopySkill_ExchangeCopySkill"] = function(self, originSkillId, targetSkillId)
    if not self:IsCopySkillSystemOpen() then
        return
    end
    self:CallServer("DRPC_ShadowCopySkill_ExchangeCopySkill", { originSkillId = originSkillId, skillId = targetSkillId })
end
AvatarMember["DRPC_ShadowCopySkill_ExchangeCopySkillResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.lastSelectCopySkillTimes = (self.lastSelectCopySkillTimes or {})
    for v_6, v_7 in ipairs((sproto.shadowInfo or {})) do
        self.lastSelectCopySkillTimes[v_7.dropId] = v_7.lastSelectSkillTime
    end
    GameEvent:Fire(GameEvent.ON_AVATAR_SKILL_LIST_CHANGE)
end
AvatarMember["GetAvatarMainCityConstructionId"] = function(self)
    return self:GetMainCityCfgId()
end
AvatarMember["SRPC_SetAutoPredetermineAttackCity"] = function(self, b)
    self:CallServer("SRPC_SetAutoPredetermineAttackCity", { isAutoPredetermineAttackCity = b })
end
AvatarMember["IsSingleBlockMainCity"] = function(self, constructionId)
    constructionId = (constructionId or self:GetAvatarMainCityConstructionId())
    return BuildHelper:IsSingleBlockMainCity(constructionId)
end
AvatarMember["GetMainCityModelPath"] = function(self)
    local cfg = map_structure_construction[self:GetAvatarMainCityConstructionId()]
    return cfg.model
end
AvatarMember["GetBuildAppearance"] = function(self, buildInfo)
    local cfgId = buildInfo.buildCfgId
    if cfgId then
        local cfg = map_structure_construction[cfgId]
        if cfg then
            if buildInfo.buildSkin and buildInfo.buildSkin ~= 0 then
                return self:FixAppearanceId(buildInfo.buildSkin, CommonConst.AppearanceType.MainCitySkin, cfgId)
            end
            if cfg.default_appearance_id then
                return self:FixAppearanceId(cfg.default_appearance_id, CommonConst.AppearanceType.MainCitySkin, cfgId)
            end
        end
    end
    return nil
end
AvatarMember["FixAppearanceId"] = function(self, appearanceId, appearanceType, cfgId)
    if appearanceType == CommonConst.AppearanceType.MainCitySkin then
        local cfg = appearance_appearance[appearanceId]
        if cfg and cfg.mini_skin and self:IsSingleBlockMainCity(cfgId) then
            return cfg.mini_skin
        end
    end
    return appearanceId
end
AvatarMember["SRPC_SetAutoPredetermineAttackCityResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.ON_UNION_BATTLE_AUTO_ORDER_STATE_CHANGE, sproto.isAutoPredetermineAttackCity)
end
AvatarMember["SRPC_EquipBadge"] = function(self, badgeId, extra)
    LogMgr:print_r("SRPC_EquipBadge badgeId:%s extra %s", badgeId, extra)
    self:CallServer("SRPC_EquipBadge", { badgeId = badgeId, extra = extra })
end
AvatarMember["SRPC_EquipBadgeResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_EquipBadgeResponse sproto:%s ", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        GameEvent:Fire(GameEvent.ON_GET_MY_BADGE_INFO)
        return
    end
    self:UpdateBadgeUseInfo(sproto)
    GameEvent:Fire(GameEvent.ON_GET_MY_BADGE_INFO)
end
AvatarMember["SRPC_GetMyBadgeData"] = function(self, badgeIdList, force)
    LogMgr:print_r("SRPC_GetMyBadgeData badgeIdList:%s", badgeIdList)
    if not badgeIdList or #badgeIdList == 0 then
        return
    end
    local cdLimit = (tonumber(badge_const.request_badge_type_info_cd.content) or 10)
    local isHaveNew = false
    for v_8, v_9 in ipairs(badgeIdList) do
        if not self.lastGetBadgeDataTimestamp[v_9] or cdLimit < (Util.GetCurTimestamp() - self.lastGetBadgeDataTimestamp[v_9]) then
            isHaveNew = true
            break
        end
    end
    for v_8, v_9 in ipairs(badgeIdList) do
        self.lastGetBadgeDataTimestamp[v_9] = Util.GetCurTimestamp()
    end
    if isHaveNew or force then
        self:CallServer("SRPC_GetMyBadgeData", { badgeIdList = badgeIdList })
    end
end
AvatarMember["SRPC_GetMyBadgeDataResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_GetMyBadgeDataResponse sproto:%s ", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    for v_6, v_7 in ipairs((sproto.badgeInfoList or {})) do
        local badgeId = v_7.badgeId
        local extraData = v_7.myBadgeData
        if BadgeHelper:IsHeroRankBadge(badgeId) or BadgeHelper:IsHeroProficiencyBadge(badgeId) then
            local heroBadgeDic = self:GetHeroBadgeDicByBadgeId(badgeId)
            local tmpData = self:GetHeroBadgeExtraDataByBadgeId(badgeId, extraData)
            local isRecordData = (tmpData and tmpData.heroId)
            if tmpData and BadgeHelper:IsHeroProficiencyBadge(badgeId) then
                local badgeLv = BadgeHelper:GetBadgeLevelByBattleCnt((tmpData.cnt or 0))
                if isRecordData then
                    isRecordData = 1 <= badgeLv
                end
            end
            if isRecordData then
                heroBadgeDic[tmpData.heroId] = extraData
            end
        else
            if BadgeHelper:IsFellowShipBadge(badgeId) then
                for v_13, v_14 in pairs(sproto.badgeInfoList) do
                    if badgeId == BadgeHelper.BadgeType2BadgeId.AccLeader and v_14.myBadgeData.accLeaderBadgeData then
                        self.fellowShipBadgeInfo.accLeaderBadgeData = v_14.myBadgeData.accLeaderBadgeData
                        local lv = v_14.myBadgeData.accLeaderBadgeData.accOfficialLv
                        if 0 < lv then
                            local badgeConfig = housekeeper_leader_right[lv]
                            if badgeConfig and badgeConfig.unlockBadgeId ~= 0 then
                                self.otherBadgeDic[badgeId] = extraData
                            end
                        end
                    else
                        if badgeId == BadgeHelper.BadgeType2BadgeId.AccOfficer and v_14.myBadgeData.accOfficalBadgeData then
                            self.fellowShipBadgeInfo.accOfficalBadgeData = v_14.myBadgeData.accOfficalBadgeData
                            local lv = v_14.myBadgeData.accOfficalBadgeData.accOfficialLv
                            if 0 < lv then
                                local badgeConfig = housekeeper_manager_right[lv]
                                if badgeConfig and badgeConfig.unlockBadgeId ~= 0 then
                                    self.otherBadgeDic[badgeId] = extraData
                                end
                            end
                        end
                    end
                end
            else
                self.otherBadgeDic[badgeId] = extraData
            end
        end
    end
    self:UpdateBadgeUseInfo(sproto)
    if sproto.finish then
        GameEvent:Fire(GameEvent.ON_GET_MY_BADGE_INFO)
    end
end
AvatarMember["GetHeroBadgeDicByBadgeId"] = function(self, badgeId)
    if badgeId == BadgeHelper.BadgeType2BadgeId.HeroCnt then
        return self.badgeHeroCntDic
    else
        if badgeId == BadgeHelper.BadgeType2BadgeId.HeroNationalRank then
            return self.badgeHeroNationRankDic
        else
            if badgeId == BadgeHelper.BadgeType2BadgeId.HeroProvinceRank then
                return self.badgeHeroProvinceRankDic
            else
                if badgeId == BadgeHelper.BadgeType2BadgeId.HeroCityRank then
                    return self.badgeHeroCityRankDic
                end
            end
        end
    end
end
AvatarMember["GetOtherBadgeDic"] = function(self)
    return self.otherBadgeDic
end
AvatarMember["SetBadgeWallList"] = function(self, badgeWallList)
    self.badgeWallList = BadgeWallHelper:NormalizeShowList(badgeWallList)
end
AvatarMember["GetBadgeWallList"] = function(self)
    self:SetBadgeWallList(self.badgeWallList)
    return self.badgeWallList
end
AvatarMember["SetPersonalHomeDefaultWallType"] = function(self, personalHomeDefaultWallType)
    if personalHomeDefaultWallType ~= CommonConst.PersonalHomeDefaultWallType.BadgeWall and personalHomeDefaultWallType ~= CommonConst.PersonalHomeDefaultWallType.DataWall then
        personalHomeDefaultWallType = CommonConst.PersonalHomeDefaultWallType.DataWall
    end
    self.personalHomeDefaultWallType = personalHomeDefaultWallType
    self:RefreshBadgeWallSwitchRedDot()
end
AvatarMember["GetPersonalHomeDefaultWallType"] = function(self)
    return (self.personalHomeDefaultWallType or CommonConst.PersonalHomeDefaultWallType.DataWall)
end
AvatarMember["RefreshBadgeWallSwitchRedDot"] = function(self)
    local isShow = (self:IsGlobalSwitchOpen(common_switch_switchType.BadgeFuncClient.content) and (self:GetPersonalHomeDefaultWallType() ~= CommonConst.PersonalHomeDefaultWallType.BadgeWall and UserData:GetPlayerBool(BadgeWallSwitchRedDotKey, true)))
    ClientRedDotMgr:SetValue("badgeWallSwitch", nil, (isShow and 1 or 0))
end
AvatarMember["SetBadgeWallAutoEquipFirstBadge"] = function(self, equipFirstBadge)
    self.badgeWallAutoEquipFirstBadge = equipFirstBadge == true
end
AvatarMember["GetBadgeWallAutoEquipFirstBadge"] = function(self)
    return self.badgeWallAutoEquipFirstBadge == true
end
AvatarMember["SetAvatarBadgeInfo"] = function(self, badgeInfo)
    badgeInfo = (badgeInfo or {})
    if badgeInfo.currentUseBadgeId ~= nil then
        self.currentUseBadgeId = badgeInfo.currentUseBadgeId
    end
    if badgeInfo.currentUseBadgeExtraData ~= nil then
        self.currentUseBadgeExtraData = badgeInfo.currentUseBadgeExtraData
    end
    if badgeInfo.badgeWallList then
        self:SetBadgeWallList(badgeInfo.badgeWallList)
    end
    if badgeInfo.personalHomeDefaultWallType ~= nil then
        self:SetPersonalHomeDefaultWallType(badgeInfo.personalHomeDefaultWallType)
    end
end
AvatarMember["UpdateBadgeUseInfo"] = function(self, sproto)
    if sproto.currentUseBadgeId ~= nil then
        self.currentUseBadgeId = sproto.currentUseBadgeId
    end
    if sproto.currentUseBadgeExtraData ~= nil then
        self.currentUseBadgeExtraData = sproto.currentUseBadgeExtraData
    end
    local badgeWallInfoChanged = false
    if sproto.badgeWallList then
        self:SetBadgeWallList(sproto.badgeWallList)
        badgeWallInfoChanged = true
    end
    if sproto.personalHomeDefaultWallType ~= nil then
        self:SetPersonalHomeDefaultWallType(sproto.personalHomeDefaultWallType)
        badgeWallInfoChanged = true
    end
    if sproto.equipFirstBadge ~= nil then
        self:SetBadgeWallAutoEquipFirstBadge(sproto.equipFirstBadge)
        badgeWallInfoChanged = true
    end
    if badgeWallInfoChanged then
        GameEvent:Fire(GameEvent.ON_BADGE_SHOW_INFO_UPDATE)
    end
end
AvatarMember["GetHeroBadgeExtraDataByBadgeId"] = function(self, badgeId, extraData)
    if badgeId == BadgeHelper.BadgeType2BadgeId.HeroCnt then
        return extraData.heroCntBadgeData
    else
        if badgeId == BadgeHelper.BadgeType2BadgeId.HeroNationalRank then
            return extraData.heroNationalRankBadgeData
        else
            if badgeId == BadgeHelper.BadgeType2BadgeId.HeroProvinceRank then
                return extraData.heroProvinceRankBadgeData
            else
                if badgeId == BadgeHelper.BadgeType2BadgeId.HeroCityRank then
                    return extraData.heroCityRankBadgeData
                end
            end
        end
    end
end
AvatarMember["SRPC_UnEquipBadge"] = function(self)
    LogMgr:print_r("SRPC_UnEquipBadge")
    self:CallServer("SRPC_UnEquipBadge")
end
AvatarMember["SRPC_UnEquipBadgeResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_UnEquipBadgeResponse sproto:%s ", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        return
    end
    sproto.currentUseBadgeId = 0
    sproto.currentUseBadgeExtraData = {}
    self:UpdateBadgeUseInfo(sproto)
    GameEvent:Fire(GameEvent.ON_GET_MY_BADGE_INFO)
end
AvatarMember["SRPC_GetBadgeWall"] = function(self)
    LogMgr:print_r("SRPC_GetBadgeWall")
    self:CallServer("SRPC_GetBadgeWall")
end
AvatarMember["SRPC_GetBadgeWallResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_GetBadgeWallResponse sproto:%s ", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self:UpdateBadgeUseInfo(sproto)
    GameEvent:Fire(GameEvent.ON_GET_BADGE_WALL_RESPONSE)
end
AvatarMember["SRPC_EquipBadgeWall"] = function(self, badgeWallList, equipFirstBadge)
    LogMgr:print_r("SRPC_EquipBadgeWall badgeWallList:%s equipFirstBadge:%s", badgeWallList, equipFirstBadge)
    local _tbl_1 = { badgeWallList = badgeWallList, equipFirstBadge = equipFirstBadge == true }
    self:CallServer("SRPC_EquipBadgeWall", _tbl_1)
end
AvatarMember["SRPC_EquipBadgeWallResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_EquipBadgeWallResponse sproto:%s ", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self:UpdateBadgeUseInfo(sproto)
    if sproto.equipFirstBadge == true then
        local firstBadgeId = nil
        for v_7, v_8 in ipairs((sproto.badgeWallList or {})) do
            if v_8.slot == 1 and v_8.badgeId and 0 < v_8.badgeId then
                firstBadgeId = v_8.badgeId
                break
            end
        end
        if firstBadgeId then
            self:SRPC_GetMyBadgeData({ [1] = firstBadgeId }, true)
        end
    end
    GameEvent:Fire(GameEvent.ON_GET_MY_BADGE_INFO)
end
AvatarMember["SRPC_SetPersonalHomeDefaultWallType"] = function(self, personalHomeDefaultWallType)
    LogMgr:print_r("SRPC_SetPersonalHomeDefaultWallType personalHomeDefaultWallType:%s", personalHomeDefaultWallType)
    self:CallServer("SRPC_SetPersonalHomeDefaultWallType", { personalHomeDefaultWallType = personalHomeDefaultWallType })
end
AvatarMember["SRPC_SetPersonalHomeDefaultWallTypeResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_SetPersonalHomeDefaultWallTypeResponse sproto:%s ", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self:UpdateBadgeUseInfo(sproto)
    GameEvent:Fire(GameEvent.ON_GET_MY_BADGE_INFO)
end
AvatarMember["SRPC_GetHeoEquipBadge"] = function(self, heroIdList)
    LogMgr:print_r("SRPC_GetHeoEquipBadge %s", heroIdList)
    local cdLimit = (tonumber(badge_const.request_badge_type_info_cd.content) or 10)
    local needRequest = false
    for v_7, v_8 in ipairs(heroIdList) do
        if not self.lastRequestHeroBadge[v_8] or cdLimit < (Util.GetCurTimestamp() - self.lastRequestHeroBadge[v_8]) then
            needRequest = true
            break
        end
    end
    if needRequest then
        for v_7, v_8 in ipairs(heroIdList) do
            self.lastRequestHeroBadge[v_8] = Util.GetCurTimestamp()
        end
        self:CallServer("SRPC_GetHeoEquipBadge", { heroIdList = heroIdList })
    end
end
AvatarMember["SRPC_GetHeoEquipBadgeResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_GetHeoEquipBadgeResponse sproto:%s ", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        return
    end
    local heroIds = {}
    for v_7, v_8 in ipairs((sproto.heroEquipBadgeDataList or {})) do
        self.heroEquipBadgeDataDic[v_8.heroId] = v_8.badgeId
        table.insert(heroIds, v_8.heroId)
    end
    GameEvent:Fire(GameEvent.ON_GET_MANY_HERO_BADGE_INFO, heroIds)
end
AvatarMember["SRPC_HeroEquipTargetBadge"] = function(self, heroId, badgeId)
    LogMgr:print_r("SRPC_HeroEquipTargetBadge %s %s", heroId, badgeId)
    self:CallServer("SRPC_HeroEquipTargetBadge", { heroId = heroId, badgeId = badgeId })
end
AvatarMember["SRPC_HeroEquipTargetBadgeResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_HeroEquipTargetBadgeResponse sproto:%s ", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        return
    end
    self.heroEquipBadgeDataDic[sproto.heroId] = sproto.badgeId
    GameEvent:Fire(GameEvent.ON_CHANGE_ONE_HERO_BADGE_INFO, sproto.heroId)
end
AvatarMember["GetHeroEquipBadgeIdByHeroId"] = function(self, heroId)
    return self.heroEquipBadgeDataDic[heroId]
end
AvatarMember["GetHeroProficiencyBadgeDataByHeroId"] = function(self, heroId)
    return self.badgeHeroCntDic[heroId]
end
AvatarMember["GetHeroBadgeDataByHeroIdAndType"] = function(self, heroId, badgeId)
    local dic = self:GetHeroBadgeDicByBadgeId(badgeId)
    return (dic and dic[heroId] or nil)
end
AvatarMember["SRPC_HeroUnEquipBadge"] = function(self, heroId)
    LogMgr:print_r("SRPC_HeroUnEquipBadge %s", heroId)
    self:CallServer("SRPC_HeroUnEquipBadge", { heroId = heroId })
end
AvatarMember["SRPC_HeroUnEquipBadgeResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_HeroUnEquipBadgeResponse sproto:%s ", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        return
    end
    self.heroEquipBadgeDataDic[sproto.heroId] = nil
    GameEvent:Fire(GameEvent.ON_CHANGE_ONE_HERO_BADGE_INFO, sproto.heroId)
end
AvatarMember["GetMyBadgeUseInfo"] = function(self)
    return self.currentUseBadgeId, self.currentUseBadgeExtraData
end
AvatarMember["IsCurUseBadgeByInfo"] = function(self, badgeId, extraInfo)
    local useBadgeId, useExtraData = self:GetMyBadgeUseInfo()
    return self:IsSameBadgeInfo(useBadgeId, useExtraData, badgeId, extraInfo)
end
AvatarMember["IsCurHeroUseBadgeByHeroId"] = function(self, badgeId, heroId)
    local heroUseBadgeId = self:GetHeroEquipBadgeIdByHeroId(heroId)
    return badgeId == heroUseBadgeId
end
AvatarMember["IsSameBadgeInfo"] = function(self, aBadgeId, aExtraInfo, bBadgeId, bExtraInfo)
    if aBadgeId == bBadgeId then
        if BadgeHelper:IsHeroProficiencyBadge(aBadgeId) or BadgeHelper:IsHeroRankBadge(aBadgeId) then
            local aExtraData = self:GetHeroBadgeExtraDataByBadgeId(aBadgeId, aExtraInfo)
            local bUseExtraData = self:GetHeroBadgeExtraDataByBadgeId(bBadgeId, bExtraInfo)
            if not aExtraData or not bUseExtraData then
                LogMgr:error("IsSameBadgeInfo hero badge extraData missing, aBadgeId:%s bBadgeId:%s", tostring(aBadgeId), tostring(bBadgeId))
                return false
            end
            return aExtraData.heroId == bUseExtraData.heroId
        end
        return true
    end
    return false
end
AvatarMember["RequestHeroProficiencyInfo"] = function(self, heroId, callback, needPopMsg)
    local lastTimeStamp = (self.requestHeroProficiencyLastTime[heroId] or 0)
    local heroProficiencyDetailInfo = self.heroProficiencyDetailInfo[heroId]
    if heroProficiencyDetailInfo and callback then
        callback(heroProficiencyDetailInfo, heroId)
    end
    local cdLimit = (tonumber(badge_const.request_hero_profi_detail_info_cd.content) or 10)
    if cdLimit < (Util.GetCurTimestamp() - lastTimeStamp) then
        local newCallBack = function(data)
            if not data then
                if needPopMsg then
                    MessageMgr:ShowMessageByName("common_request_failed")
                end
                return
            end
            if data.code ~= "SUCCESS" then
                if message_errCode[data.code] and needPopMsg then
                    MessageMgr:ShowErrorCode(message_errCode[data.code].number)
                end
                return
            end
            if not data.result then
                if needPopMsg then
                    MessageMgr:ShowMessageByName("common_request_failed")
                end
                return
            end
            local firstData = nil
            for v_5, v_6 in pairs((data.result.heroStatisticData or {})) do
                if tonumber(v_5) == heroId then
                    firstData = v_6
                    break
                end
            end
            if not firstData then
                if needPopMsg then
                    MessageMgr:ShowMessageByName("common_request_failed")
                end
                return
            end
            self.heroProficiencyDetailInfo[heroId] = firstData
            if callback then
                callback(firstData, heroId)
            end
            GameEvent:Fire(GameEvent.ON_GET_HERO_BADGE_PROFICIENCY_INFO, heroId)
        end
        local url = tostring(badge_const.heroBadgeSingleDetailUrl.content)
        local postData = { heroId = heroId, avatarId = ClientProxy.avatarId }
        ClientProxy:SendMicoServiceWebRequest(url, postData, newCallBack)
        self.requestHeroProficiencyLastTime[heroId] = Util.GetCurTimestamp()
    end
end
AvatarMember["RequestHeroRankInfo"] = function(self, rankerId, callback)
    local lastTimeStamp = (self.requestHeroRankLastTime[rankerId] or 0)
    local rankProto = self.heroRankDetailInfo[rankerId]
    if rankProto and callback then
        callback(rankProto, rankerId)
    end
    local cdLimit = (tonumber(badge_const.request_hero_rank_info_cd.content) or 10)
    if cdLimit < (Util.GetCurTimestamp() - lastTimeStamp) then
        local newCallBack = function(data)
            if not data then
                MessageMgr:ShowMessageByName("common_request_failed")
                return
            end
            if data.code ~= "SUCCESS" then
                if message_errCode[data.code] then
                    MessageMgr:ShowErrorCode(message_errCode[data.code].number)
                end
                return
            end
            if not data.rankData or not data.rankData.rankDataList or not data.lastScoreData then
                MessageMgr:ShowMessageByName("common_request_failed")
                return
            end
            self.heroRankDetailInfo[rankerId] = data
            if callback then
                callback(data, rankerId)
            end
            GameEvent:Fire(GameEvent.ON_GET_HERO_RANK_INFO, rankerId)
        end
        local url = tostring(badge_const.heroBadgeRankUrl.content)
        local postData = { rankerId = rankerId, avatarId = ClientProxy.avatarId }
        ClientProxy:SendMicoServiceWebRequest(url, postData, newCallBack)
        self.requestHeroRankLastTime[rankerId] = Util.GetCurTimestamp()
    end
end
AvatarMember["GetHeroRankDetailInfo"] = function(self, rankerId)
    return self.heroRankDetailInfo[rankerId]
end
AvatarMember["GetHeroProficiencyDetailInfo"] = function(self, heroId)
    return self.heroProficiencyDetailInfo[heroId]
end
AvatarMember["SRPC_GetAreaData"] = function(self)
    LogMgr:info("AvatarMember:SRPC_GetAreaData")
    self:CallServer("SRPC_GetAreaData")
end
AvatarMember["SRPC_GetAreaDataResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_GetAreaDataResponse %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        return
    end
    self.playerAreaInfo = sproto
end
AvatarMember["GetPlayerAreaInfo"] = function(self)
    return self.playerAreaInfo
end
AvatarMember["GetPlayerAreaId"] = function(self)
    if not self.playerAreaInfo then
        return 0
    end
    return self.playerAreaInfo.areaId
end
AvatarMember["SRPC_ModifyAreaData"] = function(self, areaId)
    LogMgr:info("AvatarMember:SRPC_ModifyAreaData %s", areaId)
    self:CallServer("SRPC_ModifyAreaData", { areaId = areaId })
end
AvatarMember["SRPC_ModifyAreaDataResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_ModifyAreaDataResponse %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.playerAreaInfo = sproto
    MessageMgr:ShowMessageByName("location_refresh_locked_weekly")
    GameEvent:Fire(GameEvent.ON_CHANGE_PLAYER_AREA_INFO)
end
AvatarMember["SRPC_SwitchPositionStatus"] = function(self, isOpen)
    LogMgr:info("AvatarMember:SRPC_SwitchPositionStatus %s", isOpen)
    self:CallServer("SRPC_SwitchPositionStatus", { isOpen = isOpen })
end
AvatarMember["SRPC_SwitchPositionStatusResponse"] = function(self, msgId, sproto)
    LogMgr:info("SRPC_SwitchPositionStatusResponse %s", sproto.code)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMember["SRPC_GetTargetHeroCntBadge"] = function(self, heroId)
    LogMgr:print_r("SRPC_GetTargetHeroCntBadge heroId:%s ", heroId)
    local cdLimit = (tonumber(badge_const.request_one_hero_profi_info_cd.content) or 10)
    local needRequest = false
    if not self.lastRequestHeroCntBadge[heroId] or cdLimit < (Util.GetCurTimestamp() - self.lastRequestHeroCntBadge[heroId]) then
        needRequest = true
    end
    if needRequest then
        self.lastRequestHeroCntBadge[heroId] = Util.GetCurTimestamp()
        self:CallServer("SRPC_GetTargetHeroCntBadge", { heroId = heroId })
    end
end
AvatarMember["SRPC_GetTargetHeroCntBadgeResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_GetTargetHeroCntBadgeResponse sproto:%s ", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        return
    end
    local heroBadgeDic = self:GetHeroBadgeDicByBadgeId(BadgeHelper.BadgeType2BadgeId.HeroCnt)
    local heroCntBadgeData = (sproto.badgeData.heroCntBadgeData or {})
    if heroCntBadgeData then
        local badgeLv = BadgeHelper:GetBadgeLevelByBattleCnt((heroCntBadgeData.cnt or 0))
        if 1 <= badgeLv then
            heroBadgeDic[sproto.heroId] = sproto.badgeData
            GameEvent:Fire(GameEvent.ON_GET_ONE_HERO_BADGE_SIMPLE_PRO_INFO, sproto.heroId)
        end
    end
end
AvatarMember["CheckHaveHeroHonorBadge"] = function(self, heroId)
    local nationData = ClientProxy:GetHeroBadgeDataByHeroIdAndType(heroId, BadgeHelper.BadgeType2BadgeId.HeroNationalRank)
    local provinceData = ClientProxy:GetHeroBadgeDataByHeroIdAndType(heroId, BadgeHelper.BadgeType2BadgeId.HeroProvinceRank)
    local cityData = ClientProxy:GetHeroBadgeDataByHeroIdAndType(heroId, BadgeHelper.BadgeType2BadgeId.HeroCityRank)
    return (nationData or (provinceData or cityData))
end
AvatarMember["CheckIsOpenPositioningFunction"] = function(self)
    local isOverSeas = OverseasHelper:IsOverseasMode()
    local versionNum = (tonumber(game_config_common_config.open_positioning_system_game_version.content) or 0)
    local curVersionValue = CS.NSLGame.Patcher.Versions.CurrentAppVersionValue
    return (versionNum <= curVersionValue and not isOverSeas)
end
AvatarMember["GetAllBadgeServerInfo"] = function(self)
    local internal = 0.2
    local requestTime = self:RequestAllHeroBadgeInfo()
    local typeIdList = {}
    for v_7, v_8 in pairs(BadgeHelper.BadgeType2BadgeId) do
        if not BadgeHelper:IsHeroRankBadge(v_8) and not BadgeHelper:IsHeroProficiencyBadge(v_8) then
            table.insert(typeIdList, v_8)
        end
    end
    ClientTimer:AddTimer((requestTime + (internal * 1000)), function()
        ClientProxy:SRPC_GetMyBadgeData(typeIdList)
    end)
end
AvatarMember["RequestAllHeroBadgeInfo"] = function(self)
    local internal = 0.2
    local cdLimit = (tonumber(badge_const.request_hero_all_info_cd.content) or 10)
    if cdLimit < (Util.GetCurTimestamp() - self.lastRequsetAllHeroBadgeTs) then
        ClientTimer:AddTimer((internal * 1000), function()
            ClientProxy:SRPC_GetMyBadgeData({ [1] = BadgeHelper.BadgeType2BadgeId.HeroNationalRank })
        end)
        ClientTimer:AddTimer((internal * 2000), function()
            ClientProxy:SRPC_GetMyBadgeData({ [1] = BadgeHelper.BadgeType2BadgeId.HeroProvinceRank })
        end)
        ClientTimer:AddTimer((internal * 3000), function()
            ClientProxy:SRPC_GetMyBadgeData({ [1] = BadgeHelper.BadgeType2BadgeId.HeroCityRank })
        end)
        ClientTimer:AddTimer((internal * 4000), function()
            ClientProxy:SRPC_GetMyBadgeData({ [1] = BadgeHelper.BadgeType2BadgeId.HeroCnt })
        end)
        self.lastRequsetAllHeroBadgeTs = Util.GetCurTimestamp()
        return (internal * 4000)
    end
    return 0
end
AvatarMember["CheckHeroHonorIsOpen"] = function(self)
    if not FeatureFuncCheckHelper:IsHeroRankListFuncOpen() then
        return false
    end
    return (ClientProxy:IsGlobalSwitchOpen(common_switch_switchType.HeroProficiencyClient.content) and ScenarioSeasonManageHelper:CheckFuncOpenInScenario("HeroStatisticData"))
end
AvatarMember["RPCGetRageSpecialEvent"] = function(self) end
AvatarMember["RPCNotifyUnionRageResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCNotifyUnionRageResponse msgId:%s sproto:%s", msgId, sproto)
    UIMgr:ShowUI("UnionSpEventPopUI", function(uiCls)
        uiCls:SetData(sproto)
    end)
end
AvatarMember["GetCurBatteryLevel"] = function(self)
    local curBatteryLevel = 1
    if WX_MINIGAME or TT_MINIGAME then
        local deviceInfo = SDKMgr:GetMiniGameDeviceInfo(true)
        curBatteryLevel = (deviceInfo.bat_level / 100)
    else
        curBatteryLevel = CS.UnityEngine.SystemInfo.batteryLevel
    end
    if not curBatteryLevel or curBatteryLevel < 0 then
        curBatteryLevel = 1
    end
    return curBatteryLevel
end
AvatarMember["SPRC_NotifyHeroRankBadgeExpireResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SPRC_NotifyHeroRankBadgeExpireResponse sproto:%s ", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        return
    end
    for v_6, v_7 in ipairs((sproto.expireRankBadgeList or {})) do
        local badgeId = v_7.badgeId
        local heroId = v_7.heroId
        local heroBadgeDic = self:GetHeroBadgeDicByBadgeId(badgeId)
        if heroBadgeDic and heroBadgeDic[heroId] then
            heroBadgeDic[heroId] = nil
        elseif not heroBadgeDic then
            self.otherBadgeDic[badgeId] = nil
        end
    end
    GameEvent:Fire(GameEvent.ON_GET_MY_BADGE_INFO, (sproto.expireRankBadgeList or {}))
end
AvatarMember["RPC_YiDunCheck"] = function(self, request)
    self:CallServer("RPC_YiDunCheck", request)
end
AvatarMember["RPC_YiDunCheckResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMember["ReqGetFellowShipBadgeServerInfo"] = function(self)
    local ActivityAnniversaryUtils = require("Activity.ActivityAnniversary.ActivityAnniversaryUtils")
    ActivityAnniversaryUtils.ReqGetFellowShipBadgeDataAndOpenPlayerTitle()
end
AvatarMember["GetFellowShipBadgeInfo"] = function(self)
    return self.fellowShipBadgeInfo
end
AvatarMember["SRPC_GetAccOfficialBadge"] = function(self, badgeIdList)
    LogMgr:print_r("SRPC_GetAccOfficialBadge badgeIdList:%s", badgeIdList)
    if not badgeIdList or #badgeIdList == 0 then
        return
    end
    self:CallServer("SRPC_GetTargetHeroCntBadge", badgeIdList)
end
AvatarMember["SRPC_GetAccOfficialBadgeResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_GetAccOfficialBadge sproto:%s ", sproto)
    local getBadgeList = sproto.unlockSimpleExtraBadgeList
    if not getBadgeList or getBadgeList <= 0 then
        return
    end
end
AvatarMember["RPCGetAccOfficialLv"] = function(self)
    LogMgr:print_r("RPCGetAccOfficialL")
    self:CallServer("RPCGetAccOfficialLv")
end
AvatarMember["RPCGetAccOfficialLvResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCGetAccOfficialLv %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.accOfficialData.accLeaderLv = sproto.accLeaderLv
    self.accOfficialData.accOfficialLv = sproto.accOfficialLv
    self.accOfficialData.accLeaderDays = sproto.accLeaderDays
    self.accOfficialData.accOfficialDays = sproto.accOfficialDays
    ClientProxy:RefreshAccOfficialReddot()
    GameEvent:Fire(GameEvent.On_GET_ACC_OFFICIAL_LV)
end
AvatarMember["GetAccOfficialData"] = function(self)
    return self.accOfficialData
end
AvatarMember["IsCanOpenOverseaUnionKeeper"] = function(self)
    local accOfficialData = self:GetAccOfficialData()
    if accOfficialData.accOfficialDays and tonumber(housekeeper_config.send_mail_number_normal_office.content) <= accOfficialData.accOfficialDays then
        return true
    end
    if accOfficialData.accLeaderDays and tonumber(housekeeper_config.send_mail_number_office.content) <= accOfficialData.accLeaderDays then
        return true
    end
    return accOfficialData.accLeaderDays and 0 < accOfficialData.accLeaderDays and (self:IsUnionLeader() or self:IsUnionViceLeader())
end
AvatarMember["IsShowAccOfficialReddot"] = function(self)
    if not OverseasHelper:IsOverseasMode() or not ClientProxy:IsGlobalSwitchOpen(common_switch_switchType.UnionKeeperType.content) then
        return false
    end
    if UserData:GetPlayerBool("UnionkeeperClick", false) then
        return false
    end
    return self:IsCanOpenOverseaUnionKeeper()
end
AvatarMember["SaveAccOfficialReddotSaveType"] = function(self)
    if OverseasHelper:IsOverseasMode() and self:IsShowAccOfficialReddot() then
        UserData:SetPlayerBool("UnionkeeperClick", true)
        self:RefreshAccOfficialReddot()
    end
end
AvatarMember["RefreshAccOfficialReddot"] = function(self)
    local showReddot = self:IsShowAccOfficialReddot()
    ClientRedDotMgr:SetValue("unionKeeper", {}, (showReddot and 1 or 0))
end
AvatarMember["IsFirstScenario"] = function(self)
    return G_SCENARIO_ID == 1 or G_SCENARIO_ID == 1001
end
AvatarMember["JumpToTacticsInfo"] = function(self, infoId)
    local haveCacheCallBack = function()
        local cacheIdMap = ClientProxy:GetCacheMilitaryIdMap()
        if cacheIdMap and cacheIdMap[infoId] then
            UIMgr:ShowUI("TacticsMainUI", function(uiCls)
                local data = { toggle = ClientConst.TacticsToggleIdx.Information, preSelectInfoId = infoId }
                uiCls:SetData(data)
            end)
        else
            MessageMgr:ShowMessageByName("tactics_cmd_not_exist")
        end
    end
    local cacheIdMap = ClientProxy:GetCacheMilitaryIdMap()
    if cacheIdMap then
        haveCacheCallBack()
    else
        ClientProxy:RPC_GetMilitaryList(haveCacheCallBack)
    end
end
AvatarMember["SRPC_DataRecordGetMark"] = function(self)
    self:CallServer("SRPC_DataRecordGetMark")
end
AvatarMember["HasSetSafeLockPwd"] = function(self)
    return self.safelockInfo.safeLockPwdStatus
end
AvatarMember["IsSafeLockSwitchEnabled"] = function(self)
    return self.safelockInfo.safeLockSwitch
end
AvatarMember["GetSafeLockFunctionStatus"] = function(self, functionId)
    return self.safelockInfo.functionMap[functionId]
end
AvatarMember["IsSafeLockTokenStatusValid"] = function(self)
    return self.safelockInfo.tokenStatus
end
AvatarMember["GetSafeLockErrorTryCount"] = function(self)
    return self.safelockInfo.safeLockErrorCnt
end
AvatarMember["GetSafePwdResetCntToday"] = function(self)
    return self.safelockInfo.safePwdResetCntToday
end
AvatarMember["RPCSetSafeLockSwitch"] = function(self, request)
    self:CallServer("RPCSetSafeLockSwitch", request)
end
AvatarMember["RPCSetSafeLockSwitchResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.safelockInfo.safeLockSwitch = sproto.status
    GameEvent:Fire(GameEvent.ON_SET_SAFELOCK_SWITCH)
    self:RPCQuerySafeLockStatus()
end
AvatarMember["RPCSetSafeLockFunction"] = function(self, request)
    LogMgr:print_r("AvatarMember:RPCSetSafeLockFunction request:%s ", request)
    self:CallServer("RPCSetSafeLockFunction", request)
end
AvatarMember["RPCSetSafeLockFunctionResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCSetSafeLockFunctionResponse sproto:%s ", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.safelockInfo.functionMap[sproto.functionId] = sproto.lockStatus
    GameEvent:Fire(GameEvent.ON_SET_SAFELOCK_FUNCTION)
end
AvatarMember["RPCQuerySafeLockStatus"] = function(self)
    self:CallServer("RPCQuerySafeLockStatus")
end
AvatarMember["RPCQuerySafeLockStatusResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCQuerySafeLockStatusResponse sproto:%s ", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.safelockInfo.tokenStatus = sproto.tokenStatus
    self.safelockInfo.safeLockSwitch = sproto.safeLockSwitch
    self.safelockInfo.safeLockPwdStatus = sproto.safeLockPwdStatus
    self.safelockInfo.safeLockErrorCnt = sproto.safeLockErrorCnt
    self.safelockInfo.safePwdResetCntToday = sproto.safePwdResetCntToday
    local functionMap = {}
    for v_7, v_8 in ipairs(sproto.functionList) do
        functionMap[v_8.functionId] = v_8.safeLockStatus
    end
    self.safelockInfo.functionMap = functionMap
    GameEvent:Fire(GameEvent.ON_QUERY_SAFELOCK_STATUS)
end
AvatarMember["RPCSetSafeLockPwd"] = function(self, request)
    self:CallServer("RPCSetSafeLockPwd", request)
    LogMgr:print_r("AvatarMember:RPCSetSafeLockPwd request:%s ", request)
end
AvatarMember["RPCSetSafeLockPwdResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCSetSafeLockPwdResponse sproto:%s ", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.safelockInfo.safeLockPwdStatus = true
    self.safelockInfo.tokenStatus = sproto.tokenStatus
    GameEvent:Fire(GameEvent.ON_SET_SAFELOCK_PWD)
end
AvatarMember["RPCCheckSafeLockPwd"] = function(self, request)
    LogMgr:print_r("AvatarMember:RPCCheckSafeLockPwd request:%s ", request)
    self:CallServer("RPCCheckSafeLockPwd", request)
end
AvatarMember["RPCCheckSafeLockPwdResponse"] = function(self, msgId, sproto)
    local isSuccess = sproto.code == ErrCode.SUCCESS
    if not isSuccess then
        MessageMgr:ShowErrorCode(sproto.code)
    end
    LogMgr:print_r("AvatarMember:RPCCheckSafeLockPwdResponse sproto:%s ", sproto)
    if not isSuccess then
        self.safelockInfo.safeLockErrorCnt = (self.safelockInfo.safeLockErrorCnt + 1)
    end
    if sproto.tokenStatus ~= nil then
        self.safelockInfo.tokenStatus = sproto.tokenStatus
    end
    GameEvent:Fire(GameEvent.ON_CHECK_SAFELOCK_PWD, isSuccess)
end
AvatarMember["RPC_GMTResetSafeLockPassword"] = function(self, request)
    LogMgr:print_r("AvatarMember:RPCGMTResetSafeLockPassword request:%s ", request)
    self:CallServer("RPC_GMTResetSafeLockPassword", request)
end
AvatarMember["RPC_GMTResetSafeLockPasswordResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCGMTResetSafeLockPasswordResponse sproto:%s ", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    if sproto.isReset == 1 then
        self.safelockInfo.safePwdResetCntToday = (self.safelockInfo.safePwdResetCntToday + 1)
    end
    GameEvent:Fire(GameEvent.ON_MANUAL_VERIFICATION_STATUS_CHANGE)
end
AvatarMember["SRPC_DataRecordGetMarkResponse"] = function(self, msgId, sproto)
    self.dataRecordMark = sproto.clientMarkList
    self.dataRecordMarkLoaded = true
end
AvatarMember["SRPC_DataRecordSetMark"] = function(self, markType)
    if self:CheckDataTypeMarked(markType) then
        return
    end
    self:CallServer("SRPC_DataRecordSetMark", { markType = markType })
end
AvatarMember["SRPC_DataRecordSetMarkResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        return
    end
    table.insert(self.dataRecordMark, sproto.markType)
    GameEvent:Fire(GameEvent.On_DataRecord_Mark_Change, sproto)
end
AvatarMember["CheckDataTypeMarked"] = function(self, markType)
    return (self.dataRecordMark and table.contains(self.dataRecordMark, markType))
end
AvatarMember["GetSimpleInfo"] = function(self, key)
    return (self.simpleDataDict[key] or 0)
end
AvatarMember["SRPC_GetAllSimpleData"] = function(self)
    LogMgr:print_r("SRPC_GetAllSimpleData")
    self:CallServer("SRPC_GetAllSimpleData")
end
AvatarMember["SRPC_GetAllSimpleDataResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_GetAllSimpleDataResponse sproto:%s ", sproto)
    local changedEventMap = {}
    for v_7, v_8 in ipairs((sproto.simpleDataList or {})) do
        self.simpleDataDict[v_8.key] = v_8.val
        local event = SimpleDataChangeEventMap[v_8.key]
        if event then
            changedEventMap[event] = true
        end
    end
    for v_7 in pairs(changedEventMap) do
        GameEvent:Fire(v_7)
    end
end
AvatarMember["RPCNotifySimpleDataChangeResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCNotifySimpleDataChangeResponse %s", sproto)
    local changedEventMap = {}
    for v_7, v_8 in ipairs((sproto.addList or {})) do
        self.simpleDataDict[v_8.key] = v_8.val
        local event = SimpleDataChangeEventMap[v_8.key]
        if event then
            changedEventMap[event] = true
        end
    end
    for v_7, v_8 in ipairs((sproto.delList or {})) do
        self.simpleDataDict[v_8] = nil
        local event = SimpleDataChangeEventMap[v_8]
        if event then
            changedEventMap[event] = true
        end
    end
    for v_7 in pairs(changedEventMap) do
        GameEvent:Fire(v_7)
    end
end
local SimpleDataChangeEventMap = { [CommonConst.SIMPLE_DATA_KEY.SIEGE_HOSTING_ASSISTANT_DAILY_TIMES] = GameEvent.SIEGE_HOSTING_ASSISTANT_DAILY_TIMES_CHANGE }
return AvatarMember
