-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\Map\Helper\ArmyHelper.lua
local ArmyHelper = { GetArmyDir = function(self, last, cur)
    local rad = math.atan2((cur.x - last.x), (cur.y - last.y))
    return math.deg(rad)
end, GetArmyDirXZ = function(self, last, cur)
    local rad = math.atan2((cur.x - last.x), (cur.z - last.z))
    return math.deg(rad)
end, GetArmyDirCoord = function(self, lastCoord, curCoord)
    local lx, lz = MapHelper:IntCoordToWorldPoint(lastCoord)
    local nx, nz = MapHelper:IntCoordToWorldPoint(curCoord)
    return self:GetArmyDirXZ({ x = lx, z = lz }, { x = nx, z = nz })
end, GetArmyDirByPos = function(self, lastPos, curCoord)
    local nx, nz = MapHelper:IntCoordToWorldPoint(curCoord)
    return self:GetArmyDirXZ({ x = lastPos.x, z = lastPos.z }, { x = nx, z = nz })
end, Status2Txt = function(self, armyStatus)
    local messageKey = "armyStatus_txt_" .. armyStatus
    if message_message[messageKey] then
        return MessageMgr:FormatMessageByName(messageKey)
    end
    return MessageMgr:FormatMessageByName("armyStatus_txt_chuzheng")
end, GetLeaderId = function(self, heroIdList, leaderId)
    LogMgr:print_r("ArmyHelper:GetLeaderId heroIdList:%s leaderId:%s", heroIdList, leaderId)
    if leaderId == 0 then
        return heroIdList[1]
    end
    for v_6, v_7 in pairs(heroIdList) do
        if v_7 == leaderId then
            return leaderId
        end
    end
    return heroIdList[1]
end, GetHeroMaxLevel = function(self, armyTeam)
    local maxLevel = nil
    for v_6, v_7 in pairs(armyTeam.heroList) do
        local tmpLv = v_7:GetLevel()
        if not maxLevel then
            maxLevel = tmpLv
        else
            maxLevel = math.max(maxLevel, tmpLv)
        end
    end
    return (maxLevel or 0)
end, CalcuTeamPveScore = function(self, armyTeam)
    local armyPointList = Util.Split(game_config_common_config.hero_resource_lv_2_score_army_points.content, ",")
    if not armyPointList or #armyPointList ~= 4 then
        return 0
    end
    local heroAllLv = 0
    local heroAveLv = 0
    local heroNum = 0
    local allTroop = 0
    local aveSkillLevel = 0
    local allSkillLevel = 0
    local allSkillNum = 0
    for v_13, v_14 in pairs((armyTeam:GetHeroList() or {})) do
        heroNum = (heroNum + 1)
        heroAllLv = (heroAllLv + v_14:GetLevel())
        allTroop = (allTroop + v_14:GetTroopNum())
        for v_18, v_19 in pairs(v_14.skillList) do
            allSkillLevel = (allSkillLevel + v_19.level)
            allSkillNum = (allSkillNum + 1)
        end
    end
    aveSkillLevel = math.floor((allSkillLevel / allSkillNum))
    heroAveLv = math.floor((heroAllLv / heroNum))
    local heroLvScore = (armyPointList[CommonConst.ArmyPVEOccupyPowerType.HeroAveLv] * heroAveLv)
    local troopScore = (armyPointList[CommonConst.ArmyPVEOccupyPowerType.TroopNum] * allTroop)
    local skillScore = (armyPointList[CommonConst.ArmyPVEOccupyPowerType.SkillNum] * allSkillNum)
    local skillAveLvScore = (armyPointList[CommonConst.ArmyPVEOccupyPowerType.SkillAveLv] * aveSkillLevel)
    local allScore = (((heroLvScore + troopScore) + skillScore) + skillAveLvScore)
    LogMgr:print_r("army pve occupy score heroLvScore %s troopScore %s skillScore %s skillAveLvScore %s allScore %s", heroLvScore, troopScore, skillScore, skillAveLvScore, allScore)
    return allScore, allTroop
end, GetAttackPveEnemyInfoLvType = function(self, resLevel, allScore, allTroop)
    local lvCfg = guard_level[resLevel]
    if allTroop < lvCfg.challengeMinTroop then
        return CommonConst.ArmyPVEEnemyInfoLvType.Strong
    end
    local TroopGap1 = lvCfg.TroopGap1
    if TroopGap1 < allScore then
        return CommonConst.ArmyPVEEnemyInfoLvType.Easy
    end
    local TroopGap2 = lvCfg.TroopGap2
    if TroopGap2 < allScore then
        return CommonConst.ArmyPVEEnemyInfoLvType.NotWeak
    end
    local TroopGap3 = lvCfg.TroopGap3
    if TroopGap3 < allScore then
        return CommonConst.ArmyPVEEnemyInfoLvType.Normal
    end
    return CommonConst.ArmyPVEEnemyInfoLvType.Strong
end, CalcuTeamTroopFillData = function(self, allTroop, armyTeam)
    local req = {}
    local armyInfo = {}
    for v_8, v_9 in pairs((armyTeam.heroList or {})) do
        armyInfo[v_9:GetID()] = { index = v_9:GetIndex(), curTroop = v_9:GetTroopNum(), maxTroop = ClientProxy:GetHeroMaxTroopNum(v_9:GetID()) }
    end
    local ret = Util.GetAverageTroop(armyInfo, allTroop)
    for v_9, v_10 in pairs(armyTeam.heroList) do
        if ret and ret[v_10.index] then
            local maxDiff = (ClientProxy:GetHeroMaxTroopNum(v_10:GetID()) - v_10:GetTroopNum())
            local hdata = { heroUniqueID = v_10:GetID(), addTroopNum = math.min(ret[v_10.index], maxDiff) }
            table.insert(req, hdata)
        end
    end
    return req
end, CanCombatTraining = function(self, armyTeam)
    local armyStatus = armyTeam:GetArmyStatus()
    if armyStatus ~= CommonConst.SCENEARMYSTATUS.INSTRUCT then
        return false, "Message_not_in_main_city_cant_combat_training"
    end
    if armyTeam:IsExistTargetStateHero(CommonConst.HeroState.SeriouslyInjured) then
        return false, "Message_hero_injured_cant_combat_training"
    end
    return true
end, GetNthGuardIdByGroupId = function(self, groupId, n)
    local cfg = guard_group[groupId]
    if cfg == nil or cfg.guardId_pool == nil then
        return 0
    end
    local size = #cfg.guardId_pool
    return cfg.guardId_pool[(((n - 1) % size) + 1)]
end, IsFriendByRelationType = function(self, relationType)
    return relationType == CommonConst.RelationType.Own or relationType == CommonConst.RelationType.OwnUnion or relationType == CommonConst.RelationType.FriendUnion or relationType == CommonConst.RelationType.FactionFriend
end }
return ArmyHelper
