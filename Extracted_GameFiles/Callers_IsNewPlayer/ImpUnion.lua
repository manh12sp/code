-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\Proxy\AvatarMembers\ImpUnion.lua
local AvatarMember = {}
local Stream = require("common_lib.Stream")
local ClientUnionDetailinfo = require("CommonProperty.ClientUnionDetailinfo")
local IncreaseByTimeHelper = require("CommonHelper.IncreaseByTimeHelper")
local UnionLogFactory = require("UnionLog.UnionLogFactory")
local UnionTag = require("Union.UnionTagEntity")
local UnionCityUtils = require("UI.Utils.UnionCityUtils")
local NpcBuildEdges = require("Map.NpcBuildEdges")
local ActivityRedDotHelper = require("RedDot.ActivityRedDotHelper")
local FactionHelper = require("Faction.FactionHelper")
local ScenarioSeasonManageHelper = require("CommonHelper.ScenarioSeasonManageHelper")
local CommonTimeHelper = require("CommonHelper.TimeHelper")
local PrintHelper = require("CommonHelper.PrintHelper")
local WxRobotUnionHelper = require("WxMiniGameHelper.WxRobotUnionHelper")
local PromotionHelper = require("Promotion.PromotionHelper")
local UnionStrategyHelper = require("Helper.UnionStrategyHelper")
local UnionStrategyCfgHelper = require("Union.UnionStrategyCfgHelper")
local PVECrusadeSystemHelper = require("PVESystem.PVECrusadeSystemHelper")
local SeasonHelper = require("CommonHelper.SeasonHelper")
local OneGridMainCityHelper = require("CommonHelper.OneGridMainCityHelper")
local GVGHelper = require("GVG.GVGHelper")
local OverseasHelper = require("OverseasHelper.OverseasHelper")
local LanguageHelper = require("CommonHelper.LanguageHelper")
local BuildHelper = require("Map.BuildHelper")
Property(AvatarMember, "beInvitedUnReadNum", DataTypes.UInt8Type, 0, Property.SyncToClientAndPersistent)
Property(AvatarMember, "unionCityCASR", DataTypes.BoolType, false, Property.SyncToClientAndPersistent)
Property(AvatarMember, "nextJoinUnionTimestamp", DataTypes.Int32Type, 0, Property.SyncToClientAndPersistent)
Property(AvatarMember, "unionTaskRward", DataTypes.UInt64Type, 0, Property.SyncToClient)
Property(AvatarMember, "tForageUse", DataTypes.Int32Type, 0, Property.SyncToClientAndPersistent)
Property(AvatarMember, "tForageUseLimit", DataTypes.Int32Type, 0, Property.SyncToClientAndPersistent)
Property(AvatarMember, "lastImpeachUnionLeaderTime", DataTypes.Int32Type, 0, Property.SyncToClientAndPersistent)
Property(AvatarMember, "unionJoinTs", DataTypes.UInt32Type, 0, Property.SyncToClientAndPersistent)
Property(AvatarMember, "gAddForageUseLimit", DataTypes.Int32Type, 0, Property.SyncToClientAndPersistent)
AvatarMember.__CtorComp__ = function(self)
    self.unionInfo = ClientUnionDetailinfo.New()
    self.unionBriefInfo = {}
    self.unionNeedRequest = {}
    self.unionInRequest = {}
    self.unionRequestTimer = nil
    self.unionTags = {}
    self.unionNationSetUpInfo = {}
    self.buildForageInfoSet = {}
    self.cityResidenceApplicationInfo = {}
    self.nationFirstShowBuildId = nil
    self.getUnionMemberInfoCallBack = nil
    self.haveSupCampTask = 0
    self.unionFacilityData = { isDataEntire = true, lastReqTime = 0, unionFacilityList = {} }
    self.unionRoleFacilityData = { lastReqCountTime = 0, unionFacilityList = {}, isDataEntire = {}, lastReqTime = {}, roleIdToCountDic = {} }
    for v_4, v_5 in pairs(CommonConst.RoleType) do
        self.unionRoleFacilityData.isDataEntire[v_5] = true
        self.unionRoleFacilityData.lastReqTime[v_5] = 0
        self.unionRoleFacilityData.roleIdToCountDic[v_5] = 0
    end
    self.unionRecruitInfoList = {}
    self.unionMemberForageInfo = {}
    self.lastLegionFastConsTimeStamp = 0
    self.cityApplicationRed = {}
    self.lastRedCitys = {}
    self.curRedCitys = {}
    self.recommedUnionInfo = nil
    self.impeachVoteInfo = nil
    self.impeachFuncSwitch = true
    self.heroForageUseDict = {}
    self.unionImprintedCityList = {}
    self.forageTaskMap = {}
    self.lastPopularityIndexInfoCd = {}
    self.lastPopularityIndexInfo = {}
    GameEvent:Register(GameEvent.ON_HOUR_REFRESH_EVENT, self, self.OnUnionHourRefresh)
    GameEvent:Register(GameEvent.UNION_LEAVE_INFO, self, self.OnRefreshUIQuitUnion)
    self.forageTransportTaskIdList = {}
    self.unionTagTplList = {}
    self.specialEventInfo = {}
    self.factionAiEmptyInfo = {}
    self.forageTransportTplList = {}
    self.batchGetOfficialsTask = nil
end
AvatarMember.__DestroyComp__ = function(self)
    self:CancelUnionBriefTimer()
end
AvatarMember.InitUnionLoginData = function(self, rData)
    self.unionInfo.unionId = rData.UnionComp.unionId
    if self.unionInfo.unionId and 0 < self.unionInfo.unionId then
        self:MarkUnionJoinRewardEverJoinedUnion()
    end
end
AvatarMember.InitUnionLoginDataEnd = function(self)
    if 0 >= self.unionInfo.unionId then return end
end
AvatarMember.OnUnionHourRefresh = function(self)
    local dailyRefresh = Util.GetCurHour() == TimeHelper:GetServerRefreshHour()
    if dailyRefresh then
        for v_5, v_6 in pairs((self.unionInfo.members or {})) do
            v_6.bReciveGift = {}
        end
    end
end
AvatarMember.ReqUnionBaseInfo = function(self)
    if 0 < self.unionInfo.unionId then
        self:SRPC_RPCReqUnionInfo()
        self:SRPC_RPCReqUnionMemberInfo()
        self:SRPC_RPCReqGetAllLegionInfo()
        self:RPCUpdateClientUnionBuild()
        self:RPCGetAllUnionTag()
        self:SRPC_RPCReqGetJoinApplyMsg()
        self:RPC_GetUnionBuildingInfo()
        if ClientProxy:IsOpenFactionFriend() then
            ClientProxy:DRPC_FriendlyUnion_GetFriendlyUnionList()
            if ClientProxy:IsHuangJin() then
                ClientProxy:DRPC_FriendlyUnion_GetPaperHorseCDInfo()
                ClientProxy:DRPC_FriendlyUnion_GetPaperHorseBuildCDInfo()
            end
        else
            self:RPCGetDiplomacyUnionInfo()
        end
        if ClientProxy:IsOpenFriendUnionBuildTransfer() then
            ClientProxy:DRPC_FriendlyUnion_GetTransferBuildCDInfo()
        end
        self:RPCGetUnionBonusAndOfficialSalaryInfo()
        self:RPCGetUnionTaskList()
        self:RPCGetNationCelebInfo()
        self:RPCQueryUnionPersonalBuild()
        self:DRPC_TunnelWarfare_PullTunnelExitInfo()
        self:RPCGetPostForageTransportTaskIdList()
        self:RPCGetAllUnionSchedule()
        self:DRPC_ElectionSystem_ElectionGetInfo()
        self:RPCGetAllUnionExtraAttrs()
        self:RPCGetTacticalCommand()
        ClientProxy:RPCGetAllAuctionInfo()
        ClientProxy:SRPC_GetUnionAchievement()
        ClientProxy:RefreshUnionGloryRedDot()
        ClientProxy:RPCGetUnionAppearanceData()
        if PVECrusadeSystemHelper:IsOpen() then
            ClientProxy:DRPC_PVECrusade_RPCGetUnionInfo()
        end
        if SeasonHelper:ClientCheckSystemIsOpen(scenario_season_manage_system.PacifyTribe.key) then
            ClientProxy:DRPC_PacifyTribe_QueryInfo()
        end
        ClientProxy:TryRequestUnionWarStrategyInfo()
        if ScenarioSeasonManageHelper:CheckFuncOpenInScenario("water_battle_tech") then
            ClientProxy:RPCGetUnionShipSimpleInfos()
        end
        if next(map_structure_dual_build) then
            ClientProxy:SRPC_DualBuildGetInfo()
        end
    else
        self:SRPC_RpcGetBeInviteUnionList()
    end
end
AvatarMember.OnClearUnionInfo = function(self)
    self.unionInfo = nil
    self.unionInfo = ClientUnionDetailinfo.New()
    self.unionMemberForageInfo = {}
    self.unionSalaryInfo = {}
    self.unionNationSetUpInfo = {}
    self.unionTaskMap = {}
    self:CallMetaMemberFunc("On%sClearUnionInfo")
    ClientProxy:ClearChatHistory(CommonConst.ChatType.Union)
    self:DelAllUnionTag()
    ClientRedDotMgr:SetValue("memberApply", nil, 0)
    ClientProxy:DelMailByCategory(CommonConst.MailCategory.Union)
    ClientProxy:DelMailByCategory(CommonConst.MailCategory.Legion)
    ClientProxy:DelMailByCategory(CommonConst.MailCategory.Decree)
    ClientRedDotMgr:SetValue("unionDiplomacyApply", nil, 0)
    ClientRedDotMgr:SetValue("unionMergeApply", nil, 0)
    ClientRedDotMgr:ResetChildren("unionTask")
    self:RefreshUnionSalaryReddot()
    self.personalBuildInfoMap = nil
    self.unionImprintedCityList = {}
    self:ClearUnionTunnelExitInfo()
    self.unionMailMarkCaches = {}
    self.decreeMailTeamIdCaches = {}
    self.forageTransportTaskIdList = {}
    self:RefreshForageTaskRedDot()
    local unionThanksActvityId = (ClientProxy:GetActivityIDByClientActivityType(activity_ClientActivityType.HalfYearGratitude.content) or 0)
    if ActivityMgr:CheckOpenByActivityID(unionThanksActvityId) then
        local unionThanksInfo = (ClientProxy:GetActivityData().gratitudeActivityInfo or {})
        unionThanksInfo.myWishList = {}
        ActivityRedDotHelper:UnionThanksRedDot({ activityId = unionThanksActvityId })
    end
    self:ClearUnionElectionData()
    self:ClearUnionChangeNameData()
    self:ClearTacticsCmdList()
    self:ClearTacticsInfoList()
    self:RefreshUnionLanguageSettingRedDot()
    if ScenarioSeasonManageHelper:CheckFuncOpenInScenario("water_battle_tech") then
        ClientProxy:ClearUnionShipData()
    end
    ClientProxy:ClearUnionAchievementData()
    ClientProxy:RefreshUnionGloryRedDot()
    if next(map_structure_dual_build) then
        GameEvent:Fire(GameEvent.UNION_DUAL_BUILDING_INFO_CHANGED)
    end
    ClientProxy:DualMeritRefreshRedDot()
    ClientProxy:DualMeritSRRefreshRedDot()
end
AvatarMember.OnRefreshUIQuitUnion = function(self)
    UIMgr:HideUI("UnionMainUI")
    UIMgr:HideUI("UnionMemberUI")
    UIMgr:HideUI("UnionLegionMemberUI")
end
AvatarMember.CheckJoinedUnion = function(self)
    return self:GetUnionId() > 0
end
AvatarMember.GetUnionJoinRewardEverJoinedKey = function(self)
    return "UnionJoinRewardEverJoinedUnion_" .. tostring((G_SEASON_ID or 0))
end
AvatarMember.MarkUnionJoinRewardEverJoinedUnion = function(self)
    UserData:SetPlayerBool(self:GetUnionJoinRewardEverJoinedKey(), true)
end
AvatarMember.HasUnionJoinRewardEverJoinedUnion = function(self)
    if UserData:GetPlayerBool(self:GetUnionJoinRewardEverJoinedKey(), false) then
        return true
    end
    if (self.unionJoinTs or 0 < self.unionJoinTs) and self.nextJoinUnionTimestamp and 0 < self.nextJoinUnionTimestamp then
        self:MarkUnionJoinRewardEverJoinedUnion()
        return true
    end
    return false
end
AvatarMember.IfInJoinUnionCD = function(self)
    local inCD = Util.GetCurTimestamp() <= self.nextJoinUnionTimestamp
    return inCD, self.nextJoinUnionTimestamp
end
AvatarMember.GetLeaveUnionCdSeconds = function(self)
    local time = 0
    if ClientProxy:IsNewPlayer() then
        time = tonumber(game_config_common_config.new_player_join_union_cool_down_time.content)
    else
        if ClientProxy:GetCurGlobalTaskId() < tonumber(game_config_common_config.short_join_union_cool_down_globaltask_id.content) then
            time = tonumber(game_config_common_config.short_join_union_cool_down_time.content)
        else
            time = tonumber(game_config_common_config.join_union_cool_down_time.content)
        end
    end
    return time
end
AvatarMember.GetUnionInfo = function(self)
    return self.unionInfo
end
AvatarMember.GetUnionBornStateId = function(self)
    if not self.unionInfo then
        return 0
    end
    return self.unionInfo.bornStateId
end
AvatarMember.GetUnionId = function(self)
    if not self.unionInfo then
        return 0
    end
    return (self.unionInfo.unionId or 0)
end
AvatarMember.GetUnionName = function(self)
    if not self.unionInfo then
        return ""
    end
    return (self.unionInfo.unionName or 0)
end
AvatarMember.GetUnionShortName = function(self)
    if not self.unionInfo then
        return ""
    end
    return (self.unionInfo.unionShortName or 0)
end
AvatarMember.GetAICampStatusChangeTs = function(self, buildId)
    if not self.unionInfo or not self.unionInfo.buildId2StatusChangeTs then
        return 0
    end
    return (self.unionInfo.buildId2StatusChangeTs[buildId] or 0)
end
AvatarMember.RefreshCityOwnerRed = function(self)
    if not MapHelper:IsCityInited() then
        return
    end
    local hasAccess = self:CheckSelfHasUnionAccess("appoint_city_ascription")
    if not hasAccess and self._lastAppointmentAccess then
        self._lastAppointmentAccess = hasAccess
        ClientRedDotMgr:ResetChildren("cityAppoint")
        return
    end
    self._lastAppointmentAccess = hasAccess
    if not hasAccess then
        return
    end
    self._lastAppointmentAccess = self:CheckSelfHasUnionAccess("appoint_city_ascription")
    ClientRedDotMgr:ResetChildren("cityAppoint")
    local belongCityMember = {}
    local unionMembers = self:GetUnionMember()
    if unionMembers then
        for v_7, v_8 in pairs(unionMembers) do
            if v_8.belongCityAdditionType and (v_8.belongCityAdditionType ~= CommonConst.CityAdditionSeatType.Normal or v_8.belongCityAdditionType == CommonConst.CityAdditionSeatType.High) and v_8.mainCityCoord and MapHelper:CheckCoordByInt(v_8.mainCityCoord) then
                local cityId = MapHelper:GetCityIdByCoordInt(v_8.mainCityCoord)
                if cityId then
                    belongCityMember[cityId] = true
                end
            end
        end
    end
    local npcBuildList = self:GetAllUnionNpcBuild()
    if npcBuildList then
        for v_8, v_9 in pairs(npcBuildList) do
            if (v_9.manageAvatarId or 0 >= v_9.manageAvatarId) and belongCityMember[v_9.buildId] then
                local designData = map_structure_map_structure[v_9.buildId]
                if designData and designData.general_type == CommonConst.StructureType.City then
                    local cityKey = Util.RedDotConfigFormat("cityAppoint", { [1] = v_9.buildId })
                    ClientRedDotMgr:AddNode(cityKey, RedDotConfig.cityAppoint)
                    ClientRedDotMgr:SetValue("cityAppoint", { [1] = v_9.buildId }, 1, false)
                end
            end
        end
    end
end
AvatarMember.GetCityManageRedInit = function(self)
    ClientProxy:RefreshCityManageRed()
    ClientProxy:RPCGetCitysApplicationRed()
end
AvatarMember.CalCityManageRed = function(self)
    local ret = {}
    for v_5, v_6 in pairs(self.cityApplicationRed) do
        if v_6 and self:CheckHasCityAccess(v_5) then
            local isCityRuins = (SeasonHelper:ClientCheckSystemIsOpen(scenario_season_manage_system.LuoyangRuins.key) and BuildHelper:IsCapitalCity(v_5))
            local cantSeatCity = (isCityRuins or BuildHelper:IsNoTransferAndSeatCity(v_5))
            if cantSeatCity then
                LogMgr:error("CalCityManageRed  city cant seat but has application red, please check!  cityId is %s, ", v_5)
            else
                ret[v_5] = { apply = v_6 }
            end
        end
    end
    local belongCity = UnionCityUtils:GetSelfBelongCity()
    if belongCity and self.unionCityCASR ~= nil then
        ret[belongCity] = (ret[belongCity] or {})
        ret[belongCity].reward = self.unionCityCASR
    end
    return ret
end
AvatarMember.ResetDelBuildRed = function(self)
    for v_4, v_5 in pairs(self.lastRedCitys) do
        if not self.curRedCitys[v_4] then
            ClientRedDotMgr:ResetChildren("cityManage", { [1] = v_4 })
        end
    end
end
AvatarMember.CheckAndCreateKey = function(self, key1, key2)
    if not ClientRedDotMgr:HasNode(key1) then
        ClientRedDotMgr:AddNode(key1, key2)
    end
end
AvatarMember.CityManageRedOfficialChange = function(self)
    if not MapHelper:IsCityInited() then
        return
    end
    local needRefresh = false
    local selfOfficial = self:GetUnionOfficialType(self:GetAvatarId())
    if self._lastSelfOfficial ~= selfOfficial then
        needRefresh = true
        self._lastSelfOfficial = selfOfficial
    end
    local belongCity = UnionCityUtils:GetSelfBelongCity()
    if self._lastBelongCity ~= belongCity then
        needRefresh = true
        self._lastBelongCity = belongCity
    end
    if belongCity then
        local isCityManager = self:CheckIsCityManager(belongCity)
        if self._lastIsCityManager ~= isCityManager then
            needRefresh = true
            self._lastIsCityManager = isCityManager
        end
    end
    if needRefresh then
        self:RefreshCityManageRed()
        ClientProxy:RPCGetCitysApplicationRed()
    end
end
AvatarMember.RefreshCityManageRed = function(self)
    if not MapHelper:IsCityInited() then
        return
    end
    self.curRedCitys = self:CalCityManageRed()
    self:ResetDelBuildRed()
    for v_4, v_5 in pairs(self.curRedCitys) do
        local cityKey = Util.RedDotConfigFormat("cityManage", { [1] = v_4 })
        local cityKey2 = Util.RedDotConfigFormat("cityManage", { "overviewTab", [1] = v_4 })
        local cityKey3 = Util.RedDotConfigFormat("cityManage", { "overviewTab", "reward", [1] = v_4 })
        local cityKey4 = Util.RedDotConfigFormat("cityManage", { "settledTab", [1] = v_4 })
        local cityKey5 = Util.RedDotConfigFormat("cityManage", { "settledTab", "apply", [1] = v_4 })
        self:CheckAndCreateKey(cityKey, RedDotConfig.cityManage)
        self:CheckAndCreateKey(cityKey2, cityKey)
        self:CheckAndCreateKey(cityKey3, cityKey2)
        self:CheckAndCreateKey(cityKey4, cityKey)
        self:CheckAndCreateKey(cityKey5, cityKey4)
        ClientRedDotMgr:SetValue("cityManage", { "overviewTab", "reward", [1] = v_4 }, (v_5.reward == false and 1 or 0))
        ClientRedDotMgr:SetValue("cityManage", { "settledTab", "apply", [1] = v_4 }, (v_5.apply and 1 or 0))
    end
    self.lastRedCitys = self.curRedCitys
end
AvatarMember.GetUnionMemberInfosByType = function(self, memberType)
    local rt = {}
    if not self.unionInfo then
        return rt
    end
    local members = self.unionInfo.members
    if memberType == CommonConst.UnionOfficialType.CommanderOfTheLegion then
        for i_7 = 1, #members do
            if members[i_7].legionLeader then
                table.insert(rt, members[i_7])
            end
        end
    else
        for i_7 = 1, #members do
            if members[i_7].type == memberType then
                table.insert(rt, members[i_7])
            end
        end
    end
    return rt
end
AvatarMember.GetUnionMemerInfoByAvId = function(self, avatarId)
    if not self.unionInfo then
        return nil
    end
    local members = (self.unionInfo.members or {})
    for i_6 = 1, #members do
        if members[i_6].avatarId == avatarId then
            return members[i_6]
        end
    end
    return nil
end
AvatarMember.CheckJoinUnionTimeIsSafe = function(self, avatarId)
    if not self:CheckJoinedUnion() then
        return false, 0
    end
    local time = (tonumber(game_config_common_config.union_operate_join_time_limit.content) * Util.GetOneHourSeconds())
    local memberInfo = self:GetUnionMemerInfoByAvId(avatarId)
    if not memberInfo then
        return false, 0
    end
    return time <= (Util.GetCurTimestamp() - memberInfo.joinTs), ((memberInfo.joinTs + time) - Util.GetCurTimestamp())
end
AvatarMember.CheckJoinUnionTimeIsOverHour = function(self, avatarId, hourNum)
    if not self:CheckJoinedUnion() then
        return false, 0
    end
    local time = (hourNum * Util.GetOneHourSeconds())
    local memberInfo = self:GetUnionMemerInfoByAvId(avatarId)
    if not memberInfo then
        return false, 0
    end
    return time <= (Util.GetCurTimestamp() - memberInfo.joinTs), ((memberInfo.joinTs + time) - Util.GetCurTimestamp())
end
AvatarMember.GetUnionResourceBonus = function(self, sourceId)
    return (self.unionInfo.resourceBonus[tostring(sourceId)] or 0)
end
AvatarMember.IsUnionLeader = function(self)
    local officialType = self:GetUnionOfficialType(self:GetAvatarId())
    return officialType == CommonConst.UnionOfficialType.Leader
end
AvatarMember.IsUnionHr = function(self, avatarId)
    local officialAccess = self.unionInfo.unionAccessSet
    local officialType = self:GetUnionOfficialType(avatarId)
    if 0 < officialType then
        -- [if not officialAccess then goto pc_20 end]
        if officialAccess[officialType] then
        end
    else
        return false
    end
    return 0
end
AvatarMember.IsUnionLeaderByAvatarId = function(self, avatarId)
    local officialType = self:GetUnionOfficialType(avatarId)
    return officialType == CommonConst.UnionOfficialType.Leader
end
AvatarMember.IsUnionViceLeader = function(self)
    local officialType = self:GetUnionOfficialType(self:GetAvatarId())
    return officialType == CommonConst.UnionOfficialType.DeputyLeader or officialType == CommonConst.UnionOfficialType.DeputyLeader2 or officialType == CommonConst.UnionOfficialType.DeputyLeader3
end
AvatarMember.SRPC_RPCCreateUnion = function(self, createInfo)
    self:CallServer("SRPC_RPCCreateUnion", createInfo)
end
AvatarMember.SRPC_RPCCreateUnionResponse = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RPCCreateUnionResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.unionInfo.unionId = sproto.unionId
    self:MarkUnionJoinRewardEverJoinedUnion()
    self:ReqUnionBaseInfo()
    GameEvent:Fire(GameEvent.UNION_CREATE_INFO)
    SDKMgr:OneSDK_OnGameAddiction("sg_entry_intu_league")
end
AvatarMember.SRPC_RPCJoinUnion = function(self, unionId, apply)
    self:CallServer("SRPC_RPCJoinUnion", { unionId = unionId, apply = apply })
end
AvatarMember.SRPC_RPCJoinUnionResponse = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RPCJoinUnionResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
    end
    if sproto.code ~= ErrCode.SUCCESS and sproto.code ~= ErrCode.UNION_JOIN_REQUIRE_WAIT_PROCESS then
        return
    end
    if self.unionInfo.unionJoinApplySet then
        if sproto.apply then
            self.unionInfo.unionJoinApplySet[sproto.unionId] = 1
        else
            self.unionInfo.unionJoinApplySet[sproto.unionId] = nil
        end
    end
    if sproto.code == ErrCode.SUCCESS and not sproto.needApproval then
        self.unionInfo.unionId = sproto.unionId
        self:MarkUnionJoinRewardEverJoinedUnion()
        self:ReqUnionBaseInfo()
        ClientProxy:RPCGetChatMessageByType(CommonConst.ChatType.Union)
        GameEvent:Fire(GameEvent.UNION_ON_UNION_CHANGE, sproto.unionId)
    end
    GameEvent:Fire(GameEvent.UNION_JOIN_INFO, sproto)
    SDKMgr:OneSDK_OnGameAddiction("sg_entry_intu_league")
end
AvatarMember.RPCNotifyClientUpdateUnionBuildResponse = function(self)
    self:RPCUpdateClientUnionBuild()
end
AvatarMember.SRPC_PRCLeaveUnion = function(self)
    self:CallServer("SRPC_PRCLeaveUnion")
end
AvatarMember.SRPC_PRCLeaveUnionResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self:OnClearUnionInfo()
    if sproto.unionId then
        self.unionInfo.unionId = sproto.unionId
    end
    GameEvent:Fire(GameEvent.UNION_LEAVE_INFO)
    GameEvent:Fire(GameEvent.UNION_ON_UNION_CHANGE, sproto.unionId)
    GameEvent:Fire(GameEvent.ON_UPDATE_MAINCITY_ICON, true)
    GameEvent:Fire(GameEvent.ON_UPDATE_BUILDING_ICON, true)
end
AvatarMember.SRPC_RPCReqUnionList = function(self, included_unionId)
    self:CallServer("SRPC_RPCReqUnionList", { included_unionId = included_unionId })
end
AvatarMember.SRPC_RPCReqUnionListResponse = function(self, msgId, sproto)
    GameEvent:Fire(GameEvent.UNION_GET_LIST_INFO, sproto.unionList)
end
AvatarMember.SRPC_RPCReqUnionInfo = function(self)
    LogMgr:info("SRPC_RPCReqUnionInfo")
    self:CallServer("SRPC_RPCReqUnionInfo")
