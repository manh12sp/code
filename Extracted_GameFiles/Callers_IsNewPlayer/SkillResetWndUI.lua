-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\UI\Control\SkillResetWndUI.lua
local SkillResetWndBaseUI = require("UI.Control.BaseControl.SkillResetWndBaseUI")
local SkillResetWndUI = BaseClass("SkillResetWndUI", SkillResetWndBaseUI)
SkillResetWndUI.OnInit = function(self)
    self.heroUniqueId = nil
    self.skillId = nil
    self.skill = nil
    GameEvent:Register(GameEvent.ON_UPGRADE_SKILL_SUCCESS, self, self.Hide)
    GameEvent:Register(GameEvent.ON_MONEY_CHANGED, self, self.RefreshData)
end
SkillResetWndUI.SetHeroUniqueId = function(self, heroUniqueId, skill)
    self.heroUniqueId = heroUniqueId
    self.skill = skill
end
SkillResetWndUI.SetSkillId = function(self, skillId, skill)
    self.skillId = skillId
    self.skill = skill
end
SkillResetWndUI.OnShow = function(self)
    self:RefreshData()
    self.ui.moneyIcon2Img.sprite = self:LoadAnyUISpriteByPath(Util.GetItemIconPathByID(tonumber(game_config_common_config.hero_reset_item_id.content)))
end
SkillResetWndUI.RefreshData = function(self)
    local cost = ClientProxy:GetSkillResetCost()
    local itemCost = ClientProxy:GetSkillResetCost(true)
    cost = (cost[1] and cost[1].count or 0)
    itemCost = (itemCost[1] and itemCost[1].count or 0)
    local itemId = tonumber(game_config_common_config.skill_reset_item_id.content)
    local itemNum = ClientProxy:GetItemNumById(itemId)
    self.ui.imgBgRTrans.gameObject:SetActive(0 < cost)
    self.ui.txtFreeRTrans.gameObject:SetActive(cost == 0)
    self.ui.txtRemainTxt.gameObject:SetActive(false)
    self.ui.noBtnBtn.gameObject:SetActive(cost == 0 or itemNum == 0)
    self.ui.itemBtnBtn.gameObject:SetActive(0 < cost and 0 < itemNum)
    local freeTimes = tonumber(game_config_common_config.skill_reset_free_times.content)
    if not ClientProxy:IsNewPlayer() then
        if ClientProxy.skillResetCount < freeTimes then
            self.ui.txtRemainTxt.gameObject:SetActive(true)
            local i = { num = (freeTimes - ClientProxy.skillResetCount) }
            self.ui.txtRemainTxt.text = MessageMgr:FormatMessageByName("skill_reset_free_remain_times", i)
        else
            local discountTimes = 0
            local costTbl = Util.Split(game_config_common_config.skill_reset_gold_cost.content, ";")
            for v_11, v_12 in pairs(costTbl) do
                if tonumber(v_12) < tonumber(costTbl[#costTbl]) then
                    discountTimes = (discountTimes + 1)
                end
            end
            if ClientProxy.skillResetCount < (freeTimes + discountTimes) then
                self.ui.txtRemainTxt.gameObject:SetActive(true)
                self.ui.txtRemainTxt.text = MessageMgr:FormatMessageByName("skill_reset_discount_remain_times", { num = ((freeTimes + discountTimes) - ClientProxy.skillResetCount) })
            end
        end
    end
    if 0 < cost then
        local moneyNum = ClientProxy:GetMoneyById(Util.GetCurrencyIdByField("gold"))
        if cost > moneyNum or not (string.format("<color=#EFFFFB>%s</color>", cost)) then
        end
        self.ui.consumecntTxt.text = ClientProxy
    end
    if 0 < cost and 0 < itemNum then
        self.ui.consumecnt2Txt.text = itemCost
        self.ui.txtNumTxt.text = MessageMgr:FormatMessageByName("common_remain_count", { name = item_item[itemId].name, num = itemNum })
    end
end
SkillResetWndUI.OnReConnect = function(self) end
SkillResetWndUI.OnHide = function(self) end
SkillResetWndUI.OnUnInit = function(self) end
SkillResetWndUI.OnImgBgBtnClick = function(self)
    self:Hide()
end
SkillResetWndUI.OnBtnCloseBtnClick = function(self)
    self:Hide()
end
SkillResetWndUI.OnBtnInfoBtnClick = function(self)
    UIMgr:ShowUI("TipsUI", function(cls)
        local tipsData = { tipsType = CommonConst.TipsType.CommonInfo, commonInfo = { title = "", desc = MessageMgr:FormatMessageByName("skill_reset_tip_info") }, tipsDirection = CommonConst.TipsDirection.LeftDown }
        cls:InitTips(tipsData, self.ui.btnInfoBtn.transform)
    end)
end
SkillResetWndUI.OnNoBtnBtnClick = function(self)
    self:Hide()
end
SkillResetWndUI.OnYesBtnBtnClick = function(self)
    local cost = ClientProxy:GetSkillResetCost()
    cost = (cost[1] and cost[1].count or 0)
    local moneyNum = ClientProxy:GetMoneyById(Util.GetCurrencyIdByField("gold"))
    if moneyNum < cost then
        Util.GoldCostProcess(cost, nil)
        return
    end
    if self.heroUniqueId then
        ClientProxy:RPCHeroResetSkill(self.heroUniqueId, self.skill.level, false)
    else
        ClientProxy:RPCResetAvatarSkill(self.skillId, self.skill.level, false)
    end
end
SkillResetWndUI.OnItemBtnBtnClick = function(self)
    if self.heroUniqueId then
        ClientProxy:RPCHeroResetSkill(self.heroUniqueId, self.skill.level, true)
    else
        ClientProxy:RPCResetAvatarSkill(self.skillId, self.skill.level, true)
    end
end
return SkillResetWndUI
