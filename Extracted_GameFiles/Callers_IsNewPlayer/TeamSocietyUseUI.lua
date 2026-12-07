-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\UI\Control\TeamSocietyUseUI.lua
local TeamSocietyUseBaseUI = require("UI.Control.BaseControl.TeamSocietyUseBaseUI")
local UIPool = require("UI.Common.UIPool")
local LineupApplySubTitleRender = require("UI.CustomRender.LineupApplySubTitleRender")
local LineupApplyHeroRender = require("UI.CustomRender.LineupApplyHeroRender")
local LineupApplyOtherSubTitleRender = require("UI.CustomRender.LineupApplyOtherSubTitleRender")
local LineupApplySkillRender = require("UI.CustomRender.LineupApplySkillRender")
local LineupApplyPointRender = require("UI.CustomRender.LineupApplyPointRender")
local LineupApplyWarBookRender = require("UI.CustomRender.LineupApplyWarBookRender")
local LineupApplyFormationRender = require("UI.CustomRender.LineupApplyFormationRender")
local LineupApplyArmyRender = require("UI.CustomRender.LineupApplyArmyRender")
local LineupApplyBasicArmyRender = require("UI.CustomRender.LineupApplyBasicArmyRender")
local LineupApplyCampRender = require("UI.CustomRender.LineupApplyCampRender")
local ShareArmyTeam = require("ArmyTeam.ShareArmyTeam")
local HeroHelper = require("heros.HeroHelper")
local attrList = CommonConst.HeroAttrList
local TeamSocietyUseUI = BaseClass("TeamSocietyUseUI", TeamSocietyUseBaseUI)
local TopBarRenderData = require("UI.RenderData.TopBarRenderData")
local ArmsAdvancedHelper = require("heros.ArmsAdvancedHelper")
local BodyGuardHelper = require("Helper.BodyGuardHelper")
local GVGHelper = require("GVG.GVGHelper")
TeamSocietyUseUI.OnInit = function(self)
    local topbarData = TopBarRenderData.New()
    topbarData.title = ""
    topbarData.showMoneyList = { "jade", "gold" }
    topbarData.func = function()
        self:Hide()
    end
    self.ui.topBarSRender:SetData(topbarData)
    self.ui.topBarSRender:SetMoneyRTransActive(false)
    self.isFirstRefreshCond2 = true
    self.targetArmyIdx = 0
    self.curSelectArmyTeamType = CommonConst.ArmyTeamType.MainCity
    self.applyArmy = nil
    self.curPage = 1
    self.haveHeroTb = {}
    self.haveSkillTb = {}
    self.onlyShowCond1 = false
    self.isUseSkill = false
    self.isUsePoint = true
    self.isUseWarBook = true
    self.isUseArmyAndSkill = false
    self.isUpSkillMax = false
    self.isUseFormation = false
    self.canApplyHeroCfg = false
    self.canApplyAllCfg = false
    self.displaceUseType = 1
    self.displaceHeroList = {}
    self.exchangeHeroList = {}
    self.finalTeamList = {}
    self.verifiedParamsData = { doExchangeLvOrUpDownList = {} }
    self.subTitlePool = UIPool.New(self.ui.renderSubtitleRTrans.gameObject, LineupApplySubTitleRender, self.ui.ContentRTrans)
    self.heroPool = UIPool.New(self.ui.renderHeroRTrans.gameObject, LineupApplyHeroRender, self.ui.ContentRTrans)
    self.otherSubTitlePool = UIPool.New(self.ui.renderOtherSubtitleRTrans.gameObject, LineupApplyOtherSubTitleRender, self.ui.OtherContentRTrans)
    self.skillPool = UIPool.New(self.ui.renderSkillChangeRTrans.gameObject, LineupApplySkillRender, self.ui.OtherContentRTrans)
    self.pointPool = UIPool.New(self.ui.renderPointChangeRTrans.gameObject, LineupApplyPointRender, self.ui.OtherContentRTrans)
    self.warbookPool = UIPool.New(self.ui.renderWarbookChangeRTrans.gameObject, LineupApplyWarBookRender, self.ui.OtherContentRTrans)
    self.armyAndSkillPool = UIPool.New(self.ui.renderArmyChangeRTrans.gameObject, LineupApplyArmyRender, self.ui.OtherContentRTrans)
    self.formationPool = UIPool.New(self.ui.renderFormationChangeRTrans.gameObject, LineupApplyFormationRender, self.ui.OtherContentRTrans)
    self.basicArmyPool = UIPool.New(self.ui.renderArmyChangeBasicRTrans.gameObject, LineupApplyBasicArmyRender, self.ui.OtherContentRTrans)
    self.campPool = UIPool.New(self.ui.renderCampChangeRTrans.gameObject, LineupApplyCampRender, self.ui.OtherContentRTrans)
    self.uiPoolNameList = { "subTitlePool", "heroPool", "otherSubTitlePool", "skillPool", "pointPool", "warbookPool", "armyAndSkillPool", "formationPool", "basicArmyPool", "campPool" }
    self.ui.renderSubtitleRTrans.gameObject:SetActive(false)
    self.ui.renderHeroRTrans.gameObject:SetActive(false)
    self.ui.renderOtherSubtitleRTrans.gameObject:SetActive(false)
    self.ui.renderSkillChangeRTrans.gameObject:SetActive(false)
    self.ui.renderPointChangeRTrans.gameObject:SetActive(false)
    self.ui.renderWarbookChangeRTrans.gameObject:SetActive(false)
    self.ui.renderFormationChangeRTrans.gameObject:SetActive(false)
    self.ui.renderArmyChangeRTrans.gameObject:SetActive(false)
    self.ui.renderArmyChangeBasicRTrans.gameObject:SetActive(false)
    self.ui.renderCampChangeRTrans.gameObject:SetActive(false)
    GameEvent:Register(GameEvent.ON_LINEUP_HERO_APPLY_SUCCESS, self, self.OnGetApplySuccessInfo)
    GameEvent:Register(GameEvent.ON_MONEY_CHANGED, self, self.RefreshPanelHeroSureCostTitle)
