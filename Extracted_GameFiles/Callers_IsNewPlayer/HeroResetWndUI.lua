-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\UI\Control\HeroResetWndUI.lua
local HeroResetWndBaseUI = require("UI.Control.BaseControl.HeroResetWndBaseUI")
local ArmsAdvancedHelper = require("heros.ArmsAdvancedHelper")
local ErrorCodeHelper = require("CommonHelper.ErrorCodeHelper")
local HeroResetWndUI = BaseClass("HeroResetWndUI", HeroResetWndBaseUI)
local ItemIdDefine = require("Reward.ItemIdDefine")
local GVGHelper = require("GVG.GVGHelper")
local HeroHelper = require("heros.HeroHelper")
HeroResetWndUI.OnInit = function(self)
    self.isUseMoney = 0 >= ClientProxy:GetItemNumById(ItemIdDefine.HeroResetCoupon)
    GameEvent:Register(GameEvent.ON_MONEY_CHANGED, self, self.RefreshResetCostUI)
    GameEvent:Register(GameEvent.ON_UPGRADE_SKILL_SUCCESS, self, self.Hide)
    GameEvent:Register(GameEvent.ON_RESET_HERO_SUCCESS, self, self.Hide)
end
HeroResetWndUI.OnUnInit = function(self) end
HeroResetWndUI.SetData = function(self, hero, preview, resetFields, closeCallback)
    self.hero = hero
    self.isPreview = preview
    self.resetFields = { selfSkill = ClientProxy:IsHeroSkillCanReset(self.hero), warbook = ClientProxy:IsHeroWarBookCanReset(self.hero), armsAdvanced = ClientProxy:IsHeroWarArmyAdvancedCanReset(self.hero), knotFate = ClientProxy:IsHeroKnotFateCanReset(self.hero), groupSwitch = ClientProxy:IsHeroGroupSwitchCanReset(self.hero) }
    if resetFields then
        self.resetFields.selfSkill = (self.resetFields.selfSkill and resetFields.selfSkill)
        self.resetFields.warbook = (self.resetFields.warbook and resetFields.warbook)
        self.resetFields.armsAdvanced = (self.resetFields.armsAdvanced and resetFields.armsAdvanced)
        self.resetFields.knotFate = (self.resetFields.knotFate and resetFields.knotFate)
        self.resetFields.groupSwitch = (self.resetFields.groupSwitch and resetFields.groupSwitch)
    end
    self.useSkillResetItem = false
    self.closeCallback = closeCallback
end
HeroResetWndUI.OnShow = function(self)
    self:RefreshSkillUI()
    self:RefreshWarBookUI()
    self:RefreshlArmyAdvancedUI()
    self:RefreshKnotFateUI()
    self:RefreshGroupSwitchUI()
    self:RefreshResetCostUI()
end
HeroResetWndUI.RefreshPanelState = function(self, name, state)
    self.ui["panel" .. name .. "ExistRTrans"].gameObject:SetActive(state)
    self.ui["panel" .. name .. "EmptyRTrans"].gameObject:SetActive(not state)
end
HeroResetWndUI.RefreshSkillUI = function(self)
    local canReset = ClientProxy:IsHeroSkillCanReset(self.hero)
    self:RefreshPanelState("Skill", canReset)
    if not canReset then
        return
    end
    self.ui.toggleSkillTickTog:SetIsOnWithoutNotify(self.resetFields.selfSkill)
    local skillTab = self.hero:GetClientSkillList()
    local skill = (skillTab and skillTab[1])
    if not skill then
        return
    end
    self.ui.skillAfterLvlTxt.text = "1"
    self.ui.skillBeforeLvlTxt.text = skill:GetLevel()
    local skillName = skill:GetSkillNameWithColor()
    self.ui.skillAfterNameTxt.text = skillName
    self.ui.skillBeforeNameTxt.text = skillName
    local returnNum = ClientProxy:GetNeedSkillCooper(skill:GetSkillData(), 1, skill:GetLevel())
    self.ui.skillReturnNumTxt.text = returnNum
    self.ui.skillReturnNumTxt.gameObject:SetActive(0 < returnNum)
    self.ui.skillReturnRuleTxt.gameObject:SetActive(false)
