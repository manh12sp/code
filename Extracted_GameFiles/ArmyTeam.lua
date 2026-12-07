-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScriptsCommon\common\ArmyTeam\ArmyTeam.lua
local HeroObj = require("heros.HeroObj")
local ArmyTeam = BaseClass("ArmyTeam")
local LogManager = require("common_lib.LogManager")
local CommonConst = require("common_lib.CommonConst")
local BattleResultHelper = require("common_lib.BattleResultHelper")
local ArmyTeamCommonMethod = require("ArmyTeam.ArmyTeamCommonMethod")
local ArmsAdvancedHelper = require("heros.ArmsAdvancedHelper")
local ShareHeroObj = require("heros.ShareHeroObj")
local GrammarHelper = require("common_lib.GrammarHelper")
local SoulFormatHelper = require("SoulFormation.SoulFormatHelper")
for v_13, v_14 in pairs(ArmyTeamCommonMethod.CommonMethodList) do
    ArmyTeam[v_14] = ArmyTeamCommonMethod[v_14]
end
for v_13, v_14 in pairs(ArmyTeamCommonMethod.AvatarArmyMethodList) do
    ArmyTeam[v_14] = ArmyTeamCommonMethod[v_14]
end
ArmyTeam.Constructor = function(self, armyTeamData)
    self.logger = LogManager.New("ArmyTeam")
    self:InitFromData(armyTeamData)
end
ArmyTeam.InitFromData = function(self, armyTeamData)
    if not armyTeamData then
        return
    end
    ArmyTeamCommonMethod:InitCommonFromData(self, armyTeamData)
    self.number = (armyTeamData.number or 0)
    self.ID = armyTeamData.ID
    self.heroList = {}
    self:InitHeroData(armyTeamData)
    self:InitArmyData(armyTeamData)
    self:ParseGameEvent()
end
ArmyTeam.InitHeroData = function(self, armyTeamData)
    for v_5, v_6 in ipairs((armyTeamData.heroList or {})) do
        if IsClass(v_6) then
            self.logger:debug("is class")
            table.insert(self.heroList, v_6)
        else
            self.logger:debug("is data")
            table.insert(self.heroList, HeroObj.New(v_6))
        end
    end
end
ArmyTeam.InitArmyData = function(self, armyTeamData)
    self.armyHexagramList = (armyTeamData and armyTeamData.armyHexagramList or {})
end
ArmyTeam.OnDestroy = function(self)
    for v_4, v_5 in pairs(self.heroList) do
        v_5:Destroy()
    end
    self.heroList = {}
end
ArmyTeam.InitAvatarHero = function(self, heroList)
    self.heroList = {}
    for v_5, v_6 in ipairs((heroList or {})) do
        table.insert(self.heroList, v_6)
    end
end
ArmyTeam.InitSceneHero = function(self, heroList)
    self.heroList = {}
    for v_5, v_6 in ipairs((heroList or {})) do
        table.insert(self.heroList, HeroObj.New(v_6))
    end
end
ArmyTeam.WritePropData = function(self)
    local ret = {}
    ArmyTeamCommonMethod:WriteArmyCommonData(self, ret)
    ret.ID = self.ID
    ret.number = self.number
    ret.heroList = {}
    for v_5, v_6 in pairs(self.heroList) do
        table.insert(ret.heroList, { ID = v_6:GetID() })
    end
    ret.armyHexagramList = {}
    for i_5 = 1, 3 do
        ret.armyHexagramList[i_5] = (self.armyHexagramList[i_5] or 0)
    end
    return ret
end
ArmyTeam.AddHero = function(self, index, hero)
    hero.index = index
    table.insert(self.heroList, hero)
    hero:SetTroopNum(math.max(hero:GetTroopNum(), CommonConst.ARMY_HERO_FREE_REDIF_NUM))
end
ArmyTeam.GetHexagramList = function(self)
    return (self.armyHexagramList or {})
end
ArmyTeam.InstallHexagram = function(self, index, hexagramId)
    self.armyHexagramList[index] = hexagramId
end
ArmyTeam.UnInstallHexagramByUniqueId = function(self, uniqueId)
    for v_5, v_6 in pairs((self.armyHexagramList or {})) do
        if v_6 == uniqueId then
            self.armyHexagramList[v_5] = nil
            break
        end
    end
