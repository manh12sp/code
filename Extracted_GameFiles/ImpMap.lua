-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\Proxy\AvatarMembers\ImpMap.lua
local MapStaticData = require("Map.MapStaticData")
local SBuildBase = require("SceneBuilds.SBuildBase")
local ChatHelper = require("CommonHelper.ChatHelper")
local WorldEventHelper = require("CommonHelper.WorldEventHelper")
local VehicleSyncHelper = require("SceneCommon.VehicleSyncHelper")
local BroadcastCreate = require("SceneCmd.BroadcastCmd.BroadcastCreate")
local ArmyCommandSwitch = require("SceneCommon.ArmyCommandSwitch")
local SyncHelper = require("SceneBuilds.SyncHelper")
local CarrierHelper = require("Map.Helper.CarrierHelper")
local CreateCmd = require("SceneCmd.CreateCmd")
local CoordListCompresser = require("WarBattle.CoordListCompresser")
local ScenarioSeasonManageHelper = require("CommonHelper.ScenarioSeasonManageHelper")
local AppearanceHelper = require("CommonHelper.AppearanceHelper")
local WeatherCls = require("Weather.WeatherCls")
local AvatarMap = {}
local Stream = require("common_lib.Stream")
local base64 = require("common_lib.base64")
local SeasonHelper = require("CommonHelper.SeasonHelper")
local OverseasProtoParser = require("Proxy.OverseasProtoParser")
local VehicleCommonHelper = require("SceneCommon.VehicleCommonHelper")
local GVGHelper = require("GVG.GVGHelper")
local ActivityPopHelper = require("ActivityPop.ActivityPopHelper")
Property(AvatarMap, "breakThroughCnt", DataTypes.UInt8Type, 0, Property.SyncToClient)
Property(AvatarMap, "assaultCnt", DataTypes.UInt8Type, 0, Property.SyncToClient)
AvatarMap.__CtorComp__ = function(self)
    self.unionSiegeCampAttackInfo = nil
    self.unionSiegeCampAttackInfoRequestTime = nil
    self.queryRouteUniqueId = 0
    self.resourceBlockSet = {}
    self.pavingBlockSet = {}
    self.lockedBlockSet = {}
    self.buildInfo = {}
    self.cityBelongInfo = {}
    self.cityBelongLeagionInfo = {}
    self.cityReputationInfo = {}
    self.npcBuildStatusMgrInfo = {}
    self.collectBlock = {}
    self.predetermineAttackCity = {}
    self.lastSendMarchEmojiTimeStamp = 0
    self.dualBuildDismissInfo = {}
    self.warBattleList = {}
    self.warBattleGridMap = {}
    self.historyWarBattleGridMap = {}
    self.warBattleId2Data = {}
    self.historyWarBattleId2Data = {}
    self.historyWarBattleList = {}
    self._wuhouRankDirty = false
    self.isOpenNationColorTest = false
    self.nationColorTestIdx = CommonConst.GridColor.GREEN
    self.cacheOccupyData = {}
    self.riverBankGlobalInfo = nil
    self.remoteControlledVehicleIdList = {}
    self.curRemoteControlVehicleShowId = nil
    self.needMainCityLoginEffect = false
end
AvatarMap.GetMainCityCoordInt = function(self)
    return self.CityComp.cityCoord
end
AvatarMap.IsBlockLocked = function(self, coord)
    return self.lockedBlockSet[coord] == true
end
AvatarMap.SyncGlobalRiverBankInfo = function(self)
    if not self.riverBankGlobalInfo then
        return
    end
    if not MapHelper:IsMapDesignInited() then
        return
    end
    local blockList = {}
    for v_5, v_6 in pairs(self.riverBankGlobalInfo) do
        local blockData = MapGridMgr:ParseBlock(v_6)
        table.insert(blockList, blockData)
    end
    AOILodMgr:OnSyncGlobalRiverBankInfo(blockList)
    self.riverBankGlobalInfo = nil
end
AvatarMap.RPCGetAOIView = function(self, aoiData)
    self:CallServer("RPCGetAOIView", aoiData)
