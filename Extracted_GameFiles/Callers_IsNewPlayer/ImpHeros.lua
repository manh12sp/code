-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\Proxy\AvatarMembers\ImpHeros.lua
local AvatarMember = {}
local Util = require("common_lib.Util")
local Hero = require("heros.AvatarHeroObj")
local HeroHelper = require("heros.HeroHelper")
local EquipmentHelper = require("Backpack.EquipmentHelper")
local maxEnergy = tonumber(game_config_common_config.max_energy.content)
local AvatarHeroObj = require("heros.AvatarHeroObj")
local GVGHelper = require("GVG.GVGHelper")
local RedDotHelper = require("RedDot.RedDotHelper")
local ArmsAdvancedHelper = require("heros.ArmsAdvancedHelper")
local ErrorCodeHelper = require("CommonHelper.ErrorCodeHelper")
Property(AvatarMember, "heroLvExchangeFreeCount", DataTypes.Int32Type, 0, Property.SyncToClientAndPersistent)
Property(AvatarMember, "heroLvExchangeUseMoneyCount", DataTypes.Int32Type, 0, Property.SyncToClientAndPersistent)
Property(AvatarMember, "heroLvExchangeUseItemCount", DataTypes.Int32Type, 0, Property.SyncToClientAndPersistent)
Property(AvatarMember, "heroLvExchangeCountBonusByLargeMonthlyCard", DataTypes.BoolType, false, Property.SyncToClientAndPersistent)
Property(AvatarMember, "heroResetUseDiscountCountWeekly", DataTypes.Int32Type, 0, Property.SyncToClientAndPersistent)
Property(AvatarMember, "heroResetCountWeekly", DataTypes.Int32Type, 0, Property.SyncToClientAndPersistent)
Property(AvatarMember, "timeLimitHeroMap", DataTypes.VariableIntToIntType, {}, Property.SyncToClientAndPersistent)
Property(AvatarMember, "gAddTroopMax", DataTypes.Int32Type, 0, Property.SyncToClientAndPersistent)
AvatarMember.__CtorComp__ = function(self)
    self.heroList = {}
    self.heroMap = {}
    self.armsAdvancedUnlockedInfo = {}
    self.armyAddInfo = {}
    self.armyPveOccupyPointType2List = nil
    self.specialExtraArms = {}
    self.heroFeatureGroupInfo = {}
    self.newHeroIdMap = {}
    self.suitableForgeInfo = {}
    GameEvent:Register(GameEvent.TRIGGER_TYPE_MAX_ENERGY_CHANGE, self, self.OnMaxEnergyChange)
end
AvatarMember.OnReConnectHeros = function(self)
    self:CallServer("RPCGetAllAvatarHero")
end
AvatarMember.RPCGetAllAvatarHero = function(self)
    self.heroList = {}
    self:CallServer("RPCGetAllAvatarHero")
end
AvatarMember.RPCGetAllAvatarHeroResponse = function(self, msgId, sproto)
    local heroIdDic = {}
    for v_7, v_8 in pairs(sproto.heroList) do
        if self:ContainsHero(v_8) then
            local hero = self:GetHeroByUniqueID(v_8.ID)
            hero:InitFromData(v_8)
            self:InitSkillList(hero, v_8.skillList)
        else
            local hero = Hero.New(v_8)
            self:InitSkillList(hero, v_8.skillList)
            table.insert(self.heroList, hero)
            if not self.heroMap then
                self.heroMap = {}
            end
            self.heroMap[hero.heroID] = hero
        end
        heroIdDic[v_8.heroID] = true
    end
    self:RefreshHeroIconData()
    GameEvent:Fire(GameEvent.ON_HERO_INFO_UPDATE, heroIdDic)
end
AvatarMember.InitSkillList = function(self, hero, skillList)
    for v_6, v_7 in pairs((skillList or {})) do
        if v_7.position ~= 1 then
            local skillObj = self:GetAvatarSkillBySkillID(v_7.skillId)
            hero:AddSkill(skillObj, v_7.position)
        end
    end
end
AvatarMember.ContainsHero = function(self, hero)
    return (self.heroMap and self.heroMap[hero.heroID])
end
AvatarMember.HaveHeroById = function(self, heroId)
    return self.heroMap and self.heroMap[heroId]
end
AvatarMember.GetDefaultMaxEnergy = function(self)
    return (maxEnergy + (self:GetBuffMgr():GetEffect(Effect.PHYSIC_MAX_CHANGE_NUM0) or 0))
end
AvatarMember.OnMaxEnergyChange = function(self)
    for v_4, v_5 in pairs(self.heroList) do
        v_5:SetMaxEnergy(self:GetDefaultMaxEnergy())
    end
end
AvatarMember.GetHeroByHeroId = function(self, heroId)
    return { [1] = self.heroMap[heroId] }
end
AvatarMember.GetHeroNum = function(self, filterQuality)
    local heros = self:GetAllLegalHero(true)
    local ret = {}
    if filterQuality then
        for v_7, v_8 in pairs(heros) do
            if v_8:GetQuality() == filterQuality then
                table.insert(ret, v_8)
            end
        end
    else
        ret = heros
    end
    return table.Length(ret)
end
AvatarMember.GetTotalHeroNum = function(self)
    local ret = #HeroAndSkillHelper:GetAllSeasonHeros()
    local has = self:GetHeroNum()
    if has < ret then
        -- [unhandled ISTC A=3 B=0 C=1 D=1]
    else
    end
    return HeroAndSkillHelper
end
AvatarMember.HeroFreePosition = function(self)
    return CommonConst.HEROMAXNUM
end
AvatarMember.RPCNotifyHeroResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCNotifyHeroResponse:sproto:%s", sproto)
    local newHeroIdList = {}
    for v_7, v_8 in pairs(sproto.heroList) do
        local find = false
        if self.heroMap[v_8.heroID] then
            for v_13, v_14 in pairs(self.heroList) do
                if v_14:GetID() == v_8.ID then
                    v_14:InitFromData(v_8)
                    self:InitSkillList(v_14, v_8.skillList)
                    self.heroMap[v_8.heroID] = v_14
                    find = true
                    break
                end
            end
        end
        if not find then
            local hero = Hero.New(v_8)
            table.insert(self.heroList, hero)
            table.insert(newHeroIdList, hero:GetHeroId())
            self.heroMap[hero.heroID] = hero
        end
    end
    for v_7, v_8 in ipairs(newHeroIdList) do
        ClientProxy:RefreshHeroDetailRedDot(v_8)
        self.newHeroIdMap[v_8] = true
    end
    self:RefreshHeroIconData()
    GameEvent:Fire(GameEvent.ON_HERO_LIST_CHANGE)
end
AvatarMember.RPCDestroyHeroResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCDestroyHeroResponse:sproto:%s", sproto)
    for v_6, v_7 in pairs(sproto.heroUniqueIDList) do
        for v_11, v_12 in pairs(self.heroList) do
            if v_12:GetID() == v_7 then
                for i_16 = 2, 3 do
                    local skill = v_12:GetHeroSkillByPos(i_16)
                    if skill then
                        local avatarskill = self:GetAvatarSkillBySkillID(skill:GetID())
                        avatarskill:DelUserByHeroUniqueID(v_12:GetID())
                    end
                end
                v_12:Destroy()
                table.remove(self.heroList, v_11)
                self.heroMap[v_12.heroID] = nil
                break
            end
        end
    end
    GameEvent:Fire(GameEvent.ON_DESTROY_HERO, sproto.heroUniqueIDList)
    GameEvent:Fire(GameEvent.ON_HERO_LIST_CHANGE)
end
AvatarMember.GetAllLegalHero = function(self, ignoreTeam, filterStory, filterCustomHero, filterLimit)
    local ret = {}
    for v_9, v_10 in pairs((self.heroList or {})) do
        if (not ignoreTeam or not ignoreTeam and v_10:GetIndex() == 0) and heros_heros[v_10:GetHeroId()].is_show == 1 and (filterStory or filterStory and not v_10:IsStoryHero()) and (filterCustomHero or filterCustomHero and not v_10:IsCustomHero()) and (not filterLimit or v_10:IsStoryHero() or not v_10:IsInTargetState(CommonConst.HeroState.TimeLimit)) then
            table.insert(ret, v_10)
        end
    end
    return ret
end
AvatarMember.GetAllResetHero = function(self)
    local ret = {}
    for v_5, v_6 in pairs((self.heroList or {})) do
        if self:CheckHeroReset(v_6:GetID()) then
            local oneHero = AvatarHeroObj.New(v_6:WritePropData())
            table.insert(ret, oneHero)
        end
    end
    return ret
end
AvatarMember.RPCHeroEvolution = function(self, choosedHero)
    self:CallServer("RPCHeroEvolution", { choosedHero = choosedHero })