end
TeamSocietyUseUI.OnShow = function(self)
    self:RefreshHaveHeroAndSkillTb()
    self:RefreshUI()
end
TeamSocietyUseUI.OnReConnect = function(self) end
TeamSocietyUseUI.OnHide = function(self) end
TeamSocietyUseUI.OnUnInit = function(self)
    for v_4, v_5 in ipairs(self.uiPoolNameList) do
        if self[v_5] then
            self[v_5]:Destroy()
            self[v_5] = nil
        end
    end
end
TeamSocietyUseUI.RefreshHaveHeroAndSkillTb = function(self)
    self.haveHeroTb = {}
    self.haveSkillTb = {}
    for v_4, v_5 in pairs(ClientProxy:GetAllLegalHero(true)) do
        self.haveHeroTb[v_5:GetHeroId()] = v_5
    end
    for v_4, v_5 in pairs(ClientProxy.avatarSkillsList) do
        self.haveSkillTb[v_5.skillId] = v_5
    end
end
TeamSocietyUseUI.SetData = function(self, applyArmy, targetArmyIdx, armyTeamType, otherData)
    local armyData = applyArmy:WriteShareData()
    armyData = ClientProxy:CleanUpShareArmyNonSeason(armyData)
    self.applyArmy = ShareArmyTeam.New(armyData)
    self.targetArmyIdx = targetArmyIdx
    self.curSelectArmyTeamType = (armyTeamType or CommonConst.ArmyTeamType.MainCity)
    self.isBattleRecord = (otherData and otherData.isBattleRecord)
end
TeamSocietyUseUI.RefreshUI = function(self)
    self:RefreshPageMiddle()
    self:RefreshBottomBtn()
end
TeamSocietyUseUI.RefreshPageMiddle = function(self)
    self.ui.panelCondition1RTrans.gameObject:SetActive(self.curPage == 1)
    self.ui.panelCondition2RTrans.gameObject:SetActive(self.curPage == 1)
    self.ui.panelHeroSureRTrans.gameObject:SetActive(self.curPage == 2)
    self.ui.panelOtherSureRTrans.gameObject:SetActive(self.curPage == 2)
    if self.curPage == 1 then
        self:RefreshPanelCondition1()
        self:RefreshPanelCondition2()
        self:RefreshNextBtn()
    else
        self:RefreshPanelHeroSure()
        self:RefreshPanelOtherSure()
    end
    self:TryDoBattleRecordProcess()
end
TeamSocietyUseUI.TryDoBattleRecordProcess = function(self)
    if self.isBattleRecord then
        self.ui.panelCondition1RTrans.gameObject:SetActive(false)
        self.ui.panelCondition2RTrans.gameObject:SetActive(self.curPage == 1)
        self.ui.panelHeroSureRTrans.gameObject:SetActive(self.curPage == 2)
        self.ui.panelOtherSureRTrans.gameObject:SetActive(self.curPage == 2)
        if self.curPage == 1 then
            self.ui.chooseAllBoxTog.gameObject:SetActive(false)
            self:RefreshBattleRecord()
            self:RefreshNextBtn()
        else
            self:RefreshPanelHeroSure()
            self:RefreshPanelOtherSure()
        end
    end