end
AvatarMember.SRPC_RPCReqUnionInfoResponse = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RPCReqUnionInfoResponse msgId:%s sproto:%s", msgId, sproto)
    self.unionInfo.unionId = sproto.unionId
    if sproto.unionId <= 0 then
        return
    end
    self.unionInfo.unionName = sproto.unionName
    self.unionInfo.attachStateId = sproto.attachStateId
    self.unionInfo.lv = sproto.lv
    self.unionInfo.exp = sproto.exp
    self.unionInfo.power = sproto.power
    self.unionInfo.memberNum = sproto.memberNum
    self.unionInfo.occupyCityNum = sproto.occupyCityNum
    self.unionInfo.announcement = sproto.announcement
    self.unionInfo.championCount = sproto.championCount
    self:UpdateOfficial(sproto.officialList)
    self.unionInfo.settingInfo = sproto.settingInfo
    for v_6, v_7 in ipairs(sproto.resourceBonus) do
        self.unionInfo.resourceBonus[v_7.key] = v_7.val
    end
    self:ProcessUnionMergeInfo((sproto.UnionMergeCompData or {}))
end
AvatarMember.RPCLeaveLegionResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCLeaveLegionResponse msgId:%s sproto:%s", msgId, sproto)
    ClientProxy:ClearChatHistory(CommonConst.ChatType.Group)
    self.unionInfo.members = (self.unionInfo.members or {})
    for v_6, v_7 in pairs(self.unionInfo.members) do
        if v_7.legionId == sproto.legionId then
            v_7.legionId = 0
            v_7.legionLeader = false
        end
    end
    GameEvent:Fire(GameEvent.UNION_UI_UPDATE_LEGION_INFO, sproto.legionId)
end
AvatarMember.UpdateOfficial = function(self, officialList)
    self.unionInfo.officials = {}
    for v_5, v_6 in pairs(officialList) do
        self.unionInfo.officials[v_6.key] = { avatarId = v_6.key, type = v_6.val }
    end
    self:RefreshDecreeAppointmentAccess()
    GameEvent:Fire(GameEvent.UNION_UI_UPDATE_OFFICIAL)
end
AvatarMember.SRPC_RPCReqOtherUnionInfo = function(self, unionId)
    LogMgr:info("SRPC_RPCReqOtherUnionInfo unionId:%s", unionId)
    self:CallServer("SRPC_RPCReqOtherUnionInfo", { unionId = unionId })
end
AvatarMember.SRPC_RPCReqOtherUnionInfoResponse = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RPCReqOtherUnionInfoResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.UNION_UI_OTHERUNION_DETAIL_INFO, sproto)
end
AvatarMember.SRPC_RPCKickMember = function(self, avatarId)
    self:CallServer("SRPC_RPCKickMember", { avatarId = avatarId })
end
AvatarMember.SRPC_RPCKickMemberResponse = function(self, msgId, sproto)
    LogMgr:info("SRPC_RPCKickMemberResponse HHHHHHH %s ", sproto.code)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMember.SRPC_RPCDelUnionMemberResponse = function(self, msgId, sproto)
    LogMgr:info("SRPC_RPCDelUnionMemberResponse %s ", sproto.avatarId)
    if self.unionInfo and self.unionInfo.members and self.unionInfo.officials then
        self.unionInfo.members = table.ListRemoveTarget(self.unionInfo.members, sproto.avatarId, function(lhs, rhs)
            return lhs.avatarId == rhs
        end)
        self.unionInfo.officials[sproto.avatarId] = nil
        GameEvent:Fire(GameEvent.ON_UPDATE_MAINCITY_ICON, true)
    end
    GameEvent:Fire(GameEvent.UNION_ON_CHANGE_MEMBER_ONLINE)
    GameEvent:Fire(GameEvent.UNION_KICK_MEMBER_REP, sproto.avatarId)
    self:RefreshCityOwnerRed()
end
AvatarMember.RPCUpdateUnionPropertiesResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCUpdateUnionPropertiesResponse")
    local oldUnionInfo = {}
    for v_7, v_8 in ipairs(sproto.propertyUpdateLst) do
        oldUnionInfo[v_8.propertyName] = self.unionInfo[v_8.propertyName]
    end
    self.unionInfo:PF_ProtoToObj(sproto.propertyUpdateLst)
    self:OnUnionPropertiesChanged(sproto, oldUnionInfo)
    GameEvent:Fire(GameEvent.UNION_DETAIL_INFO_CHANGE)
    LogMgr:print_r("RPCUpdateUnionPropertyResponse avatarId:%s avatarName:%s", self.unionInfo.leaderInfo.avatarId, self.unionInfo.leaderInfo.avatarName)
end
AvatarMember.OnUnionPropertiesChanged = function(self, sproto, oldUnionInfo)
    for v_6, v_7 in ipairs(sproto.propertyUpdateLst) do
        if v_7.propertyName == "curAttackCityNum" then
            local lastUnionWarNum = UserData:GetPlayerInt("curUnionWarNum", 0)
            ClientRedDotMgr:SetValue("unionWarDetail", nil, ClientProxy.unionInfo.curAttackCityNum)
            if lastUnionWarNum < ClientProxy.unionInfo.curAttackCityNum then
                ClientRedDotMgr:SetValue("unionNewWar", nil, 1)
            end
            UserData:SetPlayerInt("curUnionWarNum", ClientProxy.unionInfo.curAttackCityNum)
            GameEvent:Fire(GameEvent.UNION_ON_CHANGE_WAR_NUM)
            GameEvent:Fire(GameEvent.UNION_ON_CHANGE_SIEGE_INFO)
        else
            if v_7.propertyName == "earAttackCityTimeStamps" then
                GameEvent:Fire(GameEvent.UNION_ON_CHANGE_WAR_NUM)
                GameEvent:Fire(GameEvent.UNION_ON_CHANGE_SIEGE_INFO)
            else
                if v_7.propertyName == "curCampThiefNum" then
                else
                    if v_7.propertyName == "curThiefNum" then
                        if 0 >= ClientProxy.banditRewardNum or not ClientProxy.unionInfo.curThiefNum then
                        end
                        ClientRedDotMgr:SetValue("unionThief", nil, ClientProxy.banditRewardNum)
                        GameEvent:Fire(GameEvent.UNION_ON_CHANGE_WAR_NUM)
                    else
                        if v_7.propertyName == "canJoinThief" then
                            GameEvent:Fire(GameEvent.UNION_ON_SUPPRESS_CAN_JOIN_STATE)
                        else
                            if v_7.propertyName == "foundNationState" then
                                GameEvent:Fire(GameEvent.UNION_NATION_STATE_VALUE_CHANGE)
                            else
                                if v_7.propertyName == "UnionAuctionState" then
                                    if self.unionInfo.UnionAuctionState == CommonConst.UnionAuctionState.OnAuction and not GuideMgr:HasRuningGuide() then
                                        UIMgr:ShowUI("ChapterTipsUI", function(cls)
                                            cls:ShowTips(MessageMgr:FormatMessageByName("auction_start_tip"), MessageMgr:FormatMessageByName("auction_start_little_tip"))
                                        end)
                                    end
                                    GameEvent:Fire(GameEvent.UNION_AUCTION_STATE_UPDATE)
                                else
                                    if v_7.propertyName == "topDecreeId" then
                                        GameEvent:Fire(GameEvent.MAIL_DECREE_TOP_CHANGE)
                                    else
                                        if v_7.propertyName == "unionAccessSet" and not self:IsUnionLeader() then
                                            local myOfficial = self:GetUnionOfficialType(ClientProxy.avatarId)
                                            local oldAccessLen = table.Length((oldUnionInfo.unionAccessSet[myOfficial] or {}))
                                            local newAccessLen = table.Length((self.unionInfo.unionAccessSet[myOfficial] or {}))
                                            if newAccessLen ~= oldAccessLen then
                                                self:OnMyOfficialAccessChanged()
                                            else
                                                self:RefreshDecreeAppointmentAccess()
                                                self:RefreshUnionLanguageSettingRedDot()
                                            end
                                            GameEvent:Fire(GameEvent.UNION_ACCESS_CHANGE_RET)
                                        else
                                            if v_7.propertyName == "unionLanguage" then
                                                self:RefreshUnionLanguageSettingRedDot()
                                            else
                                                if v_7.propertyName == "unionFundData" then
                                                    GameEvent:Fire(GameEvent.UNION_ON_CHANGE_FUND)
                                                else
                                                    if v_7.propertyName == "historyDbId" and self.unionInfo.historyDbId ~= oldUnionInfo.historyDbId then
                                                        GameEvent:Fire(GameEvent.ON_UNION_HISTORY_ID_CHANGED)
                                                    else
                                                        if v_7.propertyName == "gloryScore" then
                                                            GameEvent:Fire(GameEvent.UNION_GLORY_SCORE_CHANGE)
                                                        else
                                                            if v_7.propertyName == "moveNationCityId" or v_7.propertyName == "moveNationBuildBeginTime" then
                                                                GameEvent:Fire(GameEvent.UNION_NATION_MOVE_STATE_VALUE_CHANGE)
                                                            else
                                                                if v_7.propertyName == "nationCelebPTTQBuyLimit" or v_7.propertyName == "nationCelebPTTQBuyCount" then
                                                                    GameEvent:Fire(GameEvent.NATION_CELEBRATION_PACKAGE_BUY_COUNT_CHANGE)
                                                                else
                                                                    if v_7.propertyName == "impeachEndTime" or v_7.propertyName == "lastImpeachEndTime" then
                                                                        GameEvent:Fire(GameEvent.UNION_IMPEACH_TIME_CHANGE)
                                                                    else
                                                                        if v_7.propertyName == "leaderInfo" then
                                                                            GameEvent:Fire(GameEvent.ON_UNION_LEADER_INFO_CHANGE)
                                                                        else
                                                                            if v_7.propertyName == "canJoinAreaChooseAccess" then
                                                                                GameEvent:Fire(GameEvent.ON_UNION_AREA_SELECT_ACCESS_CHANGE)
                                                                            else
                                                                                if v_7.propertyName == "lineContact" then
                                                                                    GameEvent:Fire(GameEvent.UNION_LINE_CONTACT_CHANGE, self.unionInfo.lineContact)
                                                                                end
                                                                            end
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end
AvatarMember.GetUnionRelation = function(self, unionId, avatarId)
    if (unionId or unionId == 0) and (not avatarId or avatarId == 0) then
        return CommonConst.RelationType.None
    end
    if unionId and unionId < 0 then
        if unionId == CommonConst.SPECIAL_NPC_LEGION_ID then
            return CommonConst.RelationType.Enemy
        end
        return self:GetRelatoionByLegionId(unionId)
    end
    if avatarId and self:GetAvatarId() == avatarId and self:GetUnionId() == unionId then
        return CommonConst.RelationType.Own
    end
    if self.unionInfo.unionId == unionId and unionId ~= 0 then
        return CommonConst.RelationType.OwnUnion
    end
    local noobBuff = ClientProxy:GetBuffMgr():GetEffect(Effect.FREE_FROM_WAR)
    if noobBuff and (self:CheckJoinedUnion() or not (not self:CheckUnionIfFriend(unionId))) and not self:IsOpenFactionFriend() then
        return CommonConst.RelationType.FriendUnion
    end
    if GVGHelper:IsInGVGWatchMode() and ClientProxy:GVG_GetInnerLoginInfo().spectatorUnionId == unionId then
        return CommonConst.RelationType.OwnUnion
    end
    if self:CheckJoinedUnion() then
        return self:GetUnionRelationType(unionId)
    end
    return CommonConst.RelationType.Enemy
end
AvatarMember.SRPC_RPCReqUnionMemberInfo = function(self, cb)
    if 0 < self:GetUnionId() then
        self:CallServer("SRPC_RPCReqUnionMemberInfo")
        if cb ~= nil then
            self.getUnionMemberInfoCallBack = cb
        end
    else
        MessageMgr:ShowErrorCode(ErrCode.UNION_NOT_IN_UNION)
    end
end
AvatarMember.SRPC_RPCReqUnionMemberInfoResponse = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RPCReqUnionMemberInfoResponse sproto:%s", sproto)
    self.unionInfo.members = (self.unionInfo.members or {})
    local avatarId2Idx = {}
    for v_7, v_8 in pairs(self.unionInfo.members) do
        avatarId2Idx[v_8.avatarId] = v_7
    end
    for v_7, v_8 in pairs(sproto.members) do
        local idx = avatarId2Idx[v_8.avatarId]
        if idx then
            self.unionInfo.members[idx] = v_8
        else
            table.insert(self.unionInfo.members, v_8)
        end
    end
    if sproto.last then
        LogMgr:print_r("SRPC_RPCReqUnionMemberInfoResponse len:%s", #self.unionInfo.members)
        self:UpdateUnionLegions()
        if self.getUnionMemberInfoCallBack ~= nil then
            self.getUnionMemberInfoCallBack()
            self.getUnionMemberInfoCallBack = nil
        end
        GameEvent:Fire(GameEvent.ON_UPDATE_MAINCITY_ICON, true)
        GameEvent:Fire(GameEvent.ON_GET_UNION_MEMBER_INFO)
        self:RefreshCityOwnerRed()
    end
end
AvatarMember.IsCityInLegion = function(self, cityId, avatarId)
    local memberInfo = self:GetUnionMemerInfoByAvId(avatarId)
    if memberInfo then
        for v_7, v_8 in pairs(memberInfo.beAppointCityBuildIdList) do
            if v_8 == cityId then
                return true
            end
        end
    end
    return false
end
AvatarMember.UpdateUnionLegions = function(self)
    self.unionInfo.legionsInfo = {}
    if not self.unionInfo.legions then
        return
    end
    for v_4, v_5 in pairs(self.unionInfo.legions) do
        local dt = { legionId = v_5.legionId, legionName = v_5.legionName, legionLeaderId = v_5.legionLeaderId, legionPower = 0, legionFeat = 0, legionContri = 0, members = {}, memberNum = 0, power = 0, feat = 0, contri = 0 }
        self.unionInfo.legionsInfo[dt.legionId] = dt
    end
    if not self.unionInfo.members then
        return
    end
    for v_4, v_5 in pairs(self.unionInfo.members) do
        if self.unionInfo.legionsInfo[v_5.legionId] then
            local tmp = self.unionInfo.legionsInfo[v_5.legionId]
            local weekInfo = self:GetAvatarThisWeekData(v_5)
            tmp.legionPower = (tmp.legionPower + (v_5.power or 0))
            tmp.legionFeat = (tmp.legionFeat + (weekInfo.feat or 0))
            tmp.legionContri = (tmp.legionContri + (weekInfo.contri or 0))
            tmp.members[v_5.avatarId] = 1
            tmp.memberNum = (tmp.memberNum + 1)
            tmp.power = (tmp.power + v_5.power)
            tmp.feat = (tmp.feat + v_5.feat)
            tmp.contri = (tmp.contri + v_5.contri)
        end
    end
    for v_4, v_5 in pairs(self.unionInfo.legions) do
        GameEvent:Fire(GameEvent.UNION_UI_UPDATE_LEGION_INFO, v_5.legionId)
    end
end
AvatarMember.GetAvatarThisWeekData = function(self, avatarInfo)
    local nowSec = Util.GetCurTimestamp()
    local startTime = Util.GetWeekStartTimes(nowSec, 0)
    for v_7, v_8 in pairs(avatarInfo.weeklyStaticsticsData) do
        if v_8.timestamp == startTime then
            return v_8
        end
    end
    return {}
end
AvatarMember.SRPC_RPCNotifyAddMemberResponse = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RPCNotifyAddMemberResponse proto:%s", sproto)
    if not sproto.avatarInfo.avatarId then
        return
    end
    local find = false
    self.unionInfo.members = (self.unionInfo.members or {})
    for v_7, v_8 in pairs(self.unionInfo.members) do
        if v_8.avatarId == sproto.avatarInfo.avatarId then
            find = true
            self.unionInfo.members[v_7] = sproto.avatarInfo
        end
    end
    if find == false then
        local len = #self.unionInfo.members
        self.unionInfo.members[(len + 1)] = sproto.avatarInfo
    end
    GameEvent:Fire(GameEvent.UNION_ON_AVATAR_INFO_CHANGE)
    GameEvent:Fire(GameEvent.ON_UPDATE_MAINCITY_ICON, true)
    self:RefreshCityOwnerRed()
end
AvatarMember.RPCNotifyAvatarUnionInfoResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCNotifyAvatarUnionInfoResponse proto:%s", sproto)
    if not sproto.avatarInfo.avatarId then
        return
    end
    local find = false
    self.unionInfo.members = (self.unionInfo.members or {})
    for v_7, v_8 in pairs(self.unionInfo.members) do
        if v_8.avatarId == sproto.avatarInfo.avatarId then
            find = true
            self.unionInfo.members[v_7] = sproto.avatarInfo
        end
    end
    if find == false then
        local len = #self.unionInfo.members
        self.unionInfo.members[(len + 1)] = sproto.avatarInfo
    end
    local oldOfficial = self:GetUnionOfficialType(sproto.avatarInfo.avatarId)
    self.unionInfo.officials = (self.unionInfo.officials or {})
    if sproto.avatarInfo.type ~= CommonConst.UnionOfficialType.Member then
        self.unionInfo.officials[sproto.avatarInfo.avatarId] = { avatarId = sproto.avatarInfo.avatarId, type = sproto.avatarInfo.type }
    else
        self.unionInfo.officials[sproto.avatarInfo.avatarId] = nil
    end
    if ScenarioSeasonManageHelper:CheckFuncOpenInScenario("pacify_tribe") then
        self:SetTribeSupportRedDot()
    end
    local newOfficial = self:GetUnionOfficialType(sproto.avatarInfo.avatarId)
    if sproto.avatarInfo.avatarId == ClientProxy.avatarId then
        self:OnMyOfficialAccessChanged()
        if oldOfficial ~= newOfficial then
            self:OnMyOfficialChanged(oldOfficial, newOfficial)
        end
    end
    GameEvent:Fire(GameEvent.UNION_ON_AVATAR_INFO_CHANGE, sproto.avatarInfo.avatarId)
    self:RefreshCityOwnerRed()
end
AvatarMember.OnMyOfficialAccessChanged = function(self)
    self:RefreshDecreeAppointmentAccess()
    self:RefreshUnionLanguageSettingRedDot()
    self:OnRefreshUnionApplyRedDot()
    self:CityManageRedOfficialChange()
    self:DRPC_TunnelWarfare_PullTunnelExitInfo()
    self:OnRefreshUnionDiplomacyApplyRedDot()
    if self:CheckHasUnionAccess(ClientProxy.avatarId, "admition") then
        self:SRPC_RPCReqGetJoinApplyMsg()
    end
    self:TryTriggerMailCategoryRedPoint(CommonConst.MailCategory.Union)
    self:TryTriggerMailCategoryRedPoint(CommonConst.MailCategory.Legion)
    if GVGHelper:IsInGVGMode() and GVoiceMgr:IsInRoom() then
        GVoiceMgr:OnMyOfficialChange()
    end
    GameEvent:Fire(GameEvent.UNION_ON_SELF_INFO_CHANGE)
end
AvatarMember.OnMyOfficialChanged = function(self, oldOfficial, newOfficial)
    if (self:CheckIsUnionOfficeByOfficial(oldOfficial) or not self:CheckIsUnionOfficeByOfficial(newOfficial)) and not self:CheckIsUnionOfficeByOfficial(oldOfficial) and self:CheckIsUnionOfficeByOfficial(newOfficial) then
        ClientProxy:RequestTacticsInitInfo()
    end
end
AvatarMember.SRPC_RPCAvatarUnionAppoint = function(self, avatarId, officialType)
    self:CallServer("SRPC_RPCAvatarUnionAppoint", { avatarId = avatarId, officialType = officialType })
end
AvatarMember.SRPC_RPCAvatarUnionAppointResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        if sproto.code == ErrCode.UNION_CHANGE_LEADER_SUCCESS then
            GameEvent:Fire(GameEvent.ON_UNION_APPOINT_SUCCESS, sproto)
        end
        return
    end
    local isNation = ClientProxy:IsNation(self:GetUnionId())
    if sproto.officialType == CommonConst.UnionOfficialType.Leader then
        MessageMgr:ShowMessageByName("Message_SRPC_RPCAvatarUnionAppointResponse_Leader", { name = sproto.avatarName, official = Util.UnionOfficialType2Str(sproto.officialType, nil, isNation) })
    else
        MessageMgr:ShowMessageByName("Message_SRPC_RPCAvatarUnionAppointResponse", { name = sproto.avatarName, official = Util.UnionOfficialType2Str(sproto.officialType, nil, isNation) })
    end
    local avatarMember = self:GetUnionMemerInfoByAvId(sproto.avatarId)
    avatarMember.type = sproto.officialType
    if sproto.officialType ~= CommonConst.UnionOfficialType.Leader then
        GameEvent:Fire(GameEvent.UNION_UI_SHOW_SIMPLE_PLAYER, sproto.avatarId)
    end
    GameEvent:Fire(GameEvent.ON_UNION_APPOINT_SUCCESS, sproto)
end
AvatarMember.GetUnionMember = function(self)
    return self.unionInfo.members
end
AvatarMember.GetUnionMemberNum = function(self)
    if self.unionInfo ~= nil and self.unionInfo.members ~= nil then
        return table.Length(self.unionInfo.members)
    end
    return 0
end
AvatarMember.GetUnionRoleMemberNum = function(self, roleId)
    local num = 0
    if self.unionInfo ~= nil and self.unionInfo.members ~= nil then
        for v_6, v_7 in pairs(self.unionInfo.members) do
            if v_7.roleId == roleId then
                num = (num + 1)
            end
        end
    end
    return num
end
AvatarMember.GetSelfLegionInfo = function(self)
    local memberInfo = self:GetUnionMemerInfoByAvId(self:GetAvatarId())
    if memberInfo and memberInfo.legionId then
        return self:GetUnionLegionById(memberInfo.legionId)
    end
    return nil
end
AvatarMember.GetUnionLegionById = function(self, legionId)
    if not self.unionInfo.legionsInfo then
        return nil
    end
    return self.unionInfo.legionsInfo[legionId]
end
AvatarMember.GetUnionLegionInfo = function(self)
    return self.unionInfo.legionsInfo
end
AvatarMember.GetUnionLegions = function(self)
    return (self.unionInfo.legions or {})
end
AvatarMember.GetLegionName = function(self, legionId)
    self.unionInfo.legionsInfo = (self.unionInfo.legionsInfo or {})
    if self.unionInfo.legionsInfo[legionId] then
        return self.unionInfo.legionsInfo[legionId].legionName
    end
    return "--"
end
AvatarMember.GetLegionList = function(self)
    local ret = {}
    if not self.unionInfo.legionsInfo then
        return ret
    end
    for v_5, v_6 in pairs(self.unionInfo.legionsInfo) do
        table.insert(ret, v_6)
    end
    return ret
end
AvatarMember.SRPC_RPCUnionCreateLegion = function(self, leaderAvatarId, legionName)
    self:CallServer("SRPC_RPCUnionCreateLegion", { leaderAvatarId = leaderAvatarId, legionName = legionName })
end
AvatarMember.SRPC_RPCUnionCreateLegionResponse = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RPCUnionCreateLegionResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.UNION_UI_CREATE_LEGION_RET, sproto)
end
AvatarMember.SRPC_PRCNotifyLegionInfoResponse = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_PRCNotifyLegionInfoResponse sproto:%s", sproto)
    local find = false
    local selfAvatarInfo = self:GetUnionMemerInfoByAvId(ClientProxy:GetAvatarId())
    local myOldLegionId = (selfAvatarInfo and selfAvatarInfo.legionId or -1)
    self.unionInfo.legions = (self.unionInfo.legions or {})
    for v_9, v_10 in pairs(self.unionInfo.legions) do
        if v_10.legionId == sproto.legionId then
            table.Update(v_10, sproto)
            find = true
            break
        end
    end
    if find == false then
        table.insert(self.unionInfo.legions, sproto)
    end
    local memberSet = {}
    local myNewLegionId = nil
    for v_11, v_12 in pairs(sproto.memberList) do
        local avatarInfo = self:GetUnionMemerInfoByAvId(v_12)
        if avatarInfo then
            avatarInfo.legionId = sproto.legionId
            avatarInfo.legionLeader = avatarInfo.avatarId == sproto.legionLeaderId
            memberSet[v_12] = 1
            if v_12 == ClientProxy.avatarId then
                myNewLegionId = avatarInfo.legionId
            end
        end
    end
    self.unionInfo.members = (self.unionInfo.members or {})
    for v_11, v_12 in pairs(self.unionInfo.members) do
        if not memberSet[v_12.avatarId] and v_12.legionId == sproto.legionId then
            v_12.legionId = 0
            v_12.legionLeader = false
        end
    end
    if myNewLegionId ~= nil and myNewLegionId ~= myOldLegionId then
        ClientProxy:ClearChatHistory(CommonConst.ChatType.Group)
        ClientProxy:RPCGetChatMessageByType(CommonConst.ChatType.Group)
        self:RefreshUnionScheduleReddot()
        ClientProxy:RPCGetTacticalCommand()
    end
    self:UpdateUnionLegions()
end
AvatarMember.SRPC_RPCReqGetAllLegionInfo = function(self)
    self:CallServer("SRPC_RPCReqGetAllLegionInfo", {})
end
AvatarMember.SRPC_RPCReqGetAllLegionInfoResponse = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RPCReqGetAllLegionInfoResponse sproto:%s", sproto)
    self.unionInfo.legions = sproto.legions
    self:UpdateUnionLegions()
end
AvatarMember.SRPC_RPCDisbandLegion = function(self, legionId)
    if self:GetUnionLegionById(legionId) == nil then
        MessageMgr:ShowErrorCode(ErrCode.UNION_LEGION_NOT_EXIST)
        return
    end
    self:CallServer("SRPC_RPCDisbandLegion", { legionId = legionId })
end
AvatarMember.SRPC_RPCDisbandLegionResponse = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RPCDisbandLegionResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self:OnLegionDisbandLegion(sproto.legionId)
end
AvatarMember.RPCDisbandLegionNotifyResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCDisbandLegionNotifyResponse sproto:%s", sproto)
    if sproto.unionId == self:GetUnionId() then
        self:OnLegionDisbandLegion(sproto.legionId)
    end