end
AvatarMember.RPCHeroEvolutionResponse = function(self, msgId, sproto)
    if sproto.code == ErrCode.SUCCESS then
        for v_6, v_7 in pairs(sproto.choosedHero) do
            local choosedOne = self:GetHeroByUniqueID(v_7.key)
            choosedOne:AddEvolutionLevel((v_7.val - choosedOne:GetEvolutionLevel()))
            self:RefreshHeroDetailRedDot(choosedOne:GetHeroId())
            if choosedOne:GetQuality() == CommonConst.HeroQuality.S and 1 <= v_7.val then
                SDKMgr:OneSDK_TrackEventAtFirstTime("adCommonReport", "game", nil, { action = "sg_gold_hero_got_red" })
            end
        end
        GameEvent:Fire(GameEvent.ON_HERO_EVOLUTION_SUCCESS, sproto.choosedHero)
    else
        MessageMgr:ShowErrorCode(sproto.code)
    end
    GameEvent:Fire(GameEvent.ON_HERO_EVOLUTION_RET)
end
AvatarMember.RPCHeroAwake = function(self, heroUniqueID, expendedHeros) end
AvatarMember.RPCHeroAwakeResponse = function(self, msgId, sproto)
    if sproto.code == ErrCode.SUCCESS then
        local choosedHero = self:GetHeroByUniqueID(sproto.choosedHero)
        for v_7, v_8 in pairs(sproto.medicineResidue) do
            table.insert(choosedHero.wakeupIDList, v_8)
        end
        GameEvent:Fire(GameEvent.ON_HERO_LIST_CHANGE)
        GameEvent:Fire(GameEvent.ON_HERO_AWAKE_SUCCESS)
    else
        MessageMgr:ShowErrorCode(sproto.code)
    end
end
AvatarMember.RPCHeroWarbookUnlock = function(self, heroUniqueID, index)
    self:CallServer("RPCHeroWarbookUnlock", { heroUniqueID = heroUniqueID, index = index })
end
AvatarMember.RPCHeroWarbookUnlockResponse = function(self, msgId, sproto)
    if sproto.code == ErrCode.SUCCESS then
        local hero = self:GetHeroByUniqueID(sproto.heroUniqueID)
        local index = 1
        for v_8, v_9 in pairs((sproto.warbookLock or {})) do
            hero.warbookLock[v_9.index] = (v_9.idList or {})
            if 0 < table.Length(v_9.idList) then
                index = math.max(index, v_9.index)
            end
        end
        GameEvent:Fire(GameEvent.ON_HERO_WARBOOK_UNLOCKED)
        GameEvent:Fire(GameEvent.ON_OPEN_WARBOOK_LIST, index)
    else
        MessageMgr:ShowErrorCode(sproto.code)
    end
end
AvatarMember.RPCResetHero = function(self, heroUniqueId)
    self:CallServer("RPCResetHero", { heroUniqueId = heroUniqueId })
end
AvatarMember.RPCResetHeroResponse = function(self, msgId, sproto)
    LogMgr:print_r(" RPCResetHeroResponse    sproto :%s ", sproto)
    if sproto.code == ErrCode.SUCCESS then
        GameEvent:Fire(GameEvent.ON_HERO_UNINSTALL_SKILL_SUCCESS)
        GameEvent:Fire(GameEvent.ON_HERO_RESET_SUCCESS)
        GameEvent:Fire(GameEvent.ON_HERO_LIST_CHANGE)
    else
        MessageMgr:ShowErrorCode(sproto.code)
    end
end
AvatarMember.CheckHeroReset = function(self, heroUniqueId)
    local hero = self:GetHeroByUniqueID(heroUniqueId)
    if hero.index ~= 0 then
        return false
    end
    if 0 < hero:GetEvolutionLevel() then
        return true
    end
    if 1 < hero:GetHeroSkillByPos(1).level then
        return true
    end
    if 0 < table.Length(hero.wakeupIDList) then
        return true
    end
    if 1 < table.Length(hero.skillList) then
        return true
    end
    return 0 < #hero.warbookLock[1]
end
AvatarMember.RPCHeroUPSKillLvResponse = function(self, msgId, sproto)
    if sproto.code == ErrCode.SUCCESS then
        local hero = self:GetHeroByUniqueID(sproto.ID)
        local skill = hero:GetHeroSkillByPos(sproto.position)
        if skill then
            skill.level = (skill.level + 1)
            skill.level = math.min(skill.level, 10)
        end
        local func = self.callbackTab.RPCHeroUPSKillLv
        if func then
            func(hero)
        end
        GameEvent:Fire(GameEvent.TEAM_OR_HERO_INFO)
    else
        MessageMgr:ShowErrorCode(sproto.code)
    end
    self.callbackTab.RPCHeroUPSKillLv = nil
end
AvatarMember.RPCHeroAddTroop = function(self, req, addType, buildId, costBuildId)
    costBuildId = (costBuildId or 0)
    LogMgr:info("AvatarMember:RPCHeroAddTroop addType:%s buildId:%s costBuildId:%s", addType, buildId, costBuildId)
    self:CallServer("RPCHeroAddTroop", { addTroopList = req, addType = addType, buildId = buildId, costBuildId = costBuildId })
end
AvatarMember.RPCHeroAddTroopResponse = function(self, msgId, sproto)
    LogMgr:info("AvatarMember:RPCHeroAddTroopResponse msgId:%s code:%s", msgId, sproto.code)
    if sproto.code == ErrCode.SUCCESS then
        GameEvent:Fire(GameEvent.ON_HERO_TROOP_CHANGE)
        GameEvent:Fire(GameEvent.ON_REDIF_CHANGE)
        GameEvent:Fire(GameEvent.TEAM_OR_HERO_INFO)
        GameEvent:Fire(GameEvent.DO_REFRESH_FINDPATH_UI, true)
        GameEvent:Fire(GameEvent.ON_ADD_TROOP_SUCCESS, sproto.addTroopList)
    else
        MessageMgr:ShowErrorCode(sproto.code)
        GameEvent:Fire(GameEvent.ON_BUILDCONSCRIPT_OPERATE_FAIL)
    end
    self.callbackTab.RPCHeroAddTroop = nil
end
AvatarMember.RPCGetArmyBuildForageInfo = function(self, armyId)
    LogMgr:print_r("RPCGetArmyBuildForageInfo armyId %s %s", armyId, debug.traceback())
    self:CallServer("RPCGetArmyBuildForageInfo", { armyId = armyId })
end
AvatarMember.RPCGetArmyBuildForageInfoResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        return
    end
    local armyId = sproto.armyId
    if not armyId then
        return
    end
    self.suitableForgeInfo[armyId] = { forageBuildId = sproto.forageBuildId, forageNum = sproto.forageNum }
    GameEvent:Fire(GameEvent.ON_GET_OUTSIGHT_BUILD_FORGE_INFO, armyId)
end
AvatarMember.GetSuitableForgeAndBuildId = function(self, armyId)
    return self.suitableForgeInfo[armyId]
end
AvatarMember.GetChipHero = function(self)
    local items = ClientProxy:GetAllItemsByType(CommonConst.ItemType.HeroChip)
    local ret = {}
    local heroMap = {}
    for v_7, v_8 in pairs(items) do
        local heroId = tonumber(item_item[v_8.id].ui_args)
        if not heroMap[heroId] and heroId then
            local hasHero = 1 <= #self:GetHeroByHeroId(heroId)
            if not hasHero and tonumber(game_config_common_config.composite_hero_chip_cost.content) <= v_8.num then
                local oneHero = AvatarHeroObj.New({ heroID = tonumber(heroId), level = ClientProxy:GetGlobalMinHeroLevel() })
                oneHero.isChip = true
                oneHero.chipNum = v_8.num
                table.insert(ret, oneHero)
            end
            heroMap[heroId] = 1
        end
    end
    return ret
end
AvatarMember.GetChipByHeroId = function(self, heroId)
    local chip_id = heros_heros[heroId].chip_id
    if 0 >= chip_id or not ClientProxy:GetItemNumById(chip_id) then
        local has = 0
    end
    local max = tonumber(game_config_common_config.composite_hero_chip_cost.content)
    return 0, max
end
AvatarMember.GetHeroDataById = function(self, heroId)
    return self.heroMap[heroId]
end
AvatarMember.GetHeroEvolutionNum = function(self, heroUniqueID)
    local hero = self:GetHeroByUniqueID(heroUniqueID)
    if not hero then
        return nil
    end
    return hero:GetEvolutionLevel()
end
AvatarMember.GetHeroMaxTroopNum = function(self, heroUniqueID)
    local hero = self:GetHeroByUniqueID(heroUniqueID)
    if hero then
        local barracks = self:GetManorListByType(CommonConst.ManorBuildingID.barrack)
        local ret = (hero.max_troop_num + self.gAddTroopMax)
        for v_8, v_9 in ipairs(barracks) do
            local mData = v_9:GetLevelData()
            for v_14, v_15 in ipairs(mData.special_effect_list) do
                if v_15[1] == "add_troop_max" then
                    ret = (ret + v_15[2])
                end
            end
        end
        return ret
    end
    return 0
end
AvatarMember.GetArmyTeamMaxTroopNum = function(self, armyTeam, noBarrack, ignoreGAdd)
    local barracks = self:GetManorListByType(CommonConst.ManorBuildingID.barrack)
    local ret = 0
    for v_9, v_10 in pairs(armyTeam.heroList) do
        if 0 < v_10:GetMaxTroopNum() then
            ret = (ret + v_10:GetMaxTroopNum())
            ignoreGAdd = (ignoreGAdd or ignoreGAdd)
            if not noBarrack then
                for v_14, v_15 in pairs(barracks) do
                    local mData = v_15:GetLevelData()
                    for v_20, v_21 in ipairs(mData.special_effect_list) do
                        if v_21[1] == "add_troop_max" then
                            ret = (ret + v_21[2])
                        end
                    end
                end
            end
        end
    end
    return ret