end
ArmyTeam.UnInstallHexagram = function(self, index)
    self.armyHexagramList[index] = nil
end
ArmyTeam.ExpelHero = function(self, index, keepTroop)
    local troop_num = 0
    local ret = {}
    local hero = nil
    for v_9, v_10 in ipairs(self.heroList) do
        if v_10.index == index then
            hero = v_10
        else
            table.insert(ret, v_10)
        end
    end
    if not keepTroop and hero then
        troop_num = math.max(0, (hero:GetTroopNum() - CommonConst.ARMY_HERO_FREE_REDIF_NUM))
        hero:SetTroopNum(CommonConst.ARMY_HERO_FREE_REDIF_NUM)
    end
    if hero then
        hero.index = 0
    end
    self.heroList = ret
    return troop_num
end
ArmyTeam.CheckHeroUsed = function(self, heroID)
    for v_5, v_6 in ipairs(self.heroList) do
        if v_6:GetHeroId() == heroID then
            return v_6.index
        end
    end
end
ArmyTeam.GetHeroByIndex = function(self, index)
    for v_5, v_6 in ipairs(self.heroList) do
        if v_6:GetIndex() == index then
            return v_6
        end
    end
    return nil
end
ArmyTeam.GetNumber = function(self)
    return self.number
end
ArmyTeam.SetNumber = function(self, number)
    self.number = number
end
ArmyTeam.GetTeamStatus = function(self)
    return self.armyStatus
end
ArmyTeam.GetHeroList = function(self)
    return self.heroList
end
ArmyTeam.HasHero = function(self, heroId)
    for v_5, v_6 in pairs(self.heroList) do
        if v_6:GetHeroId() == heroId then
            return true
        end
    end
    return false
end
ArmyTeam.GetBattleInfo = function(self, sceneTroopInfoList, proxy)
    sceneTroopInfoList = (sceneTroopInfoList or {})
    local heroList = {}
    for i_7 = 1, 3 do
        local hero = self:GetHeroByIndex(i_7)
        if hero then
            local troopNum = (sceneTroopInfoList[i_7] and sceneTroopInfoList[i_7].troop_num or hero:GetTroopNum())
            if 0 < troopNum then
                table.insert(heroList, hero:GetBattleInfo(sceneTroopInfoList[i_7], proxy))
            end
        end
    end
    return heroList
end
ArmyTeam.GetBattleExtraInfo = function(self, proxy)
    local heroList = {}
    for i_6 = 1, 3 do
        local hero = self:GetHeroByIndex(i_6)
        if hero then
            table.insert(heroList, hero:GetBattleExtraInfo(proxy))
        end
    end
    return heroList
end
ArmyTeam.GetSumMaxTroopNum = function(self)
    local ret = 0
    for v_5, v_6 in pairs(self.heroList) do
        if 0 < v_6:GetMaxTroopNum() then
            ret = (ret + v_6:GetMaxTroopNum())
        end
    end
    return ret
end
ArmyTeam.CheckHaveHero = function(self)
    for v_4, v_5 in pairs(self.heroList) do
        return true
    end
    return false
end
ArmyTeam.CheckValidHeroAndSkill = function(self)
    for v_4, v_5 in pairs(self.heroList) do
        if v_5:IsInTargetState(CommonConst.HeroState.Invalid) then
            return false
        end
        for v_9, v_10 in pairs(v_5:GetSkillList()) do
            if v_10:IsInTargetState(CommonConst.SkillState.Invalid) then
                return false
            end
        end
    end
    return true
end
ArmyTeam.GetIndexKeyHeroIdValue = function(self)
    local ret = {}
    for v_5, v_6 in pairs(self:GetHeroList()) do
        ret[v_6:GetIndex()] = v_6:GetHeroId()
    end
    return ret
end
ArmyTeam.CheckTeamIsFull = function(self)
    return self.heroList and CommonConst.TEAM_HERO_MAX_NUM <= #self.heroList
end
ArmyTeam.CheckTeamIsEmpty = function(self)
    return not self.heroList or #self.heroList == 0