end
AvatarMap.RPCAOIGetViewBlockResponse = function(self, msgId, sproto)
    local sid = LuaProfilerBegin("ImpMap:RPCAOIGetViewBlockResponse")
    local layerChunkDataList = {}
    for v_8, v_9 in pairs(sproto.blockList) do
        local tmpByteSteam = nil
        local decodeSuccess, decodeMsg = xpcall(function()
            tmpByteSteam = Stream.Lz4Decode(layerChunkData.blockData)
        end, debug.traceback)
        local oneChunkData = { chunkCoord = v_9.blockCoord, chunkGridDataList = {} }
        if not decodeSuccess then
            local hash = MapHelper:GetSimpleHash(v_9.blockData)
            local blockDataBase64 = base64.encode(v_9.blockData)
            self.logger:error("RPCAOIGetViewBlockResponse Lz4Decode failed msgId:%s chunkCoord:%s blockDataLength:%s currentHash:%s serverHash:%s blockDataBase64:%s error:%s", msgId, v_9.blockCoord, #v_9.blockData, hash, v_9.blockHashLz4, blockDataBase64, decodeMsg)
            LuaProfilerEnd(sid)
            return
        end
        local chunkList = nil
        local success, msg = xpcall(function()
            chunkList = SProtoData:pdecode("LAYERBLOCKDATALIST", tmpByteSteam)
        end, function(err)
            local hash = MapHelper:GetSimpleHash(layerChunkData.blockData)
            if hash ~= layerChunkData.blockHashLz4 then
                self.logger:error("RPCAOIGetViewBlockResponse hash not match currentHash:%s serverHash:%s", hash, layerChunkData.blockHashLz4)
            end
        end)
        chunkList = OverseasProtoParser.SafeParseProto(chunkList)
        if success and chunkList then
            local level = MapHelper:GetLevelByBlockCoord(v_9.blockCoord)
            local dataType = CommonConst.AOILevel2DataType[level]
            for v_22, v_23 in pairs(chunkList.blockDataList) do
                local chunkGridData = SProtoData:pdecode(dataType, v_23)
                chunkGridData = OverseasProtoParser.SafeParseProto(chunkGridData)
                if dataType == "LAYERDETAILINFO" and chunkGridData.blockData then
                    chunkGridData.blockData = MapGridMgr:ParseBlock(chunkGridData.blockData)
                end
                table.insert(oneChunkData.chunkGridDataList, chunkGridData)
            end
            table.insert(layerChunkDataList, oneChunkData)
        end
    end
    if AOILodMgr and AOILodMgr.regionDebug then
        LogMgr:print_r("[AOILod] RPCAOIGetViewBlockResponse %s", layerChunkDataList)
    end
    AOILodMgr:OnRPCAOIGetViewBlockResponse(layerChunkDataList)
    LuaProfilerEnd(sid)
end
AvatarMap.RPCAOIUpdateBlockResponse = function(self, msgId, sproto)
    if sproto.blockInfo.blockData then
        sproto.blockInfo.blockData = MapGridMgr:ParseBlock(sproto.blockInfo.blockData)
    end
    if AOILodMgr and AOILodMgr.regionDebug then
        LogMgr:print_r("[AOILod] RPCAOIUpdateBlockResponse %s", sproto)
    end
    AOILodMgr:OnRPCAOIUpdateBlock(sproto)
end
AvatarMap.RPCAOIUpdateNpcBuildResponse = function(self, msgId, sproto)
    for v_6, v_7 in pairs(sproto.blockList) do
        if v_7.buildInfo then
            sproto.blockList[v_6] = MapGridMgr:ParseBlock(v_7)
        end
    end
    if AOILodMgr and AOILodMgr.regionDebug then
        LogMgr:print_r("[AOILod] RPCAOIUpdateNpcBuildResponse %s", sproto)
    end
    AOILodMgr:OnRPCAOIUpdateNpcBuild(sproto)
    MapMgr:NpcBuildChanges(sproto)
end
AvatarMap.RPCAOIUpdateBigConstructionResponse = function(self, msgId, sproto)
    for v_6, v_7 in pairs(sproto.blockList) do
        if v_7.buildInfo then
            sproto.blockList[v_6] = MapGridMgr:ParseBlock(v_7)
        end
    end
    if AOILodMgr and AOILodMgr.regionDebug then
        LogMgr:print_r("[AOILod] RPCAOIUpdateBigConstructionResponse %s", sproto)
    end
    AOILodMgr:OnRPCAOIUpdateBigConstruction(sproto)
end
AvatarMap.UpdateDynamicTerrainNextTime = function(self)
    if not self.dynamicTerrainInfo then
    else
        local curTime = Util.GetCurTimestamp()
        local nextTime = nil
        local UpdateNextTime = function(targetTimeStamp)
            if targetTimeStamp and curTime < targetTimeStamp then
                nextTime = math.min((nextTime or targetTimeStamp), targetTimeStamp)
            end
        end
        for v_7, v_8 in pairs(self.dynamicTerrainInfo) do
            UpdateNextTime(v_8.preStartTime)
            UpdateNextTime(v_8.startTime)
            UpdateNextTime(v_8.preEndTime)
            UpdateNextTime(v_8.endTime)
        end
        self._dynamicTerrainNextUpdateTime = nextTime
        LogMgr:info("AvatarMap:UpdateDynamicTerrainNextTime %s", self._dynamicTerrainNextUpdateTime)
        return
    end
end
AvatarMap.ManualUpdateDynamicTerrain = function(self)
    LogMgr:info("AvatarMap:ManualUpdateDynamicTerrain %s", self._dynamicTerrainNextUpdateTime)
    self._dynamicTerrainNextUpdateTime = 0
    self:UpdateDynamicTerrainNextTime()
    self:UpdateRealTerrain()
    AOILodMgr:DirtyAllChunk(CommonConst.AOILodLayer.Block, 3)
    GameEvent:Fire(GameEvent.DYNAMIC_TERRAIN_CHANGED)
end
AvatarMap.UpdateRealTerrain = function(self)
    self.applyedDyTerrain = (self.applyedDyTerrain or {})
    local curShow = {}
    for v_5, v_6 in pairs(self.dynamicTerrainInfo) do
        local applied = false
        if DynamicTerrainUtils:IsIceTerrainData(v_6) then
            local curStep = DynamicTerrainUtils:GetIceUpStep(v_6)
            applied = DynamicTerrainUtils:IsShowIce(curStep)
        else
            if DynamicTerrainUtils:IsFordTerrainData(v_6) then
                local curStep = DynamicTerrainUtils:GetTideStep()
                applied = DynamicTerrainUtils:IsShowFord(curStep)
            else
                if DynamicTerrainUtils:IsTimeLineTerrainData(v_6) then
                    applied = DynamicTerrainUtils:IsTimeLineTerrainInEffect(v_6)
                else
                    local curStep = DynamicTerrainUtils:GetMarshStep(v_6, v_5)
                    applied = (applied or DynamicTerrainUtils:IsStepMarshTerrain(curStep))
                end
            end
        end
        if applied then
            if not self.applyedDyTerrain[v_5] then
                LogMgr:info("AvatarMap:UpdateRealTerrain ApplyDynamicTerrain %s %s %s", v_5, v_6.targetTerrain, v_6.beReplaceTerrain, v_6.replaceMode)
                MapHelper:ApplyDynamicTerrain(v_5, v_6.targetTerrain, v_6.beReplaceTerrain, v_6.replaceMode, v_6.beReplaceTerrainList)
                self.applyedDyTerrain[v_5] = true
            end
            curShow[v_5] = true
        else
            if self.applyedDyTerrain[v_5] then
                LogMgr:info("AvatarMap:UpdateRealTerrain ClearDynamicTerrain %s", v_5)
                MapHelper:ClearDynamicTerrain(v_5)
                self.applyedDyTerrain[v_5] = false
            end
        end
    end
    for v_5, v_6 in pairs(self.applyedDyTerrain) do
        if not curShow[v_5] then
            LogMgr:info("AvatarMap:UpdateRealTerrain ClearDynamicTerrain %s", v_5)
            MapHelper:ClearDynamicTerrain(v_5)
            self.applyedDyTerrain[v_5] = false
        end
    end
end
AvatarMap.RPCUpdateDynamicTerrainResponse = function(self, msgId, sproto)
    LogMgr:print_r("[ImpMap] RPCUpdateDynamicTerrainResponse %s", sproto)
    self.dynamicTerrainInfo = (self.dynamicTerrainInfo or {})
    for v_6, v_7 in pairs((sproto.terrainList or {})) do
        local pData = self:PreprocessDyTerrainData(v_7.coverList)
        self.dynamicTerrainInfo[v_7.coord] = pData
    end
    self:UpdateRealTerrain()
    self:UpdateDynamicTerrainNextTime()
    self:CheckShowIceTips()
    AOILodMgr:DirtyAllChunk(CommonConst.AOILodLayer.Block, 3)
    GameEvent:Fire(GameEvent.DYNAMIC_TERRAIN_CHANGED)
end
AvatarMap.NeedShowIceTips = function(self)
    local isShow = UserData:GetPlayerBool("SHOW_FIRST_ICE_TIPS", false)
    if isShow then
        return false
    end
    if GuideMgr and GuideMgr:IsFinishNewComerGuide() and not GuideMgr:HasRuningGuide() then
        for v_5, v_6 in pairs((self.dynamicTerrainInfo or {})) do
            if DynamicTerrainUtils:IsIceTerrainData(v_6) then
                local curStep = DynamicTerrainUtils:GetIceUpStep(v_6)
                if DynamicTerrainUtils.IceUpStep.None < curStep then
                    return true, v_5
                end
            end
        end
    end
    return false
end
AvatarMap.CheckShowIceTips = function(self)
    if not SceneController:IsNSLGScene() and not SceneController:IsManorScene() then
    else
        local needShow, coord = self:NeedShowIceTips()
        if needShow then
            UIMgr:ShowUI("CommonWeatherUI", function(uiCls)
                uiCls:SetTargetPos(coord)
            end)
        end
        return
    end
end
AvatarMap.PreprocessDyTerrainData = function(self, coverList)
    if coverList and 0 < #coverList then
        local ret = coverList[1]
        if ret.sourceType == CommonConst.DynamicTerrainReason.WEATHER_ICE then
            if ret.startTime and 0 < ret.startTime then
                ret.preStartTime = (ret.startTime - tonumber(weather_config.dynamic_terrain_ice_preparing.content))
            else
                ret.preStartTime = 0
            end
            if ret.endTime and 0 < ret.endTime then
                ret.preEndTime = (ret.endTime - tonumber(weather_config.dynamic_terrain_ice_ending_notice.content))
            else
                ret.preEndTime = 0
            end
        end
        return ret
    end
end
AvatarMap.GetDynamicTerrainInfo = function(self, coord)
    if not self.dynamicTerrainInfo then
        return
    end
    return self.dynamicTerrainInfo[coord]
end
AvatarMap.GetQueryRouteUniqueId = function(self)
    if self.queryRouteUniqueId == 0 then
        self.queryRouteUniqueId = Util.GetCurTimestamp()
    end
    self.queryRouteUniqueId = (self.queryRouteUniqueId + 1)
    return self.queryRouteUniqueId
end
AvatarMap.RPCQueryRoute = function(self, data)
    self:CallServer("RPCQueryRoute", data)
end
AvatarMap.RPCQueryRouteResponse = function(self, msgId, sproto)
    LogMgr:print_r("[ImpMap] RPCQueryRouteResponse %s", sproto)
    GameEvent:Fire(GameEvent.ON_GET_ROUTE_INFO, sproto)
end
AvatarMap.RPCArmyDeleteResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCArmyDeleteResponse %s", sproto)
    MapMgr:DelMapArmy(sproto)
    GameEvent:Fire(GameEvent.ON_DEL_ARMY, sproto.delArmyIdList)
end
AvatarMap.RPCVehicleUpdate = function(self, data)
    self:CallServer("RPCVehicleUpdate", data)
end
AvatarMap.RPCVehicleUpdateResponse = function(self, msgId, sproto)
    if not MapHelper:IsMapDesignInited() then
        LogMgr:debug("[BUG REPRO] RPCVehicleUpdateResponse arrived before InitMapDesign!")
        return
    end
    LogMgr:print_r("[RPCVehicleUpdateResponse] sproto %s\n ================================= \n", sproto)
    local carriers = {}
    local carrierIdMap = {}
    local detailData = {}
    for v_9, v_10 in pairs(CarrierHelper.DetailData) do
        detailData[v_9] = {}
    end
    for v_9, v_10 in ipairs(sproto.vehicleList) do
        local data = VehicleSyncHelper:GetSyncClientData(v_10, ClientProxy.avatarId)
        if data.isVehicle then
            table.insert(carriers, data)
            carrierIdMap[data.VehicleBase.vehicleId] = data
        end
        CarrierHelper:CreateDataMember(data, detailData)
        if VehicleCommonHelper:CheckIsGlobalViewVehicleType(data.carrierType) then
            if not self.globalViewVehicleIdsMap then
                self.globalViewVehicleIdsMap = {}
            end
            self.globalViewVehicleIdsMap[data.carrierId] = true
        end
    end
    local result = { carriers = carriers, detailData = detailData }
    LogMgr:print_r("[RPCVehicleUpdateResponse] %s", result)
    MapMgr:UpdateCarriers(result)
    MapMgr:UpdateOwnerCarrierMorales()
    MapMgr:TransportResult(carriers)
    GameEvent:Fire(GameEvent.ON_UPDATE_ARMY, detailData.sceneArmyList)
    GameEvent:Fire(GameEvent.ON_UPDATE_CARRIER, carriers, carrierIdMap)
    self:CheckMyArmyAndFire(detailData.sceneArmyList)
end
AvatarMap.CheckMyArmyAndFire = function(self, armyDataList)
    local hasMyTeam = false
    for v_6, v_7 in pairs(armyDataList) do
        local isMy = ClientProxy:IsMyArmy(v_7.armyId)
        if isMy then
            hasMyTeam = true
            break
        end
    end
    if hasMyTeam then
        GameEvent:Fire(GameEvent.ON_UPDATE_MY_ARMY, armyDataList)
    end
end
AvatarMap.RPCVehicleLeaveResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCVehicleLeaveResponse %s", sproto)
    MapMgr:DestroyCarriers((sproto.vehicleIdList or {}))
end
AvatarMap.RPCVehicleReclaimResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCVehicleReclaimResponse %s", sproto)
    MapMgr:DestroyCarriers((sproto.vehicleIdList or {}), true)
    GameEvent:Fire(GameEvent.ON_DEL_CARRIER, sproto.vehicleIdList)
end
AvatarMap.RPCArmyCMD = function(self, cmdData)
    LogMgr:print_r("[UARMY] RPCArmyCMD %s", cmdData)
    self:CallServer("RPCArmyCMD", cmdData)
end
AvatarMap.RPCArmyCMDResponse = function(self, msgId, sproto)
    LogMgr:print_r("[UARMY] RPCArmyCMDResponse %s", sproto)
    GameEvent:Fire(GameEvent.ON_ARMY_CMD_RESPONSE, sproto)
    if sproto.code == ErrCode.SUCCESS then
        local tInfo = ClientProxy:GetArmyTeamById(sproto.armyId)
        if tInfo then
            VOAudio:PlayCMDVO(tInfo:GetLeaderId(), sproto.cmd)
        end
        MapAudio:PlayAudio(AudioConst.music_slg_command)
    else
        MessageMgr:ShowErrorCode(sproto.code)
    end
end
AvatarMap.RPCPlayerCMD = function(self, cmdData)
    self:CallServer("RPCPlayerCMD", cmdData)
end
AvatarMap.RPCPlayerCMDResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
    else
        local cmd = sproto.cmd
        if cmd == CommonConst.ClientArmyCmdType.BreakThrough or cmd == CommonConst.ClientArmyCmdType.Charge then
            UIAudio:PlayAudio("UI_Policy_XianZhen")
            MessageMgr:ShowMessageByName("common_use_success")
        else
            if cmd == CommonConst.ClientArmyCmdType.AddHoldOnAndWaitForHelpBuff and Util.IsOpenInfluenceTalent() then
                local skillId = (sproto.intList and sproto.intList[1])
                local oSkillData = outside_skill[skillId]
                if oSkillData and oSkillData.is_not_show_used_tip == 0 then
                    UIMgr:ShowUI("SkillUsedTipsUI", function(ui)
                        ui:SetData(skillId)
                    end)
                end
            end
        end
        GameEvent:Fire(GameEvent.ON_PLAYER_CMD_SUCCESS, cmd)
        return
    end
end
AvatarMap.RPCCheckBuildVisitAuth = function(self, cmdData)
    self:CallServer("RPCCheckBuildVisitAuth", cmdData)
end
AvatarMap.RPCCheckBuildVisitAuthResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.ON_CHECK_BUILD_VISIT_AUTH_RESPONSE, sproto)
end
AvatarMap.RPCControlArmyCMD = function(self, cmdData)
    self:CallServer("RPCControlArmyCMD", cmdData)
end
AvatarMap.RPCControlArmyCMDResponse = function(self, msgId, sproto)
    LogMgr:print_r("[ImpMap] RPCControlArmyCMDResponse %s", sproto)
    GameEvent:Fire(GameEvent.ON_CONTROL_ARMY_CMD_RESPONSE, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
    end
    local firstArmyData = nil
    for v_7, v_8 in ipairs(sproto.controlList) do
        if v_8.code and v_8.code ~= ErrCode.SUCCESS then
            MessageMgr:ShowErrorCode(v_8.code)
        end
        if v_8.code == ErrCode.SUCCESS then
            if firstArmyData == nil then
                firstArmyData = v_8
            end
            if v_8.cmd == CommonConst.ARMYCMD.RuinVehicle then
                MessageMgr:ShowMessageByName("City_settle_success")
            end
        end
    end
    if firstArmyData then
        local armyId = firstArmyData.armyId
        local cmdId = firstArmyData.cmd
        local mapCarrier = MapMgr:GetCarrier(armyId)
        if mapCarrier then
            local isPullout = cmdId == CommonConst.ARMYCMD.Pullout
            if not isPullout or isPullout and mapCarrier:IsExistMyMember(armyId) then
                local firstMember = mapCarrier:GetFirstMyMember()
                if firstMember and firstMember.owner and firstMember.owner.operator then
                    local mapArmy = MapMgr:GetArmy(firstMember.owner.operator)
                    if mapArmy then
                        VOAudio:PlayCMDVO(mapArmy:GetLeaderId(), cmdId)
                    end
                end
            end
        end
    end
    GameEvent:Fire(GameEvent.ON_ARMY_CONTROL_RESPONSE, sproto)
end
AvatarMap.RPCEventCMD = function(self, cmdData)
    self:CallServer("RPCEventCMD", cmdData)
end
AvatarMap.RPCEventCMDResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    if sproto.cmd == CommonConst.GameEventCMD.CallToArmyTask then
        MapMgr:PlayChallengeEffect(sproto)
    end
    GameEvent:Fire(GameEvent.ON_POST_EVENT_SUCCESS, sproto)
end
AvatarMap.MRPC_worldLand_RPCCancelEvent = function(self, eventId, eType)
    LogMgr:info("AvatarMap:MRPC_worldLand_RPCCancelEvent %s %s", eventId, eType)
    self:CallServer("MRPC_worldLand_RPCCancelEvent", { eventId = eventId, eType = eType })
end
AvatarMap.MRPC_worldLand_RPCCancelEventResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.ON_CANCEL_EVENT_RESPONSE, sproto)
end
AvatarMap.SRPC_RPCGetAllBattleList = function(self) end
AvatarMap.SRPC_RPCGetAllBattleListResponse = function(self, msgId, sproto)
    WorldTrendMgr:OnGetAllBattleListResponse(sproto)
