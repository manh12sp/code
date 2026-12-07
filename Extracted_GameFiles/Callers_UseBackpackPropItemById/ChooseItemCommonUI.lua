-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\UI\Control\ChooseItemCommonUI.lua
local ChooseItemCommonBaseUI = require("UI.Control.BaseControl.ChooseItemCommonBaseUI")
local ChooseItemCommonUI = BaseClass("ChooseItemCommonUI", ChooseItemCommonBaseUI)
ChooseItemCommonUI.OnInit = function(self)
    self.chooseNumMap = {}
    self.ui.inputSearchInput:SetTextWithoutNotify("")
    self:AddListener(self.ui.inputSearchInput.onValueChanged, self.OnSearchInputValueChanged)
    self.type = nil
    self.itemId = 0
    self.maxCount = 0
    self.returnPassChooseLimitData = nil
end
ChooseItemCommonUI.SetData = function(self, data)
    self.type = data.type
    self.itemId = (data.itemId or 0)
    self.maxCount = (data.maxCount or 0)
    self.returnPassChooseLimitData = data.returnPassChooseLimitData
end
ChooseItemCommonUI.OnOrientationChange = function(self, orientationNew)
    ChooseItemCommonUI.super.OnOrientationChange(self, orientationNew)
    if not self.type then
        return
    end
    self:Refresh()
end
ChooseItemCommonUI.OnShow = function(self)
    self:Refresh()
end
ChooseItemCommonUI.Refresh = function(self)
    if not self.type then
        return
    end
    self:RefreshCommonShow()
    self:RefreshList()
end
ChooseItemCommonUI.RefreshCommonShow = function(self)
    if not self.type then
        return
    end
    local title = MessageMgr:FormatMessageByName("choose_common_title")
    local desc1 = ""
    local desc2 = ""
    local isShowTipsBtn = true
    if self.type == CommonConst.ChooseItemCommonType.ReturnPassChooseTimeLimitHero or self.type == CommonConst.ChooseItemCommonType.ReturnPassChooseTimeLimitSkill then
        desc1 = MessageMgr:FormatMessageByName("ChooseObjectUI_content", { num = self.maxCount })
        if self.type == CommonConst.ChooseItemCommonType.ReturnPassChooseTimeLimitHero then
            desc2 = MessageMgr:FormatMessageByName("choose_common_hero_not_repeat_select")
        else
            desc2 = MessageMgr:FormatMessageByName("choose_common_skill_not_repeat_select")
        end
        isShowTipsBtn = false
    end
    self.ui.txtTitleTxt.text = title
    self.ui.txtDesc1Txt.text = desc1
    self.ui.txtDesc2Txt.text = desc2
    self.ui.btnMoreBtn.gameObject:SetActive(isShowTipsBtn)
    self.ui.filterBtnBtn.gameObject:SetActive(false)
    self.ui.inputSearchInput.gameObject:SetActive(false)
    self.ui.HeroScreenRenderSRender.uiObj:SetActive(false)
    local heroFilter = { FilterHero = Util.BindSelf(self, self.OnFilterHeroRefresh), OnBgBtnClick = Util.BindSelf(self, self.OnHeroFilterBgClick) }
    self.ui.HeroScreenRenderSRender:SetData(heroFilter, true)
    self.ui.SkillScreenRenderSRender.uiObj:SetActive(false)
    local skillFilter = { FilterSkill = Util.BindSelf(self, self.OnFilterSkillRefresh), OnBgBtnClick = Util.BindSelf(self, self.OnSkillFilterBgClick) }
    self.ui.SkillScreenRenderSRender:SetData(skillFilter, true)
end
ChooseItemCommonUI.RefreshList = function(self)
    self.ui.panelItemRTrans.gameObject:SetActive(false)
    if self.type == CommonConst.ChooseItemCommonType.ReturnPassChooseTimeLimitHero or self.type == CommonConst.ChooseItemCommonType.ReturnPassChooseTimeLimitSkill then
        self:RefreshListReturnPassLimit()
    end
    self:RefreshNum()