end
AvatarMember.CheckHasCampAddition = function(self, armyTeam)
    if not armyTeam then
        return false
    end
    local countryP = armyTeam:GetCampBuffPercent()
    if 0 < countryP[1] then
        return true
    end
    if armyTeam.IsActiveInfluenceAdditionList and armyTeam:IsActiveInfluenceAdditionList() then
        return true
    end
    return armyTeam.IsActiveSpecialArmsEffect and armyTeam:IsActiveSpecialArmsEffect()
end
AvatarMember.GetHeroWarbookLocked = function(self, heroUniqueID, index)
    local hero = self:GetHeroByUniqueID(heroUniqueID)
    if not hero then
        return
    end
    if GVGHelper:IsInGVGMode() then
        return false
    end
    local already = table.Length(hero:GetWarbookUnlockList(index))
    return already == 0
end
AvatarMember.IsExchangeable = function(self, leftHeroUniqueId, rightHeroUniqueId)
    local leftHero = self:GetHeroByUniqueID(leftHeroUniqueId)
    local rightHero = self:GetHeroByUniqueID(rightHeroUniqueId)
    if not leftHero or not rightHero then
        return ErrCode.HERO_UNIQUE_ID_ERROR
    end
    if leftHero:GetLevel() == rightHero:GetLevel() then
        return ErrCode.HERO_EXP_SAME
    end
    return ErrCode.SUCCESS
end
AvatarMember.IfShowExpPursueAfterRatio = function(self)
    if self:GetChapterID() <= 8 then
        return false
    end
    local result = self:GetTopThreeHeroLevelsByHeroLevel()
    local curSvrDay = TimeHelper:GetCurDay()
    local svrLevelData = levelup_exp_severlevel[curSvrDay]
    if not svrLevelData then
        return false
    end
    local svrHeroLv = (svrLevelData["serverlevel" .. G_SEASON_ID] or (svrLevelData.serverlevel1 or -1))
    return result[1] < svrHeroLv
end
AvatarMember.CheckArmySkillForHeroExchange = function(self, hero, armyTeam, excludedHeroUniqueId)
    if not armyTeam then
        return ErrCode.SUCCESS
    end
    local hasArmySkill = false
    for v_8, v_9 in pairs(hero:GetSkillList()) do
        if v_9:GetSpecialSkillType() == CommonConst.SpecialSkillType.Army then
            hasArmySkill = true
            break
        end
    end
    if not hasArmySkill then
        return ErrCode.SUCCESS
    end
    for v_8, v_9 in pairs(armyTeam:GetHeroList()) do
        if v_9:GetID() ~= excludedHeroUniqueId then
            for v_13, v_14 in pairs(v_9:GetSkillList()) do
                if v_14:GetSpecialSkillType() == CommonConst.SpecialSkillType.Army then
                    return ErrCode.ARMY_SKILL_TEAM_LIMIT
                end
            end
        end
    end
    return ErrCode.SUCCESS
end
AvatarMember.CheckArmySkillForHeroLevelExchange = function(self, leftHero, rightHero, resetLeft, resetRight)
    local leftHeroUniqueId = leftHero:GetID()
    local rightHeroUniqueId = rightHero:GetID()
    local leftTeam = self:GetArmyTeamByHeroUniqueID(leftHeroUniqueId)
    local rightTeam = self:GetArmyTeamByHeroUniqueID(rightHeroUniqueId)
    if leftTeam == rightTeam then
        return ErrCode.SUCCESS
    end
    if not resetLeft then
        local code = self:CheckArmySkillForHeroExchange(leftHero, rightTeam, rightHeroUniqueId)
        if code ~= ErrCode.SUCCESS then
            return code
        end
    end
    if not resetRight then
        local code = self:CheckArmySkillForHeroExchange(rightHero, leftTeam, leftHeroUniqueId)
        if code ~= ErrCode.SUCCESS then
            return code
        end
    end
    return ErrCode.SUCCESS
end
AvatarMember.ExchangeHeroLevel = function(self, leftHero, rightHero, useItemForFree, resetLeft, resetRight, resetFieldsLeft, resetFieldsRight, notSwapPosition)
    local leftHeroUniqueId = leftHero:GetID()
    local rightHeroUniqueId = rightHero:GetID()
    LogMgr:info("ExchangeHeroLevel leftHeroUniqueId:%s rightHeroUniqueId:%s", leftHeroUniqueId, rightHeroUniqueId)
    local code = self:IsExchangeable(leftHeroUniqueId, rightHeroUniqueId)
    if code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(code)
    else
        local onlyResetLeftSkill = (resetLeft and resetFieldsLeft.selfSkill)
        local data = { leftHeroUniqueId = leftHeroUniqueId, rightHeroUniqueId = rightHeroUniqueId, leftHeroFeature = HeroHelper:GetHeroFeature(leftHero), rightHeroFeature = HeroHelper:GetHeroFeature(rightHero), useItemForFree = useItemForFree, heroLvExchangeFreeCount = self.heroLvExchangeFreeCount, heroLvExchangeUseMoneyCount = self.heroLvExchangeUseMoneyCount, heroLvExchangeUseItemCount = self.heroLvExchangeUseItemCount }
        if onlyResetLeftSkill then
            for v_17, v_18 in pairs(resetFieldsLeft) do
                if v_17 ~= "selfSkill" and v_18 then
                    onlyResetLeftSkill = false
                    break
                end
            end
        end
        if onlyResetLeftSkill then
            data.incidentallyResetLeftSkill = true
        elseif resetLeft then
            -- [jmp goto pc_77]
        else
            data.resetLeftHero = false
            data.leftHeroResetFields = resetFieldsLeft
        end
        local onlyResetRightSkill = (resetRight and resetFieldsRight.selfSkill)
        if onlyResetRightSkill then
            for v_18, v_19 in pairs(resetFieldsRight) do
                if v_18 ~= "selfSkill" and v_19 then
                    onlyResetRightSkill = false
                    break
                end
            end
        end
        if onlyResetRightSkill then
            data.incidentallyResetRightSkill = true
        elseif resetRight then
            -- [jmp goto pc_106]
        else
            data.resetRightHero = false
            data.rightHeroResetFields = resetFieldsRight
        end
        data.notSwapPosition = notSwapPosition
        if not notSwapPosition then
            if not resetLeft or not resetFieldsLeft or not resetFieldsLeft.selfSkill then
                local leftSkillsWillReset = false
            end
            if not resetRight or not resetFieldsRight or not resetFieldsRight.selfSkill then
                local rightSkillsWillReset = false
            end
            local heroHasFateSkill = function(hero)
                for v_4, v_5 in pairs((hero:GetSkillList() or {})) do
                    if v_5:IsSpecialSkill() and v_5:GetSpecialSkillType() == CommonConst.SpecialSkillType.Fate then
                        return true
                    end
                end
                return false
            end
            local teamHasFateSkillExclude = function(team, excludeUniqueId)
                if not team then
                    return false
                end
                for v_5, v_6 in pairs(team:GetHeroList()) do
                    if v_6:GetID() ~= excludeUniqueId and heroHasFateSkill(v_6) then
                        return true
                    end
                end
                return false
            end
            if not notSwapPosition and heroHasFateSkill(leftHero) then
                local rightTeam = ClientProxy:GetArmyTeamByHeroUniqueID(rightHeroUniqueId)
                if teamHasFateSkillExclude(rightTeam, rightHeroUniqueId) then
                    MessageMgr:ShowErrorCode(ErrCode.MUTEXLOCK_SKILL)
                    return
                end
            end
            if not rightHero and heroHasFateSkill(rightHero) then
                local leftTeam = ClientProxy:GetArmyTeamByHeroUniqueID(leftHeroUniqueId)
                if teamHasFateSkillExclude(leftTeam, leftHeroUniqueId) then
                    MessageMgr:ShowErrorCode(ErrCode.MUTEXLOCK_SKILL)
                    return
                end
            end
            code = self:CheckArmySkillForHeroLevelExchange(leftHero, rightHero, resetLeft, resetRight)
            if code ~= ErrCode.SUCCESS then
                MessageMgr:ShowErrorCode(code)
                return
            end
        end
        self:CallServer("RPCExchangeHeroLevel", data)
        return
    end
end
AvatarMember.RPCExchangeHeroLevelResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCExchangeHeroLevelResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        GameEvent:Fire(GameEvent.HERO_LV_EXCHANGE_FAIL)
        return
    end
    if SDKMgr:IsAdPackage() then
        SDKMgr:OneSDK_OnGameAddiction("sg_replacement_general")
        local exchangeHeroCount = UserData:GetPlayerInt("ExchangeHeroCount", 0)
        UserData:SetPlayerInt("ExchangeHeroCount", (exchangeHeroCount + 1))
        local farmFightCounts = self:GetFarmFightCounts()
        local armyList = self:GetArmyTeamList()
        if 10 <= farmFightCounts and #armyList[2].heroList == 3 then
            SDKMgr:OneSDK_OnGameAddiction("sg_replacement_general+exploitation_resources_10+deploy_secondteam_heroes")
        end
    end
    GameEvent:Fire(GameEvent.HERO_LV_EXCHANGE_SUCCESS, sproto.returnItems)
