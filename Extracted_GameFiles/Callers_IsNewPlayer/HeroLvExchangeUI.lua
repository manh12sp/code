-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\UI\Control\HeroLvExchangeUI.lua
local HeroLvExchangeBaseUI = require("UI.Control.BaseControl.HeroLvExchangeBaseUI")
local TopBarRenderData = require("UI.RenderData.TopBarRenderData")
local HeroLvExchangeUI = BaseClass("HeroLvExchangeUI", HeroLvExchangeBaseUI)
local HeroAvatarCommonFRenderLData = require("UI.RenderData.HeroAvatarCommonFRenderLData")
local HeroHelper = require("heros.HeroHelper")
local ArmsAdvancedHelper = require("heros.ArmsAdvancedHelper")
local ItemIdDefine = require("Reward.ItemIdDefine")
local GVGHelper = require("GVG.GVGHelper")
local Euler = CS.UnityEngine.Quaternion.Euler
local V2 = CS.UnityEngine.Vector2
HeroLvExchangeUI.OnInit = function(self)
    self.data = nil
    self.exchanging = false
    self.useItem = true
    self.selectedHero = {}
    self.readyReset = {}
    self.resetFields = {}
    self.color = { normal = self.ui.heropits[1].lvContentTxt.color, levelUp = self.ui.heropits[2].lvContentTxt.color, levelDown = self.ui.heropits[1].lvContent2Txt.color }
    self.changedBarAlpha = self.ui.heropits[1].barChangedImg.color.a
    self.targetIndex = 1
    self.baseWidth = self.ui.heropits[1].barImg.transform.rect.width
    local topBarData = TopBarRenderData.New()
    topBarData:FormatEmpty()
    topBarData.title = MessageMgr:FormatMessageByName("topbar_title_HeroLvExchangeUI")
    topBarData.ruleTitle = MessageMgr:FormatMessageByName("hero_reset_tip_title")
    topBarData.ruleContent = MessageMgr:FormatMessageByName("hero_reset_tip_info")
    topBarData.showMoneyList = { "jade", "gold" }
    topBarData.func = function()
        self:Hide()
    end
    self.ui.topBarSRender:SetMoneyRTransActive(true)
    self.ui.topBarSRender:SetData(topBarData)
    self:InitListener()
end
HeroLvExchangeUI.OnShow = function(self)
    local renderData = { FilterHero = Util.BindSelf(self, self.FilterHero), OnBtnAllBtnClick = Util.BindSelf(self, self.OnBtnAllBtnClick), OnBgBtnClick = Util.BindSelf(self, self.OnBgBtnClick) }
    self.ui.HeroScreenRenderSRender:SetData(renderData)
    local ret, cost = HeroHelper:GetHeroExchangeCost(1, ClientProxy, false)
    cost = (cost[1] and cost[1].count or 0)
    if ret == CommonConst.HeroLvExchangeCostType.Money and ClientProxy:GetMoneyById(CommonConst.MoneyType.Gold) < cost then
        self.useItem = true
    end
    self:Refresh()
end
HeroLvExchangeUI.EnterTopUI = function(self)
    HeroLvExchangeUI.super.EnterTopUI(self)
    self:Refresh()
end
HeroLvExchangeUI.OnHide = function(self) end
HeroLvExchangeUI.OnUnInit = function(self)
    self.readyReset = nil
    self.resetFields = nil
    self.selectedHero = nil
    self.msgBoxUIUniqueId = nil
    self.exchanging = false
end
HeroLvExchangeUI.GetCurrentCostInfo = function(self, useItem, selectedHero, readyReset, resetFieldsMap)
    if useItem == nil then
        useItem = self.useItem
    end
    selectedHero = (selectedHero or self.selectedHero)
    readyReset = (readyReset or self.readyReset)
    resetFieldsMap = (resetFieldsMap or self.resetFields)
    local ret, exchangeCost = HeroHelper:GetHeroExchangeCost(1, ClientProxy, useItem)
    exchangeCost = (exchangeCost[1] and exchangeCost[1].count or 0)
    local resetCost = 0
    local restItemCost = 0
    local resetItemNum = ClientProxy:GetItemNumById(ItemIdDefine.HeroResetCoupon)
    local resetDiscountUsingNumber = ClientProxy.heroResetUseDiscountCountWeekly
    local resetCostDatas = Util.Split(game_config_common_config.hero_reset_cost.content, ";")
    local resetDiscountCount = tonumber(resetCostDatas[1])
    local resetDiscountCost = tonumber(resetCostDatas[3])
    local resetAllCost = tonumber(resetCostDatas[4])
    for i_18 = 1, 2 do
        if readyReset[i_18] and selectedHero[i_18] then
            if not resetFieldsMap[i_18] then
            end
            local resetFields = { selfSkill = ClientProxy:IsHeroSkillCanReset(selectedHero[i_18]), warbook = ClientProxy:IsHeroWarBookCanReset(selectedHero[i_18]), armsAdvanced = ClientProxy:IsHeroWarArmyAdvancedCanReset(selectedHero[i_18]), knotFate = ClientProxy:IsHeroKnotFateCanReset(selectedHero[i_18]), groupSwitch = ClientProxy:IsHeroGroupSwitchCanReset(selectedHero[i_18]) }
            if resetFields.warbook or resetFields.armsAdvanced or resetFields.knotFate or resetFields.groupSwitch then
                if 0 < resetItemNum then
                    resetItemNum = (resetItemNum - 1)
                    restItemCost = (restItemCost + 1)
                elseif resetDiscountUsingNumber < resetDiscountCount then
                    -- [if resetDiscountCost then goto pc_120 end]
                else
                    resetCost = (resetCost + resetAllCost)
                    resetDiscountUsingNumber = (resetDiscountUsingNumber + 1)
                end
            end
        end
    end
    local _tbl_1 = { exchangeRet = ret, exchangeCost = exchangeCost, resetGoldCost = resetCost, resetItemCost = restItemCost }
    if ret == CommonConst.HeroLvExchangeCostType.Money then
        -- [unhandled ISTC A=16 B=0 C=6 D=6]
    else
    end
    _tbl_1.totalGoldCost = (CommonConst.HeroLvExchangeCostType.Money + resetCost)
    return _tbl_1
