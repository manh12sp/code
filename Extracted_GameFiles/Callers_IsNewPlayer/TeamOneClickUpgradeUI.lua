-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\UI\Control\TeamOneClickUpgradeUI.lua
local TeamOneClickUpgradeBaseUI = require("UI.Control.BaseControl.TeamOneClickUpgradeBaseUI")
local UIPool = require("UI.Common.UIPool")
local LineupApplyHeroRender = require("UI.CustomRender.LineupApplyHeroRender")
local LineupApplySkillRender = require("UI.CustomRender.LineupApplySkillRender")
local HeroHelper = require("heros.HeroHelper")
local TopBarRenderData = require("UI.RenderData.TopBarRenderData")
local SkillObj = require("heros.SkillObj")
local TeamOneClickUpgradeUI = BaseClass("TeamOneClickUpgradeUI", TeamOneClickUpgradeBaseUI)
TeamOneClickUpgradeUI.CountColor = { NotEnough = "#FF6257", Enough = "#E5E5E5", CostColor = "#E0D19D" }
TeamOneClickUpgradeUI.OnInit = function(self)
    local topbarData = TopBarRenderData.New()
    topbarData.title = ""
    topbarData.showMoneyList = { "jade", "gold" }
    topbarData.func = function()
        self:Hide()
    end
    self.ui.topBarSRender:SetData(topbarData)
    self.ui.topBarSRender:SetMoneyRTransActive(false)
    self.targetArmyIdx = 0
    self.curSelectArmyTeamType = CommonConst.ArmyTeamType.MainCity
    self.displaceHeroList = {}
    self.displaceUseType = 1
    self.displacingHeroList = {}
    self.currentDisplacingIndex = 0
    self.isDisplacing = false
    self.isHeroCostGold = false
    self.isSkillCostGold = false
    self.armyTeam = nil
    self.heroCostMsg = nil
    self.isHeroCostOther = false
    self.isFirstRefreshCost = true
    self.heroPool = UIPool.New(self.ui.renderHeroRTrans.gameObject, LineupApplyHeroRender, self.ui.ContentRTrans)
    self.skillPool = UIPool.New(self.ui.renderSkillChangeRTrans.gameObject, LineupApplySkillRender, self.ui.SkillContentRTrans)
    self.ui.renderHeroRTrans.gameObject:SetActive(false)
    self.ui.renderSkillChangeRTrans.gameObject:SetActive(false)
    self.ui.resetSkillTogTog:SetIsOnWithoutNotify((ClientProxy:IsNewPlayer() and not self:CheckAllUnequippedSkillsAreLevel1()))
    self.ui.onlyFreeTogTog:SetIsOnWithoutNotify(false)
    Util.SetActive(self.ui.onlyFreeTogTog, false)
    GameEvent:Register(GameEvent.HERO_LV_EXCHANGE_SUCCESS, self, self.OnHeroExchangeSuccess)
    GameEvent:Register(GameEvent.HERO_LV_EXCHANGE_FAIL, self, self.OnHeroExchangeFail)
    GameEvent:Register(GameEvent.ON_BATCH_UPGRADE_SKILL_SUCCESS, self, self.OnSkillUpgradeSuccess)
    GameEvent:Register(GameEvent.ON_BATCH_RESET_SKILL_SUCCESS, self, self.Refresh)
    GameEvent:Register(GameEvent.ON_MONEY_CHANGED, self, self.Refresh)
    GameEvent:Register(GameEvent.ON_TEAM_HERO_UPDATE, self, self.Refresh)
end
TeamOneClickUpgradeUI.OnShow = function(self)
    self:Refresh()
end
TeamOneClickUpgradeUI.OnReConnect = function(self) end
TeamOneClickUpgradeUI.OnHide = function(self) end
TeamOneClickUpgradeUI.OnUnInit = function(self)
    if self.heroPool then
        self.heroPool:Destroy()
        self.heroPool = nil
    end
    if self.skillPool then
        self.skillPool:Destroy()
        self.skillPool = nil
    end
end
TeamOneClickUpgradeUI.SetData = function(self, targetArmyIdx, armyTeamType)
    self.targetArmyIdx = targetArmyIdx
    self.curSelectArmyTeamType = (armyTeamType or CommonConst.ArmyTeamType.MainCity)