end
AvatarMap.SRPC_RPCGetBattleFrame = function(self, battleData)
    print("SRPC_RPCGetBattleFrame")
end
AvatarMap.SRPC_RPCGetBattleFrameResponse = function(self, msgId, sproto)
    WorldTrendMgr:OnGetBattleFrameResponse(sproto)
end
AvatarMap.MRPC_worldLand_RPCBuildDetailResponse = function(self, msgId, sproto)
    print("MRPC_worldLand_RPCBuildDetail")
    if sproto.firstUnionId and 0 < sproto.firstUnionId and BuildHelper:IsCapitalCity(sproto.buildId) then
        self.capitalBuildDetailData = sproto
    end
    self:RefreshCacheOccupyData(sproto)
    GameEvent:Fire(GameEvent.ON_GET_BUILD_DETAIL_INFO, sproto)
end
AvatarMap.MRPC_worldLand_RPCBuildDetail = function(self, buildId)
    print("RPCBuildDetail buildId", buildId)
    self:CallServer("MRPC_worldLand_RPCBuildDetail", { buildId = buildId })
end
AvatarMap.RPC_GetCapitalBuildDetail = function(self)
    if self.capitalBuildDetailData then
        return self.capitalBuildDetailData
    end
    local capitalBuildId = MapHelper:GetCapitalBuildId()
    if not capitalBuildId then
        return
    end
    if self.lastGetCapitalBuildDetailTime and (Util.GetCurTimestamp() - self.lastGetCapitalBuildDetailTime) < 30 then
        return
    end
    self.lastGetCapitalBuildDetailTime = Util.GetCurTimestamp()
    self:MRPC_worldLand_RPCBuildDetail(capitalBuildId)
end
AvatarMap.MRPC_worldLand_RPCNotifyAtkStatus = function(self, msgId, sproto)
    print("MRPC_worldLand_RPCNotifyAtkStatus")
    local str = MessageMgr:FormatMessageByName("Message_MRPC_worldLand_RPCNotifyAtkStatus", { id = sproto.buildId, dmg = sproto.dmg, hp = sproto.hp, troop = sproto.troop })
    MessageMgr:ShowMessage(str)
end
AvatarMap.SRPC_RPCFortification = function(self, fortificationData)
    LogMgr:print_r("SRPC_RPCFortification:%s", fortificationData)
    self:CallServer("SRPC_RPCFortification", fortificationData)
end
AvatarMap.SRPC_RPCFortificationResponse = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RPCFortificationResponse:%s", sproto)
    if sproto.code == ErrCode.SUCCESS then
        GameEvent:Fire(GameEvent.ON_FORTIFICATION_SUCCESS)
    else
        MessageMgr:ShowErrorCode(sproto.code)
    end
end
AvatarMap.SRPC_RPCBuildingUpgrade = function(self, buildingData)
    self.curUpgradeBuildingData = buildingData
    self:CallServer("SRPC_RPCBuildingUpgrade", buildingData)
end
AvatarMap.SRPC_RPCBuildingUpgradeRightNow = function(self, buildingData)
    self.curUpgradeBuildingData = buildingData
    self:CallServer("SRPC_RPCBuildingUpgradeRightNow", buildingData)
end
AvatarMap.SRPC_RPCBuildingUpgradeRightNowResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        self.curUpgradeBuildingData = nil
        return
    end
    GameEvent:Fire(GameEvent.ON_BUILDING_UP_SUCCESS, self.curUpgradeBuildingData)
    self.curUpgradeBuildingData = nil
end
AvatarMap.SRPC_RPCBuildingUpgradeResponse = function(self, msgId, sproto)
    if sproto.code == ErrCode.SUCCESS then
        GameEvent:Fire(GameEvent.ON_BUILDING_UP_SUCCESS, self.curUpgradeBuildingData)
    else
        MessageMgr:ShowErrorCode(sproto.code)
    end
    self.curUpgradeBuildingData = nil
end
AvatarMap.SRPC_RPCDemolishBuildingResponse = function(self, msgId, sproto)
    if sproto.code == ErrCode.SUCCESS then
        GameEvent:Fire(GameEvent.ON_BUILDING_REMOVE, sproto.coord)
    else
        MessageMgr:ShowErrorCode(sproto.code)
    end
end
AvatarMap.GetSelfFoundation = function(self)
    local buildings = self:GetAllSelfBuilding()
    for v_5, v_6 in pairs(buildings) do
        if v_6.type == CommonConst.StructureType.Foundation then
            return v_6
        end
    end
end
AvatarMap.RPCAvatarMoveCity = function(self, buildingInfo)
    self:CallServer("RPCAvatarMoveCity", buildingInfo)
end
AvatarMap.RPCAvatarMoveCityResponse = function(self, msgId, sproto)
    if sproto.code == ErrCode.SUCCESS then
        MessageMgr:ShowMessageByName("MapFindPathUI_move_city_ok")
        GameEvent:Fire(GameEvent.ON_UPDATE_MAINCITY_ICON, true)
        if sproto.coord then
            MapGridMgr:JumpPostionByCoord(sproto.coord, function()
                UIMgr:HideUI("MoveCityUI")
                UIMgr:HideUI("ThroneHallUI")
            end, true)
        end
    else
        MessageMgr:ShowErrorCode(sproto.code)
    end
end
AvatarMap.RPCAvatarMoveCitySpecial = function(self, coord)
    self:CallServer("RPCAvatarMoveCitySpecial", { coord = coord })
end
AvatarMap.RPCAvatarMoveCitySpecialResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMap.SRPC_GetBuildingInfo = function(self, buildId)
    if not buildId then
        return
    end
    self:CallServer("SRPC_GetBuildingInfo", { buildId = buildId })
end
AvatarMap.SRPC_GetBuildingInfoResponse = function(self, msgId, sproto)
    local buildObj = SBuildBase.CreateBuildByType(sproto.buildInfo.buildType)
    buildObj:InitFromData(sproto.buildInfo)
    GameEvent:Fire(GameEvent.ON_GET_BUILD_INFO, buildObj, sproto.unionName, sproto.unionFlagId)
end
AvatarMap.SRPC_GetBuildPrepareWarTeam = function(self, buildId)
    self:CallServer("SRPC_GetBuildPrepareWarTeam", { buildId = buildId })
end
AvatarMap.SRPC_GetBuildPrepareWarTeamResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
    end
    if self.prepareWarTeamProtoCache == nil then
        self.prepareWarTeamProtoCache = sproto
    else
        self.prepareWarTeamProtoCache.warTeamList = (self.prepareWarTeamProtoCache.warTeamList or {})
        for v_6, v_7 in ipairs((sproto.warTeamList or {})) do
            table.insert(self.prepareWarTeamProtoCache.warTeamList, v_7)
        end
    end
    if sproto.isEnd then
        local protoData = self.prepareWarTeamProtoCache
        self.prepareWarTeamProtoCache = nil
        GameEvent:Fire(GameEvent.ON_GET_BUILD_PREPARE_WAR_TEAM, protoData)
    end
end
AvatarMap.RPCKickOutBuildTeamByTroopLimit = function(self, buildId, troopNumLimit)
    self:CallServer("RPCKickOutBuildTeamByTroopLimit", { buildId = buildId, troopNumLimit = troopNumLimit })
end
AvatarMap.RPCKickOutBuildTeamByTroopLimitResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    MessageMgr:ShowMessageByName("TeamFastManageWndUI_kick_out_success")
    UIMgr:HideUI("TeamFastManageWndUI")
    GameEvent:Fire(GameEvent.ON_KICK_OUT_BUILD_TEAM_BY_TROOP_LIMIT, sproto.buildId)
end
AvatarMap.SRPC_RPCGetClientHostingArmyInfo = function(self, buildId)
    LogMgr:print_r("AvatarMap:SRPC_RPCGetClientHostingArmyInfo buildId:%s", buildId)
    self:CallServer("SRPC_RPCGetClientHostingArmyInfo", { buildId = buildId })
end
AvatarMap.SRPC_RPCGetClientHostingArmyInfoResponse = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMap:SRPC_RPCGetClientHostingArmyInfoResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.ON_GET_BUILD_PREPARE_WAR_TEAM, sproto)
end
AvatarMap.SRPC_GetBlockLockInfo = function(self)
    self:CallServer("SRPC_LockSelfBlock")
end
AvatarMap.SRPC_GetBlockLockInfoResponse = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMap:SRPC_GetBlockLockInfoResponse: %s", sproto)
    self.lockedBlockSet = {}
    if sproto.locked_resource_block then
        for v_6, v_7 in ipairs(sproto.locked_resource_block) do
            self.lockedBlockSet[v_7] = true
        end
    end
    if sproto.locked_paving_block then
        for v_6, v_7 in ipairs(sproto.locked_paving_block) do
            self.lockedBlockSet[v_7] = true
        end
    end
end
AvatarMap.SRPC_LockSelfBlock = function(self, coord, buildId, isLock, isTerritory)
    self:CallServer("SRPC_LockSelfBlock", { coord = coord, isTerritory = isTerritory, isLock = isLock, buildId = buildId })
end
AvatarMap.SRPC_LockSelfBlockResponse = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_LockSelfBlockResponse %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    if sproto.isLock then
        self.lockedBlockSet[sproto.coord] = true
    else
        self.lockedBlockSet[sproto.coord] = nil
    end
    GameEvent:Fire(GameEvent.ON_SELF_BLOCK_LOCK_CHANGE, sproto.coord, sproto.isLock, sproto.isTerritory)
end
AvatarMap.SRPC_RPCAbandonBlock = function(self, coord, requestByUnion)
    requestByUnion = requestByUnion == true
    if not requestByUnion and self:IsBlockLocked(coord) then
        local isTerritory = self:IsSelfResourceBlock(coord)
        local str = MessageMgr:FormatMessageByName("land_abandon_locked_confirm", { isTerritory = isTerritory })
        MessageMgr:ShowMessageBox(str, nil, function()
            self:CallServer("SRPC_RPCAbandonBlock", { coord = coord, requestByUnion = requestByUnion })
        end, function() end)
    else
        self:CallServer("SRPC_RPCAbandonBlock", { coord = coord, requestByUnion = requestByUnion })
    end
end
AvatarMap.SRPC_RPCAbandonBlockResponse = function(self, msgId, sproto)
    LogMgr:info("SRPC_RPCAbandonBlockResponse code:%s", sproto.code)
    if sproto.code == ErrCode.SUCCESS then
        GameEvent:Fire(GameEvent.ON_BLOCK_REMOVE, sproto.coord, sproto.endtime)
    else
        MessageMgr:ShowErrorCode(sproto.code)
    end