end
AvatarMember.OnLegionDisbandLegion = function(self, legionId)
    LogMgr:print_r("OnLegionDisbandLegion legionId:%s", legionId)
    self.unionInfo.legions = (self.unionInfo.legions or {})
    self.unionInfo.members = (self.unionInfo.members or {})
    for v_5, v_6 in pairs(self.unionInfo.legions) do
        if v_6.legionId == legionId then
            table.remove(self.unionInfo.legions, v_5)
            break
        end
    end
    for v_5, v_6 in pairs(self.unionInfo.members) do
        if v_6.legionId == legionId then
            v_6.legionId = 0
            v_6.legionLeader = false
        end
    end
    if self.unionInfo.legionsInfo then
        self.unionInfo.legionsInfo[legionId] = nil
    end
    ClientProxy:ClearChatHistory(CommonConst.ChatType.Group)
    GameEvent:Fire(GameEvent.UNION_UI_DISBAN_LEGION, legionId)
    GameEvent:Fire(GameEvent.UNION_UI_UPDATE_LEGION_INFO, legionId)
end
AvatarMember.SRPC_RPCRenameLegion = function(self, legionId, legionName)
    self:CallServer("SRPC_RPCRenameLegion", { legionId = legionId, legionName = legionName })
end
AvatarMember.SRPC_RPCRenameLegionResponse = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RPCRenameLegionResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    if self.unionInfo.legionsInfo[sproto.legionId] then
        self.unionInfo.legionsInfo[sproto.legionId].legionName = sproto.legionName
    end
    for v_6, v_7 in pairs(self.unionInfo.legions) do
        if v_7.legionId == sproto.legionId then
            v_7.legionName = sproto.legionName
            break
        end
    end
    GameEvent:Fire(GameEvent.UNION_UI_UPDATE_LEGION_INFO, sproto.legionId)
    GameEvent:Fire(GameEvent.UNION_UI_LEGION_RENAME_RET)
end
AvatarMember.CheckLegionName = function(self, legionName)
    if #legionName <= 0 then
        return ErrCode.UNION_LEGION_NAME_INVAIL
    end
    local length = Util.GetStrSmartUtf8Length(legionName)
    if tonumber(game_config_common_config.union_legion_name_max_len.content) < length then
        return ErrCode.UNION_LEGION_NAME_TO_LONG
    end
    local code = Util.IsStrSatisfyRegionRule(legionName)
    if code ~= ErrCode.SUCCESS then
        return code
    end
    return ErrCode.SUCCESS
end
AvatarMember.GetLegionMemberIdList = function(self, legionId, equal)
    local ret = {}
    for v_7, v_8 in pairs(self.unionInfo.members) do
        local isSame = v_8.legionId == legionId
        if isSame == equal then
            table.insert(ret, v_8)
        end
    end
    return ret
end
AvatarMember.GetLegionMemberNum = function(self, legionId)
    local legionInfo = self:GetUnionLegionById(legionId)
    return legionInfo.memberNum
end
AvatarMember.SRPC_RPCLegionJoinMember = function(self, legionId, memberList)
    local nowNum = self:GetLegionMemberNum(legionId)
    if tonumber(game_config_common_config.league_legion_max_num.content) < (nowNum + #memberList) then
        MessageMgr:ShowErrorCode(ErrCode.UNION_LEGION_MEMBER_NUM_LIMET)
        return
    end
    self:CallServer("SRPC_RPCLegionJoinMember", { legionId = legionId, memberIdList = memberList })
end
AvatarMember.SRPC_RPCLegionJoinMemberResponse = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RPCLegionJoinMemberResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.UNION_LEGION_OPERATE_SUCCESS)
end
AvatarMember.SRPC_RPCLegionFireMember = function(self, legionId, memgerList)
    self:CallServer("SRPC_RPCLegionFireMember", { legionId = legionId, memberIdList = memgerList })
end
AvatarMember.SRPC_RPCLegionFireMemberResponse = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RPCLegionFireMemberResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        if sproto.legionId and 0 < sproto.legionId then
            local avatarInfo = self:GetUnionMemerInfoByAvId(sproto.legionId)
            if avatarInfo then
                MessageMgr:ShowMessageByName("Message_SRPC_RPCLegionFireMemberResponse", { name = avatarInfo.avatarName })
            end
        else
            MessageMgr:ShowErrorCode(sproto.code)
        end
        return
    end
    GameEvent:Fire(GameEvent.UNION_LEGION_OPERATE_SUCCESS)
end
AvatarMember.CheckIsUnionOffice = function(self, avatarId)
    local officialType = self:GetUnionOfficialType(avatarId)
    return self:CheckIsUnionOfficeByOfficial(officialType)
end
AvatarMember.CheckIsUnionOfficeByOfficial = function(self, officialType)
    return officialType ~= CommonConst.UnionOfficialType.Member and officialType ~= CommonConst.UnionOfficialType.NoUnion
end
AvatarMember.CheckHasCityAccess = function(self, cityId)
    local avatarId = self:GetAvatarId()
    if self:CheckHasUnionAccess(avatarId, "city_build_op_auth") then
        return true
    end
    return self:CheckIsCityManager(cityId)
end
AvatarMember.CheckHasSteadyAccess = function(self, cityId)
    local unionCity = self:GetUnionNpcBuild(cityId)
    if not unionCity then
        return false
    end
    local avatarId = self:GetAvatarId()
    if self:CheckHasUnionAccess(avatarId, "close_city") then
        return true
    end
    return self:CheckIsCityManager(cityId)
end
AvatarMember.CheckIsCityManager = function(self, cityId)
    local avatarId = self:GetAvatarId()
    local buildInfo = self:GetUnionNpcBuild(cityId)
    return buildInfo and buildInfo.manageAvatarId == avatarId
end
AvatarMember.CheckSelfHasUnionAccess = function(self, accessStr, legionId)
    return self:CheckHasUnionAccess(self:GetAvatarId(), accessStr, legionId)
end
AvatarMember.CheckSelfCanViewLegionOnline = function(self, legionId)
    return self:CheckCanViewLegionOnline(self:GetAvatarId(), legionId)
end
AvatarMember.CheckCanViewLegionOnline = function(self, avatarId, legionId)
    if self:CheckHasUnionAccess(avatarId, "union_online_auth") then
        return true
    end
    return (legionId and self:CheckIsUnionLegionLeader(avatarId, legionId) or false)
end
AvatarMember.CheckHasUnionAccess = function(self, avatarId, accessStr, legionId)
    if not self:CheckJoinedUnion() then
        return false
    end
    local officialType = self:GetUnionOfficialType(avatarId)
    if officialType == CommonConst.UnionOfficialType.Leader then
        return true
    end
    if legionId and self:CheckIsUnionLegionLeader(avatarId, legionId) then
        return true
    end
    if union_config_access_detail[accessStr] then
        if union_config_access_detail[accessStr].specify_official and union_config_access[officialType] then
            for v_8, v_9 in pairs(union_config_access_detail[accessStr].specify_official) do
                if v_9 == union_config_access[officialType].official_class then
                    return true
                end
            end
        end
        if self.unionInfo.unionAccessSet[officialType] then
            local accessType = union_config_access_detail[accessStr].access_type
            return self.unionInfo.unionAccessSet[officialType][accessType] ~= nil
        end
    end
    return false
end
AvatarMember.GetUnionAccessListByType = function(self, type)
    return (self.unionInfo.unionAccessSet[type] or {})
end
AvatarMember.GetUnionOfficialType2NumMap = function(self)
    local ret = {}
    if self.unionInfo and self.unionInfo.officials then
        for v_5, v_6 in pairs(self.unionInfo.officials) do
            ret[v_6.type] = (ret[v_6.type] or 0)
            ret[v_6.type] = (ret[v_6.type] + 1)
        end
    end
    return ret
end
AvatarMember.GetUnionSelfOfficialType = function(self)
    local avatarId = self:GetAvatarId()
    return self:GetUnionOfficialType(avatarId)
end
AvatarMember["CheckSelfIsUnionOfficial"] = function(self)
    local avatarId = self:GetAvatarId()
    return self:CheckIsUnionOffice(avatarId)
end
AvatarMember["GetUnionOfficialType"] = function(self, avatarId)
    if self.unionInfo and self.unionInfo.officials then
        local avatarInfo = self.unionInfo.officials[avatarId]
        return (avatarInfo and avatarInfo.type or CommonConst.UnionOfficialType.Member)
    end
    return CommonConst.UnionOfficialType.NoUnion
end
AvatarMember["GetUnionMemberPost"] = function(self, avatarId)
    local type = self:GetUnionOfficialType(avatarId)
    return type, self:CheckIsUnionLegionLeader(avatarId)
end
AvatarMember["GetUnionPostForActivty"] = function(self)
    local type = self:GetUnionSelfOfficialType()
    if type == CommonConst.UnionOfficialType.Leader or type == CommonConst.UnionOfficialType.DeputyLeader or type == CommonConst.UnionOfficialType.DeputyLeaderor2 or type == CommonConst.UnionOfficialType.DeputyLeader3 then
        return CommonConst.UnionPostInActivity.Leaders
    else
        if type == CommonConst.UnionOfficialType.CommanderOfTheLegion or type == CommonConst.UnionOfficialType.Member then
            return CommonConst.UnionPostInActivity.OtherMember
        else
            if type ~= CommonConst.UnionOfficialType.NoUnion then
                return CommonConst.UnionPostInActivity.OtherOfficial
            end
        end
    end
end
AvatarMember["CheckIsUnionLegionLeader"] = function(self, avatarId, legionId)
    local avatarInfo = self:GetUnionMemerInfoByAvId(avatarId)
    if avatarInfo and (legionId or legionId == avatarInfo.legionId) and not legionId then
        return avatarInfo.legionLeader
    end
    if self.unionInfo.legions then
        for v_7, v_8 in pairs(self.unionInfo.legions) do
            if v_8.legionId == avatarId and (legionId or legionId == v_8.legionId) and not legionId then
                return true
            end
        end
    end
    return false
end
AvatarMember["CheckIsCityOwner"] = function(self, avatarId, buildId)
    local avatarInfo = self:GetUnionMemerInfoByAvId(avatarId)
    if not avatarInfo then
        return false
    end
    for v_7, v_8 in pairs(avatarInfo.beAppointCityBuildIdList) do
        if v_8 == buildId then
            return true
        end
    end
    return false
end
AvatarMember["SRPC_RPCLegionAppointLegionLeader"] = function(self, legionId, leader)
    self:CallServer("SRPC_RPCLegionAppointLegionLeader", { legionId = legionId, leader = leader })