end
ArmyTeam.BattleResult = function(self, battleResult)
    for v_5, v_6 in pairs(battleResult.army_member) do
        local hero_id = v_6.heros_id
        local heroObj = self:GetHeroByHeroId(hero_id)
        if heroObj then
            local nowTroop = heroObj:GetTroopNum()
            local oTroopNum = BattleResultHelper:GetOriginTroopNum(v_6)
            local addTroop = (nowTroop - oTroopNum)
            local btWoundNum = BattleResultHelper:GetHeroWoundNum(v_6)
            local btTroopNum = (BattleResultHelper:GetTroopNum(v_6) or 0)
            heroObj:SetWoundNum((heroObj:GetWoundNum() + btWoundNum))
            heroObj:SetTroopNum((btTroopNum + addTroop))
            if btTroopNum <= 0 then
                heroObj:SeTargetState(CommonConst.HeroState.SeriouslyInjured)
            end
            self.logger:info("BattleResult last hero_id:%s ID:%s now statusNum:%s addTroop:%s troopNum:%s wound_num:%s oTroopNum:%s btWoundNum:%s btTroopNum:%s***", hero_id, heroObj.ID, heroObj.heroState, addTroop, heroObj:GetTroopNum(), heroObj:GetWoundNum(), oTroopNum, btWoundNum, btTroopNum)
        end
    end
end
ArmyTeam.RecoverTeam = function(self)
    for v_4, v_5 in pairs(self.heroList) do
        v_5:SetTroopNum(math.max(CommonConst.ARMY_HERO_FREE_REDIF_NUM, (v_5:GetTroopNum() + v_5:GetWoundNum())))
        v_5:SetWoundNum(0)
    end
end
ArmyTeam.GetTargetStatesDesc = function(self)
    if self:IsExistTargetStateHero(CommonConst.HeroState.SeriouslyInjured) then
        return MessageMgr:FormatMessageByName("ArmyTeam_273_1"), CommonConst.HeroState.SeriouslyInjured, "#F05656"
    end
    if self:IsExistTargetStateHero(CommonConst.HeroState.Fatigue) then
        return MessageMgr:FormatMessageByName("ArmyTeam_276_1"), CommonConst.HeroState.Fatigue, "#F05656"
    end
    return nil
end
ArmyTeam.GetHeroNameByIdx = function(self, index)
    index = (index or 1)
    for v_5, v_6 in pairs(self.heroList) do
        if v_6.index == index then
            return v_6:GetHeroName()
        end
    end
    return "notFind"
end
ArmyTeam.GetArmyId = function(self)
    return self.ID
end
ArmyTeam.CheckInjuries = function(self)
    for v_4, v_5 in pairs(self.heroList) do
        if 0 < v_5:GetWoundNum() then
            return true
        end
    end
    return false
end
ArmyTeam.GetTotalWoundNum = function(self)
    local rt = 0
    for v_5, v_6 in pairs(self.heroList) do
        rt = (rt + v_6:GetWoundNum())
    end
    return rt
end
ArmyTeam.ClearBattleLimitCost = function(self)
    for v_4, v_5 in pairs(self.heroList) do
        v_5.battleEnergyCostLimit = 0
    end
end
ArmyTeam.GetCamp = function(self)
    local camp = nil
    local groupToCnt = {}
    for v_6, v_7 in pairs(self.heroList) do
        local gId = v_7:GetGroup()
        local cnt = ((groupToCnt[gId] or 0) + 1)
        if 3 <= cnt then
            camp = gId
            break
        else
            if 2 <= cnt then
                camp = gId
            end
        end
        groupToCnt[gId] = cnt
    end
    return camp
end
ArmyTeam.GetSoliderBuffType = function(self)
    local typeToCnt = {}
    local soliderType = nil
    local endFix = nil
    local n = nil
    for v_8, v_9 in pairs(self.heroList) do
        local gId = ArmsAdvancedHelper:GetArmyTypeForHero(v_9)
        local cnt = ((typeToCnt[gId] or 0) + 1)
        if 3 <= cnt then
            soliderType = gId
            endFix = "three"
            n = 3
            break
        else
            if 2 <= cnt then
                soliderType = gId
                endFix = "two"
                n = 2
            end
        end
        typeToCnt[gId] = cnt
    end
    if not endFix or not soliderType then
        return nil, nil
    end
    local buffName = CommonConst.ArmyType2Prefix[soliderType] .. "_buff_" .. endFix
    local buffId = tonumber((game_config_battle_config[buffName] and tonumber(game_config_battle_config[buffName].content)))
    return soliderType, buffId, n