end
AvatarMember.GetExchangedHeroEnergy = function(self, fromHeroLv, fromHeroEnergy, toHeroLv, toHeroEnergy)
    if ClientProxy:IsNewPlayer() and (toHeroEnergy <= fromHeroEnergy or toHeroLv <= fromHeroLv) and fromHeroEnergy <= toHeroEnergy and fromHeroLv <= toHeroLv then
        return toHeroEnergy, fromHeroEnergy, false
    end
    local minEnergy = math.min(fromHeroEnergy, toHeroEnergy)
    minEnergy = math.max(minEnergy, 0)
    return minEnergy, minEnergy, true
end
AvatarMember.RefreshAllHeroReddot = function(self, first)
    for v_5, v_6 in pairs(self.heroList) do
        self:RefreshHeroDetailRedDot(v_6:GetHeroId())
    end
end
AvatarMember.RefreshHeroDetailRedDot = function(self, heroId)
    local heroAdvanced = 0
    local heroPoint = 0
    local heroEquipSlot = 0
    local heroHorseSlot = 0
    local heroProposeFeature = 0
    local heroWarbooks = { 0, 0, 0 }
    local armsAdvanced = 0
    local heroAppearance = {}
    local heroNewRedDotEndTime = {}
    local inTeam = false
    local hero = self:GetHeroByHeroId(heroId)[1]
    if hero then
        local point = hero:GetRemainPoint()
        if 0 < point then
            heroPoint = 1
        end
        if hero.index ~= 0 then
            inTeam = true
            local chipNeed = Util.Split(game_config_common_config.hero_upgrade_star_cost_chip.content, ",")
            local chipnum = self:GetChipByHeroId(hero:GetHeroId())
            local need = tonumber(chipNeed[(hero:GetEvolutionLevel() + 1)])
            if hero:GetEvolutionLevel() < CommonConst.TEAM_HERO_MAX_EVOLUTION_LEVEL and need and need <= chipnum then
                heroAdvanced = 1
            end
            local slot = ClientProxy:GetHeroProposeInfoByHeroId(hero:GetHeroId())
            if slot and 0 < ClientProxy:GetHeroProposeSlotSkillPoint(slot.slotId) and not ClientProxy:CheckHeroProposeSlotFeatureMax(slot.slotId) then
                heroProposeFeature = 1
            end
            local learnedWarbook = ClientProxy:GetHeroEffectWarbook(hero:GetHeroId())
            for i_22 = 1, 3 do
                local warbookUnlockLv = warbook_warbook_config[i_22].unlock_level
                local lock = ClientProxy:GetHeroWarbookLocked(hero:GetID(), i_22)
                if self:GetHeroWarbookLocked(hero:GetID(), i_22) then
                    if i_22 ~= 1 then
                    else
                        local canUnlock = true
                    end
                end
                local canLearn = (not lock and not learnedWarbook[i_22])
                if warbookUnlockLv <= hero.level and canLearn then
                    heroWarbooks[i_22] = 1
                end
            end
            local isArmsAdvancedGlobalTaskEnough = ArmsAdvancedHelper:IsArmsGlobalTaskEnough()
            if isArmsAdvancedGlobalTaskEnough and ArmsAdvancedHelper:HasMultiSolider(heroId, nil, true) then
                local isUseBaseArmy = ArmsAdvancedHelper:IsUseBaseArmy(hero)
                if isUseBaseArmy then
                    armsAdvanced = 1
                else
                    local isSpecial = ArmsAdvancedHelper:CheckAddSpecialArmsOpen()
                end
            end
        end
        local skinList = (ClientProxy:GetHeroSkinListByID(heroId) or {})
        for v_18, v_19 in pairs(skinList) do
            local appearanceCfg = appearance_appearance[v_19]
            local appearanceInfo = ClientProxy:GetAppearanceInfo(v_19, CommonConst.AppearanceType.HeroSkin)
            if appearanceInfo and appearanceInfo.getSource == CommonConst.PlayerAppearanceGetSource.PlayerSend and (appearanceInfo.state == CommonConst.PlayerAppearanceState.UnLocked or appearanceInfo.state == CommonConst.PlayerAppearanceState.Using) then
                heroAppearance[v_19] = appearanceInfo.redDotNum
            end
            if self:CheckShowHeroNewDySkinRedDot(heroId, v_19) then
                heroNewRedDotEndTime[v_19] = 1
            end
        end
    end
    ClientRedDotMgr:SetValue("heroPoint", { [1] = heroId }, heroPoint)
    ClientRedDotMgr:SetValue("root", { "heroEquipSlot", [1] = "heroEquip" .. heroId }, heroEquipSlot)
    ClientRedDotMgr:SetValue("root", { "heroHorseSlot", [1] = "heroEquip" .. heroId }, heroHorseSlot)
    for i_16 = 1, 3 do
        ClientRedDotMgr:SetValue("heroWarbook" .. i_16, { [1] = heroId }, heroWarbooks[i_16])
    end
    for v_16, v_17 in pairs(heroAppearance) do
        ClientRedDotMgr:SetValue("root", { [1] = "heroAppearance" .. heroId, [2] = v_16 }, v_17)
    end
    ClientRedDotMgr:SetValue("hero", { "armsAdvanced", [1] = heroId }, (inTeam and armsAdvanced or 0))
    ClientRedDotMgr:SetValue("hero", { "heroPoint", [1] = heroId }, (inTeam and heroPoint or 0))
    ClientRedDotMgr:SetValue("hero", { "heroAdvanced", [1] = heroId }, (inTeam and heroAdvanced or 0))
    ClientRedDotMgr:SetValue("hero", { "heroEquip", "heroEquipSlot", [1] = heroId }, (inTeam and heroEquipSlot or 0))
    ClientRedDotMgr:SetValue("hero", { "heroEquip", "heroHorseSlot", [1] = heroId }, (inTeam and heroHorseSlot or 0))
    ClientRedDotMgr:SetValue("hero", { "heroPropose", "feature", [1] = heroId }, (inTeam and heroProposeFeature or 0))
    for i_16 = 1, 3 do
        ClientRedDotMgr:SetValue("hero", { [1] = heroId, [2] = "heroWarbook" .. i_16 }, heroWarbooks[i_16])
    end
    for v_16, v_17 in pairs(heroAppearance) do
        ClientRedDotMgr:SetValue("hero", { "heroAppearance", [1] = heroId, [3] = v_16 }, (v_17 or 0))
    end
    local hasNode = ClientRedDotMgr:HasNode("hero", { [1] = heroId, [2] = CommonConst.ServerRedDotName.heroNewRedDotEndTime })
    local newHeroNewValue = (0 < table.Length(heroNewRedDotEndTime) and 1 or 0)
    if hasNode then
        local oldHeroNewValue = ClientRedDotMgr:GetValue("hero", { [1] = heroId, [2] = CommonConst.ServerRedDotName.heroNewRedDotEndTime })
        if oldHeroNewValue ~= newHeroNewValue then
            ClientRedDotMgr:SetValue("hero", { [1] = heroId, [2] = CommonConst.ServerRedDotName.heroNewRedDotEndTime }, newHeroNewValue)
        end
    else
        ClientRedDotMgr:SetValue("hero", { [1] = heroId, [2] = CommonConst.ServerRedDotName.heroNewRedDotEndTime }, newHeroNewValue)
    end
end
AvatarMember.GetMaterialHeros = function(self, quality, heroID)
    local ret = {}
    for v_7, v_8 in pairs(self.heroList) do
        if v_8:GetIndex() == 0 and #v_8:GetWarbookUnlockList(1) == 0 and v_8:GetQuality() == quality and v_8.heroID ~= heroID then
            table.insert(ret, v_8)
        end
    end
    table.sort(ret, function(l, r)
        if l.evolutionLevel == r.evolutionLevel then
            return l.heroID < r.heroID
        else
            return r.evolutionLevel < l.evolutionLevel
        end
    end)
    return ret
end
AvatarMember.GetMaterialFosteredHeros = function(self, quality, heroID)
    local ret = {}
    for v_7, v_8 in pairs(self.heroList) do
        if v_8:GetIndex() == 0 and 0 < #v_8:GetWarbookUnlockList(1) and v_8:GetQuality() == quality and v_8.heroID ~= heroID then
            table.insert(ret, v_8)
        end
    end
    table.sort(ret, function(l, r)
        if l.evolutionLevel == r.evolutionLevel then
            return l.heroID < r.heroID
        else
            return l.evolutionLevel < r.evolutionLevel
        end
    end)
    return ret