end
TeamOneClickUpgradeUI.Refresh = function(self)
    self.armyTeam = ClientProxy:GetArmyTeamByNumber(self.targetArmyIdx)
    self:RefreshHeroUpgrade()
    self:RefreshSkillUpgrade()
end
TeamOneClickUpgradeUI.RefreshHeroUpgrade = function(self)
    self.heroPool:RemoveAllRender()
    self.displaceHeroList = {}
    local heroList = self.armyTeam:GetHeroList()
    table.sort(heroList, function(a, b)
        return a:GetLevel() < b:GetLevel()
    end)
    local idleHeroes = self:GetIdleHeroesSortedByLevel()
    local curIdleHeroIdx = 1
    for v_7, v_8 in ipairs(heroList) do
        local heroId = v_8:GetHeroId()
        local heroLevel = v_8:GetLevel()
        local heroEnergy = v_8:GetEnergy()
        local idleHero = nil
        if curIdleHeroIdx <= #idleHeroes and heroLevel < idleHeroes[curIdleHeroIdx]:GetLevel() then
            idleHero = idleHeroes[curIdleHeroIdx]
            curIdleHeroIdx = (curIdleHeroIdx + 1)
        end
        if idleHero then
            local idleHeroId = idleHero:GetHeroId()
            local idleHeroLevel = idleHero:GetLevel()
            local idleHeroEnergy = idleHero:GetEnergy()
            local endFromEnergy, endToEnergy = ClientProxy:GetExchangedHeroEnergy(heroLevel, heroEnergy, idleHeroLevel, idleHeroEnergy)
            local fromHeroInfo = { heroId = heroId, armyNumber = self.targetArmyIdx, oldEnergy = heroEnergy, oldLevel = heroLevel, newEnergy = endFromEnergy, newLevel = idleHeroLevel }
            local toHeroInfo = { armyNumber = 0, heroId = idleHeroId, oldEnergy = idleHeroEnergy, oldLevel = idleHeroLevel, newEnergy = endToEnergy, newLevel = heroLevel }
            local displaceData = { operateType = 3, fromHeroInfo = fromHeroInfo, toHeroInfo = toHeroInfo, targetArmyIdx = self.targetArmyIdx, heroIndex = v_8:GetIndex() }
            table.insert(self.displaceHeroList, displaceData)
        end
    end
    table.sort(self.displaceHeroList, function(a, b)
        return a.heroIndex < b.heroIndex
    end)
    for v_7, v_8 in ipairs(self.displaceHeroList) do
        local render = self.heroPool:GetRender()
        render:SetData(v_8)
    end
    local hasDisplace = 0 < #self.displaceHeroList
    self.ui.panelEmptyRTrans.gameObject:SetActive(not hasDisplace)
    self:RefreshHeroCostPanel()