end
TeamSocietyUseUI.RefreshBattleRecord = function(self)
    local needHeroList = {}
    local needSkillList = {}
    local needHeroUsedPoitnTb = {}
    local needSoldierTypeTb = {}
    local isShowWarBook = false
    for v_9, v_10 in ipairs(self.applyArmy:GetHeroList()) do
        table.insert(needHeroList, v_10:GetHeroId())
        for v_14, v_15 in pairs(v_10:GetSkillList()) do
            if not (Util.IsInitSkill(v_15.skillId, v_10:GetHeroId())) then
                table.insert(needSkillList, v_15.skillId)
            end
        end
        needHeroUsedPoitnTb[v_10:GetHeroId()] = v_10:GetUsedPoint()
        local heroArmyIdSkillIdInfo = v_10:GetUseArmyIdAndSkillId()
        if heroArmyIdSkillIdInfo then
            local isBase = ArmsAdvancedHelper:IsBaseArmyTypeByArmyId(heroArmyIdSkillIdInfo.armyId)
            if not isBase then
                needSoldierTypeTb[v_10:GetHeroId()] = heroArmyIdSkillIdInfo
            end
        end
    end
    local isHaveAllHero = true
    for v_10, v_11 in ipairs(needHeroList) do
        if not self.haveHeroTb[v_11] then
            isHaveAllHero = false
            break
        end
        isHaveAllHero = true
    end
    local isHaveAllSkill = true
    local notHaveSkillList = {}
    for v_12, v_13 in ipairs(needSkillList) do
        if not self.haveSkillTb[v_13] then
            table.insert(notHaveSkillList, v_13)
            isHaveAllSkill = false
        end
    end
    local isShowPoint = false
    for v_13, v_14 in ipairs(needHeroList) do
        if self.haveHeroTb[v_14] and 0 < needHeroUsedPoitnTb[v_14] then
            isShowPoint = true
            break
        end
    end
    local isIgnorePoint = true
    for v_14, v_15 in ipairs(needHeroList) do
        if self.haveHeroTb[v_15] and 0 < needHeroUsedPoitnTb[v_15] and needHeroUsedPoitnTb[v_15] <= self.haveHeroTb[v_15]:GetHavePoint() then
            isIgnorePoint = false
            break
        end
    end
    if isIgnorePoint then
        self.isUsePoint = false
    end
    local isShowSoldierType = false
    local retListData = {}
    local idxInArmyType = self:GetListIdxInCurArmyType()
    local armyTeamName = MessageMgr:FormatMessageByName(ClientProxy:GetArmyTeamFmtKey(self.curSelectArmyTeamType), { num = Util.GetNumberStr(idxInArmyType) })
    table.insert(retListData, { isCanUse = true, text = MessageMgr:FormatMessageByName("lineup_appy_select_team") .. armyTeamName, isShowChange = isHaveAllHero, dataType = CommonConst.LineupApplyCheckType.changeArmy, targetArmyIdx = self.targetArmyIdx, isBattleRecord = self.isBattleRecord })
    table.insert(retListData, { text = MessageMgr:FormatMessageByName("lineup_have_all_hero"), isCanUse = isHaveAllHero, dataType = CommonConst.LineupApplyCheckType.haveAllHero, isBattleRecord = self.isBattleRecord })
    table.insert(retListData, { text = MessageMgr:FormatMessageByName("lineup_have_all_skill"), isCanUse = isHaveAllSkill, notHaveSkillList = notHaveSkillList, dataType = CommonConst.LineupApplyCheckType.haveAllSkill, isBattleRecord = self.isBattleRecord })
    if isShowPoint then
        table.insert(retListData, { text = MessageMgr:FormatMessageByName("lineup_have_hero_point"), isCanUse = isShowPoint, isIgnore = isIgnorePoint, dataType = CommonConst.LineupApplyCheckType.usedPoint, isUse = self.isUsePoint, onClick = Util.BindSelf(self, self.SetUsePoint), isBattleRecord = self.isBattleRecord })
    end
    if isShowWarBook then
        table.insert(retListData, { text = MessageMgr:FormatMessageByName("lineup_set_hero_war_book_recommend"), isCanUse = isShowWarBook, dataType = CommonConst.LineupApplyCheckType.usedWarBook, isUse = self.isUseWarBook, onClick = Util.BindSelf(self, self.SetUseWarBook), isBattleRecord = self.isBattleRecord })
    end
    if isShowSoldierType then
        table.insert(retListData, { isCanUse = true, text = MessageMgr:FormatMessageByName("lineup_have_hero_arms"), dataType = CommonConst.LineupApplyCheckType.usedArmySkill, isUse = self.isUseArmyAndSkill, onClick = Util.BindSelf(self, self.SetUseArmyAndSkill), isBattleRecord = self.isBattleRecord })
    end
    local formationId = self.applyArmy:GetFormationId()
    local isLock, lockData = ClientProxy:IsFormationLock(formationId)
    local targetArmy = ClientProxy:GetArmyTeamByNumber(self.targetArmyIdx)
    if targetArmy:GetFormationId() ~= formationId then
        self.isUseFormation = not isLock
        table.insert(retListData, { text = MessageMgr:FormatMessageByName("lineup_lock_formation"), isCanUse = not isLock, dataType = CommonConst.LineupApplyCheckType.haveFormation, isBattleRecord = self.isBattleRecord })
    end
    if self.isFirstRefreshCond2 == true and isHaveAllHero then
        self.ui.chooseAllBoxTog.isOn = true
    end
    self.isFirstRefreshCond2 = false
    self.ui.listAllConditionCList:SetData(retListData)
    self.canApplyAllCfg = isHaveAllHero
end
TeamSocietyUseUI.RefreshPanelCondition1 = function(self)
    local canApplyHero = false
    local retListData = {}
    local notHaveHeroList = {}
    local isHaveAllHero = true
    local heroSkillIsAllPos = true
    for v_9, v_10 in ipairs(self.applyArmy:GetHeroList()) do
        if not self.haveHeroTb[v_10:GetHeroId()] then
            table.insert(notHaveHeroList, v_10:GetHeroId())
            isHaveAllHero = false
        end
        if v_10:GetHeroSkillNum() < 3 then
            heroSkillIsAllPos = false
        end
    end
    local idxInArmyType = self:GetListIdxInCurArmyType()
    local armyTeamName = MessageMgr:FormatMessageByName(ClientProxy:GetArmyTeamFmtKey(self.curSelectArmyTeamType), { num = Util.GetNumberStr(idxInArmyType) })
    table.insert(retListData, { isCanUse = true, text = MessageMgr:FormatMessageByName("lineup_appy_select_team") .. armyTeamName, isShowChange = isHaveAllHero, dataType = CommonConst.LineupApplyCheckType.changeArmy, targetArmyIdx = self.targetArmyIdx })
    table.insert(retListData, { text = MessageMgr:FormatMessageByName("lineup_have_all_hero"), isCanUse = isHaveAllHero, notHaveHeroList = notHaveHeroList, dataType = CommonConst.LineupApplyCheckType.haveAllHero })
    canApplyHero = isHaveAllHero
    if isHaveAllHero and heroSkillIsAllPos then
        -- [jmp goto pc_106]
    else
    end
    self.onlyShowCond1 = table.insert
    if isHaveAllHero == true then
        local targetArmy = ClientProxy:GetArmyTeamByNumber(self.targetArmyIdx)
        if targetArmy:GetFormationId() ~= self.applyArmy:GetFormationId() then
            local formationId = self.applyArmy:GetFormationId()
            local isLock, lockData = ClientProxy:IsFormationLock(formationId)
            self.isUseFormation = not isLock
            table.insert(retListData, { text = MessageMgr:FormatMessageByName("lineup_lock_formation"), isCanUse = not isLock, dataType = CommonConst.LineupApplyCheckType.haveFormation })
        end
    end
    if self.onlyShowCond1 == true then
        self.ui.chooseHeroBoxTog.isOn = true
        self.ui.chooseHeroBoxTog.gameObject:SetActive(false)
    end
    self.ui.panelCondition2RTrans.gameObject:SetActive(not self.onlyShowCond1)
    self.ui.listHeroConditionCList:SetData(retListData)
    self.canApplyHeroCfg = canApplyHero