end
AvatarMember.GetChipFormHero = function(self, hero, chipNum)
    local ret = {}
    local gotChipNum = 0
    local mirrorHero = AvatarHeroObj.New(hero:WritePropData())
    local chipNeed = Util.Split(game_config_common_config.hero_upgrade_star_cost_chip.content, ",")
    for i_10 = hero.evolutionLevel, 1, -1 do
        local num = tonumber(chipNeed[i_10])
        gotChipNum = (gotChipNum + num)
        mirrorHero:AddEvolutionLevel(-1)
        if chipNum <= gotChipNum then
            break
        end
    end
    local del = false
    if gotChipNum < chipNum then
        gotChipNum = (gotChipNum + 1)
        del = true
    end
    gotChipNum = (gotChipNum - 1)
    if not del then
        table.insert(ret, { isShowName = true, hero = mirrorHero, id = hero:GetHeroId() })
    end
    if 0 < gotChipNum then
        table.insert(ret, { notShowNum = true, showBg2 = true, id = heros_heros[hero:GetHeroId()].chip_id, num = gotChipNum })
    end
    if del then
        local skill = hero:GetHeroSkillByPos(1)
        local moneyNum = self:GetReturnCopper(skill)
        if 0 < moneyNum then
            table.insert(ret, { id = Util.GetCurrencyIdByField("copper"), num = moneyNum })
        end
    end
    return ret
end
AvatarMember.GetHeroByIndexClassification = function(self)
    local ret = { inarmy = {}, instruct = {} }
    for v_5, v_6 in pairs((self.heroList or {})) do
        if v_6:GetIndex() ~= 0 then
            table.insert(ret.inarmy, v_6)
        else
            table.insert(ret.instruct, v_6)
        end
    end
    return ret
end
AvatarMember.IsHeroInMainCity = function(self, heroUniqueId)
    local team = self:GetArmyTeamByHeroUniqueID(heroUniqueId)
    if team then
        local status = team:GetTeamStatus()
        return status == CommonConst.SCENEARMYSTATUS.INSTRUCT or status == CommonConst.SCENEARMYSTATUS.NONE
    else
        return true
    end
end
AvatarMember.IsHeroInMainCityOrCamp = function(self, heroUniqueId)
    local team = self:GetArmyTeamByHeroUniqueID(heroUniqueId)
    if not team then
        return true
    end
    local status = team:GetTeamStatus()
    if status == CommonConst.SCENEARMYSTATUS.INSTRUCT then
        return true
    end
    if status == CommonConst.SCENEARMYSTATUS.INCAMP then
        local mca = MapMgr:GetArmy(team:GetArmyId())
        if mca and mca:GetCarrier() then
            local carrier = MapMgr:GetCarrier(mca:GetCarrier():GetCarrierId())
            local coord = (carrier and carrier:GetCoord() or mca:GetCoord())
            if coord and MapHelper:IsWaterRenovatedCamp(coord) then
                return true
            end
        end
    end
    return false
end
AvatarMember.CheckCanUseKnotFateSymbol = function(self, heroUniqueId)
    local team = self:GetArmyTeamByHeroUniqueID(heroUniqueId)
    if team and team:GetTeamStatus() == CommonConst.SCENEARMYSTATUS.CONSCRIPT then
        MessageMgr:ShowErrorCode(ErrCode.WATER_CAMP_CONSCRIPT_UNABLE_OPERATE)
        return false
    end
    if not self:IsHeroInMainCityOrCamp(heroUniqueId) then
        MessageMgr:ShowMessageByName("RedCliffs_knot_fate_not_in_city")
        return false
    end
    return true
end
AvatarMember.CheckHeroOperate = function(self, heroUniqueId, operateType)
    local team = self:GetArmyTeamByHeroUniqueID(heroUniqueId)
    if team then
        return ErrorCodeHelper:CheckArmyOperate(nil, team, operateType)
    else
        return ErrCode.SUCCESS
    end
end
AvatarMember.GetArmyTeamByBuildId = function(self, buildId)
    local ret = {}
    for v_6, v_7 in pairs(ClientProxy:GetArmyTeamList()) do
        if v_7:GetBelong() == buildId then
            local mapArmy = MapMgr:GetArmy(v_7:GetArmyId())
            if mapArmy then
                table.insert(ret, v_7)
            end
        end
    end
    return ret
end
AvatarMember.GetCanOrganizeTeamList = function(self, buildId)
    local legionList = MapMgr:GetMyAllLegionInfo()
    local hasMainCityLegion = false
    local mainCityLegionCanOpt = true
    local hubenOpen = ClientProxy:IsHubenOpen()
    local hasHubenLegion = false
    local hubenLegionCanOpt = hubenOpen
    for v_11, v_12 in pairs((legionList or {})) do
        if v_12.belongId == buildId then
            if v_12.carrierType == CommonConst.CarrierType.MainCityLegion then
                hasMainCityLegion = true
            end
            if v_12.carrierType == CommonConst.CarrierType.HubenLegion then
                hasHubenLegion = true
            end
        end
    end
    local teamList = ClientProxy:GetArmyTeamByBuildId(buildId)
    local list = {}
    for v_13, v_14 in pairs(teamList) do
        if hubenLegionCanOpt and MapArmyHelper:IsArmyInHubenLegion(v_14:GetArmyId()) then
            table.insert(list, v_14)
        elseif mainCityLegionCanOpt and MapArmyHelper:IsArmyInMainCityLegion(v_14:GetArmyId()) then
            table.insert(list, v_14)
        else
            if 0 < v_14:GetHeroNum() then
                local ret = v_14:IsArmyInBuilding()
                if ret then
                    if hasMainCityLegion then
                        -- [if mainCityLegionCanOpt then goto pc_123 end]
                        -- [if not hasHubenLegion then goto pc_122 end]
                        -- [if hubenLegionCanOpt then goto pc_123 end]
                    else
                        local shouldInsert = true
                    end
                    if 0 then
                        table.insert(list, v_14)
                    end
                end
            end
        end
    end
    return list
end
AvatarMember.OptTeamWhenInMainCity = function(self, armyId, teamNumber, showTipsData)
    local ErrorCodeHelper = require("CommonHelper.ErrorCodeHelper")
    local enableSetTeamInfo = ErrorCodeHelper:CheckArmyOperate(nil, MapMgr:GetArmy(armyId), CommonConst.ArmyOperateType.SetTeamInfo) == ErrCode.SUCCESS
    if enableSetTeamInfo then
        UIUtil:OpenTeamInfoUI(function(tiu)
            tiu:SetNumber(teamNumber, CommonConst.SkillUsage.Normal)
        end, teamNumber)
        if showTipsData and showTipsData.inTeamTips then
            MessageMgr:ShowMessageByName(showTipsData.inTeamTips)
        end
    end
end
AvatarMember.GetTopThreeHeroLevelsByHeroLevel = function(self)
    local result = { -1, -1, -1 }
    local top = 3
    for v_6, v_7 in pairs(self.heroList) do
        local heroLevel = v_7:GetLevel()
        top = 3
        while 0 < top do
            if result[top] >= heroLevel then break end
            if result[(top + 1)] then
                result[(top + 1)] = result[top]
                result[top] = heroLevel
            else
                result[top] = heroLevel
            end
            top = (top - 1)
            -- continue
            break
        end
    end
    return result
end
AvatarMember.CheckHeroCanAdvance = function(self, hero)
    if not hero or hero.arenaState then
        return false
    end
    local chipNeed = Util.Split(game_config_common_config.hero_upgrade_star_cost_chip.content, ",")
    if hero:GetEvolutionLevel() < CommonConst.TEAM_HERO_MAX_EVOLUTION_LEVEL then
        local chipnum = ClientProxy:GetChipByHeroId(hero:GetHeroId())
        local need = (tonumber(chipNeed[(hero:GetEvolutionLevel() + 1)]) or 0)
        if need <= chipnum then
            return true
        end
    end
    return false
end
AvatarMember.GetHeroAddedFate = function(self, fateId)
    local knotFateMap = {}
    for v_6, v_7 in pairs(fate_knot_fate) do
        if v_7.base_fate == fateId then
            knotFateMap[v_7.id] = true
        end
    end
    local ret = {}
    for v_7, v_8 in pairs(self.heroList) do
        if knotFateMap[v_8:GetKnotFate()] then
            table.insert(ret, v_8)
        end
    end
    return ret
end
AvatarMember.RPCGetOtherArmyInfo = function(self, armyId)
    self:CallServer("RPCGetOtherArmyInfo", { armyId = armyId })
end
AvatarMember.RPCGetOtherArmyInfoResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCGetOtherArmyInfoResponse %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.ON_GET_OTHER_ARMY_INFO, sproto.armyInfo)
end
AvatarMember.GetAllUnlockedArmsAdvancedInfo = function(self)
    self:CallServer("RPCGetAllUnlockedArmsAdvancedInfo")
end
AvatarMember.RPCGetAllUnlockedArmsAdvancedInfoResponse = function(self, msgId, sproto)
    local unlockedArmsAdvancedInfo = sproto.unlockedArmsAdvancedInfo
    for v_7, v_8 in pairs(unlockedArmsAdvancedInfo) do
        if not self.armsAdvancedUnlockedInfo[v_8.heroId] then
            self.armsAdvancedUnlockedInfo[v_8.heroId] = {}
        end
        local info = { skillUnlockMap = {} }
        for v_13, v_14 in pairs((v_8.skillUnlockInfoList or {})) do
            if v_14 ~= 0 then
                info.skillUnlockMap[v_14] = true
            end
        end
        info.useSkillList = {}
        for v_13, v_14 in pairs((v_8.useSkillInfoList or {})) do
            if v_14 ~= 0 then
                info.useSkillList[v_14] = true
            end
        end
        self.armsAdvancedUnlockedInfo[v_8.heroId][v_8.armsAdvancedId] = info
    end