end
ArmyTeam.GetCampBuffPercent = function(self)
    local groupToCnt = {}
    local tag = nil
    local n = nil
    local targetGid = 0
    for v_8, v_9 in pairs(self.heroList) do
        local gId = v_9:GetGroup()
        local cnt = ((groupToCnt[gId] or 0) + 1)
        if 3 <= cnt then
            tag = "three"
            n = 3
            targetGid = gId
            break
        else
            if 2 <= cnt then
                tag = "two"
                n = 2
                targetGid = gId
            end
        end
        groupToCnt[gId] = cnt
    end
    if tag == nil then
        local _tbl_1 = { 0, [2] = targetGid, [3] = (n or 0) }
        return _tbl_1
    end
    local cg = (game_config_battle_config[string.format("%s%s", "country_properties_", tag)] or {})
    local _tbl_2 = {}
    _tbl_2[1] = (tonumber(cg.content) or 0)
    _tbl_2[2] = targetGid
    _tbl_2[3] = (n or 0)
    return _tbl_2, n
end
ArmyTeam.GetHeroFateIDList = function(self)
    local rt = {}
    for v_5, v_6 in pairs(self.heroList) do
        table.insert(rt, v_6:GetHeroId())
    end
    return Util.GetFateSatisfiedIDList(rt)
end
ArmyTeam.SimpleGetHeroFateIDList = function(self, extraFateInfo, extraAddFateInfo, spUnlockFateDict)
    local rt = {}
    for v_8, v_9 in pairs(self.heroList) do
        table.insert(rt, v_9:GetHeroId())
    end
    return Util.SimpleGetFateSatisfiedIDList(rt, self, extraFateInfo, extraAddFateInfo, spUnlockFateDict)
end
ArmyTeam.IsActiveFate = function(self)
    return 0 < table.Length(self:SimpleGetHeroFateIDList())
end
ArmyTeam.IsActiveInfluenceAdditionList = function(self)
    local buffList = self:GetInfluenceAdditionBuffList()
    return 0 < #buffList
end
ArmyTeam.GetInfluenceAdditionBuffList = function(self)
    if not Util.IsOpenInfluenceTalent() then
        return {}
    end
    local heroList = self:GetHeroList()
    if not heroList then
        return {}
    end
    local groupNum = {}
    local genderNum = {}
    local relationship = self:IsActiveFate()
    for v_8, v_9 in ipairs(heroList) do
        local groupId = v_9:GetGroup()
        local gender = v_9:GetGender()
        groupNum[groupId] = ((groupNum[groupId] or 0) + 1)
        genderNum[gender] = ((genderNum[gender] or 0) + 1)
    end
    local context = {}
    context.groupNum1 = (groupNum[1] or 0)
    context.groupNum2 = (groupNum[2] or 0)
    context.groupNum3 = (groupNum[3] or 0)
    context.groupNum4 = (groupNum[4] or 0)
    context.genderNum0 = (genderNum[0] or 0)
    context.genderNum1 = (genderNum[1] or 0)
    context.relationship = relationship
    local buffList = {}
    for v_10, v_11 in pairs(influence_team_addition_buff) do
        if ClientProxy:GetBuffMgr():CheckExistBuffByCfgId(v_11.id) then
            local isUse = true
            if v_11.Usable then
                local rt = GrammarHelper:Parse("influence_team_addition_buff", "Usable", v_11.Usable, context)
                if not rt then
                    isUse = false
                    LogMgr:error("influence_team_addition_buff rt is nil maybe error, buff:%s", v_11.id)
                else
                    isUse = rt.tValue[1]
                end
            end
            if isUse then
                table.insert(buffList, v_11)
            end
        end
    end
    return buffList
end
ArmyTeam.IsActiveSpecialArmsEffect = function(self)
    local armsIdInfo = self:GetSpecialArmsIdInfo()
    local heroList = self:GetHeroList()
    local activeAnyOne = false
    for v_7, v_8 in pairs(armsIdInfo) do
        local isEnable, effectId = ArmsAdvancedHelper:IsArmsEffectActive(heroList, v_7)
        activeAnyOne = (activeAnyOne or isEnable)
    end
    return activeAnyOne