end
TeamOneClickUpgradeUI.RefreshHeroCostPanel = function(self)
    local displaceNum = #self.displaceHeroList
    local lackNum = 0
    self.heroCostMsg = nil
    self.isHeroCostOther = false
    if 0 < displaceNum then
        if ClientProxy:IsNewPlayer() then
            Util.SetActive(self.ui.panelHeroCount1RTrans, false)
            Util.SetActive(self.ui.panelHeroCount2RTrans, true)
            Util.SetActive(self.ui.btnCostchangeBtn, false)
            Util.SetActive(self.ui.imgLineRTrans, false)
            self.ui.txtHeroFreeTimeTxt.text = MessageMgr:FormatMessageByName("hero_lv_exchange_new_player_free")
        else
            local freeCount = HeroHelper:GetHeroExchangeFreeCount(ClientProxy)
            local freeLeftNum = (freeCount - ClientProxy.heroLvExchangeFreeCount)
            local needOtherNum = math.max(0, (displaceNum - freeLeftNum))
            self.isHeroCostOther = 0 < needOtherNum
            if 0 < freeLeftNum then
                local freeTimeStr = MessageMgr:FormatMessageByName("OneClickUpgradeUI_displace_num")
                if displaceNum > freeLeftNum or not self.CountColor.Enough then
                    local colorStr = self.CountColor.NotEnough
                end
                freeTimeStr = string.format("%s <color=%s>%s</color>/<color=%s>%s</color>", freeTimeStr, 0, freeLeftNum, self.CountColor.CostColor, displaceNum)
                self.ui.txtHeroFreeTimeTxt.text = freeTimeStr
            end
            self.ui.panelHeroCount2RTrans.gameObject:SetActive(0 < freeLeftNum)
            local itemId = tonumber(game_config_common_config.hero_reset_item_id.content)
            local itemNum = ClientProxy:GetItemNumById(itemId)
            self.ui.btnCostchangeBtn.gameObject:SetActive((self.isHeroCostOther and needOtherNum <= itemNum))
            self.ui.panelHeroCount1RTrans.gameObject:SetActive(self.isHeroCostOther)
            if self.isHeroCostOther then
                local goldNum = ClientProxy:GetMoneyById(CommonConst.MoneyType.Gold)
                local needCostGold = HeroHelper:GetHeroExchangeCostAllNextX(displaceNum, ClientProxy)
                if goldNum < needCostGold then
                    if needOtherNum <= itemNum then
                        self.displaceUseType = 1
                    end
                    lackNum = (lackNum + 1)
                end
                if itemNum < needOtherNum then
                    if self.isFirstRefreshCost then
                        self.displaceUseType = 2
                        self.isFirstRefreshCost = false
                    end
                    lackNum = (lackNum + 1)
                end
                if self.displaceUseType == 1 then
                    self.ui.imgHeroIconImg.sprite = self:LoadAnyUISpriteByPath(Util.GetItemIconPathByID(itemId))
                    if needOtherNum > itemNum or not self.CountColor.Enough then
                        local color = self.CountColor.NotEnough
                    end
                    if needOtherNum <= itemNum then
                    else
                        self.heroCostMsg = MessageMgr:FormatMessageByName("lineup_apply_dont_have_exchangenum")
                    end
                    self.ui.txtHeroNumTxt.text = string.format("<color=%s>%s</color>/<color=%s>%s</color>", self.ui.imgHeroIconImg, itemNum, self.CountColor.CostColor, needOtherNum)
                else
                    if self.displaceUseType == 2 then
                        self.ui.imgHeroIconImg.sprite = self:LoadAnyUISpriteByPath(Util.GetMoneyIconPathById(CommonConst.MoneyType.Gold))
                        if needCostGold > goldNum or not self.CountColor.Enough then
                            local color = self.CountColor.NotEnough
                        end
                        if goldNum < needCostGold then
                            self.heroCostMsg = MessageMgr:FormatMessageByName("lineup_apply_dont_have_exchangenum_no_item")
                        end
                        self.ui.txtHeroNumTxt.text = string.format("<color=%s>%s</color>/<color=%s>%s</color>", self.ui.imgHeroIconImg, goldNum, self.CountColor.CostColor, needCostGold)
                    end
                end
                Util.SetActive(self.ui.btnCostchangeBtn, lackNum == 0)
            end
        end
    end
    Util.SetActive(self.ui.panelHeroConsumeRTrans, 0 < displaceNum)
    Util.SetActive(self.ui.btnHeroApplyBtn, 0 < displaceNum)
    self.isHeroCostGold = self.displaceUseType == 2 and 0 < displaceNum
    self.ui.topBarSRender:SetMoneyRTransActive((self.isHeroCostGold or self.isSkillCostGold))
    UIUtil:SetButtonChildrenGray(self.ui.btnHeroApplyBtn, 0 < displaceNum and lackNum == 2, true)
end
TeamOneClickUpgradeUI.GetIdleHeroesSortedByLevel = function(self)
    local idleHeroes = ClientProxy:GetAllLegalHero()
    table.sort(idleHeroes, function(a, b)
        return b:GetLevel() < a:GetLevel()
    end)
    return idleHeroes