end
TeamSocietyUseUI.RefreshPanelCondition2 = function(self)
    if self.onlyShowCond1 == true then
        return
    end
    local needHeroList = {}
    local needSkillList = {}
    local needHeroUsedPoitnTb = {}
    local needSoldierTypeTb = {}
    local isShowWarBook = false
    for v_9, v_10 in ipairs(self.applyArmy:GetHeroList()) do
        table.insert(needHeroList, v_10:GetHeroId())
        local herosConf = heros_heros[v_10:GetHeroId()]
        for v_15, v_16 in pairs(v_10:GetSkillList()) do
            if not (Util.IsInitSkill(v_16.skillId, v_10:GetHeroId())) then
                table.insert(needSkillList, v_16.skillId)
            end
        end
        needHeroUsedPoitnTb[v_10:GetHeroId()] = v_10:GetUsedPoint()
        local heroArmyIdSkillIdInfo = v_10:GetUseArmyIdAndSkillId()
        if heroArmyIdSkillIdInfo then
            local isBase = ArmsAdvancedHelper:IsBaseArmyTypeByArmyId(heroArmyIdSkillIdInfo.armyId)
            if not isBase then
                needSoldierTypeTb[v_10:GetHeroId()] = heroArmyIdSkillIdInfo
            end
        end
    end
    local isHaveAllHero = true
    for v_10, v_11 in ipairs(needHeroList) do
        if not self.haveHeroTb[v_11] then
            isHaveAllHero = false
            break
        end
        isHaveAllHero = true
    end
    local isHaveAllSkill = true
    local notHaveSkillList = {}
    for v_12, v_13 in ipairs(needSkillList) do
        if not self.haveSkillTb[v_13] then
            table.insert(notHaveSkillList, v_13)
            isHaveAllSkill = false
        end
    end
    local isShowPoint = false
    for v_13, v_14 in ipairs(needHeroList) do
        if self.haveHeroTb[v_14] and 0 < needHeroUsedPoitnTb[v_14] then
            isShowPoint = true
            break
        end
    end
    local isIgnorePoint = true
    for v_14, v_15 in ipairs(needHeroList) do
        if self.haveHeroTb[v_15] and 0 < needHeroUsedPoitnTb[v_15] and needHeroUsedPoitnTb[v_15] <= self.haveHeroTb[v_15]:GetHavePoint() then
            isIgnorePoint = false
            break
        end
    end
    if isIgnorePoint then
        self.isUsePoint = false
    end
    local isShowSoldierType = false
    local retListData = {}
    local idxInArmyType = self:GetListIdxInCurArmyType()
    local armyTeamName = MessageMgr:FormatMessageByName(ClientProxy:GetArmyTeamFmtKey(self.curSelectArmyTeamType), { num = Util.GetNumberStr(idxInArmyType) })
    table.insert(retListData, { isCanUse = true, text = MessageMgr:FormatMessageByName("lineup_appy_select_team") .. armyTeamName, isShowChange = isHaveAllHero, dataType = CommonConst.LineupApplyCheckType.changeArmy, targetArmyIdx = self.targetArmyIdx })
    table.insert(retListData, { text = MessageMgr:FormatMessageByName("lineup_have_all_hero"), isCanUse = isHaveAllHero, dataType = CommonConst.LineupApplyCheckType.haveAllHero })
    table.insert(retListData, { text = MessageMgr:FormatMessageByName("lineup_have_all_skill"), isCanUse = isHaveAllSkill, notHaveSkillList = notHaveSkillList, dataType = CommonConst.LineupApplyCheckType.haveAllSkill })
    if isShowPoint then
        table.insert(retListData, { text = MessageMgr:FormatMessageByName("lineup_have_hero_point"), isCanUse = isShowPoint, isIgnore = isIgnorePoint, dataType = CommonConst.LineupApplyCheckType.usedPoint, isUse = self.isUsePoint, onClick = Util.BindSelf(self, self.SetUsePoint) })
    end
    if isShowWarBook then
        table.insert(retListData, { text = MessageMgr:FormatMessageByName("lineup_have_hero_war_book"), isCanUse = isShowWarBook, dataType = CommonConst.LineupApplyCheckType.usedWarBook, isUse = self.isUseWarBook, onClick = Util.BindSelf(self, self.SetUseWarBook) })
    end
    if isShowSoldierType then
        table.insert(retListData, { isCanUse = true, text = MessageMgr:FormatMessageByName("lineup_have_hero_arms"), dataType = CommonConst.LineupApplyCheckType.usedArmySkill, isUse = self.isUseArmyAndSkill, onClick = Util.BindSelf(self, self.SetUseArmyAndSkill) })
    end
    local formationId = self.applyArmy:GetFormationId()
    local isLock, lockData = ClientProxy:IsFormationLock(formationId)
    local targetArmy = ClientProxy:GetArmyTeamByNumber(self.targetArmyIdx)
    if targetArmy:GetFormationId() ~= formationId then
        self.isUseFormation = not isLock
        table.insert(retListData, { text = MessageMgr:FormatMessageByName("lineup_lock_formation"), isCanUse = not isLock, dataType = CommonConst.LineupApplyCheckType.haveFormation })
    end
    if self.isFirstRefreshCond2 == true and isHaveAllHero then
        self.ui.chooseAllBoxTog.isOn = true
    end
    self.isFirstRefreshCond2 = false
    self.ui.listAllConditionCList:SetData(retListData)
    self.canApplyAllCfg = isHaveAllHero