end
HeroResetWndUI.RefreshWarBookUI = function(self)
    local canReset = ClientProxy:IsHeroWarBookCanReset(self.hero)
    self:RefreshPanelState("Warbook", canReset)
    if not canReset then
        return
    end
    self.ui.toggleWarbookTickTog:SetIsOnWithoutNotify(self.resetFields.warbook)
    local warbooks = (ClientProxy:GetHeroWarbook(self.hero:GetHeroId(), 1) or {})
    local unlockNeedNums = (Util.Split(game_config_common_config.warbook_unlock_copper_cost.content, ";") or {})
    local returnNum = 0
    for i_8 = 1, 3 do
        local state = CommonConst.WarBookLockState.Empty
        local warbookData = (warbooks[i_8] and warbook_warbook[warbooks[i_8]])
        if ClientProxy:GetHeroWarbookLocked(self.hero:GetID(), i_8) then
            state = CommonConst.WarBookLockState.Lock
        elseif warbookData then
            state = CommonConst.WarBookLockState.Studied
        end
        self.ui.warbookBeforeList[i_8].imgLockImg.gameObject:SetActive(state == CommonConst.WarBookLockState.Lock)
        self.ui.warbookBeforeList[i_8].imgEmptyImg.gameObject:SetActive(state == CommonConst.WarBookLockState.Empty)
        self.ui.warbookBeforeList[i_8].ShopItemRenderSRender.uiObj:SetActive(state == CommonConst.WarBookLockState.Studied)
        if state == CommonConst.WarBookLockState.Studied then
            local renderData = { item_id = warbookData.id, quality = warbookData.quality, spritePath = Util.GetWarbookIconPathByID(warbookData.id), isShowEx = warbookData.is_ex }
            self.ui.warbookBeforeList[i_8].ShopItemRenderSRender:SetData(renderData)
        end
        if state ~= CommonConst.WarBookLockState.Lock then
            returnNum = (returnNum + tonumber(unlockNeedNums[i_8]))
        end
    end
    local returnNum2 = ClientProxy:GetAllRebuildWarbookCost(self.hero:GetHeroId())
    local returnRatios = Util.Split(game_config_common_config.hero_reset_warbook_ratio.content, ";")
    local returnRatio1 = tonumber(returnRatios[1])
    local returnRatio2 = tonumber(returnRatios[2])
    returnNum = math.ceilX(((returnNum * returnRatio1) / 100))
    self.ui.warbookReturnNumTxt.text = returnNum
    self.ui.warbookReturnNumTxt.gameObject:SetActive(0 < returnNum)
    returnNum2 = math.ceilX(((returnNum2 * returnRatio2) / 100))
    self.ui.warbookReturnNum2Txt.text = returnNum2
    self.ui.warbookReturnNum2Txt.gameObject:SetActive(0 < returnNum2)
    local ruleStr = MessageMgr:FormatMessageByName("HeroResetWndUI_warbook_return_rule", { item1 = returnRatio1, item2 = returnRatio2 })
    self.ui.warbookReturnRuleTxt.gameObject:SetActive(returnRatio1 < 100 or returnRatio2 < 100)
    self.ui.warbookReturnRuleTxt.text = ruleStr