end
TeamOneClickUpgradeUI.DoMultipleExchangeHeroLevel = function(self, useItemForFree)
    LogMgr:info("TeamOneClickUpgradeUI DoMultipleExchangeHeroLevel start, count:%s, useItemForFree:%s", #self.displaceHeroList, useItemForFree)
    if self.isDisplacing then
        MessageMgr:ShowMessageByName("OneClickUpgradeUI_displacing_heroes")
        return
    end
    self.displacingHeroList = {}
    self.currentDisplacingIndex = 0
    for v_5, v_6 in ipairs(self.displaceHeroList) do
        local leftHero = ClientProxy:GetHeroDataById(v_6.toHeroInfo.heroId)
        local rightHero = ClientProxy:GetHeroDataById(v_6.fromHeroInfo.heroId)
        table.insert(self.displacingHeroList, { leftHero = leftHero, rightHero = rightHero, useItemForFree = useItemForFree })
    end
    if #self.displacingHeroList == 0 then
        return
    end
    self.isDisplacing = true
    self:ProcessNextExchange()
end
TeamOneClickUpgradeUI.ProcessNextExchange = function(self)
    if not self.isDisplacing then
        return
    end
    self.currentDisplacingIndex = (self.currentDisplacingIndex + 1)
    if #self.displacingHeroList < self.currentDisplacingIndex then
        LogMgr:info("TeamOneClickUpgradeUI all exchanges completed")
        MessageMgr:ShowMessageByName("OneClickUpgradeUI_displace_success")
        self.isDisplacing = false
        self.displacingHeroList = {}
        self.currentDisplacingIndex = 0
        self:Refresh()
        return
    end
    local exchangeInfo = self.displacingHeroList[self.currentDisplacingIndex]
    LogMgr:info("TeamOneClickUpgradeUI processing exchange %s/%s", self.currentDisplacingIndex, #self.displacingHeroList)
    local isResetSkill = ClientProxy:IsHeroSkillCanReset(exchangeInfo.leftHero)
    ClientProxy:ExchangeHeroLevel(exchangeInfo.leftHero, exchangeInfo.rightHero, exchangeInfo.useItemForFree, isResetSkill, false, (isResetSkill and { selfSkill = true } or nil), nil, true)
end
TeamOneClickUpgradeUI.OnHeroExchangeSuccess = function(self)
    if not self.isDisplacing then
        return
    end
    LogMgr:info("TeamOneClickUpgradeUI exchange success, processing next %s/%s", self.currentDisplacingIndex, #self.displacingHeroList)
    self:ProcessNextExchange()
end
TeamOneClickUpgradeUI.OnHeroExchangeFail = function(self)
    if not self.isDisplacing then
        return
    end
    LogMgr:info("TeamOneClickUpgradeUI exchange failed at index %s", self.currentDisplacingIndex)
    self.isDisplacing = false
    self.displacingHeroList = {}
    self.currentDisplacingIndex = 0
    self:Refresh()
end
TeamOneClickUpgradeUI.RefreshSkillUpgrade = function(self, checkCopperChange)
    if self.ui.resetSkillTogTog.isOn and self:CheckAllUnequippedSkillsAreLevel1() and self:CanAffordSkillReset() then
        self.ui.resetSkillTogTog:SetIsOnWithoutNotify(false)
        Util.SetActive(self.ui.onlyFreeTogTog, false)
    end
    self.skillPool:RemoveAllRender()
    local skillTargetLevelMap, costCopper = self:GetEachSkillTargetLevelMap()
    local heroList = self.armyTeam:GetHeroList()
    table.sort(heroList, function(a, b)
        return a.index < b.index
    end)
    for v_8, v_9 in ipairs(heroList) do
        local render = self.skillPool:GetRender()
        local renderData = { isUpgradeSkill = true, hero = v_9, skillTargetLevelMap = skillTargetLevelMap }
        render:SetData(renderData)
    end
    local expectCopper, resetSkillList = self:GetExpectCopperAndResetSkillList()
    local resetCount = #resetSkillList
    local targetLevel = self:GetSkillTargetLevelAndCostCopper()
    local isAllLevelMax = costCopper == 0 and targetLevel == CommonConst.SkillMaxLevel
    Util.SetActive(self.ui.txtTipsTxt, isAllLevelMax)
    Util.SetActive(self.ui.panelConsume1RTrans, not isAllLevelMax)
    Util.SetActive(self.ui.panelConsume2RTrans, 0 < resetCount)
    if costCopper > expectCopper or not self.CountColor.Enough then
        local skillCopperColor = self.CountColor.NotEnough
    end
    self.ui.txtSkillNumTxt.text = string.format("<color=%s>%d</color>/<color=%s>%d</color>", Util.SetActive, expectCopper, self.CountColor.CostColor, costCopper)
    if checkCopperChange and self.lastExpectCopper and expectCopper ~= self.lastExpectCopper then
        self.ui.panelSkillCount1Animation:Stop()
        self.ui.panelSkillCount1Animation:Play()
    end
    self.lastExpectCopper = expectCopper
    UIUtil:SetButtonChildrenGray(self.ui.btnSkillApplyBtn, costCopper == 0, true)
    if ClientProxy:IsNewPlayer() then
        Util.SetActive(self.ui.imgSkillLineRTrans, false)
        Util.SetActive(self.ui.panelSkillReset2RTrans, false)
        Util.SetActive(self.ui.txtSkillFreeTimeTxt, true)
        self.ui.txtSkillFreeTimeTxt.text = MessageMgr:FormatMessageByName("hero_lv_exchange_new_player_free")
        return
    end
    local leftFreeTime = ClientProxy:GetLeftFreeResetSkillCount()
    Util.SetActive(self.ui.txtSkillFreeTimeTxt, 0 < leftFreeTime)
    if leftFreeTime then
        local freeTimeStr = MessageMgr:FormatMessageByName("OneClickUpgradeUI_free_num")
        if resetCount > leftFreeTime or not self.CountColor.Enough then
            local colorStr = self.CountColor.NotEnough
        end
        freeTimeStr = string.format("%s<color=%s>%d</color>/<color=%s>%d</color>", freeTimeStr, ClientProxy, leftFreeTime, self.CountColor.CostColor, resetCount)
        self.ui.txtSkillFreeTimeTxt.text = freeTimeStr
    end
    local goldResetCount = (resetCount - leftFreeTime)
    Util.SetActive(self.ui.panelSkillReset2RTrans, 0 < goldResetCount)
    self.isSkillCostGold = 0 < goldResetCount
    self.ui.topBarSRender:SetMoneyRTransActive((self.isHeroCostGold or self.isSkillCostGold))
    local needLine = 0 < goldResetCount and 0 < leftFreeTime
    Util.SetActive(self.ui.imgSkillLineRTrans, needLine)
    if 0 < goldResetCount then
        local _, cost = ClientProxy:GetCanResetSkillCountByGold(goldResetCount)
        self.ui.txtResetNumTxt.text = string.format("<color=%s>%s</color>", self.CountColor.CostColor, cost)
    end
end
TeamOneClickUpgradeUI.GetEachSkillTargetLevelMap = function(self)
    local heroList = self.armyTeam:GetHeroList()
    local expectCopper = self:GetExpectCopperAndResetSkillList()
    local targetAllSkillLevel, costCopper = self:GetSkillTargetLevelAndCostCopper()
    local skillList = {}
    for v_9, v_10 in ipairs(heroList) do
        for i_14 = 1, 3 do
            local skill = v_10:GetHeroSkillByPos(i_14)
            if skill then
                local skillInfo = { skill = skill, isInitSkill = i_14 == 1, heroIdx = v_10:GetIndex() }
                table.insert(skillList, skillInfo)
            end
        end
    end
    table.sort(skillList, function(a, b)
        if a.isInitSkill ~= b.isInitSkill then
            return a.isInitSkill
        end
        return a.heroIdx < b.heroIdx
    end)
    local skillTargetLevelMap = {}
    for v_10, v_11 in ipairs(skillList) do
        local targetLevel = targetAllSkillLevel
        if v_11.skill:GetLevel() <= targetLevel and targetLevel < CommonConst.SkillMaxLevel then
            local needCopper = ClientProxy:GetNeedSkillCooper({ quality = v_11.skill:GetCfgQuality() }, targetLevel, (targetLevel + 1))
            if (costCopper + needCopper) <= expectCopper then
                targetLevel = (targetLevel + 1)
                costCopper = (costCopper + needCopper)
            end
        end
        skillTargetLevelMap[v_11.skill:GetID()] = math.max(v_11.skill:GetLevel(), targetLevel)
    end
    return skillTargetLevelMap, costCopper
end
TeamOneClickUpgradeUI.GetSkillTargetLevelAndCostCopper = function(self)
    local qualityMap = {}
    local expectCopper = self:GetExpectCopperAndResetSkillList()
    local heroList = self.armyTeam:GetHeroList()
    for v_7, v_8 in ipairs(heroList) do
        for i_12 = 1, 3 do
            local skill = v_8:GetHeroSkillByPos(i_12)
            if skill then
                local level = skill:GetLevel()
                local levelMap = table.setDefault(qualityMap, skill:GetCfgQuality(), {})
                levelMap[level] = ((levelMap[level] or 0) + 1)
            end
        end
    end
    local maxLevel = 1
    local qualityLevelNumSum = {}
    local curNeedCopper = 0
    for i_10 = 2, CommonConst.SkillMaxLevel do
        local levelUpCopper = 0
        for v_15, v_16 in pairs(qualityMap) do
            local cnt = ((qualityLevelNumSum[v_15] or 0) + (v_16[(i_10 - 1)] or 0))
            local needCopper = (ClientProxy:GetNeedSkillCooper({ quality = v_15 }, (i_10 - 1), i_10) * cnt)
            levelUpCopper = (levelUpCopper + needCopper)
            qualityLevelNumSum[v_15] = cnt
        end
        if (curNeedCopper + levelUpCopper) > expectCopper then break end
        maxLevel = i_10
        curNeedCopper = (curNeedCopper + levelUpCopper)
        -- continue
        break
    end
    return maxLevel, curNeedCopper
end
TeamOneClickUpgradeUI.GetExpectCopperAndResetSkillList = function(self)
    local currentCopper = ClientProxy:GetMoneyByField("copper")
    if not self.ui.resetSkillTogTog.isOn then
    else
        local totalNeedCopper = 0
        local heroList = self.armyTeam:GetHeroList()
        for v_7, v_8 in ipairs(heroList) do
            for i_12 = 1, 3 do
                local skill = v_8:GetHeroSkillByPos(i_12)
                if skill then
                    local currentLevel = skill:GetLevel()
                    local targetLevel = CommonConst.SkillMaxLevel
                    if currentLevel < targetLevel then
                        local needCopper = ClientProxy:GetNeedSkillCooper({ quality = skill:GetCfgQuality() }, currentLevel, targetLevel)
                        totalNeedCopper = (totalNeedCopper + needCopper)
                    end
                end
            end
        end
        if totalNeedCopper <= currentCopper then
            return currentCopper, {}
        end
        local unequippedSkills = {}
        local allAvatarSkills = ClientProxy:GetAvatarSkills()
        for v_9, v_10 in pairs(allAvatarSkills) do
            local isEquipped = false
            if v_10.userList and 0 < #v_10.userList then
                isEquipped = true
            end
            if not isEquipped and 1 < v_10:GetLevel() then
                local returnCopper = ClientProxy:GetReturnCopper(v_10)
                table.insert(unequippedSkills, { returnCopper = returnCopper, quality = v_10:GetCfgQuality(), skillId = v_10:GetID(), level = v_10:GetLevel() })
            end
        end
        local idleHeroes = ClientProxy:GetAllLegalHero()
        for v_10, v_11 in ipairs(idleHeroes) do
            for i_15 = 1, 3 do
                local skill = v_11:GetHeroSkillByPos(i_15)
                if skill and 1 < skill:GetLevel() then
                    local returnCopper = ClientProxy:GetReturnCopper(skill)
                    local skillInfo = { equipped = true, returnCopper = returnCopper, quality = skill:GetCfgQuality(), level = skill:GetLevel() }
                    table.insert(unequippedSkills, skillInfo)
                    if i_15 == 1 then
                        skillInfo.heroUniqueId = v_11:GetID()
                    else
                        skillInfo.skillId = skill:GetID()
                    end
                end
            end
        end
        table.sort(unequippedSkills, function(a, b)
            if a.equipped ~= b.equipped then
                return not a.equipped
            end
            if a.skillId == nil ~= b.skillId == nil then
                return a.skillId
            end
            if a.returnCopper ~= b.returnCopper then
                return b.returnCopper < a.returnCopper
            end
            return a.quality < b.quality
        end)
        local freeResetCount = ClientProxy:GetLeftFreeResetSkillCount()
        local maxResetCount = CommonConst.MaxOnceResetSkillCount
        if self.ui.onlyFreeTogTog.isOn then
            maxResetCount = math.min(maxResetCount, freeResetCount)
        else
            local needGoldReset = (maxResetCount - freeResetCount)
            if 0 < needGoldReset then
                local goldResetCount = ClientProxy:GetCanResetSkillCountByGold(needGoldReset)
                maxResetCount = (freeResetCount + goldResetCount)
            else
                maxResetCount = freeResetCount
            end
        end
        local needCopper = (totalNeedCopper - currentCopper)
        local resetCount = 0
        local gainedCopper = 0
        local resetSkillList = {}
        for v_16, v_17 in ipairs(unequippedSkills) do
            if maxResetCount <= resetCount then
                break
            end
            gainedCopper = (gainedCopper + v_17.returnCopper)
            resetCount = (resetCount + 1)
            table.insert(resetSkillList, { skillId = v_17.skillId, level = v_17.level, heroUniqueId = v_17.heroUniqueId })
            if needCopper <= gainedCopper then
                break
            end
        end
        return (currentCopper + gainedCopper), resetSkillList
    end
    return self.ui.resetSkillTogTog.isOn, ClientProxy
end
TeamOneClickUpgradeUI.CheckAllUnequippedSkillsAreLevel1 = function(self)
    local allAvatarSkills = ClientProxy:GetAvatarSkills()
    for v_5, v_6 in pairs(allAvatarSkills) do
        local isEquipped = false
        if v_6.userList and 0 < #v_6.userList then
            isEquipped = true
        end
        if not isEquipped and 1 < v_6:GetLevel() then
            return false
        end
    end
    local idleHeroes = ClientProxy:GetAllLegalHero()
    for v_6, v_7 in ipairs(idleHeroes) do
        for i_11 = 1, 3 do
            local skill = v_7:GetHeroSkillByPos(i_11)
            if skill and 1 < skill:GetLevel() then
                return false
            end
        end
    end
    return true
end
TeamOneClickUpgradeUI.CanAffordSkillReset = function(self)
    if ClientProxy:IsNewPlayer() then
        return true
    end
    local freeLeft = ClientProxy:GetLeftFreeResetSkillCount()
    if 0 < freeLeft then
        return true
    end
    local goldResetCount = ClientProxy:GetCanResetSkillCountByGold(1)
    return 0 < goldResetCount
end
TeamOneClickUpgradeUI.OnSkillUpgradeSuccess = function(self)
    MessageMgr:ShowMessageByName("OneClickUpgradeUI_skill_upgrade_success")
end
TeamOneClickUpgradeUI.DoSkillResetAndUpgrade = function(self, skillTargetLevelMap, resetSkillList)
    if not table.IsEmpty(resetSkillList) then
        local resetHeroInitSkillList = {}
        local resetAvatarSkillList = {}
        for v_8, v_9 in ipairs(resetSkillList) do
            if v_9.skillId then
                table.insert(resetAvatarSkillList, { useItemForFree = false, skillId = v_9.skillId, skillLv = v_9.level })
            else
                if v_9.heroUniqueId then
                    table.insert(resetHeroInitSkillList, { useItemForFree = false, heroUniqueID = v_9.heroUniqueId, skillLv = v_9.level })
                end
            end
        end
        ClientProxy:RPCResetAvatarSkillList(resetHeroInitSkillList, resetAvatarSkillList)
    end
    local heroList = self.armyTeam:GetHeroList()
    local upgradeHeroInitSkillList = {}
    local upgradeAvatarSkillList = {}
    local logInitStr = "UpgradeHeroInitSkillList: "
    local logAvatarStr = "UpgradeAvatarSkillList: "
    for v_11, v_12 in ipairs(heroList) do
        for i_16 = 1, 3 do
            local skill = v_12:GetHeroSkillByPos(i_16)
            if skill and skill:GetLevel() < skillTargetLevelMap[skill:GetID()] then
                local isInitSkill = i_16 == 1
                if isInitSkill then
                    table.insert(upgradeHeroInitSkillList, { heroUniqueID = v_12:GetID(), targetLevel = skillTargetLevelMap[skill:GetID()] })
                    logInitStr = string.format("%s {heroUniqueID:%s, targetLevel:%s}", logInitStr, v_12:GetID(), skillTargetLevelMap[skill:GetID()])
                else
                    table.insert(upgradeAvatarSkillList, { skillId = skill:GetID(), targetLevel = skillTargetLevelMap[skill:GetID()] })
                    logAvatarStr = string.format("%s {skillId:%s, targetLevel:%s}", logAvatarStr, skill:GetID(), skillTargetLevelMap[skill:GetID()])
                end
            end
        end
    end
    LogMgr:info(string.format("TeamOneClickUpgradeUI DoSkillResetAndUpgrade, %s; %s", logInitStr, logAvatarStr))
    ClientProxy:RPCUpgradeAvatarSkillList(upgradeHeroInitSkillList, upgradeAvatarSkillList)
end
TeamOneClickUpgradeUI.OnBtnCloseBtnClick = function(self)
    self:Hide()
end
TeamOneClickUpgradeUI.OnBtnCostchangeBtnClick = function(self)
    self.displaceUseType = (3 - self.displaceUseType)
    self:RefreshHeroCostPanel()
end
TeamOneClickUpgradeUI.OnBtnHeroApplyBtnClick = function(self)
    if #self.displaceHeroList == 0 then
    else
        if self.heroCostMsg then
            MessageMgr:ShowMessage(self.heroCostMsg)
            return
        end
        local isUseItem = self.displaceUseType == 1
        local title = MessageMgr:FormatMessageByName("OneClickUpgradeUI_apply_title_displace_cost_num")
        if self.isHeroCostOther then
            if isUseItem then
                title = "OneClickUpgradeUI_apply_title_displace_cost_num_or_item"
            else
                title = "OneClickUpgradeUI_apply_title_displace_cost_num_or_gold"
            end
        end
        if not ClientProxy:IsNewPlayer() then
            MessageMgr:ShowMessageBox(MessageMgr:FormatMessageByName(title), nil, function()
                self:DoMultipleExchangeHeroLevel(isUseItem)
            end, function() end)
        else
            self:DoMultipleExchangeHeroLevel(isUseItem)
        end
        return
    end
end
TeamOneClickUpgradeUI.OnBtnSkillApplyBtnClick = function(self)
    local skillTargetLevelMap, costCopper = self:GetEachSkillTargetLevelMap()
    local targetLevel = self:GetSkillTargetLevelAndCostCopper()
    local _, resetSkillList = self:GetExpectCopperAndResetSkillList()
    if costCopper == 0 then
        if targetLevel ~= CommonConst.SkillMaxLevel or not MessageMgr:FormatMessageByName("OneClickUpgradeUI_skill_already_max_level_tip") then
            local msg = MessageMgr:FormatMessageByName("OneClickUpgradeUI_skill_no_copper_tip")
        end
        MessageMgr:ShowMessage(CommonConst.SkillMaxLevel)
    else
        if not table.IsEmpty(resetSkillList) then
            local leftFreeTime = ClientProxy:GetLeftFreeResetSkillCount()
            local goldResetCount = math.max(0, (#resetSkillList - leftFreeTime))
            if 0 < goldResetCount then
                MessageMgr:ShowMessageBox(MessageMgr:FormatMessageByName("OneClickUpgradeUI_reset_skill_gold_confirm"), nil, function()
                    self:DoSkillResetAndUpgrade(skillTargetLevelMap, resetSkillList)
                end, function() end)
                return
            end
        end
        self:DoSkillResetAndUpgrade(skillTargetLevelMap, resetSkillList)
        return
    end
end
TeamOneClickUpgradeUI.OnResetSkillTogTogChange = function(self, isOn)
    if isOn then
        if self:CheckAllUnequippedSkillsAreLevel1() then
            MessageMgr:ShowMessageByName("OneClickUpgradeUI_reset_skill_all_level_one_tip")
            self.ui.resetSkillTogTog:SetIsOnWithoutNotify(false)
            return
        end
        if not self:CanAffordSkillReset() then
            MessageMgr:ShowMessageByName("OneClickUpgradeUI_reset_skill_no_resource_tip")
            self.ui.resetSkillTogTog:SetIsOnWithoutNotify(false)
            return
        end
    end
    local maxFreeResetCount = tonumber(game_config_common_config.skill_reset_free_times.content)
    Util.SetActive(self.ui.onlyFreeTogTog, (isOn and (ClientProxy.skillResetCount < maxFreeResetCount and not ClientProxy:IsNewPlayer())))
    self:RefreshSkillUpgrade(true)
end
TeamOneClickUpgradeUI.OnOnlyFreeTogTogChange = function(self, isOn)
    self:RefreshSkillUpgrade(true)
end
return TeamOneClickUpgradeUI