end
ArmyTeam.GetSpecialArmsIdInfo = function(self)
    if not self.GetHeroList then
        return
    end
    local heroList = self:GetHeroList()
    local specialList = {}
    for v_6, v_7 in pairs(heroList) do
        local armsId = v_7:GetArmsAdvancedId()
        local isSpecialArms = ArmsAdvancedHelper:CheckIsSpecialArms(armsId)
        if isSpecialArms then
            specialList[armsId] = v_7:GetHeroId()
        end
    end
    return specialList
end
ArmyTeam.GetHeroListByGroup = function(self, groupId)
    local rt = {}
    for i_6 = 1, #self.heroList do
        if self.heroList[i_6]:GetGroup() == groupId then
            table.insert(rt, self.heroList[i_6])
        end
    end
    return rt
end
ArmyTeam.GetCityArmyInfo = function(self)
    local rt = { armyId = self.ID, morale = self.morale, maxMorale = self.maxMorale, minMorale = self.minMorale, belong = self.belong, curBelong = self.curBelong, curBelongTime = self.curBelongTime, massBuildId = self.massBuildId, armyStatus = self.armyStatus, runGameEvent = self.runGameEvent, leaderId = self.leaderId, seasonOSData = self:GetClientSeasonOSData() }
    if IS_SERVER then
        return rt
    end
    rt.firstHeroName = self:GetLeaderName()
    rt.energy = self:GetTeamEnergy()
    rt.maxEnergy = self:GetTeamMaxEnergy()
    return rt
end
ArmyTeam.UpdateCityArmyInfo = function(self, armyInfo)
    self.morale = (armyInfo.morale or self.morale)
    self.maxMorale = (armyInfo.maxMorale or self.maxMorale)
    self.minMorale = (armyInfo.minMorale or self.minMorale)
    self.belong = (armyInfo.belong or 0)
    self.curBelong = (armyInfo.curBelong or 0)
    self.curBelongTime = (armyInfo.curBelongTime or 0)
    self.massBuildId = (armyInfo.massBuildId or 0)
    self.armyStatus = (armyInfo.armyStatus or CommonConst.SCENEARMYSTATUS.NONE)
    self.runGameEvent = armyInfo.runGameEvent
    self.leaderId = armyInfo.leaderId
    self.seasonOSData = armyInfo.seasonOSData
    self:ParseGameEvent()
end
ArmyTeam.ParseGameEvent = function(self)
    if IS_CLIENT then
        if self.runGameEvent then
            self.runGameEventUnpack = ArmyGEHelper:Create(self.runGameEvent)
        else
            self.runGameEventUnpack = nil
        end
    end
end
ArmyTeam.GetCurTroopNum = function(self)
    local ret = 0
    for v_5, v_6 in pairs(self.heroList) do
        ret = (ret + v_6:GetTroopNum())
    end
    return ret
end
ArmyTeam.GetCurSkillNum = function(self)
    local ret = 0
    for v_5, v_6 in pairs(self.heroList) do
        ret = (ret + (v_6:GetHeroSkillNum() - 1))
    end
    return ret
end
ArmyTeam.WriteBIData = function(self)
    local ret = { number = self.number, heroData = {} }
    for v_5, v_6 in pairs(self.heroList) do
        local data = { level = v_6:GetLevel(), name = heros_heros[v_6:GetHeroId()].name, id = v_6:GetHeroId() }
        ret.heroData[v_6.index] = data
    end
    return ret
end
ArmyTeam.CheckAllHeroLimitLevel = function(self)
    for i_4 = 1, 3 do
        local hero = self:GetHeroByIndex(i_4)
        if hero and not hero:CheckHeroLimitLevel() then
            return false
        end
    end
    return true
end
ArmyTeam.HaveTopThreeExpHero = function(self, top)
    if top[3] == -1 then
        return true
    end
    for i_5 = 1, 3 do
        local hero = self:GetHeroByIndex(i_5)
        if hero ~= nil and top[3] <= hero:GetLevel() then
            return true
        end
    end
    return false