end
HeroLvExchangeUI.RefreshCountTxtAndCost = function(self)
    local itemNum = ClientProxy:GetItemNumById(tonumber(game_config_common_config.hero_reset_item_id.content))
    local goldNum = ClientProxy:GetMoneyById(CommonConst.MoneyType.Gold)
    local canUseGold = HeroHelper:GetHeroExchangeCost(1, ClientProxy, false) == CommonConst.HeroLvExchangeCostType.Money
    if canUseGold and itemNum == 0 then
        self.useItem = false
    end
    local costInfo = self:GetCurrentCostInfo()
    local ret = costInfo.exchangeRet
    local cost = costInfo.exchangeCost
    local resetCost = costInfo.resetGoldCost
    local restItemCost = costInfo.resetItemCost
    self.ui.txtRemainTxt.gameObject:SetActive(true)
    local colorLimit = tonumber(game_config_common_config.hero_reset_notice_num.content)
    if ClientProxy:IsNewPlayer() then
        self.ui.txtRemainTxt.text = MessageMgr:FormatMessageByName("hero_lv_exchange_new_player_free")
    else
        if ret == CommonConst.HeroLvExchangeCostType.Free then
            local freeCount = HeroHelper:GetHeroExchangeFreeCount(ClientProxy)
            local remain = math.max(0, (freeCount - ClientProxy.heroLvExchangeFreeCount))
            self.ui.txtRemainTxt.text = MessageMgr:FormatMessageByName("hero_lv_exchange_free_remain_times", { num = (remain <= colorLimit and "<color=#EB574F>" .. remain .. "</color>" or "<color=#E5E5E5>" .. remain .. "</color>") })
        else
            local costList = Util.split2(game_config_common_config.hero_reset_gold_cost.content, ";")
            local remain = math.max(0, ((#costList - 1) - ClientProxy.heroLvExchangeUseMoneyCount))
            self.ui.txtRemainTxt.gameObject:SetActive(0 < remain)
            if 0 < remain then
                if remain <= colorLimit then
                    remain = "<color=#EB574F>" .. remain .. "</color>"
                else
                    remain = "<color=#E5E5E5>" .. remain .. "</color>"
                end
                self.ui.txtRemainTxt.text = MessageMgr:FormatMessageByName("hero_lv_exchange_discount_remain_times", { num = remain })
            end
        end
    end
    self.ui.panelCostRTrans.gameObject:SetActive(CommonConst.HeroLvExchangeCostType.Free < ret)
    UIUtil:SetButtonGray(self.ui.exchangeBtnBtn, false)
    self.ui.jiaohuan_02RTrans.gameObject:SetActive(true)
    if self.useItem or 0 >= itemNum then
        if self.useItem then
            -- [jmp goto pc_209]
        end
    else
    end
    self.ui.btnCostchangeBtn.gameObject:SetActive(self.useItem)
    if CommonConst.HeroLvExchangeCostType.Free < ret then
        if self.useItem then
            self.ui.txtCostTxt.text = MessageMgr:FormatMessageByName("hero_lv_exchange_cost_only_exchange")
            self.ui.imgIcon5Img.sprite = self:LoadAnyUISpriteByPath(Util.GetItemIconPathByID(tonumber(game_config_common_config.hero_reset_item_id.content)))
            self.ui.txtNum5Txt.text = MessageMgr:FormatMessageByName("hero_lv_exchange_cost_with_item", { cost = cost, curGold = itemNum })
            self.ui.imgIcon5_itemRTrans.gameObject:SetActive(false)
            self.ui.txtNum5_itemRTrans.gameObject:SetActive(false)
        else
            if 0 < resetCost or 0 < restItemCost then
                self.ui.txtCostTxt.text = MessageMgr:FormatMessageByName("hero_lv_exchange_cost_with_reset")
            else
                self.ui.txtCostTxt.text = MessageMgr:FormatMessageByName("hero_lv_exchange_cost_only_exchange")
                self.ui.imgIcon5_itemRTrans.gameObject:SetActive(false)
                self.ui.txtNum5_itemRTrans.gameObject:SetActive(false)
            end
            self.ui.imgIcon5Img.sprite = self:LoadAnyUISpriteByPath(Util.GetMoneyIconPathById(CommonConst.MoneyType.Gold))
            self.ui.txtNum5Txt.text = MessageMgr:FormatMessageByName("hero_lv_exchange_cost_with_gold", { cost = (cost + resetCost) })
            if 0 < restItemCost then
                self.ui.imgIcon5_itemRTrans.gameObject:SetActive(true)
                self.ui.txtNum5_itemRTrans.gameObject:SetActive(true)
                self.ui.imgIcon5_itemImg.sprite = self:LoadAnyUISpriteByPath(Util.GetItemIconPathByID(ItemIdDefine.HeroResetCoupon))
                self.ui.txtNum5_itemTxt.text = string.format("%d/%d", restItemCost, ClientProxy:GetItemNumById(ItemIdDefine.HeroResetCoupon))
            else
                self.ui.imgIcon5_itemRTrans.gameObject:SetActive(false)
                self.ui.txtNum5_itemRTrans.gameObject:SetActive(false)
            end
            resetCost = 0
            restItemCost = 0
        end
    end
    if not self.ui.panelCostRTrans.gameObject.activeSelf then
        self.ui.panelResetCostRTrans.gameObject:SetActive(false)
        self.ui.panelCostRTrans.gameObject:SetActive(0 < resetCost or 0 < restItemCost)
        self.ui.imgIcon5RTrans.gameObject:SetActive(0 < resetCost)
        self.ui.txtNum5RTrans.gameObject:SetActive(0 < resetCost)
        if 0 < resetCost then
            self.ui.imgIcon5Img.sprite = self:LoadAnyUISpriteByPath(Util.GetMoneyIconPathById(CommonConst.MoneyType.Gold))
            self.ui.txtCostTxt.text = MessageMgr:FormatMessageByName("hero_lv_exchange_cost_only_reset")
            if resetCost <= goldNum then
                -- [unhandled ISTC A=11 B=0 C=7 D=7]
            else
            end
            self.ui.txtNum5Txt.text = MessageMgr:FormatMessageByName("hero_lv_exchange_cost_only_reset")
        end
        self.ui.imgIcon5_itemRTrans.gameObject:SetActive(0 < restItemCost)
        self.ui.txtNum5_itemRTrans.gameObject:SetActive(0 < restItemCost)
        if 0 < restItemCost then
            self.ui.imgIcon5_itemImg.sprite = self:LoadAnyUISpriteByPath(Util.GetItemIconPathByID(ItemIdDefine.HeroResetCoupon))
            self.ui.txtNum5_itemTxt.text = string.format("%d/%d", restItemCost, ClientProxy:GetItemNumById(ItemIdDefine.HeroResetCoupon))
        end
        self.ui.btnCostchangeBtn.gameObject:SetActive(false)
    else
        self.ui.panelResetCostRTrans.gameObject:SetActive(0 < resetCost or 0 < restItemCost)
        self.ui.imgIcon6RTrans.gameObject:SetActive(0 < resetCost)
        self.ui.txtResetNumRTrans.gameObject:SetActive(0 < resetCost)
        if 0 < resetCost then
            self.ui.imgIcon6Img.sprite = self:LoadAnyUISpriteByPath(Util.GetMoneyIconPathById(CommonConst.MoneyType.Gold))
            if resetCost <= goldNum then
                -- [unhandled ISTC A=11 B=0 C=7 D=7]
            else
            end
            self.ui.txtResetNumTxt.text = self:LoadAnyUISpriteByPath(Util.GetMoneyIconPathById(CommonConst.MoneyType.Gold))
        end
        self.ui.imgIcon7RTrans.gameObject:SetActive(0 < restItemCost)
        self.ui.txtResetNum2RTrans.gameObject:SetActive(0 < restItemCost)
        if 0 < restItemCost then
            self.ui.imgIcon7Img.sprite = self:LoadAnyUISpriteByPath(Util.GetItemIconPathByID(ItemIdDefine.HeroResetCoupon))
            self.ui.txtResetNum2Txt.text = string.format("%d/%d", restItemCost, ClientProxy:GetItemNumById(ItemIdDefine.HeroResetCoupon))
        end
    end
end
HeroLvExchangeUI.Refresh = function(self)
    self:FilterHero()
    self:RefreshCountTxtAndCost()
    self:RefreshHeroInfo()
    self:RefreshSelect()
end
HeroLvExchangeUI.InitListener = function(self)
    for i_4 = 1, #self.ui.heropits do
        self:AddListener(self.ui.heropits[i_4].dragItemDItem.onDropDown, function(_, dragItem, overItem, overContainer)
            UIAudio:PlayAudioOnce(AudioConst.UI_Array_On)
            self:OnPitItemDropDown(i, dragItem, overItem, overContainer)
        end)
        self:AddListener(self.ui.heropits[i_4].containerDContain.onEnterMatch, function()
            self:OnContainerEnterMatch(i)
        end)
        self:AddListener(self.ui.heropits[i_4].containerDContain.onExitMatch, function()
            self:OnContainerExitMatch(i)
        end)
        self.ui.heropits[i_4].dragItemDItem:SetData({ itemType = "PitHero", itemIdx = i_4 })
        self.ui.heropits[i_4].containerDContain:SetData({ containerType = "PitContainer", containerIdx = i_4 })
    end
    self.ui.bottomBarDContain:SetData({ containerType = "SelectContainer" })
    GameEvent:Register(GameEvent.ON_HERO_LV_EXCHANGE_COUNT_CHANGED, self, self.RefreshCountTxtAndCost)
    GameEvent:Register(GameEvent.HERO_LV_EXCHANGE_SUCCESS, self, self.OnHeroLvExchangedSuccess)
    GameEvent:Register(GameEvent.ON_MONEY_CHANGED, self, self.RefreshCountTxtAndCost)
    GameEvent:Register(GameEvent.ON_ITEM_CHANGED, self, self.RefreshCountTxtAndCost)
    GameEvent:Register(GameEvent.ON_GET_HERO_WARBOOK_REBUILD, self, self.CheckWithOpenResetUI)
end
HeroLvExchangeUI.OnContainerEnterMatch = function(self, index)
    self.ui.heropits[index].imgMatchRTrans.gameObject:SetActive(true)
    self.ui.heropits[index].TeamInfoUI_daishangzhenRTrans.gameObject:SetActive(false)
end
HeroLvExchangeUI.OnContainerExitMatch = function(self, index)
    if not self.ui.heropits[index].dragItemDItem:GetData().hero then
        self.ui.heropits[index].TeamInfoUI_daishangzhenRTrans.gameObject:SetActive(true)
    end
    self.ui.heropits[index].imgMatchRTrans.gameObject:SetActive(false)
end
HeroLvExchangeUI.OnBtnAddHeroBtnClick = function(self, i)
    self.targetIndex = i
    self:RefreshSelect()
end
HeroLvExchangeUI.OnBtnHeroOutBtnClick = function(self, i)
    self:PitHeroOut(i)
end
HeroLvExchangeUI.OnFilterBtnBtnClick = function(self)
    self.ui.HeroScreenRenderSRender.uiObj:SetActive(true)
end
HeroLvExchangeUI.OnBgBtnClick = function(self)
    self.ui.HeroScreenRenderSRender.uiObj:SetActive(false)
end
HeroLvExchangeUI.OnBtnAllBtnClick = function(self)
    self:FilterHero()
end
HeroLvExchangeUI.SetLeftHero = function(self, hero)
    self:Refresh()
    self:PitHeroIn(1, hero)
end
HeroLvExchangeUI.FilterHero = function(self)
    self.data = {}
    local renderData = {}
    local heros = Util.SortHeroTable(ClientProxy:GetAllLegalHero(true))
    for v_6, v_7 in ipairs(heros) do
        if self:CheckFlagInHero(v_7) then
            local data = { hero = v_7, isSelected = self:IsHeroSelected(v_7), OnDragItemDropDown = Util.BindSelf(self, self.OnDragItemDropDown), clickCallback = Util.BindSelf(self, self.OnClickRender), callback = Util.BindSelf(self, self.OnClickRenderCallback) }
            table.insert(renderData, data)
        end
    end
    self.data = renderData
    self.ui.heroScrollListCList:SetData(renderData)
end
HeroLvExchangeUI.IsHeroSelected = function(self, hero)
    for v_5, v_6 in pairs(self.selectedHero) do
        if v_6:GetID() == hero:GetID() then
            return true
        end
    end
    return false
end
HeroLvExchangeUI.OnPitItemDropDown = function(self, index, dragItem, overItem, overContainer)
    dragItem.uiObj.transform:SetSiblingIndex(1)
    if overItem and overItem:GetData().itemType == "PitHero" then
        local hero = overItem:GetData().hero
        local dragHero = dragItem:GetData().hero
        local dragIdx = dragItem:GetData().itemIdx
        local overIdx = overItem:GetData().itemIdx
        if hero then
            self:PitHeroOut(overIdx)
            self:PitHeroIn(dragIdx, hero)
        else
            self:PitHeroOut(dragIdx)
        end
        self:PitHeroIn(overIdx, dragHero)
    elseif overContainer and overContainer:GetData().containerType == "PitContainer" then
        local hero = dragItem:GetData().hero
        local overContainerIdx = overContainer:GetData().containerIdx
        if dragItem:GetData().itemIdx ~= overContainerIdx then
            self:PitHeroOut(dragItem:GetData().itemIdx)
        end
        self:PitHeroIn(overContainerIdx, hero)
    elseif overContainer and overContainer:GetData().containerType == "SelectContainer" then
        local dragIdx = dragItem:GetData().itemIdx
        self:PitHeroOut(dragIdx)
    else
        self:SetPitHeroActive(dragItem:GetData().itemIdx, true)
    end
end
HeroLvExchangeUI.OnDragItemDropDown = function(self, dragItem, overItem, overContainer)
    if dragItem and dragItem:GetData().isSelected then
        MessageMgr:ShowMessageByName("HeroLvExchangeUI_is_selected")
        return
    end
    UIAudio:PlayAudioOnce(AudioConst.UI_Array_On)
    if overItem and overItem:GetData().itemType == "PitHero" then
        local hero = dragItem:GetData().hero
        if overItem:GetData().hero then
            self:PitHeroOut(overItem:GetData().itemIdx)
        end
        self:PitHeroIn(overItem:GetData().itemIdx, hero)
    elseif overContainer and overContainer:GetData().containerType == "PitContainer" then
        self:PitHeroIn(overContainer:GetData().containerIdx, dragItem:GetData().hero)
    end
end
HeroLvExchangeUI.PitHeroOut = function(self, idx)
    self:SetPitHeroActive(idx, false)
    self:SelectHero(self.ui.heropits[idx].dragItemDItem:GetData().hero, false)
    self.ui.heropits[idx].dragItemDItem:GetData().hero = nil
    self.selectedHero[idx] = nil
    self.readyReset[idx] = nil
    self.resetFields[idx] = nil
    self:RefreshCountTxtAndCost()
    self:RefreshHeroInfo()
    self.targetIndex = idx
    self:RefreshSelect()
end
HeroLvExchangeUI.PitHeroIn = function(self, idx, hero)
    if (idx == 1 or self.selectedHero[2]) and idx == 2 and self.selectedHero[1] then
        local armyTeam = ClientProxy:GetArmyTeamByHeroUniqueID(hero:GetID())
        local otherHero = self.selectedHero[(idx == 1 and 2 or 1)]
        local otherArmyTeam = ClientProxy:GetArmyTeamByHeroUniqueID(otherHero:GetID())
        if armyTeam ~= otherArmyTeam then
            if armyTeam and HeroHelper:CheckTeamAndHeroMutuallyExclusiveAndShowBox(armyTeam:GetNumber(), otherHero:GetHeroId(), hero:GetIndex()) then
                return
            end
            if otherArmyTeam and HeroHelper:CheckTeamAndHeroMutuallyExclusiveAndShowBox(otherArmyTeam:GetNumber(), hero:GetHeroId(), otherHero:GetIndex()) then
                return
            end
        end
    end
    local renderData = HeroAvatarCommonFRenderLData.New()
    renderData:FormatByHeroObj(hero)
    self.ui.heropits[idx].HeroAvatarFRenderLSRender:SetData(renderData)
    self:SetPitHeroActive(idx, true)
    self.ui.heropits[idx].dragItemDItem:GetData().hero = hero
    if self.selectedHero[idx] then
        local oldHero = self.selectedHero[idx]
        self:SelectHero(oldHero, false)
    end
    self:SelectHero(hero, true)
    self.selectedHero[idx] = hero
    self.readyReset[idx] = nil
    self.resetFields[idx] = nil
    self:RefreshCountTxtAndCost()
    self:RefreshHeroInfo()
    self:RefreshSelect()
end
HeroLvExchangeUI.RefreshSelect = function(self)
    local validIndex = function()
        if self.targetIndex and not self.selectedHero[self.targetIndex] then
            return self.targetIndex
        end
        if self.selectedHero[1] and self.selectedHero[2] then
            return nil
        else
            if self.selectedHero[1] then
                return 2
            else
                return 1
            end
        end
    end
    self.targetIndex = validIndex()
    for i_5 = 1, 2 do
        self.ui.heropits[i_5].imgMatchRTrans.gameObject:SetActive((self.targetIndex == i_5 and not isFull))
    end
end
HeroLvExchangeUI.ClearSelectedHero = function(self)
    for i_4 = 1, 2 do
        local hero = self.selectedHero[i_4]
        if hero then
            self:PitHeroOut(i_4)
        end
    end
end
HeroLvExchangeUI.IsExchangeFull = function(self)
    return self.selectedHero and table.Length(self.selectedHero) == 2
end
HeroLvExchangeUI.RefreshHeroInfo = function(self)
    self.isMinEnergy = false
    if self:IsExchangeFull() then
        self.ui.panelExchangeRTrans.gameObject:SetActive(true)
        GameEvent:Fire(GameEvent.GUIDE_RECEIVE_EVENT, "ExchangeFull")
    else
        if ClientProxy:IsNewPlayer() then
            self.ui.txtInfo1Txt.text = MessageMgr:FormatMessageByName("hero_level_exchange_tips_1")
        else
            self.ui.txtInfo1Txt.text = MessageMgr:FormatMessageByName("hero_level_exchange_tips_3")
        end
        self.ui.txtInfo2Txt.text = MessageMgr:FormatMessageByName("hero_level_exchange_tips_2")
        self.ui.txtInfoRTrans.gameObject:SetActive(true)
        self.ui.panelExchangeRTrans.gameObject:SetActive(false)
    end
    for i_4 = 1, 2 do
        local hero = self.selectedHero[i_4]
        local otherIdx = ((i_4 % 2) + 1)
        local otherHero = self.selectedHero[otherIdx]
        if hero then
            local pit = self.ui.heropits[i_4]
            local renderData = HeroAvatarCommonFRenderLData.New()
            renderData:FormatByHeroObj(hero)
            pit.HeroAvatarFRenderLSRender:SetData(renderData)
            pit.txtEnergy1Txt.text = hero:GetEnergy()
            pit.txtLv1Txt.text = hero:GetLevel()
            if otherHero then
                pit.imgEnergyArrowImg.gameObject:SetActive(true)
                pit.txtEnergy2Txt.gameObject:SetActive(true)
                pit.imgLvArrowImg.gameObject:SetActive(true)
                pit.iconLowRTrans.gameObject:SetActive(true)
                pit.imgDiwenImg.gameObject:SetActive(true)
                pit.txtLv2Txt.gameObject:SetActive(true)
                local endHeroEnergy, endOtherHeroEnergy, isMinEnergy = ClientProxy:GetExchangedHeroEnergy(hero:GetLevel(), hero:GetEnergy(), otherHero:GetLevel(), otherHero:GetEnergy())
                self.isMinEnergy = isMinEnergy
                local targetEnergy = endHeroEnergy
                pit.txtEnergy2Txt.text = targetEnergy
                pit.txtLv2Txt.text = otherHero:GetLevel()
                pit.lvContentTxt.text = otherHero:GetLevel()
                pit.lvContent2Txt.text = otherHero:GetLevel()
                if self:IsHeroLevelMax(otherHero) then
                    pit.lvProgressTxt.text = "0/0"
                else
                    pit.lvProgressTxt.text = otherHero:GetExp() .. "/" .. otherHero:GetMaxExp()
                end
                local isLevelUp = false
                if hero:GetLevel() < otherHero:GetLevel() then
                    isLevelUp = true
                else
                    if hero:GetLevel() == otherHero:GetLevel() and hero:GetExp() < otherHero:GetExp() then
                        isLevelUp = true
                    else
                        if hero:GetLevel() == otherHero:GetLevel() and hero:GetExp() == otherHero:GetExp() then
                            isLevelUp = nil
                        end
                    end
                end
                LogMgr:print_r("RefreshHeroInfo idx:%s otherIdx:%s isLevelUp:%s", i_4, otherIdx, isLevelUp)
                local color = self.color.normal
                if isLevelUp ~= nil then
                    if isLevelUp then
                        color = self.color.levelUp
                        pit.iconLowImg.sprite = self:LoadAnyUISprite("common_icon_shengji2")
                        pit.imgDiwenImg.sprite = self:LoadAnyUISprite("hero_exchange_up")
                    else
                        color = self.color.levelDown
                        pit.iconLowImg.sprite = self:LoadAnyUISprite("common_icon_jiangji2")
                        pit.imgDiwenImg.sprite = self:LoadAnyUISprite("hero_exchange_down")
                    end
                    pit.iconLowRTrans.gameObject:SetActive(true)
                else
                    pit.iconLowRTrans.gameObject:SetActive(false)
                    pit.imgDiwenImg.sprite = self:LoadAnyUISprite("hero_exchange_equal")
                end
                pit.lvContentTxt.color = color
                pit.lvContent2Txt.color = color
                if targetEnergy < hero:GetEnergy() then
                    pit.txtEnergy2Txt.color = self.color.levelDown
                else
                    if hero:GetEnergy() < targetEnergy then
                        pit.txtEnergy2Txt.color = self.color.levelUp
                    else
                        pit.txtEnergy2Txt.color = self.color.normal
                    end
                end
                pit.txtLv2Txt.color = color
                pit.barImg.color = self.color.levelUp
                local redColor = self.color.levelDown
                pit.barChangedImg.color = CSU.Color(redColor.r, redColor.g, redColor.b, self.changedBarAlpha)
                local width = ((hero:GetExp() / hero:GetMaxExp()) * self.baseWidth)
                local otherWidth = ((otherHero:GetExp() / otherHero:GetMaxExp()) * self.baseWidth)
                local height = pit.barChangedImg.transform.rect.height
                LogMgr:print_r("RefreshHeroInfo width:%s otherWidth:%s", width, otherWidth)
                if hero:GetExp() < otherHero:GetExp() then
                    isLevelUp = true
                else
                    if otherHero:GetExp() < hero:GetExp() then
                        isLevelUp = false
                    else
                        isLevelUp = nil
                    end
                end
                if isLevelUp ~= nil then
                    if isLevelUp then
                        pit.barChangedImg.transform.sizeDelta = V2(math.min(width, otherWidth), height)
                        pit.barImg.transform.sizeDelta = V2(math.max(width, otherWidth), height)
                    else
                        pit.barChangedImg.transform.sizeDelta = V2(math.max(width, otherWidth), height)
                        pit.barImg.transform.sizeDelta = V2(math.min(width, otherWidth), height)
                    end
                else
                    pit.barChangedImg.transform.sizeDelta = V2(math.max(width, otherWidth), height)
                    pit.barImg.transform.sizeDelta = V2(math.min(width, otherWidth), height)
                end
            else
                pit.imgEnergyArrowImg.gameObject:SetActive(false)
                pit.txtEnergy2Txt.gameObject:SetActive(false)
                pit.imgLvArrowImg.gameObject:SetActive(false)
                pit.iconLowRTrans.gameObject:SetActive(false)
                pit.imgDiwenImg.gameObject:SetActive(false)
                pit.txtLv2Txt.gameObject:SetActive(false)
                if self:IsHeroLevelMax(hero) then
                    pit.lvProgressTxt.text = "0/0"
                else
                    pit.lvProgressTxt.text = hero:GetExp() .. "/" .. hero:GetMaxExp()
                end
                local width = ((hero:GetExp() / hero:GetMaxExp()) * self.baseWidth)
                local height = pit.barChangedImg.transform.rect.height
                pit.barChangedImg.transform.sizeDelta = V2(width, height)
                pit.barImg.transform.sizeDelta = V2(width, height)
                pit.lvContentTxt.text = hero:GetLevel()
                pit.lvContent2Txt.text = hero:GetLevel()
                pit.lvContentTxt.color = self.color.normal
                pit.lvContent2Txt.color = self.color.normal
                local barColor = self.color.normal
                pit.barImg.color = barColor
                barColor.a = self.changedBarAlpha
                pit.barChangedImg.color = barColor
            end
        end
        self.ui.heropits[i_4].levelRTrans.gameObject:SetActive(hero)
        self.ui.heropits[i_4].toggleTickTog.gameObject:SetActive((hero ~= nil and not GVGHelper:IsInGVGMode()))
        self.ui.heropits[i_4].toggleTickTog:SetIsOnWithoutNotify(self.readyReset[i_4] == true)
    end
end
HeroLvExchangeUI.IsHeroLevelMax = function(self, hero)
    return hero:GetLevel() == 50
end
HeroLvExchangeUI.SetPitHeroActive = function(self, idx, bool)
    self.ui.heropits[idx].dragItemDItem.uiObj:SetActive(bool)
    self.ui.heropits[idx].btnHeroOutBtn.gameObject:SetActive(bool)
    self.ui.heropits[idx].TeamInfoUI_daishangzhenRTrans.gameObject:SetActive(not bool)
end
HeroLvExchangeUI.SelectHero = function(self, targetHero, isSelected)
    for v_6, v_7 in pairs(self.data) do
        if self:CheckFlagInHero(v_7.hero) and targetHero and targetHero:GetID() == v_7.hero:GetID() then
            v_7.isSelected = isSelected
        end
    end
    self.ui.heroScrollListCList:SetData(self.data)
end
HeroLvExchangeUI.CheckFlagInHero = function(self, hero)
    return self.ui.HeroScreenRenderSRender:CheckAllForHeroObj(hero)
end
HeroLvExchangeUI.OptTeam = function(self, team, showTipsData)
    local armyId = team:GetArmyId()
    local number = team:GetNumber()
    if MapMgr:IsInMainCity(armyId) then
        ClientProxy:OptTeamWhenInMainCity(armyId, number, showTipsData)
    else
        MessageMgr:ShowMessageByName("HeroLvExchangeU_Hero_chuzheng_Tips")
    end
end
HeroLvExchangeUI.OnExchangeBtnBtnClick = function(self)
    if self.selectedHero and self.selectedHero[1] and self.selectedHero[2] then
        if self.exchanging then
            MessageMgr:ShowErrorCode(ErrCode.ERR_TOOFAST)
            return
        end
        local leftHero = self.selectedHero[1]
        local rightHero = self.selectedHero[2]
        local useItem = self.useItem
        local isMinEnergy = self.isMinEnergy
        local content = nil
        local args = { leftHeroName = leftHero:GetHeroName(), rightHeroName = rightHero:GetHeroName() }
        content = MessageMgr:FormatMessageByName("HeroLvExchangeUI_tips_content", args)
        local leftReset = self.ui.heropits[1].toggleTickTog.isOn
        local selectedHeroSnapshot = { [1] = leftHero, [2] = rightHero }
        if not self.resetFields[1] then
        end
        local leftResetFields = { selfSkill = ClientProxy:IsHeroSkillCanReset(leftHero), warbook = ClientProxy:IsHeroWarBookCanReset(leftHero), armsAdvanced = ClientProxy:IsHeroWarArmyAdvancedCanReset(leftHero), knotFate = ClientProxy:IsHeroKnotFateCanReset(leftHero), groupSwitch = ClientProxy:IsHeroGroupSwitchCanReset(leftHero) }
        if leftReset then
            args.heroName1 = args.leftHeroName
            local resetFieldStrs = {}
            if leftResetFields.selfSkill then
                table.insert(resetFieldStrs, MessageMgr:FormatMessageByName("HeroLvExchangeUI_tips_content_reset_selfskill"))
            end
            if leftResetFields.warbook then
                table.insert(resetFieldStrs, MessageMgr:FormatMessageByName("HeroLvExchangeUI_tips_content_reset_warbook"))
            end
            if leftResetFields.armsAdvanced then
                table.insert(resetFieldStrs, MessageMgr:FormatMessageByName("HeroLvExchangeUI_tips_content_reset_armsAdvanced"))
            end
            if leftResetFields.knotFate then
                table.insert(resetFieldStrs, MessageMgr:FormatMessageByName("custom_hero_feature_filter_3"))
            end
            args.heroResetFields1 = table.concat(resetFieldStrs, UIUtil:GetConcatComma())
        end
        local rightReset = self.ui.heropits[2].toggleTickTog.isOn
        if not self.resetFields[2] then
        end
        local rightResetFields = { selfSkill = ClientProxy:IsHeroSkillCanReset(rightHero), warbook = ClientProxy:IsHeroWarBookCanReset(rightHero), armsAdvanced = ClientProxy:IsHeroWarArmyAdvancedCanReset(rightHero), knotFate = ClientProxy:IsHeroKnotFateCanReset(rightHero), groupSwitch = ClientProxy:IsHeroGroupSwitchCanReset(rightHero) }
        if rightReset then
            args[(args.heroName1 and "heroName2" or "heroName1")] = args.rightHeroName
            local resetFieldStrs = {}
            if rightResetFields.selfSkill then
                table.insert(resetFieldStrs, MessageMgr:FormatMessageByName("HeroLvExchangeUI_tips_content_reset_selfskill"))
            end
            if rightResetFields.warbook then
                table.insert(resetFieldStrs, MessageMgr:FormatMessageByName("HeroLvExchangeUI_tips_content_reset_warbook"))
            end
            if rightResetFields.armsAdvanced then
                table.insert(resetFieldStrs, MessageMgr:FormatMessageByName("HeroLvExchangeUI_tips_content_reset_armsAdvanced"))
            end
            if rightResetFields.knotFate then
                table.insert(resetFieldStrs, MessageMgr:FormatMessageByName("custom_hero_feature_filter_3"))
            end
            args[(args.heroResetFields1 and "heroResetFields2" or "heroResetFields1")] = table.concat(resetFieldStrs, UIUtil:GetConcatComma())
        end
        if args.heroName1 and args.heroName2 then
            content = content .. "\n" .. MessageMgr:FormatMessageByName("HeroLvExchangeUI_tips_content_reset_2", args)
        else
            if args.heroName1 then
                content = content .. "\n" .. MessageMgr:FormatMessageByName("HeroLvExchangeUI_tips_content_reset", args)
            end
        end
        local dailyCheckParam = nil
        local readyResetSnapshot = { [1] = leftReset, [2] = rightReset }
        local resetFieldsSnapshot = { [1] = leftResetFields, [2] = rightResetFields }
        if isMinEnergy then
            content = content .. "\n" .. MessageMgr:FormatMessageByName("HeroLvExchangeUI_tips_content_lost_energy")
            dailyCheckParam = "ExchangeHeroEnergyDaily"
        end
        local realDo = function()
            self.msgBoxUIUniqueId = MessageMgr:ShowMessageBox(nil, content, function()
                local doFunc = function()
                    local currentCostInfo = self:GetCurrentCostInfo(useItem, selectedHeroSnapshot, readyResetSnapshot, resetFieldsSnapshot)
                    local exchangeFunc = function()
                        ClientProxy:ExchangeHeroLevel(leftHero, rightHero, useItem, leftReset, rightReset, leftResetFields, rightResetFields)
                        self.msgBoxUIUniqueId = nil
                    end
                    local goldCost = currentCostInfo.totalGoldCost
                    if 0 < goldCost and ClientProxy:GetMoneyById(CommonConst.MoneyType.Gold) < goldCost then
                        self.msgBoxUIUniqueId = nil
                        Util.GoldCostProcess(goldCost, exchangeFunc, true)
                    else
                        exchangeFunc()
                    end
                end
                if self:IsAnyOneInHubenWithAutoConscript(selectedHeroSnapshot) then
                    MessageMgr:ShowMessageBox(nil, MessageMgr:FormatMessageByName("HeroLvExchangeUI_huben_exchange_hero_close_auto_tips"), function()
                        doFunc()
                    end, function() end)
                else
                    doFunc()
                end
            end, function()
                self.msgBoxUIUniqueId = nil
            end, nil, nil, nil, nil, dailyCheckParam)
        end
        local armyTeam1 = ClientProxy:GetArmyTeamByHeroUniqueID(leftHero:GetID())
        local armyTeam2 = ClientProxy:GetArmyTeamByHeroUniqueID(rightHero:GetID())
        local finalTeamList = {}
        if armyTeam1 and (not armyTeam2 or armyTeam1.ID ~= armyTeam2.ID) then
            table.insert(finalTeamList, { team = armyTeam1, delHeroId = leftHero:GetHeroId(), addHeroId = rightHero:GetHeroId() })
        end
        if armyTeam2 and (not armyTeam1 or armyTeam1.ID ~= armyTeam2.ID) then
            table.insert(finalTeamList, { team = armyTeam2, delHeroId = rightHero:GetHeroId(), addHeroId = leftHero:GetHeroId() })
        end
        if ClientProxy:BattleBond_CheckWillLoseBondAfterOperate(finalTeamList, realDo) then
            return
        end
        realDo()
    end
end
HeroLvExchangeUI.IsAnyOneInHubenWithAutoConscript = function(self, selectedHero)
    selectedHero = (selectedHero or self.selectedHero)
    for v_5, v_6 in pairs(selectedHero) do
        local inTeam, team = ClientProxy:IsHeroInHuBen(v_6:GetHeroId())
        if inTeam and team and (ClientProxy:IsHubenTeamAutoSupply(team:GetArmyId()) or ClientProxy.hubenAutoConscript[team:GetNumber()]) then
            return true
        end
    end
    return false
end
HeroLvExchangeUI.OnClickRender = function(self, renderData)
    if renderData.isSelected then
        for i_5 = 1, 2 do
            local hero = self.selectedHero[i_5]
            if hero and hero:GetID() == renderData.hero:GetID() then
                self:PitHeroOut(i_5)
            end
        end
    end
end
HeroLvExchangeUI.OnClickRenderCallback = function(self, renderData)
    if self.selectedHero[self.targetIndex] then
        return
    end
    if not self.targetIndex then
        if renderData.longClickCallback then
            renderData.longClickCallback()
        end
    else
        self:PitHeroIn(self.targetIndex, renderData.hero)
    end
end
HeroLvExchangeUI.OnHeroLvExchangedSuccess = function(self, returnItems)
    self.exchanging = true
    self.ui.jiaohuan_01RTrans.gameObject:SetActive(false)
    self.ui.jiaohuan_01RTrans.gameObject:SetActive(true)
    UIAudio:PlayAudioOnce(AudioConst.UI_Exchange_Effect)
    local seconds = self.ui.jiaohuan_01Animation.clip.length
    self:AddTimer(math.ceil((seconds * 1000)), function()
        self.exchanging = false
        if self.msgBoxUIUniqueId then
            UIMgr:HideUI("MessageBoxUI", self.msgBoxUIUniqueId)
            self.msgBoxUIUniqueId = nil
        end
        self:Hide()
        UIMgr:ShowUI("CommonTipsUI", function(cls)
            cls:SetReturnItems(returnItems)
            cls:SetExchangeSuccess()
        end)
    end)
end
HeroLvExchangeUI.SetTeamDragEffectActive = function(self, isActive)
    self.ui.Hero_ExchangeRTrans.gameObject:SetActive(isActive)
end
HeroLvExchangeUI.OnBtnCostchangeBtnClick = function(self)
    self.useItem = not self.useItem
    self:RefreshCountTxtAndCost()
end
HeroLvExchangeUI.OnToggleTickTogChange = function(self, isOn, i)
    local hero = self.selectedHero[i]
    if not hero then
        return
    end
    if isOn and not ClientProxy:IsHeroSkillCanReset(hero) and not ClientProxy:IsHeroWarBookCanReset(hero) and not ClientProxy:IsHeroWarArmyAdvancedCanReset(hero) and not ClientProxy:IsHeroKnotFateCanReset(hero) and not ClientProxy:IsHeroGroupSwitchCanReset(hero) then
        MessageMgr:ShowMessageByName("HeroResetWndUI_not_needs_reset")
        self.ui.heropits[i].toggleTickTog:SetIsOnWithoutNotify(false)
        return
    end
    self.readyReset[i] = isOn
    self:RefreshCountTxtAndCost()
    self:RefreshHeroInfo()
end
HeroLvExchangeUI.OnTxtlabelTmpLinkClick = function(self, linkId, pos, i)
    local hero = self.selectedHero[i]
    if linkId ~= "reset" or not hero then
        return
    end
    self.heorWaitForOpenResetUI = hero
    ClientProxy:RPCGetHeroWarbookRebuildInfo(hero:GetHeroId())
end
HeroLvExchangeUI.SetResetFields = function(self, index, resetFields)
    if not resetFields.selfSkill and not resetFields.warbook and not resetFields.armsAdvanced and not resetFields.knotFate and not resetFields.groupSwitch then
        MessageMgr:ShowMessageByName("HeroResetWndUI_not_needs_reset_not_selected")
        self.resetFields[index] = nil
        self.readyReset[index] = nil
    else
        self.resetFields[index] = resetFields
    end
    self:RefreshCountTxtAndCost()
    self:RefreshHeroInfo()
end
HeroLvExchangeUI.CheckWithOpenResetUI = function(self)
    if not self.heorWaitForOpenResetUI then
    else
        local index = nil
        local hero = self.heorWaitForOpenResetUI
        for v_6, v_7 in pairs(self.selectedHero) do
            if v_7:GetID() == hero:GetID() then
                index = v_6
            end
        end
        self.heorWaitForOpenResetUI = nil
        if not index then
            return
        end
        UIMgr:ShowUI("HeroResetWndUI", function(ui)
            ui:SetData(hero, true, self.resetFields[index], function(resetFields)
                if not self:IsShow() then
                    return
                end
                self:SetResetFields(index, resetFields)
            end)
        end)
        return
    end
end
return HeroLvExchangeUI