end
ChooseItemCommonUI.RefreshListReturnPassLimit = function(self)
    self.ui.panelItemRTrans.gameObject:SetActive(true)
    self.ui.inputSearchInput.gameObject:SetActive(true)
    local searchStr = Util.TMPRemoveRichTags((self.ui.inputSearchInput.text or ""))
    local ret = {}
    local goldItem = { id = item_item[self.itemId].effect_args[1], count = item_item[self.itemId].effect_args[2] }
    table.insert(ret, goldItem)
    if self.type == CommonConst.ChooseItemCommonType.ReturnPassChooseTimeLimitHero then
        local heroIdList = {}
        local blackList = (item_item[self.itemId].effect_args2 or {})
        local season = (ClientProxy:CheckIsBackPlayerServer() and 1 or nil)
        for v_10, v_11 in ipairs(HeroAndSkillHelper:GetAllSeasonHeros(nil, season)) do
            if not (table.contains(blackList, v_11.ID)) and v_11.quality and v_11.quality == CommonConst.HeroQuality.S then
                local isGot = ClientProxy:HaveHeroById(v_11.ID)
                local isSearchMatch = (string.isNilOrEmpty(searchStr) or string.SearchFind(v_11.name, searchStr, 1, true))
                if isSearchMatch and self.ui.HeroScreenRenderSRender:CheckAllByHeroID(v_11.ID, isGot) then
                    table.insert(heroIdList, v_11.ID)
                end
            end
        end
        table.sort(heroIdList, function(a, b)
            local haveA = ClientProxy:HaveHeroById(a)
            local haveB = ClientProxy:HaveHeroById(b)
            if haveA == haveB then
                return a < b
            end
            return not haveA
        end)
        for v_10, v_11 in ipairs(heroIdList) do
            local renderData = { count = 1, id = v_11, isGot = ClientProxy:HaveHeroById(v_11), itemRenderData = { showHeroName = true, count = 1, id = v_11 } }
            table.insert(ret, renderData)
        end
    else
        if self.type == CommonConst.ChooseItemCommonType.ReturnPassChooseTimeLimitSkill then
            local skillIdList = {}
            local blackList = (item_item[self.itemId].effect_args2 or {})
            local season = (ClientProxy:CheckIsBackPlayerServer() and 1 or nil)
            for v_10, v_11 in pairs(HeroAndSkillHelper:GetAllSeasonSkills(nil, season, true)) do
                if not (table.contains(blackList, v_11.ID)) and v_11.quality and v_11.quality == CommonConst.SkillQuality.S then
                    local isGot = ClientProxy:GetAvatarSkillBySkillID(v_11.ID) ~= nil
                    local isSearchMatch = (string.isNilOrEmpty(searchStr) or string.SearchFind(v_11.name, searchStr, 1, true))
                    if isSearchMatch and self.ui.SkillScreenRenderSRender:CheckAllBySkillID(v_11.ID, isGot) then
                        table.insert(skillIdList, v_11.ID)
                    end
                end
            end
            table.sort(skillIdList, function(a, b)
                local haveA = ClientProxy:GetAvatarSkillBySkillID(a) ~= nil
                local haveB = ClientProxy:GetAvatarSkillBySkillID(b) ~= nil
                if haveA == haveB then
                    return a < b
                end
                return not haveA
            end)
            for v_10, v_11 in ipairs(skillIdList) do
                local renderData = { count = 1, id = v_11, isGot = ClientProxy:GetAvatarSkillBySkillID(v_11) ~= nil, itemRenderData = { count = 1, id = v_11 } }
                table.insert(ret, renderData)
            end
        end
    end
    for v_7, v_8 in ipairs(ret) do
        if not self.chooseNumMap[v_7] then
            self.chooseNumMap[v_7] = { curCount = 0, maxCount = 1 }
        end
        v_8.chooseCount = self.chooseNumMap[v_7].curCount
        self:FormatListRenderDataCb(v_8, true)
        v_8.isNumBarGray = v_8.isGot
    end
    self.ui.listItemCList:SetData(ret)
    self.ui.listItemCList:SetToTop()
    self.ui.filterBtnBtn.gameObject:SetActive(true)
end
ChooseItemCommonUI.FormatListRenderDataCb = function(self, data, isSingle)
    local doFunc = function(ret)
        ret.addCb = Util.BindSelf(self, self.AddNum)
        ret.subCb = Util.BindSelf(self, self.SubNum)
        ret.numChangeCb = Util.BindSelf(self, self.NumChangeCb)
    end
    if isSingle then
        doFunc(data)
    else
        for v_7, v_8 in pairs((data or {})) do
            doFunc(v_8)
        end
    end
end
ChooseItemCommonUI.AddNum = function(self, render)
    if self.maxCount <= self:GetChooseCount() then
        return
    end
    local idx = render.curIdx
    if self.chooseNumMap[idx].maxCount <= self.chooseNumMap[idx].curCount then
        return
    end
    self.chooseNumMap[idx].curCount = (self.chooseNumMap[idx].curCount + 1)
    render:RefreshNum(self.chooseNumMap[idx].curCount)
    self:RefreshNum()
end
ChooseItemCommonUI.SubNum = function(self, render)
    local idx = render.curIdx
    if self:GetChooseCount() <= 0 or self.chooseNumMap[idx].curCount <= 0 then
        return
    end
    self.chooseNumMap[idx].curCount = (self.chooseNumMap[idx].curCount - 1)
    render:RefreshNum(self.chooseNumMap[idx].curCount)
    self:RefreshNum()