end
ArmyTeam.GetExternalArmyInfo = function(self)
    local ret = { armyId = self:GetArmyId(), heroList = {}, formationId = self:GetFormationId(), armyStatus = self:GetArmyStatus(), maxMorale = self:GetMaxMorale(), minMorale = self:GetMinMorale(), morale = self:GetMorale() }
    for v_5, v_6 in pairs(self.heroList) do
        table.insert(ret.heroList, v_6:GetExternalHeroInfo())
    end
    return ret
end
ArmyTeam.WriteShareData = function(self)
    local ret = {}
    local heroList = {}
    for v_6, v_7 in pairs(self.heroList) do
        local shareHero = ShareHeroObj.New(v_7:WritePropData())
        local warBookList = ClientProxy:GetHeroEffectWarbook(v_7:GetHeroId())
        shareHero:InitWarBookListByEffectWarBookData(warBookList)
        local data = shareHero:WriteShareData()
        data.enlighten = 0
        table.insert(heroList, data)
    end
    ret.heroList = heroList
    ret.formationId = self:GetFormationId()
    ret.armyShareHexagramList = self:GetHexagramListTypeID()
    ret.battleBoatShareInfo = self:GetBattleBoatShareInfo()
    ret.formationAccessoriesShareInfo = self:GetFormationAccessoriesShareInfo()
    return ret
end
ArmyTeam.WriteShareDataByServer = function(self, soul)
    local ret = {}
    local heroList = {}
    for v_7, v_8 in pairs(self.heroList) do
        local shareHero = ShareHeroObj.New(v_8:WritePropData())
        if soul then
            shareHero:InitWarBookListByEffectWarBookData((soul:GetHeroEffectWarbook(v_8:GetHeroId(), v_8:GetID()) or {}))
        end
        local data = shareHero:WriteShareDataByServer()
        data.enlighten = 0
        table.insert(heroList, data)
    end
    ret.heroList = heroList
    ret.formationId = self:GetFormationId()
    return ret
end
ArmyTeam.GetHexagramListTypeID = function(self)
    local ret = {}
    if ClientProxy:CheckBaGuaIsOpen() then
        for i_5 = 1, 3 do
            if self.armyHexagramList then
            else
                local itemID = 0
            end
            local quality = 0
            local item = ClientProxy.itemManager:GetItemByUniqueId(self.armyHexagramList)
            table.insert(ret, { id = self.armyHexagramList, quality = quality })
        end
    end
    return ret
end
ArmyTeam.GetBattleBoatShareInfo = function(self)
    if not ClientProxy:IsPersonalBattleBoatOpen() then
        return nil
    end
    if not ClientProxy:IsPersonalBattleBoatGlobalTaskEnough() then
        return nil
    end
    local battleBoatInfo = { boatType = ClientProxy:GetArmyTeamBoatType(self:GetNumber()), partList = {} }
    for i_5 = 1, 3 do
        local parId = (ClientProxy:GetEquipBoatPartIdByTeamNumber(self:GetNumber(), i_5) or 0)
        table.insert(battleBoatInfo.partList, parId)
    end
    return battleBoatInfo
end
ArmyTeam.GetFormationAccessoriesShareInfo = function(self)
    if not ClientProxy:IsSoulFormatOpen() then
        return nil
    end
    local teamNumber = self:GetNumber()
    local equippedList = (ClientProxy:GetSoulFormatItemsByTeam(teamNumber) or {})
    local addedItem = {}
    local shareInfo = { itemList = {}, itemSetList = {} }
    for v_8, v_9 in ipairs(equippedList) do
        local itemId = v_9:GetId()
        if itemId and 0 < itemId and not addedItem[itemId] and SoulFormatHelper:IsMatchFormation(itemId, self:GetFormationId()) then
            addedItem[itemId] = true
            table.insert(shareInfo.itemList, itemId)
            table.insert(shareInfo.itemSetList, { slotIndex = v_9:GetSlotId(), itemId = itemId })
            if 3 <= #shareInfo.itemList then
                break
            end
        end
    end
    if #shareInfo.itemList <= 0 then
        return nil
    end
    return shareInfo
end
ArmyTeam.GetHeroBondData = function(self)
    local bondData = (self.seasonOSData and self.seasonOSData.heroBondData or nil)
    if bondData and 0 < bondData.bondId then
        -- [unhandled ISTC A=2 B=0 C=1 D=1]
    else
    end
    return r2
end
return ArmyTeam