end
TeamSocietyUseUI.RefreshPanelHeroSure = function(self)
    self.subTitlePool:RemoveAllRender()
    self.heroPool:RemoveAllRender()
    local displaceHeroList, exchangeHeroList, addTeamHeroList, verifiedParamsData, finalTeamList = ClientProxy:GetLineupApplyVerifiedParamsData(self.applyArmy, self.targetArmyIdx)
    self.verifiedParamsData = verifiedParamsData
    self.finalTeamList = (finalTeamList or {})
    self.displaceHeroList = displaceHeroList
    self.exchangeHeroList = exchangeHeroList
    if 0 < table.Length(displaceHeroList) then
        local render = self.subTitlePool:GetRender()
        local subTitle = ""
        if ClientProxy:IsNewPlayer() then
            subTitle = MessageMgr:FormatMessageByName("hero_lv_exchange_new_player_free")
        else
            local freeCount = HeroHelper:GetHeroExchangeFreeCount(ClientProxy)
            subTitle = MessageMgr:FormatMessageByName("hero_lv_exchange_free_remain_times", { num = math.max(0, (freeCount - ClientProxy.heroLvExchangeFreeCount)) })
        end
        local type = { text = MessageMgr:FormatMessageByName("topbar_title_HeroLvExchangeUI"), subTitle = subTitle }
        render:SetData(type)
        for v_11, v_12 in ipairs(displaceHeroList) do
            local render = self.heroPool:GetRender()
            render:SetData(v_12)
        end
    end
    if 0 < table.Length(exchangeHeroList) then
        local render = self.subTitlePool:GetRender()
        local type = { text = MessageMgr:FormatMessageByName("common_hero_exchange") }
        render:SetData(type)
        for v_10, v_11 in ipairs(exchangeHeroList) do
            local render = self.heroPool:GetRender()
            render:SetData(v_11)
        end
    end
    if 0 < table.Length(addTeamHeroList) then
        local render = self.subTitlePool:GetRender()
        local type = { text = MessageMgr:FormatMessageByName("common_hero_add_team") }
        render:SetData(type)
        for v_10, v_11 in ipairs(addTeamHeroList) do
            local render = self.heroPool:GetRender()
            render:SetData(v_11)
        end
    end
    if table.Length(displaceHeroList) == 0 and table.Length(exchangeHeroList) == 0 and table.Length(addTeamHeroList) == 0 then
        self.ui.panelEmptyRTrans.gameObject:SetActive(true)
    else
        self.ui.panelEmptyRTrans.gameObject:SetActive(false)
    end
    self:RefreshPanelHeroSureCostTitle()