end
ChooseItemCommonUI.NumChangeCb = function(self, render, num)
    local idx = render.curIdx
    local chooseNumData = self.chooseNumMap[idx]
    local leftCount = ((self.maxCount - self:GetChooseCount()) + chooseNumData.curCount)
    local maxCount = math.max(math.min(leftCount, chooseNumData.maxCount), 0)
    chooseNumData.curCount = math.clamp((num or 0), 0, maxCount)
    render:RefreshNum(chooseNumData.curCount)
    self:RefreshNum()
end
ChooseItemCommonUI.GetChooseCount = function(self)
    local ret = 0
    for v_5, v_6 in ipairs(self.chooseNumMap) do
        ret = (ret + v_6.curCount)
    end
    return ret
end
ChooseItemCommonUI.RefreshNum = function(self)
    self.ui.txtNumTxt.text = MessageMgr:FormatMessageByName("ChooseObjectUI_have_select", { num = self:GetChooseCount(), maxNum = self.maxCount })
end
ChooseItemCommonUI.OnFilterHeroRefresh = function(self)
    if not self.type then
        return
    end
    self.ui.inputSearchInput:SetTextWithoutNotify("")
    self.chooseNumMap = {}
    self:RefreshList()
end
ChooseItemCommonUI.OnHeroFilterBgClick = function(self)
    self.ui.HeroScreenRenderSRender.uiObj:SetActive(false)
end
ChooseItemCommonUI.OnFilterSkillRefresh = function(self)
    if not self.type then
        return
    end
    self.ui.inputSearchInput:SetTextWithoutNotify("")
    self.chooseNumMap = {}
    self:RefreshList()
end
ChooseItemCommonUI.OnSkillFilterBgClick = function(self)
    self.ui.SkillScreenRenderSRender.uiObj:SetActive(false)
end
ChooseItemCommonUI.OnSearchInputValueChanged = function(self)
    if not self.type then
        return
    end
    self.chooseNumMap = {}
    self:RefreshList()
end
ChooseItemCommonUI.OnReConnect = function(self) end
ChooseItemCommonUI.OnHide = function(self) end
ChooseItemCommonUI.OnUnInit = function(self) end
ChooseItemCommonUI.OnImgBgBtnClick = function(self)
    self:Hide()
end
ChooseItemCommonUI.OnBtnMoreBtnClick = function(self) end
ChooseItemCommonUI.OnBtnCloseBtnClick = function(self)
    self:Hide()
end
ChooseItemCommonUI.OnBtnOkBtnClick = function(self)
    if not self.type then
    else
        local hasSelect = false
        for v_5, v_6 in pairs(self.chooseNumMap) do
            if 0 < v_6.curCount then
                hasSelect = true
                break
            end
        end
        if not hasSelect then
            MessageMgr:ShowMessageByName("ChooseObjectUI_not_select_error")
            return
        end
        local needHide = true
        if self.type == CommonConst.ChooseItemCommonType.ReturnPassChooseTimeLimitHero or self.type == CommonConst.ChooseItemCommonType.ReturnPassChooseTimeLimitSkill then
            needHide = false
            local yesCb = function()
                local data = {}
                for v_4, v_5 in pairs(self.chooseNumMap) do
                    if 0 < v_5.curCount then
                        local renderData = self.ui.listItemCList:GetRenderDataByIdx(v_4)
                        if renderData then
                            local ret = { key = renderData.id, val = v_5.curCount }
                            table.insert(data, ret)
                        end
                    end
                end
                ClientProxy:UseBackpackPropItemById(self.itemId, nil, data)
                self:Hide()
            end
            local noCb = function() end
            if ClientProxy:CheckIsBackPlayerServer() then
                MessageMgr:ShowMessageBox(nil, MessageMgr:FormatMessageByName("ChooseObjectUI_back_server_hero_and_skill_confirm"), yesCb, noCb)
            else
                yesCb()
            end
        end
        if needHide then
            self:Hide()
        end
        return
    end
end
ChooseItemCommonUI.OnFilterBtnBtnClick = function(self)
    if not self.type then
        return
    end
    if self.type == CommonConst.ChooseItemCommonType.ReturnPassChooseTimeLimitHero then
        local activeSelf = self.ui.HeroScreenRenderSRender.uiObj.activeSelf
        self.ui.HeroScreenRenderSRender.uiObj:SetActive(not activeSelf)
    else
        if self.type == CommonConst.ChooseItemCommonType.ReturnPassChooseTimeLimitSkill then
            local activeSelf = self.ui.SkillScreenRenderSRender.uiObj.activeSelf
            self.ui.SkillScreenRenderSRender.uiObj:SetActive(not activeSelf)
        end
    end
end
return ChooseItemCommonUI