end
HeroResetWndUI.RefreshlArmyAdvancedUI = function(self)
    local isSpecial = ArmsAdvancedHelper:CheckAddSpecialArmsOpen()
    if not ArmsAdvancedHelper:CheckOpenByScenarioId() and not isSpecial then
        self.ui.panelArmyRTrans.gameObject:SetActive(false)
        return false
    end
    self.ui.panelArmyRTrans.gameObject:SetActive(true)
    local canReset = ClientProxy:IsHeroWarArmyAdvancedCanReset(self.hero)
    self:RefreshPanelState("Army", canReset)
    if not canReset then
        return
    end
    self.ui.toggleArmyTickTog:SetIsOnWithoutNotify(self.resetFields.armsAdvanced)
    local heroId = self.hero:GetHeroId()
    local allArmyDatas = {}
    local originArmyDatas = {}
    local addArmyIds = ClientProxy:GetHeroAddedArmyList(heroId)
    local baseArmyIds = ArmsAdvancedHelper:GetArmyListByHeroId(heroId)
    for i_11 = 1, #baseArmyIds do
        local armyId = baseArmyIds[i_11]
        local isUnlock = ClientProxy:GetArmyAdvancedUnlockedInfo(heroId, armyId)
        table.insert(allArmyDatas, { isOrigin = false, heroId = heroId, armyId = armyId, isUnlock = isUnlock })
        local armyConfig = arms_advanced_arms_advanced[armyId]
        local isBaseArmy = (armyConfig and armyConfig.is_base_army == 1)
        table.insert(originArmyDatas, { isOrigin = true, heroId = heroId, armyId = armyId, isUnlock = isBaseArmy })
    end
    for i_11 = 1, #addArmyIds do
        local armyId = addArmyIds[i_11]
        local isUnlock = ClientProxy:GetArmyAdvancedUnlockedInfo(heroId, armyId)
        table.insert(allArmyDatas, { isOrigin = false, heroId = heroId, armyId = armyId, isUnlock = isUnlock })
    end
    self.ui.armyBeforeSortsCList:SetData(allArmyDatas)
    self.ui.armyAfterSortsCList:SetData(originArmyDatas)
    local advancedArmyIds = {}
    for v_12, v_13 in ipairs(allArmyDatas) do
        local armyConfig = arms_advanced_arms_advanced[v_13.armyId]
        if armyConfig and armyConfig.is_base_army ~= 1 then
            table.insert(advancedArmyIds, v_13.armyId)
        end
    end
    local returnNum = 0
    for v_13, v_14 in ipairs(advancedArmyIds) do
        local armyConfig = (ClientProxy:GetArmyAdvancedUnlockedInfo(heroId, v_14) and arms_advanced_arms_advanced[v_14])
        if not isSpecial then
            local specSkillIdList = ArmsAdvancedHelper:GetArmsSpecialSkillIdListByArmyId(v_14)
            for v_19, v_20 in pairs(specSkillIdList) do
                if ClientProxy:CheckArmyAdvancedSkillUnlock(heroId, v_14, v_20) then
                    local skillConfig = arms_advanced_arms_advanced_skill[v_20]
                    returnNum = (returnNum + skillConfig.Unlock_deplete[1][2])
                end
            end
            local normalSkillIdList = ArmsAdvancedHelper:GetArmsNormalSkillIdListByArmyId(v_14)
            for v_20, v_21 in pairs(normalSkillIdList) do
                if ClientProxy:CheckArmyAdvancedSkillUnlock(heroId, v_14, v_21) then
                    local skillConfig = arms_advanced_arms_advanced_skill[v_21]
                    returnNum = (returnNum + skillConfig.Unlock_deplete[1][2])
                end
            end
        end
    end
    local returnRatio = tonumber(game_config_common_config.hero_reset_arms_advanced_ratio.content)
    returnNum = math.ceilX(((returnNum * returnRatio) / 100))
    self.ui.armyReturnNumTxt.text = returnNum
    self.ui.armyReturnNumTxt.gameObject:SetActive(0 < returnNum)
    local returnNum2 = #addArmyIds
    self.ui.armyReturnNum2Txt.text = returnNum2
    self.ui.armyReturnNum2Txt.gameObject:SetActive(0 < returnNum2)
    self.ui.imgMoney2Img.sprite = self:LoadAnyUISpriteByPath(UIUtil:GetPropIconPathById((isSpecial and CommonConst.SpecialArmyAddItemId or CommonConst.ArmyAddItemId)))
    local ruleStr = MessageMgr:FormatMessageByName("HeroResetWndUI_army_return_rule", { item1 = returnRatio })
    self.ui.armyReturnRuleTxt.gameObject:SetActive(returnRatio < 100)
    self.ui.armyReturnRuleTxt.text = ruleStr