end
AvatarMember.UnlockArmsAdvanced = function(self, heroId, armsAdvancedId)
    self:CallServer("RPCUnlockArmsAdvanced", { heroId = heroId, armsAdvancedId = armsAdvancedId })
end
AvatarMember.RPCUnlockArmsAdvancedResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    if not self.armsAdvancedUnlockedInfo[sproto.heroId] then
        self.armsAdvancedUnlockedInfo[sproto.heroId] = {}
    end
    self.armsAdvancedUnlockedInfo[sproto.heroId][sproto.armsAdvancedId] = {}
    GameEvent:Fire(GameEvent.ON_ARMS_ADVANCED_UNLOCK_SUCCESS, sproto)
    ClientProxy:ChangeToArmsAdvanced(sproto.heroId, sproto.armsAdvancedId)
end
AvatarMember.ChangeToArmsAdvanced = function(self, heroId, armsAdvancedId)
    LogMgr:print_r("AvatarMember:ChangeToArmsAdvanced heroId:%s armsAdvancedId:%s", heroId, armsAdvancedId)
    self:CallServer("RPCChangeToArmsAdvanced", { heroId = heroId, armsAdvancedId = armsAdvancedId })
end
AvatarMember.RPCChangeToArmsAdvancedResponse = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCChangeToArmsAdvancedResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    local heros = self:GetHeroByHeroId(sproto.heroId)
    if heros and next(heros) then
        heros[1]:SetArmsAdvancedId(sproto.armsAdvancedId)
    end
    MessageMgr:ShowMessageByName("Message_change_arms_advanced_success", { armsAdvancedId = sproto.armsAdvancedId })
    GameEvent:Fire(GameEvent.ON_ARMS_ADVANCED_CHANGED_SUCCESS)
end
AvatarMember.GetAllHeroUnlockedArmyAdvanced = function(self, heroId)
    return self.armsAdvancedUnlockedInfo[heroId]
end
AvatarMember.RPCGetAddedExtraArmsAdvancedInfo = function(self)
    self:CallServer("RPCGetAddedExtraArmsAdvancedInfo")
end
AvatarMember.RPCGetAddedExtraArmsAdvancedInfoResponse = function(self, msgId, sproto)
    local addArmyList = sproto.addedExtraArmsAdvancedInfoList
    for v_7, v_8 in pairs(addArmyList) do
        self.armyAddInfo[v_8.heroId] = v_8.armsAdvancedIdList
    end
end
AvatarMember.RPCAddExtraArmsAdvanced = function(self, heroId, armyId)
    self:CallServer("RPCAddExtraArmsAdvanced", { heroId = heroId, armsAdvancedId = armyId })
end
AvatarMember.RPCAddExtraArmsAdvancedResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    local addArmyList = self.armyAddInfo[sproto.heroId]
    local addArmyId = sproto.armsAdvancedId
    if not addArmyList then
        addArmyList = { [1] = addArmyId }
    else
        if table.contains(addArmyList, addArmyId) then
            LogMgr:error("RPCAddExtraArmsAdvancedResponse but the army is already added.  heroId is " .. sproto.heroId .. "  addArmyId is " .. addArmyId)
            return
        end
        table.insert(addArmyList, addArmyId)
    end
    self.armyAddInfo[sproto.heroId] = addArmyList
    GameEvent:Fire(GameEvent.ON_ARMY_ADD_SUCCESS, sproto.heroId, addArmyId)
end
AvatarMember.GetHeroAddedArmyList = function(self, heroId)
    if ArmsAdvancedHelper:CheckAddSpecialArmsOpen() then
        return self:GetHeroAddedSpecialArmyList(heroId)
    end
    return (self.armyAddInfo[heroId] or {})
end
AvatarMember.GetHeroAllArmyList = function(self, heroId)
    local armyIdList = ArmsAdvancedHelper:GetArmyListByHeroId(heroId)
    table.AppendList(armyIdList, self:GetHeroAddedArmyList(heroId))
    return armyIdList
end
AvatarMember.IsHeroAddArmyFull = function(self, heroId)
    local curNum = #self:GetHeroAddedArmyList(heroId)
    local maxNum = tonumber(game_config_common_config.army_add_one_hero_max_count.content)
    return maxNum <= curNum
end
AvatarMember.GetAllCanAddArmyHero = function(self)
    local ret = {}
    local heroList = ClientProxy:GetAllLegalHero(true, true)
    if heroList and next(heroList) then
        for v_6, v_7 in pairs(heroList) do
            if not self:IsHeroAddArmyFull(v_7:GetHeroId()) then
                table.insert(ret, v_7)
            end
        end
    end
    return ret
end
AvatarMember.DRPC_ScenarioAdvanced_GetAllInfo = function(self)
    if not ArmsAdvancedHelper:CheckAddSpecialArmsOpen() then
        return
    end
    self:CallServer("DRPC_ScenarioAdvanced_GetAllInfo")
end
AvatarMember.DRPC_ScenarioAdvanced_GetAllInfoResponse = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:DRPC_ScenarioAdvanced_GetAllInfoResponse msgId:%s sproto:%s", msgId, sproto)
    self.specialExtraArms = {}
    for v_6, v_7 in pairs(sproto.armsScenarioAdvancedInfo) do
        self.specialExtraArms[v_7.armsAdvancedId] = { heroId = v_7.heroId, unlock = v_7.unlock }
    end
    GameEvent:Fire(GameEvent.ON_ARMS_ADVANCED_SYNC_SUCCESS)
end
AvatarMember.ScenarioAdvancedAddExtraArms = function(self, heroId, armsId)
    LogMgr:print_r("AvatarMember:DRPC_ScenarioAdvanced_AddExtraArms heroId:%s armsId:%s", heroId, armsId)
    self:CallServer("DRPC_ScenarioAdvanced_AddExtraArms", { heroId = heroId, armsAdvancedId = armsId })
end
AvatarMember.DRPC_ScenarioAdvanced_AddExtraArmsResponse = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:DRPC_ScenarioAdvanced_AddExtraArmsResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.specialExtraArms[sproto.armsAdvancedId] = { unlock = false, heroId = sproto.heroId }
    GameEvent:Fire(GameEvent.ON_SCENARIO_ARMY_ADD_SUCCESS, sproto.heroId, sproto.armsAdvancedId)
end
AvatarMember.DRPC_ScenarioAdvanced_SelectAdvanced = function(self, heroId, armsId)
    self:CallServer("DRPC_ScenarioAdvanced_SelectAdvanced", { heroId = heroId, armsAdvancedId = armsId })
end
AvatarMember.DRPC_ScenarioAdvanced_SelectAdvancedResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    local heros = self:GetHeroByHeroId(sproto.heroId)
    if heros and heros[1] then
        heros[1]:SetArmsAdvancedId(sproto.armsAdvancedId)
    end
    self.specialExtraArms[sproto.armsAdvancedId].unlock = true
    MessageMgr:ShowMessageByName("Message_change_arms_advanced_success", { armsAdvancedId = sproto.armsAdvancedId })
    GameEvent:Fire(GameEvent.ON_ARMS_ADVANCED_CHANGED_SUCCESS)
end
AvatarMember.GetHeroIdBySpecialArmy = function(self, armsId)
    return (self.specialExtraArms[armsId] and self.specialExtraArms[armsId].heroId)
end
AvatarMember.GetHeroAddedSpecialArmyList = function(self, heroId)
    local ret = {}
    for v_6, v_7 in pairs(self.specialExtraArms) do
        local id = v_7.heroId
        if id == heroId then
            table.insert(ret, v_6)
        end
    end
    return ret
end
AvatarMember.IsSpacialArmsUnlock = function(self, armsId)
    return self.specialExtraArms[armsId].unlock
end
AvatarMember.RPCSyncOnceHeroArmsAdvancedInfo = function(self, heroId)
    self:CallServer("RPCSyncOnceHeroArmsAdvancedInfo", { heroId = heroId })
end
AvatarMember.RPCSyncOnceHeroArmsAdvancedInfoResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    local heroId = sproto.heroId
    self.armsAdvancedUnlockedInfo[heroId] = nil
    for v_7, v_8 in pairs((sproto.unlockedArmsAdvancedInfoList or {})) do
        if not self.armsAdvancedUnlockedInfo[heroId] then
            self.armsAdvancedUnlockedInfo[heroId] = {}
        end
        local info = { skillUnlockMap = {} }
        for v_13, v_14 in pairs((v_8.skillUnlockInfoList or {})) do
            if v_14 ~= 0 then
                info.skillUnlockMap[v_14] = v_14 ~= 0
            end
        end
        info.useSkillList = {}
        for v_13, v_14 in pairs((v_8.useSkillInfoList or {})) do
            if v_14 ~= 0 then
                info.useSkillList[v_14] = true
            end
        end
        self.armsAdvancedUnlockedInfo[heroId][v_8.armsAdvancedId] = info
    end
    self.armyAddInfo[heroId] = nil
    if sproto.addedExtraArmsAdvancedInfo then
        self.armyAddInfo[heroId] = sproto.addedExtraArmsAdvancedInfo.armsAdvancedIdList
    end
    GameEvent:Fire(GameEvent.ON_ARMS_ADVANCED_SYNC_SUCCESS, heroId)
