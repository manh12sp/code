-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\UI\Control\RedCliffsTieConfirmWndUI.lua
local RedCliffsTieConfirmWndBaseUI = require("UI.Control.BaseControl.RedCliffsTieConfirmWndBaseUI")
local RedCliffsTieConfirmWndRender = require("UI.CustomRender.RedCliffsTieConfirmWndRender")
local WorldHistoryConfig = require("WorldHistory.WorldHistoryConfig")
local RedCliffsTieConfirmWndUI = BaseClass("RedCliffsTieConfirmWndUI", RedCliffsTieConfirmWndBaseUI)
RedCliffsTieConfirmWndUI.OnInit = function(self)
    RedCliffsTieConfirmWndUI.super.OnInit(self)
    self.list = self.ui.TieChooseListCList
    self.list:SetMultiChoice(false)
    self.list.onSelectRender:AddListener(Util.BindSelf(self, self.OnSelectFate))
    self.selectFateId = nil
    self.hero = nil
    self.itemId = 0
    self.uniqueId = nil
end
RedCliffsTieConfirmWndUI.SetData = function(self, heroObj, itemId, uniqueId)
    self.hero = heroObj
    self.itemId = itemId
    self.uniqueId = uniqueId
    self.selectFateId = nil
    self:RefreshList()
    self:RefreshUI()
end
RedCliffsTieConfirmWndUI.RefreshList = function(self)
    local itemCfg = item_item[self.itemId]
    if not itemCfg then
        return
    end
    local fateIdList = (itemCfg.effect_args or {})
    local dataList = {}
    for v_7, v_8 in ipairs(fateIdList) do
        table.insert(dataList, { knotId = v_8, heroId = self.hero:GetHeroId() })
    end
    if self.list then
        self._isRestoringSelect = true
        self.list:SetData(dataList)
        if 0 < #dataList then
            local defaultIdx = 1
            for v_8, v_9 in ipairs(dataList) do
                local knotCfg = fate_knot_fate[v_9.knotId]
                if knotCfg then
                    local addedHeros = ClientProxy:GetHeroAddedFate(knotCfg.base_fate)
                    if not next(addedHeros) then
                        defaultIdx = v_8
                        break
                    end
                end
            end
            self.list:SelectRender(defaultIdx)
            self.selectFateId = dataList[defaultIdx].knotId
        end
        self._isRestoringSelect = false
    end
end
RedCliffsTieConfirmWndUI.OnSelectFate = function(self, oldIdx, newIdx)
    if self._isRestoringSelect then
        return
    end
    local renderData = self.list:GetRenderDataByIdx(newIdx)
    if not renderData then
        return
    end
    local knotId = renderData.knotId
    local knotCfg = fate_knot_fate[knotId]
    if not knotCfg then
        return
    end
    if not WorldHistoryConfig.IsFateUnlocked(knotCfg.base_fate) then
        local chapterIndex = WorldHistoryConfig.GetFateChapterIndex(knotCfg.base_fate)
        local hero = { num = chapterIndex }
        MessageMgr:ShowMessageByName("RedCliffs_fate_lock_tip", hero)
        self:_RestoreSelect(oldIdx)
        return
    end
    local addedHeros = ClientProxy:GetHeroAddedFate(knotCfg.base_fate)
    if next(addedHeros) then
        for v_10, v_11 in pairs(addedHeros) do
            MessageMgr:ShowMessageByName("RedCliffs_fate_already_used", { name = v_11:GetHeroName() })
            break
        end
        self:_RestoreSelect(oldIdx)
        return
    end
    if self:IsHeroInFate(self.hero, knotCfg.base_fate) then
        MessageMgr:ShowMessageByName("RedCliffs_hero_already_in_fate")
        self:_RestoreSelect(oldIdx)
        return
    end
    self.selectFateId = knotId
end
RedCliffsTieConfirmWndUI.IsHeroInFate = function(self, hero, fateId)
    local fateCfg = fate_fate[fateId]
    if not fateCfg or not fateCfg.hero then
        return false
    end
    local heroId = hero:GetHeroId()
    local heroCfg = heros_heros[heroId]
    local mark = (heroCfg and heroCfg.mark or heroId)
    for v_10, v_11 in ipairs(fateCfg.hero) do
        if v_11 == heroId or v_11 == mark then
            return true
        end
    end
    return false
end
RedCliffsTieConfirmWndUI._RestoreSelect = function(self, idx)
    if not idx or idx <= 0 then
        return
    end
    self._isRestoringSelect = true
    self.list:SelectRender(idx)
    self._isRestoringSelect = false
end
RedCliffsTieConfirmWndUI.RefreshUI = function(self)
    if self.hero then
        local heroName = (self.hero:GetHeroName() or "")
        self.ui.txtLouLeTxt.text = MessageMgr:FormatMessageByName("RedCliffs_tie_confirm_title", { name = heroName })
    end
    if self.ui.shopConsumecntTxt then
        self.ui.shopConsumecntTxt.text = "1"
    end
end
RedCliffsTieConfirmWndUI.OnBtnConfirmBtnClick = function(self)
    if not self.selectFateId then
        MessageMgr:ShowMessageByName("please_select_fate_first")
    else
        if not self.hero then
            return
        end
        if not ClientProxy:CheckCanUseKnotFateSymbol(self.hero:GetID()) then
            return
        end
        if self.hero:HaveKnotFate() then
            MessageMgr:ShowMessageByName("RedCliffs_hero_already_has_knot_fate")
            return
        end
        local knotCfg = fate_knot_fate[self.selectFateId]
        if knotCfg then
            local addedHeros = ClientProxy:GetHeroAddedFate(knotCfg.base_fate)
            if next(addedHeros) then
                for v_6, v_7 in pairs(addedHeros) do
                    MessageMgr:ShowMessageByName("RedCliffs_fate_already_used", { name = v_7:GetHeroName() })
                    break
                end
                return
            end
            if self:IsHeroInFate(self.hero, knotCfg.base_fate) then
                MessageMgr:ShowMessageByName("RedCliffs_hero_already_in_fate")
                return
            end
        end
        local heroName = (self.hero:GetHeroName() or "")
        local fateCfg = fate_fate[knotCfg.base_fate]
        local fateName = (fateCfg and fateCfg.name or "")
        local content = MessageMgr:FormatMessageByName("RedCliffs_knot_fate_use_confirm", { name = heroName, fate = fateName })
        local subContent = MessageMgr:FormatMessageByName("RedCliffs_knot_fate_use_confirm_desc")
        MessageMgr:ShowMessageBox(content, subContent, function()
            local chooseIndex_num = { [1] = { val = 1, key = self.hero:GetHeroId() } }
            local intList = { [1] = self.selectFateId }
            ClientProxy:UseBackpackPropItemById(self.itemId, self.uniqueId, chooseIndex_num, intList)
            self:Hide()
            UIMgr:HideUI("HeroSelectLibraryUI")
        end, function() end)
        return
    end
end
RedCliffsTieConfirmWndUI.OnBtnCloseBtnClick = function(self)
    self:Hide()
end
RedCliffsTieConfirmWndUI.OnImgBgBtnClick = function(self)
    self:Hide()
end
return RedCliffsTieConfirmWndUI