end
TeamSocietyUseUI.RefreshBtnSureGray = function(self)
    local checkCanApply = self:CheckCanApplyBtn()
    local displaceNum = table.Length(self.displaceHeroList)
    local displaceHeroList = self.displaceHeroList
    local canDisplaceHeroList = true
    if ClientProxy:IsNewPlayer() == false and 0 < #displaceHeroList then
        local freeCount = HeroHelper:GetHeroExchangeFreeCount(ClientProxy)
        local leftFreeCount = (freeCount - ClientProxy.heroLvExchangeFreeCount)
        local needOtherCount = (#displaceHeroList - leftFreeCount)
        if 0 < needOtherCount then
            if self.displaceUseType == 1 then
                local itemNum = ClientProxy:GetItemNumById(tonumber(game_config_common_config.hero_reset_item_id.content))
                canDisplaceHeroList = needOtherCount <= itemNum
            else
                local needCostGold = HeroHelper:GetHeroExchangeCostAllNextX(displaceNum, ClientProxy)
                local goldNum = ClientProxy:GetMoneyById(CommonConst.MoneyType.Gold)
                canDisplaceHeroList = needCostGold <= goldNum
            end
        end
    end
    if canDisplaceHeroList then
        -- [jmp goto pc_77]
    else
    end
    self.ui.btnSureImg.isGray = r6
    self.ui.topBarSRender:SetMoneyRTransActive(self.displaceUseType == 2)
end
TeamSocietyUseUI.RefreshPanelHeroSureCostTitle = function(self)
    local displaceNum = table.Length(self.displaceHeroList)
    if 0 < displaceNum and ClientProxy:IsNewPlayer() == false then
        local freeCount = HeroHelper:GetHeroExchangeFreeCount(ClientProxy)
        local freeLeftNum = (freeCount - ClientProxy.heroLvExchangeFreeCount)
        local needOtherNum = (displaceNum - freeLeftNum)
        if 0 < freeLeftNum then
            self.ui.txtHeroFreeTimeTxt.text = MessageMgr:FormatMessageByName("lineup_apply_displace_num", { num = math.min(displaceNum, freeLeftNum) })
            self.ui.panelHeroCount2RTrans.gameObject:SetActive(true)
        else
            self.ui.panelHeroCount2RTrans.gameObject:SetActive(false)
        end
        local itemId = tonumber(game_config_common_config.hero_reset_item_id.content)
        local itemNum = ClientProxy:GetItemNumById(itemId)
        self.ui.btnCostchangeBtn.gameObject:SetActive(0 < needOtherNum and 0 < itemNum)
        self.ui.panelHeroCount1RTrans.gameObject:SetActive(0 < needOtherNum)
        if 0 < needOtherNum then
            if itemNum == 0 then
                self.displaceUseType = 2
            end
            if self.displaceUseType == 1 then
                self.ui.imgHeroIconImg.sprite = self:LoadAnyUISpriteByPath(Util.GetItemIconPathByID(itemId))
                local color = (needOtherNum <= itemNum and "E5E5E5" or "EB564F")
                self.ui.txtHeroNumTxt.text = string.format("<color=#%s>%s</color>/%s", color, itemNum, needOtherNum)
            else
                if self.displaceUseType == 2 then
                    self.ui.imgHeroIconImg.sprite = self:LoadAnyUISpriteByPath(Util.GetMoneyIconPathById(CommonConst.MoneyType.Gold))
                    local goldNum = ClientProxy:GetMoneyById(CommonConst.MoneyType.Gold)
                    local needCostGold = HeroHelper:GetHeroExchangeCostAllNextX(displaceNum, ClientProxy)
                    local color = (needCostGold <= goldNum and "E5E5E5" or "EB564F")
                    self.ui.txtHeroNumTxt.text = string.format("<color=#%s>%s</color>/%s", color, Util.MoneyFmtStr(goldNum), needCostGold)
                end
            end
        end
    else
        self.ui.panelHeroCount1RTrans.gameObject:SetActive(false)
        self.ui.panelHeroCount2RTrans.gameObject:SetActive(false)
        self.ui.btnCostchangeBtn.gameObject:SetActive(false)
    end
    self:RefreshBtnSureGray()
end
TeamSocietyUseUI.RefreshPanelOtherSure = function(self)
    self.ui.panelOtherFreeCount1RTrans.gameObject:SetActive(false)
    self.ui.panelOtherCostCount2RTrans.gameObject:SetActive(false)
    local isChooseAll = self.ui.chooseAllBoxTog.isOn
    self.otherSubTitlePool:RemoveAllRender()
    self.skillPool:RemoveAllRender()
    self.pointPool:RemoveAllRender()
    self.warbookPool:RemoveAllRender()
    self.armyAndSkillPool:RemoveAllRender()
    self.formationPool:RemoveAllRender()
    self.basicArmyPool:RemoveAllRender()
    self.campPool:RemoveAllRender()
    local heroSkillList = {}
    local pointList = {}
    local warBookList = {}
    local armyAndSkillList = {}
    local formationList = {}
    local basicArmyChangeList = {}
    local campChangeList = {}
    local skillChangeHeroNum = 0
    for v_13, v_14 in ipairs(self.applyArmy:GetHeroList()) do
        local haveSkillChange = false
        local herosConf = heros_heros[v_14:GetHeroId()]
        local init_skill = herosConf.init_skill
        local myHeroObj = ClientProxy:GetHeroByHeroId(v_14:GetHeroId())[1]
        for i_22 = 1, 3 do
            local skill = v_14:GetHeroSkillByPos(i_22)
            if skill and not (Util.IsInitSkill(skill.skillId, v_14:GetHeroId())) then
                if myHeroObj:GetHeroSkillByPos(i_22) == nil then
                    haveSkillChange = true
                    skillChangeHeroNum = (skillChangeHeroNum + 1)
                    break
                else
                    if myHeroObj:GetHeroSkillByPos(i_22).skillId ~= skill.skillId then
                        haveSkillChange = true
                        skillChangeHeroNum = (skillChangeHeroNum + 1)
                        break
                    end
                end
            end
        end
        if haveSkillChange then
            table.insert(heroSkillList, { hero = v_14, isUpLvMax = self.isUpSkillMax })
        end
        if 0 < v_14:GetUsedPoint() and v_14:GetUsedPoint() <= myHeroObj:GetHavePoint() and not self.isBattleRecord then
            table.insert(pointList, v_14)
        end
        if v_14:IsUseWarBook() then
            table.insert(warBookList, v_14)
        end
        if self.isBattleRecord and not v_14:IsUseWarBook() and v_14:IsHeroLearnWarBook() then
            table.insert(warBookList, v_14)
        end
        local heroArmyIdSkillIdInfo = v_14:GetUseArmyIdAndSkillId()
        if heroArmyIdSkillIdInfo then
            local isBase = ArmsAdvancedHelper:IsBaseArmyTypeByArmyId(heroArmyIdSkillIdInfo.armyId)
            if not isBase then
                table.insert(armyAndSkillList, { heroId = v_14:GetHeroId(), armyInfo = heroArmyIdSkillIdInfo })
            end
        end
        if GVGHelper:ApplyGroupAndArmsOpen() and self.isBattleRecord then
            local targetSoliderType = v_14:GetSoliderType()
            local mySoliderType = myHeroObj:GetSoliderType()
            if targetSoliderType ~= mySoliderType then
                table.insert(basicArmyChangeList, { heroId = v_14:GetHeroId(), curArmyType = mySoliderType, targetArmyType = targetSoliderType })
            end
            local targetGroup = v_14:GetGroup()
            local myGroup = myHeroObj:GetGroup()
            if targetGroup ~= myGroup then
                table.insert(campChangeList, { heroId = v_14:GetHeroId(), curGroup = myGroup, targetGroup = targetGroup })
            end
        end
    end
    local hasToggleContent = false
    if 0 < table.Length(heroSkillList) and self.isUseSkill and isChooseAll then
        hasToggleContent = true
        local render = self.otherSubTitlePool:GetRender()
        local type = { isSkill = true, text = MessageMgr:FormatMessageByName("common_skill_learn"), isUse = self.isUpSkillMax, onClick = Util.BindSelf(self, self.SetSkillLvMax) }
        render:SetData(type)
        for v_15, v_16 in ipairs(heroSkillList) do
            local render = self.skillPool:GetRender()
            render:SetData(v_16)
        end
    end
    if 0 < table.Length(pointList) and self.isUsePoint and isChooseAll and not self.isBattleRecord then
        hasToggleContent = true
        local render = self.otherSubTitlePool:GetRender()
        local type = { text = MessageMgr:FormatMessageByName("common_hero_poitn_set") }
        render:SetData(type)
        for v_15, v_16 in ipairs(pointList) do
            local render = self.pointPool:GetRender()
            render:SetData(v_16)
        end
    end
    if 0 < table.Length(warBookList) and self.isUseWarBook and isChooseAll then
        hasToggleContent = true
        local render = self.otherSubTitlePool:GetRender()
        local type = { text = MessageMgr:FormatMessageByName("lineup_apply_warbook_title") }
        render:SetData(type)
        for v_15, v_16 in ipairs(warBookList) do
            local render = self.warbookPool:GetRender()
            render:SetData(v_16)
        end
    end
    if 0 < table.Length(armyAndSkillList) and self.isUseArmyAndSkill and isChooseAll then
        hasToggleContent = true
        local render = self.otherSubTitlePool:GetRender()
        local type = { text = MessageMgr:FormatMessageByName("lineup_apply_arms_title") }
        render:SetData(type)
        for v_15, v_16 in ipairs(armyAndSkillList) do
            local render = self.armyAndSkillPool:GetRender()
            render:SetData(v_16)
        end
    end
    formationList = { [1] = { applyFormationId = self.applyArmy:GetFormationId(), targetArmyIdx = self.targetArmyIdx } }
    if 0 < table.Length(formationList) and self.isUseFormation then
        hasToggleContent = true
        local render = self.otherSubTitlePool:GetRender()
        local type = { text = MessageMgr:FormatMessageByName("common_formation_change") }
        render:SetData(type)
        for v_15, v_16 in ipairs(formationList) do
            local render = self.formationPool:GetRender()
            render:SetData(v_16)
        end
    end
    self.ui.panelOtherContentSRect.verticalNormalizedPosition = 1
    if 0 < table.Length(basicArmyChangeList) then
        hasToggleContent = true
        local render = self.otherSubTitlePool:GetRender()
        local _ = { text = MessageMgr:FormatMessageByName("lineup_apply_basic_army_change_title") }
        render:SetData(_)
        for v_15, v_16 in ipairs(basicArmyChangeList) do
            local render = self.basicArmyPool:GetRender()
            render:SetData(v_16)
        end
    end
    if 0 < table.Length(campChangeList) then
        hasToggleContent = true
        local render = self.otherSubTitlePool:GetRender()
        local _ = { text = MessageMgr:FormatMessageByName("lineup_apply_camp_change_title") }
        render:SetData(_)
        for v_15, v_16 in ipairs(campChangeList) do
            local render = self.campPool:GetRender()
            render:SetData(v_16)
        end
    end
    if not hasToggleContent then
        self.ui.panelOtherSureRTrans.gameObject:SetActive(false)
    end
end
TeamSocietyUseUI.RefreshBottomBtn = function(self)
    self.ui.btnLastBtn.gameObject:SetActive(self.curPage == 2)
    self.ui.btnNextBtn.gameObject:SetActive(self.curPage == 1)
    self.ui.btnSureBtn.gameObject:SetActive(self.curPage == 2)
end
TeamSocietyUseUI.RefreshNextBtn = function(self)
    local isUseAll = self.ui.chooseAllBoxTog.isOn
    if isUseAll then
        self.ui.btnNextImg.isGray = not self.canApplyAllCfg
    else
        self.ui.btnNextImg.isGray = not self.canApplyHeroCfg
    end
end
TeamSocietyUseUI.OnImgBgBtnClick = function(self) end
TeamSocietyUseUI.SetUsePoint = function(self, isUse)
    self.isUsePoint = isUse
    if self.isBattleRecord then
        self:RefreshBattleRecord()
    else
        self:RefreshPanelCondition2()
    end
    self:RefreshNextBtn()
end
TeamSocietyUseUI.SetUseWarBook = function(self, isUse)
    self.isUseWarBook = isUse
    if self.isBattleRecord then
        self:RefreshBattleRecord()
    else
        self:RefreshPanelCondition2()
    end
    self:RefreshNextBtn()
end
TeamSocietyUseUI.SetUseArmyAndSkill = function(self, isUse)
    self.isUseArmyAndSkill = isUse
    if self.isBattleRecord then
        self:RefreshBattleRecord()
    else
        self:RefreshPanelCondition2()
    end
    self:RefreshNextBtn()
end
TeamSocietyUseUI.SetSkillLvMax = function(self, isUse)
    self.isUpSkillMax = isUse
    self:RefreshPanelOtherSure()
end
TeamSocietyUseUI.OnBtnCloseBtnClick = function(self)
    self:Hide()
end
TeamSocietyUseUI.OnChooseHeroBoxTogChange = function(self, isOn)
    if isOn then
        self.isUseSkill = false
        self:RefreshNextBtn()
    end
end
TeamSocietyUseUI.OnChooseAllBoxTogChange = function(self, isOn)
    if isOn then
        self.isUseSkill = true
        self:RefreshNextBtn()
    end
end
TeamSocietyUseUI.OnTxtHeroFreeTimeTmpLinkClick = function(self, linkId, pos) end
TeamSocietyUseUI.OnTxtHeroFreeTimeTmpLinkSpaceClick = function(self, pos) end
TeamSocietyUseUI.OnTxtOtherFreeTimeTmpLinkClick = function(self, linkId, pos) end
TeamSocietyUseUI.OnTxtOtherFreeTimeTmpLinkSpaceClick = function(self, pos) end
TeamSocietyUseUI.OnBtnLastBtnClick = function(self)
    self.curPage = 1
    self:RefreshUI()
end
TeamSocietyUseUI.OnBtnNextBtnClick = function(self)
    if self.canApplyHeroCfg == false then
        MessageMgr:ShowMessageByName("lineup_apply_dont_have_all_hero")
        return
    end
    local isUseAll = self.ui.chooseAllBoxTog.isOn
    if isUseAll and self.canApplyAllCfg == false then
        MessageMgr:ShowMessageByName("lineup_apply_dont_have_all_skill")
        return
    end
    self.curPage = 2
    self:RefreshUI()
end
TeamSocietyUseUI.OnBtnSureBtnClick = function(self)
    local canApply, errMsg = self:CheckCanApplyBtn()
    if canApply == false then
        if errMsg then
            MessageMgr:ShowMessage(errMsg)
        end
    else
        local isCostDisplaceNum = false
        local isCostDisplaceItem = false
        self.verifiedParamsData.consumeExchangeItemCnt = 0
        self.verifiedParamsData.consumeExchangeGoldCnt = 0
        if ClientProxy:IsNewPlayer() == false and 0 < #self.displaceHeroList then
            isCostDisplaceNum = true
            local displaceNum = table.Length(self.displaceHeroList)
            local freeCount = HeroHelper:GetHeroExchangeFreeCount(ClientProxy)
            local leftFreeCount = (freeCount - ClientProxy.heroLvExchangeFreeCount)
            local needOtherCount = (#self.displaceHeroList - leftFreeCount)
            if 0 < needOtherCount then
                if self.displaceUseType == 1 then
                    isCostDisplaceItem = true
                    local itemNum = ClientProxy:GetItemNumById(tonumber(game_config_common_config.hero_reset_item_id.content))
                    self.verifiedParamsData.consumeExchangeItemCnt = needOtherCount
                    self.verifiedParamsData.consumeExchangeGoldCnt = 0
                    if itemNum < needOtherCount then
                        MessageMgr:ShowMessageByName("lineup_apply_dont_have_exchangenum")
                        return
                    end
                else
                    local needCostGold = HeroHelper:GetHeroExchangeCostAllNextX(displaceNum, ClientProxy)
                    local goldNum = ClientProxy:GetMoneyById(CommonConst.MoneyType.Gold)
                    self.verifiedParamsData.consumeExchangeItemCnt = 0
                    self.verifiedParamsData.consumeExchangeGoldCnt = needCostGold
                    if goldNum < needCostGold then
                        MessageMgr:ShowMessageByName("lineup_apply_dont_have_exchangenum_no_item")
                        return
                    end
                end
            end
        end
        local shareData = self.applyArmy:WriteShareData()
        local judgeConditions = { isUseAll = self.ui.chooseAllBoxTog.isOn, isUsePoint = self.isUsePoint, isUseWarBook = self.isUseWarBook, isUseFormation = self.isUseFormation, isUseArmyAndSkill = self.isUseArmyAndSkill }
        ClientProxy:ChangeLineupApplyTeamData(shareData, judgeConditions, self.targetArmyIdx)
        local isUseItem = self.displaceUseType == 1
        if isCostDisplaceNum then
            local title = (isCostDisplaceItem and "lineup_apply_title_displace_cost_item" or "lineup_apply_title_displace_cost_num")
            MessageMgr:ShowMessageBox(MessageMgr:FormatMessageByName(title), nil, function()
                ClientProxy:Rpc_ApplyTemplateArmyTeam(self.targetArmyIdx, shareData, 0, self.verifiedParamsData, isUseItem, self.finalTeamList)
            end, function() end)
        else
            ClientProxy:Rpc_ApplyTemplateArmyTeam(self.targetArmyIdx, shareData, 0, self.verifiedParamsData, isUseItem, self.finalTeamList)
        end
        return
    end
end
TeamSocietyUseUI.GetNowHeroAttrList = function(self, heroID)
    local ret = {}
    local myHeroObj = ClientProxy:GetHeroByHeroId(heroID)[1]
    if myHeroObj then
        for v_7, v_8 in ipairs(attrList) do
            table.insert(ret, { attr = v_7, cnt = myHeroObj[v_8 .. "AP"] })
        end
    end
    return ret
end
TeamSocietyUseUI.OnGetApplySuccessInfo = function(self) end
TeamSocietyUseUI.OnBtnCostchangeBtnClick = function(self)
    self.displaceUseType = (self.displaceUseType == 1 and 2 or 1)
    self:RefreshPanelHeroSureCostTitle()
end
TeamSocietyUseUI.CheckCanApplyInBodyGuard = function(self, exchangeHeroList)
    if not BodyGuardHelper:IsOpen() then
        return true
    end
    for v_5, v_6 in ipairs(exchangeHeroList) do
        if not v_6.fromHeroInfo or not v_6.fromHeroInfo.armyNumber or not v_6.toHeroInfo or not v_6.toHeroInfo.armyNumber then
            return false
        end
        local fromArmuNumber = v_6.fromHeroInfo.armyNumber
        local fromArmyId = ClientProxy:GetArmyTeamIdByNumber(fromArmuNumber)
        local toArmyNumber = v_6.toHeroInfo.armyNumber
        local toHeroId = v_6.toHeroInfo.heroId
        local toArmyId = ClientProxy:GetArmyTeamIdByNumber(toArmyNumber)
        local fromBodyGuardId = ClientProxy:GetBodyGuardId(fromArmyId)
        local toBodyGuardId = ClientProxy:GetBodyGuardId(toArmyId)
        if (fromBodyGuardId or not toBodyGuardId) and not fromBodyGuardId and toBodyGuardId then
            return false, MessageMgr:FormatMessageByName("lineup_apply_dont_exchange_body_guard")
        elseif fromBodyGuardId and toBodyGuardId and fromBodyGuardId ~= toBodyGuardId then
            return false, MessageMgr:FormatMessageByName("lineup_apply_dont_exchange_body_guard")
        end
        if v_6.toHeroInfo.isExitHero == true then
            local _, team = ClientProxy:GetArmyHeroById(toHeroId)
            if team and ClientProxy:GetBodyGuardId(team:GetArmyId()) then
                return false, MessageMgr:FormatMessageByName("lineup_apply_dont_exit_hero_body_guard")
            end
        end
    end
    return true
end
TeamSocietyUseUI.CheckCanApplyInHuben = function(self, exchangeHeroList)
    if not ClientProxy:IsHubenOpen() then
        return true
    end
    for v_5, v_6 in ipairs(exchangeHeroList) do
        if not v_6.fromHeroInfo or not v_6.fromHeroInfo.armyNumber or not v_6.toHeroInfo or not v_6.toHeroInfo.armyNumber then
            return false
        end
        local fromArmuNumber = v_6.fromHeroInfo.armyNumber
        local toArmyNumber = v_6.toHeroInfo.armyNumber
        local toHeroId = v_6.toHeroInfo.heroId
        local fromIsHuBen = ClientProxy:CheckIsHubenArmyTeamByNumber(fromArmuNumber)
        local toIsHuBen = ClientProxy:CheckIsHubenArmyTeamByNumber(toArmyNumber)
        if (fromIsHuBen or not toIsHuBen) and not fromIsHuBen and toIsHuBen then
            return false, MessageMgr:FormatMessageByName("lineup_apply_dont_exchange_huben")
        end
        if v_6.toHeroInfo.isExitHero == true then
            local _, team = ClientProxy:GetArmyHeroById(toHeroId)
            if team and ClientProxy:CheckIsHubenArmyTeamByArmyId(team:GetArmyId()) then
                return false, MessageMgr:FormatMessageByName("lineup_apply_dont_exit_hero_huben")
            end
        end
    end
    return true
end
TeamSocietyUseUI.CheckCanApplyBtn = function(self)
    local canApplyInBodyGuard, errMsg = self:CheckCanApplyInBodyGuard(self.exchangeHeroList)
    if canApplyInBodyGuard == false then
        return canApplyInBodyGuard, errMsg
    end
    local canApplyInHuben, errHubenMsg = self:CheckCanApplyInHuben(self.exchangeHeroList)
    if canApplyInHuben == false then
        return canApplyInHuben, errHubenMsg
    end
    return true
end
TeamSocietyUseUI.GetListIdxInCurArmyType = function(self)
    local idx = self.targetArmyIdx
    return idx
end
TeamSocietyUseUI.IsHubenArmy = function(self)
    return self.curSelectArmyTeamType == CommonConst.ArmyTeamType.Huben
end
return TeamSocietyUseUI
