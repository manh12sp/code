-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\UI\Control\SkillExchangeWndUI.lua
local SkillExchangeWndBaseUI = require("UI.Control.BaseControl.SkillExchangeWndBaseUI")
local GVGHelper = require("GVG.GVGHelper")
local SkillExchangeWndUI = BaseClass("SkillExchangeWndUI", SkillExchangeWndBaseUI)
SkillExchangeWndUI.OnInit = function(self)
    self.exchangeInfo = nil
    self.resetCost = 0
    self.isSmartMode = false
    self.ui.panelSkillDescRTrans.gameObject:SetActive(true)
    GameEvent:Register(GameEvent.ON_MONEY_CHANGED, self, self.RefreshUI)
    GameEvent:Register(GameEvent.ON_HERO_EXCHANGE_SKILL_SUCCESS, self, self.OnExchangeSuccess)
    self:AddListener(self.ui.smartToggleTog.onValueChanged, self.OnSmartToggleChange)
end
SkillExchangeWndUI.SetData = function(self, exchangeInfo)
    self.exchangeInfo = exchangeInfo
end
SkillExchangeWndUI.OnShow = function(self)
    local isGVG = GVGHelper:IsInGVGMode()
    self.ui.smartToggleTog.gameObject:SetActive(not isGVG)
    if isGVG then
        self.isSmartMode = false
    end
    self.ui.smartToggleTog.isOn = self.isSmartMode
    self:RefreshUI()
end
SkillExchangeWndUI.OnSmartToggleChange = function(self, isOn)
    self.isSmartMode = isOn
    self:RefreshUI()
end
SkillExchangeWndUI.IsDirectExchangeCase = function(self)
    if not self.isSmartMode then
        return true
    end
    local info = self.exchangeInfo
    if info.sourceHeroUniqueID and info.sourceHeroUniqueID == info.heroUniqueID then
        return true
    end
    if info.oldSkillLevel == info.newSkillLevel then
        return true
    end
    return info.oldSkillLevel < info.newSkillLevel
end
SkillExchangeWndUI.RefreshUI = function(self)
    if not self.exchangeInfo then
        return
    end
    local info = self.exchangeInfo
    local oldSkillData = skills_skills[info.oldSkillId]
    local newSkillData = skills_skills[info.newSkillId]
    if not oldSkillData or not newSkillData then
        self:Hide()
        return
    end
    local hero = ClientProxy:GetHeroByUniqueID(info.heroUniqueID)
    if hero then
        self.ui.imgRoundHeadIconImg.sprite = self:LoadAnyUISpriteByPath(Util.GetHeroSpritePathByHeroID(hero:GetHeroId(), CommonConst.HeroTextureType.HeadIconRound))
        self.ui.txtHeroTxt.text = hero:GetHeroName()
    end
    if self:IsDirectExchangeCase() then
        self:RefreshDirectMode(info, oldSkillData, newSkillData)
    else
        self:RefreshSmartMode(info, oldSkillData, newSkillData)
    end
end
SkillExchangeWndUI.RefreshDirectMode = function(self, info, oldSkillData, newSkillData)
    self.resetCost = 0
    local panel1 = self.ui.panelSkillInfo[1]
    panel1.panelSkillRTrans.gameObject:SetActive(true)
    panel1.skillBeforeNameTxt.text = HeroAndSkillHelper:FormatColorNameBySkillId(info.oldSkillId)
    panel1.skillBeforeLvlTxt.text = tostring(info.oldSkillLevel)
    panel1.skillAfterNameTxt.text = HeroAndSkillHelper:FormatColorNameBySkillId(info.oldSkillId)
    panel1.skillAfterLvlTxt.text = tostring(info.oldSkillLevel)
    panel1.skillCostNumTxt.gameObject:SetActive(false)
    panel1.txtFreeTxt.gameObject:SetActive(false)
    local panel2 = self.ui.panelSkillInfo[2]
    panel2.panelSkillRTrans.gameObject:SetActive(true)
    panel2.skillBeforeNameTxt.text = HeroAndSkillHelper:FormatColorNameBySkillId(info.newSkillId)
    panel2.skillBeforeLvlTxt.text = tostring(info.newSkillLevel)
    panel2.skillAfterNameTxt.text = HeroAndSkillHelper:FormatColorNameBySkillId(info.newSkillId)
    panel2.skillAfterLvlTxt.text = tostring(info.newSkillLevel)
    panel2.skillCostNumTxt.gameObject:SetActive(false)
    panel2.txtFreeTxt.gameObject:SetActive(false)
    self.ui.panelCostRTrans.gameObject:SetActive(false)
    self.ui.txtS2Txt.text = MessageMgr:FormatMessageByName("SkillExchangeWndUI_direct_exchange_desc")
    self.ui.panelSwitchAllRTrans.gameObject:SetActive(false)
    self.ui.panelResetDescRTrans.gameObject:SetActive(false)
    self.ui.panelNewPlayerRTrans.gameObject:SetActive(false)
    self.ui.panelSkillFreeRTrans.gameObject:SetActive(false)