end
AvatarMap.SRPC_RPCCancelAbandonBlock = function(self, coord)
    self:CallServer("SRPC_RPCCancelAbandonBlock", { coord = coord })
end
AvatarMap.SRPC_RPCCancelAbandonBlockResponse = function(self, msgId, sproto)
    LogMgr:info("SRPC_RPCCancelAbandonBlockResponse code:%s", sproto.code)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
    else
        GameEvent:Fire(GameEvent.ON_BLOCK_REMOVE, sproto.coord)
    end
end
AvatarMap.RPC_AbandonNpcCity = function(self, buildId, isCancel)
    LogMgr:print_r("RPC_AbandonNpcCity %s %s", buildId, isCancel)
    self:CallServer("RPC_AbandonNpcCity", { buildId = buildId, isCancel = isCancel })
end
AvatarMap.RPC_AbandonNpcCityResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPC_AbandonNpcCityResponse %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
    end
end
AvatarMap.RPCOccupyResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCOccupyResponse %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        return
    end
    MapMgr:CreateOccupySuccess(sproto.coord)
    if MapHelper:IsMapDesignInited() then
        local gridDetailInfo = MapGridMgr:GetGridDetailInfo(sproto.coord)
        if gridDetailInfo and CommonConst.ResourceType.MIN <= gridDetailInfo.resType and gridDetailInfo.resType <= CommonConst.ResourceType.MAX then
            if gridDetailInfo.resLevel == 5 then
                SDKMgr:OneSDK_OnGameAddiction("sg_first_capture_level_5")
            else
                if gridDetailInfo.resLevel == 6 then
                    SDKMgr:OneSDK_OnGameAddiction("sg_first_capture_level_6")
                else
                    if gridDetailInfo.resLevel == 7 then
                        SDKMgr:OneSDK_OnGameAddiction("sg_first_capture_level_7")
                    end
                end
            end
        end
    end
end
AvatarMap.__DestroyComp__ = function(self)
    print("ImpMap destroy", self)
end
AvatarMap.RPCGetBlockDefender = function(self, coord)
    LogMgr:info("AvatarMap:RPCGetBlockDefender %s", coord)
    self:CallServer("RPCGetBlockDefender", { coord = coord })
end
AvatarMap.RPCGetBlockDefenderResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCGetBlockDefenderResponse sproto:%s", sproto)
    GameEvent:Fire(GameEvent.ON_GET_GUARD_LIST, sproto.guardList)
end
AvatarMap.SRPC_GetUnionSiegeCampAttackInfo = function(self)
    local currentTime = Util.GetCurTimestamp()
    if self.unionSiegeCampAttackInfoRequestTime and (currentTime - self.unionSiegeCampAttackInfoRequestTime) < 4 then
        return
    end
    self.unionSiegeCampAttackInfoRequestTime = currentTime
    self:CallServer("SRPC_GetUnionSiegeCampAttackInfo")
end
AvatarMap.SRPC_GetUnionSiegeCampAttackInfoResponse = function(self, msgId, sproto)
    self.unionSiegeCampAttackInfoRequestTime = nil
    self.unionSiegeCampAttackInfo = (sproto.siegeCampList or {})
    GameEvent:Fire(GameEvent.ON_GET_UNION_SIEGE_CAMP_ATTACK_INFO, sproto)
end
AvatarMap.GetUnionSiegeCampAttackInfo = function(self)
    return self.unionSiegeCampAttackInfo
end
AvatarMap.ClearUnionSiegeCampAttackInfo = function(self)
    self.unionSiegeCampAttackInfo = nil
end
AvatarMap.RPCBattlesUpdateResponse = function(self, msgId, proto)
    LogMgr:print_r("RPCBattlesUpdate %s", proto)
    MapMgr:UpdateCombatUnits(proto)
end
AvatarMap.RPCBattlesDeleteResponse = function(self, msgId, proto)
    LogMgr:print_r("RPCBattlesDeleteResponse %s", proto)
    MapMgr:DeleteCombatUnits(proto)
end
AvatarMap.RPCNpcCityBelongInfoResponse = function(self, msgId, proto)
    local belongUpdateMap = {}
    local legionUpdateMap = {}
    local npcBuildStatusChange = false
    for v_9, v_10 in pairs(proto.cityList) do
        if self.cityBelongInfo[v_10.buildId] then
            if self.cityBelongInfo[v_10.buildId] ~= v_10.unionId then
                self.cityBelongInfo[v_10.buildId] = v_10.unionId
                belongUpdateMap[v_10.buildId] = v_10.unionId
            end
        else
            self.cityBelongInfo[v_10.buildId] = v_10.unionId
            belongUpdateMap[v_10.buildId] = v_10.unionId
        end
        if v_10.unionId == 0 and (not self.cityBelongLeagionInfo[v_10.buildId] or self.cityBelongLeagionInfo[v_10.buildId] ~= v_10.legionId) then
            self.cityBelongLeagionInfo[v_10.buildId] = v_10.legionId
            legionUpdateMap[v_10.buildId] = v_10.legionId
        end
        self.cityReputationInfo[v_10.buildId] = v_10.reputationInfo
        if v_10.statusMgrInfo or self.npcBuildStatusMgrInfo[v_10.buildId] then
            npcBuildStatusChange = true
        end
        self.npcBuildStatusMgrInfo[v_10.buildId] = v_10.statusMgrInfo
        if v_10.riverBankInfo then
            self.riverBankGlobalInfo = (self.riverBankGlobalInfo or {})
            table.insert(self.riverBankGlobalInfo, v_10.riverBankInfo)
        end
    end
    self:SyncGlobalRiverBankInfo()
    if next(belongUpdateMap) or next(legionUpdateMap) then
        GameEvent:Fire(GameEvent.ON_NPC_CITY_BELONG_INFO_CHANGE, belongUpdateMap, legionUpdateMap)
        GameEvent:Fire(GameEvent.ON_UPDATE_NPCCITY_ICON, true)
    end
    if npcBuildStatusChange then
        GameEvent:Fire(GameEvent.ON_NPC_BUILD_STATUS_MGR_INFO_CHANGE)
    end
end
AvatarMap.RPCNotifyWuhouPointChangedResponse = function(self, msgId, proto)
    self:SetWuHouRankDirty(true)
end
AvatarMap.GetWuHouRankDirty = function(self)
    return self._wuhouRankDirty
end
AvatarMap.SetWuHouRankDirty = function(self, isDirty)
    self._wuhouRankDirty = isDirty
end
AvatarMap.GetNpcBelongInfo = function(self, cityId)
    return self.cityBelongInfo[cityId]
end
AvatarMap.GetAllNpcBelongLegionInfo = function(self)
    return self.cityBelongLeagionInfo
end
AvatarMap.GetNpcBelongLegionInfo = function(self, cityId)
    return self.cityBelongLeagionInfo[cityId]
end
AvatarMap.GetNpcBelongUnionOrLegionInfo = function(self, cityId)
    local unionId = self.cityBelongInfo[cityId]
    if unionId and 0 < unionId then
        return unionId, true
    end
    local legionId = self.cityBelongLeagionInfo[cityId]
    if legionId and 0 < legionId then
        return legionId, false
    end
end
AvatarMap.GetReputationInfo = function(self, cityId)
    return self.cityReputationInfo[cityId]
end
AvatarMap.GetNpcBuildStatusMgrInfo = function(self, buildId)
    return self.npcBuildStatusMgrInfo[buildId]
end
AvatarMap.GetCityRelationOccupyChangeOwnerEndTime = function(self, buildId)
    for v_5, v_6 in pairs((self:GetNpcBuildStatusMgrInfo(buildId) or {})) do
        if v_6.key == CommonConst.BuildEffectEnum.cityRelationOccupy then
            return v_6.val, true
        end
    end
    return 0, self.cityBelongInfo[buildId] ~= nil
end
AvatarMap.GetCoordBelongInfo = function(self, coord)
    return self:GetNpcBelongInfo(MapHelper:GetCityId(MapHelper:GetCoordByInt(coord)))
end
AvatarMap.RPCGetLineAOI = function(self, aoiData)
    self:CallServer("RPCGetLineAOI", aoiData)
end
AvatarMap.RPCLineAAUResponse = function(self, msgId, proto)
    LogMgr:print_r("RPCLineAAUResponse %s", proto)
    MapLineMgr:AAUArmyLine(proto.lines)
end
AvatarMap.RPCLineDelResponse = function(self, msgId, proto)
    LogMgr:print_r("RPCLineDelResponse %s", proto)
    MapLineMgr:DelArmyLine(proto.armyIdList)
end
AvatarMap.SRPC_RPCGetSelfBlock = function(self)
    self:CallServer("SRPC_RPCGetSelfBlock")
end
AvatarMap.SRPC_RPCAAUSelfBlockResponse = function(self, msgId, proto)
    LogMgr:print_r("SRPC_RPCAAUSelfBlockResponse %s", proto)
    for v_6, v_7 in pairs(proto.blockList) do
        if v_7.type == 1 then
            self.resourceBlockSet[v_7.coord] = v_7
        else
            if v_7.type == 2 then
                self.pavingBlockSet[v_7.coord] = v_7
            end
        end
    end
    GameEvent:Fire(GameEvent.ON_UPDATE_SELF_BLOCK_RESPONSE, proto.blockList)
    GameEvent:Fire(GameEvent.ON_UPDATE_BLOCK_ICON, true)
end
AvatarMap.SRPC_RPCDelSelfBlockResponse = function(self, msgId, proto)
    LogMgr:print_r("SRPC_RPCDelSelfBlockResponse %s", proto)
    for v_6, v_7 in pairs(proto.coordList) do
        if self.resourceBlockSet[v_7] then
            self.resourceBlockSet[v_7] = nil
        end
        if self.pavingBlockSet[v_7] then
            self.pavingBlockSet[v_7] = nil
        end
    end
    GameEvent:Fire(GameEvent.ON_DEL_SELF_BLOCK, proto.coordList)
    GameEvent:Fire(GameEvent.ON_UPDATE_BLOCK_ICON, true)
end
AvatarMap.GetAllSelfResourceBlock = function(self)
    return self.resourceBlockSet
end
AvatarMap.IsSelfResourceBlock = function(self, coord)
    return self.resourceBlockSet[coord] ~= nil
end
AvatarMap.IsSelfResourceOrPavingBlock = function(self, coord)
    return self.resourceBlockSet[coord] ~= nil or self.pavingBlockSet[coord] ~= nil
end
AvatarMap.GetHaveResourceBlockMaxLevel = function(self)
    local maxLevel = 0
    for v_5, v_6 in pairs(self.resourceBlockSet) do
        local x, y = MapHelper:GetCoordByInt(v_5)
        local resourceId = MapHelper:GetResourceId(x, y)
        local config = map_resource_map_resource[resourceId]
        if config and maxLevel < config.level then
            maxLevel = config.level
        end
    end
    return maxLevel
end
AvatarMap.GetSelfBlockChangedType = function(self, coord)
    local block = (self.resourceBlockSet[coord] or self.pavingBlockSet[coord])
    if block and block.additionalStepList then
        for v_6, v_7 in ipairs(block.additionalStepList) do
            if v_7.step == CommonConst.BlockStep.ResourceChanged then
                return v_7.currentResourceType
            end
        end
    end
end
AvatarMap.GetAllSelfPavingBlock = function(self)
    return self.pavingBlockSet
end
AvatarMap.IsSelfPavingBlock = function(self, coord)
    return self.pavingBlockSet[coord] ~= nil
end
AvatarMap.SRPC_RPCGetSelfBuilding = function(self)
    self:CallServer("SRPC_RPCGetSelfBuilding")
