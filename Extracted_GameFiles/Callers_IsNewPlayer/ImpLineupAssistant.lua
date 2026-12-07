-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\Proxy\AvatarMembers\ImpLineupAssistant.lua
local LineupAssistantAvatarData = require("LineupAssistant.DataConstruct.LineupAssistantAvatarData")
local ShareArmyTeamGroup = require("ArmyTeam.ShareArmyTeamGroup")
local ShareHeroObj = require("heros.ShareHeroObj")
local SkillObj = require("heros.SkillObj")
local HeroHelper = require("heros.HeroHelper")
local LineupAssistantHelper = require("LineupAssistant.LineupAssistantHelper")
local ArmsAdvancedHelper = require("heros.ArmsAdvancedHelper")
local SandboxReplayHelper = require("SandboxReplay.SandboxReplayHelper")
local ShareArmyTeam = require("ArmyTeam.ShareArmyTeam")
local ApplyArmyTeamRecordClass = require("CommonHelper.ApplyArmyTeamHelper.ApplyArmyTeamRecordClass")
local SeasonHelper = require("CommonHelper.SeasonHelper")
local AvatarHeroObj = require("heros.AvatarHeroObj")
local ScenarioSeasonManageHelper = require("CommonHelper.ScenarioSeasonManageHelper")
local ShareArmyTeamHelper = require("CommonHelper.ShareArmyTeamHelper")
local GVGHelper = require("GVG.GVGHelper")
local OverseasHelper = require("OverseasHelper.OverseasHelper")
local LineUPGetType = { group = 3, hero = 1, skill = 2 }
local LineupAssistantRankQueryUrl = "api/LineupAssistantLikeRankQuery/v1/QueryRank"
local LineupAssistantRankTeamsQueryUrl = "api/LineupAssistantLikeRankQuery/v1/QueryAvatarRankTeams"
local LineupAssistantRankNotSettledCode = "ERR_LINEUP_RANK_NOT_SETTLED"
local AvatarMember = { __CtorComp__ = function(self)
    self.lineupAssistantDataMgr = nil
    self.curLineUpGroupObj = nil
    self.curLineUpHeroObj = nil
    self.curLineUpSkillObj = nil
    self.detailLineupData = nil
    self.uploadLineupTeamGroupInfo = {}
    self.lastClickLinpupCommitTime = 0
    self.lastQueryLineupPlayerInfoTime = 0
    self.lineupAssistantRankRewardCanReceive = nil
    self.lineupAssistantCurrentRankData = nil
    self.lineupAssistantPreviousRankData = nil
    self.lineupAssistantCurrentRankQueryVersion = 0
    self.lineupAssistantPreviousRankQueryVersion = 0
    self.lineupAssistantRankTeamPeriodId = 0
    self.lineupAssistantRankTeamIdSet = {}
    self.lineupAssistantRankTeamsQueryVersion = 0
    self.lineupApplySuccessJump2ArmyIdx = nil
    self.lineupCreateSelfGroupRequestContext = nil
end, __DestroyComp__ = function(self) end, OnReConnectLineupAssistant = function(self)
    self.lineupCreateSelfGroupRequestContext = nil
end, InitLineupAssistantLoginDataEnd = function(self)
    self:Rpc_GetLineupAssistantData()
end, GetLineupAssistantDataMgr = function(self)
    return self.lineupAssistantDataMgr
end, IsLineupAssistantRankFuncOpen = function(self)
    return LineupAssistantHelper:IsLikeRankOpen()
end, CanReceiveLineupAssistantRankReward = function(self)
    return self.lineupAssistantRankRewardCanReceive
end, GetLineupAssistantLikeRankData = function(self, isCurrentPeriod)
    if isCurrentPeriod then
        return self.lineupAssistantCurrentRankData
    end
    return self.lineupAssistantPreviousRankData
end, GetLineupAssistantSelfRank = function(self, rankData)
    if not rankData then
        return 0
    end
    for v_5, v_6 in ipairs(rankData.rankList) do
        if v_6.id == self.avatarId then
            return v_6.index
        end
    end
    return 0
end, IsLineupAssistantTeamInCurrentRank = function(self, teamId)
    return (self:IsLineupAssistantRankFuncOpen() and self.lineupAssistantRankTeamIdSet[teamId] == true)
end, Rpc_GetLineupAssistantData = function(self)
    if not FeatureFuncCheckHelper:IsLineUpFuncOpen() then
        return
    end
    LogMgr:info("Rpc_GetLineupAssistantData")
    self:CallServer("Rpc_GetLineupAssistantData")
end, Rpc_GetLineupAssistantDataResponse = function(self, msgId, sproto)
    LogMgr:print_r("Rpc_GetLineupAssistantDataResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.lineupAssistantDataMgr = LineupAssistantAvatarData.New()
    self.lineupAssistantDataMgr:InitPropFromData(sproto.data)
end, SendLineupAssistantCreateSelfGroupRequest = function(self, requestContext)
    local lineupAIContext = self:GetLineupAIContext()
    if lineupAIContext and requestContext.lineupAIContext ~= lineupAIContext then
        MessageMgr:ShowMessageByName("lineup_ai_busy")
        return false
    end
    self.lineupCreateSelfGroupRequestContext = requestContext
    self:CallServer("Rpc_LineupAssistantCreateSelfGroup", { sourceType = requestContext.sourceType })
    return true
end, Rpc_LineupAssistantCreateSelfGroup = function(self)
    if self.lineupCreateSelfGroupRequestContext then
        MessageMgr:ShowErrorCode(ErrCode.ERR_TOOFAST)
        return false
    end
    LogMgr:info("Rpc_LineupAssistantCreateSelfGroup")
    return self:SendLineupAssistantCreateSelfGroupRequest({})
end, Rpc_LineupAssistantCreateSelfGroupByCopy = function(self, copyTeamInfoList)
    if self.lineupCreateSelfGroupRequestContext then
        MessageMgr:ShowErrorCode(ErrCode.ERR_TOOFAST)
        return false
    end
    LogMgr:info("Rpc_LineupAssistantCreateSelfGroupByCopy")
    return self:SendLineupAssistantCreateSelfGroupRequest({ copyTeamInfoList = copyTeamInfoList })
end, Rpc_LineupAssistantCreateSelfGroupResponse = function(self, msgId, sproto)
    LogMgr:print_r("Rpc_LineupAssistantCreateSelfGroupResponse msgId:%s sproto:%s", msgId, sproto)
    local requestContext = self.lineupCreateSelfGroupRequestContext
    self.lineupCreateSelfGroupRequestContext = nil
    if requestContext and requestContext.lineupAIContext then
        self:OnLineupAIGroupCreated(requestContext.lineupAIContext, sproto)
    else
        local quickSaveLineupTeamInfoList = (requestContext and requestContext.quickSaveLineupTeamInfoList)
        local copyTeamInfoList = (requestContext and requestContext.copyTeamInfoList)
        if sproto.code ~= ErrCode.SUCCESS then
            MessageMgr:ShowErrorCode(sproto.code)
            return
        end
        self.lineupAssistantDataMgr:UpdateGroup(sproto.createType, sproto.index, sproto.groupData)
        GameEvent:Fire(GameEvent.ON_LINEUP_LIST_CHANGE)
        if quickSaveLineupTeamInfoList then
            UIMgr:ShowUI("TeamSocietyUI", function(uiCls)
                uiCls:SetCopyTeamInfoList(quickSaveLineupTeamInfoList)
                GameEvent:Fire(GameEvent.ON_ADD_SELF_GROUP_LINEUP_LIST, sproto)
            end)
        elseif copyTeamInfoList then
            UIMgr:CallUIFuncByNameWhenLoaded("TeamSocietyUI", function(uiCls)
                uiCls:SetCopyTeamInfoList(copyTeamInfoList)
                GameEvent:Fire(GameEvent.ON_ADD_SELF_GROUP_LINEUP_LIST, sproto)
            end)
        else
            GameEvent:Fire(GameEvent.ON_ADD_SELF_GROUP_LINEUP_LIST, sproto)
        end
        return
    end
end, RPC_LineupAssistantApplyBegHelpCode = function(self)
    LogMgr:info("RPC_LineupAssistantApplyBegHelpCode")
    self:CallServer("RPC_LineupAssistantApplyBegHelpCode")
end, RPC_LineupAssistantApplyBegHelpCodeResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPC_LineupAssistantApplyBegHelpCodeResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.lineupAssistantDataMgr:UpdateBegHelpCodeByData(sproto)
    GameEvent:Fire(GameEvent.ON_GET_LINEUP_BE_HELP_CODE)
end, RPC_LineupAssistantCreateHelpGroup = function(self, toAvatarId, beHelpedId, toHostNum)
    LogMgr:info("RPC_LineupAssistantCreateHelpGroup %s %s %s", toAvatarId, beHelpedId, toHostNum)
    self:CallServer("RPC_LineupAssistantCreateHelpGroup", { toAvatarId = toAvatarId, beHelpedId = beHelpedId, toHostNum = toHostNum })
end, RPC_LineupAssistantCreateHelpGroupResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPC_LineupAssistantCreateHelpGroupResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.lineupAssistantDataMgr:UpdateGroup(sproto.createType, sproto.index, sproto.groupData)
    local group = self.lineupAssistantDataMgr:GetGroup(sproto.createType, sproto.index)
    ClientProxy:OpenLineupSetTeamUIByInfo(group)
    GameEvent:Fire(GameEvent.ON_LINEUP_LIST_CHANGE)
end, Rpc_LineupAssistantTryHelpOtherByBegHelpCode = function(self, begHelpCode)
    LogMgr:info("Rpc_LineupAssistantTryHelpOtherByBegHelpCode")
    self:CallServer("Rpc_LineupAssistantTryHelpOtherByBegHelpCode", { begHelpCode = begHelpCode })
end, Rpc_LineupAssistantTryHelpOtherByBegHelpCodeResponse = function(self, msgId, sproto)
    LogMgr:print_r("Rpc_LineupAssistantTryHelpOtherByBegHelpCodeResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.lineupAssistantDataMgr:UpdateGroup(sproto.createType, sproto.index, sproto.groupData)
    GameEvent:Fire(GameEvent.ON_LINEUP_LIST_CHANGE)
end, Rpc_LineupAssistantDelGroup = function(self, createType, index)
    LogMgr:info("Rpc_LineupAssistantDelGroup")
    self:CallServer("Rpc_LineupAssistantDelGroup", { createType = createType, index = index })
end, Rpc_LineupAssistantDelGroupResponse = function(self, msgId, sproto)
    LogMgr:print_r("Rpc_LineupAssistantDelGroupResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.lineupAssistantDataMgr:DelGroup(sproto.createType, sproto.index)
    self:ClearLineupDBData(sproto.createType, sproto.index)
    GameEvent:Fire(GameEvent.ON_LINEUP_LIST_CHANGE)
end, Rpc_LineupAssistantQueryTeamInfo = function(self, teamIdList, type, selectTeamId)
    LogMgr:print_r("Rpc_LineupAssistantQueryTeamInfo %s", teamIdList)
    local _tbl_1 = { teamIdList = teamIdList, type = type, selectTeamId = (selectTeamId or teamIdList[1]) }
    self:CallServer("Rpc_LineupAssistantQueryTeamInfo", _tbl_1)
end, Rpc_LineupAssistantQueryTeamInfoResponse = function(self, msgId, sproto)
    LogMgr:print_r("Rpc_LineupAssistantQueryTeamInfoResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        self.waitingFillLineUpDdetailMailId = {}
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    if not sproto.teamInfoList or #sproto.teamInfoList == 0 then
        if self:ClearQueryNotFindCollectTeam(sproto.type, sproto.notFindTeamIdList) then
            MessageMgr:ShowErrorCode(ErrCode.ERR_LINEUP_QUERY_NOT_FIND_COLLECT)
        else
            MessageMgr:ShowErrorCode(ErrCode.ERR_LINEUP_ASSISTANT_COMMON_EXPIRED)
        end
        return
    end
    local showTeamInfoList = {}
    local notFindTeamIdList = (sproto.notFindTeamIdList or {})
    for v_8, v_9 in ipairs((sproto.teamInfoList or {})) do
        if v_9 and v_9.armyData and v_9.armyData.heroList and 0 < #v_9.armyData.heroList then
            table.insert(showTeamInfoList, v_9)
        else
            table.insert(notFindTeamIdList, v_9._id)
        end
    end
    local isPopClearCollect = self:ClearQueryNotFindCollectTeam(sproto.type, notFindTeamIdList)
    if isPopClearCollect then
        MessageMgr:ShowErrorCode(ErrCode.ERR_LINEUP_QUERY_NOT_FIND_COLLECT)
    end
    if #showTeamInfoList == 0 then
        if not isPopClearCollect then
            MessageMgr:ShowErrorCode(ErrCode.ERR_LINEUP_ASSISTANT_COMMON_EXPIRED)
        end
        return
    end
    self:ReqMailLineUpDetailInfoResponse(showTeamInfoList)
    GameEvent:Fire(GameEvent.ON_GET_LINEUP_QUERY_TEAM_INFO, showTeamInfoList, sproto.type, sproto.selectTeamId)
end, ClearQueryNotFindCollectTeam = function(self, queryType, notFindTeamIdList)
    local needClear = false
    if queryType == CommonConst.LinupQueryTeamType.Collect then
        for v_7, v_8 in ipairs((notFindTeamIdList or {})) do
            needClear = true
            ClientProxy:Rpc_LineupAssistantCollectTeam(v_8, false)
        end
    end
    return needClear
end, Rpc_LineupAssistantCommitGroup = function(self, commitGroupData)
    if self:GetLineupAIContext() then
        MessageMgr:ShowMessageByName("lineup_ai_busy")
        return
    end
    self.lineupManualCommitInProgress = true
    LogMgr:info("Rpc_LineupAssistantCommitGroup")
    LogMgr:print_r("Rpc_LineupAssistantCommitGroup data %s", commitGroupData)
    self:CallServer("Rpc_LineupAssistantCommitGroup", commitGroupData)
end, Rpc_LineupAssistantCommitGroupResponse = function(self, msgId, sproto)
    LogMgr:print_r("Rpc_LineupAssistantCommitGroup msgId:%s sproto:%s", msgId, sproto)
    self.lineupManualCommitInProgress = nil
    if self:OnLineupAISaveCompleted(sproto) then
        return
    end
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    MessageMgr:ShowMessageByName("lineup_data_all_commit")
    self.lineupAssistantDataMgr:UpdateGroup(sproto.createType, sproto.index, sproto.groupData)
    self:ClearLineupDBData(sproto.createType, sproto.index)
    GameEvent:Fire(GameEvent.ON_LINEUP_LIST_CHANGE)
    GameEvent:Fire(GameEvent.ON_LINEUP_TEAM_COMMIT_SUCCESS, sproto)
end, Rpc_LineupAssistantQueryPlayerInfo = function(self, createType, index)
    LogMgr:info("Rpc_LineupAssistantQueryPlayerInfo %s %s", createType, index)
    self:CallServer("Rpc_LineupAssistantQueryPlayerInfo", { createType = createType, index = index })
end, Rpc_LineupAssistantQueryPlayerInfoResponse = function(self, msgId, sproto)
    LogMgr:print_r("Rpc_LineupAssistantQueryPlayerInfoResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
    else
        self.lastQueryLineupPlayerInfoTime = Util.GetCurTimestamp()
        self:RebuildSelfLineupHeroSkillData(sproto.createType, sproto.index, sproto.detailLineupData)
        local lineUpData = self.lineupAssistantDataMgr:GetGroup(sproto.createType, sproto.index)
        ClientProxy:OpenTeamSocietyUIHandle(CommonConst.TeamSocietyPageType.Self)
        UIMgr:ShowUI("TeamSocietySetUI", function(cls)
            cls:SetData(lineUpData)
        end)
        return
    end
end, Rpc_LineupAssistantCollectTeam = function(self, teamId, isCollect)
    LogMgr:info("Rpc_LineupAssistantCollectTeam")
    self:CallServer("Rpc_LineupAssistantCollectTeam", { teamId = teamId, isCollect = isCollect })
end, Rpc_LineupAssistantCollectTeamResponse = function(self, msgId, sproto)
    LogMgr:print_r("Rpc_LineupAssistantCollectTeamResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    if sproto.isCollect then
        self.lineupAssistantDataMgr:CollectTeam(sproto.teamId, sproto.teamSimpleData, "")
    else
        self.lineupAssistantDataMgr:RemoveCollectTeam(sproto.teamId)
    end
    GameEvent:Fire(GameEvent.ON_LINEUP_TEAM_COLLECT_SUCCESS, sproto)
end, Rpc_ApplyTemplateArmyTeam = function(self, armyNum, templateArmyData, upSkillMax, verifiedParams, exchangeUseItem, finalTeamList)
    LogMgr:print_r("Rpc_ApplyTemplateArmyTeam %s", verifiedParams)
    local doFunc = function()
        self.lineupApplySuccessJump2ArmyIdx = armyNum
        self:CallServer("Rpc_ApplyTemplateArmyTeam", { armyNum = armyNum, templateArmyData = templateArmyData, upSkillMax = upSkillMax, verifiedParams = verifiedParams, exchangeUseItem = exchangeUseItem })
    end
    if finalTeamList and next(finalTeamList) then
        self:BattleBond_CheckWillLoseBondAfterOperate(finalTeamList, doFunc, nil, true)
        return
    end
    local armyTeam = ClientProxy:GetArmyTeamByNumber(armyNum)
    if armyTeam then
        local bondData = self:BattleBond_GetBondInfoByArmyTeamId(armyTeam:GetArmyId())
        local applyHeroIdList = {}
        for v_14, v_15 in ipairs((templateArmyData.heroList or {})) do
            table.insert(applyHeroIdList, v_15.heroID)
        end
        if bondData and 0 < bondData.bondId and not (self:BattleBond_CheckMeetBondHeroCondition(bondData.bondId, applyHeroIdList)) then
            MessageMgr:ShowMessageBox(MessageMgr:FormatMessageByName("battle_bond_will_disactive_after_operate"), nil, function()
                doFunc()
                self:BattleBond_SetBondUnread({ [1] = bondData.bondId })
            end, function() end, MessageMgr:FormatMessageByName("common_continue"))
            return
        end
    end
    doFunc()
end, Rpc_ApplyTemplateArmyTeamResponse = function(self, msgId, sproto)
    LogMgr:print_r("Rpc_ApplyTemplateArmyTeamResponse msgId:%s sproto:%s", msgId, sproto)
    MessageMgr:ShowErrorCode(sproto.code)
    local jump2ArmyIdx = self.lineupApplySuccessJump2ArmyIdx
    self.lineupApplySuccessJump2ArmyIdx = nil
    if sproto.code ~= ErrCode.SUCCESS then
    else
        self:RefreshBattleBondReddot()
        local mailUI = UIMgr:GetUIByName("MailUI")
        local isSimpleMode = (mailUI and mailUI:IsShow())
        if isSimpleMode then
            UIMgr:HideUIByLayer(UIDef.EnumUILayer.Pop)
            UIMgr:HideUIByLayer(UIDef.EnumUILayer.Wnd)
            if jump2ArmyIdx then
                UIMgr:ShowUI("TeamAllPreviewUI", function(tiu)
                    tiu:SetNumber(jump2ArmyIdx)
                    tiu:SetBtnSettingIsShow(false)
                end)
            end
        else
            UIMgr:HideUIByLayer(UIDef.EnumUILayer.Pop)
            UIMgr:HideUIByLayer(UIDef.EnumUILayer.Wnd)
            UIMgr:HideUIByLayer(UIDef.EnumUILayer.Normal)
            if jump2ArmyIdx then
                if GVGHelper:IsInGVGMode() then
                    ClientProxy:OpenGVGBattleSetUI(function(cls)
                        cls:SetInitType(CommonConst.GVGBattleSetUIType.TeamInfo, jump2ArmyIdx)
                    end)
                else
                    UIMgr:ShowUI("TeamInfoUI", function(tiu)
                        tiu:SetNumber(jump2ArmyIdx, CommonConst.SkillUsage.Normal)
                    end)
                end
                UIMgr:ShowUI("TeamAllPreviewUI", function(tiu)
                    tiu:SetNumber(jump2ArmyIdx)
                    tiu:SetBtnSettingIsShow(false)
                end)
            end
        end
        GameEvent:Fire(GameEvent.ON_LINEUP_HERO_APPLY_SUCCESS)
        return
    end
end, Rpc_LineupAssistantLikeOperate = function(self, teamId, isLike)
    LogMgr:info("Rpc_LineupAssistantLikeOperate")
    self:CallServer("Rpc_LineupAssistantLikeOperate", { teamId = teamId, isLike = isLike })
end, Rpc_LineupAssistantLikeOperateResponse = function(self, msgId, sproto)
    LogMgr:print_r("Rpc_LineupAssistantLikeOperateResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    if sproto.isLike then
        self.lineupAssistantDataMgr:LikeTeam(sproto.teamId)
    else
        self.lineupAssistantDataMgr:RemoveLikeTeam(sproto.teamId)
    end
    GameEvent:Fire(GameEvent.ON_LINEUP_TEAM_LIKE_SUCCESS, sproto)
end, QueryLineupAssistantLikeRank = function(self, isCurrentPeriod, callback)
    local queryVersion = nil
    if isCurrentPeriod then
        self.lineupAssistantCurrentRankQueryVersion = (self.lineupAssistantCurrentRankQueryVersion + 1)
        queryVersion = self.lineupAssistantCurrentRankQueryVersion
    else
        self.lineupAssistantPreviousRankQueryVersion = (self.lineupAssistantPreviousRankQueryVersion + 1)
        queryVersion = self.lineupAssistantPreviousRankQueryVersion
    end
    local postData = { avatarId = self.avatarId, isCurrentPeriod = isCurrentPeriod }
    self:SendMicoServiceWebRequest(LineupAssistantRankQueryUrl, postData, function(data)
        local currentVersion = (isCurrentPeriod and self.lineupAssistantCurrentRankQueryVersion or self.lineupAssistantPreviousRankQueryVersion)
        local isLatestQuery = queryVersion == currentVersion
        if isCurrentPeriod and not isLatestQuery then
            return
        end
        if not data then
            if callback then
                callback(nil, self:GetLineupAssistantLikeRankData(isCurrentPeriod))
            end
            return
        end
        if data.code ~= "SUCCESS" then
            local isNotSettled = data.code == LineupAssistantRankNotSettledCode
            local cachedRankData = self:GetLineupAssistantLikeRankData(isCurrentPeriod)
            if isNotSettled then
                MessageMgr:ShowMessageByName("season_reward_result_not_settled")
            end
            if isNotSettled then
                cachedRankData = nil
                if isLatestQuery then
                    self:UpdateLineupAssistantLikeRankEmptyState(isCurrentPeriod)
                end
            end
            if callback then
                callback(nil, cachedRankData)
            end
            return
        end
        local sourceRankData = data.rankData
        local rankList = {}
        for v_8, v_9 in ipairs((sourceRankData and sourceRankData.rankList or {})) do
            table.insert(rankList, { id = v_9.avatarId, score = v_9.score, submitCount = v_9.totalCommitGroupNum, likeCount = v_9.score, index = v_9.rank, rankType = CommonConst.RankType.TeamSocietyPlayer })
        end
        local rankData = {}
        rankData.periodId = (sourceRankData and sourceRankData.periodId or data.periodId)
        rankData.isFinal = (sourceRankData and sourceRankData.isFinal or false)
        rankData.rankList = rankList
        if isCurrentPeriod then
            self.lineupAssistantCurrentRankData = rankData
            if self.lineupAssistantRankTeamPeriodId ~= rankData.periodId then
                self.lineupAssistantRankTeamPeriodId = rankData.periodId
                self.lineupAssistantRankTeamIdSet = {}
                GameEvent:Fire(GameEvent.ON_LINEUP_ASSISTANT_RANK_TEAMS_UPDATE)
                self:QueryLineupAssistantRankTeams()
                self:Rpc_NotifyLineupAssistantRankRewardState()
            end
            GameEvent:Fire(GameEvent.ON_UPDATE_RANK_LIST, { index = 0, isCurrentPeriod = true, type = CommonConst.RankType.TeamSocietyPlayer, list = rankList })
        elseif isLatestQuery then
            self.lineupAssistantPreviousRankData = rankData
            GameEvent:Fire(GameEvent.ON_LINEUP_ASSISTANT_PREVIOUS_RANK_UPDATE)
        end
        if callback then
            callback(rankData)
        end
    end)
end, UpdateLineupAssistantLikeRankEmptyState = function(self, isCurrentPeriod)
    local rankData = { isFinal = false, periodId = 0, rankList = {} }
    if isCurrentPeriod then
        self.lineupAssistantCurrentRankData = rankData
        GameEvent:Fire(GameEvent.ON_UPDATE_RANK_LIST, { index = 0, isCurrentPeriod = true, type = CommonConst.RankType.TeamSocietyPlayer, list = rankData.rankList })
        return
    end
    self.lineupAssistantPreviousRankData = rankData
    GameEvent:Fire(GameEvent.ON_LINEUP_ASSISTANT_PREVIOUS_RANK_UPDATE)
end, QueryLineupAssistantRankTeams = function(self)
    self.lineupAssistantRankTeamsQueryVersion = (self.lineupAssistantRankTeamsQueryVersion + 1)
    local queryVersion = self.lineupAssistantRankTeamsQueryVersion
    self:SendMicoServiceWebRequest(LineupAssistantRankTeamsQueryUrl, { avatarId = self.avatarId }, function(data)
        if queryVersion ~= self.lineupAssistantRankTeamsQueryVersion then
            return
        end
        if not data then
            LogMgr:error("QueryLineupAssistantRankTeams request failed")
            return
        end
        if data.code ~= "SUCCESS" then
            LogMgr:error("QueryLineupAssistantRankTeams failed, code:%s", data.code)
            return
        end
        local teamIdSet = {}
        for v_5, v_6 in ipairs(data.teamIdList) do
            teamIdSet[v_6] = true
        end
        self.lineupAssistantRankTeamIdSet = teamIdSet
        GameEvent:Fire(GameEvent.ON_LINEUP_ASSISTANT_RANK_TEAMS_UPDATE)
    end)
end, Rpc_NotifyLineupAssistantRankRewardState = function(self)
    if not FeatureFuncCheckHelper:IsLineUpFuncOpen(false) then
        ClientRedDotMgr:SetValueBool("teamSocietyPlayerRankReward", nil, false)
        return
    end
    self:CallServer("Rpc_NotifyLineupAssistantRankRewardState")
end, Rpc_NotifyLineupAssistantRankRewardStateResponse = function(self, msgId, sproto)
    LogMgr:print_r("Rpc_NotifyLineupAssistantRankRewardStateResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        return
    end
    self:UpdateLineupAssistantRankRewardState(sproto.canReceive)
end, UpdateLineupAssistantRankRewardState = function(self, canReceive)
    self.lineupAssistantRankRewardCanReceive = canReceive
    self:RefreshLineupAssistantRankRewardRedDot()
    GameEvent:Fire(GameEvent.ON_LINEUP_ASSISTANT_RANK_REWARD_STATE_UPDATE)
end, RefreshLineupAssistantRankRewardRedDot = function(self)
    if not self:IsLineupAssistantRankFuncOpen() then
        ClientRedDotMgr:SetValueBool("teamSocietyPlayerRankReward", nil, false)
        return
    end
    if self.lineupAssistantRankRewardCanReceive == nil then
        return
    end
    if self.lineupAssistantRankRewardCanReceive then
        local canShow = (not GVGHelper:IsInGVGMode() and (FeatureFuncCheckHelper:IsLineUpFuncOpen(false) and self:LineupAssistantFuncIsOpen()))
    end
    ClientRedDotMgr:SetValueBool("teamSocietyPlayerRankReward", nil, self.lineupAssistantRankRewardCanReceive)
end, Rpc_LineupAssistantReceiveRankReward = function(self)
    if self.lineupAssistantRankRewardCanReceive ~= true then
        return
    end
    self:CallServer("Rpc_LineupAssistantReceiveRankReward")
end, Rpc_LineupAssistantReceiveRankRewardResponse = function(self, msgId, sproto)
    LogMgr:print_r("Rpc_LineupAssistantReceiveRankRewardResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self:UpdateLineupAssistantRankRewardState(false)
end, Rpc_LineupAssistantModifyCollectTeamInfo = function(self, teamId, customName)
    LogMgr:info("Rpc_LineupAssistantModifyCollectTeamInfo")
    self:CallServer("Rpc_LineupAssistantModifyCollectTeamInfo", { teamId = teamId, customName = customName })
end, Rpc_LineupAssistantModifyCollectTeamInfoResponse = function(self, msgId, sproto)
    LogMgr:print_r("Rpc_LineupAssistantModifyCollectTeamInfoResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.lineupAssistantDataMgr:ModifyCollectTeamInfo(sproto.teamId, sproto.customName)
    GameEvent:Fire(GameEvent.ON_LINEUP_TEAM_MODIFY_CUSTOM_NAME, sproto)
end, Rpc_NotifyClientLineupAssistantGroupDataResponse = function(self, msgId, sproto)
    LogMgr:print_r("Rpc_NotifyClientLineupAssistantGroupDataResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    if self.lineupAssistantDataMgr then
        self.lineupAssistantDataMgr:UpdateGroup(sproto.createType, sproto.index, sproto.groupData)
        GameEvent:Fire(GameEvent.ON_LINEUP_LIST_CHANGE)
    else
        self:Rpc_GetLineupAssistantData()
    end
end, RPCStartUploadLineupTeamDataOneByOne = function(self, commitTeamDatas)
    local context = self:GetLineupAIContext()
    if context then
        local first = commitTeamDatas[1]
        if context.phase ~= "uploading" or first.index ~= context.index or first.createType ~= context.createType then
            MessageMgr:ShowMessageByName("lineup_ai_busy")
            return
        end
    else
        self.lineupManualCommitInProgress = true
    end
    local haveLeftData = #self.uploadLineupTeamGroupInfo
    for v_7, v_8 in ipairs((commitTeamDatas or {})) do
        table.insert(self.uploadLineupTeamGroupInfo, v_8)
    end
    if haveLeftData == 0 and self.uploadLineupTeamGroupInfo[1] then
        self:Rpc_LineupAssistantCommitGroupUploadTeamData(self.uploadLineupTeamGroupInfo[1])
    end
end, Rpc_LineupAssistantCommitGroupUploadTeamData = function(self, data)
    LogMgr:info("Rpc_LineupAssistantCommitGroupUploadTeamData")
    self:CallServer("Rpc_LineupAssistantCommitGroupUploadTeamData", data)
end, Rpc_LineupAssistantCommitGroupUploadTeamDataResponse = function(self, msgId, sproto)
    LogMgr:print_r("Rpc_LineupAssistantCommitGroupUploadTeamDataResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        self.lineupManualCommitInProgress = nil
        local context = self:GetLineupAIContext()
        local failedUpload = sproto
        if (sproto.index or 0) == 0 and (sproto.createType and sproto.createType == 0 or not sproto.createType and 0 == 0) then
            failedUpload = self.uploadLineupTeamGroupInfo[1]
        end
        if context and context.phase == "uploading" and failedUpload and context.index == failedUpload.index and context.createType == failedUpload.createType then
            self.uploadLineupTeamGroupInfo = {}
            self:FinishLineupAIRequest("lineup_ai_failed", "game_upload_code=" .. tostring(sproto.code))
            return
        end
        MessageMgr:ShowErrorCode(sproto.code)
        self.uploadLineupTeamGroupInfo = {}
        return
    end
    if 0 < #self.uploadLineupTeamGroupInfo then
        table.remove(self.uploadLineupTeamGroupInfo, 1)
        if self.uploadLineupTeamGroupInfo[1] then
            self:Rpc_LineupAssistantCommitGroupUploadTeamData(self.uploadLineupTeamGroupInfo[1])
        end
    end
end, Rpc_SetLineupAssistantIsShow = function(self, createType, index)
    LogMgr:info("Rpc_SetLineupAssistantIsShow")
    self:CallServer("Rpc_SetLineupAssistantIsShow", { createType = createType, index = index })
end, Rpc_SetLineupAssistantIsShowResponse = function(self, msgId, sproto)
    LogMgr:print_r("Rpc_SetLineupAssistantIsShowResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    local group = self.lineupAssistantDataMgr:GetGroup(sproto.createType, sproto.index)
    group:SetCreateToIsShow(true)
end, Rpc_LineupAssistantClearInvalidGroup = function(self, groupType)
    LogMgr:info("Rpc_LineupAssistantClearInvalidGroup")
    self:CallServer("Rpc_LineupAssistantClearInvalidGroup", { groupType = groupType })
end, Rpc_LineupAssistantClearInvalidGroupResponse = function(self, msgId, sproto)
    LogMgr:print_r("Rpc_LineupAssistantClearInvalidGroupResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.lineupAssistantDataMgr:RemoveGroupByIndexList(sproto.groupType, sproto.removeIndexList)
    GameEvent:Fire(GameEvent.ON_LINEUP_LIST_CHANGE)
end, GetLineUpClientDataInDB = function(self, getType, createType, index)
    local tableName = LineUpDbTableName[getType] .. createType
    if MINIGAME or NslgDBMgr:IsNilDB() then
        local saveTable = UserData:GetPlayerTable(tableName, {})
        local saveData = saveTable[index]
        return (saveData and saveData.data or nil)
    else
        local q1 = NslgDBMgr:EQQueryFunc(NslgDBMgr:GetMyAvatarIdKey(), ClientProxy.avatarId)
        local q2 = NslgDBMgr:EQQueryFunc("index", tostring(index))
        local q3 = NslgDBMgr:AndQueryFunc(q1, q2)
        local ret = NslgDBMgr:GetDataFuncByQuery(tableName, 1, q3)
        return (ret and ret[1] or nil)
    end
end, CheckLineUpDataInDB = function(self, createType, index)
    return self:GetLineUpClientDataInDB(LineUPGetType.hero, createType, index) and self:GetLineUpClientDataInDB(LineUPGetType.skill, createType, index)
end, SaveLineupDataInDB = function(self, tableName, index, data)
    if MINIGAME or NslgDBMgr:IsNilDB() then
        local saveTable = UserData:GetPlayerTable(tableName, {})
        local saveData = { lastTime = Util.GetCurTimestamp(), data = data }
        if saveTable[index] then
            saveTable[index] = saveData
        else
            local saveLimit = tonumber(game_config_common_config.minigame_lienup_type_save_num.content)
            if saveLimit <= table.Length(saveTable) then
                local minTime = nil
                local minIndex = -1
                for v_12, v_13 in pairs(saveTable) do
                    if not minTime or v_13.lastTime < minTime then
                        minIndex = v_12
                        minTime = v_13.lastTime
                    end
                end
                saveTable[minIndex] = nil
            end
            saveTable[index] = saveData
        end
        UserData:SetPlayerTable(tableName, saveTable)
    else
        NslgDBMgr:EnsureIndex(tableName, "index", false)
        local query = NslgDBMgr:GetQueryByCondition(ClientProxy.avatarId, "index", index, CommonConst.DBQueryType.Ascending)
        NslgDBMgr:UpdateOtherInsertDataByCond(tableName, query, ClientProxy.avatarId, data)
    end
end, SaveLineupHerosObjByGroupIdx = function(self)
    if self.curLineUpHeroObj == nil then
        return
    end
    local createType = self.curLineUpHeroObj.createType
    local index = self.curLineUpHeroObj.index
    local tableName = LineUpDbTableName[LineUPGetType.hero] .. createType
    local data = { createType = createType, index = index, heroList = {} }
    for v_8, v_9 in ipairs((self.curLineUpHeroObj.heroList or {})) do
        table.insert(data.heroList, v_9:WriteShareData())
    end
    self:SaveLineupDataInDB(tableName, index, data)
end, SaveLineupSkillsObjByGroupIdx = function(self)
    if self.curLineUpSkillObj == nil then
        return
    end
    local createType = self.curLineUpSkillObj.createType
    local index = self.curLineUpSkillObj.index
    local tableName = LineUpDbTableName[LineUPGetType.skill] .. createType
    local data = { createType = createType, index = index, skillList = {} }
    for v_8, v_9 in ipairs((self.curLineUpSkillObj.skillList or {})) do
        table.insert(data.skillList, v_9:WriteShareData())
    end
    self:SaveLineupDataInDB(tableName, index, data)
end, SaveLineUpTeamGroupByNumber = function(self)
    if self.curLineUpGroupObj == nil then
        return
    end
    local createType = self.curLineUpGroupObj.createType
    local index = self.curLineUpGroupObj.index
    local tableName = LineUpDbTableName[LineUPGetType.group] .. createType
    local data = self.curLineUpGroupObj:WriteClientSaveData()
    self:SaveLineupDataInDB(tableName, index, data)
end, GetLineupTeamByNumber = function(self, number)
    if self.curLineUpGroupObj == nil then
        return nil
    end
    local teamInfo = self.curLineUpGroupObj:GetTeamInfo()
    for v_6, v_7 in pairs(teamInfo) do
        if v_7:GetNumber() == number then
            return v_7
        end
    end
    return nil
end, GetShareLineupTeamByHeroID = function(self, heroID)
    if self.curLineUpGroupObj == nil then
        return nil
    end
    local teamInfo = self.curLineUpGroupObj:GetTeamInfo()
    for v_6, v_7 in pairs(teamInfo) do
        if v_7:CheckHeroUsed(heroID) then
            return v_7
        end
    end
    return nil
end, GetShareLineUpHeroByHeroID = function(self, heroID)
    if self.curLineUpHeroObj == nil then
        return nil
    end
    local heroList = self.curLineUpHeroObj.heroList
    for v_6, v_7 in pairs(heroList) do
        if v_7:GetHeroId() == heroID then
            return v_7
        end
    end
    return nil
end, GetCurLineupAssistantGroupData = function(self)
    if not self.lineupAssistantDataMgr then
        return
    end
    local groupObj = self:GetLineUpGroupObj()
    if not groupObj then
        return
    end
    return self.lineupAssistantDataMgr:GetGroup(self.curLineUpGroupObj.createType, self.curLineUpGroupObj.index)
end, GetCurLineupAssistantSeason = function(self)
    local assistantGroupData = self:GetCurLineupAssistantGroupData()
    if not assistantGroupData then
        return LineupAssistantHelper.DefaultSeasonId
    end
    return assistantGroupData:GetGroupSeasonId()
end, GetLineUpGroupObj = function(self)
    return self.curLineUpGroupObj
end, GetLineUpHeroObjList = function(self)
    return (self.curLineUpHeroObj and self.curLineUpHeroObj.heroList or nil)
end, GetLineUpSkillObjList = function(self)
    return (self.curLineUpSkillObj and self.curLineUpSkillObj.skillList or nil)
end, GetLineUpHeroObjTb = function(self)
    local heroObjTb = {}
    for v_5, v_6 in ipairs((self:GetLineUpHeroObjList() or {})) do
        heroObjTb[v_6:GetHeroId()] = v_6
    end
    return heroObjTb
end, GetLineUpSkillObjTb = function(self)
    local skillObjTb = {}
    for v_5, v_6 in ipairs((self:GetLineUpSkillObjList() or {})) do
        skillObjTb[v_6.skillId] = v_6
    end
    return skillObjTb
end, SaveLineUpAllData = function(self)
    self:SaveLineupHerosObjByGroupIdx()
    self:SaveLineupSkillsObjByGroupIdx()
    self:SaveLineUpTeamGroupByNumber()
end, InstallLineUpHeroSkill = function(self, hero, position, skill)
    local skillMark = skill:GetExclusionMark()
    for v_8, v_9 in pairs((hero:GetSkillList() or {})) do
        if v_9:GetID() ~= skill:GetID() then
            if v_9:GetExclusionMark() == skillMark then
                MessageMgr:ShowErrorCode(ErrCode.COPY_SKILL_CAN_NOT_INSTALL_HERO)
                return
            end
            if skill:GetSpecialSkillType() == CommonConst.SpecialSkillType.Remould and skill:GetSpecialSkillType() == v_9:GetSpecialSkillType() then
                MessageMgr:ShowErrorCode(ErrCode.MUTEXLOCK_SKILL)
                return
            end
        end
    end
    local armyTeam = self:GetShareLineupTeamByHeroID(hero:GetHeroId())
    for v_9, v_10 in pairs((armyTeam and armyTeam:GetHeroList() or {})) do
        for v_14, v_15 in pairs((v_10:GetSkillList() or {})) do
            if v_15:GetID() ~= skill:GetID() then
                if v_15:GetExclusionMark() == skillMark then
                    MessageMgr:ShowErrorCode(ErrCode.COPY_SKILL_CAN_NOT_INSTALL_ARMY)
                    return
                end
                if skill:GetSpecialSkillType() == CommonConst.SpecialSkillType.Remould and skill:GetSpecialSkillType() == v_15:GetSpecialSkillType() then
                    MessageMgr:ShowErrorCode(ErrCode.MUTEXLOCK_SKILL)
                    return
                end
            end
        end
    end
    local skillUseList = skill:GetUserList()
    local useHeroId = (skillUseList and skillUseList[1] or 0)
    local curUseHero = self:GetShareLineUpHeroByHeroID(useHeroId)
    if curUseHero then
        local skillPos = curUseHero:GetSkillPosById(skill:GetID())
        self:UnInstallLineUpHeroSkill(curUseHero, skillPos)
    end
    hero:AddSkill(skill, position)
    skill:AddUserList(hero:GetHeroId())
    GameEvent:Fire(GameEvent.ON_LINEUP_HERO_CHANGE, hero:GetHeroId())
end, UnInstallLineUpHeroSkill = function(self, hero, position)
    local skill = hero:GetHeroSkillByPos(position)
    hero:DelHeroSkillByPos(position)
    skill:DelUserByHeroUniqueID(hero:GetHeroId())
    GameEvent:Fire(GameEvent.ON_LINEUP_HERO_CHANGE, hero:GetHeroId())
end, IsLineupTeamBeCollected = function(self, teamId)
    local collectGroup = self.lineupAssistantDataMgr:GetCollectGroup()
    return collectGroup and collectGroup[teamId]
end, IsLineupTeamBeLiked = function(self, teamId)
    return self.lineupAssistantDataMgr:IsLikeTeam(teamId)
end, LineupExchangeTeamHeroByTeamIndex = function(self, moveTeamNumber, moveIndex, targetArmyNumber, index)
    local armyTeam = self:GetLineupTeamByNumber(moveTeamNumber)
    if armyTeam then
        local hero = armyTeam:GetHeroByIndex(moveIndex)
        if hero then
            self:LineupExchangeTeamHero(hero:GetHeroId(), targetArmyNumber, index)
        end
    end
end, LineupExchangeTeamHero = function(self, heroId, targetArmyNumber, index)
    local hero = self:GetShareLineUpHeroByHeroID(heroId)
    if hero then
        local armyTeam = self:GetLineupTeamByNumber(targetArmyNumber)
        local dragHeroTeam = self:GetShareLineupTeamByHeroID(heroId)
        local dragHeroIndex = hero:GetIndex()
        local haveOverObj = false
        local overHeroObj = armyTeam:GetHeroByIndex(index)
        haveOverObj = overHeroObj ~= nil
        if haveOverObj and heroId == overHeroObj:GetHeroId() then
            return
        end
        if not dragHeroTeam or dragHeroTeam:GetNumber() ~= armyTeam:GetNumber() then
            local skillMark = {}
            local specialSkillNumMap = {}
            for v_15, v_16 in pairs(hero:GetSkillList()) do
                skillMark[v_16:GetExclusionMark()] = true
                if v_16:IsSpecialSkill() then
                    specialSkillNumMap[v_16:GetSpecialSkillType()] = ((specialSkillNumMap[v_16:GetSpecialSkillType()] or 0) + 1)
                end
            end
            for v_15, v_16 in pairs(armyTeam:GetHeroList()) do
                if v_16:GetIndex() ~= index then
                    if v_16:GetMark() == hero:GetMark() then
                        MessageMgr:ShowMessageByName("hero_story_name_hero_limit")
                        return
                    end
                    for v_20, v_21 in pairs(v_16:GetSkillList()) do
                        if skillMark[v_21:GetExclusionMark()] then
                            MessageMgr:ShowErrorCode(ErrCode.COPY_SKILL_CAN_NOT_INSTALL_ARMY)
                            return
                        end
                        if v_21:IsSpecialSkill() then
                            local specialSkillType = v_21:GetSpecialSkillType()
                            if specialSkillType == CommonConst.SpecialSkillType.Remould and specialSkillNumMap[specialSkillType] then
                                MessageMgr:ShowErrorCode(ErrCode.MUTEXLOCK_SKILL)
                                return
                            end
                        end
                    end
                end
            end
        end
        if overHeroObj and dragHeroTeam and dragHeroTeam:GetNumber() ~= armyTeam:GetNumber() then
            local overSkillMark = {}
            local specialSkillNumMap = {}
            for v_15, v_16 in pairs(overHeroObj:GetSkillList()) do
                overSkillMark[v_16:GetExclusionMark()] = true
                if v_16:IsSpecialSkill() then
                    specialSkillNumMap[v_16:GetSpecialSkillType()] = ((specialSkillNumMap[v_16:GetSpecialSkillType()] or 0) + 1)
                end
            end
            for v_15, v_16 in pairs(dragHeroTeam:GetHeroList()) do
                if v_16:GetIndex() ~= dragHeroIndex then
                    if v_16:GetMark() == overHeroObj:GetMark() then
                        MessageMgr:ShowMessageByName("hero_story_name_hero_limit")
                        return
                    end
                    for v_20, v_21 in pairs(v_16:GetSkillList()) do
                        if overSkillMark[v_21:GetExclusionMark()] then
                            MessageMgr:ShowErrorCode(ErrCode.COPY_SKILL_CAN_NOT_INSTALL_ARMY)
                            return
                        end
                        if v_21:IsSpecialSkill() then
                            local specialSkillType = v_21:GetSpecialSkillType()
                            if specialSkillType == CommonConst.SpecialSkillType.Remould and specialSkillNumMap[specialSkillType] then
                                MessageMgr:ShowErrorCode(ErrCode.MUTEXLOCK_SKILL)
                                return
                            end
                        end
                    end
                end
            end
        end
        if dragHeroTeam ~= armyTeam then
            if HeroHelper:CheckTeamAndHeroMutuallyExclusiveAndShowBox(targetArmyNumber, heroId, index, armyTeam) then
                return
            end
            if overHeroObj and dragHeroTeam and HeroHelper:CheckTeamAndHeroMutuallyExclusiveAndShowBox(dragHeroTeam:GetNumber(), overHeroObj:GetHeroId(), dragHeroIndex, dragHeroTeam) then
                return
            end
        end
        local isInArmy = self:LineupExpelTeamHeroByHeroId(heroId, true)
        if not isInArmy then
            HeroHelper:PlayHeroAddTeamVO(heroId)
        end
        if haveOverObj then
            self:LineupExpelTeamHeroByHeroId(overHeroObj:GetHeroId(), true)
        end
        armyTeam:AddHero(index, hero)
        if dragHeroTeam and 0 < dragHeroIndex and haveOverObj then
            dragHeroTeam:AddHero(dragHeroIndex, overHeroObj)
        end
    end
end, LineupExpelTeamHeroByHeroId = function(self, heroId)
    local armyTeam = self:GetShareLineupTeamByHeroID(heroId)
    local heroList = (armyTeam and armyTeam.heroList or {})
    for v_7, v_8 in pairs((heroList or {})) do
        if v_8:GetHeroId() == heroId then
            armyTeam:ExpelHero(v_8:GetIndex())
            return true
        end
    end
    return false
end, CheckLineupAssistantSkillCanSelect = function(self, skill)
    local skillCfg = skills_skills[skill.skillId]
    local isSpecialType = (skillCfg.special_type and skillCfg.special_type ~= CommonConst.SpecialSkillType.None and skillCfg.special_type ~= CommonConst.SpecialSkillType.Remould)
    if skillCfg.quality ~= CommonConst.SkillQuality.B then
        if not skill.CheckSkillStateNormal or skill:CheckSkillStateNormal() then
        end
    else
        return false
    end
    return skillCfg.quality
end, RebuildSelfLineupHeroSkillData = function(self, createType, index, detailLineupData)
    local heroInfoList = {}
    local heroInfoTb = {}
    local skillInfoList = {}
    local skillInfoTb = {}
    local needHeroInfoNum = 0
    local needSkillInfoNum = 0
    if createType == LineupAssistantHelper.GroupType.SelfType then
        for v_13, v_14 in pairs(ClientProxy:GetAllLegalHero(true)) do
            local heroCfg = heros_heros[v_14:GetHeroId()]
            if heroCfg.quality ~= CommonConst.HeroQuality.C and heroCfg.quality ~= CommonConst.HeroQuality.B and heroCfg.is_custom ~= 1 and v_14:IsInTargetState(CommonConst.HeroState.Invalid) == false and not v_14:IsInTargetState(CommonConst.HeroState.TimeLimit) then
                table.insert(heroInfoList, { heroID = v_14:GetHeroId(), level = CommonConst.HeroMaxLevel, evolutionLevel = v_14:GetEvolutionLevel(), armsAdvancedId = ArmsAdvancedHelper:GetBaseArmyIdByHeroId(v_14:GetHeroId()), heroSkinInfo = v_14:GetHeroSkinInfo(), enlighten = v_14.enlighten })
                needHeroInfoNum = (needHeroInfoNum + 1)
                heroInfoTb[v_14:GetHeroId()] = needHeroInfoNum
            end
        end
        for v_13, v_14 in pairs(ClientProxy.avatarSkillsList) do
            if self:CheckLineupAssistantSkillCanSelect(v_14) then
                table.insert(skillInfoList, { skillId = v_14.skillId, level = CommonConst.SkillMaxLevel, orderLevel = v_14.orderLevel })
                needSkillInfoNum = (needSkillInfoNum + 1)
                skillInfoTb[v_14.skillId] = needSkillInfoNum
            end
        end
    else
        heroInfoList = detailLineupData.heroInfoList
        for v_13, v_14 in pairs(heroInfoList) do
            v_14.armsAdvancedId = ArmsAdvancedHelper:GetBaseArmyIdByHeroId(v_14.heroID)
            needHeroInfoNum = (needHeroInfoNum + 1)
            heroInfoTb[v_14.heroID] = needHeroInfoNum
        end
        for v_13, v_14 in ipairs(detailLineupData.skillInfoList) do
            if self:CheckLineupAssistantSkillCanSelect(v_14) then
                table.insert(skillInfoList, v_14)
                needSkillInfoNum = (needSkillInfoNum + 1)
                skillInfoTb[v_14.skillId] = needSkillInfoNum
            end
        end
    end
    self.curLineUpSkillObj = { createType = createType, index = index, skillList = {} }
    local skillList = self.curLineUpSkillObj.skillList
    local dbSkillData = self:GetLineUpClientDataInDB(LineUPGetType.skill, createType, index)
    local dbSkillList = (dbSkillData and dbSkillData.skillList or {})
    local dbSkillTb = {}
    for v_17, v_18 in ipairs(dbSkillList) do
        dbSkillTb[v_18.skillId] = v_17
    end
    for v_17, v_18 in ipairs((skillInfoList or {})) do
        local skillId = v_18.skillId
        if dbSkillTb[skillId] then
            local dbOneSkillData = dbSkillList[dbSkillTb[skillId]]
            local thisSkillData = skillInfoList[skillInfoTb[skillId]]
            dbOneSkillData.orderLevel = thisSkillData.orderLevel
            dbOneSkillData.level = CommonConst.SkillMaxLevel
            if dbOneSkillData.userList then
                for i_25 = #dbOneSkillData.userList, 1, -1 do
                    local userListHeroId = dbOneSkillData.userList[i_25]
                    if not heroInfoTb[userListHeroId] then
                        table.remove(dbOneSkillData.userList, i_25)
                    end
                end
            end
            table.insert(skillList, SkillObj.New(dbSkillList[dbSkillTb[skillId]]))
        else
            v_18.level = CommonConst.SkillMaxLevel
            table.insert(skillList, SkillObj.New(v_18))
        end
    end
    self.curLineUpHeroObj = { createType = createType, index = index, heroList = {} }
    local heroList = self.curLineUpHeroObj.heroList
    local dbHeroData = self:GetLineUpClientDataInDB(LineUPGetType.hero, createType, index)
    local dbHeroList = (dbHeroData and dbHeroData.heroList or {})
    local dbHeroTb = {}
    for v_21, v_22 in ipairs(dbHeroList) do
        dbHeroTb[v_22.heroID] = v_21
    end
    local lineUpSkillObjTb = self:GetLineUpSkillObjTb()
    for v_22, v_23 in ipairs((heroInfoList or {})) do
        local heroID = v_23.heroID
        if dbHeroTb[heroID] then
            local dbOneHeroData = dbHeroList[dbHeroTb[heroID]]
            local thisHeroData = heroInfoList[heroInfoTb[heroID]]
            dbOneHeroData.level = CommonConst.HeroMaxLevel
            dbOneHeroData.evolutionLevel = thisHeroData.evolutionLevel
            dbOneHeroData.heroSkinInfo = thisHeroData.heroSkinInfo
            dbOneHeroData.enlighten = thisHeroData.enlighten
            local heroObj = ShareHeroObj.New(dbOneHeroData)
            local defaultSkill = heroObj:GetHeroSkillByPos(1)
            if defaultSkill then
                defaultSkill:SetLevel(CommonConst.SkillMaxLevel)
            end
            heroObj:ResetHeroBySkillObjTb(lineUpSkillObjTb)
            table.insert(heroList, heroObj)
        else
            v_23.level = CommonConst.HeroMaxLevel
            local shareHeroObj = ShareHeroObj.New(v_23)
            local initSkill = shareHeroObj:GetHeroSkillByPos(1)
            initSkill.level = CommonConst.SkillMaxLevel
            table.insert(heroList, shareHeroObj)
        end
    end
    local haveNotOwnHero = false
    local dbGroupData = self:GetLineUpClientDataInDB(LineUPGetType.group, createType, index)
    local lineUpData = { createType = createType, index = index }
    if dbGroupData then
        self.curLineUpGroupObj = ShareArmyTeamGroup.New(dbGroupData)
        haveNotOwnHero = self.curLineUpGroupObj:ResetArmyHeroByHeroObjTb(self:GetLineUpHeroObjTb())
    else
        self.curLineUpGroupObj = ShareArmyTeamGroup.New(lineUpData)
    end
    if haveNotOwnHero then
        MessageMgr:ShowMessageByName("lineup_config_team_hero_not_exist")
    end
    self:SaveLineUpAllData()
end, CopyAndRebuildMyLineupTeamData = function(self, createType, index, copyTeamInfoList, isCreateNew)
    if copyTeamInfoList == nil then
        return
    end
    local copyHeroDic = {}
    local copySkillDic = {}
    for v_10, v_11 in pairs(copyTeamInfoList) do
        local armyData = v_11.armyData
        for v_16, v_17 in pairs(armyData.heroList) do
            local shareHeroObj = ShareHeroObj.New(v_17)
            copyHeroDic[shareHeroObj:GetHeroId()] = shareHeroObj
            for i_22 = 2, 3 do
                local skill = shareHeroObj:GetHeroSkillByPos(i_22)
                if skill then
                    local skillCfg = skills_skills[skill.skillId]
                    if skillCfg and skillCfg.special_type == CommonConst.SpecialSkillType.Fate then
                        shareHeroObj:DelHeroSkillByPos(i_22)
                    else
                        if not ClientProxy:GetAvatarSkillBySkillID(skill.skillId) then
                            shareHeroObj:DelHeroSkillByPos(i_22)
                        else
                            skill:AddUserList(shareHeroObj:GetHeroId())
                            copySkillDic[skill:GetID()] = skill
                        end
                    end
                end
            end
        end
    end
    local heroInfoList = {}
    local skillInfoList = {}
    for v_12, v_13 in pairs(ClientProxy:GetAllLegalHero(true)) do
        local heroCfg = heros_heros[v_13:GetHeroId()]
        if heroCfg.quality ~= CommonConst.HeroQuality.C and heroCfg.quality ~= CommonConst.HeroQuality.B then
            table.insert(heroInfoList, { heroID = v_13:GetHeroId(), level = CommonConst.HeroMaxLevel, evolutionLevel = v_13:GetEvolutionLevel(), armsAdvancedId = v_13:GetArmsAdvancedId(), heroSkinInfo = v_13:GetHeroSkinInfo(), enlighten = v_13.enlighten })
        end
    end
    for v_12, v_13 in pairs(ClientProxy.avatarSkillsList) do
        local skillCfg = skills_skills[v_13.skillId]
        if skillCfg.quality ~= CommonConst.SkillQuality.B and skillCfg.special_type ~= CommonConst.SpecialSkillType.Fate then
            table.insert(skillInfoList, { skillId = v_13.skillId, level = CommonConst.SkillMaxLevel, orderLevel = v_13.orderLevel })
        end
    end
    self.curLineUpSkillObj = { createType = createType, index = index, skillList = {} }
    local skillList = self.curLineUpSkillObj.skillList
    for v_13, v_14 in ipairs((skillInfoList or {})) do
        local skillId = v_14.skillId
        if copySkillDic[skillId] then
            local skill = copySkillDic[skillId]
            skill:SetLevel(CommonConst.SkillMaxLevel)
            skill.orderLevel = v_14.orderLevel
            table.insert(skillList, skill)
        else
            v_14.level = CommonConst.SkillMaxLevel
            table.insert(skillList, SkillObj.New(v_14))
        end
    end
    local isPopLackAttrPoint = false
    self.curLineUpHeroObj = { createType = createType, index = index, heroList = {} }
    local heroList = self.curLineUpHeroObj.heroList
    for v_15, v_16 in ipairs((heroInfoList or {})) do
        if copyHeroDic[v_16.heroID] then
            local heroObj = copyHeroDic[v_16.heroID]
            heroObj:SetLevel(CommonConst.HeroMaxLevel)
            heroObj.evolutionLevel = v_16.evolutionLevel
            heroObj.enlighten = v_16.enlighten
            if heroObj:GetRemainPoint() < 0 then
                isPopLackAttrPoint = true
                heroObj:ResetPoint()
            end
            local defaultSkill = heroObj:GetHeroSkillByPos(1)
            if defaultSkill then
                defaultSkill:SetLevel(CommonConst.SkillMaxLevel)
            end
            heroObj:ResetHeroBySkillObjTb(self:GetLineUpSkillObjTb())
            table.insert(heroList, heroObj)
        else
            v_16.level = CommonConst.HeroMaxLevel
            local shareHeroObj = ShareHeroObj.New(v_16)
            local initSkill = shareHeroObj:GetHeroSkillByPos(1)
            initSkill.level = CommonConst.SkillMaxLevel
            table.insert(heroList, shareHeroObj)
        end
    end
    if isCreateNew then
        self.curLineUpGroupObj = ShareArmyTeamGroup.New()
        self.curLineUpGroupObj:InitCreateTypeAndIndex(createType, index)
    end
    if not self.curLineUpGroupObj then
        return
    end
    self.curLineUpGroupObj:InitFromDataByProto(copyTeamInfoList)
    self.curLineUpGroupObj:ResetArmyHeroByHeroObjTb(self:GetLineUpHeroObjTb())
    if isPopLackAttrPoint then
        MessageMgr:ShowMessageByName("is_pop_lack_hero_attr_point_lineup")
    end
    self:SaveLineUpAllData()
end, OtherPlayerCopyAndRebuildLineupTeamData = function(self, createType, index, copyTeamInfoList)
    if copyTeamInfoList == nil then
        return
    end
    local copyHeroDic = {}
    local copySkillDic = {}
    for v_9, v_10 in pairs(copyTeamInfoList) do
        local armyData = v_10.armyData
        for v_15, v_16 in pairs(armyData.heroList) do
            local shareHeroObj = ShareHeroObj.New(v_16)
            copyHeroDic[shareHeroObj:GetHeroId()] = shareHeroObj
            for i_21 = 2, 3 do
                local skill = shareHeroObj:GetHeroSkillByPos(i_21)
                if skill then
                    skill:AddUserList(shareHeroObj:GetHeroId())
                    copySkillDic[skill:GetID()] = skill
                end
            end
        end
    end
    local skillList = self.curLineUpSkillObj.skillList
    for v_10, v_11 in ipairs((skillList or {})) do
        local copySkill = copySkillDic[v_11.skillId]
        if copySkill then
            v_11.userList = copySkill.userList
        end
    end
    local copyFirst = 0
    local heroList = self.curLineUpHeroObj.heroList
    for v_12, v_13 in ipairs((heroList or {})) do
        local copyHero = copyHeroDic[v_13.heroID]
        if copyHero then
            copyHero.evolutionLevel = v_13.evolutionLevel
            copyHero:ResetHeroBySkillObjTb(self:GetLineUpSkillObjTb())
            heroList[v_12] = copyHero
            if copyFirst == 0 then
                copyFirst = v_13.heroID
            end
        end
    end
    if not self.curLineUpGroupObj then
        return
    end
    self.curLineUpGroupObj:InitFromDataByProto(copyTeamInfoList)
    self.curLineUpGroupObj:ResetArmyHeroByHeroObjTb(self:GetLineUpHeroObjTb())
    self:SaveLineUpAllData()
end, GetLineupDBDetailDataByInfo = function(self, createType, index)
    local dbHeroData = self:GetLineUpClientDataInDB(LineUPGetType.hero, createType, index)
    local dbHeroList = (dbHeroData and dbHeroData.heroList or {})
    local dbSkillData = self:GetLineUpClientDataInDB(LineUPGetType.skill, createType, index)
    local dbSkillList = (dbSkillData and dbSkillData.skillList or {})
    local ret = { heroInfoList = {}, skillInfoList = {}, heroInfoList = dbHeroList, skillInfoList = dbSkillList }
    return ret
end, LineupApplyOpenUIHandle = function(self, applyTeam, isBattleRecord)
    if applyTeam == nil then
    else
        for v_6, v_7 in pairs((applyTeam.heroList or {})) do
            local heroObj = ClientProxy:GetHeroDataById(v_7:GetHeroId())
            if heroObj and heroObj:IsInTargetState(CommonConst.HeroState.Invalid) then
                MessageMgr:ShowErrorCode(ErrCode.TEAM_WITH_INVALID_HERO)
                return
            end
        end
        local haveAllNeedHero = true
        local heroSkillIsAllPos = true
        local heroIds = {}
        local skillIds = {}
        for v_10, v_11 in pairs((applyTeam.heroList or {})) do
            local heroId = v_11:GetHeroId()
            table.insert(heroIds, heroId)
            if ClientProxy:GetHeroByHeroId(heroId)[1] == nil then
                haveAllNeedHero = false
            end
            if v_11:GetHeroSkillNum() < 3 then
                heroSkillIsAllPos = false
            end
            for i_16 = 2, 3 do
                local skill = v_11:GetHeroSkillByPos(i_16)
                if skill then
                    table.insert(skillIds, skill.skillId)
                end
            end
        end
        if self:CheckHerosCanLineupApply(heroIds) == false then
            MessageMgr:ShowMessageByName("lineup_apply_hero_in_busy_status")
            return
        end
        local canApply, reason = self:CheckHeroLevelsAndSkills(heroIds, applyTeam, isBattleRecord)
        if not canApply then
            MessageMgr:ShowMessageByName(reason)
            return
        end
        if ClientProxy:IsNewPlayer() and ClientProxy:GetArmyNumLimit() == 1 then
            local targetArmyNumber = 1
            local newPlayerFunc = function()
                local shareData = applyTeam:WriteShareData()
                local judgeConditions = { isUsePoint = true, isUseArmyAndSkill = true, isUseWarBook = true, isUseAll = true, isUseFormation = true }
                ClientProxy:ChangeLineupApplyTeamData(shareData, judgeConditions, targetArmyNumber)
                local _, _, _, verifiedParamsData, finalTeamList = ClientProxy:GetLineupApplyVerifiedParamsData(applyTeam, targetArmyNumber)
                ClientProxy:Rpc_ApplyTemplateArmyTeam(targetArmyNumber, shareData, 0, verifiedParamsData, false, finalTeamList)
            end
            local targetArmy = ClientProxy:GetArmyTeamByNumber(targetArmyNumber)
            if not targetArmy or targetArmy:GetArmyStatus() ~= CommonConst.SCENEARMYSTATUS.INSTRUCT then
                MessageMgr:ShowErrorCode(ErrCode.OPERATE_HERO_WHEN_TEAM_OUTSIDE)
                return
            end
            local heroNum = targetArmy:GetHeroNum()
            if heroNum ~= 0 and heroNum ~= CommonConst.TEAM_HERO_MAX_NUM then
                MessageMgr:ShowMessageByName("lineup_apply_not_can_team_no_three_hero")
                return
            end
            MessageMgr:ShowMessageBox(MessageMgr:FormatMessageByName("lineup_apply_team_in_new_player"), nil, function()
                newPlayerFunc()
            end, function() end)
            return
        end
        local isUseBattleRecordFlow = ScenarioSeasonManageHelper:CheckFuncOpenInScenario("use_battle_record_apply_lineup_flow")
        if haveAllNeedHero == false then
            UIMgr:ShowUI((isUseBattleRecordFlow and "BattleRecordTeamSocietyUseUI" or "TeamSocietyUseUI"), function(uiCls)
                uiCls:SetData(applyTeam, 1, nil, { isBattleRecord = isBattleRecord })
            end)
        elseif heroSkillIsAllPos == false then
            MessageMgr:ShowMessageBox(MessageMgr:FormatMessageByName("lineup_apply_team_skill_not_full"), nil, function()
                UIMgr:ShowUI((isUseBattleRecordFlow and "BattleRecordTeamLineupApplySelectUI" or "TeamLineupApplySelectUI"), function(uiObj)
                    uiObj:SetData(applyTeam, nil, nil, { isBattleRecord = isBattleRecord })
                end)
            end, function() end, MessageMgr:FormatMessageByName("common_continue_apply"))
        else
            if self:CheckSkillsCanLineupApply(skillIds) == false then
                MessageMgr:ShowMessageByName("lineup_apply_skill_in_busy_status")
                return
            end
            UIMgr:ShowUI((isUseBattleRecordFlow and "BattleRecordTeamLineupApplySelectUI" or "TeamLineupApplySelectUI"), function(uiObj)
                uiObj:SetData(applyTeam, nil, nil, { isBattleRecord = isBattleRecord })
            end)
        end
        return
    end
end, CheckHerosCanLineupApply = function(self, heroIds)
    local canApply = true
    for v_6, v_7 in ipairs(heroIds) do
        local myHeroObj = ClientProxy:GetHeroByHeroId(v_7)[1]
        if myHeroObj then
            local team = self:GetArmyTeamByHeroUniqueID(myHeroObj:GetID())
            if team and team:GetArmyStatus() ~= CommonConst.SCENEARMYSTATUS.INSTRUCT then
                canApply = false
                break
            end
        end
    end
    return canApply
end, CheckSkillsCanLineupApply = function(self, skillIds)
    local canApply = true
    local useHeroIdList = {}
    for v_7, v_8 in ipairs(skillIds) do
        local userSkill = ClientProxy:GetAvatarSkillBySkillID(v_8)
        if userSkill then
            local uniqueIdList = userSkill:GetUserList()
            for v_14, v_15 in pairs(uniqueIdList) do
                local hero = self:GetHeroByUniqueID(v_15)
                table.insert(useHeroIdList, hero:GetHeroId())
            end
        end
    end
    if canApply == true then
        canApply = self:CheckHerosCanLineupApply(useHeroIdList)
    end
    return canApply
end, CheckLineupSelectTeamLevelLimit = function(self, applyTeam, targetArmyIndex)
    local limitLv = tonumber(game_config_common_config.hero_wakeup_level_limit.content)
    local targetArmy = ClientProxy:GetArmyTeamByNumber(targetArmyIndex)
    local isOnlyApplyHero = false
    if #targetArmy:GetHeroList() == 0 then
        for v_9, v_10 in pairs((applyTeam:GetHeroList() or {})) do
            local myHero = ClientProxy:GetHeroByHeroId(v_10:GetHeroId())[1]
            if myHero == nil then
                isOnlyApplyHero = true
                break
            else
                if myHero:GetLevel() < limitLv then
                    isOnlyApplyHero = true
                    break
                end
            end
        end
    else
        for v_9, v_10 in pairs((targetArmy:GetHeroList() or {})) do
            if v_10:GetLevel() < limitLv then
                isOnlyApplyHero = true
                break
            end
        end
    end
    return isOnlyApplyHero
end, CheckHeroLevelsAndSkills = function(self, heroIds, applyTeam, isBattleRecord)
    if not isBattleRecord then
        return true
    end
    local canApply = true
    local reason = ""
    local i = { isGVG = GVGHelper:IsInGVGMode() }
    r6, r7 = ShareArmyTeamHelper.CheckShareTeamDataIsLegal(applyTeam:WriteShareData(), 3, i)
    reason = r7
    canApply = r6
    local heroList = applyTeam.heroList
    for v_10, v_11 in ipairs(heroIds) do
        local myHeroObj = ClientProxy:GetHeroByHeroId(v_11)[1]
        if not myHeroObj then
            canApply = false
            reason = "lineup_not_apply_because_no_hero"
            break
        end
        if myHeroObj.level < 20 then
            canApply = false
            reason = "lineup_apply_team_level_not_enough02"
            break
        end
        if heroList[v_10]:GetHeroSkillNum() < 3 then
            canApply = false
            reason = "lineup_apply_team_skill_not_full02"
            break
        end
    end
    return canApply, reason
end, ClearLineupDBData = function(self, createType, index)
    for v_6, v_7 in pairs(LineUPGetType) do
        local tableName = LineUpDbTableName[v_7] .. createType
        if MINIGAME or NslgDBMgr:IsNilDB() then
            local saveTable = UserData:GetPlayerTable(tableName, {})
            saveTable[index] = nil
            UserData:SetPlayerTable(tableName, saveTable)
        else
            local query = NslgDBMgr:GetQueryByCondition(ClientProxy.avatarId, "index", index, CommonConst.DBQueryType.Ascending)
            NslgDBMgr:RemoveDataFuncByQuery(tableName, query, CommonConst.DBTableMaxNum)
        end
    end
end, LineupAssistantFuncIsOpen = function(self)
    local heroNums = ClientProxy:GetHeroNum(CommonConst.HeroQuality.S)
    local heroLimit = tonumber(lineup_assistant_common_config.OpenLineupHeroNumLimit.content)
    return heroLimit <= heroNums
end, CopyLineupTeamHandle = function(self, teamInfoList, isCopyOneTeamMsg)
    if teamInfoList == nil or table.Length(teamInfoList) == 0 then
    else
        if self:LineupAssistantFuncIsOpen() == false then
            local heroLimit = tonumber(lineup_assistant_common_config.OpenLineupHeroNumLimit.content)
            local _ = { num = heroLimit }
            MessageMgr:ShowMessageByName("linup_start_hero_limit", _)
            return
        end
        local createErrCode = self.lineupAssistantDataMgr:CheckCanCreateNewGroup(LineupAssistantHelper.GroupType.SelfType)
        if createErrCode ~= ErrCode.SUCCESS then
            ClientProxy:OpenTeamSocietyUIHandle(CommonConst.TeamSocietyPageType.SelfLearn)
            MessageMgr:ShowErrorCode(createErrCode)
            return
        end
        local canCopy = true
        for v_8, v_9 in pairs(teamInfoList) do
            local armyData = v_9.armyData
            for v_14, v_15 in pairs(armyData.heroList) do
                if ClientProxy:HaveHeroById(v_15.heroID) == false then
                    canCopy = false
                    break
                end
            end
            if canCopy == false then
                break
            end
        end
        if canCopy == false then
            MessageMgr:ShowMessageByName("lineup_copy_group_error")
            return
        end
        local yesFunc = function()
            if ClientProxy:Rpc_LineupAssistantCreateSelfGroupByCopy(teamInfoList) then
                ClientProxy:OpenTeamSocietyUIHandle(CommonConst.TeamSocietyPageType.SelfLearn)
                UIMgr:HideUI("TeamSocietyPreviewUI")
            end
        end
        local showTitle = (isCopyOneTeamMsg and MessageMgr:FormatMessageByName("lineup_copy_team_message_box") or MessageMgr:FormatMessageByName("lineup_copy_group_message_box"))
        MessageMgr:ShowMessageBox(showTitle, "", function()
            yesFunc()
        end, function() end)
        return
    end
end, QuickSaveArmyTeamAsLineupPlan = function(self, armyTeam)
    if not FeatureFuncCheckHelper:IsLineUpFuncOpen(true) then
        return
    end
    if self.lineupCreateSelfGroupRequestContext then
        MessageMgr:ShowErrorCode(ErrCode.ERR_TOOFAST)
        return
    end
    if not armyTeam then
        MessageMgr:ShowErrorCode(ErrCode.OPERATE_TEAM_NOT_EXIST)
        return
    end
    if not armyTeam:CheckHaveHero() then
        MessageMgr:ShowMessageByName("MainCityArmy_not_config")
        return
    end
    if ClientProxy:CheckIsHubenArmyTeamByNumber(armyTeam:GetNumber()) then
        MessageMgr:ShowErrorCode(ErrCode.ERR_OPERATE_BY_HUBEN)
        return
    end
    if not self:LineupAssistantFuncIsOpen() then
        local heroLimit = tonumber(lineup_assistant_common_config.OpenLineupHeroNumLimit.content)
        MessageMgr:ShowMessageByName("linup_start_hero_limit", { num = heroLimit })
        return
    end
    if not self.lineupAssistantDataMgr then
        MessageMgr:ShowMessageByName("TeamInfoUI_save_lineup_plan_failed")
        return
    end
    local createErrCode = self.lineupAssistantDataMgr:CheckCanCreateNewGroup(LineupAssistantHelper.GroupType.SelfType)
    if createErrCode ~= ErrCode.SUCCESS then
        MessageMgr:ShowMessageByName("TeamInfoUI_save_lineup_plan_limit")
        return
    end
    if not self:CheckArmyTeamWarBookCanImportToLineup(armyTeam) then
        MessageMgr:ShowMessageByName("TeamInfoUI_save_lineup_plan_warbook_unsupported")
        return
    end
    LogMgr:info("QuickSaveArmyTeamAsLineupPlan teamNumber:%s", armyTeam:GetNumber())
    local requestContext = { quickSaveLineupTeamInfoList = { self:BuildLineupCopyTeamInfoByArmyTeam(armyTeam) } }
    self:SendLineupAssistantCreateSelfGroupRequest(requestContext)
end, OpenTeamSocietyUIHandle = function(self, JumpToPageType, filterHeroIdList, lineupTeamRecTag, teamSeasonTag)
    if not FeatureFuncCheckHelper:IsLineUpFuncOpen(true) then
    else
        local isOpen = self:LineupAssistantFuncIsOpen()
        if isOpen then
            if self:GetLineupAssistantDataMgr() == nil then
                self:Rpc_GetLineupAssistantData()
                MessageMgr:ShowErrorCode(ErrCode.ERR_TOOFAST)
                return
            elseif filterHeroIdList then
                -- [if filterHeroIdList then goto pc_34 end]
            else
                local filterList = {}
                UIMgr:ShowUI("TeamSocietyUI", function(cls)
                    cls:SetFilterHeroId(filterList)
                end)
                if JumpToPageType then
                    UIMgr:CallUIFuncByNameWhenLoaded("TeamSocietyUI", function(uiCls)
                        uiCls:JumpToPageType(JumpToPageType)
                    end)
                    if lineupTeamRecTag then
                        UIMgr:CallUIFuncByNameWhenLoaded("TeamSocietyUI", function(uiCls)
                            uiCls:SetLineupTeamRecTag(lineupTeamRecTag, JumpToPageType)
                        end)
                    end
                end
                if teamSeasonTag then
                    UIMgr:CallUIFuncByNameWhenLoaded("TeamSocietyUI", function(uiCls)
                        uiCls:SetTeamSeasonTag(teamSeasonTag)
                    end)
                end
            end
        else
            local heroLimit = tonumber(lineup_assistant_common_config.OpenLineupHeroNumLimit.content)
            MessageMgr:ShowMessageByName("linup_start_hero_limit", { num = heroLimit })
        end
        return
    end
end, OpenLineupSetTeamUIByInfo = function(self, groupData)
    if not groupData then
    else
        local createType = groupData:GetCreateType()
        local index = groupData:GetUseIndexByCreateType()
        if createType == LineupAssistantHelper.GroupType.SelfType then
            ClientProxy:RebuildSelfLineupHeroSkillData(createType, index)
            ClientProxy:OpenTeamSocietyUIHandle(CommonConst.TeamSocietyPageType.SelfLearn)
            UIMgr:ShowUI("TeamSocietySetUI", function(cls)
                cls:SetData(groupData)
            end)
        else
            local haveDbData = ClientProxy:CheckLineUpDataInDB(createType, index)
            local isCanRefreshDataByCD = LineupAssistantHelper.QueryPlayerInfoCD <= (Util.GetCurTimestamp() - ClientProxy.lastQueryLineupPlayerInfoTime)
            if haveDbData and isCanRefreshDataByCD == false then
                local detailData = ClientProxy:GetLineupDBDetailDataByInfo(createType, index)
                ClientProxy:RebuildSelfLineupHeroSkillData(createType, index, detailData)
                ClientProxy:OpenTeamSocietyUIHandle(CommonConst.TeamSocietyPageType.Self)
                UIMgr:ShowUI("TeamSocietySetUI", function(cls)
                    cls:SetData(groupData)
                end)
            else
                self:Rpc_LineupAssistantQueryPlayerInfo(createType, index)
            end
        end
        return
    end
end, LineupChangeToArmsAdvanced = function(self, heroId, armyId)
    if not heroId or not armyId then
        return
    end
    local hero = self:GetShareLineUpHeroByHeroID(heroId)
    local armyCfg = arms_advanced_arms_advanced[armyId]
    if not hero or not armyCfg then
        return
    end
    local soliderType = ArmsAdvancedHelper:GetArmyAdvancedIdForHero(hero)
    for i_9 = 2, 3 do
        local skill = hero:GetHeroSkillByPos(i_9)
        if skill and not (Util.CheckSkillCanEquipByArms(soliderType, skills_skills[skill:GetID()])) then
            self:UnInstallLineUpHeroSkill(hero, i_9)
        end
    end
    hero:SetArmsAdvancedId(armyId)
    GameEvent:Fire(GameEvent.ON_LINEUP_HERO_ADVANCED_CHANGED, heroId)
end, LineupChangeArmySkillId = function(self, heroId, armyId, skillId)
    local hero = ClientProxy:GetShareLineUpHeroByHeroID(heroId)
    if not hero then
        return
    end
    hero:SetArmy2SkillIdDic(armyId, skillId)
    GameEvent:Fire(GameEvent.ON_LINEUP_HERO_ADVANCED_SKILL_CHANGED, { advancedArmySkillId = skillId })
end, GMExportLineupAssistantGroupTeamData = function(self)
    local TeamSocietySetUI = UIMgr:GetUIByName("TeamSocietySetUI")
    if not TeamSocietySetUI then
        LogMgr:print_r("【配将】 请打开方案配置界面")
    else
        local groupArmys = ClientProxy:GetLineUpGroupObj()
        for v_6, v_7 in ipairs(groupArmys:GetTeamInfo()) do
            local str = SandboxReplayHelper:table_to_string(v_7:WriteShareData())
            local result = string.gsub(str, "\n", " ")
            LogMgr:print_r("【配将】 队伍%s 的配置代码是: %s", v_6, result)
            local heroList = {}
            local skillList = {}
            local heroId2Index = {}
            local heroId2SkillList = {}
            for v_17, v_18 in pairs(v_7.heroList) do
                table.insert(heroList, v_18:GetHeroId())
                heroId2Index[v_18:GetHeroId()] = v_18:GetIndex()
                local herosConf = heros_heros[v_18:GetHeroId()]
                for v_23, v_24 in pairs(v_18:GetSkillList()) do
                    if v_24.skillId ~= herosConf.init_skill then
                        if heroId2SkillList[v_18:GetHeroId()] == nil then
                            heroId2SkillList[v_18:GetHeroId()] = {}
                        end
                        table.insert(heroId2SkillList[v_18:GetHeroId()], v_24.skillId)
                    end
                end
            end
            table.sort(heroList, function(heroA, heroB)
                local aHeroIndex = (heroId2Index[heroA] or 0)
                local bHeroIndex = (heroId2Index[heroB] or 0)
                return aHeroIndex < bHeroIndex
            end)
            for v_17, v_18 in ipairs(heroList) do
                for v_22, v_23 in ipairs((heroId2SkillList[v_18] or {})) do
                    table.insert(skillList, v_23)
                end
            end
            LogMgr:print_r("【配将】 队伍%s 的武将列表是: %s", v_6, table.concat(heroList, ";"))
            LogMgr:print_r("【配将】 队伍%s 的技能列表是: %s", v_6, table.concat(skillList, ";"))
        end
        return
    end
end, GMApproveLineupAssistantGroupTeamData = function(self, data)
    local TeamSocietySetUI = UIMgr:GetUIByName("TeamSocietySetUI")
    if not TeamSocietySetUI then
        LogMgr:print_r("【配将】 请打开方案配置界面")
        return
    end
    local groupArmys = ClientProxy:GetLineUpGroupObj()
    local inputString = string.format("return %s", data)
    local genTable = load(inputString)
    local resultTable = genTable()
    local targetArmy = ShareArmyTeam.New(resultTable)
    groupArmys.commitInfoList[1] = targetArmy
    GameEvent:Fire(GameEvent.ON_LINEUP_TEAM_CHANGE)
end, BuildCopyTeamInfoByArmyTeam = function(self, team)
    local armyData = { number = team:GetNumber(), formationId = team:GetFormationId(), heroList = {} }
    for v_6, v_7 in ipairs(team:GetHeroList()) do
        if v_7 then
            local heroData = v_7:WriteClientData()
            local heroId = heroData.heroID
            heroData.warBookList = nil
            for v_13, v_14 in pairs(heroData.skillList) do
                v_14.userList = { [1] = heroId }
            end
            heroData.army2SkillIdList = {}
            for v_13, v_14 in pairs((ClientProxy:GetAllHeroUnlockedArmyAdvanced(heroId) or {})) do
                local useSkillList = (v_14.useSkillList or {})
                local firstSkillId = next(useSkillList)
                if firstSkillId then
                    table.insert(heroData.army2SkillIdList, { armyId = v_13, skillId = firstSkillId })
                end
            end
            local shareHeroObj = ShareHeroObj.New(heroData)
            table.insert(armyData.heroList, shareHeroObj:WriteShareData())
        end
    end
    return { armyData = armyData }
end, BuildCopyTeamInfoListBySelfTeam = function(self)
    local copyTeamInfoList = {}
    for v_5, v_6 in pairs(ClientProxy.ArmyTeamList) do
        if not ClientProxy:CheckIsHubenArmyTeamByNumber(v_6:GetNumber()) and 1 <= #v_6:GetHeroList() then
            table.insert(copyTeamInfoList, self:BuildCopyTeamInfoByArmyTeam(v_6))
        end
    end
    return copyTeamInfoList
end, BuildLineupCopyTeamInfoListBySelfTeam = function(self)
    local copyTeamInfoList = {}
    for v_5, v_6 in pairs(ClientProxy.ArmyTeamList) do
        if not ClientProxy:CheckIsHubenArmyTeamByNumber(v_6:GetNumber()) and 1 <= #v_6:GetHeroList() then
            if not self:CheckArmyTeamWarBookCanImportToLineup(v_6) then
                MessageMgr:ShowMessageByName("TeamInfoUI_save_lineup_plan_warbook_unsupported")
                return nil
            end
            table.insert(copyTeamInfoList, self:BuildLineupCopyTeamInfoByArmyTeam(v_6))
        end
    end
    return copyTeamInfoList
end, CheckArmyTeamWarBookCanImportToLineup = function(self, team)
    for v_5, v_6 in ipairs(team:GetHeroList()) do
        if v_6 then
            local heroId = v_6:GetHeroId()
            local effectPage = ClientProxy:GetEffectPage(heroId)
            local pageData = (self.warbookDict[heroId] and self.warbookDict[heroId][effectPage])
            local useWarBookId = (pageData and pageData.itemId or 0)
            if 0 < useWarBookId and not (table.contains(ClientProxy:GetHeroSRaityItemWarBookId(heroId), useWarBookId)) then
                return false
            end
        end
    end
    return true
end, BuildLineupCopyTeamInfoByArmyTeam = function(self, team)
    local copyTeamInfo = self:BuildCopyTeamInfoByArmyTeam(team)
    for v_6, v_7 in ipairs(copyTeamInfo.armyData.heroList) do
        local heroId = v_7.heroID
        local effectPage = ClientProxy:GetEffectPage(heroId)
        local pageData = (self.warbookDict[heroId] and self.warbookDict[heroId][effectPage])
        local useWarBookId = (pageData and pageData.itemId or 0)
        local warBookList = {}
        local effectWarBookList = nil
        if 0 < useWarBookId then
            effectWarBookList = item_item[useWarBookId].effect_args2
        else
            effectWarBookList = ClientProxy:GetHeroEffectWarbook(heroId)
        end
        for i_17 = 1, #warbook_warbook_config do
            local warBookId = effectWarBookList[i_17]
            if warBookId then
                table.insert(warBookList, { index = i_17, id = warBookId })
            end
        end
        v_7.useWarBookId = useWarBookId
        if useWarBookId == 0 then
            v_7.editorCustomWarBookList = warBookList
            if #warBookList == #warbook_warbook_config then
                -- [unhandled ISTC A=14 B=0 C=12 D=12]
            else
            end
            v_7.warBookList = {}
        else
            v_7.warBookList = warBookList
            v_7.editorCustomWarBookList = {}
        end
    end
    return copyTeamInfo
end, ChangeLineupApplyTeamData = function(self, shareData, judgeConditions, targetArmyIdx)
    local isUseAll = (judgeConditions.isUseAll or false)
    local isUsePoint = (judgeConditions.isUsePoint or false)
    local isUseWarBook = (judgeConditions.isUseWarBook or false)
    local isUseFormation = (judgeConditions.isUseFormation or false)
    local isUseArmyAndSkill = (judgeConditions.isUseArmyAndSkill or false)
    shareData = ClientProxy:CleanUpShareArmyNonSeason(shareData)
    if isUseAll == false then
        for v_12, v_13 in ipairs(shareData.heroList) do
            local myHeroObj = ClientProxy:GetHeroByHeroId(v_13.heroID)[1]
            v_13.evolutionLevel = myHeroObj:GetEvolutionLevel()
            v_13.attrList = HeroHelper:GetHeroAttrList(myHeroObj)
            v_13.warBookList = {}
            v_13.skillList[2] = nil
            v_13.skillList[3] = nil
            ArmsAdvancedHelper:ResetLineupHeroArmsAdvancedData(v_13)
        end
    else
        for v_12, v_13 in ipairs(shareData.heroList) do
            local myHeroObj = ClientProxy:GetHeroByHeroId(v_13.heroID)[1]
            if isUsePoint == false then
                v_13.evolutionLevel = myHeroObj:GetEvolutionLevel()
                v_13.attrList = HeroHelper:GetHeroAttrList(myHeroObj)
            else
                local usePoitnNum = 0
                for v_19, v_20 in pairs((v_13.attrList or {})) do
                    usePoitnNum = (usePoitnNum + (v_20.cnt or 0))
                end
                if usePoitnNum == 0 then
                    v_13.evolutionLevel = myHeroObj:GetEvolutionLevel()
                    v_13.attrList = HeroHelper:GetHeroAttrList(myHeroObj)
                end
            end
            if isUseWarBook == false then
                v_13.warBookList = {}
            end
            if isUseArmyAndSkill == false then
                ArmsAdvancedHelper:ResetLineupHeroArmsAdvancedData(v_13)
            end
            local herosConf = heros_heros[v_13.heroID]
            for i_19 = #v_13.skillList, 1, -1 do
                local skillInfo = v_13.skillList[i_19]
                if skillInfo.skillId ~= herosConf.init_skill and not ClientProxy:GetAvatarSkillBySkillID(skillInfo.skillId) then
                    table.remove(v_13.skillList, i_19)
                end
            end
        end
    end
    if isUseFormation == false then
        local targetArmy = ClientProxy:GetArmyTeamByNumber(targetArmyIdx)
        local formationId = (targetArmy and targetArmy:GetFormationId() or 101)
        shareData.formationId = formationId
    end
    return shareData
end, GetLineupApplyVerifiedParamsData = function(self, applyArmy, targetArmyIdx)
    local recordClass = ApplyArmyTeamRecordClass.New()
    local displaceHeroList = {}
    local exchangeHeroList = {}
    local addTeamHeroList = {}
    local executeSuccessDict = {}
    local toArmyNum = targetArmyIdx
    local addHeroDic = {}
    local verifiedParamsData = { consumeExchangeItemCnt = 0, consumeExchangeGoldCnt = 0, doExchangeLvOrUpDownList = {} }
    for v_14, v_15 in pairs(ClientProxy.ArmyTeamList) do
        local heroList = v_15:GetHeroList()
        for v_20, v_21 in ipairs(heroList) do
            local heroId = v_21:GetHeroId()
            local uniqueID = v_21:GetID()
            local index = v_21:GetIndex()
            recordClass:AddHeroInfo(heroId, uniqueID, v_15:GetNumber(), index)
            recordClass:UpdateHeroEnergyAndLv(heroId, v_21:GetEnergy(), v_21:GetLevel(), v_21:GetExp())
            recordClass:UpdateHeroInfoViaExpelInfo(heroId, { troop_num = (math.floor(ClientProxy:GetTroopNum(v_21)) + CommonConst.ARMY_HERO_FREE_REDIF_NUM) })
            addHeroDic[heroId] = true
        end
    end
    for v_14, v_15 in ipairs(applyArmy:GetHeroList()) do
        local heroId = v_15:GetHeroId()
        if addHeroDic[heroId] == nil then
            local myHeroObj = ClientProxy:GetHeroByHeroId(heroId)[1]
            local uniqueID = myHeroObj:GetID()
            recordClass:AddHeroInfo(heroId, uniqueID, 0, 0)
            recordClass:UpdateHeroEnergyAndLv(heroId, myHeroObj:GetEnergy(), myHeroObj:GetLevel(), myHeroObj:GetExp())
            recordClass:UpdateHeroInfoViaExpelInfo(heroId, { troop_num = (math.floor(ClientProxy:GetTroopNum(myHeroObj)) + CommonConst.ARMY_HERO_FREE_REDIF_NUM) })
        end
    end
    for i_14 = 1, 3 do
        for v_18, v_19 in ipairs(applyArmy:GetHeroList()) do
            local fromHeroId = v_19:GetHeroId()
            local toIndex = v_19:GetIndex()
            local fromHeroObj = ClientProxy:GetHeroByHeroId(fromHeroId)[1]
            local fromHeroUniqueId = fromHeroObj:GetID()
            if not (recordClass:IsPositionHasHeroClient(toArmyNum, toIndex)) then
                if recordClass:IsHeroInArmyClient(fromHeroId) then
                    local fromNumber = recordClass:GetHeroPositionInfo(fromHeroId)
                    recordClass:UpdateHeroInfo(fromHeroId, toArmyNum, toIndex)
                    local fromHeroInfo = { heroId = fromHeroId, armyNumber = fromNumber }
                    local toHeroInfo = { heroId = fromHeroId, armyNumber = toArmyNum }
                    table.insert(exchangeHeroList, { operateType = 1, fromHeroInfo = fromHeroInfo, toHeroInfo = toHeroInfo, targetArmyIdx = toArmyNum })
                else
                    recordClass:UpdateHeroInfo(fromHeroId, toArmyNum, toIndex)
                    local fromHeroInfo = { armyNumber = 0, heroId = fromHeroId }
                    local toHeroInfo = { newSoldierNum = 1, oldSoldierNum = 0, heroId = fromHeroId, armyNumber = toArmyNum }
                    table.insert(addTeamHeroList, { operateType = 2, fromHeroInfo = fromHeroInfo, toHeroInfo = toHeroInfo, targetArmyIdx = toArmyNum })
                end
                executeSuccessDict[fromHeroId] = true
            else
                if recordClass:IsHeroInArmyClient(fromHeroId) then
                    local toHeroId = recordClass:GetHeroIdByPosition(toArmyNum, toIndex)
                    if toHeroId == fromHeroId then
                        executeSuccessDict[fromHeroId] = true
                    else
                        local fromArmyNum, fromIndex = recordClass:GetHeroPositionInfo(fromHeroId)
                        if fromArmyNum == toArmyNum then
                            recordClass:ExchangeHeroPosition(fromHeroId, toHeroId)
                            local fromHeroInfo = { heroId = fromHeroId, armyNumber = fromArmyNum }
                            local toHeroInfo = { heroId = toHeroId, armyNumber = toArmyNum }
                            table.insert(exchangeHeroList, { operateType = 1, fromHeroInfo = fromHeroInfo, toHeroInfo = toHeroInfo, targetArmyIdx = toArmyNum })
                            executeSuccessDict[fromHeroId] = true
                        else
                            local toHeroObj = ClientProxy:GetHeroByHeroId(toHeroId)[1]
                            if toHeroObj:GetLevel() == fromHeroObj:GetLevel() then
                                recordClass:ExchangeHeroPosition(fromHeroId, toHeroId)
                                local fromHeroInfo = { heroId = fromHeroId, armyNumber = fromArmyNum }
                                local toHeroInfo = { heroId = toHeroId, armyNumber = toArmyNum }
                                table.insert(exchangeHeroList, { operateType = 1, fromHeroInfo = fromHeroInfo, toHeroInfo = toHeroInfo, targetArmyIdx = toArmyNum })
                                executeSuccessDict[fromHeroId] = true
                            end
                        end
                    end
                end
            end
        end
    end
    for v_14, v_15 in ipairs(applyArmy:GetHeroList()) do
        local fromHeroId = v_15:GetHeroId()
        if executeSuccessDict[fromHeroId] then
        else
            local targetIndex = v_15:GetIndex()
            local toHeroId = recordClass:GetHeroIdByPosition(toArmyNum, targetIndex)
            if toHeroId == fromHeroId then
            else
                local fromHeroObj = ClientProxy:GetHeroByHeroId(fromHeroId)[1]
                local fromHeroUniqueId = fromHeroObj:GetID()
                local toHeroObj = ClientProxy:GetHeroByHeroId(toHeroId)[1]
                local toHeroUniqueId = toHeroObj:GetID()
                local fromArmyNum, fromIndex = recordClass:GetHeroPositionInfo(fromHeroId)
                local toHeroArmyNum, toHeroIndex = recordClass:GetHeroPositionInfo(toHeroId)
                local checkExchangeableCode = ClientProxy:IsExchangeable(fromHeroUniqueId, toHeroUniqueId)
                local fromHeroEnergy, fromHeroLevel, fromHeroExp = recordClass:GetHeroEnergyLevel(fromHeroId)
                local toHeroEnergy, toHeroLevel, toHeroExp = recordClass:GetHeroEnergyLevel(toHeroId)
                if checkExchangeableCode == ErrCode.HERO_EXP_SAME and not recordClass:IsHeroInArmyClient(fromHeroId) then
                    local doExchangeLvOrUpDownList = verifiedParamsData.doExchangeLvOrUpDownList
                    local verFromHeroData = { index = fromIndex, level = fromHeroLevel, energy = fromHeroEnergy, exp = fromHeroExp }
                    local fromHeroFeature = HeroHelper:GetHeroFeatureByData(verFromHeroData)
                    local verToHeroData = { index = toHeroIndex, level = toHeroLevel, energy = toHeroEnergy, exp = toHeroExp }
                    local toHeroFeature = HeroHelper:GetHeroFeatureByData(verToHeroData)
                    table.insert(doExchangeLvOrUpDownList, { fromHeroId = fromHeroId, fromHeroFeature = fromHeroFeature, toHeroId = toHeroId, toHeroFeature = toHeroFeature })
                    local toTroopNum = recordClass:GetHeroTroopNum(toHeroId)
                    local fromHeroInfo = { armyNumber = 0, newSoldierNum = 1, oldSoldierNum = 0, heroId = fromHeroId, armyTxt = MessageMgr:FormatMessageByName("lineup_add_hero_in_team") }
                    local toHeroInfo = { armyNumber = 0, newSoldierNum = 0, isExitHero = true, heroId = toHeroId, oldSoldierNum = toTroopNum, armyTxt = MessageMgr:FormatMessageByName("lineup_exit_hero_out_team") }
                    table.insert(exchangeHeroList, { operateType = 1, fromHeroInfo = fromHeroInfo, toHeroInfo = toHeroInfo, targetArmyIdx = toArmyNum })
                    recordClass:ReplaceHeroInfo(toHeroId, fromHeroId, fromHeroUniqueId, false)
                else
                    local doExchangeLvOrUpDownList = verifiedParamsData.doExchangeLvOrUpDownList
                    local verFromHeroData = { index = fromIndex, level = fromHeroLevel, energy = fromHeroEnergy, exp = fromHeroExp }
                    local fromHeroFeature = HeroHelper:GetHeroFeatureByData(verFromHeroData)
                    local verToHeroData = { index = toHeroIndex, level = toHeroLevel, energy = toHeroEnergy, exp = toHeroExp }
                    local toHeroFeature = HeroHelper:GetHeroFeatureByData(verToHeroData)
                    table.insert(doExchangeLvOrUpDownList, { fromHeroId = fromHeroId, fromHeroFeature = fromHeroFeature, toHeroId = toHeroId, toHeroFeature = toHeroFeature })
                    local endFromEnergy, endToEnergy = ClientProxy:GetExchangedHeroEnergy(fromHeroLevel, fromHeroEnergy, toHeroLevel, toHeroEnergy)
                    recordClass:UpdateHeroEnergyAndLv(fromHeroId, endFromEnergy, toHeroLevel, toHeroExp)
                    recordClass:UpdateHeroEnergyAndLv(toHeroId, endToEnergy, fromHeroLevel, fromHeroExp)
                    local fromHeroInfo = { heroId = fromHeroId, armyNumber = fromArmyNum, oldEnergy = fromHeroEnergy, oldLevel = fromHeroLevel, newEnergy = endFromEnergy, newLevel = toHeroLevel }
                    local toHeroInfo = { heroId = toHeroId, armyNumber = toArmyNum, oldEnergy = toHeroEnergy, oldLevel = toHeroLevel, newEnergy = endToEnergy, newLevel = fromHeroLevel }
                    table.insert(displaceHeroList, { operateType = 3, fromHeroInfo = fromHeroInfo, toHeroInfo = toHeroInfo, targetArmyIdx = toArmyNum })
                    executeSuccessDict[fromHeroId] = true
                    recordClass:ExchangeHeroPosition(fromHeroId, toHeroId, true)
                end
                if recordClass:IsHeroInArmyClient(fromHeroId) then
                    recordClass:ExchangeHeroPosition(fromHeroId, toHeroId, checkExchangeableCode == ErrCode.SUCCESS)
                else
                    recordClass:ReplaceHeroInfo(toHeroId, fromHeroId, fromHeroUniqueId, checkExchangeableCode == ErrCode.SUCCESS)
                end
            end
        end
    end
    local finalTeamList = {}
    for v_15, v_16 in pairs(ClientProxy.ArmyTeamList) do
        local heroIdList = {}
        for i_21 = 1, CommonConst.TEAM_HERO_MAX_NUM do
            local heroId = recordClass:GetHeroIdByPosition(v_16:GetNumber(), i_21)
            if heroId and heroId ~= 0 then
                table.insert(heroIdList, heroId)
            end
        end
        table.insert(finalTeamList, { team = v_16, heroIdList = heroIdList })
    end
    return displaceHeroList, exchangeHeroList, addTeamHeroList, verifiedParamsData, finalTeamList
end, CleanUpShareArmyNonSeason = function(self, shareArmyData)
    if not shareArmyData then
        return
    end
    for v_5, v_6 in pairs((shareArmyData.heroList or {})) do
        ArmsAdvancedHelper:ResetLineupHeroArmsAdvancedData(v_6)
    end
    return shareArmyData
end, GetLineupPreviewSkillList = function(self)
    local skills = ClientProxy:GetLineUpSkillObjList()
    if not skills then
    else
        local season = ClientProxy:GetCurLineupAssistantSeason()
        local sortfun = function(a, b)
            local aData = skills_skills[a.skillId]
            local bData = skills_skills[b.skillId]
            if aData.quality == bData.quality then
                return a.skillId < b.skillId
            end
            return bData.quality < aData.quality
        end
        local haveSkillDic = {}
        local showSkillList = {}
        for v_9, v_10 in ipairs(skills) do
            if not haveSkillDic[v_10.skillId] then
                haveSkillDic[v_10.skillId] = true
                table.insert(showSkillList, v_10)
            end
        end
        table.sort(showSkillList, sortfun)
        return showSkillList
    end
end, GetLineupPreviewHeroList = function(self)
    local heros = ClientProxy:GetLineUpHeroObjList()
    local season = ClientProxy:GetCurLineupAssistantSeason()
    local showHeroData = {}
    local showHeroDic = {}
    local sortFuc = function(aHero, bHero)
        if aHero:GetQuality() == bHero:GetQuality() then
            return aHero:GetHeroId() < bHero:GetHeroId()
        else
            return bHero:GetQuality() < aHero:GetQuality()
        end
    end
    for v_9, v_10 in ipairs((heros or {})) do
        if not showHeroDic[v_10:GetHeroId()] then
            showHeroDic[v_10:GetHeroId()] = true
            table.insert(showHeroData, v_10)
        end
    end
    table.sort(showHeroData, sortFuc)
    return showHeroData
end, GetLineupTeamRecTagCfg = function(self, pageType)
    if pageType == CommonConst.TeamSocietyPageType.TeamRec then
        return lineup_assistant_recommend_tag
    else
        if pageType == CommonConst.TeamSocietyPageType.FirstClear then
            return lineup_assistant_pve_tag
        else
            if pageType == CommonConst.TeamSocietyPageType.GamePlay then
                return lineup_assistant_player_tag
            end
        end
    end
end, GetLineupRecTeamCfg = function(self, pageType)
    if pageType == CommonConst.TeamSocietyPageType.TeamRec then
        return lineup_assistant_recommend_lineup
    else
        if pageType == CommonConst.TeamSocietyPageType.FirstClear then
            return lineup_assistant_pve_lineup
        else
            if pageType == CommonConst.TeamSocietyPageType.GamePlay then
                return lineup_assistant_player_lineup
            end
        end
    end
    return {}
end, GetSelfTeamIsEmpty = function(self)
    local selfTeamIsEmpty = true
    for v_5, v_6 in pairs(ClientProxy.ArmyTeamList) do
        if not ClientProxy:CheckIsHubenArmyTeamByNumber(v_6:GetNumber()) and 1 <= #v_6:GetHeroList() then
            selfTeamIsEmpty = false
            break
        end
    end
    return selfTeamIsEmpty
end }
local LineUpDbTableName = { [LineUPGetType.hero] = "LineupAssistantHero", [LineUPGetType.skill] = "LineupAssistantSkill", [LineUPGetType.group] = "LineupAssistantGroup" }
return AvatarMember