end
SkillExchangeWndUI.RefreshSmartMode = function(self, info, oldSkillData, newSkillData)
    local oldAddup = (skill_quality_expDic_ex_addup[oldSkillData.quality] or {})
    local newAddup = (skill_quality_expDic_ex_addup[newSkillData.quality] or {})
    local isHeroToHero = info.sourceHeroUniqueID ~= nil
    local totalCopper = (oldAddup[info.oldSkillLevel] or 0)
    local remainCopper = totalCopper
    local bTargetLevel = info.oldSkillLevel
    local bNeedCopper = ((newAddup[bTargetLevel] or 0) - (newAddup[info.newSkillLevel] or 0))
    local bDestLevel = bTargetLevel
    if bNeedCopper <= remainCopper then
        remainCopper = (remainCopper - bNeedCopper)
    else
        local baseCopper = (newAddup[info.newSkillLevel] or 0)
        bDestLevel = info.newSkillLevel
        for i_16 = bTargetLevel, (info.newSkillLevel + 1), -1 do
            local needCopper = ((newAddup[i_16] or 0) - baseCopper)
            if needCopper <= remainCopper then
                bDestLevel = i_16
                remainCopper = (remainCopper - needCopper)
                break
            end
        end
    end
    local aTargetLevel = 1
    local aDestLevel = 1
    if isHeroToHero then
        aTargetLevel = info.newSkillLevel
        local aNeedCopper = (oldAddup[aTargetLevel] or 0)
        if aNeedCopper <= remainCopper then
            aDestLevel = aTargetLevel
            remainCopper = (remainCopper - aNeedCopper)
        else
            aDestLevel = 1
            for i_18 = aTargetLevel, 2, -1 do
                local needCopper = (oldAddup[i_18] or 0)
                if needCopper <= remainCopper then
                    aDestLevel = i_18
                    remainCopper = (remainCopper - needCopper)
                    break
                end
            end
        end
    end
    local returnCopper = remainCopper
    local panel1 = self.ui.panelSkillInfo[1]
    panel1.panelSkillRTrans.gameObject:SetActive(true)
    panel1.skillBeforeNameTxt.text = HeroAndSkillHelper:FormatColorNameBySkillId(info.oldSkillId)
    panel1.skillBeforeLvlTxt.text = tostring(info.oldSkillLevel)
    panel1.skillAfterNameTxt.text = HeroAndSkillHelper:FormatColorNameBySkillId(info.oldSkillId)
    if isHeroToHero then
        panel1.skillAfterLvlTxt.text = tostring(aDestLevel)
    else
        panel1.skillAfterLvlTxt.text = "1"
    end
    panel1.levelRTrans.gameObject:SetActive(true)
    local cost = ClientProxy:GetSkillResetCost()
    self.resetCost = (cost[1] and cost[1].count or 0)
    panel1.skillCostNumTxt.gameObject:SetActive(0 < self.resetCost)
    panel1.txtFreeTxt.gameObject:SetActive(self.resetCost == 0)
    if 0 < self.resetCost then
        local moneyNum = ClientProxy:GetMoneyById(Util.GetCurrencyIdByField("gold"))
        if self.resetCost <= moneyNum then
            panel1.skillCostNumTxt.text = string.format("<color=#EFFFFB>%s</color>", self.resetCost)
        else
            panel1.skillCostNumTxt.text = string.format("<color=#E25D52>%s</color>", self.resetCost)
        end
    end
    local panel2 = self.ui.panelSkillInfo[2]
    panel2.panelSkillRTrans.gameObject:SetActive(true)
    panel2.skillBeforeNameTxt.text = HeroAndSkillHelper:FormatColorNameBySkillId(info.newSkillId)
    panel2.skillBeforeLvlTxt.text = tostring(info.newSkillLevel)
    panel2.skillAfterNameTxt.text = HeroAndSkillHelper:FormatColorNameBySkillId(info.newSkillId)
    panel2.skillAfterLvlTxt.text = tostring(bDestLevel)
    panel2.skillCostNumTxt.gameObject:SetActive(false)
    panel2.txtFreeTxt.gameObject:SetActive(false)
    local bNotFull = bDestLevel < bTargetLevel
    local aNotFull = (isHeroToHero and aDestLevel < aTargetLevel)
    local isShowCostTips = false
    if bNotFull or aNotFull then
        self.ui.txtS2Txt.text = MessageMgr:FormatMessageByName("SkillExchangeWndUI_copper_insufficient")
        if 0 < returnCopper then
            isShowCostTips = true
            self.ui.skillCostNumTxt.text = tostring(returnCopper)
        end
    else
        if 0 < returnCopper then
            isShowCostTips = true
            self.ui.skillCostNumTxt.text = tostring(returnCopper)
            self.ui.txtS2Txt.text = MessageMgr:FormatMessageByName("SkillExchangeWndUI_have_copper_loss")
        else
            self.ui.txtS2Txt.text = MessageMgr:FormatMessageByName("SkillExchangeWndUI_no_copper_loss")
        end
    end
    self.ui.panelCostRTrans.gameObject:SetActive(isShowCostTips)
    self.ui.panelSwitchAllRTrans.gameObject:SetActive(true)
    local moneyNum = ClientProxy:GetMoneyById(Util.GetCurrencyIdByField("gold"))
    if self.resetCost <= moneyNum then
        self.ui.txtSkillResetNumTxt.text = string.format("<color=#EFFFFB>%s</color>", self.resetCost)
    else
        self.ui.txtSkillResetNumTxt.text = string.format("<color=#E25D52>%s</color>", self.resetCost)
    end
    self.ui.panelNewPlayerRTrans.gameObject:SetActive(false)
    self.ui.panelSkillFreeRTrans.gameObject:SetActive(false)
    self.ui.panelResetDescRTrans.gameObject:SetActive(false)
    if ClientProxy:IsNewPlayer() then
        self.ui.panelNewPlayerRTrans.gameObject:SetActive(true)
    else
        local freeTimes = tonumber(game_config_common_config.skill_reset_free_times.content)
        local leftFree = math.max(0, (freeTimes - ClientProxy.skillResetCount))
        if 0 < leftFree then
            self.ui.panelSkillFreeRTrans.gameObject:SetActive(true)
            self.ui.txtSkillFreeTxt.text = tostring(leftFree)
        else
            local costTbl = Util.Split(game_config_common_config.skill_reset_gold_cost.content, ";")
            local discountTimes = 0
            for v_29, v_30 in pairs(costTbl) do
                if tonumber(v_30) < tonumber(costTbl[#costTbl]) then
                    discountTimes = (discountTimes + 1)
                end
            end
            local leftDiscount = math.max(0, ((freeTimes + discountTimes) - ClientProxy.skillResetCount))
            self.ui.panelResetDescRTrans.gameObject:SetActive(true)
            self.ui.txtResetDiscountTxt.text = leftDiscount
        end
    end
end
SkillExchangeWndUI.OnReConnect = function(self) end
SkillExchangeWndUI.OnHide = function(self) end
SkillExchangeWndUI.OnUnInit = function(self) end
SkillExchangeWndUI.OnImgBgBtnClick = function(self) end
SkillExchangeWndUI.OnBtnMoreBtnClick = function(self)
    UIMgr:ShowUI("TipsUI", function(cls)
        local tipsData = { tipsType = CommonConst.TipsType.CommonInfo, commonInfo = { title = "", desc = MessageMgr:FormatMessageByName("SkillExchangeWndUI_rule_desc") } }
        cls:InitTips(tipsData, self.ui.btnMoreBtn.transform)
    end)
end
SkillExchangeWndUI.OnBtnSmartRuleBtnClick = function(self)
    UIMgr:ShowUI("TipsUI", function(cls)
        local tipsData = { tipsType = CommonConst.TipsType.CommonInfo, commonInfo = { title = "", desc = MessageMgr:FormatMessageByName("SkillExchangeWndUI_smart_rule_desc") } }
        cls:InitTips(tipsData, self.ui.btnSmartRuleBtn.transform)
    end)
end
SkillExchangeWndUI.OnBtnCloseBtnClick = function(self)
    self:Hide()
end
SkillExchangeWndUI.OnBtnSecondYellowBtnClick = function(self)
    if not self.exchangeInfo then
        return
    end
    if 0 < self.resetCost then
        local moneyNum = ClientProxy:GetMoneyById(Util.GetCurrencyIdByField("gold"))
        if moneyNum < self.resetCost then
            Util.GoldCostProcess(self.resetCost, nil)
            return
        end
    end
    self:DoExchange()
end
SkillExchangeWndUI.DoExchange = function(self)
    if not self.exchangeInfo then
        return
    end
    local info = self.exchangeInfo
    if self.resetCost ~= 0 then
        -- [jmp goto pc_16]
    else
        local isFree = true
    end
    ClientProxy:RPCHeroExchangeSkill(info.heroUniqueID, info.pos, info.newSkillId, self.resetCost, self.resetCost, self.isSmartMode)
end
SkillExchangeWndUI.OnExchangeSuccess = function(self)
    self:Hide()
end
return SkillExchangeWndUI
