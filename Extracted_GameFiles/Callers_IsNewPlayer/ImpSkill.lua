-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\Proxy\AvatarMembers\ImpSkill.lua
require("Data.skill.skills")
local SkillObj = require("heros.SkillObj")
local SeasonHelper = require("CommonHelper.SeasonHelper")
local RewardUtil = require("Reward.RewardUtil")
local AvatarSkill = {}
Property(AvatarSkill, "skillResetCount", DataTypes.Int32Type, 0, Property.SyncToClientAndPersistent)
AvatarSkill.__CtorComp__ = function(self)
    print("ImpSkill ctor", self)
    self.avatarSkillsList = {}
end
AvatarSkill.__DestroyComp__ = function(self)
    print("ImpSkill destroy", self)
end
AvatarSkill.GetAvatarSkillBySkillID = function(self, skillId)
    return self.avatarSkillsList[skillId]
end
AvatarSkill.GetAvatarSkills = function(self)
    return self.avatarSkillsList
end
AvatarSkill.CheckHasSkillBySkillID = function(self, skillId)
    local ret = false
    local isInitSkill, heroId = HeroAndSkillHelper:CheckIsInitSkill(skillId)
    if isInitSkill then
        if ClientProxy:GetHeroDataById(heroId) then
            ret = true
        end
    else
        if self:GetAvatarSkillBySkillID(skillId) then
            ret = true
        end
    end
    return ret
end
AvatarSkill.GetAllSkillsByCopyType = function(self, copyType)
    local ret = {}
    for v_6, v_7 in pairs(self.avatarSkillsList) do
        if v_7:GetCopySkill() == copyType then
            table.insert(ret, v_7)
        end
    end
    return ret
end
AvatarSkill.RPCDelAvatarSkillResponse = function(self, msgId, sproto)
    for v_6, v_7 in pairs(sproto.skillIdList) do
        self:RemoveAvatarSkill(v_7)
    end
    GameEvent:Fire(GameEvent.ON_AVATAR_SKILL_LIST_CHANGE)