end
AvatarMap.SRPC_RPCAAUSelfBuildingResponse = function(self, msgId, proto)
    LogMgr:print_r("SRPC_RPCAAUSelfBuildingResponse %s", proto)
    self:SendMapBuildSystemMessage(proto.buildingList)
    local needRefershArmy = false
    for v_7, v_8 in pairs(proto.buildingList) do
        if v_8.name == "" and v_8.buildCfgId and map_structure_construction[v_8.buildCfgId] then
            v_8.name = map_structure_construction[v_8.buildCfgId].name
        end
        if v_8.type == CommonConst.StructureType.Haven then
            needRefershArmy = true
        end
        self.buildInfo[v_8.buildId] = v_8
    end
    GameEvent:Fire(GameEvent.ON_UPDATE_SELF_BUILDING, proto.buildingList)
    GameEvent:Fire(GameEvent.ON_UPDATE_BUILDING_ICON, true)
    if needRefershArmy then
        GameEvent:Fire(GameEvent.ON_REFRESH_MAINUI_ALL_SHOW_ARMY)
    end
end
AvatarMap.SRPC_RPCDelSelfBuildingResponse = function(self, msgId, proto)
    LogMgr:print_r("SRPC_RPCDelSelfBuildingResponse %s", proto)
    local needRefershArmy = false
    for v_7, v_8 in pairs(proto.idList) do
        if self.buildInfo[v_8] and self.buildInfo[v_8].type == CommonConst.StructureType.Haven then
            needRefershArmy = true
        end
        self.buildInfo[v_8] = nil
    end
    GameEvent:Fire(GameEvent.ON_DEL_SELF_BUILDING, proto.idList)
    GameEvent:Fire(GameEvent.ON_UPDATE_BUILDING_ICON, true)
    if needRefershArmy then
        GameEvent:Fire(GameEvent.ON_REFRESH_MAINUI_ALL_SHOW_ARMY)
    end
end
AvatarMap["GetAllSelfBuilding"] = function(self)
    return self.buildInfo
end
AvatarMap["GetAllSelfExploit"] = function(self)
    local ret = {}
    for v_5, v_6 in pairs(self.buildInfo) do
        if v_6.type == CommonConst.StructureType.ExploitBlock then
            table.insert(ret, v_6)
        end
    end
    return ret
end
AvatarMap["GetTargetSelfBuildInfo"] = function(self, buildId)
    return self.buildInfo[buildId]
end
AvatarMap["GetBuildNumByType"] = function(self, buildType, checkFunc)
    if IdIsUnionConstruction(buildType) then
        return self:GetUnionBuildNumByType(buildType)
    end
    local ret = 0
    for v_7, v_8 in pairs(self.buildInfo) do
        if v_8.type and v_8.type == buildType and (not checkFunc or checkFunc(v_8)) then
            ret = (ret + 1)
        end
    end
    for v_7, v_8 in pairs(map_structure_construction) do
        if v_8.type == buildType then
            local carrierId = BuildHelper:GetCustomizationParamByKey(v_8.id, "carrierArmyId")
            if not army_config_carrier[carrierId] then break end
            ret = (ret + ClientProxy:GetMyCarrierArmyNumByCfgType(army_config_carrier[carrierId].type))
            break
        end
    end
    return ret
end
AvatarMap["SendMapBuildSystemMessage"] = function(self, buildingList)
    for v_5, v_6 in pairs(buildingList) do
        if v_6.name == "" and v_6.buildCfgId and map_structure_construction[v_6.buildCfgId] then
            v_6.name = map_structure_construction[v_6.buildCfgId].name
        end
        local oldInfo = self.buildInfo[v_6.buildId]
        if oldInfo and oldInfo.lv ~= v_6.lv and v_6.lv ~= 0 then
            local needSend = true
            local data = { coord = string.format("(%s,%s)", MapHelper:GetCoordByInt(v_6.centerCoord)), name = v_6.name, level = v_6.lv }
            if v_6.type == CommonConst.StructureType.ExploitBlock then
                if MapHelper:IsMapDesignInited() then
                    data.level = MapHelper:GetExploitLevel(v_6)
                else
                    needSend = false
                end
            end
            if needSend then
                ChatHelper:ClientBuildAndSendSystemMessage(CommonConst.SystemMessageType.ConstructComplete, data, self, ClientProxy)
                UIAudio:PlayAudio(AudioConst.Play_build_complete)
            end
        end
    end
end
AvatarMap["SRPC_RPCGetCollectBlockListResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_RPCGetCollectBlockListResponse %s", sproto)
    self.collectBlock = sproto.blockList
end
AvatarMap["CheckBlockCollected"] = function(self, coord)
    for v_5, v_6 in pairs(self.collectBlock) do
        if v_6 == coord then
            return true
        end
    end
    return false
end
AvatarMap["echo"] = function(self, uniq)
    if CSharpFunctionSwitch.hasGetHighResolutionTime then
        self.echoSendInfo = { uniq = uniq, sendTime = CS.NSLGame.Mgrs.TimerMgr.GetHighResolutionTime() }
    end
    self:CallServer("echo", { uniq = uniq })
end
AvatarMap["echoResponse"] = function(self, msgId, sproto, receiveTime)
    if NetSpeedMgr then
        NetSpeedMgr:OnEchoResponse(sproto.uniq)
        if CSharpFunctionSwitch.hasGetHighResolutionTime and receiveTime and self.echoSendInfo and self.echoSendInfo.uniq == sproto.uniq then
            local receiveDelayTime = (receiveTime - self.echoSendInfo.sendTime)
            local invokDelayTime = (CS.NSLGame.Mgrs.TimerMgr.GetHighResolutionTime() - receiveTime)
            local lastLatency = NetSpeedMgr:GetLastLatency()
            if 300 <= lastLatency or 0.3 < receiveDelayTime or 0.3 < invokDelayTime then
                LogMgr:info("echo: %s receiveDelayTime: %s invokDelayTime: %s lastLatency: %s", sproto.uniq, receiveDelayTime, invokDelayTime, lastLatency)
            end
        end
    end
end
AvatarMap["SRPC_GetUnionWarStatistics"] = function(self, cityId)
    self:CallServer("SRPC_GetUnionWarStatistics", { cityId = cityId })