end
AvatarMember["SRPC_RPCLegionAppointLegionLeaderResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RPCLegionAppointLegionLeaderResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    for v_6, v_7 in pairs(self.unionInfo.legions) do
        if v_7.legionId == sproto.legionId then
            v_7.legionLeaderId = sproto.leader
            break
        end
    end
    if self.unionInfo.legionsInfo[sproto.legionId] then
        self.unionInfo.legionsInfo[sproto.legionId].legionLeaderId = sproto.leader
    end
    local avatarMember = self:GetUnionMemerInfoByAvId(sproto.leader)
    if avatarMember then
        avatarMember.legionLeader = true
        avatarMember.legionId = sproto.legionId
    end
    local oldAvatarMember = self:GetUnionMemerInfoByAvId(sproto.oldLeader)
    if oldAvatarMember then
        oldAvatarMember.legionLeader = false
        oldAvatarMember.legionId = sproto.legionId
    end
    GameEvent:Fire(GameEvent.UNION_UI_REPLACE_LEGION_LEADER_RET)
end
AvatarMember["SRPC_RPCUpdateUnionDecorationSettingInfo"] = function(self, sendData)
    self:CallServer("SRPC_RPCUpdateUnionDecorationSettingInfo", sendData)
end
AvatarMember["SRPC_RPCUpdateUnionDecorationSettingInfoResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RPCUpdateUnionDecorationSettingInfoResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.unionInfo.showDecoration = sproto.showDecoration
    GameEvent:Fire(GameEvent.UNION_UI_UPDATE_DECORATION_RET, sproto)
end
AvatarMember["SRPC_RPCUpdateUnionSettingInfo"] = function(self, sendData)
    self:CallServer("SRPC_RPCUpdateUnionSettingInfo", sendData)
end
AvatarMember["SRPC_RPCUpdateUnionSettingInfoResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RPCUpdateUnionSettingInfoResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.unionInfo.settingInfo.needApproval = sproto.needApproval
    self.unionInfo.settingInfo.needHallLevelLimit = sproto.needHallLevelLimit
    self.unionInfo.settingInfo.hallLevelLimit = sproto.hallLevelLimit
    self.unionInfo.announcement = sproto.announcement
    if sproto.unionLanguage ~= nil then
        self.unionInfo.unionLanguage = sproto.unionLanguage
    end
    GameEvent:Fire(GameEvent.UNION_UI_UPDATE_UNIONINFO_RET, sproto)
end
AvatarMember["SRPC_RPCUpdateUnionResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RPCUpdateUnionResponse sproto:%s", sproto)
    if sproto.unionId <= 0 then
        self:OnClearUnionInfo()
        GameEvent:Fire(GameEvent.UNION_LEAVE_INFO)
    else
        self.unionInfo.unionId = sproto.unionId
        self:MarkUnionJoinRewardEverJoinedUnion()
        GameEvent:Fire(GameEvent.UNION_JOIN_INFO, { joinUnion = true })
    end
    GameEvent:Fire(GameEvent.UNION_ON_UNION_CHANGE, sproto.unionId)
end
AvatarMember["SRPC_RPCProcessJoinApplyMsg"] = function(self, agree, orderList)
    self:CallServer("SRPC_RPCProcessJoinApplyMsg", { agree = agree, orderList = orderList })
end
AvatarMember["SRPC_RPCProcessJoinApplyMsgResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RPCProcessJoinApplyMsgResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
    end
    for v_6, v_7 in ipairs((sproto.orderList or {})) do
        for v_11, v_12 in ipairs(self.unionInfo.joinApplyList) do
            if v_12.order == v_7 then
                table.remove(self.unionInfo.joinApplyList, v_11)
                break
            end
        end
    end
    self:OnRefreshUnionApplyRedDot()
    GameEvent:Fire(GameEvent.UNION_UI_GET_JOIN_APPLY_MSG)
end
AvatarMember["SRPC_RPCReqGetJoinApplyMsg"] = function(self)
    self.unionInfo.joinApplyList = {}
    self:CallServer("SRPC_RPCReqGetJoinApplyMsg", {})
end
AvatarMember["SRPC_RPCReqGetJoinApplyMsgResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RPCReqGetJoinApplyMsgResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.unionInfo.joinApplyList = (self.unionInfo.joinApplyList or {})
    for v_6, v_7 in pairs(sproto.joinApplyMsgList) do
        table.insert(self.unionInfo.joinApplyList, v_7)
    end
    if sproto.last then
        GameEvent:Fire(GameEvent.UNION_UI_GET_JOIN_APPLY_MSG)
    end
    self.unionInfo.joinApply = (self.unionInfo.joinApply or {})
    self.unionInfo.joinApply.lastSeasonTeamId = sproto.lastSeasonTeamId
    self:OnRefreshUnionApplyRedDot()
end
AvatarMember["SRPC_RPCAddNewJoinApplyMsgResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RPCAddNewJoinApplyMsgResponse sproto:%s", sproto)
    if not self.unionInfo.joinApplyList then
        self.unionInfo.joinApplyList = {}
    end
    local msg = sproto.joinApplyMsg
    if sproto.isAdd then
        local find = false
        for v_8, v_9 in ipairs(self.unionInfo.joinApplyList) do
            if v_9.order == msg.order then
                self.unionInfo.joinApplyList[v_8] = msg
                find = true
                break
            end
        end
        if not find then
            table.insert(self.unionInfo.joinApplyList, msg)
        end
    else
        for v_7, v_8 in ipairs(self.unionInfo.joinApplyList) do
            if v_8.order == msg.order then
                table.remove(self.unionInfo.joinApplyList, v_7)
                break
            end
        end
    end
    self:OnRefreshUnionApplyRedDot()
end
AvatarMember["GetUnionJoinApplyList"] = function(self)
    return (self.unionInfo.joinApplyList or {})
end
AvatarMember["GetUnionJoinLastSeasonTeamId"] = function(self)
    return self.unionInfo.joinApply.lastSeasonTeamId
end
AvatarMember["SRPC_RpcUpdateUnionApplyListResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RpcUpdateUnionApplyList proto:%s", sproto)
    self.unionInfo.unionJoinApplySet = {}
    for v_6, v_7 in pairs(sproto.unionJoinApplyList) do
        self.unionInfo.unionJoinApplySet[v_7] = 1
    end
end
AvatarMember["GetUnionJoinApplySet"] = function(self)
    return self.unionInfo.unionJoinApplySet
end
AvatarMember["SRPC_RpcGetUnionInviteAvatarList"] = function(self)
    self:CallServer("SRPC_RpcGetUnionInviteAvatarList", {})
end
AvatarMember["SRPC_RpcGetUnionInviteAvatarListResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RpcGetUnionInviteAvatarListResponse:%s", sproto)
    GameEvent:Fire(GameEvent.UNION_UI_GET_RANDOM_AVATAR_INVITE_LIST, sproto.inviteInfoList)
end
AvatarMember["SRPC_RpcSearchAvatarInviteUnion"] = function(self, avatarName)
    self:CallServer("SRPC_RpcSearchAvatarInviteUnion", { avatarName = avatarName })
end
AvatarMember["SRPC_RpcSearchAvatarInviteUnionResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RpcSearchAvatarInviteUnionResponse:%s", sproto)
    GameEvent:Fire(GameEvent.UNION_UI_GET_RANDOM_AVATAR_INVITE_LIST, sproto.inviteInfoList, true)
end
AvatarMember["SRPC_RpcGetBeInviteUnionList"] = function(self)
    self:CallServer("SRPC_RpcGetBeInviteUnionList", {})
end
AvatarMember["SRPC_RpcGetBeInviteUnionListResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RpcGetBeInviteUnionListResponse sproto:%s", sproto)
    self.unionInfo.unionInviteLetterList = {}
    local unionId2Idx = {}
    for v_7, v_8 in pairs(self.unionInfo.unionInviteLetterList) do
        unionId2Idx[v_8.unionId] = v_7
    end
    for v_7, v_8 in pairs(sproto.unionList) do
        local toidx = unionId2Idx[v_8.unionId]
        if toidx then
            self.unionInfo.unionInviteLetterList[toidx] = v_8
        else
            table.insert(self.unionInfo.unionInviteLetterList, v_8)
        end
    end
    self:OnRefreshInviteRedDot()
    GameEvent:Fire(GameEvent.UNION_UI_GET_BE_INVITEUNION_LIST, self.unionInfo.unionInviteLetterList)
end
AvatarMember["SRPC_RpcUnionInviteAvatar"] = function(self, avatarIdList)
    self:CallServer("SRPC_RpcUnionInviteAvatar", { avatarIdList = avatarIdList })
end
AvatarMember["SRPC_RpcUnionInviteAvatarResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RpcUnionInviteAvatarResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    MessageMgr:ShowMessageByName("Message_SRPC_RpcUnionInviteAvatarResponse")
end
AvatarMember["SRPC_RpcRefuseBeInviteUnion"] = function(self, unionList)
    self:CallServer("SRPC_RpcRefuseBeInviteUnion", { unionList = unionList })
end
AvatarMember["SRPC_RpcRefuseBeInviteUnionResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RpcRefuseBeInviteUnionResponse sprot:%s", sproto)
    local refuseUinionIdSet = {}
    for v_7, v_8 in pairs(sproto.unionList) do
        refuseUinionIdSet[v_8] = 1
    end
    for i_7 = #self.unionInfo.unionInviteLetterList, 1, -1 do
        local data = self.unionInfo.unionInviteLetterList[i_7]
        if refuseUinionIdSet[data.unionId] then
            table.remove(self.unionInfo.unionInviteLetterList, i_7)
        end
    end
    self:OnRefreshInviteRedDot()
    GameEvent:Fire(GameEvent.UNION_UI_GET_BE_INVITEUNION_LIST, self.unionInfo.unionInviteLetterList)
end
AvatarMember["SRPC_RpcAcceptBeInviteUnion"] = function(self, unionId)
    self:CallServer("SRPC_RpcAcceptBeInviteUnion", { unionId = unionId })
end
AvatarMember["SRPC_RpcAcceptBeInviteUnionResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RpcAcceptBeInviteUnionResponse sproto:%s", sproto)
    if sproto.code == ErrCode.UNION_IS_DISMISSING then
        ClientProxy:SRPC_RpcGetBeInviteUnionList()
    end
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.unionInfo.unionInviteLetterList = {}
    self:OnRefreshInviteRedDot()
    GameEvent:Fire(GameEvent.UNION_UI_ACCEPT_INVITEUNION_LIST)
end
AvatarMember["SRPC_RpcSearchUnion"] = function(self, unionName, lockState)
    self:CallServer("SRPC_RpcSearchUnion", { unionName = unionName, lockState = lockState })
end
AvatarMember["SRPC_RpcSearchUnionResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.UNION_ON_SEARCH_RET, sproto.unionList)
end
AvatarMember["SRPC_RPCGetOnlineChangeResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RPCGetOnlineChangeResponse sproto:%s", sproto)
    self.unionInfo.members = (self.unionInfo.members or {})
    for v_6, v_7 in pairs(self.unionInfo.members) do
        if v_7.avatarId == sproto.avatarId then
            v_7.isOnline = sproto.isOnline
            break
        end
    end
    GameEvent:Fire(GameEvent.UNION_ON_CHANGE_MEMBER_ONLINE)
end
AvatarMember["GetOnlineInfo"] = function(self)
    local num = 0
    self.unionInfo.members = (self.unionInfo.members or {})
    for v_5, v_6 in pairs(self.unionInfo.members) do
        if v_6.isOnline then
            num = (num + 1)
        end
    end
    return self.unionInfo.memberNum, num
end
AvatarMember["GetLegionOnlineInfo"] = function(self, legionId)
    local legionInfo = self:GetUnionLegionById(legionId)
    local num = 0
    local total = 0
    for v_8, v_9 in pairs(legionInfo.members) do
        local memberInfo = self:GetUnionMemerInfoByAvId(v_8)
        total = (total + 1)
    end
    return total, num
end
AvatarMember["GetUnionLogMaxId"] = function(self, type)
    if self.unionInfo.loggingSet[type] == nil then
        self.unionInfo.loggingSet[type] = {}
        self.unionInfo.newLogIdSet[type] = 0
    end
    return self.unionInfo.newLogIdSet[type]
end
AvatarMember["GetUnionLogList"] = function(self, type)
    if self.unionInfo.loggingSet[type] == nil then
        self.unionInfo.loggingSet[type] = {}
        self.unionInfo.newLogIdSet[type] = 0
    end
    return self.unionInfo.loggingSet[type]
end
AvatarMember["SRPC_RpcReqUnionLog"] = function(self, type, startId)
    self:CallServer("SRPC_RpcReqUnionLog", { type = type, startId = startId })
end
AvatarMember["SRPC_RpcReqUnionLogResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RpcReqUnionLogResponse sproto:%s", sproto)
    if self.unionInfo.loggingSet[sproto.type] == nil then
        self.unionInfo.loggingSet[sproto.type] = {}
        self.unionInfo.newLogIdSet[sproto.type] = 0
    end
    self.unionInfo.loggingSet[sproto.type] = table.MergeOrderList(self.unionInfo.loggingSet[sproto.type], sproto.logList, function(a, b)
        return a.o <= b.o
    end)
    local len = #self.unionInfo.loggingSet[sproto.type]
    if 0 >= len or not self.unionInfo.loggingSet[sproto.type][len].o then
        local max = 0
    end
    if self.unionInfo.newLogIdSet[sproto.type] < 0 then
        self.unionInfo.newLogIdSet[sproto.type] = 0
    end
    if sproto.last then
        GameEvent:Fire(GameEvent.UNION_UI_GET_UNION_LOG, sproto.type)
    end
end
AvatarMember["GetUnionLogToStr"] = function(self, info)
    return UnionLogFactory:LogStr(info)
end
AvatarMember["GetUnionBriefInfo"] = function(self, unionId)
    return self.unionBriefInfo[unionId]
end
AvatarMember["GetAllUnionBriefInfo"] = function(self)
    return self.unionBriefInfo
end
AvatarMember["OnReConnectUnion"] = function(self)
    for v_4, v_5 in pairs(self.unionInRequest) do
        self.unionNeedRequest[v_4] = true
    end
    self.unionInRequest = {}
    self:StartUnionBriefTimer()
end
AvatarMember["CheckUnionBriefRequest"] = function(self)
    if next(self.unionNeedRequest) then
        local reqList = {}
        for v_5, v_6 in pairs(self.unionNeedRequest) do
            self.unionInRequest[v_5] = true
            table.insert(reqList, v_5)
        end
        self.unionNeedRequest = {}
        self:SRPC_RpcGetUnionSimpleInfo(reqList)
    end
    self.unionRequestTimer = nil
end
AvatarMember["MarkUnionBriefInfo"] = function(self, blockData)
    if not blockData.unionId or blockData.unionId <= 0 then
        return
    end
    if self.unionBriefInfo[blockData.unionId] or self.unionInRequest[blockData.unionId] then
        return
    end
    self.unionNeedRequest[blockData.unionId] = true
    self:StartUnionBriefTimer()
end
AvatarMember["StartUnionBriefTimer"] = function(self)
    if not self.unionRequestTimer then
        self.unionRequestTimer = ClientTimer:AddTimer(0, self.CheckUnionBriefRequest, self)
    end
end
AvatarMember["CancelUnionBriefTimer"] = function(self)
    if self.unionRequestTimer then
        ClientTimer:CancelTimer(self.unionRequestTimer)
    end
    self.unionRequestTimer = nil
end
AvatarMember["SRPC_RpcGetUnionSimpleInfo"] = function(self, unionList)
    if unionList and 0 < #unionList then
        LogMgr:print_r("SRPC_RpcGetUnionSimpleInfo %s", unionList)
        self:CallServer("SRPC_RpcGetUnionSimpleInfo", { unionIdList = unionList })
    end
end
AvatarMember["SRPC_RpcGetUnionSimpleInfoResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RpcGetUnionSimpleInfoResponse %s", sproto)
    local nationChanged = false
    for v_7, v_8 in pairs(sproto.unionSimpleInfoList) do
        if not self.unionBriefInfo[v_8.unionId] or v_8.unionNationColor ~= self.unionBriefInfo[v_8.unionId].unionNationColor then
            nationChanged = true
        end
        self.unionBriefInfo[v_8.unionId] = v_8
        self.unionBriefInfo[v_8.unionId].unionNationTitle = Util.GetUnionNameById(v_8.unionNationTitleId)
        self.unionInRequest[v_8.unionId] = nil
    end
    if nationChanged then
        GameEvent:Fire(GameEvent.UNION_NATION_MAP_STATE_VALUE_CHANGE)
        GameEvent:Fire(GameEvent.ON_UPDATE_NPCCITY_ICON, true)
    end
    GameEvent:Fire(GameEvent.UNION_BRIEF_INFO_CHANGE, sproto.unionSimpleInfoList)
end
AvatarMember["RPCGetAllUnionSimpleInfo"] = function(self)
    self:CallServer("RPCGetAllUnionSimpleInfo")
end
AvatarMember["RPCGetAllUnionSimpleInfoResponse"] = function(self, msgId, sproto)
    for v_6, v_7 in pairs(sproto.unionSimpleInfoList) do
        self.unionBriefInfo[v_7.unionId] = v_7
        self.unionBriefInfo[v_7.unionId].unionNationTitle = Util.GetUnionNameById(v_7.unionNationTitleId)
        self.unionNeedRequest[v_7.unionId] = nil
    end
end
AvatarMember["RPCGetUnionOneBuildForage"] = function(self, buildId)
    self:CallServer("RPCGetUnionOneBuildForage", buildId)
end
AvatarMember["RPCGetUnionOneBuildForageResponse"] = function(self, msgId, sproto)
    GameEvent:Fire(GameEvent.ON_GET_FORAGE_DETAIL_INFO, sproto)
end
AvatarMember["RPCGetUnionBuildForageInfo"] = function(self)
    self:CallServer("RPCGetUnionBuildForageInfo")
end
AvatarMember["RPCGetUnionBuildForageInfoResponse"] = function(self, msgId, sproto)
    GameEvent:Fire(GameEvent.UNION_ON_BUILD_FORAGE_INFO, sproto)
end
AvatarMember["RPCGetPostForageTransportTaskRoute"] = function(self)
    self:CallServer("RPCGetPostForageTransportTaskRoute")
end
AvatarMember["RPCGetPostForageTransportTaskRouteResponse"] = function(self, msgId, sproto)
    GameEvent:Fire(GameEvent.UNION_ON_ALL_POST_FORAGE_ROUTE, sproto)
end
AvatarMember["RPCQueryTransportForageRoute"] = function(self, pathData)
    self:CallServer("RPCQueryTransportForageRoute", pathData)
end
AvatarMember["RPCQueryTransportForageRouteResponse"] = function(self, msgId, sproto)
    GameEvent:Fire(GameEvent.UNION_ON_TRANSPORT_FORAGE_ROUTE, sproto)
end
AvatarMember["RPCPostForageTransportTask"] = function(self, postData)
    self:CallServer("RPCPostForageTransportTask", postData)
end
AvatarMember["RPCPostForageTransportTaskResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    MessageMgr:ShowMessageByName("ForageTransport_success")
    GameEvent:Fire(GameEvent.UNION_ON_POST_FORAGE_TRANSPORT_OK, sproto)
end
AvatarMember["RPCGetPostForageTransportTask"] = function(self)
    self:CallServer("RPCGetPostForageTransportTask")
end
AvatarMember["RPCGetPostForageTransportTaskResponse"] = function(self, msgId, sproto)
    self.forageTaskMap = {}
    for v_6, v_7 in ipairs(sproto.taskList) do
        local fromData = ClientProxy:GetUnionBuildCommonData(v_7.fromBuildId)
        local toData = ClientProxy:GetUnionBuildCommonData(v_7.toBuildId)
        local forageData1 = ClientProxy:GetForageBuildForage(v_7.fromBuildId)
        local forageData2 = ClientProxy:GetForageBuildForage(v_7.toBuildId)
        if fromData and toData and forageData1 and forageData2 then
            fromData.forageNum = BuildHelper:GetForageByServerData(forageData1)
            fromData.forageMaxNum = forageData1.forageLimit
            toData.forageNum = BuildHelper:GetForageByServerData(forageData2)
            toData.forageMaxNum = forageData2.forageLimit
            local oneTask = { eID = v_7.eID, fromData = fromData, toData = toData, estimatedtime = v_7.estimatedtime, startTime = v_7.startTime, transportStartTime = v_7.transportStartTime, joined = v_7.joined, curArmyNum = (v_7.curArmyNum or 0), volumeOfTransport = (v_7.volumeOfTransport or 0) }
            self.forageTaskMap[v_7.eID] = oneTask
        end
    end
    GameEvent:Fire(GameEvent.UNION_ON_GET_POST_FORAGE_TASK, sproto)
end
AvatarMember["GetPostForageTaskMap"] = function(self)
    return self.forageTaskMap
end
AvatarMember["RPCGetPostForageTransportTaskAndArmyStateInfo"] = function(self, eData)
    self:CallServer("RPCGetPostForageTransportTaskAndArmyStateInfo", eData)
end
AvatarMember["RPCGetPostForageTransportTaskAndArmyStateInfoResponse"] = function(self, msgId, sproto)
    GameEvent:Fire(GameEvent.UNION_ON_GET_POST_ROAD_AND_ARMY_STATE, sproto)
end
AvatarMember["RPCGetForageTransportTpl"] = function(self)
    self:CallServer("RPCGetForageTransportTpl")
end
AvatarMember["RPCGetForageTransportTplResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCGetForageTransportTplResponse: %s", sproto)
    self.forageTransportTplList = (sproto.tplList or {})
    GameEvent:Fire(GameEvent.ON_GET_FORAGE_ROAD_SUCCESS)
end
AvatarMember["GetForageTransportTplList"] = function(self)
    return self.forageTransportTplList
end
AvatarMember["RPCSaveForageTransportTpl"] = function(self, tpl)
    self:CallServer("RPCSaveForageTransportTpl", { tpl = tpl })
end
AvatarMember["RPCSaveForageTransportTplResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCSaveForageTransportTplResponse: %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.ON_FORAGE_ROAD_SAVE_SUCCESS, sproto.tplId)
    ClientProxy:RPCGetForageTransportTpl()
end
AvatarMember["RPCDeleteForageTransportTpl"] = function(self, tplId)
    self:CallServer("RPCDeleteForageTransportTpl", { tplId = tplId })
end
AvatarMember["RPCDeleteForageTransportTplResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCDeleteForageTransportTplResponse: %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.ON_FORAGE_ROAD_DELETE_SUCCESS, sproto.tplId)
    ClientProxy:RPCGetForageTransportTpl()
end
AvatarMember["RPCGetPostForageTransportTaskIdList"] = function(self)
    self:CallServer("RPCGetPostForageTransportTaskIdList")
end
AvatarMember["RPCGetPostForageTransportTaskIdListResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCGetPostForageTransportTaskIdListResponse: %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.forageTransportTaskIdList = {}
    if sproto.eIDList then
        for v_6, v_7 in pairs(sproto.eIDList) do
            self.forageTransportTaskIdList[v_7] = true
        end
        self:RefreshForageTaskRedDot()
    end
end
AvatarMember["RPCNotifyForageTransportIdResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCNotifyForageTransportIdResponse: %s", sproto)
    if sproto.eID and sproto.action then
        local forageTaskMap = self:GetPostForageTaskMap()
        if sproto.action == CommonConst.ForageTransportType.Add then
            self.forageTransportTaskIdList[sproto.eID] = true
            if forageTaskMap[sproto.eID] then
                forageTaskMap[sproto.eID].joined = true
            end
        else
            if sproto.action == CommonConst.ForageTransportType.Remove then
                self.forageTransportTaskIdList[sproto.eID] = nil
                if forageTaskMap[sproto.eID] then
                    forageTaskMap[sproto.eID].joined = false
                end
            end
        end
        self:RefreshForageTaskRedDot()
        GameEvent:Fire(GameEvent.ON_CHANGE_FORAGE_TASK_JOINED, sproto)
    end
end
AvatarMember["RefreshForageTaskRedDot"] = function(self)
    local forageTaskHasRead = UserData:GetPlayerTable("ForageTaskHasRead", {})
    local redDotNum = 0
    for v_6, v_7 in pairs(self.forageTransportTaskIdList) do
    end
    ClientRedDotMgr:SetValue("unionForageTransportTask", nil, redDotNum)
end
AvatarMember["ResetForageTaskRedDot"] = function(self)
    local k = {}
    local forageTaskHasRead = UserData:GetPlayerTable("ForageTaskHasRead", k)
    for v_5, v_6 in pairs(self.forageTransportTaskIdList) do
        forageTaskHasRead[v_5] = true
    end
    UserData:SetPlayerTable("ForageTaskHasRead", forageTaskHasRead)
    self:RefreshForageTaskRedDot()
end
AvatarMember["GetUnionNpcBuild"] = function(self, buildId)
    if self.unionInfo.buildInfo and self.unionInfo.buildInfo.npcBuildInfoSet then
        return self.unionInfo.buildInfo.npcBuildInfoSet[buildId]
    end
    return nil
end
AvatarMember["GetAllUnionConstructBuild"] = function(self)
    if self.unionInfo.buildInfo and self.unionInfo.buildInfo.constructBuildInfoSet then
        return self.unionInfo.buildInfo.constructBuildInfoSet
    end
    return {}
end
AvatarMember["GetUnionBuildingAndTagList"] = function(self)
    local ret = {}
    local unionBuildings = ClientProxy:GetAllUnionConstructBuild()
    for v_6, v_7 in pairs(unionBuildings) do
        local _tbl_1 = { buildId = v_7.buildId, cfgId = v_7.buildCfgId, coord = v_7.centerCoord, name = (v_7.buildName or ""), type = v_7.type, status = v_7.status, buildEndTime = v_7.buildEndTime, markType = CommonConst.MarkType.Union }
        table.insert(ret, _tbl_1)
    end
    local mcx, mcy = MapHelper:GetCoordByInt(ClientProxy.CityComp.cityCoord)
    table.sort(ret, function(l, r)
        if l.type == r.type then
            local lcx, lcy = MapHelper:GetCoordByInt(l.coord)
            local rcx, rcy = MapHelper:GetCoordByInt(r.coord)
            local lDis = MapArmyHelper:GetEuclidDist(lcx, lcy, mcx, mcy)
            local rDis = MapArmyHelper:GetEuclidDist(rcx, rcy, mcx, mcy)
            return lDis < rDis
        else
            return l.type < r.type
        end
    end)
    local unionTags = {}
    for v_9, v_10 in ipairs((ClientProxy:GetAllUnionTags() or {})) do
        table.insert(unionTags, { name = v_10.name, id = v_10.ID, coord = v_10.coord, expireTime = v_10.expireTime, markType = CommonConst.MarkType.Union })
    end
    table.sort(unionTags, function(l, r)
        local lcx, lcy = MapHelper:GetCoordByInt(l.coord)
        local rcx, rcy = MapHelper:GetCoordByInt(r.coord)
        local lDis = MapArmyHelper:GetEuclidDist(lcx, lcy, mcx, mcy)
        local rDis = MapArmyHelper:GetEuclidDist(rcx, rcy, mcx, mcy)
        return lDis < rDis
    end)
    for v_9, v_10 in ipairs(unionTags) do
        table.insert(ret, v_10)
    end
    return ret
end
AvatarMember["GetUnionConstructBuild"] = function(self, buildId)
    if self.unionInfo.buildInfo and self.unionInfo.buildInfo.constructBuildInfoSet then
        return self.unionInfo.buildInfo.constructBuildInfoSet[buildId]
    end
    return nil
end
AvatarMember["GetUnionBuildNumByType"] = function(self, buildType)
    local ret = 0
    if self.unionInfo.buildInfo and self.unionInfo.buildInfo.constructBuildInfoSet then
        for v_6, v_7 in pairs(self.unionInfo.buildInfo.constructBuildInfoSet) do
            if v_7.type == buildType and v_7.buildCfgId ~= CommonConst.ConstructionId.OriginUnionSiegeCamp then
                ret = (ret + 1)
            end
        end
    end
    return ret
end
AvatarMember["GetUnionBuildsByType"] = function(self, buildType)
    local ret = {}
    if self.unionInfo.buildInfo and self.unionInfo.buildInfo.constructBuildInfoSet then
        for v_6, v_7 in pairs(self.unionInfo.buildInfo.constructBuildInfoSet) do
            if v_7.type == buildType then
                table.insert(ret, v_7)
            end
        end
    end
    return ret
end
AvatarMember["GetUnionBuild"] = function(self, buildId)
    local build = self:GetUnionNpcBuild(buildId)
    if build then
        return build
    end
    return (self:GetUnionConstructBuild(buildId) or self:GetPersonalBuildInfoByBuildId(buildId))
end
AvatarMember["GetUnionBuildCommonData"] = function(self, buildId)
    local commonData = {}
    local build = self:GetUnionNpcBuild(buildId)
    if build then
        local designData = map_structure_map_structure[build.buildId]
        if not designData then
            return nil
        end
        commonData.buildId = build.buildId
        commonData.buildCfgId = build.buildId
        commonData.buildType = designData.general_type
        commonData.buildName = designData.name
        commonData.centerCoord = BuildHelper:GetBuildCenterPos(build.buildId)
        commonData.buildLv = designData.level
        return commonData
    end
    build = self:GetUnionConstructBuild(buildId)
    if build then
        local designData = map_structure_construction[build.buildCfgId]
        if not designData then
            return nil
        end
        commonData.buildId = build.buildId
        commonData.buildCfgId = build.buildCfgId
        commonData.buildType = build.type
        commonData.buildName = designData.name
        commonData.centerCoord = build.centerCoord
        commonData.buildLv = 1
        return commonData
    end
    return nil
end
AvatarMember["GetUnionNpcInnerBuildByDesignId"] = function(self, buildId, designId)
    local buildInfo = self:GetUnionNpcBuild(buildId)
    if not buildInfo then
        return nil
    end
    if buildInfo.buildList then
        for v_7, v_8 in pairs(buildInfo.buildList) do
            if v_8.designId == designId then
                return v_8
            end
        end
    end
    return nil
end
AvatarMember["GetUnionNpcInnerBuild"] = function(self, buildId, posId)
    local buildInfo = self:GetUnionNpcBuild(buildId)
    if not buildInfo then
        return nil
    end
    if buildInfo.buildList then
        for v_7, v_8 in pairs(buildInfo.buildList) do
            if v_8.posId == posId then
                return v_8
            end
        end
    end
    return nil
end
AvatarMember["GetNpcIBuildNumByQuality"] = function(self, buildId, quality)
    local npcBuild = self:GetUnionNpcBuild(buildId)
    local ret = 0
    if npcBuild then
        for v_8, v_9 in pairs(npcBuild.buildList) do
            if map_structure_city_build[v_9.designId].build_quality == quality then
                ret = (ret + 1)
            end
        end
    end
    return ret
end
AvatarMember["GetAllUnionNpcBuild"] = function(self)
    if self.unionInfo.buildInfo and self.unionInfo.buildInfo.npcBuildInfoSet then
        return self.unionInfo.buildInfo.npcBuildInfoSet
    end
    return {}
end
AvatarMember["GetForageNpcBuild"] = function(self)
    local forageBuildList = {}
    if self.unionInfo.buildInfo and self.unionInfo.buildInfo.npcBuildInfoSet then
        for v_5, v_6 in pairs(self.unionInfo.buildInfo.npcBuildInfoSet) do
            local cityCfg = map_structure_map_structure[v_5]
            if cityCfg then
                table.insert(forageBuildList, v_6)
            end
        end
    end
    return forageBuildList
end
AvatarMember["GetCityTypeNpcBuild"] = function(self)
    local cityBuildList = {}
    if self.unionInfo.buildInfo and self.unionInfo.buildInfo.npcBuildInfoSet then
        for v_5, v_6 in pairs(self.unionInfo.buildInfo.npcBuildInfoSet) do
            local cityCfg = map_structure_map_structure[v_5]
            if cityCfg and cityCfg.general_type == CommonConst.StructureType.City then
                table.insert(cityBuildList, v_6)
            end
        end
    end
    return cityBuildList
end
AvatarMember["GetCityTypeNpcBuildListOfType"] = function(self, typeFilter)
    local cityBuildList = {}
    if self.unionInfo.buildInfo and self.unionInfo.buildInfo.npcBuildInfoSet then
        for v_6, v_7 in pairs(self.unionInfo.buildInfo.npcBuildInfoSet) do
            local cityCfg = map_structure_map_structure[v_6]
            if cityCfg and cityCfg.general_type == CommonConst.StructureType.City and (typeFilter[cityCfg.city_type] or typeFilter == nil) then
                table.insert(cityBuildList, v_7)
            end
        end
    end
    return cityBuildList
end
AvatarMember["GetCityTypeNpcBuildList4Tribe"] = function(self)
    local typeFilter = { [CommonConst.CityStatus.NORMAL] = true, [CommonConst.CityStatus.COUNTYSEAT] = true, [CommonConst.CityStatus.STATECAPITAL] = true, [CommonConst.CityStatus.CAPITAL] = true }
    return self:GetCityTypeNpcBuildListOfType(typeFilter)
end
AvatarMember["GetNpcBuildListOfGeneralType"] = function(self, type)
    local npcBuildList = {}
    if self.unionInfo.buildInfo and self.unionInfo.buildInfo.npcBuildInfoSet then
        for v_6, v_7 in pairs(self.unionInfo.buildInfo.npcBuildInfoSet) do
            local cityCfg = map_structure_map_structure[v_6]
            if cityCfg and cityCfg.general_type == type then
                table.insert(npcBuildList, v_7)
            end
        end
    end
    return npcBuildList
end
AvatarMember["GetForageConstructionBuild"] = function(self)
    local forageBuildList = {}
    if self.unionInfo.buildInfo and self.unionInfo.buildInfo.constructBuildInfoSet then
        for v_5, v_6 in pairs(self.unionInfo.buildInfo.constructBuildInfoSet) do
            if BuildHelper:CheckBuildCanForageTransport(v_6.type) and v_6.status ~= CommonConst.StructureStatus.BUILDING then
                table.insert(forageBuildList, v_6)
            end
        end
    end
    return forageBuildList
end
AvatarMember["InSupplyInConstructionBuild"] = function(self, coord)
    local cx, cy = MapHelper:GetCoordByInt(coord)
    if self.unionInfo.buildInfo and self.unionInfo.buildInfo.constructBuildInfoSet then
        for v_7, v_8 in pairs(self.unionInfo.buildInfo.constructBuildInfoSet) do
            local buildType = v_8.type
            local centerCoord = v_8.centerCoord
            local bx, by = MapHelper:GetCoordByInt(centerCoord)
            if (buildType ~= CommonConst.StructureType.UnionSiegeCamp or buildType == CommonConst.StructureType.UnionCamp) and v_8.Supply and v_8.staus ~= CommonConst.StructureStatus.DEFAULT then
                while true do
                    if buildType == CommonConst.StructureType.UnionCamp then
                        local forageData = self:GetForageBuildForage(v_7)
                        if not forageData.forage then break end
                        if forageData.forage <= 0 then
                            break
                        end
                    end
                    local buildSupplyRange = (v_8.Supply.buildSupplyRange or 0)
                    local len = bit32.lshift(buildSupplyRange, 1)
                    local minX, maxX, minY, maxY = MapHelper:GetRectangleRange(bx, by, len, len)
                    if minX > cx or cx > maxX or minY > cy or cy > maxY then break end
                    LogMgr:debug("[InSupplyInConstructionBuild] type:%s len:%s", buildType, len)
                    return true
                end
            end
        end
    end
    return false
end
AvatarMember["GetForageBuildForage"] = function(self, buildId)
    local npcBuild = self:GetUnionNpcBuild(buildId)
    if npcBuild ~= nil then
        return npcBuild.Forage
    end
    local constructionBuild = self:GetUnionConstructBuild(buildId)
    if constructionBuild ~= nil then
        return constructionBuild.Forage
    end
    local playerBuild = self:GetTargetSelfBuildInfo(buildId)
    if playerBuild ~= nil then
        return playerBuild.Forage
    end
    return nil
end
AvatarMember["GetForageMaxNum"] = function(self, buildInfo)
    if buildInfo:GetBuildType() == CommonConst.StructureType.Camp and buildInfo.CheckUndergoingRenovation and buildInfo:CheckUndergoingRenovation() then
        return tonumber(game_config_common_config.forage_after_camp_renovate.content)
    end
    return nil
end
AvatarMember["GetCityForageRatioContent"] = function(self, buildData, isStart)
    local costForage = 0
    local ui = UIMgr:GetUIByName("MapPreviewPathUI")
    local forageNum = buildData.forageNum
    local forageMaxNum = buildData.forageMaxNum
    local color = "C4C4C4"
    return string.format("<color=#%s>%s</color>/%s", (isStart and forageNum < costForage and "eb574f" or "82D18F"), Util.MoneyFmtStr(forageNum), Util.MoneyFmtStr(forageMaxNum))
end
AvatarMember["GetNpcBuildFundProduction"] = function(self, buildId)
    local npcBuild = self:GetUnionNpcBuild(buildId)
    if npcBuild ~= nil then
        return (npcBuild.unionFundProduction or 0)
    end
    return 0
end
AvatarMember["RPCUpdateClientUnionBuild"] = function(self)
    self:CallServer("RPCUpdateClientUnionBuild", {})
end
AvatarMember["RPCUpdateClientUnionBuildResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCUpdateClientUnionBuildResponse sproto:%s", sproto)
    self:InitUnionBuildInfo()
    self.unionInfo.buildInfo.npcBuildInfoSet = {}
    self.unionInfo.buildInfo.constructBuildInfoSet = {}
    for v_6, v_7 in pairs(sproto.npcBuildInfoList) do
        self.unionInfo.buildInfo.npcBuildInfoSet[v_7.buildId] = v_7
    end
    for v_6, v_7 in pairs(sproto.constructBuildInfoList) do
        self.unionInfo.buildInfo.constructBuildInfoSet[v_7.buildId] = v_7
        if v_7.type == CommonConst.StructureType.JiLueCamp then
            self:OnJueLueCampInfoUpdate(v_7.buildId)
        end
    end
    self:ReCalNpcDis()
    GameEvent:Fire(GameEvent.UNION_ON_BUILD_INFO_CHANGE)
    GameEvent:Fire(GameEvent.ON_UPDATE_BUILDING_ICON, true)
end
AvatarMember["RPCNotifyClientUnionBuildResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("1111 RPCNotifyClientUnionBuildResponse sproto:%s", sproto)
    if self.unionInfo and self.unionInfo.unionId <= 0 then
        return
    end
    self:InitUnionBuildInfo()
    for v_6, v_7 in pairs((sproto.constructBuildInfoList or {})) do
        self.unionInfo.buildInfo.constructBuildInfoSet[v_7.buildId] = v_7
        if v_7.type == CommonConst.StructureType.UnionCamp and v_7.Forage then
            AOILodMgr:DirtyOneGrid(v_7.centerCoord, CommonConst.AOILodLayer.Block, 1)
        end
        if v_7.type == CommonConst.StructureType.JiLueCamp then
            self:OnJueLueCampInfoUpdate(v_7.buildId)
        end
    end
    local newNpcCity = {}
    for v_7, v_8 in pairs((sproto.npcBuildInfoList or {})) do
        if not self.unionInfo.buildInfo.npcBuildInfoSet[v_8.buildId] then
            table.insert(newNpcCity, v_8.buildId)
        end
        self.unionInfo.buildInfo.npcBuildInfoSet[v_8.buildId] = v_8
    end
    if 0 < #newNpcCity then
        self:UpdateNpcDis(newNpcCity)
        GameEvent:Fire(GameEvent.UNION_ON_OCCUPY_NPC_CITY, newNpcCity)
    end
    GameEvent:Fire(GameEvent.UNION_ON_BUILD_INFO_CHANGE)
    GameEvent:Fire(GameEvent.ON_UPDATE_BUILDING_ICON, true)
    self:CityManageRedOfficialChange()
    self:RefreshCityOwnerRed()
end
AvatarMember["InitUnionBuildInfo"] = function(self)
    if self.unionInfo and self.unionInfo.buildInfo == nil then
        self.unionInfo.buildInfo = {}
        self.unionInfo.buildInfo.npcBuildInfoSet = {}
        self.unionInfo.buildInfo.constructBuildInfoSet = {}
        self.unionInfo.buildInfo.npcBuildEdges = NpcBuildEdges.New()
    end
end
AvatarMember["ReCalNpcDis"] = function(self)
    if MapHelper:IsCityEdgeInit() then
        local unionNpcIdList = table.ToKList(self.unionInfo.buildInfo.npcBuildInfoSet)
        self.unionInfo.buildInfo.npcBuildEdges:ReCalNpcDis(unionNpcIdList)
        self.npcEdgesNeedUpdate = false
    else
        self.npcEdgesNeedUpdate = true
    end
end
AvatarMember["UpdateNpcDis"] = function(self, newNpcList)
    if self.npcEdgesNeedUpdate then
        return
    end
    if MapHelper:IsCityEdgeInit() then
        self.unionInfo.buildInfo.npcBuildEdges:UpdateNpcDis(newNpcList)
    else
        self.npcEdgesNeedUpdate = true
    end
end
AvatarMember["IsFirstSiegeCamp"] = function(self)
    if not self.unionInfo.buildInfo then
        return false
    end
    for v_4, v_5 in pairs(self.unionInfo.buildInfo.npcBuildInfoSet) do
        local design = map_structure_map_structure[v_4]
        if design and BuildHelper:GetNeedSiegeCamp(v_4, design.general_type) == 1 then
            return false
        end
    end
    return true
end
AvatarMember["GetNpcShortestDis"] = function(self, buildId)
    if not self.unionInfo.buildInfo then
        return 0
    end
    if self.npcEdgesNeedUpdate then
        self:ReCalNpcDis()
    end
    local dis = (self.unionInfo.buildInfo.npcBuildEdges.npcShortestDis[buildId] or 0)
    if dis == self:GetNpcMaxDis() or not self:CheckJoinedUnion() then
        dis = 0
    end
    if 0 < dis then
        dis = (dis - 1)
    end
    local taskId = self:GetTaskIdByFunction("RPCOnOpenCityNotConnectExtraCost")
    if self:GetCurGlobalTaskId() < taskId then
        dis = 0
    end
    return dis
end
AvatarMember["GetNpcMaxDis"] = function(self)
    if self.unionInfo.buildInfo and self.unionInfo.buildInfo.npcBuildEdges then
        return self.unionInfo.buildInfo.npcBuildEdges:GetMaxDistance()
    end
    return 0
end
AvatarMember["RPCDelUnionBuildNotifyResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCDelUnionBuildNotifyResponse sproto:%s", sproto)
    if self:GetUnionId() == sproto.unionId then
        self:InitUnionBuildInfo()
        local npcDel = false
        for v_7, v_8 in pairs(sproto.delBuildIdList) do
            local constructInfo = self.unionInfo.buildInfo.constructBuildInfoSet[v_8]
            self.unionInfo.buildInfo.constructBuildInfoSet[v_8] = nil
            if constructInfo and constructInfo.type == CommonConst.StructureType.JiLueCamp then
                self:OnJueLueCampInfoUpdate(constructInfo.buildId)
            end
            self.unionInfo.buildInfo.npcBuildInfoSet[v_8] = nil
        end
        if npcDel then
            self:ReCalNpcDis()
        end
        GameEvent:Fire(GameEvent.UNION_ON_BUILD_DEL, sproto.delBuildIdList)
    end
    GameEvent:Fire(GameEvent.ON_UPDATE_BUILDING_ICON, true)
    self:CityManageRedOfficialChange()
    self:RefreshCityOwnerRed()
end
AvatarMember["RpcCityAppointment"] = function(self, optionInfo)
    LogMgr:print_r("RpcCityAppointment optionInfo:%s", optionInfo)
    self:CallServer("RpcCityAppointment", optionInfo)
end
AvatarMember["RpcCityAppointmentResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RpcCityAppointmentResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    MessageMgr:ShowMessageByName("CityAppointment_success")
    GameEvent:Fire(GameEvent.ON_UNION_CITY_APPOINT_SUCCESS, sproto)
end
AvatarMember["RPCChangeCityResidenceType"] = function(self, optionInfo)
    LogMgr:print_r("[UCITY] RPCChangeCityResidenceType %s", optionInfo)
    self:CallServer("RPCChangeCityResidenceType", optionInfo)
end
AvatarMember["RPCChangeCityResidenceTypeResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UCITY] RPCChangeCityResidenceTypeResponse:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    MessageMgr:ShowMessageByName("City_settle_success")
end
AvatarMember["RPCChangeCityResidenceApprovalRequired"] = function(self, data)
    LogMgr:print_r("[UCITY] RPCChangeCityResidenceApprovalRequired %s", data)
    self:CallServer("RPCChangeCityResidenceApprovalRequired", data)
end
AvatarMember["RPCChangeCityResidenceApprovalRequiredResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UCITY] RPCChangeCityResidenceApprovalRequiredResponse:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
    end
end
AvatarMember["RPCGetCitysApplicationRed"] = function(self)
    LogMgr:print_r("[UCITY_RED] RPCGetCitysApplicationRed")
    self:CallServer("RPCGetCitysApplicationRed")
end
AvatarMember["RPCGetCitysApplicationRedResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UCITY_RED] RPCGetCitysApplicationRedResponse %s", sproto)
    self.cityApplicationRed = {}
    if sproto.citys then
        for v_6, v_7 in pairs(sproto.citys) do
            self.cityApplicationRed[v_7] = true
        end
    end
    self:RefreshCityManageRed()
end
AvatarMember["RPCNotifyCityApplicationRedResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UCITY_RED] RPCNotifyCityApplicationRed %s", sproto)
    local oldVal = self.cityApplicationRed[sproto.cityId]
    local newVal = sproto.haveRed
    if oldVal ~= newVal then
        self.cityApplicationRed[sproto.cityId] = newVal
        self:RefreshCityManageRed()
    end
end
AvatarMember["RPCGetCityResidenceApplication"] = function(self, data)
    LogMgr:print_r("[UCITY] RPCGetCityResidenceApplication %s", data)
    self:CallServer("RPCGetCityResidenceApplication", data)
end
AvatarMember["RPCGetCityResidenceApplicationResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UCITY] RPCGetCityResidenceApplicationResponse:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.UNION_GET_CITY_RESIDENCE_APPLICATION, sproto)
end
AvatarMember["RPCHandleCityResidenceApplication"] = function(self, data)
    LogMgr:print_r("[UCITY] RPCHandleCityResidenceApplication %s", data)
    self:CallServer("RPCHandleCityResidenceApplication", data)
end
AvatarMember["RPCHandleCityResidenceApplicationResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UCITY] RPCHandleCityResidenceApplicationResponse:%s", sproto)
    GameEvent:Fire(GameEvent.UNION_HANDLE_CITY_RESIDENCE_APPLICATION, sproto)
end
AvatarMember["SRPC_RPCApplyForResidence"] = function(self, data)
    LogMgr:print_r("[UCITY] SRPC_RPCApplyForResidence %s", data)
    self:CallServer("SRPC_RPCApplyForResidence", data)
end
AvatarMember["SRPC_RPCApplyForResidenceResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UCITY] SRPC_RPCApplyForResidenceResponse:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
    end
end
AvatarMember["RPCGetCityResidenceQualifiedMember"] = function(self, data)
    LogMgr:print_r("[UCITY] RPCGetCityResidenceQualifiedMember %s", data)
    self:CallServer("RPCGetCityResidenceQualifiedMember", data)
end
AvatarMember["RPCGetCityResidenceQualifiedMemberResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UCITY] RPCGetCityResidenceQualifiedMemberResponse:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.UNION_GET_CITY_RESIDENCE_QUALIFIED_MEMBER, sproto)
end
AvatarMember["RPCHandleCityResidenceQualifiedMember"] = function(self, data)
    LogMgr:print_r("[UCITY] RPCHandleCityResidenceQualifiedMember %s", data)
    self:CallServer("RPCHandleCityResidenceQualifiedMember", data)
end
AvatarMember["RPCHandleCityResidenceQualifiedMemberResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UCITY] RPCHandleCityResidenceQualifiedMemberResponse:%s", sproto)
    GameEvent:Fire(GameEvent.UNION_HANDLE_CITY_RESIDENCE_QUALIFIED_MEMBER, sproto)
end
AvatarMember["RPCInviteForCityResidence"] = function(self, data)
    LogMgr:print_r("[UCITY] RPCInviteForCityResidence %s", data)
    self:CallServer("RPCInviteForCityResidence", data)
end
AvatarMember["RPCInviteForCityResidenceResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UCITY] RPCInviteForCityResidenceResponse:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
    end
    GameEvent:Fire(GameEvent.UNION_INVITE_FOR_CITY_RESIDENCE, sproto)
end
AvatarMember["RPCInviteLegionForCityResidence"] = function(self, data)
    LogMgr:print_r("[UCITY] RPCInviteLegionForCityResidence %s", data)
    self:CallServer("RPCInviteLegionForCityResidence", data)
end
AvatarMember["RPCInviteLegionForCityResidenceResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UCITY] RPCInviteLegionForCityResidenceResponse:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
    end
    GameEvent:Fire(GameEvent.UNION_INVITE_LEGION_FOR_CITY_RESIDENCE, sproto)
end
AvatarMember["SRPC_RPCTryRegisterResidence"] = function(self, data)
    if self.lastSRPC_RPCTryRegisterResidenceTime then
        local passTime = (Util.GetCurTimestamp() - self.lastSRPC_RPCTryRegisterResidenceTime)
        if 0 <= passTime and passTime <= 3 then
            MessageMgr:ShowErrorCode(ErrCode.ERR_TOOFAST)
            return
        end
    end
    self.lastSRPC_RPCTryRegisterResidenceTime = Util.GetCurTimestamp()
    LogMgr:print_r("[UCITY] SRPC_RPCTryRegisterResidence %s", data)
    self:CallServer("SRPC_RPCTryRegisterResidence", data)
end
AvatarMember["SRPC_RPCTryRegisterResidenceResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UCITY] SRPC_RPCTryRegisterResidenceResponse:%s", sproto)
    GameEvent:Fire(GameEvent.UNION_TRY_REGISTER_RESIDENCE, sproto)
end
AvatarMember["SRPC_RPCGetCityResidenceApplicationInfoResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UCITY] SRPC_RPCGetCityResidenceApplicationInfoResponse:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
    end
    self.cityResidenceApplicationInfo = {}
    for v_6, v_7 in pairs(sproto.residenceApplicationInfoList) do
        self.cityResidenceApplicationInfo[v_7.cityId] = v_7.state
    end
    GameEvent:Fire(GameEvent.UNION_CITY_RESIDENCE_APPLICATION_CHANGE)
end
AvatarMember["SRPC_RPCNotifyCityResidenceApplicationInfoResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UCITY] SRPC_RPCNotifyCityResidenceApplicationInfoResponse:%s", sproto)
    if sproto.cityId == -1 then
        self.cityResidenceApplicationInfo = {}
    else
        self.cityResidenceApplicationInfo[sproto.cityId] = sproto.state
    end
    GameEvent:Fire(GameEvent.UNION_CITY_RESIDENCE_APPLICATION_CHANGE)
end
AvatarMember["RPCDonateItemsToUnionCity"] = function(self, data)
    LogMgr:print_r("[UCITY] RPCDonateItemsToUnionCity %s", data)
    self:CallServer("RPCDonateItemsToUnionCity", data)
end
AvatarMember["RPCDonateItemsToUnionCityResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UCITY] RPCDonateItemsToUnionCityResponse:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.UNION_CITY_DONATE_ITEMS_OK, sproto)
end
AvatarMember["RPConstructCityBuild"] = function(self, buildInfo)
    LogMgr:print_r("[UCITY] RPConstructCityBuild buildInfo:%s", buildInfo)
    self:CallServer("RPConstructCityBuild", buildInfo)
end
AvatarMember["RPConstructCityBuildResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UCITY] RPConstructCityBuildResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMember["PRCCancelCityBuildingStep"] = function(self, buildInfo)
    LogMgr:print_r("[UCITY] PRCCancelCityBuildingStep buildInfo:%s", buildInfo)
    self:CallServer("PRCCancelCityBuildingStep", buildInfo)
end
AvatarMember["PRCCancelCityBuildingStepResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UCITY] PRCCancelCityBuildingStepResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMember["RPCRemoveCityBuilding"] = function(self, buildInfo)
    LogMgr:print_r("[UCITY] RPCRemoveCityBuilding buildInfo:%s", buildInfo)
    self:CallServer("RPCRemoveCityBuilding", buildInfo)
end
AvatarMember["RPCRemoveCityBuildingResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UCITY] RPCRemoveCityBuildingResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMember["RPCTurnOnCityIBuildingUpgrade"] = function(self, buildInfo)
    LogMgr:print_r("[UCITY] RPCTurnOnCityIBuildingUpgrade buildInfo:%s", buildInfo)
    self:CallServer("RPCTurnOnCityIBuildingUpgrade", buildInfo)
end
AvatarMember["RPCTurnOnCityIBuildingUpgradeResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UCITY] RPCTurnOnCityIBuildingUpgradeResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMember["RPCGetUnionCityAdditionSeatSignReward"] = function(self)
    self:CallServer("RPCGetUnionCityAdditionSeatSignReward")
end
AvatarMember["RPCGetUnionCityAdditionSeatSignRewardResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.UNION_CITY_ADDITION_SEAT_SIGN_REWARD_SUCCESS)
end
AvatarMember["RPCGetCanMakeFoundationCoord"] = function(self, cityId)
    LogMgr:print_r("[UCITY] RPCGetCanMakeFoundationCoord %s", cityId)
    self:CallServer("RPCGetCanMakeFoundationCoord", { cityId = cityId })
end
AvatarMember["RPCGetCanMakeFoundationCoordResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UCITY] RPCGetCanMakeFoundationCoordResponse %s", sproto)
    GameEvent:Fire(GameEvent.UNION_CITY_GET_CAN_MAKE_FOUNDATION_COORD, sproto)
end
AvatarMember["RPCGetCityAroundMainCityOrFoundationInfo"] = function(self, buildId)
    LogMgr:print_r("RPCGetCityAroundMainCityOrFoundationInfo %s", buildId)
    self:CallServer("RPCGetCityAroundMainCityOrFoundationInfo", { buildId = buildId })
end
AvatarMember["RPCGetCityAroundMainCityOrFoundationInfoResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCGetCityAroundMainCityOrFoundationInfoResponse %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.UNION_CITY_AROUND_CITY_INFO, sproto)
end
AvatarMember["RPCGetBuildLegionAboutInfo"] = function(self, cityId)
    LogMgr:print_r("[UARMY] RPCGetBuildLegionAboutInfo %s", cityId)
    self:CallServer("RPCGetBuildLegionAboutInfo", { buildId = cityId })
end
AvatarMember["RPCGetBuildLegionAboutInfoResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UARMY] RPCGetBuildLegionAboutInfoResponse %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.ON_UNION_BUILD_LEGION_ABOUT_INFO, sproto)
end
AvatarMember["RPCSetArmyToBuildLegion"] = function(self, data)
    LogMgr:print_r("[UARMY] RPCSetArmyToBuildLegion %s", data)
    self:CallServer("RPCSetArmyToBuildLegion", data)
end
AvatarMember["RPCSetArmyToBuildLegionResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UARMY] RPCSetArmyToBuildLegionResponse %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    if sproto.armyId == -1 then
        MessageMgr:ShowMessageByName("tips_army_group_geton_finish")
    end
end
AvatarMember["RPCRemoveArmyFromBuildLegion"] = function(self, data)
    LogMgr:print_r("[UARMY] RPCRemoveArmyFromBuildLegion %s", data)
    self:CallServer("RPCRemoveArmyFromBuildLegion", data)
end
AvatarMember["RPCRemoveArmyFromBuildLegionResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UARMY] RPCRemoveArmyFromBuildLegionResponse %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMember["RPCNotifyBuildEntrustInfoChangeResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UARMY] RPCNotifyBuildEntrustInfoChangeResponse %s", sproto)
    GameEvent:Fire(GameEvent.ON_UNION_BUILD_ENTRUST_INFO_CHANGE, sproto)
end
AvatarMember["RPCLegionFastConscript"] = function(self, buildId, consArmyIds, legionType, legionId)
    LogMgr:print_r("[UARMY] RPCLegionFastConscript %s", { buildId = buildId, consArmyIds = consArmyIds, legionType = legionType, legionId = legionId })
    self.lastLegionFastConsTimeStamp = Util.GetCurTimestamp()
    self:CallServer("RPCLegionFastConscript", { buildId = buildId, consArmyIds = consArmyIds, legionType = legionType, legionId = legionId })
end
AvatarMember["RPCLegionFastConscriptResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[UARMY] RPCLegionFastConscriptResponse %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        self.lastLegionFastConsTimeStamp = 0
        LogMgr:info("[UARMY] RPCLegionFastConscriptResponse failed %s", sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.ON_LEGION_FAST_CONSCRIPT_SUCCESS)
end
AvatarMember["RPCGetAvatarHaveSupCampTask"] = function(self)
    self:CallServer("RPCGetAvatarHaveSupCampTask")
end
AvatarMember["RPCGetAvatarHaveSupCampTaskResponse"] = function(self, msgId, sproto)
    if sproto.haveSupCampTask and sproto.haveSupCampTask == 1 and self.haveSupCampTask ~= sproto.haveSupCampTask then
        ClientRedDotMgr:SetValue("unionNewWar", nil, 1)
    end
    self.haveSupCampTask = sproto.haveSupCampTask
    ClientRedDotMgr:SetValue("unionThiefCamp", nil, (self.haveSupCampTask or 0))
    GameEvent:Fire(GameEvent.UNION_ON_CHANGE_WAR_NUM)
end
AvatarMember["RPCNotifyAvatarHaveSupCampTaskResponse"] = function(self, msgId, sproto)
    if sproto.haveSupCampTask and sproto.haveSupCampTask == 1 and self.haveSupCampTask ~= sproto.haveSupCampTask then
        ClientRedDotMgr:SetValue("unionNewWar", nil, 1)
    end
    self.haveSupCampTask = sproto.haveSupCampTask
    ClientRedDotMgr:SetValue("unionThiefCamp", nil, (self.haveSupCampTask or 0))
    GameEvent:Fire(GameEvent.UNION_ON_CHANGE_WAR_NUM)
end
AvatarMember["RPCCreateSupCampTask"] = function(self, data)
    self:CallServer("RPCCreateSupCampTask", data)
end
AvatarMember["RPCCreateSupCampTaskResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCCreateSupCampTaskResponse sproto:%s", sproto.code)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
    else
        if self:GetUnionId() ~= 0 then
            UIMgr:ShowUI("MassListUI", function(ui)
                ui:ShowTarget("thiefCamp")
            end)
        end
        return
    end
end
AvatarMember["RPCSupCampLongMarch"] = function(self, data)
    self:CallServer("RPCSupCampLongMarch", data)
end
AvatarMember["RPCSupCampLongMarchResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCSupCampLongMarchResponse sproto:%s", sproto.code)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    local taskId = sproto.taskId
    local task = self:GetSupCampTaskInfo(taskId)
    task.state = CommonConst.SuppressType.FightMarch
    GameEvent:Fire(GameEvent.SUPPRESS_CAMP_TASK_LONG_MARCH, sproto.taskId)
end
AvatarMember["RPCGetSuppressCampInfoByCityId"] = function(self, cityId)
    self:CallServer("RPCGetSuppressCampInfoByCityId", { cityId = cityId })
end
AvatarMember["RPCGetSuppressCampInfoByCityIdResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCGetSuppressCampInfoByCityIdResponse sproto:%s", sproto)
    GameEvent:Fire(GameEvent.SUPPRESS_CAMP_COORD_RESPONSE, sproto)
end
AvatarMember["IfCanCreateUnion"] = function(self, notips)
    local power = tonumber(game_config_common_config.create_league_power_requirement.content)
    local gold = tonumber(game_config_common_config.create_league_jade_requirement.content)
    local gold2 = tonumber(game_config_common_config.create_league_jade_requirement_2.content)
    local powerEnough = self:CheckMoneyEnough(Util.GetCurrencyIdByField("power"), power, notips)
    local goldNeed = (powerEnough and gold2 or gold)
    if not powerEnough then
        return false, "power", goldNeed
    end
    if not (self:CheckMoneyEnough(Util.GetCurrencyIdByField("jade"), goldNeed, true)) then
        return false, "jade", goldNeed
    end
    return true, "power", goldNeed
end
AvatarMember["OnRefreshInviteRedDot"] = function(self)
    local flag = 0 < self.beInvitedUnReadNum
    if 0 < self.unionInfo.unionId then
        flag = false
    end
    ClientRedDotMgr:SetValue("beInvited", nil, (flag and 1 or 0), false)
end
AvatarMember["SRPC_RPCNotifyBeInvitedUnReadNum"] = function(self, num)
    self:CallServer("SRPC_RPCNotifyBeInvitedUnReadNum", { num = num })
end
AvatarMember["OnRefreshUnionApplyRedDot"] = function(self)
    local num = table.Length(self.unionInfo.joinApplyList)
    ClientRedDotMgr:SetValue("memberApply", nil, num)
end
AvatarMember["RefreshUnionLanguageSettingRedDot"] = function(self)
    local showRedDot = (0 < self.unionInfo.unionId and self.unionInfo.unionLanguage == LanguageHelper.LanguageType.DefaultLanguages and (LanguageHelper:IsUnionLanguageOpen() and UserData:GetPlayerBool("UnionLanguageSettingRedDot", true) and self:CheckSelfHasUnionAccess("union_setting")))
    ClientRedDotMgr:SetValue("unionSet", { "unionLanguage", [1] = CommonConst.UnionSettingUIToggle.SettingChangGui }, (showRedDot and 1 or 0))
end
AvatarMember["GetUnionTagByID"] = function(self, tagId)
    for v_5, v_6 in pairs(self.unionTags) do
        if v_6.ID == tagId and not self:IsUnionTagExpired(v_6) then
            return v_6
        end
    end
end
AvatarMember["GetUnionTagByCoord"] = function(self, coord)
    local tag = self.unionTags[coord]
    if tag and not self:IsUnionTagExpired(tag) then
        return tag
    end
end
AvatarMember["IsUnionTagExpired"] = function(self, tag)
    return (tag and (tag.expireTime and 0 < tag.expireTime and tag.expireTime <= TimeHelper:GetCurTimestamp()))
end
AvatarMember["GetUnionSpecialTagBuildType"] = function(self, specialTag)
    local buildType = 0
    if specialTag == CommonConst.SpecialUnionTag.UnionCamp then
        buildType = CommonConst.StructureType.UnionCamp
    else
        if specialTag == CommonConst.SpecialUnionTag.MoveCity then
            buildType = CommonConst.StructureType.Foundation
        end
    end
    return buildType
end
AvatarMember["GetUnionTagCoordListByCoord"] = function(self, coord)
    local tagList = ClientProxy:GetAllUnionTags()
    local retTag = nil
    local retCoordList = nil
    for v_8, v_9 in ipairs(tagList) do
        local buildType = self:GetUnionSpecialTagBuildType(v_9.specialTag)
        local occupyList = {}
        if 0 < buildType then
            local buildCfgId = nil
            if buildType == CommonConst.StructureType.Foundation or buildType == CommonConst.StructureType.AvatarCity then
                buildCfgId = OneGridMainCityHelper:GetMoveCityCfgIdByCoord(coord)
            else
                buildCfgId = BuildHelper:GetConstructBuildConfigIdByBuildType(buildType)
            end
            occupyList = MapHelper:GetBuildOccuCoord(v_9.coord, buildCfgId)
        else
            occupyList = { [1] = v_9.coord }
        end
        if v_9.coord == coord then
            return v_9, occupyList
        end
        for v_15, v_16 in pairs(occupyList) do
            if v_16 == coord then
                retTag = v_9
                retCoordList = occupyList
                break
            end
        end
    end
    return retTag, retCoordList
end
AvatarMember["GetUnionTagByType"] = function(self, type)
    local ret = {}
    for v_6, v_7 in ipairs(self:GetAllUnionTags()) do
        if v_7.tagType == type then
            table.insert(ret, v_7)
        end
    end
    return ret
end
AvatarMember["GetAllUnionTags"] = function(self)
    local ret = {}
    for v_5, v_6 in pairs(self.unionTags) do
        if not self:IsUnionTagExpired(v_6) then
            table.insert(ret, v_6)
        end
    end
    table.sort(ret, function(a, b)
        return a.timestamp < b.timestamp
    end)
    return ret
end
AvatarMember["GetAllUnionTagsReadonly"] = function(self)
    return self.unionTags
end
AvatarMember["RPCCreateNewUnionTag"] = function(self, tagInfo)
    self:CallServer("RPCCreateNewUnionTag", tagInfo)
end
AvatarMember["RPCCreateNewUnionTagResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.UNION_ON_CREATE_UNIONTAG)
end
AvatarMember["RPCNotifyMultiUnionTagDeleteResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCNotifyMultiUnionTagDeleteResponse sproto:%s", sproto)
    local isChange = false
    for v_7, v_8 in ipairs(sproto.tagCoordList) do
        if self.unionTags[v_8] then
            self.unionTags[v_8] = nil
            AOILodMgr:DirtyOneGrid(v_8, CommonConst.AOILodLayer.Tag, 1)
            if self:GetActiveUnionScheduleByCoord(v_8) then
                GameEvent:Fire(GameEvent.ON_UPDATE_UNIONSCHEDULE_ICON, true)
            end
            isChange = true
        end
    end
    if isChange then
        GameEvent:Fire(GameEvent.UNION_ON_UNIONTAG_CHANGE)
        GameEvent:Fire(GameEvent.ON_UPDATE_UNIONTAG_ICON, true)
    end
end
AvatarMember["RPCNotifyUnionTagResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCNotifyUnionTagResponse sproto:%s", sproto)
    local changedCoord = nil
    if sproto.changeType == 1 then
        sproto.tag.avatarId = sproto.avatarId
        local tagObj = UnionTag.New(sproto.tag)
        if tagObj then
            self.unionTags[tagObj.coord] = tagObj
            changedCoord = tagObj.coord
        end
    else
        if sproto.changeType == 2 then
            if self.unionTags[sproto.tag.coord] then
                self.unionTags[sproto.tag.coord]:ChangeData(sproto.tag)
                changedCoord = sproto.tag.coord
            end
        else
            if sproto.changeType == 3 and self.unionTags[sproto.tag.coord] then
                self.unionTags[sproto.tag.coord] = nil
                changedCoord = sproto.tag.coord
            end
        end
    end
    if changedCoord then
        AOILodMgr:DirtyOneGrid(changedCoord, CommonConst.AOILodLayer.Tag, 1)
        GameEvent:Fire(GameEvent.UNION_ON_UNIONTAG_CHANGE, sproto.tag, sproto.changeType)
        GameEvent:Fire(GameEvent.ON_UPDATE_UNIONTAG_ICON, true)
        if (sproto.changeType ~= 1 or sproto.changeType == 3) and self:GetActiveUnionScheduleByCoord(changedCoord) then
            GameEvent:Fire(GameEvent.ON_UPDATE_UNIONSCHEDULE_ICON, true)
        end
    end
end
AvatarMember["RPCChangeUnionTag"] = function(self, tagInfo)
    self:CallServer("RPCChangeUnionTag", { tag = tagInfo })
end
AvatarMember["RPCChangeUnionTagResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMember["RPCDelUnionTag"] = function(self, tagId)
    self:CallServer("RPCDelUnionTag", { ID = tagId })
end
AvatarMember["RPCDelUnionTagResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    MessageMgr:ShowMessageByName("cancel_collect_player_tag_success")
end
AvatarMember["RPCGetAllUnionTag"] = function(self)
    self:CallServer("RPCGetAllUnionTag")
end
AvatarMember["RPCGetAllUnionTagResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCGetAllUnionTagResponse sproto:%s", sproto)
    self.unionTags = {}
    for v_6, v_7 in pairs(sproto.unionTags) do
        local tagObj = UnionTag.New(v_7)
        if tagObj then
            self.unionTags[tagObj.coord] = tagObj
        end
    end
    AOILodMgr:DirtyAllChunk(CommonConst.AOILodLayer.Tag, 1)
    GameEvent:Fire(GameEvent.UNION_ON_GET_UNIONTAG)
end
AvatarMember["DelAllUnionTag"] = function(self)
    self.unionTags = {}
    AOILodMgr:DirtyAllChunk(CommonConst.AOILodLayer.Tag, 1)
    GameEvent:Fire(GameEvent.UNION_ON_DELETE_ALL_UNIONTAG)
end
AvatarMember["SRPC_RPCChangeUnionFlag"] = function(self, flagId)
    self:CallServer("SRPC_RPCChangeUnionFlag", { flagId = flagId })
end
AvatarMember["SRPC_RPCChangeUnionFlagResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RPCChangeUnionFlagResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.unionInfo.flagId = sproto.flagId
    GameEvent:Fire(GameEvent.UNION_ON_CHANGE_UNION_FLAG, sproto.flagId)
end
AvatarMember["GetUnionCurrencyById"] = function(self, currencyId)
    if not currencyId then
        return 0, 0
    end
    local design = money_money[currencyId]
    if not design then
        return 0, 0
    end
    return self:GetUnionCurrencyByField(design.Field)
end
AvatarMember["GetUnionCurrencyByField"] = function(self, field)
    if self.unionInfo == nil or self.unionInfo.unionId == 0 then
        return 0, 0
    end
    if field == "unionFund" then
        return IncreaseByTimeHelper:GetTotal(self.unionInfo.unionFundData), IncreaseByTimeHelper:GetUpperLimit(self.unionInfo.unionFundData)
    elseif field == "unionIron" then
        return IncreaseByTimeHelper:GetTotal(self.unionInfo.unionIronData), IncreaseByTimeHelper:GetUpperLimit(self.unionInfo.unionIronData)
    elseif field == "unionRageValue" then
        if ClientProxy:GetCurGlobalTaskId() < self:GetTaskIdByFunction("RPCOnUnionRageOpen") then
            return 0
        end
        return (self.unionInfo and self.unionInfo.unionRageValue)
    elseif field == "waterPoint" then
        return (self.waterBattleTechInfo.points or 0)
    end
    return 0, 0
end
AvatarMember["IsUnionRageOpenScenario"] = function(self)
    return ScenarioSeasonManageHelper:CheckFuncOpenInScenario("rage")
end
AvatarMember["GetUnionCurrencyDailyNumAndMax"] = function(self, field)
    if self.unionInfo == nil or self.unionInfo.unionId == 0 then
        return 0, 0
    end
    if field == "unionFund" then
        return self.unionInfo.unionFundDaily, self.unionInfo.unionFundDailyMax
    end
    return 0, 0
end
AvatarMember["SRPC_CancelChangeUnionLeader"] = function(self)
    self:CallServer("SRPC_CancelChangeUnionLeader")
end
AvatarMember["SRPC_CancelChangeUnionLeaderResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMember["SRPC_RpcGetUnionDetailInfo"] = function(self, unionIdList)
    self:CallServer("SRPC_RpcGetUnionDetailInfo", { unionIdList = unionIdList })
end
AvatarMember["SRPC_RpcGetUnionDetailInfoResponse"] = function(self, msgId, sproto)
    GameEvent:Fire(GameEvent.UNION_ON_GET_DETAIL_INFOS_RET, sproto.unionList)
end
AvatarMember["RPCChangeUnionShortName"] = function(self, name)
    self:CallServer("RPCChangeUnionShortName", { unionShortName = name })
end
AvatarMember["RPCChangeUnionShortNameResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.UNION_CHANGE_SHORT_NAME_SUCCESS)
end
AvatarMember["CheckForageBuild"] = function(self, buildType, buildId)
    local canStart = true
    local canEnd = true
    local canAvoid = true
    local startMsg = nil
    local endMsg = nil
    local avoidMsg = nil
    local formatRet = function()
        return { canStart = canStart, startMsg = startMsg, canEnd = canEnd, endMsg = endMsg, canAvoid = canAvoid, avoidMsg = avoidMsg }
    end
    local previewUI = UIMgr:GetUIByName("MapPreviewPathUI")
    if not previewUI then
        LogMgr:error("CheckForageBuild: MapPreviewPathUI is not open")
        return formatRet()
    end
    if IdIsStructure(buildType) == false then
        startMsg = MessageMgr:FormatMessageByName("structure_forage_start_point_error")
        canStart = false
    else
        if buildType == CommonConst.StructureType.Village then
            startMsg = MessageMgr:FormatMessageByName("village_forage_start_point_error")
            canStart = false
        end
    end
    if canStart and previewUI.curStartPos and previewUI.curStartPos == buildId then
        startMsg = MessageMgr:FormatMessageByName("Tips_SuppliesCityInfoUI_already_start_point")
        canStart = false
        avoidMsg = MessageMgr:FormatMessageByName("Tips_SuppliesCityInfoUI_avoid_start_point")
        canAvoid = false
    end
    if canEnd and previewUI.curEndPos and previewUI.curEndPos == buildId then
        endMsg = MessageMgr:FormatMessageByName("Tips_SuppliesCityInfoUI_already_end_point")
        canEnd = false
        avoidMsg = MessageMgr:FormatMessageByName("Tips_SuppliesCityInfoUI_avoid_end_point")
        canAvoid = false
    end
    return formatRet()
end
AvatarMember["CanStartForage"] = function(self, buildData, uiData, notify)
    local checkData = ClientProxy:CheckForageBuild(buildData.buildType, buildData.buildId)
    local check = nil
    local msg = nil
    if uiData.curSelectTarget == uiData.TargetType.Start then
        msg = checkData.startMsg
        check = checkData.canStart
    else
        if uiData.curSelectTarget == uiData.TargetType.End then
            msg = checkData.endMsg
            check = checkData.canEnd
        end
    end
    if not check then
        if notify then
            MessageMgr:ShowMessage(msg)
        end
        return false, msg
    end
    if uiData.curSelectTarget == uiData.TargetType.Start and buildData.forageNum < uiData:GetCurSelectForage() then
        if notify == true then
            MessageMgr:ShowMessageByName("structure_forage_num_not_enough")
        end
        return false, MessageMgr:FormatMessageByName("structure_forage_num_not_enough")
    end
    if uiData.curSelectTarget == uiData.TargetType.Start and uiData.curEndPos == nil then
        return true, nil
    else
        if uiData.curSelectTarget == uiData.TargetType.End and uiData.curStartPos == nil then
            return true, nil
        end
    end
    if uiData.curSelectTarget == uiData.TargetType.Start and uiData.curEndPos == buildData.buildId then
        return false, MessageMgr:FormatMessageByName("StartForage_curEnd")
    else
        if uiData.curSelectTarget == uiData.TargetType.End and uiData.curStartPos == buildData.buildId then
            return false, MessageMgr:FormatMessageByName("StartForage_curStart")
        end
    end
    local transportRoute = uiData.transportRoute
    if transportRoute and transportRoute.searchInfoList then
        for v_11, v_12 in ipairs(transportRoute.searchInfoList) do
            if v_12.toBuildId == buildData.buildId then
                if v_12.code == ErrCode.SUCCESS then break end
                return false, MessageMgr:FormatMessageByName("structure_forage_search_error")
            end
        end
    end
    return true, nil
end
AvatarMember["GetUnionNationStateCapitalList"] = function(self)
    local _sortCityBuildId = function(buildId)
        if buildId == self:GetNationFirstShowBuildId() then
            return (buildId * 100)
        end
        return buildId
    end
    local _sortCityList = function(cityList)
        table.sort(cityList, function(a, b)
            return _sortCityBuildId(b.buildId) < _sortCityBuildId(a.buildId)
        end)
    end
    local cityList = {}
    if self.unionInfo and self.unionInfo.buildInfo and self.unionInfo.buildInfo.npcBuildInfoSet then
        for v_7, v_8 in pairs(self.unionInfo.buildInfo.npcBuildInfoSet) do
            local structureConfigInfo = map_structure_map_structure[v_8.buildId]
            local coordX, coordY = MapHelper:GetCoordByInt(BuildHelper:GetBuildCenterPos(v_8.buildId))
            local countyId, regionId, cityId = MapHelper:GetRegion(coordX, coordY)
            if structureConfigInfo.city_type == CommonConst.CityStatus.STATECAPITAL and map_region_map_region[regionId].region_level == CommonConst.StateType.BORN_STATE then
                local noTitle = nil
                if OverseasHelper:IsOverseasMode() then
                    noTitle = (structureConfigInfo.exclusive_nation_title_fan or "")
                else
                    noTitle = (structureConfigInfo.exclusive_nation_title or "")
                end
                local cityInfo = { buildId = v_8.buildId, name = structureConfigInfo.name, no = noTitle, noId = structureConfigInfo.exclusive_nation_title_id }
                table.insert(cityList, cityInfo)
            end
        end
    end
    _sortCityList(cityList)
    return cityList
end
AvatarMember["GetUnionNationSetUpInfo"] = function(self)
    return self.unionNationSetUpInfo
end
AvatarMember["SetNationFirstShowBuildId"] = function(self, nationFirstShowBuildId)
    self.nationFirstShowBuildId = nationFirstShowBuildId
end
AvatarMember["GetNationFirstShowBuildId"] = function(self)
    return self.nationFirstShowBuildId
end
AvatarMember["RPCGetNationCondition"] = function(self, unionId)
    self:CallServer("RPCGetNationCondition", { unionId = unionId })
end
AvatarMember["RPCGetNationConditionResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.nationCondition = sproto
    GameEvent:Fire(GameEvent.UNION_NATION_GET_CONDITION_INFO)
end
AvatarMember["RPCPreCheckCanFoundNation"] = function(self)
    self:CallServer("RPCPreCheckCanFoundNation")
end
AvatarMember["RPCPreCheckCanFoundNationResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        if sproto.code == ErrCode.GLOBAL_UNION_NATION_NUM_OUT_OF_LIMIT then
            MessageMgr:ShowMessageByName("max_num_nation_tip", { num = MapHelper:GetBornStateNum() })
            return
        end
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.UNION_NATION_CAN_SET_UP)
end
AvatarMember["RPCSetUpNation"] = function(self, unionId, nationNo, cityBuildId, nationColor)
    local request = { unionId = unionId, nationNo = nationNo, cityBuildId = cityBuildId, nationColor = nationColor }
    self:CallServer("RPCSetUpNation", request)
end
AvatarMember["RPCSetUpNationResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.UNION_NATION_SET_UP_APPLY_SUCCESS)
end
AvatarMember["RPCUnSetUpNation"] = function(self, unionId)
    self:CallServer("RPCUnSetUpNation", { unionId = unionId })
end
AvatarMember["RPCUnSetUpNationResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.unionNationSetUpInfo = {}
    if self.nationSetUpHud then
        HudMgr:RemoveHud(self.nationSetUpHud)
        self.nationSetUpHud = nil
    end
    GameEvent:Fire(GameEvent.UNION_NATION_SET_UP_CANCEL_SUCCESS)
end
AvatarMember["RPCGetSetUpNationInfo"] = function(self, unionId)
    self:CallServer("RPCGetSetUpNationInfo", { unionId = unionId })
end
AvatarMember["RPCGetSetUpNationInfoResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.unionNationSetUpInfo = sproto
    GameEvent:Fire(GameEvent.UNION_NATION_GET_CAN_SET_UP_INFO)
end
AvatarMember["RPCMoveNationCity"] = function(self, cityId)
    self:CallServer("RPCMoveNationCity", { cityId = cityId })
end
AvatarMember["RPCMoveNationCityResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMember["RPCCancelMoveNationCity"] = function(self, nowMoveNationCityId)
    self:CallServer("RPCCancelMoveNationCity", { nowMoveNationCityId = nowMoveNationCityId })
end
AvatarMember["RPCCancelMoveNationCityResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    if self.nationMoveHud then
        HudMgr:RemoveHud(self.nationMoveHud)
        self.nationMoveHud = nil
    end
    MessageMgr:ShowMessageByName("common_operation_success")
end
AvatarMember["RPCNotifyNationFoundResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        return
    end
    local isShow = UserData:GetPlayerBool("SHOW_NATION_FINISH")
    if not isShow and not self:IsOpenUnionNationChangeSkin() then
        UIMgr:ShowUI("CommonNationUI")
    end
end
AvatarMember["RPCChangeCityForageRatio"] = function(self, cityId, forageRatio)
    self:CallServer("RPCChangeCityForageRatio", { cityId = cityId, forageRatio = forageRatio })
end
AvatarMember["RPCChangeCityForageRatioResponse"] = function(self, msgId, sproto)
    MessageMgr:ShowErrorCode(sproto.code)
end
AvatarMember["IsUnionTechTreeOpen"] = function(self)
    return ScenarioSeasonManageHelper:CheckFuncOpenInScenario("union_tech_tree")
end
AvatarMember["IsUnionStrategyUnlockByScenarioFunc"] = function(self)
    if WeatherMgr:IsWeatherSeasonOpening() then
        return true
    end
    if self:IsUnionTechTreeOpen() and self:IsStrategyTechEnough() then
        return true
    end
    local GVGHelper = require("GVG.GVGHelper")
    return GVGHelper:IsInGVGMode()
end
AvatarMember["IsStrategyUnlock"] = function(self)
    if self:IsUnionStrategyUnlockByScenarioFunc() then
        return true
    end
    return self:IsStrategyTechEnough()
end
AvatarMember["IsStrategyTechEnough"] = function(self)
    local level = self:GetCurUnionBuildingLevel(UnionStrategyCfgHelper:GetStrategyUnlockTechId())
    return 0 < level
end
AvatarMember["IsInUnion"] = function(self)
    return 0 < self:GetUnionId()
end
AvatarMember["GetUnionTaskMap"] = function(self)
    return (self.unionTaskMap or {})
end
AvatarMember["GetChapterUnionTaskList"] = function(self)
    local ret = {}
    for v_5, v_6 in pairs((self.unionTaskMap or {})) do
        local taskCfg = task_union[v_6.taskId]
        if taskCfg and taskCfg.chapter then
            table.insert(ret, v_6)
        end
    end
    table.sort(ret, function(a, b)
        local taskCfgA = task_union[a.taskId]
        local taskCfgB = task_union[b.taskId]
        return taskCfgA.chapter < taskCfgB.chapter
    end)
    return ret
end
AvatarMember["RPCGetUnionTaskList"] = function(self)
    self:CallServer("RPCGetUnionTaskList")
end
AvatarMember["_UpdateUnionRedDot"] = function(self)
    ClientRedDotMgr:RefreshUnionRedDot()
end
AvatarMember["RPCGetUnionTaskListResponse"] = function(self, msgId, sproto)
    self.logger:print_r("RPCGetUnionTaskListResponse sproto %s", sproto)
    if not self.unionTaskMap then
        self.unionTaskMap = {}
    end
    for v_6, v_7 in pairs(sproto.taskList) do
        self.unionTaskMap[v_7.taskId] = v_7
    end
    self:_UpdateUnionRedDot()
    GameEvent:Fire(GameEvent.UNION_TASK_LIST_INFO)
end
AvatarMember["RPCGetUnionTaskReward"] = function(self, chapterId)
    self:CallServer("RPCGetUnionTaskReward", { chapterId = chapterId })
end
AvatarMember["RPCGetUnionTaskRewardResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
    end
    self:_UpdateUnionRedDot()
    GameEvent:Fire(GameEvent.UNION_TASK_LIST_INFO)
end
AvatarMember["RPCGetUnionFacilityInfo"] = function(self)
    self.logger:info("TryRPCGetUnionFacilityInfo sproto:    isDataEntire %s     lastReqTime %s", self.unionFacilityData.isDataEntire, self.unionFacilityData.lastReqTime)
    if self.unionFacilityData.isDataEntire or 5 < (Util.GetCurTimestamp() - self.unionFacilityData.lastReqTime) then
        self.unionFacilityData.unionFacilityList = {}
        self:CallServer("RPCGetUnionFacilityInfo")
        self.unionFacilityData.isDataEntire = false
        self.unionFacilityData.lastReqTime = Util.GetCurTimestamp()
        self.logger:info("RPCGetUnionFacilityInfo sproto:    isDataEntire %s     lastReqTime %s", self.unionFacilityData.isDataEntire, self.unionFacilityData.lastReqTime)
    end
end
AvatarMember["RPCGetUnionFacilityInfoResponse"] = function(self, msgId, sproto)
    self.logger:info("RPCGetUnionFacilityInfoResponse sproto.isEnd  %s", sproto.isEnd)
    self.logger:print_r("RPCGetUnionFacilityInfoResponse sproto  %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        self.unionFacilityData.isDataEntire = true
        return
    end
    for v_6, v_7 in ipairs((sproto.list or {})) do
        table.insert(self.unionFacilityData.unionFacilityList, v_7)
    end
    if sproto.isEnd then
        self:RefreshUnionConstructionRedDot()
        GameEvent:Fire(GameEvent.UNION_FACILITY_LIST_INFO, self.unionFacilityData.unionFacilityList)
        self.unionFacilityData.isDataEntire = true
    end
end
AvatarMember["GetUnionFacilityList"] = function(self)
    return self.unionFacilityData.unionFacilityList
end
AvatarMember["RPCGetRoleFacilityCount"] = function(self)
    if 5 < (Util.GetCurTimestamp() - self.unionRoleFacilityData.lastReqCountTime) then
        self.unionRoleFacilityData.roleIdToCountDic = {}
        self.unionRoleFacilityData.lastReqCountTime = Util.GetCurTimestamp()
        self:CallServer("RPCGetRoleFacilityCount")
    end
end
AvatarMember["RPCGetRoleFacilityCountResponse"] = function(self, msgId, sproto)
    self.logger:print_r("RPCGetRoleFacilityCountResponse sproto  %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    for v_6, v_7 in ipairs((sproto.list or {})) do
        self.unionRoleFacilityData.roleIdToCountDic[v_7.role] = v_7.cnt
    end
    GameEvent:Fire(GameEvent.UNION_ROLE_FACILITY_COUNT, self.unionRoleFacilityData.roleIdToCountDic)
end
AvatarMember["GetUnionRoleFacilityAllCount"] = function(self)
    local retCount = 0
    for v_5, v_6 in pairs(self.unionRoleFacilityData.roleIdToCountDic) do
        retCount = (retCount + v_6)
    end
    return retCount
end
AvatarMember["GetUnionRoleFacilityCountDic"] = function(self)
    return self.unionRoleFacilityData.roleIdToCountDic
end
AvatarMember["RPCGetRoleFacilityInfo"] = function(self, roleId)
    self.logger:info("RPCGetRoleFacilityInfo sproto:  roleId %s  isDataEntire %s     lastReqTime %s", roleId, self.unionRoleFacilityData.isDataEntire[roleId], 5 < (Util.GetCurTimestamp() - self.unionRoleFacilityData.lastReqTime[roleId]))
    if self.unionRoleFacilityData.isDataEntire[roleId] and 10 < (Util.GetCurTimestamp() - self.unionRoleFacilityData.lastReqTime[roleId]) then
        self.unionRoleFacilityData.unionFacilityList[roleId] = {}
        self.unionRoleFacilityData.isDataEntire[roleId] = false
        self.unionRoleFacilityData.lastReqTime[roleId] = Util.GetCurTimestamp()
        self:CallServer("RPCGetRoleFacilityInfo", { role = roleId })
    end
end
AvatarMember["RPCGetRoleFacilityInfoResponse"] = function(self, msgId, sproto)
    self.logger:print_r("RPCGetRoleFacilityInfoResponse sproto  %s", sproto)
    local roleId = sproto.role
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        self.unionRoleFacilityData.isDataEntire[roleId] = true
        return
    end
    for v_7, v_8 in ipairs((sproto.list or {})) do
        table.insert(self.unionRoleFacilityData.unionFacilityList[roleId], v_8)
    end
    if sproto.isEnd then
        self.unionRoleFacilityData.roleIdToCountDic[roleId] = table.Length(self.unionRoleFacilityData.unionFacilityList[roleId])
        self.unionRoleFacilityData.isDataEntire[roleId] = true
        GameEvent:Fire(GameEvent.UNION_ROLE_FACILITY_LIST_INFO, self.unionRoleFacilityData.unionFacilityList[roleId])
    end
end
AvatarMember["GetUnionRoleFacilityList"] = function(self)
    local ret = {}
    for v_5, v_6 in pairs(self.unionRoleFacilityData.unionFacilityList) do
        for v_10, v_11 in ipairs(v_6) do
            table.insert(ret, v_11)
        end
    end
    return ret
end
AvatarMember["RefreshUnionConstructionRedDot"] = function(self)
    local showUnionConstructionRedDot = false
    local leftLastTime = (Util.GetCurTimestamp() - UserData:GetPlayerInt("LastCheckReclamationTime", 0))
    if 0 < ClientProxy:GetLeftCollectResourceCount() and (Util.GetOneHourSeconds() * 3) < leftLastTime then
        for v_6, v_7 in ipairs(self.unionFacilityData.unionFacilityList) do
            if v_7.type == CommonConst.UnionConstructionType.Reclamation and 0 < v_7.mineCount then
                showUnionConstructionRedDot = true
                break
            end
        end
    end
    if ClientRedDotMgr:HasNode(RedDotConfig.unionConstruction) then
        ClientRedDotMgr:SetValue("unionConstruction", nil, (showUnionConstructionRedDot and 1 or 0))
    end
end
AvatarMember["CheckAndJoinUnion"] = function(self, unionInfo, ignoreInUnion)
    local canJoin = false
    if not ClientProxy:CheckJoinedUnion() or ignoreInUnion then
        local x, y = MapHelper:GetCoordByInt(ClientProxy.mainCityCoord)
        local cotyId, rId = MapHelper:GetRegion(x, y)
        local attachStateIdSet = { [rId] = 1 }
        for v_12, v_13 in pairs(unionInfo.occupyStateList) do
            if v_13 == rId then
                canJoin = true
                break
            end
        end
    end
    if canJoin then
        ClientProxy:SRPC_RPCJoinUnion(unionInfo.unionId, true)
    else
        local joinUnionUnlimitedId = ClientProxy:GetTaskIdByFunction("RPCOnJoinUnionUnlimited")
        if joinUnionUnlimitedId == 0 then
            MessageMgr:ShowErrorCode(ErrCode.UNION_JOIN_CROSS_STATE_CLOSED)
            return
        end
        local msg = "join_other_state_union_tip"
        local taskId = ClientProxy:GetTaskIdByFunction("RPCOnOpenCrossStatePunish")
        if ClientProxy:GetCurGlobalTaskId() < taskId then
            msg = "join_other_state_union_tip_1"
        end
        MessageMgr:ShowMessageBox(nil, MessageMgr:FormatMessageByName(msg, { state = map_region_map_region[unionInfo.bornStateId].name }), function()
            ClientProxy:SRPC_RPCJoinUnion(unionInfo.unionId, true)
        end, function() end)
    end
end
AvatarMember["GetUnionRecruitList"] = function(self)
    return self.unionRecruitInfoList
end
AvatarMember["RPCGetUnionRecuitmentInfo"] = function(self)
    self.unionRecruitInfoList = {}
    self:CallServer("RPCGetUnionRecuitmentInfo")
end
AvatarMember["RPCGetUnionRecuitmentInfoResponse"] = function(self, msgId, sproto)
    for v_6, v_7 in pairs(sproto.unionList) do
        table.insert(self.unionRecruitInfoList, v_7)
    end
    if sproto.last then
        table.sort(self.unionRecruitInfoList, function(l, r)
            return r.ts < l.ts
        end)
        GameEvent:Fire(GameEvent.ON_GET_UNION_RECRUIT_LIST)
    end
end
AvatarMember["RPCNotifyNewUnionRecuitmentInfoResponse"] = function(self, msgId, sproto) end
AvatarMember["RPCReleaseUnionRecruit"] = function(self, content)
    self:CallServer("RPCReleaseUnionRecruit", { content = content })
end
AvatarMember["RPCReleaseUnionRecruitResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.ON_UNION_RECRUIT_RELEASE_SUCCESS)
end
AvatarMember["GetUnionMemActiveState"] = function(self, avatarInfo)
    local ret = CommonConst.UnionMemActiveState.None
    local nowTime = Util.GetCurTimestamp()
    if 0 < avatarInfo.lastOfflineTs and not avatarInfo.isOnline and (2 * Util.GetOneDaySeconds()) <= (nowTime - avatarInfo.lastOfflineTs) then
        ret = CommonConst.UnionMemActiveState.Inactive
    end
    if ret == CommonConst.UnionMemActiveState.None and avatarInfo.isWeak then
        ret = CommonConst.UnionMemActiveState.Weak
    end
    if ret == CommonConst.UnionMemActiveState.None and (nowTime - avatarInfo.joinTs) <= (3 * Util.GetOneDaySeconds()) then
        ret = CommonConst.UnionMemActiveState.New
    end
    return ret
end
AvatarMember["IsNation"] = function(self, unionId)
    if unionId then
        local briefInfo = ClientProxy:GetUnionBriefInfo(unionId)
        if briefInfo and briefInfo.unionNationTitleId then
            local nationTitle = Util.GetUnionNameById((briefInfo and briefInfo.unionNationTitleId or 0))
            return nationTitle ~= ""
        end
    end
    return false
end
AvatarMember["RPCGetOtherUnionOfficials"] = function(self, unionId)
    self:CallServer("RPCGetOtherUnionOfficials", { unionId = unionId })
end
AvatarMember["RPCNotifyUnionAttackCityStartResponse"] = function(self, msgId, sproto)
    GameEvent:Fire(GameEvent.ON_UNION_ATTACK_CITY_START)
end
AvatarMember["RPCGetOtherUnionOfficialsResponse"] = function(self, msgId, sproto)
    local unionId = sproto.unionId
    local task = self.batchGetOfficialsTask
    if task and task.pendingUnions[unionId] then
        task.callback(sproto)
        task.pendingUnions[unionId] = nil
    else
        if sproto.code ~= ErrCode.SUCCESS then
            MessageMgr:ShowErrorCode(sproto.code)
            return
        end
        GameEvent:Fire(GameEvent.ON_GET_OTHER_UNION_OFFICIAL_SUCCESS, sproto)
    end
end
AvatarMember["RPCChangeUnionOfficialAccess"] = function(self, info)
    self:CallServer("RPCChangeUnionOfficialAccess", { unionAccessInfo = info })
end
AvatarMember["RPCChangeUnionOfficialAccessResponse"] = function(self, msgId, sproto)
    MessageMgr:ShowErrorCode(sproto.code)
    GameEvent:Fire(GameEvent.UNION_ACCESS_CHANGE_RET)
end
AvatarMember["RPCSetResidenceApprovalRequired"] = function(self, data)
    self:CallServer("RPCSetResidenceApprovalRequired", data)
end
AvatarMember["RPCSetResidenceApprovalRequiredResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.UNION_SET_RESIDENCE_APPROVAL_SUCCESS)
end
AvatarMember["RPCGetUnionForageUse"] = function(self)
    self:CallServer("RPCGetUnionForageUse")
end
AvatarMember["RPCGetUnionForageUseResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCGetUnionForageUseResponse sproto:%s", sproto)
    if self.unionMemberForageInfo == nil then
        self.unionMemberForageInfo = {}
    end
    for v_6, v_7 in ipairs(sproto.memberList) do
        self.unionMemberForageInfo[v_7.avatarId] = v_7
    end
    GameEvent:Fire(GameEvent.GET_UNION_MEMBER_FORAGE_INFO)
end
AvatarMember["RPCGetUnionMemberForageUseData"] = function(self, avatarId)
    local ret = {}
    if self.unionMemberForageInfo[avatarId] ~= nil then
        ret = self.unionMemberForageInfo[avatarId]
    end
    return ret
end
AvatarMember["RPCOperateCloseCity"] = function(self, data)
    LogMgr:print_r("AvatarMember:RPCOperateCloseCity %s", data)
    self:CallServer("RPCOperateCloseCity", data)
end
AvatarMember["RPCOperateCloseCityResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCOperateCloseCityResponse %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMember["RPCAppointCloseCity"] = function(self, cityId, hour, minute)
    self:CallServer("RPCAppointCloseCity", { cityId = cityId, hour = hour, minute = minute })
end
AvatarMember["RPCAppointCloseCityResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMember["RPCCancelAppointCloseCity"] = function(self, cityId)
    self:CallServer("RPCCancelAppointCloseCity", { cityId = cityId })
end
AvatarMember["RPCCancelAppointCloseCityResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMember["GetUnionGiftData"] = function(self)
    return self.unionGiftData
end
AvatarMember["GetUnionGiftDataByItemUID"] = function(self, uid)
    for v_5, v_6 in pairs((self.unionGiftData or {})) do
        if v_6.itemUID == uid then
            return v_6
        end
    end
    return nil
end
AvatarMember["ReqGetUnionGiftData"] = function(self)
    self:CallServer("RPCGetUnionGiftData")
end
AvatarMember["RPCGetUnionGiftDataResponse"] = function(self, msgId, sproto)
    self.logger:print_r("RPCGetUnionGiftDataResponse, sproto:%s", sproto)
    self.unionGiftData = sproto.itemList
    GameEvent:Fire(GameEvent.ON_UNION_GIFT_DATA_CHANGED)
end
AvatarMember["BuyUnionGift"] = function(self, itemUID, count)
    self:CallServer("RPCBuyUnionGift", { itemUID = itemUID, count = count })
end
AvatarMember["RPCBuyUnionGiftResponse"] = function(self, msgId, sproto)
    self.logger:print_r("RPCBuyUnionGiftResponse, sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMember["PTCNotifyUnionGiftTimesResponse"] = function(self, msgId, sproto)
    self.logger:print_r("PTCNotifyUnionGiftTimesResponse, sproto:%s", sproto)
    if self.unionGiftData then
        local data = self:GetUnionGiftDataByItemUID(sproto.itemUID)
        if data then
            data.buycount = sproto.buycount
        else
            table.insert(self.unionGiftData, sproto)
        end
    else
        self.unionGiftData = { [1] = sproto }
    end
    GameEvent:Fire(GameEvent.ON_UNION_GIFT_DATA_CHANGED)
end
AvatarMember["RPCUpdateForageUseEnable"] = function(self, buildId, enable)
    self.logger:print_r("RPCUpdateForageUseEnable %s %s", buildId, enable)
    self:CallServer("RPCUpdateForageUseEnable", { buildId = buildId, enable = enable })
end
AvatarMember["RPCUpdateForageUseEnableResponse"] = function(self, msgId, sproto)
    self.logger:print_r("RPCUpdateForageUseEnableResponse, sproto:%s", sproto)
    MessageMgr:ShowErrorCode(sproto.code)
end
AvatarMember["RPCSearchMergeUnion"] = function(self, unionName)
    self:CallServer("RPCSearchMergeUnion", { unionName = unionName })
end
AvatarMember["RPCSearchMergeUnionResponse"] = function(self, msgId, sproto)
    GameEvent:Fire(GameEvent.UNION_ON_SEARCH_RET, sproto.unionList)
end
AvatarMember["GetUnionRecommendInfo"] = function(self)
    return self.recommedUnionInfo
end
AvatarMember["ClearUnionRecommendInfo"] = function(self)
    self.recommedUnionInfo = nil
end
AvatarMember["RPCNotifyUnionRecommendPopupResponse"] = function(self, msgId, sproto)
    self.recommedUnionInfo = sproto
    GameEvent:Fire(GameEvent.ON_RECIVE_UNION_RECOMMEND)
end
AvatarMember["RPCUnionRecommendSelected"] = function(self, is_close)
    self:CallServer("RPCUnionRecommendSelected", { is_close = is_close })
end
AvatarMember["OpenUnionImpeachHandler"] = function(self)
    if not self.impeachFuncSwitch then
        MessageMgr:ShowMessageByName("common_func_close")
        return
    end
    if not ClientProxy.unionInfo then
        MessageMgr:ShowMessageByName("common_no_union")
        return false
    end
    local openTaskId = ClientProxy:GetTaskIdByFunction("ImpeachOpen")
    if ClientProxy:GetCurGlobalTaskId() < openTaskId then
        MessageMgr:ShowMessageByName("SpeedTrain_Unlock_Tips", { stageName = global_task_global_task[openTaskId].name })
        return
    end
    local isInImpeachVoting = self:IsUnionImpeachVoting()
    if not isInImpeachVoting then
        local endTaskId = ClientProxy:GetTaskIdByFunction("ImpeachEnd")
        if endTaskId <= ClientProxy:GetCurGlobalTaskId() then
            MessageMgr:ShowErrorCode(ErrCode.UNION_IMPEACH_OVER_END)
            return
        end
    end
    UIMgr:ShowUI("UnionImpeachUI")
end
AvatarMember["RPCImpeachUnionLeader"] = function(self, leaderId, declaration)
    self.logger:print_r("RPCImpeachUnionLeader %s %s", leaderId, declaration)
    self:CallServer("RPCImpeachUnionLeader", { leaderId = leaderId, declaration = declaration })
end
AvatarMember["RPCImpeachUnionLeaderResponse"] = function(self, msgId, sproto)
    self.logger:print_r("RPCImpeachUnionLeaderResponse, sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self:BuildImpeachVoteInfo(sproto)
    GameEvent:Fire(GameEvent.UNION_IMPEACH_VOTE_INFO_CHANGE)
end
AvatarMember["BuildImpeachVoteInfo"] = function(self, sproto)
    self.impeachVoteInfo = { impeachVoteInfo = sproto.impeachVoteInfo, avatarVoteDic = {} }
    for v_5, v_6 in ipairs((sproto.avatarVoteList or {})) do
        self.impeachVoteInfo.avatarVoteDic[v_6.avatarId] = v_6
    end
end
AvatarMember["RPCImpeachVote"] = function(self, voteType)
    self.logger:print_r("RPCImpeachVote %s", voteType)
    self:CallServer("RPCImpeachVote", { voteType = voteType })
end
AvatarMember["RPCImpeachVoteResponse"] = function(self, msgId, sproto)
    self.logger:print_r("RPCImpeachVoteResponse, sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self:BuildImpeachVoteInfo(sproto)
    GameEvent:Fire(GameEvent.UNION_IMPEACH_VOTE_INFO_CHANGE)
end
AvatarMember["RPCGetImpeachVoteInfo"] = function(self)
    self.logger:info("RPCGetImpeachVoteInfo")
    self:CallServer("RPCGetImpeachVoteInfo")
end
AvatarMember["RPCGetImpeachVoteInfoResponse"] = function(self, msgId, sproto)
    self.logger:print_r("RPCGetImpeachVoteInfoResponse, sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self:BuildImpeachVoteInfo(sproto)
    GameEvent:Fire(GameEvent.UNION_IMPEACH_VOTE_INFO_CHANGE)
end
AvatarMember["GetAvatarIdInUnionPowerRankNum"] = function(self, avatarId, powerOrder)
    local memberOrder = {}
    memberOrder.powerOrder = (powerOrder or 1)
    local unionMemberList = UnionHelper:SortUnionMemListByKey(ClientProxy:GetUnionMember(), memberOrder, ClientProxy)
    return table.Index(unionMemberList, avatarId, function(v, avatarId)
        return v.avatarId == avatarId
    end)
end
AvatarMember["IsUnionImpeachVoting"] = function(self)
    if not ClientProxy.unionInfo then
        return false
    end
    return 0 < ClientProxy.unionInfo.impeachEndTime and Util.GetCurTimestamp() < ClientProxy.unionInfo.impeachEndTime
end
AvatarMember["GetUnionImpeachEndTime"] = function(self)
    if not ClientProxy.unionInfo then
        return 0
    end
    return ClientProxy.unionInfo.impeachEndTime
end
AvatarMember["IsInUnionImpeachVotingCD"] = function(self)
    if not ClientProxy.unionInfo then
        return false
    end
    local lastImpeachEndTime = ClientProxy.unionInfo.lastImpeachEndTime
    local impeachCD = (tonumber(union_config_setting.union_impeach_union_cd.content) * Util.GetOneHourSeconds())
    return Util.GetCurTimestamp() < (lastImpeachEndTime + impeachCD)
end
AvatarMember["GetImpeachVoteInfo"] = function(self)
    return self.impeachVoteInfo
end
AvatarMember["RPCGetHeroDailyUserForage"] = function(self)
    LogMgr:print_r("RPCGetHeroDailyUserForage")
    self:CallServer("RPCGetHeroDailyUserForage")
end
AvatarMember["RPCGetHeroDailyUserForageResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCGetHeroDailyUserForageResponse sproto:%s", sproto)
    if sproto.full then
        self.heroForageUseDict = {}
    end
    for v_6, v_7 in ipairs((sproto.useList or {})) do
        self.heroForageUseDict[v_7.key] = v_7.val
    end
    GameEvent:Fire(GameEvent.ON_GET_HERO_FORAGE_USE_INFO)
end
AvatarMember["GetForageUseLimit"] = function(self)
    local base_num = (ClientProxy.tForageUseLimit or 0)
    local buff_extra_num = (self:GetBuffMgr():GetEffect(Effect.HERO_FORAGE_USE_EXTRA_NUM0) or 0)
    return ((base_num + buff_extra_num) + self.gAddForageUseLimit)
end
AvatarMember["GetHeroForageCostAndLimit"] = function(self, heroId)
    local forageCost = 0
    local limit = self:GetForageUseLimit()
    return forageCost, limit
end
AvatarMember["GetArmyForageCostAndLimit"] = function(self, armyId)
    local forageCost = 0
    local forageLimit = 0
    local army = nil
    for v_8, v_9 in pairs(ClientProxy.ArmyTeamList) do
        if v_9:GetArmyId() == armyId then
            army = v_9
        end
    end
    if not army then
        return 0, 0
    end
    for v_8, v_9 in pairs(army:GetHeroList()) do
        local heroCost, heroLimit = self:GetHeroForageCostAndLimit(v_9:GetHeroId())
        forageCost = (forageCost + heroCost)
        forageLimit = (forageLimit + heroLimit)
    end
    return forageCost, forageLimit
end
AvatarMember["GetArmyForageCostHeroContent"] = function(self, armyId)
    local heroContent = ""
    local army = nil
    for v_7, v_8 in pairs(ClientProxy.ArmyTeamList) do
        if v_8:GetArmyId() == armyId then
            army = v_8
        end
    end
    if not army then
        return heroContent
    end
    for v_7, v_8 in pairs(army:GetHeroList()) do
        local heroCost, heroLimit = self:GetHeroForageCostAndLimit(v_8:GetHeroId())
        local canUse = (heroLimit - heroCost)
        heroContent = heroContent .. string.format("%s：%s<br>", v_8:GetHeroName(), Util.MoneyFmtStr(canUse))
    end
    return heroContent
end
AvatarMember["GetAllPersonalBuildInfoMap"] = function(self)
    return (self.personalBuildInfoMap or {})
end
AvatarMember["RPCQueryUnionPersonalBuild"] = function(self)
    self:CallServer("RPCQueryUnionPersonalBuild")
end
AvatarMember["GetPersonalBuildInfoByBuildId"] = function(self, buildId)
    return (self.personalBuildInfoMap and self.personalBuildInfoMap[buildId] or nil)
end
AvatarMember["RPCQueryUnionPersonalBuildResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCQueryUnionPersonalBuildResponse msgId:%s sproto:%s", msgId, sproto)
    self.personalBuildInfoMap = (self.personalBuildInfoMap or {})
    for v_6, v_7 in ipairs((sproto.personalBuildInfoList or {})) do
        self.personalBuildInfoMap[v_7.buildId] = v_7
    end
    GameEvent:Fire(GameEvent.ON_UNION_PERSONAL_BUILD_CHANGED, sproto.personalBuildInfoList)
end
AvatarMember["RPCDelUnionPersonalBuildNotifyResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCDelUnionPersonalBuildNotifyResponse msgId:%s sproto:%s", msgId, sproto)
    local oldBuildInfoList = nil
    if self:GetUnionId() == sproto.unionId and self.personalBuildInfoMap then
        for v_7, v_8 in ipairs((sproto.delBuildIdList or {})) do
            table.insert({}, self.personalBuildInfoMap[v_8])
            self.personalBuildInfoMap[v_8] = nil
        end
    end
    GameEvent:Fire(GameEvent.ON_UNION_PERSONAL_BUILD_CHANGED, sproto.personalBuildInfoList)
end
AvatarMember["RPCGetImprintedCityIdList"] = function(self)
    self:CallServer("RPCGetImprintedCityIdList")
end
AvatarMember["RPCGetImprintedCityIdListResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.unionImprintedCityList = sproto.cityIdList
    GameEvent:Fire(GameEvent.UNION_IMPRINTED_CITY_REQ_RET, sproto.cityIdList)
end
AvatarMember["RPCActiveCounterAttackSignal"] = function(self, buildId)
    self:CallServer("RPCActiveCounterAttackSignal", { buildId = buildId })
end
AvatarMember["RPCActiveCounterAttackSignalResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    UIAudio:PlayAudio(AudioConst.play_start_counter_attack)
end
AvatarMember["RPCGetPopularityIndexInfo"] = function(self, buildId)
    if self.lastPopularityIndexInfoCd[buildId] and (Util.GetCurTimestamp() - self.lastPopularityIndexInfoCd[buildId].lastGetPopularityIndexInfoTimeStamp) <= 3 then
        LogMgr:info("AvatarMember:RPCGetPopularityIndexInfo in cd")
        return
    end
    self.lastPopularityIndexInfoCd[buildId] = (self.lastPopularityIndexInfoCd[buildId] or {})
    self.lastPopularityIndexInfoCd[buildId].lastGetPopularityIndexInfoTimeStamp = Util.GetCurTimestamp()
    if self.lastPopularityIndexInfo then
        local hamletIdList = (BuildHelper:GetSpecifiedBuildOfOneNpcCity(CommonConst.StructureType.Hamlet, buildId, true) or {})
        for v_6, v_7 in pairs(hamletIdList) do
            self.lastPopularityIndexInfo[v_7] = nil
        end
    end
    self:CallServer("RPCGetPopularityIndexInfo", { buildId = buildId })
end
AvatarMember["RPCGetPopularityIndexInfoResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.lastPopularityIndexInfo = (self.lastPopularityIndexInfo or {})
    for v_6, v_7 in pairs(sproto.popularityIndexInfo) do
        self.lastPopularityIndexInfo[v_7.buildId] = v_7
    end
    GameEvent:Fire(GameEvent.UNION_POPULARITY_INDEX_INFO)
end
AvatarMember["GetPopularityIndexInfoByBuildId"] = function(self, buildId)
    return self.lastPopularityIndexInfo[buildId]
end
AvatarMember["IsUnionOnlySelf"] = function(self)
    local unionMembers = self:GetUnionMember()
    return unionMembers and #unionMembers == 1 and unionMembers[1].avatarId == self.avatarId
end
AvatarMember["RPCGetUnionStateNpcCrossCityOccupyiedInfo"] = function(self)
    self:CallServer("RPCGetUnionStateNpcCrossCityOccupyiedInfo")
end
AvatarMember["RPCGetUnionStateNpcCrossCityOccupyiedInfoResponse"] = function(self, msgId, sproto)
    if sproto.code == ErrCode.SUCCESS then
        self.npcCrossCityOccupyiedInfoList = sproto.npcCrossCityOccupyiedInfoList
    end
    GameEvent:Fire(GameEvent.ON_GET_BORN_GATE_INFO_RESPONSE)
end
AvatarMember["CheckShowBeiShuiYiZhan"] = function(self)
    local num = self:GetStateNpcCrossBuildOccupiedByOtherStateUnionNum()
    return 0 < num
end
AvatarMember["GetStateNpcCrossBuildOccupiedByOtherStateUnionNum"] = function(self)
    return UnionHelper:GetStateNpcCrossBuildOccupiedByOtherStateUnionNum(self:GetUnionId(), self:GetUnionBornStateId(), self.npcCrossCityOccupyiedInfoList)
end
AvatarMember["GetAllUnionTagTpl"] = function(self)
    return self.unionTagTplList
end
AvatarMember["RPCGetAllUnionTagTpl"] = function(self)
    self:CallServer("RPCGetAllUnionTagTpl")
end
AvatarMember["RPCGetAllUnionTagTplResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.unionTagTplList = sproto.tagTplList
    GameEvent:Fire(GameEvent.UNION_ON_TAG_TPL_CHANGE)
end
AvatarMember["RPCCreateUnionTagTpl"] = function(self, tpl)
    self:CallServer("RPCCreateUnionTagTpl", tpl)
end
AvatarMember["RPCCreateUnionTagTplResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    table.insert(self.unionTagTplList, sproto.tagTpl)
    GameEvent:Fire(GameEvent.UNION_ON_TAG_TPL_CHANGE)
    GameEvent:Fire(GameEvent.UNION_ON_TAG_TPL_CREATE_CHANGE)
end
AvatarMember["RPCDelUnionTagTpl"] = function(self, id)
    self:CallServer("RPCDelUnionTagTpl", { ID = id })
end
AvatarMember["RPCDelUnionTagTplResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    for v_6, v_7 in ipairs(self.unionTagTplList) do
        if v_7.ID == sproto.ID then
            table.remove(self.unionTagTplList, v_6)
            break
        end
    end
    GameEvent:Fire(GameEvent.UNION_ON_TAG_TPL_CHANGE)
end
AvatarMember["NotifyAllUnionTagTplResponse"] = function(self, msgId, sproto)
    self.unionTagTplList = sproto.tagTplList
    GameEvent:Fire(GameEvent.UNION_ON_TAG_TPL_CHANGE)
end
AvatarMember["RPCChangeUnionNationTitle"] = function(self, nationTitle, nationColor)
    LogMgr:print_r("[AvatarMember] RPCChangeUnionNationTitle %s %s", nationTitle, nationColor)
    self:CallServer("RPCChangeUnionNationTitle", { nationTitle = nationTitle, nationColor = nationColor })
end
AvatarMember["RPCChangeUnionNationTitleResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("[AvatarMember] RPCChangeUnionNationTitleResponse %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    MessageMgr:ShowErrorCode(ErrCode.COMMON_CHANGE_SUCCESS)
    GameEvent:Fire(GameEvent.UNION_NATION_CHANGE_SUCCESS)
end
AvatarMember["CanShowExportBtn"] = function(self)
    if UNITY_EDITOR or UNITY_STANDALONE_WIN then
        if not CSharpFunctionSwitch.hasXmlProxy then
            return false
        end
        return (self:IsUnionLeader() or self:IsUnionViceLeader())
    end
    return false
end
AvatarMember["GetExportUnionRootPath"] = function(self)
    return CS.NSLGame.Xml.XmlProxy.GetRootPath() .. "/" .. MessageMgr:FormatMessageByName("union_export_data_root_path")
end
AvatarMember["CanExportData"] = function(self, exportTimeList, dataType)
    local exportTime = nil
    for v_7, v_8 in ipairs(exportTimeList) do
        if v_8.key == dataType then
            exportTime = v_8.val
            break
        end
    end
    if exportTime == nil then
        return true
    end
    local refreshDayTimestamp = TimeHelper:GetCurDayTargetHour(TimeHelper:GetServerRefreshHour())
    if tonumber(exportTime) < refreshDayTimestamp then
        return refreshDayTimestamp < Util.GetCurTimestamp()
    end
    return false
end
AvatarMember["RPCClientExportUnionInfo"] = function(self, dataType)
    self:CallServer("RPCClientExportUnionInfo", { type = dataType })
end
AvatarMember["RPCClientExportUnionInfoResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
    end
    GameEvent:Fire(GameEvent.UNION_EXPORT_DATA, sproto)
end
AvatarMember["RPCClientGetExportTime"] = function(self, dataType)
    self:CallServer("RPCClientGetExportTime", { type = dataType })
end
AvatarMember["RPCClientGetExportTimeResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.UNION_GET_EXPORT_TIME, sproto.lastExportTime)
end
AvatarMember["GetAttackCityEndTime"] = function(self, startTime)
    local startTs, _ = TimeHelper:GetNightBattleStartAndEndTimestamp(TimeHelper.NightBattle.STAGE_ALL, startTime)
    local gap = (startTs - startTime)
    return (startTime + math.max(0, math.min(gap, tonumber(game_config_common_config.attack_city_duration.content))))
end
AvatarMember["DRPC_ElectionSystem_NotifyUpdateResponse"] = function(self, msgId, sproto)
    LogMgr:info("AvatarMember:DRPC_ElectionSystem_NotifyUpdateResponse %s", msgId)
    self:DRPC_ElectionSystem_ElectionGetInfo()
end
AvatarMember["DRPC_ElectionSystem_ElectionGetInfo"] = function(self)
    LogMgr:info("AvatarMember:DRPC_ElectionSystem_ElectionGetInfo")
    if self.unionInfo.unionId == 0 then
        return
    end
    self:CallServer("DRPC_ElectionSystem_ElectionGetInfo")
end
AvatarMember["DRPC_ElectionSystem_ElectionGetInfoResponse"] = function(self, msgId, sproto)
    LogMgr:info("AvatarMember:DRPC_ElectionSystem_ElectionGetInfoResponse %s %s", msgId, PrintHelper:Dump(sproto))
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.electionInfo = (self.electionInfo or {})
    self.electionInfo.electionStartTime = sproto.electionStartTime
    self.electionInfo.electionSettleTime = sproto.electionSettleTime
    self.electionInfo.electionSingUpAvatarInfo = sproto.electionSingUpAvatarInfo
    self.electionInfo.electionVoteAvatarIdAndVoteNum = sproto.electionVoteAvatarIdAndVoteNum
    self.electionInfo.hasSignup = nil
    GameEvent:Fire(GameEvent.UNION_ELECTION_GET_INFO)
    self:SetElectionRedDot()
    self:SetUnionAdjustRedDot()
    self:SetUnionChangeNameRedDot()
end
AvatarMember["HasUnionElectionInfo"] = function(self)
    return self.electionInfo ~= nil
end
AvatarMember["GetUnionElectionStartTime"] = function(self)
    return self.electionInfo.electionStartTime
end
AvatarMember["GetUnionElectionEndTime"] = function(self)
    return (self.electionInfo.electionStartTime + WxRobotUnionHelper:GetElectionTime())
end
AvatarMember["GetUnionElectionSettleTime"] = function(self)
    return self.electionInfo.electionSettleTime
end
AvatarMember["GetUnionElectionSignupNum"] = function(self)
    return #self.electionInfo.electionSingUpAvatarInfo
end
AvatarMember["GetUnionElectionSignupList"] = function(self)
    return self.electionInfo.electionSingUpAvatarInfo
end
AvatarMember["GetUnionElectionVoteMap"] = function(self)
    local map = {}
    for v_5, v_6 in ipairs(self.electionInfo.electionVoteAvatarIdAndVoteNum) do
        map[v_6.avatarId] = v_6.voteNum
    end
    return map
end
AvatarMember["IsSignupUnionElection"] = function(self)
    if self.electionInfo.hasSignup then
        return self.electionInfo.hasSignup
    end
    for v_4, v_5 in ipairs(self.electionInfo.electionSingUpAvatarInfo) do
        if v_5.avatarId == self.avatarId then
            self.electionInfo.hasSignup = true
            return true
        end
    end
    self.electionInfo.hasSignup = false
    return false
end
AvatarMember["GetUnionElectionVoteMax"] = function(self)
    return WxRobotUnionHelper:GetElectionVoteNum()
end
AvatarMember["GetUnionElectionVoteUsed"] = function(self)
    local used = 0
    for v_5, v_6 in ipairs(self.electionInfo.electionVoteAvatarIdAndVoteNum) do
        used = (used + v_6.voteNum)
    end
    return used
end
AvatarMember["IsUnionElectionOpen"] = function(self)
    if self.electionInfo == nil then
        return false
    end
    local startTime = self:GetUnionElectionStartTime()
    if startTime == 0 then
        return false
    end
    local endTime = self:GetUnionElectionEndTime()
    local current = CommonTimeHelper:GetCurTimestamp()
    LogMgr:info("AvatarMember:IsUnionElectionOpen %s %s %s", startTime, endTime, current)
    return startTime <= current and current <= endTime
end
AvatarMember["IsUnionElectionEnd"] = function(self)
    if self.electionInfo == nil then
        return false
    end
    if self:GetUnionElectionStartTime() == 0 then
        return false
    end
    local endTime = self:GetUnionElectionEndTime()
    local current = CommonTimeHelper:GetCurTimestamp()
    LogMgr:info("AvatarMember:IsUnionElectionEnd %s %s", endTime, current)
    return endTime < current
end
AvatarMember["GetUnionAdjustStartTime"] = function(self)
    return self:GetUnionElectionEndTime()
end
AvatarMember["GetUnionAdjustEndTime"] = function(self)
    return (self:GetUnionElectionEndTime() + WxRobotUnionHelper:GetAdjustTime())
end
AvatarMember["IsUnionAdjustOpen"] = function(self)
    if self.electionInfo == nil then
        return false
    end
    local settleTime = self:GetUnionAdjustStartTime()
    local endTime = self:GetUnionAdjustEndTime()
    local current = CommonTimeHelper:GetCurTimestamp()
    return settleTime <= current and current <= endTime
end
AvatarMember["HasEnteredUnionElection"] = function(self)
    return UserData:GetPlayerBool("HasEnteredUnionElection")
end
AvatarMember["EnterUnionElection"] = function(self)
    UserData:SetPlayerBool("HasEnteredUnionElection", true)
    ClientRedDotMgr:SetValue("unionElection", nil, 0)
end
AvatarMember["DRPC_ElectionSystem_ElectionSignUp"] = function(self, statement)
    self:CallServer("DRPC_ElectionSystem_ElectionSignUp", { statement = statement })
end
AvatarMember["DRPC_ElectionSystem_ElectionSignUpResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.UNION_ELECTION_SIGN_UP)
    self:DRPC_ElectionSystem_ElectionGetInfo()
end
AvatarMember["DRPC_ElectionSystem_ElectionVote"] = function(self, targetAvatarId, voteNum)
    self:CallServer("DRPC_ElectionSystem_ElectionVote", { targetAvatarId = targetAvatarId, voteNum = voteNum })
end
AvatarMember["DRPC_ElectionSystem_ElectionVoteResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.voteResponse = (self.voteResponse or {})
    self.voteResponse.targetAvatarId = sproto.targetAvatarId
    self.voteResponse.voteNum = sproto.voteNum
    GameEvent:Fire(GameEvent.UNION_ELECTION_VOTE)
    self:DRPC_ElectionSystem_ElectionGetInfo()
end
AvatarMember["GetUnionElectionVoteResponse"] = function(self)
    return self.voteResponse
end
AvatarMember["SetElectionRedDot"] = function(self)
    local showRedDot = (self:IsUnionElectionOpen() and not self:HasEnteredUnionElection())
    if ClientRedDotMgr:HasNode(RedDotConfig.unionElection) then
        ClientRedDotMgr:SetValue("unionElection", nil, (showRedDot and 1 or 0))
    end
end
AvatarMember["HasClickedUnionAdjustBtn"] = function(self)
    return UserData:GetPlayerBool("HasClickedUnionAdjustBtn")
end
AvatarMember["RecordClickUnionAdjustBtn"] = function(self)
    UserData:SetPlayerBool("HasClickedUnionAdjustBtn", true)
    ClientRedDotMgr:SetValue("unionAdjust", nil, 0)
end
AvatarMember["SetUnionAdjustRedDot"] = function(self)
    local showRedDot = (self:IsUnionAdjustOpen() and not self:HasClickedUnionAdjustBtn())
    if ClientRedDotMgr:HasNode(RedDotConfig.unionAdjust) then
        ClientRedDotMgr:SetValue("unionAdjust", nil, (showRedDot and 1 or 0))
    end
end
AvatarMember["ClearUnionElectionData"] = function(self)
    self.electionInfo = nil
    self.voteResponse = nil
    ClientRedDotMgr:SetValue("unionElection", nil, 0)
    ClientRedDotMgr:SetValue("unionAdjust", nil, 0)
end
AvatarMember["SetUnionChangeNameRedDot"] = function(self)
    if not self:IsUnionChangeNameEnable() then
        return
    end
    if self:HasClickedUnionChangeNameBtn() then
        return
    end
    ClientRedDotMgr:SetValue("unionSet", { "changeName", [1] = CommonConst.UnionSettingUIToggle.SettingChangGui }, 1)
end
AvatarMember["IsUnionChangeNameEnable"] = function(self)
    local scenarioId = ScenarioSeasonManageHelper:GetScenarioId()
    return (ScenarioSeasonManageHelper:CheckFuncOpenInScenario("union_change_name", scenarioId) and (self:IsUnionLeader() and self:IsUnionElectionEnd()))
end
AvatarMember["RecordClickUnionChangeNameBtn"] = function(self)
    UserData:SetPlayerBool("HasClickedUnionChangeNameBtn", true)
    ClientRedDotMgr:SetValue("unionSet", { "changeName", [1] = CommonConst.UnionSettingUIToggle.SettingChangGui }, 0)
end
AvatarMember["HasClickedUnionChangeNameBtn"] = function(self)
    return UserData:GetPlayerBool("HasClickedUnionChangeNameBtn")
end
AvatarMember["ClearUnionChangeNameData"] = function(self)
    ClientRedDotMgr:SetValue("unionSet", { "changeName", [1] = CommonConst.UnionSettingUIToggle.SettingChangGui }, 0)
end
AvatarMember["RPCChangeUnionName"] = function(self, name)
    self:CallServer("RPCChangeUnionName", { unionName = name })
end
AvatarMember["RPCChangeUnionNameResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.UNION_NAME_CHANGE)
end
AvatarMember["DRPC_SpecialEventSystem_GetEventTime"] = function(self)
    if PromotionHelper:IsRageGenerateAIOpen() then
        self:CallServer("DRPC_SpecialEventSystem_GetEventTime")
    end
end
AvatarMember["DRPC_Rage_GetRageInfo"] = function(self)
    if PromotionHelper:IsUnionRageOpen() then
        self:CallServer("DRPC_Rage_GetRageInfo")
    end
end
AvatarMember["DRPC_SpecialEventSystem_GetEventTimeResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    for v_6, v_7 in pairs(sproto.eventList) do
        self.specialEventInfo[v_7.eventId] = v_7
    end
    for v_6, v_7 in pairs(sproto.aiInfo) do
        self.factionAiEmptyInfo[v_7.faction] = v_7
    end
    GameEvent:Fire(GameEvent.ON_SPECIAL_EVENT_INFO_UPDATE)
end
AvatarMember["GetRageSpecialEventCDTime"] = function(self, eventId)
    return (self.specialEventInfo[eventId] and self.specialEventInfo[eventId].timeStamp or 0)
end
AvatarMember["GetFactionAIEmptyInfoCDEndTime"] = function(self, faction)
    return (self.factionAiEmptyInfo[faction] and self.factionAiEmptyInfo[faction].timeStamp or 0)
end
AvatarMember["IsRageSpecialEventDuration"] = function(self, eventId)
    local cfg = union_config_rage_event[eventId]
    local aiFaction = cfg.ai_faction
    return self:GetRageSpecialEventCDTime(eventId) ~= 0 and (self:GetFactionAIEmptyInfoCDEndTime(aiFaction) == 0 or self:GetFactionAIEmptyInfoCDEndTime(aiFaction) < self:GetRageSpecialEventCDTime(eventId))
end
AvatarMember["GetUnionChangeNameCount"] = function(self)
    return self.unionInfo.changeUnionNameCnt
end
AvatarMember["RPCGetAllUnionExtraAttrs"] = function(self)
    LogMgr:debug("RPCGetAllUnionExtraAttrs")
    self:CallServer("RPCGetAllUnionExtraAttrs")
end
AvatarMember["RPCGetAllUnionExtraAttrsResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCGetAllUnionExtraAttrsResponse:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    if self.unionInfo then
        self.unionInfo:UpdateExtraAttrs(sproto.attrs, true)
    end
end
AvatarMember["RPCNotifyUnionExtraAttrsChangeResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCNotifyUnionExtraAttrsChangeResponse:%s", sproto)
    if self.unionInfo then
        self.unionInfo:UpdateExtraAttrs(sproto.attrs)
    end
end
AvatarMember["GetUnionFaction"] = function(self, unionId)
    if unionId == nil then
        return CommonConst.PromotionCamp.None
    end
    if unionId < 0 then
        return FactionHelper:GetFactionByLegionId(unionId)
    end
    local unBriefInfo = self.unionBriefInfo[unionId]
    if unBriefInfo then
        return (unBriefInfo.faction or CommonConst.PromotionCamp.None)
    end
    return CommonConst.PromotionCamp.None
end
AvatarMember["GetUnionDiWeiIntegralScore"] = function(self, cityId)
    if not self.unionInfo or not self.unionInfo.diWeiBuildIntegralInfo or not self.unionInfo.diWeiBuildIntegralInfo[cityId] then
    end
    return self.unionInfo
end
AvatarMember["GetUnionDiWeiIntegralScoreInfo"] = function(self)
    if not self.unionInfo or not self.unionInfo.diWeiBuildIntegralInfo or not self.unionInfo.diWeiBuildIntegralInfo then
    end
    return {}
end
AvatarMember["JudgeSelfJoinUnionBecomeRegular"] = function(self)
    if not ClientProxy:CheckJoinedUnion() then
        return ErrCode.UNION_NOT_IN_UNION
    end
    local joinTimeLimitHour = ((tonumber(game_config_common_config.union_operate_join_time_limit.content) or 12) * TimeHelper:GetHourSeconds())
    if TimeHelper:GetCurTimestamp() <= (self.unionJoinTs + joinTimeLimitHour) then
        return ErrCode.GIFT_REQUEST_NOT_UNIONMEMBER
    end
    return ErrCode.SUCCESS
end
AvatarMember["GetUnionDiWeiIntegralScoreSum"] = function(self)
    local sum = 0
    if self.unionInfo and self.unionInfo.diWeiBuildIntegralInfo then
        for v_5, v_6 in pairs(self.unionInfo.diWeiBuildIntegralInfo) do
            sum = (sum + v_6)
        end
    end
    return sum
end
AvatarMember["OpenTipsByUnionDiweiInfo"] = function(self, diweiInfo, trans, scoreTitleMessageKey)
    local dataList = {}
    local info = diweiInfo
    for v_9, v_10 in pairs(info) do
        local name = UnionStrategyHelper:GetCityName(v_9)
        table.insert(dataList, { text1 = name, text2 = v_10 })
    end
    UIMgr:ShowUI("TipsUI", function(uiCls)
        local _tbl_1 = { title = MessageMgr:FormatMessageByName("InfluencePointRule_union_diwei_score_tips_title"), desc = MessageMgr:FormatMessageByName("InfluencePointRule_union_diwei_score_tips_desc"), text1 = MessageMgr:FormatMessageByName("InfluencePointRule_union_diwei_score_tips_grid_title1"), text2 = MessageMgr:FormatMessageByName((scoreTitleMessageKey or "InfluencePointRule_union_diwei_score_tips_grid_title2")), dataList = dataList }
        local tipsData = { tipsType = CommonConst.TipsType.InfluencePointRule, commonInfo = _tbl_1 }
        uiCls:InitTips(tipsData, trans)
    end)
end
AvatarMember["GetAuctionRedBoxProgress"] = function(self)
    return (self.unionInfo and self.unionInfo.redBoxScore or nil)
end
AvatarMember["HasAuctionRedBoxCity"] = function(self)
    for v_4, v_5 in pairs(map_structure_map_structure) do
        if v_5.per_red_box_score and 0 < v_5.per_red_box_score then
            return true
        end
    end
    return false
end
AvatarMember["GetOccupyCityList"] = function(self)
    local cityBelongInfo = ClientProxy.cityBelongInfo
    local ret = {}
    for v_6, v_7 in pairs(cityBelongInfo) do
        if ClientProxy:IsOpenFaction() then
            if self:GetUnionFaction(v_7) == self:GetUnionFaction(self:GetUnionId()) then
                table.insert(ret, v_6)
            end
        else
            if v_7 == self:GetUnionId() then
                table.insert(ret, v_6)
            end
        end
    end
    return ret
end
AvatarMember["GetOccupyCityRedBoxSpeedSum"] = function(self)
    local cityList = self:GetOccupyCityList()
    local speedSum = 0
    for v_6, v_7 in pairs(cityList) do
        local cfg = map_structure_map_structure[v_7]
        local speed = cfg.per_red_box_score
        if speed then
            speedSum = (speedSum + speed)
        end
    end
    return speedSum
end
AvatarMember["GetAuctionRedBoxCost"] = function(self)
    return tonumber(game_config_common_config.auction_equip_generator_cost_num.content)
end
AvatarMember["RequestTacticsInitInfo"] = function(self)
    ClientProxy:SetTacticsShowInfoInSandBox(nil)
    ClientProxy:SetTacticsInfoInitSetting()
    if ClientProxy:IsInUnion() then
        ClientProxy:RPC_GetMilitaryList(function(militaryIdList)
            if ClientProxy:CheckSelfIsUnionOfficial() or ClientProxy:GetTacticsShowInfoInSandBox() then
                local idList = (militaryIdList or {})
                self:StartRequestTacticsInfo(idList, 0)
                if #idList <= 0 then
                    ClientProxy:ChangeTacticsInfoMapIconGrid({})
                end
            end
        end)
    end
end
AvatarMember["ShowUnionTechImpl"] = function(self, buildingType)
    local isOpenUnionTechTree = ScenarioSeasonManageHelper:CheckFuncOpenInScenario("union_tech_tree_ui")
    if isOpenUnionTechTree then
        UIMgr:ShowUI("UnionNewTechUI", function(uiCls)
            if buildingType then
                uiCls:OnPanelTechBtnClick(buildingType)
            end
        end)
    else
        UIMgr:ShowUI("UnionTechUI", function(uiCls)
            if buildingType then
                uiCls:OnPanelTechBtnClick(buildingType)
            end
        end)
    end
end
AvatarMember["SRPC_GetGloryRankList"] = function(self, rankType)
    self:CallServer("SRPC_GetGloryRankList", { rankType = rankType })
end
AvatarMember["SRPC_GetGloryRankListResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_GetGloryRankListResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.UNION_GET_MEMBER_MERIT_RANK, sproto)
end
AvatarMember["RPC_GetUnionOfficialBattleData"] = function(self, unionId)
    self:CallServer("RPC_GetUnionOfficialBattleData", { unionId = unionId })
end
AvatarMember["RPC_GetUnionOfficialBattleDataResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPC_GetUnionOfficialBattleDataResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.UNION_GET_OFFICIAL_BATTLE_DATA, sproto)
end
AvatarMember["GetAllFactionLeadersAndViceLeaders"] = function(self, callback)
    if self.batchGetOfficialsTask then
        LogMgr:warn("GetAllFactionLeadersAndViceLeaders: Previous task was interrupted. Cleaning up.")
        self.batchGetOfficialsTask = nil
    end
    local myUnionId = self:GetUnionId()
    if myUnionId == 0 then
        if callback then
            callback({})
        end
    else
        local myFaction = self:GetUnionFaction(myUnionId)
        if not myFaction or myFaction == CommonConst.PromotionCamp.None then
            if callback then
                callback({})
            end
            return
        end
        local factionUnionIds = {}
        for v_8, v_9 in pairs((self.unionBriefInfo or {})) do
            if v_9.faction == myFaction then
                table.insert(factionUnionIds, v_8)
            end
        end
        if #factionUnionIds == 0 then
            if callback then
                callback({})
            end
            return
        end
        local results = {}
        local totalRequests = #factionUnionIds
        local completedRequests = 0
        local pendingUnions = {}
        for v_12, v_13 in ipairs(factionUnionIds) do
            pendingUnions[v_13] = true
        end
        local onBatchResponse = function(sproto)
            if sproto and sproto.code == ErrCode.SUCCESS and sproto.officialList then
                local unionData = { unionId = sproto.unionId, unionName = ((self:GetUnionBriefInfo(sproto.unionId) or {}).unionName or "未知同盟"), officials = {} }
                for v_5, v_6 in pairs((sproto.officialList or {})) do
                    local officialType = v_6.type
                    if officialType == CommonConst.UnionOfficialType.Leader or officialType == CommonConst.UnionOfficialType.DeputyLeader or officialType == CommonConst.UnionOfficialType.DeputyLeader2 or officialType == CommonConst.UnionOfficialType.DeputyLeader3 then
                        table.insert(unionData.officials, { avatarId = v_6.avatarId, officialType = officialType })
                    end
                end
                if 0 < #unionData.officials then
                    table.insert(results, unionData)
                end
            end
            completedRequests = (completedRequests + 1)
            if totalRequests <= completedRequests then
                if callback then
                    callback(results)
                end
                self.batchGetOfficialsTask = nil
            end
        end
        self.batchGetOfficialsTask = { callback = onBatchResponse, pendingUnions = pendingUnions }
        for v_13, v_14 in ipairs(factionUnionIds) do
            self:RPCGetOtherUnionOfficials(v_14)
        end
        return
    end
end
AvatarMember["GetMapFieldSelectGroupMembers"] = function(self, areaChooseGroupId, callback)
    if not areaChooseGroupId then
        if callback then
            callback({})
        end
    else
        local groupDetailInfo = self:GetChatGroupDetailInfo(areaChooseGroupId)
        if not groupDetailInfo then
            if callback then
                callback({})
            end
            return
        end
        local eligibleAvatarIdSet = {}
        for v_8, v_9 in ipairs((groupDetailInfo.avatarInfoList or {})) do
            eligibleAvatarIdSet[v_9.avatarId] = true
        end
        if not next(eligibleAvatarIdSet) then
            if callback then
                callback({})
            end
            return
        end
        local processLeadersCallback = function(allFactionLeaders)
            local finalMemberList = {}
            for v_5, v_6 in ipairs((allFactionLeaders or {})) do
                local briefInfo = (self:GetUnionBriefInfo(v_6.unionId) or {})
                for v_11, v_12 in ipairs((v_6.officials or {})) do
                    if eligibleAvatarIdSet[v_12.avatarId] then
                        local fullMemberInfo = (self:GetUnionMemerInfoByAvId(v_12.avatarId) or {})
                        local memberData = { avatarId = v_12.avatarId, avatarName = (fullMemberInfo.avatarName or v_12.avatarId), unionId = v_6.unionId, unionNationTitle = briefInfo.unionNationTitle, avatarRoleId = (fullMemberInfo.roleId or 0), rank = v_12.officialType }
                        table.insert(finalMemberList, memberData)
                    end
                end
            end
            table.sort(finalMemberList, function(a, b)
                if a.rank ~= b.rank then
                    return a.rank < b.rank
                end
                local timeA = (a.unionId or math.huge)
                local timeB = (b.unionId or math.huge)
                if timeA ~= timeB then
                    return timeA < timeB
                end
                return a.avatarId < b.avatarId
            end)
            if callback then
                table.sort(finalMemberList, function(a, b)
                    return a.avatarId < b.avatarId
                end)
                callback(finalMemberList)
            end
        end
        self:GetAllFactionLeadersAndViceLeaders(processLeadersCallback)
        return
    end
end
AvatarMember["RPCUpgradeNewStrongholdLevel"] = function(self, targetBuildId, targetLevel)
    LogMgr:print_r("1111 AvatarMember:RPCUpgradeNewStrongholdLevel targetBuildId:%s targetLevel:%s", targetBuildId, targetLevel)
    self:CallServer("RPCUpgradeNewStrongholdLevel", { targetBuildId = targetBuildId, targetLevel = targetLevel })
end
AvatarMember["RPCUpgradeNewStrongholdLevelResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("1111 AvatarMember:RPCUpgradeNewStrongholdLevelResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.ON_UPGRADE_NEW_STRONGHOLD_LEVEL_SUCCESS, sproto)
end
AvatarMember["RPCChangeNewStrongholdDirection"] = function(self, targetBuildId, targetDirection, isCancel)
    LogMgr:print_r("AvatarMember:RPCChangeNewStrongholdDirection targetBuildId:%s targetDirection:%s isCancel:%s", targetBuildId, targetDirection, isCancel)
    self:CallServer("RPCChangeNewStrongholdDirection", { targetBuildId = targetBuildId, targetDirection = targetDirection, isCancel = isCancel })
end
AvatarMember["RPCChangeNewStrongholdDirectionResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCChangeNewStrongholdDirectionResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.ON_CHANGE_NEW_STRONGHOLD_DIRECTION_SUCCESS, sproto)
end
AvatarMember["RPCSelectNewStrongholdEffect"] = function(self, targetBuildId, effectId, isCancel)
    LogMgr:print_r("AvatarMember:RPCSelectNewStrongholdEffect targetBuildId:%s effectId:%s isCancel:%s", targetBuildId, effectId, isCancel)
    self:CallServer("RPCSelectNewStrongholdEffect", { targetBuildId = targetBuildId, effectId = effectId, isCancel = isCancel })
end
AvatarMember["RPCSelectNewStrongholdEffectResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCSelectNewStrongholdEffectResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.ON_SELECT_NEW_STRONGHOLD_EFFECT_SUCCESS, sproto)
end
AvatarMember["GetUnionStrongholdInfo"] = function(self, buildId)
    local buildInfo = self:GetUnionNpcBuild(buildId)
    return (buildInfo and buildInfo.strongholdInfo or nil)
end
AvatarMember["RPCGetNewStrongholdOperationHistory"] = function(self, buildId)
    LogMgr:print_r("AvatarMember:RPCGetNewStrongholdOperationHistory buildId:%s", buildId)
    self:CallServer("RPCGetNewStrongholdOperationHistory", { targetBuildId = buildId })
end
AvatarMember["RPCGetNewStrongholdOperationHistoryResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCGetNewStrongholdOperationHistoryResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.ON_GET_STRONGHOLD_USE_HISTORY_SUCCESS, sproto)
end
AvatarMember["RPCSetLineContact"] = function(self, lineContact)
    local request = { lineContact = lineContact }
    self:CallServer("RPCSetLineContact", request)
end
AvatarMember["RPCSetLineContactResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    if not sproto.lineContact or sproto.lineContact == "" then
        UserData:SetAccountString("LINE_CONTACT_MONTHLY", "")
    end
    GameEvent:Fire(GameEvent.UNION_LINE_CONTACT_CHANGE, sproto.lineContact)
end
AvatarMember["SRPC_SetAutoConscriptHostingArmy"] = function(self, number, isOn)
    if isOn == ClientProxy.armyAutoConscriptHosting[number] then
        return
    end
    LogMgr:print_r("AvatarMember:SRPC_SetAutoConscriptHostingArmy number:%s isOn:%s", number, isOn)
    self:CallServer("SRPC_SetAutoConscriptHostingArmy", { index = number, isAdd = isOn })
end
AvatarMember["SRPC_SetAutoConscriptHostingArmyResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:SRPC_SetAutoConscriptHostingArmyResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    local armyTeam = ClientProxy:GetArmyTeamByNumber(sproto.index)
    if armyTeam then
        ClientProxy.armyAutoConscriptHosting[armyTeam:GetNumber()] = sproto.isAdd
        GameEvent:Fire(GameEvent.ON_CHANGE_AI_HOSTING_AUTO_CONSCRIPT_SUCCESS, sproto)
    end
end
AvatarMember["DRPC_HubenBattalion_SetAutoConscript"] = function(self, number, isOn)
    if isOn == ClientProxy.hubenAutoConscriptHosting[number] then
        return
    end
    LogMgr:print_r("AvatarMember:DRPC_HubenBattalion_SetAutoConscript number:%s isOn:%s", number, isOn)
    self:CallServer("DRPC_HubenBattalion_SetAutoConscript", { index = number, isAdd = isOn })
end
AvatarMember["DRPC_HubenBattalion_SetAutoConscriptResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:DRPC_HubenBattalion_SetAutoConscriptResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    local armyTeam = ClientProxy:GetArmyTeamByNumber(sproto.index)
    if armyTeam then
        ClientProxy.hubenAutoConscriptHosting[armyTeam:GetNumber()] = sproto.isAdd
        GameEvent:Fire(GameEvent.ON_CHANGE_AI_HOSTING_AUTO_CONSCRIPT_SUCCESS, sproto)
    end
end
AvatarMember["RPCUnionSurpriseAttackActivate"] = function(self, coord)
    LogMgr:print_r("AvatarMember:RPCUnionSurpriseAttackActivate coord:%s", coord)
    self:CallServer("RPCUnionSurpriseAttackActivate", { coord = coord })
end
AvatarMember["RPCUnionSurpriseAttackActivateResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMember["GetDarkPassUnlockTime"] = function(self)
    return (TimeHelper:GetNextDayTimestamp(TimeHelper:GetOpenServerTimestamp()) + map_structure_const.union_surprise_attack_unlock_time.number)
end
AvatarMember["GetDarkPassStatusEndTime"] = function(self, coord)
    local unlockTime = self:GetDarkPassUnlockTime()
    local currentTs = TimeHelper:GetCurTimestamp()
    if currentTs < unlockTime then
        return unlockTime
    else
        local darkPassInfo = self:GetDarkPassInfoByCoord(coord)
        if not darkPassInfo then
            return 0
        end
        if darkPassInfo.status == CommonConst.secretAttack.none then
            return 0
        else
            local endTime = darkPassInfo.endTime
            if currentTs < endTime then
                return endTime
            else
                return 0
            end
        end
    end
end
AvatarMember["GetDarkPassInfoByCoord"] = function(self, coord)
    local regionId = MapHelper:GetCountyId(MapHelper:GetCoordByInt(coord))
    local buildId = BuildHelper:GetCountySeatBuildIdByCountyRegionId(regionId)
    local buildInfo = self:GetUnionNpcBuild(buildId)
    return (buildInfo and buildInfo.secretAttackInfo or nil)
end
AvatarMember["RPCNotifyUnionSurpriseAttackCoolDown"] = function(self)
    self:CallServer("RPCNotifyUnionSurpriseAttackCoolDown")
end
AvatarMember["RPCNotifyUnionSurpriseAttackCoolDownResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCNotifyUnionSurpriseAttackCoolDownResponse msgId:%s sproto:%s", msgId, sproto)
    self.startDarkPassSurpriseAttackCoolDownTs = sproto.coolDown
    GameEvent:Fire(GameEvent.ON_DARK_PASS_SURPRISE_ATTACK_COOL_DOWN_UPDATE)
end
AvatarMember["GetDarkPassSurpriseAttackCDEndTime"] = function(self)
    return (self.startDarkPassSurpriseAttackCoolDownTs or 0)
end
AvatarMember["GetUnionLouChuanListByCoord"] = function(self, coord)
    return nil
end
AvatarMember["RPCUnionWaterMilitaryCampOperate"] = function(self, buildId, operateType)
    self:CallServer("RPCUnionWaterMilitaryCampOperate", { buildId = buildId, operateType = operateType })
end
AvatarMember["RPCUnionWaterMilitaryCampOperateResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.UNION_WATER_MILITARY_CAMP_OPERATE_SUCCESS, sproto)
end
AvatarMember["GetUnionNameAndIdWithColorInArmy"] = function(self, unionId)
    local briefInfo = nil
    local name = MessageMgr:FormatMessageByName("MapFindPathUI_render_data_name")
    local relationType = CommonConst.RelationType.None
    briefInfo = ClientProxy:GetUnionBriefInfo(unionId)
    relationType = ClientProxy:GetUnionRelation(unionId)
    if briefInfo then
        name = string.format("[%s]%s", briefInfo.unionShortName, briefInfo.unionName)
        unionId = briefInfo.unionId
    end
    local nationColorIdx = 0
    name = UnionHelper:GetTextColorByRelation(relationType, name, nationColorIdx)
    return name, unionId
end
return AvatarMember