end
HeroResetWndUI.RefreshKnotFateUI = function(self)
    local knotFateId = self.hero:GetKnotFate()
    self.ui.panelRelationRTrans.gameObject:SetActive(knotFateId ~= 0)
    if knotFateId == 0 then
        return
    end
    self.ui.panelRelationEmptyRTrans.gameObject:SetActive(false)
    self.ui.panelRelationExistRTrans.gameObject:SetActive(true)
    self.ui.toggleRelationTickTog:SetIsOnWithoutNotify(self.resetFields.knotFate)
    local cfg = fate_knot_fate[knotFateId]
    local returnItemId = (cfg and cfg.item_id or CommonConst.FateSymbolItemId)
    self.ui.relationReturnNumTxt.text = 1
    self.ui.imgRelationMoneyImg.sprite = self:LoadAnyUISpriteByPath(UIUtil:GetPropIconPathById(returnItemId))
    self.ui.returnRenderSRender.uiObj:SetActive(true)
    self.ui.returnRenderSRender:SetData({ count = 1, id = returnItemId })
end
HeroResetWndUI.OnBtnRelationBtnClick = function(self)
    local knotFateId = self.hero:GetKnotFate()
    if knotFateId == 0 then
    else
        local cfg = fate_knot_fate[knotFateId]
        if not cfg or not cfg.base_fate then
            return
        end
        local fateId = cfg.base_fate
        if not fate_fate[fateId] then
            return
        end
        UIMgr:ShowUI("TeamAdditionUI", function(ui)
            if ui and ui.SetFateId then
                ui:SetFateId(fateId)
            end
        end)
        return
    end
end
HeroResetWndUI.RefreshGroupSwitchUI = function(self)
    local switched = self.hero:HaveGroupSwitch()
    self.ui.panelCampSwitchRTrans.gameObject:SetActive(switched)
    if not switched then
        return
    end
    self.ui.panelCampSwitchEmptyRTrans.gameObject:SetActive(not switched)
    self.ui.panelCampSwitchExistRTrans.gameObject:SetActive(switched)
    if switched then
        self.ui.toggleCampTickTog:SetIsOnWithoutNotify(self.resetFields.groupSwitch)
        self.ui.campBeforeNameTxt.text = Util.GetHeroCamp(self.hero:GetGroup())
        local cfg = Util.GetHeroDataByHeroID(self.hero:GetHeroId())
        self.ui.campAfterNameTxt.text = Util.GetHeroCamp(cfg.group)
        self.ui.campReturnNumTxt.text = 1
        self.ui.imgCampMoneyImg.sprite = self:LoadAnyUISpriteByPath(Util.GetItemIconPathByID(CommonConst.GroupSwitchItemId))
    end