end
AvatarMap["SRPC_GetUnionWarStatisticsResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_GetUnionWarStatisticsResponse %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        return
    end
    GameEvent:Fire(GameEvent.ON_GET_UNION_WAR_STATISTICS, sproto.SiegeCampAtkInfo)
end
AvatarMap["RPCArmySendMarchEmoji"] = function(self, carrierId, carrierType, showId, showType)
    local cdTime = tonumber(game_config_common_config.army_march_emoji_cd.content)
    local curTime = Util.GetCurTimestamp()
    if (self.lastSendMarchEmojiTimeStamp + cdTime) < curTime then
        self:CallServer("RPCArmySendMarchEmoji", { carrierId = carrierId, carrierType = carrierType, showId = showId, showType = showType })
        self.lastSendMarchEmojiTimeStamp = curTime
    else
        MessageMgr:ShowErrorCode(ErrCode.SEND_MARCH_EMOJI_TOO_FAST)
    end
end
AvatarMap["RPCArmySendMarchEmojiResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCArmySendMarchEmojiResponse %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMap["RPCArmyAttackCityLimitResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMap["PlayTreatmentDynamicEffect"] = function(self, param)
    LogMgr:debug("play treatment effect, coord:%s", param.coord)
    MapMgr:TreatmentSuccess(param.coord)
end
AvatarMap["PlayArmyBattleDynamicEffect"] = function(self, param)
    if SceneController:IsNSLGScene() then
        param.popTime = (GameTime.clientTimeMs + (tonumber(game_config_battle_config.battle_broadcast_protect_time.content) * 1000))
        param.hideTime = AppearanceHelper:GetKillingspreeBroadcastShowTimeMs(param.skin, param.battleBroadcastType)
        HudMgr:CreateHud(CommonConst.HudType.ArmyBattle, param)
    end
end
AvatarMap["PlayArrowTowerAttackEffect"] = function(self, param)
    LogMgr:print_r("PlayArrowTowerAttackEffect %s", param)
    MapMgr:RegisterTowerCombatEffect(param)
end
AvatarMap["PlayTrapActiveEffect"] = function(self, param)
    LogMgr:print_r("PlayTrapActiveEffect %s", param)
    MapMgr:RegisterTrapActiveEffect(param)
end
AvatarMap["PlayStrongTrapActiveEffect"] = function(self, param)
    LogMgr:print_r("PlayStrongTrapActiveEffect %s", param)
    MapMgr:RegisterStrongTrapActiveEffect(param)
end
AvatarMap["PlayMedicalLodgeHouseEffect"] = function(self, param)
    LogMgr:print_r("PlayMedicalLodgeHouseEffect %s", param)
    MapMgr:RegisterMedicalLodgeHouseEffect(param)
end
AvatarMap["PlayExtinguishSuccessEffect"] = function(self, param)
    LogMgr:print_r("PlayExtinguishSuccessEffect %s", param)
    MapMgr:RegisterExtinguishEffect(param)
end
AvatarMap["PlayTransportByBuildEffect"] = function(self, param)
    LogMgr:print_r("PlayTransportByBuildEffect, coord:%s", param.coord)
    MapMgr:TransportSuccess(param.coord)
end
AvatarMap["PlayTrebuchetHitHum"] = function(self, param)
    LogMgr:print_r("PlayTrebuchetHitHum %s", param)
    MapMgr:PlayTrebuchetHitHum(param)
end
AvatarMap["PlaySpatialJumpEffect"] = function(self, param)
    LogMgr:print_r("PlaySpatialJumpEffect %s", param)
    MapMgr:PlaySpatialJumpEffect(param)
end
AvatarMap["PlayInterStealthEffect"] = function(self, param)
    MapMgr:PlayInterStealthEffect(param)
end
AvatarMap["PlayOutStealthEffect"] = function(self, param)
    MapMgr:PlayOutStealthEffect(param)
end
AvatarMap["PlayRepairSuccessEffect"] = function(self, param)
    LogMgr:print_r("PlayRepairSuccessEffect %s", param)
    MapMgr:PlayRepairSuccessEffect(param)
end
AvatarMap["PlayPolicyAssitEffect"] = function(self, param)
    LogMgr:print_r("PlayPolicyAssitEffect %s", param)
    MapMgr:PlayPolicyAssitEffect(param)
end
AvatarMap["PlayFireworksEffect"] = function(self, param)
    LogMgr:print_r("PlayFireworksEffect, coord:%s    id:%s", param.coord, param.id)
    MapMgr:PlayFireworksEffect(param.coord, param.id)
end
AvatarMap["PlayRenXinReleaseEffect"] = function(self, param)
    MapMgr:PlayRenXinReleaseEffect(param.coord)
end
AvatarMap["PlayStrengthenReleaseEffect"] = function(self, param)
    MapMgr:PlayStrengthenReleaseEffect(param.coord)
end
AvatarMap["PlayCollectOnFarmsteadEffect"] = function(self, param)
    MapMgr:PlayCollectOnFarmsteadEffect(param.coord)
end
AvatarMap["PlayHarvestWheatFieldEffect"] = function(self, param)
    MapMgr:PlayHarvestWheatFieldEffect(param.coord)
end
AvatarMap["PlayUnionCampCampingEndEffect"] = function(self, param)
    if param.unionId ~= ClientProxy:GetUnionId() then
        return
    end
    MapMgr:PlayCampDoneEffect(param.coord)
end
AvatarMap["PlayMainCityGoOutShowEffect"] = function(self, param)
    local coord = param.coord
    local armyType = param.armyType
    local blockInfo = MapGridMgr:GetBlockInfo(coord)
    if not blockInfo then
        return
    end
    local buildInfo = blockInfo.buildInfo
    if not buildInfo then
        return
    end
    local skinId = buildInfo:GetBuildSkin()
    if not skinId or skinId <= 0 then
        return
    end
    local appearanceCfg = appearance_appearance[skinId]
    if not appearanceCfg or not appearanceCfg.go_out_effect or not appearanceCfg.go_out_effect[1] then
        return
    end
    local effectCfg = appearanceCfg.go_out_effect[1]
    local effectName = nil
    local duration = nil
    if armyType == CommonConst.CarrierType.AvatarSceneArmy then
        effectName = effectCfg[1]
        duration = effectCfg[2]
    else
        effectName = effectCfg[3]
        duration = effectCfg[4]
    end
    if not effectName or effectName == "" then
        return
    end
    MapMgr:PlayMainCityGoOutShowEffect(coord, effectName, duration)
end
AvatarMap["OneCarrierShowEW"] = function(self, data)
    local carrier = MapMgr:GetCarrier(data.armyId)
    if carrier then
        local armyStatus = carrier:GetStatus()
        if armyStatus == CommonConst.SCENEARMYSTATUS.BATTLEING then
            GameEvent:Fire(GameEvent.ON_GET_WAR_MAP_ARMY_EMOJI_WORLD, data)
        else
            carrier:UpdateEW(data)
        end
    end
end
AvatarMap["RPCAOIBroadcastResponse"] = function(self, msgId, sproto)
    local obj = BroadcastCreate:CreateObjFromData(sproto)
    LogMgr:print_r("[RPCAOIBroadcastResponse] %s", sproto)
    if not obj then
        LogMgr:error("RPCAOIBroadcastResponse %s empty", sproto.armyId)
        return
    end
    if obj.cmd == CommonConst.AOIBroadcastType.BroadcastArmyEWCmd then
        self:OneCarrierShowEW(obj)
        return
    end
    if obj.cmd == CommonConst.AOIBroadcastType.BroadcastEventIdByCoord then
        WorldEventHelper:Trigger(self, obj.eventId, obj)
        return
    end
end
AvatarMap["RPCWorldPlayEvent"] = function(self, cmdData)
    self:CallServer("RPCWorldPlayEvent", cmdData)
end
AvatarMap["RPCWorldPlayEventResponse"] = function(self, msgId, sproto)
    MessageMgr:ShowErrorCode(sproto.code)
    if sproto.code == ErrCode.SUCCESS and sproto.operateType == CommonConst.GamePlayOperate.Predetermine then
        self.needShowOrdered = true
        GameEvent:Fire(GameEvent.ON_ORDER_UNION_SIEGE_CAMP_ATTACK_SUCCESS)
    end
end
AvatarMap["RPCAllArmyPredetermineAttackCity"] = function(self)
    self:CallServer("RPCAllArmyPredetermineAttackCity")
end
AvatarMap["RPCAllArmyPredetermineAttackCityResponse"] = function(self, msgId, sproto)
    self.predetermineAttackCity = {}
    for v_6, v_7 in ipairs((sproto.predetermineData or {})) do
        self:AddOneArmyPredetermine(v_7)
    end
end
AvatarMap["RPCArmyPredetermineAttackCityResponse"] = function(self, msgId, sproto)
    self:AddOneArmyPredetermine(sproto.predetermineData)
end
AvatarMap["AddOneArmyPredetermine"] = function(self, data)
    local operate = data.operate
    local eventId = data.eventId
    local armyId = data.armyId
    if self.predetermineAttackCity[eventId] == nil then
        self.predetermineAttackCity[eventId] = {}
    end
    if operate == CommonConst.ArmyPredetermineOperate.Add then
        if table.Index(self.predetermineAttackCity[eventId], armyId) < 0 then
            table.insert(self.predetermineAttackCity[eventId], armyId)
        end
    else
        if operate == CommonConst.ArmyPredetermineOperate.Remove then
            local idx = table.Index(self.predetermineAttackCity[eventId], armyId)
            if 0 < idx then
                table.remove(self.predetermineAttackCity[eventId], idx)
            end
        end
    end
end
AvatarMap["CheckArmyIsPredetermine"] = function(self, eventId, armyId)
    if self.predetermineAttackCity[eventId] == nil then
        return false
    end
    return 0 < table.Index(self.predetermineAttackCity[eventId], armyId)
end
AvatarMap["RPCControlSelfOrOtherArmyCMD"] = function(self, cmdData, armyId)
    local isMe = MapArmyHelper:GetAvatarIdByArmyId(armyId) == ClientProxy:GetAvatarId()
    local army = MapMgr:GetArmy(armyId)
    if army == nil then
        if isMe then
            LogMgr:error("my map army is nil armyId: %s", armyId)
        else
            local data = { controlList = { [1] = cmdData }, authType = CommonConst.ControlArmyAuthType.AuthUnion }
            self:RPCControlArmyCMD(data)
        end
        return
    end
    local carrier = army:GetCarrier()
    local carrierId = carrier:GetCarrierId()
    local carrierType = carrier:GetCarrierType()
    if isMe and (carrierType == CommonConst.CarrierType.AvatarSceneArmy or cmdData.cmd == CommonConst.ARMYCMD.CityLegionLeaveEntrust or cmdData.cmd == CommonConst.ARMYCMD.LeaveHosting) then
        self:RPCArmyCMD(cmdData)
    else
        local sendEvent = CreateCmd:CreateCmd(cmdData.cmd)
        sendEvent:InitFromData(cmdData)
        sendEvent.armyId = carrierId
        local data = { controlList = { sendEvent:WriteData() }, authType = CommonConst.ControlArmyAuthType.AuthUnion }
        self:RPCControlArmyCMD(data)
    end
end
AvatarMap["GetSelectArmyOrCarrierTipCmdList"] = function(self, armyId, popErrcode)
    local cmdList = {}
    local army = MapMgr:GetArmy(armyId)
    if army then
        local carrier = army:GetCarrier()
        if carrier then
            local carrierId = carrier:GetCarrierId()
            local carrierType = carrier:GetCarrierType()
            if carrierType == CommonConst.CarrierType.AvatarSceneArmy then
                cmdList = ArmyCommandSwitch:GetSelectArmyTipCmdList(armyId, popErrcode)
            else
                cmdList = ArmyCommandSwitch:GetCarrierSelectArmyTipCmdList(carrierId, nil, { armyId = armyId })
            end
        end
    end
    return cmdList
end
AvatarMap["CheckArmyOrCarrierCanInterruptCmdByClient"] = function(self, armyId, cmd, eventcmd, notCheckArmyId)
    if (cmd or cmd == CommonConst.ARMYCMD.Predetermine) and cmd == CommonConst.ARMYCMD.TacticsPredetermine then
        return ErrCode.SUCCESS
    end
    local army = MapMgr:GetArmy(armyId)
    if army == nil then
        LogMgr:info("CheckArmyOrCarrierCanInterruptCmd dont have map army！armyId %s", armyId)
        if cmd == CommonConst.ARMYCMD.Transport or cmd == CommonConst.ARMYCMD.SecretPassageRaid then
            return ErrCode.NOT_FIND_ARMY
        end
        return ArmyCommandSwitch:CheckCanInterruptCmdByClient(armyId, cmd, eventcmd)
    end
    local carrier = army:GetCarrier()
    if carrier == nil then
        LogMgr:info("CheckArmyOrCarrierCanInterruptCmd dont have carrier！armyId %s", armyId)
        if cmd == CommonConst.ARMYCMD.Transport or cmd == CommonConst.ARMYCMD.SecretPassageRaid then
            return ErrCode.NOT_FIND_ARMY
        end
        return ArmyCommandSwitch:CheckCanInterruptCmdByClient(armyId, cmd, eventcmd)
    end
    local carrierId = carrier:GetCarrierId()
    local carrierType = carrier:GetCarrierType()
    local errCode = nil
    if cmd == CommonConst.ARMYCMD.Transport then
        local qiZuoBuildList = ClientProxy:GetUnionBuildsByType(CommonConst.StructureType.UnionMSConstruction)
        if qiZuoBuildList and #qiZuoBuildList == 1 then
            local qiZuoBuild = qiZuoBuildList[1]
            local countyId1, _, _ = MapHelper:GetCfgRegionId(MapHelper:GetCoordByInt(carrier:GetCoord()))
            local countyId2, _, _ = MapHelper:GetCfgRegionId(MapHelper:GetCoordByInt(qiZuoBuild.centerCoord))
            if countyId1 ~= countyId2 and not GVGHelper:IsInGVGMode() then
                return ErrCode.TRANSPORT_NOT_IN_SAME_CITY
            end
        end
    end
    if cmd == CommonConst.ARMYCMD.SecretPassageRaid then
        local tunnelBuildInfo = ClientProxy:GetUnionFinalTunnelBuildingInfo()
        if not tunnelBuildInfo or not tunnelBuildInfo.stateId then
            return ErrCode.ERR_TUNNEL_9006
        end
        if (carrier:GetStatus() ~= CommonConst.SCENEARMYSTATUS.INCAMP or carrier:GetStatus() ~= CommonConst.SCENEARMYSTATUS.CONSCRIPT) and carrier:GetBelongId() ~= BuildHelper:GetCapitalBuildByState(tunnelBuildInfo.stateId) then
            return ErrCode.ERR_TUNNEL_9009
        end
    end
    if cmd == CommonConst.ARMYCMD.SXTunnelTeleport then
        local mapFindPathUI = UIMgr:GetUIByName("MapFindPathUI")
        if mapFindPathUI and mapFindPathUI.gridDetailInfo and carrier:GetCoord() ~= mapFindPathUI.gridDetailInfo.coord then
            return ErrCode.SX_TUNNEL_ARMY_NOT_IN_GATE
        end
    end
    if carrierType == CommonConst.CarrierType.AvatarSceneArmy then
        errCode = ArmyCommandSwitch:CheckCanInterruptCmdByClient(armyId, cmd, eventcmd)
    else
        local otherInfo = nil
        if armyId ~= carrierId and not notCheckArmyId then
            otherInfo = { armyId = armyId }
        end
        errCode = ArmyCommandSwitch:CheckCarrierCanInterruptCmdByClient(carrierId, cmd, eventcmd, otherInfo)
    end
    return errCode
end
AvatarMap["SendLeaveEntrustCmd"] = function(self, armyId)
    local cmdToServer = nil
    cmdToServer = CreateCmd:CreateCmd(CommonConst.ARMYCMD.LeaveEntrust)
    cmdToServer.armyId = armyId
    ClientProxy:RPCControlSelfOrOtherArmyCMD(cmdToServer:WriteData(), armyId)
end
AvatarMap["SendCityLegionLeaveEntrustCmd"] = function(self, armyId)
    local cmdToServer = nil
    cmdToServer = CreateCmd:CreateCmd(CommonConst.ARMYCMD.CityLegionLeaveEntrust)
    cmdToServer.armyId = armyId
    ClientProxy:RPCControlSelfOrOtherArmyCMD(cmdToServer:WriteData(), armyId)
end
AvatarMap["GetNearestBlock"] = function(self, level)
    ClientProxy:CallServer("RPCGetNearestSatisfyPlot", { coord = self.mainCityCoord, level = level })
end
AvatarMap["RPCGetNearestSatisfyPlotResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        GoToMgr:TryOpenNslg(sproto.code)
    else
        GoToMgr:TryGotoBlockAndClick(sproto.coord)
    end
end
AvatarMap["GetEnemyNationColorIdx"] = function(self, unionId)
    local unionInfo = ClientProxy:GetUnionBriefInfo(unionId)
    if unionInfo and 0 < unionInfo.unionNationColor then
        return (unionInfo.unionNationColor + CommonConst.NationColorStartIdx)
    end
    local colorIdx = CommonConst
    if unionId == colorIdx.SPECIAL_NPC_LEGION_ID and ai_config.ai_nation_color.content then
        return tonumber(ai_config.ai_nation_color.content)
    end
    return 0
end
AvatarMap["GetNationColorTestIdx"] = function(self)
    local retNum = self.nationColorTestIdx
    if CommonConst.GridColor.MAX <= self.nationColorTestIdx then
        self.nationColorTestIdx = CommonConst.GridColor.GREEN
    else
        self.nationColorTestIdx = (self.nationColorTestIdx + 1)
    end
    return retNum
end
AvatarMap["ReqGetOneHistoryWarBattleAllBlocksData"] = function(self, warId)
    self:CallServer("RPCGetWarBattleAllBlocks", { id = warId })
end
AvatarMap["RPCGetWarBattleAllBlocksResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    local historyWarBattle = self:GetHistoryWarBattleData(sproto.id)
    historyWarBattle.blockInfoCompressed = sproto.blockInfoCompressed
    self:UpdateOneWarBattleData(self.historyWarBattleGridMap, self.historyWarBattleId2Data, historyWarBattle)
    GameEvent:Fire(GameEvent.ON_GET_ONE_HISTORY_WAR_BATTLE_ALL_BLOCKS_RESPONSE, sproto)
end
AvatarMap["GetHistoryWarBattleData"] = function(self, warId)
    return (self.historyWarBattleId2Data and self.historyWarBattleId2Data[warId])
end
AvatarMap["GetAllWarBattle"] = function(self)
    return self.warBattleList
end
AvatarMap["GetCityWarBattle"] = function(self, buildId)
    local ret = {}
    for v_6, v_7 in pairs(self.warBattleList) do
        local coordX, coordY = MapHelper:GetCoordByInt(v_7.baseInfo.centerCoord)
        if MapHelper:GetCityId(coordX, coordY) == buildId then
            table.insert(ret, v_7)
        end
    end
    return ret
end
AvatarMap["GetWarBattleData"] = function(self, warId)
    if self.historyWarBattleId2Data[warId] then
        return self.historyWarBattleId2Data[warId]
    end
    return self.warBattleId2Data[warId]
end
AvatarMap["TryGetAllWarBattle"] = function(self)
    if self.warBattleViewDataDirty then
        self:RPCGetWarBattleView()
    end
end
AvatarMap["RPCNotifyWarBattleViewUpdateResponse"] = function(self, msgId, sproto)
    self.warBattleViewDataDirty = true
    GameEvent:Fire(GameEvent.ON_WAR_BATTLE_VIEW_DATA_DIRTY)
end
AvatarMap["UpdateOneWarBattleData"] = function(self, battleGridMap, battleId2Data, warBattleData)
    battleId2Data[warBattleData.baseInfo.id] = warBattleData
    if warBattleData.blockInfoCompressed and warBattleData.blockInfoCompressed ~= "" then
        local blockList = CoordListCompresser:Unzip(warBattleData.blockInfoCompressed)
        if blockList then
            for v_8, v_9 in pairs(blockList) do
                battleGridMap[v_9] = warBattleData.baseInfo.id
            end
        end
    end
end
AvatarMap["UpdateWarBattleData"] = function(self, battleGridMap, battleId2Data, warBattleList)
    for v_7, v_8 in pairs(warBattleList) do
        self:UpdateOneWarBattleData(battleGridMap, battleId2Data, v_8)
    end
end
AvatarMap["UpdateDuringWarBattleData"] = function(self)
    self.warBattleGridMap = {}
    self.warBattleId2Data = {}
    self:UpdateWarBattleData(self.warBattleGridMap, self.warBattleId2Data, self.warBattleList)
end
AvatarMap["UpdateHistoryWarBattleData"] = function(self)
    self.historyWarBattleGridMap = {}
    self.historyWarBattleId2Data = {}
    self:UpdateWarBattleData(self.historyWarBattleGridMap, self.historyWarBattleId2Data, self.historyWarBattleList)
end
AvatarMap["GetWarBattleId"] = function(self, coordInt)
    return (self.warBattleGridMap[coordInt] or self.historyWarBattleGridMap[coordInt])
end
AvatarMap["IsHistoryWarBattle"] = function(self, warBattleId)
    if not warBattleId then
        return false
    end
    return self.historyWarBattleId2Data[warBattleId] ~= nil
end
AvatarMap["TryGetWarBattleInList"] = function(self, cx, cy, warBattleList)
    local coordInt = MapHelper:GetIntByCoord(cx, cy)
    for v_8, v_9 in pairs((warBattleList or {})) do
        local blocks = CoordListCompresser:Unzip(v_9.blockInfoCompressed)
        for v_14, v_15 in ipairs(blocks) do
            if v_15 == coordInt then
                return v_9.baseInfo.id
            end
        end
    end
    return nil
end
AvatarMap["IsInCurShowHistoryWarBattleBlocks"] = function(self, coordInt, warBattleList)
    local historyWarBattle = nil
    for v_7, v_8 in pairs(warBattleList) do
        if self:GetHistoryWarBattleData(v_8.baseInfo.id) then
            historyWarBattle = v_8
            break
        end
    end
    if not historyWarBattle then
        return false
    end
    if not historyWarBattle.blockInfoCompressed or historyWarBattle.blockInfoCompressed == "" then
        return false
    end
    local blockList = CoordListCompresser:Unzip(historyWarBattle.blockInfoCompressed)
    for v_8, v_9 in ipairs(blockList) do
        if coordInt == v_9 then
            return true
        end
    end
    return false
end
AvatarMap["RPCGetWarBattleView"] = function(self)
    self:CallServer("RPCGetWarBattleView")
end
AvatarMap["RPCGetWarBattleViewResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        LogMgr:info("AvatarMap:RPCGetWarBattleViewResponse error %s", sproto.code)
        return
    end
    if not self.warBattleViewCache then
        self.warBattleViewCache = sproto
    else
        self.warBattleViewCache.warBattleViews = (self.warBattleViewCache.warBattleViews or {})
        self.warBattleViewCache.historicalWarBattleViews = (self.warBattleViewCache.historicalWarBattleViews or {})
        table.AppendList(self.warBattleViewCache.warBattleViews, (sproto.warBattleViews or {}))
        table.AppendList(self.warBattleViewCache.historicalWarBattleViews, (sproto.historicalWarBattleViews or {}))
    end
    if sproto.hasMore then
        return
    end
    local warBattleView = self.warBattleViewCache
    self.warBattleViewCache = nil
    self.warBattleList = warBattleView.warBattleViews
    self:UpdateDuringWarBattleData()
    LogMgr:info("RPCGetWarBattleViewResponse get war number = %d", #self.warBattleList)
    self:DiffAndAddHistoryWarBattleList(warBattleView.historicalWarBattleViews)
    self:UpdateHistoryWarBattleData()
    LogMgr:info("RPCGetWarBattleViewResponse get history war number = %d", #self.historyWarBattleList)
    self.warBattleViewDataDirty = false
    GameEvent:Fire(GameEvent.ON_GET_WAR_BATTLE_VIEW_RESPONSE)
end
AvatarMap["DiffAndAddHistoryWarBattleList"] = function(self, historicalWarBattleViews)
    for v_5, v_6 in pairs(historicalWarBattleViews) do
        if not self:GetHistoryWarBattleData(v_6.baseInfo.id) then
            table.insert(self.historyWarBattleList, v_6)
        end
    end
end
AvatarMap["RPCGetWarBattleStatisticInfo"] = function(self, warBattleId)
    self:CallServer("RPCGetWarBattleStatisticInfo", { id = warBattleId })
end
AvatarMap["RPCGetWarBattleStatisticInfoResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    local battleData = self:GetWarBattleData(sproto.id)
    if battleData then
        battleData.warBattleStatisticInfo = sproto.warBattleStatisticInfo
    end
    GameEvent:Fire(GameEvent.ON_GET_WAR_BATTLE_STATIC_INFO_RESPONSE, sproto.id)
end
AvatarMap["CheckWarBattleIntersection"] = function(self, battleData1, battleData2)
    local blockList1 = CoordListCompresser:Unzip(battleData1.blockInfoCompressed)
    local blockList2 = CoordListCompresser:Unzip(battleData2.blockInfoCompressed)
    local flag = {}
    for v_9, v_10 in ipairs(blockList1) do
        flag[v_10] = true
    end
    for v_9, v_10 in ipairs(blockList2) do
        if flag[v_10] then
            return true
        end
    end
    return false
end
AvatarMap["IsCurHaveBattleWar"] = function(self, coordInt)
    return self.warBattleGridMap[coordInt] ~= nil
end
AvatarMap["RPCUpdateWeatherData"] = function(self)
    self:CallServer("RPCUpdateWeatherData", {})
end
AvatarMap["RPCUpdateWeatherDataResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        LogMgr:print_r("RPCUpdateWeatherDataResponse error %s", sproto)
        return
    end
    self.updateWeatherData = (self.updateWeatherData or WeatherCls.New(self))
    local updateCls = WeatherCls.New(self)
    updateCls:ConvertFromProtoZipData(sproto.weatherData)
    self.updateWeatherData:DoUpdate(updateCls)
    if sproto.hasMore == true then
        return
    end
    self.weatherData = (self.weatherData or WeatherCls.New(self, true))
    self.weatherData:DoUpdate(self.updateWeatherData)
    GameEvent:Fire(GameEvent.ON_UPDATE_WEATHER_DATA)
end
AvatarMap["RPCGMGetWeatherForecastDataResponse"] = function(self, msgId, sproto)
    UIMgr:ShowUI("DebugWeatherInfoUI", function(uiCls)
        uiCls:SetWeatherForecastData(Stream.Loads(sproto.forecastData))
    end)
end
AvatarMap["CheckWeatherOpening"] = function(self)
    return ScenarioSeasonManageHelper:CheckFuncOpenInScenario("weather_open")
end
AvatarMap["GetWeatherData"] = function(self)
    return self.weatherData
end
AvatarMap["IsShowMapNationColor"] = function(self)
    return (SettingMgr:GetValue("btnMapColorSwitchSRender") and not SettingMgr:GetValue("btnColorPlusSwitchSRender"))
end
AvatarMap["DRPC_RichSoil_GainOneTimeSupplies"] = function(self, richsoilId, targetbuildId, ispillage)
    LogMgr:print_r("DRPC_RichSoil_GainOneTimeSupplies info %s %s %s", richsoilId, targetbuildId, ispillage)
    self:CallServer("DRPC_RichSoil_GainOneTimeSupplies", { richsoilId = richsoilId, targetbuildId = targetbuildId, ispillage = ispillage })
end
AvatarMap["DRPC_RichSoil_GainOneTimeSuppliesResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("DRPC_RichSoil_GainOneTimeSupplies sproto %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMap["RPCGetSingleBlockMainCityForCity"] = function(self, cityId)
    if ClientProxy:IsOpenFaction() and ClientProxy:IsHuangJin() then
        self:CallServer("RPCGetSingleBlockMainCityForCity", { cityId = cityId })
    end
end
AvatarMap["RPCGetSingleBlockMainCityForCityResponse"] = function(self, msgId, sproto)
    GameEvent:Fire(GameEvent.ON_CITY_SINGLE_CITY_NUM_RESPONSE, sproto)
end
AvatarMap["RefreshCacheOccupyData"] = function(self, data)
    self.cacheOccupyData = {}
    self.cacheOccupyData[data.buildId] = data
end
AvatarMap["GetCacheOccupyData"] = function(self, buildId)
    return self.cacheOccupyData[buildId]
end
AvatarMap["RPCArmyCMDNotifyResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    if sproto.cmd == CommonConst.ARMYCMD.BurnBlock then
        MapMgr:PlayWitchcraftSuccessEffect(sproto.intList[1])
    end
end
AvatarMap["RPCClickCoordinate"] = function(self, coord)
    LogMgr:print_r("RPCClickCoordinate coord %s", coord)
    self:CallServer("RPCClickCoordinate", { coord = coord })
end
AvatarMap["RPCClickCoordinateResponse"] = function(self, msgId, sproto) end
AvatarMap["IsDualProcessCanceled"] = function(self, id)
    if self.dualBuildDismissInfo and self.dualBuildDismissInfo[id] then
        return self.dualBuildDismissInfo[id].reason == CommonConst.DualBuildFailReason.UnionDismiss
    end
    return false
end
AvatarMap["GetDualBuildBelongUnionInfo"] = function(self, id)
    local config = map_structure_dual_build[id]
    if not config or not self.dualBuildDismissInfo then
        return
    end
    if self.dualBuildDismissInfo[id] then
        return ClientProxy:GetUnionBriefInfo(self.dualBuildDismissInfo[id].unionId)
    end
end
AvatarMap["SRPC_DualBuildGetInfo"] = function(self)
    self:CallServer("SRPC_DualBuildGetInfo", {})
end
AvatarMap["SRPC_DualBuildGetInfoResponse"] = function(self, msgId, sproto)
    for v_6, v_7 in pairs((sproto.dualBuildInfo or {})) do
        self.dualBuildDismissInfo[v_7.ID] = v_7
    end
    GameEvent:Fire(GameEvent.UNION_DUAL_BUILDING_INFO_CHANGED)
end
AvatarMap["SRPC_UnionDismissDualBuildEndNoticeResponse"] = function(self, msgId, sproto)
    if self.dualBuildDismissInfo then
        for v_6, v_7 in pairs((sproto.dualBuildIDs or {})) do
            if self.dualBuildDismissInfo[v_7] then
                self.dualBuildDismissInfo[v_7].reason = CommonConst.DualBuildFailReason.UnionDismiss
            else
                self.dualBuildDismissInfo[v_7] = { ID = v_7, reason = CommonConst.DualBuildFailReason.UnionDismiss }
            end
        end
        GameEvent:Fire(GameEvent.UNION_DUAL_BUILDING_INFO_CHANGED)
    end
end
AvatarMap["GetCoordShareNameWithBuild"] = function(self, coord)
    local titleName = ""
    local gridDetailInfo = MapGridMgr:GetGridDetailInfo(coord)
    if gridDetailInfo then
        titleName = gridDetailInfo:GetGridName()
        if gridDetailInfo:GetStructureType() == CommonConst.StructureType.AvatarCity then
            titleName = gridDetailInfo:GetLandownerName()
        end
    end
    local paramX, paramY = MapHelper:GetCoordByInt(coord)
    local textCoordName = string.format("%s(%s,%s)", titleName, paramX, paramY)
    local posTxt = string.format("(%s,%s)", paramX, paramY)
    return textCoordName, titleName, posTxt
end
AvatarMap["RPCStartHoldDefensive"] = function(self, buildId)
    LogMgr:print_r("RPCStartHoldDefensive buildId:%s", buildId)
    self:CallServer("RPCStartHoldDefensive", { buildId = buildId })
end
AvatarMap["RPCStartHoldDefensiveResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCStartHoldDefensiveResponse buildId:%s", sproto.buildId)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMap["RPCAppointHoldDefensive"] = function(self, buildId, hour, minute)
    LogMgr:print_r("RPCAppointHoldDefensive buildId:%s hour:%s minute:%s", buildId, hour, minute)
    local _tbl_1 = { buildId = buildId, hour = (hour or 0), minute = (minute or 0) }
    self:CallServer("RPCAppointHoldDefensive", _tbl_1)
end
AvatarMap["RPCAppointHoldDefensiveResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCAppointHoldDefensiveResponse buildId:%s appointTime:%s", sproto.buildId, sproto.appointTime)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMap["RPCCancelAppointHoldDefensive"] = function(self, buildId)
    LogMgr:print_r("RPCCancelAppointHoldDefensive buildId:%s", buildId)
    self:CallServer("RPCCancelAppointHoldDefensive", { buildId = buildId })
end
AvatarMap["RPCCancelAppointHoldDefensiveResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCCancelAppointHoldDefensiveResponse buildId:%s", sproto.buildId)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMap["SendLeaveCarrierMsgToServer"] = function(self, armyId, noCheckArmyId)
    local cmd = CommonConst.ARMYCMD.KickOutVehicle
    local code = ClientProxy:CheckArmyOrCarrierCanInterruptCmdByClient(armyId, cmd, nil, noCheckArmyId)
    if code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(code)
        return
    end
    local cmdToServer = nil
    local CreateCmd = require("SceneCmd.CreateCmd")
    cmdToServer = CreateCmd:CreateCmd(cmd)
    cmdToServer.armyId = armyId
    cmdToServer.passengerId = armyId
    ClientProxy:RPCControlSelfOrOtherArmyCMD(cmdToServer:WriteData(), armyId)
end
AvatarMap["CheckHasLuoyangInnerNpcCity"] = function(self)
    local cityBelongInfo = ClientProxy.cityBelongInfo
    local cityMap = {}
    for v_6, v_7 in pairs((cityBelongInfo or {})) do
        if v_7 == ClientProxy:GetUnionId() and not cityMap[v_6] then
            cityMap[v_6] = true
        end
    end
    for v_6, v_7 in pairs(cityMap) do
        if SceneBuildHelper:IsLuoyangInnerNpcCity(v_6) then
            return true
        end
    end
    return false
end
AvatarMap["RPCSkillGetBlockDefender"] = function(self, coord, innerCity)
    self:CallServer("RPCSkillGetBlockDefender", { coord = coord, innerCity = innerCity })
end
AvatarMap["RPCSkillGetBlockDefenderResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    local skill = ClientProxy:GetSkillMgr():GetSkill(CommonConst.SkillGetBlockDefender)
    if (skill or ClientProxy:GetSkillMgr():GetSkillByEffect(SkillEffect.DETECTIVE_SCOUT0)) and (skill or ClientProxy:GetSkillMgr():GetSkillByEffect(SkillEffect.DETECTIVE_SCOUT0)).AddRecord then
        local _ = (skill or ClientProxy:GetSkillMgr():GetSkillByEffect(SkillEffect.DETECTIVE_SCOUT0)):AddRecord(sproto.coord, (sproto.guardList or {}))
    end
    if sproto.innerCity then
        ManorMgr:ShowAllGuardInfo(sproto.coord)
        return
    end
    if not table.IsEmpty(sproto.guardList) then
        self:ShowAllGuardInfo(sproto.coord, sproto.guardList)
    end
end
AvatarMap["ShowAllGuardInfo"] = function(self, coord, guardList)
    if not coord or table.IsEmpty(guardList) then
    else
        local coordX, coordY = MapHelper:GetCoordByInt(coord)
        local resType, blockLevel = MapHelper:GetResource(coordX, coordY)
        local resId = MapHelper:GetResourceIdByType(resType, blockLevel)
        UIMgr:ShowUI("EnemyTeamInfoUI", function(uiCls)
            local gridDetailInfo = MapGridMgr:GetGridDetailInfo(coord)
            local data = {}
            data.guardIDList = (guardList or {})
            data.name = map_resource_map_resource[resId].name
            uiCls:SetData(data, gridDetailInfo)
        end)
        return
    end
end
AvatarMap["RPCSkillGetLastBlockDefender"] = function(self, coord, innerCity, needPop)
    self:CallServer("RPCSkillGetLastBlockDefender", { coord = coord, innerCity = innerCity, needPop = needPop })
end
AvatarMap["RPCSkillGetLastBlockDefenderResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    local skill = ClientProxy:GetSkillMgr():GetSkill(CommonConst.SkillGetBlockDefender)
    if (skill or ClientProxy:GetSkillMgr():GetSkillByEffect(SkillEffect.DETECTIVE_SCOUT0)) and (skill or ClientProxy:GetSkillMgr():GetSkillByEffect(SkillEffect.DETECTIVE_SCOUT0)).lastDefenderResultDict then
        if not sproto.canUseHistory then
            local _obj_4 = (skill or ClientProxy:GetSkillMgr():GetSkillByEffect(SkillEffect.DETECTIVE_SCOUT0)).lastDefenderResultDict
            _obj_4[sproto.coord] = nil
        else
            if (skill or ClientProxy:GetSkillMgr():GetSkillByEffect(SkillEffect.DETECTIVE_SCOUT0)).AddRecord then
                local _ = (skill or ClientProxy:GetSkillMgr():GetSkillByEffect(SkillEffect.DETECTIVE_SCOUT0)):AddRecord(sproto.coord, (sproto.guardList or {}))
            end
        end
    end
    if sproto.needPop then
        if sproto.canUseHistory then
            ClientProxy:ShowAllGuardInfo(sproto.coord, sproto.guardList)
        else
            MessageMgr:ShowMessageByName("Scout_timeout")
        end
    end
    GameEvent:Fire(GameEvent.ON_DETECTIVE_SCOUT_HISTORY_RESULT, sproto.coord, sproto.innerCity, sproto.canUseHistory)
end
AvatarMap["RPCRemoteControlVehicle"] = function(self, armyId)
    self:CallServer("RPCRemoteControlVehicle", { armyId = armyId })
end
AvatarMap["RPCRemoteControlVehicleResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCRemoteControlVehicleResponse armyId %s", sproto.armyId)
    MessageMgr:ShowErrorCode(sproto.code)
end
AvatarMap["RPCStopRemoteControlVehicle"] = function(self, armyId)
    self:CallServer("RPCStopRemoteControlVehicle", { armyId = armyId })
end
AvatarMap["RPCStopRemoteControlVehicleResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCStopRemoteControlVehicleResponse armyId %s", sproto.armyId)
    MessageMgr:ShowErrorCode(sproto.code)
end
AvatarMap["RPCGetRemoteControlledVehicleIdList"] = function(self)
    self:CallServer("RPCGetRemoteControlledVehicleIdList", {})
end
AvatarMap["RPCGetRemoteControlledVehicleIdListResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("RPCGetRemoteControlledVehicleIdListResponse vehicleIdList %s %s", sproto.vehicleIdList, self.remoteControlledVehicleIdList)
    local oldList = self.remoteControlledVehicleIdList
    if sproto.code ~= ErrCode.SUCCESS then
        self.remoteControlledVehicleIdList = {}
    else
        self.remoteControlledVehicleIdList = (sproto.vehicleIdList or {})
    end
    if table.IsEqual(oldList, self.remoteControlledVehicleIdList) then
        return
    end
    LogMgr:print_r("RPCGetRemoteControlledVehicleIdListResponse %s", self.remoteControlledVehicleIdList)
    GameEvent:Fire(GameEvent.ON_REFRESH_MAINUI_ALL_SHOW_ARMY)
end
return AvatarMap