end
AvatarSkill.GetCanResetSkillCountByGold = function(self, needCount)
    if not needCount or needCount <= 0 then
        return 0
    end
    local gold = ClientProxy:GetMoneyById(CommonConst.MoneyType.Gold)
    if gold <= 0 then
        return 0
    end
    local costStr = game_config_common_config.skill_reset_gold_cost.content
    local costTbl = Util.Split(costStr, ";")
    local freeCount = tonumber(game_config_common_config.skill_reset_free_times.content)
    local paidResetCount = math.max(0, (ClientProxy.skillResetCount - freeCount))
    local affordCount = 0
    local totalCost = 0
    for i_12 = 1, needCount do
        local costIndex = math.min(#costTbl, (paidResetCount + i_12))
        local cost = tonumber(costTbl[costIndex])
        if (totalCost + cost) > gold then break end
        totalCost = (totalCost + cost)
        affordCount = (affordCount + 1)
        -- continue
        break
    end
    return affordCount, totalCost
end
AvatarSkill.RemoveAvatarSkill = function(self, skillId)
    self.avatarSkillsList[skillId] = nil
end
AvatarSkill.GetReturnCopper = function(self, skill)
    local ret = 0
    if not skill then
        return ret
    end
    for i_6 = 1, skill.level do
        ret = (ret + skill_quality_expDic_ex[skill:GetSkillData().quality][i_6])
    end
    ret = (ret - skill_quality_expDic_ex[skill:GetSkillData().quality][skill.level])
    return ret
end
AvatarSkill.GetLeftFreeResetSkillCount = function(self)
    local maxFreeResetCount = tonumber(game_config_common_config.skill_reset_free_times.content)
    return math.max(0, (maxFreeResetCount - ClientProxy.skillResetCount))
end
AvatarSkill.GetSkillResetCost = function(self, useItemForFree)
    if self:IsNewPlayer() then
        return {}
    end
    local freeTimes = tonumber(game_config_common_config.skill_reset_free_times.content)
    if self.skillResetCount < freeTimes then
        return {}
    end
    if useItemForFree then
        local itemId = tonumber(game_config_common_config.skill_reset_item_id.content)
        return { [1] = { count = 1, id = itemId } }
    end
    local costTime = ((self.skillResetCount - freeTimes) + 1)
    local costTbl = Util.Split(game_config_common_config.skill_reset_gold_cost.content, ";")
    local index = math.min(#costTbl, costTime)
    return { [1] = { id = CommonConst.MoneyType.Gold, count = tonumber(costTbl[index]) } }
end
AvatarSkill.GetHeroResetCost = function(self, useItemForFree)
    if useItemForFree then
        local itemId = ItemIdDefine.HeroResetCoupon
        if 0 < ClientProxy:GetItemNumById(itemId) then
            return { [1] = { count = 1, id = itemId } }
        end
    end
    local costDatas = Util.Split(game_config_common_config.hero_reset_cost.content, ";")
    local useDiscount = ClientProxy.heroResetUseDiscountCountWeekly < tonumber(costDatas[1])
    local costNum = (useDiscount and tonumber(costDatas[3]) or tonumber(costDatas[4]))
    return { [1] = { id = CommonConst.MoneyType.Gold, count = costNum } }
end
AvatarSkill.GetNeedSkillCooper = function(self, sekillData, level, targetLevel)
    local expendSkillExp = 0
    for i_8 = level, (targetLevel - 1) do
        expendSkillExp = (expendSkillExp + skill_quality_expDic_ex[sekillData.quality][i_8])
    end
    return expendSkillExp
end
AvatarSkill.RPCGetAllAvatarSkill = function(self)
    self:CallServer("RPCGetAllAvatarSkill")
end
AvatarSkill.RPCGetAllAvatarSkillResponse = function(self, msgId, sproto)
    LogMgr:print_r(" RPCGetAllAvatarSkillResponse    sproto :%s ", sproto)
    self.avatarSkillsList = {}
    for v_6, v_7 in pairs(sproto.skillList) do
        local oneskill = SkillObj.New(v_7)
        if oneskill then
            self.avatarSkillsList[oneskill.skillId] = oneskill
        end
    end
    GameEvent:Fire(GameEvent.ON_AVATAR_SKILL_LIST_CHANGE)
end
AvatarSkill.ReqHeroInstallSkill = function(self, heroUniqueID, pos, skillId)
    local hero = ClientProxy:GetHeroByUniqueID(heroUniqueID)
    local skill = self:GetAvatarSkillBySkillID(skillId)
    local armyTeam = ClientProxy:GetArmyTeamByHeroUniqueID(heroUniqueID)
    local errCode = HeroAndSkillHelper:CheckSameNameSkillCanAdd(hero, skill, armyTeam)
    if errCode ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(errCode)
        return
    end
    self:CallServer("RPCHeroInstallSkill", { heroUniqueID = heroUniqueID, position = pos, skillId = skillId })
end
AvatarSkill.RPCHeroInstallSkillResponse = function(self, msgId, sproto)
    if sproto.code == ErrCode.SUCCESS then
        local hero = self:GetHeroByUniqueID(sproto.heroUniqueID)
        local skill = self:GetAvatarSkillBySkillID(sproto.skillId)
        hero:AddSkill(skill, sproto.position)
        table.insert(skill.userList, hero.ID)
        ClientRedDotMgr:RefreshSkillRedDot()
        GameEvent:Fire(GameEvent.ON_HERO_INSTALL_SKILL_SUCCESS)
    else
        MessageMgr:ShowErrorCode(sproto.code)
    end
end
AvatarSkill.RPCHeroUnInstallSkill = function(self, heroUniqueID, position)
    if position == 1 then
        print("if remove skill at first position, please use RPCHeroResetSkill")
        return
    end
    local hero = self:GetHeroByUniqueID(heroUniqueID)
    if not hero then
        print(" hero not found when reset first skill")
        return
    end
    local skill = hero:GetHeroSkillByPos(position)
    if not skill then
        print(" this hero doesn't have skill at this position : " .. position)
        return
    end
    self:CallServer("RPCHeroUnInstallSkill", { heroUniqueID = heroUniqueID, position = position })
end
AvatarSkill.RPCHeroUnInstallSkillResponse = function(self, msgId, sproto)
    LogMgr:print_r(" RPCHeroUnInstallSkillResponse    sproto :%s ", sproto)
    if sproto.code == ErrCode.SUCCESS then
        local hero = nil
        local skill = nil
        hero = self:GetHeroByUniqueID(sproto.heroUniqueID)
        skill = hero:GetHeroSkillByPos(sproto.position)
        hero:DelHeroSkillByPos(sproto.position)
        skill:DelUserByHeroUniqueID(sproto.heroUniqueID)
        ClientRedDotMgr:RefreshSkillRedDot()
        GameEvent:Fire(GameEvent.ON_HERO_UNINSTALL_SKILL_SUCCESS, skill.skillId)
    else
        MessageMgr:ShowErrorCode(sproto.code)
    end
end
AvatarSkill.RPCHeroResetSkill = function(self, heroUniqueID, skillLv, useItemForFree)
    local hero = self:GetHeroByUniqueID(heroUniqueID)
    if not hero then
        print(" hero not found when reset first skill")
        return
    end
    local skill = hero:GetHeroSkillByPos(1)
    if skill.level == 1 then
        print(" skill level is lv1 , noneed reset ")
        return
    end
    self:CallServer("RPCHeroResetSkill", { heroUniqueID = heroUniqueID, skillLv = skillLv, useItemForFree = useItemForFree })
end
AvatarSkill.RPCHeroResetSkillResponse = function(self, msgId, sproto)
    if sproto.code == ErrCode.SUCCESS then
        self:OnResetHeroInitSkill(sproto.heroUniqueID, sproto.moneyNum)
    else
        MessageMgr:ShowErrorCode(sproto.code)
    end
end
AvatarSkill.RPCHeroResetSkillAndUninstallSkillAndEquips = function(self, heroUniqueID, skillLv, useItemForFree)
    local hero = self:GetHeroByUniqueID(heroUniqueID)
    if not hero then
        print(" hero not found when reset first skill")
        return
    end
    self:CallServer("RPCHeroResetSkillAndUninstallSkillAndEquips", { heroUniqueID = heroUniqueID, skillLv = skillLv, useItemForFree = useItemForFree })
end
AvatarSkill.RPCHeroResetSkillAndUninstallSkillAndEquipsResponse = function(self, msgId, sproto)
    if sproto.code == ErrCode.SUCCESS then
        self:OnResetHeroInitSkill(sproto.heroUniqueID, sproto.moneyNum)
        GameEvent:Fire(GameEvent.ON_RESET_HERO_SUCCESS)
    else
        MessageMgr:ShowErrorCode(sproto.code)
    end
end
AvatarSkill.RPCResetAvatarSkill = function(self, skillId, skillLv, useItemForFree)
    local skill = self:GetAvatarSkillBySkillID(skillId)
    if skill then
        if skill.level == 1 then
            print("skill level is one , doesn't need reset")
            return
        else
            self:CallServer("RPCResetAvatarSkill", { skillId = skillId, skillLv = skillLv, useItemForFree = useItemForFree })
        end
    else
        print("can't find this skill : " .. skillId)
    end
end
AvatarSkill.RPCResetAvatarSkillResponse = function(self, msgId, sproto)
    print("  RPCResetAvatarSkillResponse  ")
    if sproto.code == ErrCode.SUCCESS then
        self:OnResetAvatarSkill(sproto.skillId, sproto.moneyNum)
    else
        MessageMgr:ShowErrorCode(sproto.code)
    end
end
AvatarSkill.RPCUpgradeHeroInitSkill = function(self, heroUniqueID, targetLevel)
    self:CallServer("RPCUpgradeHeroInitSkill", { heroUniqueID = heroUniqueID, targetLevel = targetLevel })
end
AvatarSkill.RPCUpgradeHeroInitSkillResponse = function(self, msgId, sproto)
    if sproto.code == ErrCode.SUCCESS then
        local hero = self:GetHeroByUniqueID(sproto.heroUniqueID)
        local skill = hero:GetHeroSkillByPos(1)
        if sproto.level then
            skill.level = sproto.level
        else
            skill:UpgradeLevel()
        end
        GameEvent:Fire(GameEvent.ON_UPGRADE_SKILL_SUCCESS, skill.skillId)
        self:OnSkillLevelUpgrade(skill)
    else
        if sproto.code then
            MessageMgr:ShowErrorCode(sproto.code)
        end
    end
    GameEvent:Fire(GameEvent.ON_UPDATE_SKILL_RET)
end
AvatarSkill.RPCUpgradeAvatarSkill = function(self, skillId, targetLevel)
    self:CallServer("RPCUpgradeAvatarSkill", { skillId = skillId, targetLevel = targetLevel })
end
AvatarSkill.RPCUpgradeAvatarSkillResponse = function(self, msgId, sproto)
    if sproto.code == ErrCode.SUCCESS then
        local skill = self:GetAvatarSkillBySkillID(sproto.skillId)
        if sproto.level then
            skill.level = sproto.level
        else
            skill:UpgradeLevel()
        end
        GameEvent:Fire(GameEvent.ON_UPGRADE_SKILL_SUCCESS, skill.skillId)
        self:OnSkillLevelUpgrade(skill)
    else
        if sproto.code then
            MessageMgr:ShowErrorCode(sproto.code)
        end
    end
    GameEvent:Fire(GameEvent.ON_UPDATE_SKILL_RET)
end
AvatarSkill.RPCUpgradeAvatarSkillList = function(self, heroInitSkillUpgradeInfoList, skillUpgradeInfoList)
    local request = { heroInitSkillUpgradeInfoList = heroInitSkillUpgradeInfoList, skillUpgradeInfoList = skillUpgradeInfoList }
    self:CallServer("RPCUpgradeAvatarSkillList", request)
end
AvatarSkill.RPCUpgradeAvatarSkillListResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    if sproto.successHeroInitSkillUpgradeInfoList then
        for v_6, v_7 in ipairs(sproto.successHeroInitSkillUpgradeInfoList) do
            local hero = self:GetHeroByUniqueID(v_7.heroUniqueID)
            if hero then
                local skill = hero:GetHeroSkillByPos(1)
                skill.level = v_7.targetLevel
                self:OnSkillLevelUpgrade(skill)
            end
        end
    end
    if sproto.successSkillUpgradeInfoList then
        for v_6, v_7 in ipairs(sproto.successSkillUpgradeInfoList) do
            local skill = self:GetAvatarSkillBySkillID(v_7.skillId)
            if skill then
                skill.level = v_7.targetLevel
                self:OnSkillLevelUpgrade(skill)
            end
        end
    end
    GameEvent:Fire(GameEvent.ON_BATCH_UPGRADE_SKILL_SUCCESS)
end
AvatarSkill.RPCResetAvatarSkillList = function(self, resetHeroInitSkillInfoList, resetAvatarSkillInfoList)
    local request = { resetHeroInitSkillInfoList = resetHeroInitSkillInfoList, resetAvatarSkillInfoList = resetAvatarSkillInfoList }
    self:CallServer("RPCResetAvatarSkillList", request)
end
AvatarSkill.RPCResetAvatarSkillListResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    if sproto.successHeroInitSkillInfoList then
        for v_6, v_7 in ipairs(sproto.successHeroInitSkillInfoList) do
            self:OnResetHeroInitSkill(v_7.heroUniqueID)
        end
    end
    if sproto.successAvatarSkillInfoList then
        for v_6, v_7 in ipairs(sproto.successAvatarSkillInfoList) do
            self:OnResetAvatarSkill(v_7.skillId)
        end
    end
    GameEvent:Fire(GameEvent.ON_BATCH_RESET_SKILL_SUCCESS)
end
AvatarSkill.OnResetAvatarSkill = function(self, skillId, returnCopperNum)
    local skill = self:GetAvatarSkillBySkillID(skillId)
    if skill then
        skill:ResetLevel()
        GameEvent:Fire(GameEvent.ON_UPGRADE_SKILL_SUCCESS, skillId)
    end
    if returnCopperNum then
        self:ShowCopperRewardPopup(returnCopperNum)
    end
end
AvatarSkill.OnResetHeroInitSkill = function(self, heroUniqueID, returnCopperNum)
    local hero = self:GetHeroByUniqueID(heroUniqueID)
    if hero then
        local skill = hero:GetHeroSkillByPos(1)
        skill:ResetLevel()
        GameEvent:Fire(GameEvent.ON_UPGRADE_SKILL_SUCCESS, skill.skillId)
    end
    if returnCopperNum then
        self:ShowCopperRewardPopup(returnCopperNum)
    end
end
AvatarSkill.ShowCopperRewardPopup = function(self, moneyNum)
    if not moneyNum or moneyNum <= 0 then
    else
        local copperCurrencyId = Util.GetCurrencyIdByField("copper")
        local rewardTemplate = RewardUtil:FromOne2Template(copperCurrencyId, moneyNum)
        local rewardList = RewardUtil:Template2List(rewardTemplate)
        UIMgr:ShowUI("CongrasTipsUI", function(sdu)
            sdu:SetData(rewardList)
        end)
        return
    end
end
AvatarSkill.OnSkillLevelUpgrade = function(self, skill)
    if skill == nil or skill.level == nil then
        return
    end
    if skill.level < CommonConst.SkillMaxLevel then
        return
    end
    local count = 0
    local heroList = ClientProxy:GetAllLegalHero(true)
    for v_7, v_8 in pairs(heroList) do
        local skill = v_8:GetHeroSkillByPos(1)
        if skill and skill.level == CommonConst.SkillMaxLevel then
            count = (count + 1)
        end
    end
    for v_7, v_8 in pairs(self.avatarSkillsList) do
        if v_8.level == CommonConst.SkillMaxLevel then
            count = (count + 1)
        end
    end
    if count == 6 then
        SDKMgr:OneSDK_OnGameAddiction("sg_skill_level_10_count_6")
    end
end
AvatarSkill.GetSkillPosition = function(self, skillId, heroUniqueID)
    if heroUniqueID and skillId then
        local hero = self:GetHeroByUniqueID(heroUniqueID)
        return hero:GetSkillPosById(skillId)
    end
end
AvatarSkill.GetChipSkillById = function(self, skillId)
    if not skills_skills[skillId] then
        LogMgr:error("skillId %s not find ", skillId)
        return nil
    end
    local items = ClientProxy:GetItemsById(skills_skills[skillId].chip_id)
    local num = 0
    for v_7, v_8 in pairs(items) do
        num = (num + v_8.num)
    end
    local oneskill = SkillObj.New({ skillId = skillId })
    oneskill.isChip = true
    oneskill.chipNum = 0
    return oneskill
end
AvatarSkill.RPCNotifySkillResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCNotifySkillResponse sproto :%s ", sproto)
    for v_6, v_7 in pairs(sproto.skillList) do
        local skill = self:GetAvatarSkillBySkillID(v_7.skillId)
        if skill then
            skill:InitFromData(v_7)
        else
            local oneskill = SkillObj.New(v_7)
            if oneskill then
                self.avatarSkillsList[oneskill.skillId] = oneskill
            end
        end
    end
    if 0 < #sproto.skillList then
        GameEvent:Fire(GameEvent.ON_AVATAR_SKILL_LIST_CHANGE)
    end
end
AvatarSkill.GetChipBySkillId = function(self, skillId)
    local max = tonumber(game_config_common_config.composite_skill_chip_cost.content)
    if not skills_skills[skillId] then
        LogMgr:error("skillId %s not find ", skillId)
        return 0, max
    end
    local has = ClientProxy:GetItemNumById(skills_skills[skillId].chip_id)
    return has, max
end
AvatarSkill.RPCUpgradeAvatarSkillOrder = function(self, skills)
    self:CallServer("RPCUpgradeAvatarSkillOrder", { skills = skills })
end
AvatarSkill.RPCUpgradeAvatarSkillOrderResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCUpgradeAvatarSkillOrderResponse sproto :%s ", sproto)
    if sproto.code == ErrCode.SUCCESS then
        for v_6, v_7 in pairs(sproto.skills) do
            local skill = self:GetAvatarSkillBySkillID(v_7.key)
            if skill then
                skill:AddOrderLevel((v_7.val - skill:GetOrderLevel()))
                self:DelOneSkillRedDot(skill, "advance", true)
            end
        end
        GameEvent:Fire(GameEvent.ON_ADVANCE_SKILL_SUCCESS, sproto.skills)
    else
        MessageMgr:ShowErrorCode(sproto.code)
    end
    GameEvent:Fire(GameEvent.ON_ADVANCE_SKILL_RET)
end
AvatarSkill.RPCUseSkillSkinResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCUseSkillSkinResponse sproto :   %s ", sproto)
    local skillId = sproto.skillId
    local isInitSkill, heroId = HeroAndSkillHelper:CheckIsInitSkill(skillId)
    local skinInfo = { skinId = sproto.appearanceId }
    if isInitSkill then
        local hero = ClientProxy:GetHeroDataById(heroId)
        local skill = (hero and hero:GetHeroSkillByPos(1))
        if skill then
            skill:ChangeSkillSkinInfo(skinInfo)
        end
    else
        local skill = self:GetAvatarSkillBySkillID(skillId)
        if skill then
            skill:ChangeSkillSkinInfo(skinInfo)
        else
            MessageMgr:ShowMessageByName("BaoWuCommonUI_donot_have_skill")
        end
    end
    GameEvent:Fire(GameEvent.ON_SKILL_USE_APPEARANCE, sproto.appearanceId, skillId)
end
AvatarSkill.AddOneSkillRedDot = function(self, skill, dotType)
    local id = skill.skillId
    local type, str = Util.GetSkillRedDotNameByType(skills_skills[id].type)
    local pp = Util.RedDotConfigFormat(str, { [1] = id })
    local name = Util.RedDotConfigFormat(str, { [1] = id, [2] = dotType })
    ClientRedDotMgr:AddNode(pp, type)
    ClientRedDotMgr:AddNode(name, pp)
    ClientRedDotMgr:SetValue(str, { [1] = id, [2] = dotType }, 1)
end
AvatarSkill.GetSkillRedDotVal = function(self, skillId)
    local type, str = Util.GetSkillRedDotNameByType(skills_skills[skillId].type)
    local name = Util.RedDotConfigFormat(str, { [1] = skillId })
    return (ClientRedDotMgr:GetNode(name):GetValue() or 0)
end
AvatarSkill.DelOneSkillRedDot = function(self, skill, dotType, save)
    local skillId = skill.skillId
    if dotType == "advance" and save then
        local readSet = UserData:GetPlayerTable("advanceRead")
        readSet[skillId] = 1
        UserData:SetPlayerTable("advanceRead", readSet)
    end
    local type, str = Util.GetSkillRedDotNameByType(skills_skills[skillId].type)
    ClientRedDotMgr:SetValue(str, { [1] = skillId, [2] = dotType }, 0)
end
AvatarSkill.CheckSkillCanAdvance = function(self, skill)
    if skill then
        local chipNeed = Util.Split(game_config_common_config.skill_upgrade_star_cost_chip.content, ",")
        local chipnum = self:GetChipBySkillId(skill.skillId)
        local need = tonumber(chipNeed[(skill:GetOrderLevel() + 1)])
        if not need then
            return false
        end
        if need <= chipnum then
            return true
        end
    end
    return false
end
AvatarSkill.RefreshSkillsCanAdvance = function(self, againId, type)
    local readSet = UserData:GetPlayerTable("advanceRead")
    if againId and readSet[againId] and type == "advance" then
        readSet[againId] = nil
        UserData:SetPlayerTable("advanceRead", readSet)
    end
    if againId then
        local skill = self:GetAvatarSkillBySkillID(againId)
        if skill and skill:GetOrderLevel() < 5 and skills_skills[skill.skillId] and 3 < skill:GetQuality() then
            if self:CheckSkillCanAdvance(skill) then
                self:AddOneSkillRedDot(skill, "advance")
            else
                self:DelOneSkillRedDot(skill, "advance")
            end
        end
        return
    end
    for v_7, v_8 in pairs((self.avatarSkillsList or {})) do
        if not readSet[v_8.skillId] and v_8:GetOrderLevel() < 5 and skills_skills[v_8.skillId] and 3 < v_8:GetQuality() then
            if self:CheckSkillCanAdvance(v_8) then
                self:AddOneSkillRedDot(v_8, "advance")
            else
                self:DelOneSkillRedDot(v_8, "advance")
            end
        end
    end
end
AvatarSkill.RefreshSkillDetailRedDot = function(self, skillId)
    ClientRedDotMgr:SetValue("skillAdvance", {}, 0)
    local chipNeed = Util.Split(game_config_common_config.hero_upgrade_star_cost_chip.content, ",")
    local skill = self:GetAvatarSkillBySkillID(skillId)
    if skill and skill:GetOrderLevel() < 5 and skills_skills[skill.skillId] then
        local chipnum = self:GetChipBySkillId(skill.skillId)
        local need = tonumber(chipNeed[(skill:GetOrderLevel() + 1)])
        local readSet = UserData:GetPlayerTable("advanceRead")
        if need <= chipnum and not readSet[skillId] then
            ClientRedDotMgr:SetValue("skillAdvance", {}, 1)
        end
    end
end
AvatarSkill.GetUnequipedSkills = function(self, quality)
    local ret = {}
    for v_6, v_7 in pairs((self.avatarSkillsList or {})) do
        if table.Length(v_7.userList) == 0 and v_7:GetQuality() == quality then
            table.insert(ret, v_7)
        end
    end
    table.sort(ret, function(l, r)
        if l.orderLevel == r.orderLevel then
            return l.skillId < r.skillId
        else
            return r.orderLevel < l.orderLevel
        end
    end)
    return ret
end
AvatarSkill.GetChipFormSkill = function(self, skill, chipNum)
    local ret = {}
    local gotChipNum = 0
    local copperNum = 0
    local mirrorSkill = SkillObj.New(skill:WritePropData())
    local chipNeed = Util.Split(game_config_common_config.skill_upgrade_star_cost_chip.content, ",")
    for i_11 = skill:GetOrderLevel(), 1, -1 do
        local num = tonumber(chipNeed[i_11])
        gotChipNum = (gotChipNum + num)
        mirrorSkill:AddOrderLevel(-1)
        mirrorSkill.notShowLevel = true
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
        table.insert(ret, { isShowName = true, skill = mirrorSkill, id = mirrorSkill.skillId })
    end
    if 0 < gotChipNum then
        local i = { notShowNum = true, showBg2 = true, id = skills_skills[mirrorSkill.skillId].chip_id, num = gotChipNum }
        table.insert(ret, i)
    end
    if del and 1 < mirrorSkill.level then
        for i_12 = 1, mirrorSkill.level do
            copperNum = (copperNum + skill_quality_expDic_ex[mirrorSkill:GetSkillData().quality][i_12])
        end
        copperNum = (copperNum - skill_quality_expDic_ex[mirrorSkill:GetSkillData().quality][mirrorSkill.level])
        table.insert(ret, { id = Util.GetCurrencyIdByField("copper"), num = copperNum })
    end
    return ret
end
AvatarSkill.CheckSkillIsOfficial = function(self, skillId)
    if skills_skills[skillId] then
        local heroIds = ClientProxy:GetHeroIdByUseInitSkill(skillId)
        if heroIds and 0 < #heroIds then
            for v_6, v_7 in pairs(heroIds) do
                if ClientProxy:CheckHeroIsOfficial(v_7) then
                    return true
                end
            end
        else
            return HeroAndSkillHelper:CheckHeroSkillSeasonOpen(skillId)
        end
    end
    return false
end
AvatarSkill.DRPC_JingCopySkillSystem_SelectCopySkill = function(self, skillId)
    self:CallServer("DRPC_JingCopySkillSystem_SelectCopySkill", { skillId = skillId })
end
AvatarSkill.DRPC_JingCopySkillSystem_SelectCopySkillResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.lastSelectCopySkillTimes = (self.lastSelectCopySkillTimes or {})
    self.lastSelectCopySkillTimes[sproto.jingInfo.dropId] = sproto.jingInfo.lastSelectSkillTime
    GameEvent:Fire(GameEvent.ON_AVATAR_SKILL_LIST_CHANGE)
end
AvatarSkill.DRPC_JingCopySkillSystem_GetBaseInfo = function(self)
    self:CallServer("DRPC_JingCopySkillSystem_GetBaseInfo")
end
AvatarSkill.DRPC_JingCopySkillSystem_GetBaseInfoResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.lastSelectCopySkillTimes = (self.lastSelectCopySkillTimes or {})
    for v_6, v_7 in ipairs((sproto.jingInfo or {})) do
        self.lastSelectCopySkillTimes[v_7.dropId] = v_7.lastSelectSkillTime
    end
end
AvatarSkill.CheckIsCommonSkill = function(self, skill)
    if not skill then
        return false
    end
    local skillId = skill.skillId
    if HeroAndSkillHelper:CheckIsCopySkill(skillId) then
        return false
    end
    if HeroAndSkillHelper:CheckIsJingCopySkill(skillId) then
        return false
    end
    return not HeroAndSkillHelper:CheckIsYingCopySkill(skillId)
end
AvatarSkill.CheckIsGVGSupportSkill = function(self, skill)
    if not skill then
        return
    end
    local skillId = skill.skillId
    return self:GetGVGSupportSkillId() == skillId
end
AvatarSkill.SRPC_GetHeroSkillInstallHistory = function(self, heroId)
    self:CallServer("SRPC_GetHeroSkillInstallHistory", { heroId = heroId })
end
AvatarSkill.SRPC_GetHeroSkillInstallHistoryResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.heroSkillInstallHistory = (self.heroSkillInstallHistory or {})
    self.heroSkillInstallHistory[sproto.heroId] = sproto.skillIdList
    GameEvent:Fire(GameEvent.ON_GET_HERO_INSTALL_SKILL_HISTORY, sproto.heroId)
end
AvatarSkill.GetHeroSkillInstallHistory = function(self, heroId)
    self.heroSkillInstallHistory = (self.heroSkillInstallHistory or {})
    return (self.heroSkillInstallHistory[heroId] or {})
end
AvatarSkill.RPCHeroExchangeSkill = function(self, heroUniqueID, position, newSkillId, goldCost, isFree, isSmartMode)
    if position == 1 then
        return
    end
    local hero = self:GetHeroByUniqueID(heroUniqueID)
    if not hero then
        return
    end
    local oldSkill = hero:GetHeroSkillByPos(position)
    if not oldSkill then
        return
    end
    local _tbl_1 = { heroUniqueID = heroUniqueID, position = position, newSkillId = newSkillId, goldCost = (goldCost or 0), isFree = (isFree or false), isSmartExchange = (isSmartMode or false) }
    self:CallServer("RPCHeroExchangeSkill", _tbl_1)
end
AvatarSkill.RPCHeroExchangeSkillResponse = function(self, msgId, sproto)
    if sproto.code == ErrCode.SUCCESS then
        ClientRedDotMgr:RefreshSkillRedDot()
        GameEvent:Fire(GameEvent.ON_HERO_EXCHANGE_SKILL_SUCCESS)
    else
        MessageMgr:ShowErrorCode(sproto.code)
    end
end
return AvatarSkill