end
AvatarMember.GetArmyAdvancedUnlockedInfo = function(self, heroId, armyId)
    local cfg = arms_advanced_arms_advanced[armyId]
    if cfg.is_base_army == 1 then
        return true
    end
    local isSpecial = ArmsAdvancedHelper:CheckAddSpecialArmsOpen()
    if isSpecial then
        local hId = self:GetHeroIdBySpecialArmy(armyId)
        if hId == heroId then
            return self:IsSpacialArmsUnlock(armyId)
        end
    end
    local armyIdMap = self.armsAdvancedUnlockedInfo[heroId]
    if not armyIdMap then
        return false
    end
    return armyIdMap[armyId]
end
AvatarMember.GetArmyAdvancedSkillUnlockInfoMap = function(self, heroId, armyId)
    local hero = self:GetHeroByHeroId(heroId)[1]
    if not hero then
        return nil
    end
    local armyIdMap = self.armsAdvancedUnlockedInfo[heroId]
    if not armyIdMap then
        return nil
    end
    local info = armyIdMap[armyId]
    if not info then
        return nil
    end
    return info.skillUnlockMap
end
AvatarMember.CheckArmyAdvancedSkillUnlock = function(self, heroId, armyId, skillId)
    local hero = self:GetHeroByHeroId(heroId)[1]
    if not hero then
        return nil
    end
    local armyIdMap = self.armsAdvancedUnlockedInfo[heroId]
    if not armyIdMap then
        return nil
    end
    local info = armyIdMap[armyId]
    if not info then
        return nil
    end
    local skillUnlockMap = info.skillUnlockMap
    if not skillUnlockMap then
        return nil
    end
    return info.skillUnlockMap[skillId]
end
AvatarMember.GetArmyAdvancedSkillId = function(self, heroId, armyId)
    local hero = self:GetHeroByHeroId(heroId)[1]
    if not hero then
        return nil
    end
    local armyIdMap = self.armsAdvancedUnlockedInfo[heroId]
    if not armyIdMap then
        return nil
    end
    local info = armyIdMap[armyId]
    if not info then
        return nil
    end
    for v_9, v_10 in pairs((info.useSkillList or {})) do
        return v_9
    end
    return nil
end
AvatarMember.ReqUnlockArmyAdvancedSkill = function(self, heroId, armyId, skillId)
    self:CallServer("RPCLearnAdvancedArmySkill", { heroId = heroId, armsAdvancedId = armyId, advancedArmySkillId = skillId })
end
AvatarMember.RPCLearnAdvancedArmySkillResponse = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCLearnAdvancedArmySkillResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    local info = self.armsAdvancedUnlockedInfo[sproto.heroId][sproto.armsAdvancedId]
    if not info.skillUnlockMap then
        info.skillUnlockMap = {}
    end
    info.skillUnlockMap[sproto.advancedArmySkillId] = true
    GameEvent:Fire(GameEvent.ON_UNLOCK_ARMY_ADVANCED_SKILL_SUCCESS, sproto)
end
AvatarMember.ReqUseArmyAdvancedSkill = function(self, heroId, armyId, skillId)
    self:CallServer("RPCUseAdvancedArmySkill", { heroId = heroId, armsAdvancedId = armyId, advancedArmySkillId = skillId })
end
AvatarMember.RPCUseAdvancedArmySkillResponse = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCUseAdvancedArmySkillResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    local info = self.armsAdvancedUnlockedInfo[sproto.heroId][sproto.armsAdvancedId]
    info.useSkillList = {}
    info.useSkillList[sproto.advancedArmySkillId] = true
    GameEvent:Fire(GameEvent.ON_USE_ARMY_ADVANCED_SKILL_SUCCESS, sproto)
end
AvatarMember.RPCHeroUpgradeNotifyResponse = function(self, msgId, sproto)
    self.logger:print_r("RPCHeroUpgradeNotifyResponse sproto:%s", sproto)
    for v_6, v_7 in ipairs((sproto.heroList or {})) do
        self:BuildHeroUpLvNewsTicker(v_7.key, v_7.val)
    end
end
AvatarMember.SRPC_HeroReset = function(self, heroUniqueID, useDiscount, resetFields, useHeroResetCoupon)
    local _tbl_1 = { heroUniqueID = heroUniqueID, useDiscount = useDiscount, resetFields = resetFields, heroResetCountWeekly = self.heroResetCountWeekly, useHeroResetCoupon = (useHeroResetCoupon or false) }
    self:CallServer("SRPC_HeroReset", _tbl_1)