end
HeroResetWndUI.RefreshResetCostUI = function(self)
    local messageName = nil
    if not ClientProxy:IsHeroSkillCanReset(self.hero) and not ClientProxy:IsHeroWarBookCanReset(self.hero) and not ClientProxy:IsHeroWarArmyAdvancedCanReset(self.hero) and not ClientProxy:IsHeroKnotFateCanReset(self.hero) and not ClientProxy:IsHeroGroupSwitchCanReset(self.hero) then
        messageName = "HeroResetWndUI_not_has_reset_item"
    else
        if not self.resetFields.selfSkill and not self.resetFields.warbook and not self.resetFields.armsAdvanced and not self.resetFields.knotFate and not self.resetFields.groupSwitch then
            messageName = "HeroResetWndUI_not_selected_item"
        else
            if self.isPreview and self.resetFields.selfSkill and not self.resetFields.warbook and not self.resetFields.armsAdvanced and not self.resetFields.knotFate and not self.resetFields.groupSwitch then
                messageName = "HeroResetWndUI_exchange_only_skill"
            end
        end
    end
    self.ui.txtPromptTxt.text = (messageName and MessageMgr:FormatMessageByName(messageName) or "")
    self.ui.panelControlCostRTrans.gameObject:SetActive(not messageName)
    self.ui.panelPromptRTrans.gameObject:SetActive(messageName ~= nil)
    if messageName ~= nil then
        return
    end
    if self.resetFields.warbook or self.resetFields.armsAdvanced or self.resetFields.knotFate or self.resetFields.groupSwitch then
        self.ui.btnFreeYellowBtn.gameObject:SetActive(false)
        self.ui.panelSkillDescRTrans.gameObject:SetActive(false)
        self.ui.btnSecondYellowBtn.gameObject:SetActive(not self.isPreview)
        local usingNumber = ClientProxy.heroResetUseDiscountCountWeekly
        local costDatas = Util.Split(game_config_common_config.hero_reset_cost.content, ";")
        self.ui.txtResetDiscountTxt.text = (tonumber(costDatas[1]) - usingNumber)
        local heroResetCouponNum = ClientProxy:GetItemNumById(ItemIdDefine.HeroResetCoupon)
        self.ui.panelSwitchRTrans.gameObject:SetActive(false)
        if heroResetCouponNum <= 0 then
            self.isUseMoney = true
        end
        if self.isUseMoney then
            local selfNum = ClientProxy:GetMoneyById(CommonConst.MoneyType.Gold)
            if usingNumber >= tonumber(costDatas[1]) or not tonumber(costDatas[3]) then
                local costNum = tonumber(costDatas[4])
            end
            if tonumber(costDatas[1]) <= selfNum then
                -- [unhandled ISTC A=8 B=0 C=6 D=6]
            else
            end
            self.ui.txtSkillResetNumTxt.text = costDatas[1]
            self.ui.moneyIconImg.sprite = self:LoadAnyUISpriteByPath(Util.GetMoneyIconPathById(CommonConst.MoneyType.Gold))
            self.ui.panelResetDescRTrans.gameObject:SetActive(usingNumber < tonumber(costDatas[1]))
        else
            self:UseHeroResetCoupon()
        end
        self:TryRefreshGvgCost()
        return
    end
    self.ui.panelSkillDescRTrans.gameObject:SetActive(true)
    self.ui.panelResetDescRTrans.gameObject:SetActive(false)
    local costItems = ClientProxy:GetSkillResetCost()
    local costItem = (costItems and costItems[1])
    local isFree = not costItem or costItem.count <= 0
    self.ui.txtSkillResetNumTxt.text = (costItem and costItem.count or 0)
    if not costItem or costItem.id == CommonConst.MoneyType.Gold then
        self.ui.moneyIconImg.sprite = self:LoadAnyUISpriteByPath(Util.GetMoneyIconPathById(CommonConst.MoneyType.Gold))
    else
        self.ui.moneyIconImg.sprite = self:LoadAnyUISpriteByPath(Util.GetItemIconPathByID(costItem.id))
    end
    self.ui.btnFreeYellowBtn.gameObject:SetActive(isFree)
    self.ui.btnSecondYellowBtn.gameObject:SetActive(not isFree)
    local isNewPlayer = ClientProxy:IsNewPlayer()
    self.ui.panelNewPlayerRTrans.gameObject:SetActive(isNewPlayer)
    local freeTimes = tonumber(game_config_common_config.skill_reset_free_times.content)
    local discountTimes = (#Util.Split(game_config_common_config.skill_reset_gold_cost.content, ";") - 1)
    if ClientProxy.skillResetCount < freeTimes then
        self.ui.txtSkillFreeDescTxt.text = MessageMgr:FormatMessageByName("HeroResetWndUI_reset_skill_free")
        self.ui.txtSkillFreeTxt.text = (freeTimes - ClientProxy.skillResetCount)
    else
        self.ui.txtSkillFreeDescTxt.text = MessageMgr:FormatMessageByName("HeroResetWndUI_reset_skill_discount")
        self.ui.txtSkillFreeTxt.text = math.max(((discountTimes + freeTimes) - ClientProxy.skillResetCount), 0)
    end
    local isUseDiscount = ClientProxy.skillResetCount < (freeTimes + discountTimes)
    self.ui.panelSkillFreeRTrans.gameObject:SetActive((not isNewPlayer and isUseDiscount))
    self.ui.panelSwitchRTrans.gameObject:SetActive(false)
    self:TryRefreshGvgCost()
end
HeroResetWndUI.TryRefreshGvgCost = function(self)
    if not GVGHelper:IsInGVGMode() then
        return
    end
    self.ui.panelSwitchRTrans.gameObject:SetActive(false)
    self.ui.panelResetDescRTrans.gameObject:SetActive(false)
    self.ui.panelSkillDescRTrans.gameObject:SetActive(false)
    self.ui.panelSwitchAllRTrans.gameObject:SetActive(false)
end
HeroResetWndUI.OnHide = function(self)
    if self.closeCallback then
        self.closeCallback(self.resetFields)
    end
end
HeroResetWndUI.OnImgBgBtnClick = function(self)
    self:Hide()
end
HeroResetWndUI.OnBtnReturnBtnClick = function(self)
    self:Hide()
end
HeroResetWndUI.OnBtnRuleBtnClick = function(self)
    UIMgr:ShowUI("TipsUI", function(ui)
        local tipsData = { tipsType = CommonConst.TipsType.CommonInfo, commonInfo = { title = "", desc = MessageMgr:FormatMessageByName("HeroResetWndUI_rule_tips") } }
        ui:InitTips(tipsData, self.ui.btnRuleBtn.transform)
    end)
end
HeroResetWndUI.OnBtnBeforeWarbookBtnClick = function(self, i)
    local warbooks = ClientProxy:GetHeroWarbook(self.hero:GetHeroId(), 1)
    if not warbooks or #warbooks == 0 then
        MessageMgr:ShowMessageByName("WarBookUI_not_learn_yet")
    else
        UIMgr:ShowUI("WarBookMainPreviewUI", function(wbu)
            wbu:SetPreviewData(bookList)
        end)
        local bookList = { isUsing = false, idList = warbooks }
        return
    end
end
HeroResetWndUI.OnBtnAfterWarbookBtnClick = function(self, i)
    MessageMgr:ShowMessageByName("HeroResetWndUI_warbook_reset_prompt")
end
HeroResetWndUI.OnToggleSkillTickTogChange = function(self, isOn)
    self.resetFields.selfSkill = isOn
    self:RefreshResetCostUI()
end
HeroResetWndUI.OnToggleWarbookTickTogChange = function(self, isOn)
    self.resetFields.warbook = isOn
    self:RefreshResetCostUI()
end
HeroResetWndUI.OnToggleArmyTickTogChange = function(self, isOn)
    self.resetFields.armsAdvanced = isOn
    self:RefreshResetCostUI()
end
HeroResetWndUI.OnToggleRelationTickTogChange = function(self, isOn)
    self.resetFields.knotFate = isOn
    self:RefreshResetCostUI()
end
HeroResetWndUI.OnToggleCampTickTogChange = function(self, isOn)
    self.resetFields.groupSwitch = isOn
    self:RefreshResetCostUI()
end
HeroResetWndUI.OnBtnFreeYellowBtnClick = function(self)
    if not self.resetFields.selfSkill and not self.resetFields.warbook and not self.resetFields.armsAdvanced and not self.resetFields.knotFate and not self.resetFields.groupSwitch then
        MessageMgr:ShowMessageByName("HeroResetWndUI_not_needs_reset_not_selected")
        return
    end
    local skillTab = self.hero:GetClientSkillList()
    local skill = (skillTab and skillTab[1])
    if not self.resetFields.selfSkill or not skill then
        return
    end
    ClientProxy:RPCHeroResetSkillAndUninstallSkillAndEquips(self.hero:GetID(), skill:GetLevel(), false)
end
HeroResetWndUI.OnBtnSecondYellowBtnClick = function(self)
    if not self.resetFields.selfSkill and not self.resetFields.warbook and not self.resetFields.armsAdvanced and not self.resetFields.knotFate and not self.resetFields.groupSwitch then
        MessageMgr:ShowMessageByName("HeroResetWndUI_not_needs_reset_not_selected")
        return
    end
    local team = ClientProxy:GetArmyTeamByHeroUniqueID(self.hero:GetID())
    if self.resetFields.warbook or self.resetFields.armsAdvanced or self.resetFields.knotFate or self.resetFields.groupSwitch then
        if team then
            local code = ErrorCodeHelper:CheckArmyOperate(self, team, CommonConst.ArmyOperateType.HeroReset)
            if code ~= ErrCode.SUCCESS then
                MessageMgr:ShowErrorCode(code)
                return
            end
        end
        self:ResetHeroRPC()
    elseif team then
        local code = ErrorCodeHelper:CheckArmyOperate(self, team, CommonConst.ArmyOperateType.UninstallSkillAndEquip)
        if code ~= ErrCode.SUCCESS then
            MessageMgr:ShowErrorCode(code)
            return
        end
    else
        local costItems = ClientProxy:GetSkillResetCost()
        local costItem = (costItems and costItems[1])
        local skillTab = self.hero:GetClientSkillList()
        local skill = (skillTab and skillTab[1])
        if not skill or not costItem then
            return
        end
        if costItem.id == CommonConst.MoneyType.Gold then
            local selfNum = ClientProxy:GetMoneyById(CommonConst.MoneyType.Gold)
            if selfNum < costItem.count then
                MessageMgr:ShowResourceTipsUI({ [1] = CommonConst.MoneyType.Gold })
                return
            end
        else
            local itemNum = ClientProxy:GetItemNumById(costItem.id)
            if itemNum < costItem.count then
                MessageMgr:ShowErrorCode(ErrCode.ITEM_NOT_ENOUGH)
                return
            end
        end
        ClientProxy:RPCHeroResetSkillAndUninstallSkillAndEquips(self.hero:GetID(), skill:GetLevel(), self.useSkillResetItem)
    end
end
HeroResetWndUI.CheckCanUseItemRecycle = function(self)
    return true
end
HeroResetWndUI.OnBtnSkillResetSwitchBtnClick = function(self)
    self.isUseMoney = not self.isUseMoney
    self:RefreshResetCostUI()
end
HeroResetWndUI.UseHeroResetCoupon = function(self)
    local itemId = ItemIdDefine.HeroResetCoupon
    local selfNum = ClientProxy:GetItemNumById(itemId)
    local costNum = 1
    self.ui.panelResetDescRTrans.gameObject:SetActive(false)
    self.ui.moneyIconImg.sprite = self:LoadAnyUISpriteByPath(Util.GetItemIconPathByID(itemId))
    local costStr = string.format("%s/%s", costNum, selfNum)
    if selfNum < costNum then
        costStr = string.format("<color=#bf0808>%s</color>/%s", costNum, selfNum)
    end
    self.ui.txtSkillResetNumTxt.text = costStr
end
HeroResetWndUI.ResetHeroRPC = function(self)
    if self.isUseMoney then
        local costDatas = Util.Split(game_config_common_config.hero_reset_cost.content, ";")
        local useDiscount = ClientProxy.heroResetUseDiscountCountWeekly < tonumber(costDatas[1])
        local selfNum = ClientProxy:GetMoneyById(CommonConst.MoneyType.Gold)
        local costNum = (useDiscount and tonumber(costDatas[3]) or tonumber(costDatas[4]))
        if selfNum < costNum then
            MessageMgr:ShowResourceTipsUI({ [1] = CommonConst.MoneyType.Gold })
            return
        end
        ClientProxy:SRPC_HeroReset(self.hero:GetID(), useDiscount, self.resetFields)
    else
        ClientProxy:SRPC_HeroReset(self.hero:GetID(), false, self.resetFields, true)
    end
end
return HeroResetWndUI