end
AvatarMember.SRPC_HeroResetResponse = function(self, msgId, sproto)
    self.logger:print_r("SRPC_HeroResetResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
    end
    GameEvent:Fire(GameEvent.ON_RESET_HERO_SUCCESS)
end
AvatarMember.IsHeroCanReset = function(self, heroObj)
    return (self:IsHeroSkillCanReset(heroObj) or (self:IsHeroWarBookCanReset(heroObj) or self:IsHeroWarArmyAdvancedCanReset(heroObj)))
end
AvatarMember.IsHeroSkillCanReset = function(self, heroObj)
    if heroObj:IsCustomHero() then
        return false
    end
    local skillTab = heroObj:GetClientSkillList()
    local skill = (skillTab and skillTab[1])
    return (skill and 1 < skill:GetLevel())
end
AvatarMember.IsHeroWarBookCanReset = function(self, heroObj)
    if heroObj:GetQuality() <= 3 then
        return false
    end
    if heroObj:IsStoryHero() then
        return false
    end
    if heroObj:IsCustomHero() then
        return false
    end
    for i_5 = 1, 3 do
        if not (self:GetHeroWarbookLocked(heroObj:GetID(), i_5)) then
            return true
        end
    end
    return false
end
AvatarMember.IsHeroWarArmyAdvancedCanReset = function(self, heroObj)
    if not ArmsAdvancedHelper:CheckOpenByScenarioId() and not ArmsAdvancedHelper:CheckAddSpecialArmsOpen() then
        return false
    end
    local heroId = heroObj:GetHeroId()
    if 0 < #self:GetHeroAddedArmyList(heroId) then
        return true
    end
    local armyIds = ArmsAdvancedHelper:GetArmyListByHeroId(heroId)
    for i_7 = 1, #armyIds do
        local armyId = armyIds[i_7]
        local cfg = (armyId and arms_advanced_arms_advanced[armyId])
        if cfg and cfg.is_base_army ~= 1 and self:GetArmyAdvancedUnlockedInfo(heroId, armyIds[i_7]) then
            return true
        end
    end
    return false
end
AvatarMember.IsHeroKnotFateCanReset = function(self, heroObj)
    return heroObj:HaveKnotFate()
end
AvatarMember.IsHeroGroupSwitchCanReset = function(self, heroObj)
    return heroObj:HaveGroupSwitch()
end
AvatarMember.GetHeroRecArmsByHeroId = function(self, heroId)
    if self.heroRecommendArmsAdvancedInfo and self.heroRecommendArmsAdvancedInfo.heroId == heroId then
        return self.heroRecommendArmsAdvancedInfo
    end
    return nil
end
AvatarMember.SRPC_GetHeroRecommendArmsAdvancedInfo = function(self, heroId)
    self:CallServer("SRPC_GetHeroRecommendArmsAdvancedInfo", { heroId = heroId })
end
AvatarMember.SRPC_GetHeroRecommendArmsAdvancedInfoResponse = function(self, msgId, sproto)
    LogMgr:print_r("SRPC_GetHeroRecommendArmsAdvancedInfoResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.heroRecommendArmsAdvancedInfo = sproto
    GameEvent:Fire(GameEvent.ON_GET_RECOMMEND_ARMS_ADVANCED_INFO, sproto)
end
AvatarMember.CheckHeroIsOfficial = function(self, heroId)
    if heros_heros[heroId] then
        return (heros_heros[heroId].official == 1 and HeroAndSkillHelper:CheckHeroSkillSeasonOpen(heroId))
    end
    return false
end
AvatarMember.CheckShowHeroNewDySkinRedDot = function(self, heroId, appearanceId)
    local appearanceCfg = appearance_appearance[appearanceId]
    if appearanceCfg and appearanceCfg.heroNewRedDotEndTime and 0 < appearanceCfg.heroNewRedDotEndTime and ClientProxy.fistAccountCreateTime then
        local key = CommonConst.ServerRedDotName.heroNewRedDotEndTime .. heroId
        if ClientProxy.fistAccountCreateTime < appearanceCfg.heroNewRedDotEndTime and Util.GetCurTimestamp() < (appearanceCfg.heroNewRedDotEndTime + (tonumber(game_config_common_config.common_red_dot_expire_days.content) * Util.GetOneDaySeconds())) and ClientProxy:GetServerRedDotInfoByKey(key) == nil then
            return true
        end
    end
    return false
end
AvatarMember.GetHeroCfgByHeroName = function(self, heroName)
    if not heroName then
        return nil
    end
    if not self.heroName2CfgDic then
        self.heroName2CfgDic = {}
        for v_5, v_6 in pairs(heros_heros) do
            self.heroName2CfgDic[v_6.name] = v_6
        end
    end
    return self.heroName2CfgDic[heroName]
end
AvatarMember.CheckHeroCanAwake = function(self, hero)
    if hero.arenaState or hero:IsInTargetState(CommonConst.HeroState.Invalid) or hero:IsInTargetState(CommonConst.HeroState.TimeLimit) then
        return false
    end
    local chipNeed = Util.Split(game_config_common_config.hero_upgrade_enlighten_cost_chip.content, ";")
    local chipnum = ClientProxy:GetItemNumById(hero:GetEnlightenChipId())
    local need = (tonumber(chipNeed[(hero:GetEnlightenLevel() + 1)]) or 0)
    return hero:GetEnlightenLevel() < CommonConst.TEAM_HERO_MAX_ENLIGHTEN_LEVEL and need <= chipnum
end
AvatarMember["RPCHeroEnlighten"] = function(self, choosedHeroUniqueIdList)
    self:CallServer("RPCHeroEnlighten", { choosedHeroUniqueIdList = choosedHeroUniqueIdList })
end
AvatarMember["RPCHeroEnlightenResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    local skillList = {}
    local oldEnlightenList = {}
    for v_8, v_9 in pairs((sproto.choosedHeroUniqueIdList or {})) do
        local hero = self:GetHeroByUniqueID(v_9.key)
        if hero then
            table.insert(oldEnlightenList, { key = v_9.key, val = hero:GetEnlightenLevel() })
            hero:SetEnlightenLevel(v_9.val)
            local skill = hero:GetHeroClientSkillByPos(1)
            table.insert(skillList, { key = skill.skillId, val = v_9.val })
        end
    end
    GameEvent:Fire(GameEvent.ON_HERO_AWAKE_SUCCESS, sproto.choosedHeroUniqueIdList, oldEnlightenList)
    GameEvent:Fire(GameEvent.ON_HERO_LIST_CHANGE)
    GameEvent:Fire(GameEvent.ON_ADVANCE_SKILL_SUCCESS, skillList)
end
AvatarMember["IsSpHeroById"] = function(self, heroId)
    local heroCfg = heros_heros[heroId]
    return heroCfg and heroCfg.special_mark and heroCfg.special_mark == "hero_sp"
end
AvatarMember["ShowDefaultSkill"] = function(self, hero)
    if hero and hero.isFromBattleReport then
        return hero.isShowInitSkill
    end
    if ClientProxy:IsHeroReformsApply(hero.heroID) then
        return false
    end
    if ClientProxy:IsHeroActivatedHeroTalentByHeroId(hero.heroID) then
        return false
    end
    if hero:GetHeroExtraTag() == CommonConst.HeroExtraTag.GVGShare then
        return false
    end
    if (not hero.gvgPrepareTag or GVGHelper:IsInGVGMode()) and self:CheckIsGvgEnhanceHero(hero.heroID) then
        local cfg = (GVGHelper:GetFlashHeroCfgByHeroId(hero.heroID) or {})
        if cfg.init_skill and 0 < cfg.init_skill then
            return false
        end
    end
    return true
end
AvatarMember["DRPC_GroupSwitch_Change"] = function(self, heroId, group)
    self:CallServer("DRPC_GroupSwitch_Change", { heroId = heroId, group = group })
end
AvatarMember["DRPC_GroupSwitch_ChangeResponse"] = function(self, msgId, sproto)
    LogMgr:print_r("DRPC_GroupSwitch_ChangeResponse   sproto: %s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    GameEvent:Fire(GameEvent.ON_GROUP_SWITCH_CHANGE, sproto.heroId, sproto.group)
    local tips = "group_switch_success"
    local hero = self:GetHeroDataById(sproto.heroId)
    MessageMgr:ShowMessageByName(tips)
end
AvatarMember["DRPC_HeroTrait_EquipTrait"] = function(self, groupId, traitId)
    self:CallServer("DRPC_HeroTrait_EquipTrait", { groupId = groupId, traitId = traitId })
end
AvatarMember["DRPC_HeroTrait_EquipTraitResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    MessageMgr:ShowMessageByName("hero_remould_feature_install_success_tips")
end
AvatarMember["DRPC_HeroTrait_UnEquipTrait"] = function(self, groupId, traitId)
    self:CallServer("DRPC_HeroTrait_UnEquipTrait", { groupId = groupId, traitId = traitId })
end
AvatarMember["DRPC_HeroTrait_UnEquipTraitResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    MessageMgr:ShowMessageByName("hero_remould_feature_uninstall_success_tips")
end
AvatarMember["DRPC_HeroTrait_SwitchTrait"] = function(self, groupId, traitId)
    self:CallServer("DRPC_HeroTrait_SwitchTrait", { groupId = groupId, traitId = traitId })
end
AvatarMember["DRPC_HeroTrait_SwitchTraitResponse"] = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    if sproto.traitId and heros_trait[sproto.traitId] then
        local traitCfg = heros_trait[sproto.traitId]
        local name = traitCfg.name
        MessageMgr:ShowMessageByName("hero_remould_feature_switch_success_tips", { name = name })
    end
end
AvatarMember["DRPC_HeroTrait_GetGroupInfo"] = function(self)
    self:CallServer("DRPC_HeroTrait_GetGroupInfo")
end
AvatarMember["DRPC_HeroTrait_GetGroupInfoResponse"] = function(self, msgId, sproto)
    for v_6, v_7 in pairs((sproto.group_list or {})) do
        self.heroFeatureGroupInfo[v_7.groupId] = v_7
    end
    GameEvent:Fire(GameEvent.ON_HERO_FEATURE_GROUP_INFO_UPDATE)
end
AvatarMember["IsHeroFeatureSelected"] = function(self, traitId)
    for v_5, v_6 in pairs((self.heroFeatureGroupInfo or {})) do
        if v_6.select_id == traitId then
            return true
        end
    end
    return false
end
AvatarMember["IsHeroFeatureApply"] = function(self, traitId)
    for v_5, v_6 in pairs(self.heroFeatureGroupInfo) do
        if v_6.select_id == traitId and v_6.is_used then
            return true
        end
    end
    return false
end
AvatarMember["IsHeroReformsApply"] = function(self, heroId)
    local traitIdList = HeroHelper:GetTraitIdListByHeroId(heroId)
    for v_6, v_7 in pairs((traitIdList or {})) do
        if self:IsHeroFeatureApply(v_7) then
            return true, v_7
        end
    end
    return false
end
AvatarMember["IsHeroReformsSelected"] = function(self, heroId)
    local traitIdList = HeroHelper:GetTraitIdListByHeroId(heroId)
    for v_6, v_7 in pairs(traitIdList) do
        if self:IsHeroFeatureSelected(v_7) then
            return true
        end
    end
    return false
end
AvatarMember["IsHeroReformsSelectedInGroup"] = function(self, groupId)
    local num = self:HeroReformsSelectedNumInGroup(groupId)
    return 0 < num
end
AvatarMember["HeroReformsSelectedNumInGroup"] = function(self, groupId)
    local list = self:HeroReformsSelectedListInGroup(groupId)
    return #list
end
AvatarMember["HeroReformsSelectedListInGroup"] = function(self, groupId)
    local reformIdList = HeroHelper:GetHeroReformsByGroupId(groupId)
    local list = {}
    for v_7, v_8 in pairs(reformIdList) do
        local cfg = HeroHelper:GetHeroReformCfg(v_8)
        if self:IsHeroReformsSelected(cfg.heroId) then
            table.insert(list, cfg.heroId)
        end
    end
    return list
end
AvatarMember["GetHeroReformGroupInfo"] = function(self, groupId)
    return self.heroFeatureGroupInfo[groupId]
end
AvatarMember["GetHeroReformGroupCDEndTime"] = function(self, groupId)
    local info = self:GetHeroReformGroupInfo(groupId)
    return (info.switch_endtime or 0)
end
AvatarMember["IsGetNewHero"] = function(self, heroId)
    return self.newHeroIdMap[heroId]
end
AvatarMember["CheckIsCommonHero"] = function(self, hero)
    if not hero then
        return false
    end
    local heroId = hero:GetHeroId()
    if HeroHelper:CheckIsIFStoryHero(heroId) then
        return false
    end
    if hero:IsInTargetState(CommonConst.HeroState.Invalid) then
        return false
    end
    if hero:IsInTargetState(CommonConst.HeroState.TimeLimit) then
        return false
    end
    if hero:IsCustomHero() then
        return false
    end
    return not hero:HaveGroupSwitchOther()
end
AvatarMember["RefreshHeroIconData"] = function(self)
    ClientProxy:RefreshHeroTalentIcon()
    ClientProxy:TalentedPeople_WriteAidesDataToHero()
end
return AvatarMember
