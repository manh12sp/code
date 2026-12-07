-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\UI\Control\ChooseObjectUI.lua
local ChooseObjectBaseUI = require("UI.Control.BaseControl.ChooseObjectBaseUI")
local PromotionHelper = require("Promotion.PromotionHelper")
local ChooseObjectUI = BaseClass("ChooseObjectUI", ChooseObjectBaseUI)
local AppearanceHelper = require("CommonHelper.AppearanceHelper")
local RecruitTalentedPeopleHelper = require("CommonHelper.RecruitTalentedPeopleHelper")
ChooseObjectUI.OnInit = function(self)
    self.id = 0
    self.dropId = 0
    self.data = nil
    self.chooseIndexNum = {}
    self.haveCount = 0
    self.uniqueId = 0
    self.maxCanUseCount = 0
    self.isItem = nil
    self.sourceId = 0
    self.preview = false
    GameEvent:Register(GameEvent.ON_MONEY_CHANGED, self, self.RefreshCost)
    self.okCb = nil
    self.extraInfo = {}
    self:AddListener(self.ui.searchTalentInput.onValueChanged, self.RefreshTalentedPeopleData)
end
ChooseObjectUI.OnShow = function(self)
    self.ui.btnMoreBtn.gameObject:SetActive(false)
    if self.type == CommonConst.ChooseObjectUIType.returnHero then
        self.ui.txtTitleTxt.text = MessageMgr:FormatMessageByName("ChooseObjectUI_tempSelect_title")
        self.ui.btnMoreBtn.gameObject:SetActive(true)
        local returnTips = MessageMgr:FormatMessageByName("ChooseObjectUI_tempSelect_desc")
        self.ui.txtReturnTipsTxt.text = returnTips
        self.ui.txtReturnTipsTxt.gameObject:SetActive(true)
    else
        if self.type == CommonConst.ChooseObjectUIType.LimitSkill then
            self.ui.txtTitleTxt.text = MessageMgr:FormatMessageByName("ChooseObjectUI_limit_skill_title")
            self.ui.btnMoreBtn.gameObject:SetActive(true)
            self.ui.txtReturnTipsTxt.text = MessageMgr:FormatMessageByName("ChooseObjectUI_limit_skill_desc")
            self.ui.txtReturnTipsTxt.gameObject:SetActive(true)
        else
            if self.type == CommonConst.ChooseObjectUIType.SelectCopySkill or self.type == CommonConst.ChooseObjectUIType.ReplaceCopySkill then
                local config = skills_skills[drop_drop[self.dropId].drop_param[1][1]]
                self.ui.txtTitleTxt.text = MessageMgr:FormatMessageByName("ChooseObjectUI_copySkill_title_" .. config.is_copy)
                self.ui.txtReturnTipsTxt.text = MessageMgr:FormatMessageByName("ChooseObjectUI_copySkill_tips_" .. config.is_copy)
                self.ui.txtReturnTipsTxt.gameObject:SetActive(true)
                self.ui.btnMoreBtn.gameObject:SetActive(true)
            else
                if self.type == CommonConst.ChooseObjectUIType.Trigram then
                    self.ui.txtTitleTxt.text = MessageMgr:FormatMessageByName("ChooseObjectUI_trigram_title")
                else
                    if self.type == CommonConst.ChooseObjectUIType.HeroSkin then
                        self.ui.btnMoreBtn.gameObject:SetActive(true)
                    end
                end
            end
        end
    end
    self.ui.txtDesc1Txt.text = MessageMgr:FormatMessageByName("ChooseObjectUI_content", { num = self.maxCanUseCount })
    self:RefreshList()
    self:RefreshNum()
    self:RefreshCost()
end
ChooseObjectUI.OnHide = function(self) end
ChooseObjectUI.OnUnInit = function(self) end
ChooseObjectUI.SetData = function(self, data, type)
    self.data = data
    self.id = data.id
    self.haveCount = data.count
    self.uniqueId = data.uniqueId
    self.sourceId = data.sourceId
    self.type = (type or CommonConst.ChooseObjectUIType.None)
    self.extraInfo = (data.extraInfo or {})
    local itemInfo = item_item[self.id]
    self.dropId = (itemInfo.effect_args and itemInfo.effect_args[1] or 0)
    self.maxCanUseCount = self.haveCount
    local items = ClientProxy:GetItemsById(self.id)
    if items[1] then
        self.maxCanUseCount = math.min(self.maxCanUseCount, items[1]:GetStackMaxNum())
    end
end
ChooseObjectUI.SetDrop = function(self, data, type)
    self.data = data
    self.haveCount = data.count
    self.type = (type or CommonConst.ChooseObjectUIType.None)
    self.dropId = data.dropId
    self.maxCanUseCount = self.haveCount
    self.sourceId = data.sourceId
    self.okCb = data.okCb
    self.extraInfo = (data.extraInfo or {})
    self.preview = data.preview
end
ChooseObjectUI.RefreshList = function(self)
    self.ui.listTrigramRTrans.gameObject:SetActive(self.type == CommonConst.ChooseObjectUIType.Trigram)
    self.ui.listReturnRTrans.gameObject:SetActive(false)
    self.ui.listCardRTrans.gameObject:SetActive(false)
    self.ui.listObjectRTrans.gameObject:SetActive(false)
    self.ui.listVirtuousTalentRTrans.gameObject:SetActive(false)
    local dropData = table.DeepCopy(drop_drop[self.dropId]).drop_param
    if self.preview then
        for v_5, v_6 in ipairs(dropData) do
            v_6.preview = self.preview
        end
    end
    self:InitChooseIndexNum(dropData)
    if self.type == CommonConst.ChooseObjectUIType.returnHero or self.type == CommonConst.ChooseObjectUIType.LimitSkill then
        for v_5, v_6 in ipairs(dropData) do
            v_6.index = v_5
            v_6.isGot = 0
            local targetId = v_6[1]
            if self.type == CommonConst.ChooseObjectUIType.returnHero then
                if IdIsHero(targetId) and ClientProxy:GetHeroByHeroId(targetId)[1] then
                    v_6.isGot = 1
                end
            else
                if self.type == CommonConst.ChooseObjectUIType.LimitSkill and IdIsSkill(targetId) and ClientProxy:GetAvatarSkillBySkillID(targetId) then
                    v_6.isGot = 1
                end
            end
        end
        table.sort(dropData, function(a, b)
            if a.isGot == b.isGot then
                return a.index < b.index
            end
            return a.isGot < b.isGot
        end)
        self.ui.listReturnCList:SetData(dropData)
        self.ui.listReturnRTrans.gameObject:SetActive(true)
    else
        if self.type == CommonConst.ChooseObjectUIType.SelectCopySkill or self.type == CommonConst.ChooseObjectUIType.ReplaceCopySkill then
            for v_5, v_6 in ipairs(dropData) do
                v_6.index = v_5
                v_6.isGot = 0
                if IdIsSkill(v_6[1]) and ClientProxy:GetAvatarSkillBySkillID(v_6[1]) then
                    v_6.isGot = 1
                end
            end
            table.sort(dropData, function(a, b)
                if a.isGot == b.isGot then
                    return a.index < b.index
                end
                return a.isGot < b.isGot
            end)
            self.ui.listCardCList:SetData(dropData)
            self.ui.listCardRTrans.gameObject:SetActive(true)
        else
            if self.type == CommonConst.ChooseObjectUIType.Trigram then
                for v_5, v_6 in ipairs(dropData) do
                    v_6.itemID = self.id
                end
                self.ui.listTrigramCList:SetData(dropData)
            else
                if self.type == CommonConst.ChooseObjectUIType.HeroSkin then
                    for v_5, v_6 in ipairs(dropData) do
                        v_6.index = v_5
                        v_6.isGot = 0
                        v_6.preview = self.preview
                        local targetType, targetId = AppearanceHelper:GetAppearanceIdTypeByItemId(v_6[1])
                        if targetType and targetId and ClientProxy:IsHaveAppearance(targetId, targetType, true) then
                            v_6.isGot = 1
                        end
                    end
                    table.sort(dropData, function(a, b)
                        if a.isGot == b.isGot then
                            return a.index < b.index
                        end
                        return a.isGot < b.isGot
                    end)
                    self.ui.txtDesc2Txt.gameObject:SetActive(not self.preview)
                    self.ui.listHeroSkinCList:SetData(dropData)
                    self.ui.listHeroSkinRTrans.gameObject:SetActive(true)
                else
                    if self.type == CommonConst.ChooseObjectUIType.TalentedPeople or self.type == CommonConst.ChooseObjectUIType.ReplaceTalentedPeople then
                        self.ui.listVirtuousTalentRTrans.gameObject:SetActive(true)
                        self:RefreshTalentedPeopleData()
                    else
                        local tempId = dropData[1][1]
                        local isItem = true
                        if IdIsSkill(tempId) or IdIsHero(tempId) then
                            for v_7, v_8 in ipairs(dropData) do
                                v_8.index = v_7
                                v_8.isGot = 0
                                if IdIsSkill(v_8[1]) then
                                    local skill = ClientProxy:GetAvatarSkillBySkillID(v_8[1])
                                    if skill and skill:CheckSkillStateNormal() then
                                        v_8.isGot = 1
                                    end
                                else
                                    if IdIsHero(v_8[1]) then
                                        local hero = ClientProxy:GetHeroByHeroId(v_8[1])[1]
                                        if hero and not hero:IsInTargetState(CommonConst.HeroState.TimeLimit) then
                                            v_8.isGot = 1
                                        end
                                    end
                                end
                            end
                            table.sort(dropData, function(a, b)
                                if a.isGot == b.isGot then
                                    return a.index < b.index
                                end
                                return a.isGot < b.isGot
                            end)
                            isItem = false
                            self.ui.listCardCList:SetData(dropData)
                        else
                            if item_item[tempId] and item_item[tempId].effect_type == CommonConst.ItemEffectType.KnotFate then
                                for v_7, v_8 in ipairs(dropData) do
                                    v_8.index = v_7
                                    v_8.isGot = 0
                                    local fateId = fate_knot_fate[item_item[v_8[1]].effect_args[1]].base_fate
                                    if fate_knot_fate[item_item[v_8[1]].effect_args[1]].is_can_repeat == 0 and (0 < ClientProxy:GetItemNumById(v_8[1]) or next(ClientProxy:GetHeroAddedFate(fateId))) then
                                        v_8.isGot = 1
                                    end
                                end
                                table.sort(dropData, function(a, b)
                                    if a.isGot == b.isGot then
                                        return a.index < b.index
                                    end
                                    return a.isGot < b.isGot
                                end)
                            end
                            for v_7, v_8 in ipairs(dropData) do
                                local appearanceType, appearanceId = AppearanceHelper:GetAppearanceIdTypeByItemId(v_8[1])
                                if appearanceType == CommonConst.AppearanceType.SkillSkin and AppearanceHelper:IsPernamentAppearanceItem(v_8[1]) and ClientProxy:IsHaveAppearance(appearanceId, appearanceType, true) then
                                    v_8.onlyShowGotTag = true
                                end
                            end
                            self.ui.listObjectCList:SetData(dropData)
                        end
                        self.isItem = isItem
                        self.ui.listObjectRTrans.gameObject:SetActive(isItem)
                        self.ui.listCardRTrans.gameObject:SetActive(not isItem)
                    end
                end
            end
        end
    end
end
ChooseObjectUI.RefreshTalentedPeopleData = function(self)
    local dropData = table.DeepCopy(drop_drop[self.dropId]).drop_param
    local gotPeople = ClientProxy:TalentedPeople_GetCustomTalentedPeople()
    local gotCfgIdMap = {}
    local filterStr = self.ui.searchTalentInput.text
    for v_8, v_9 in ipairs(gotPeople) do
        local qulity = RecruitTalentedPeopleHelper:GetQualityAndRedLevelByLevel(v_9.cfgId, v_9.level)
        local dropId = RecruitTalentedPeopleHelper:GetDropIdByPeopleCfgId(v_9.cfgId, qulity)
        if dropId == self.dropId then
            gotCfgIdMap[v_9.cfgId] = true
        end
    end
    local listData = {}
    for v_9, v_10 in ipairs(dropData) do
        local config = recruit_talented_people_talent[v_10[1]]
        if #filterStr == 0 or string.SearchFind(config.name, filterStr, 1, true) then
            v_10.index = v_9
            v_10.isGot = gotCfgIdMap[v_10[1]]
            table.insert(listData, v_10)
        end
    end
    table.sort(listData, function(a, b)
        local cfgA = recruit_talented_people_talent[a[1]]
        local cfgB = recruit_talented_people_talent[b[1]]
        if a.isGot ~= b.isGot then
            return not a.isGot
        else
            if a[2] ~= b[2] then
                return b[2] < a[2]
            else
                return cfgA.ID < cfgB.ID
            end
        end
    end)
    self.ui.listVirtuousTalentCList:SetData(listData)
    self.ui.panelEmptyRTrans.gameObject:SetActive(not next(listData))
    self:InitChooseIndexNum(listData)
    for v_9, v_10 in pairs(self.ui.listVirtuousTalentCList:GetCurShowRenders()) do
        local idx = v_10.renderData.index
        local num = (self.chooseIndexNum[idx] and self.chooseIndexNum[idx].val or 0)
        v_10:RefreshNum(num)
    end
end
ChooseObjectUI.AddNum = function(self, render)
    if self.maxCanUseCount <= self:GetSelectCount() then
        return
    end
    local idx = render.renderData.index
    self.chooseIndexNum[idx].val = (self.chooseIndexNum[idx].val + 1)
    render:RefreshNum(self.chooseIndexNum[idx].val)
    self:RefreshNum()
end
ChooseObjectUI.SubNum = function(self, render)
    local idx = render.renderData.index
    if self:GetSelectCount() <= 0 or self.chooseIndexNum[idx].val <= 0 then
        return
    end
    self.chooseIndexNum[idx].val = (self.chooseIndexNum[idx].val - 1)
    render:RefreshNum(self.chooseIndexNum[idx].val)
    self:RefreshNum()
end
ChooseObjectUI.NumChangeCb = function(self, render, num)
    local idx = render.renderData.index
    local leftCount = ((self.maxCanUseCount - self:GetSelectCount()) + self.chooseIndexNum[idx].val)
    local newVal = math.min((num or 0), leftCount)
    newVal = math.max(newVal, 0)
    self.chooseIndexNum[idx].val = newVal
    render:RefreshNum(self.chooseIndexNum[idx].val)
    self:RefreshNum()
end
ChooseObjectUI.RefreshNum = function(self)
    if self.ui.txtDesc2Txt.gameObject.activeSelf ~= not self.preview then
        self.ui.txtDesc2Txt.gameObject:SetActive(not self.preview)
    end
    self.ui.txtDesc2Txt.text = MessageMgr:FormatMessageByName("ChooseObjectUI_have_select", { num = self:GetSelectCount(), maxNum = self.haveCount })
end
ChooseObjectUI.RefreshCost = function(self)
    local needsCost = self.type == CommonConst.ChooseObjectUIType.ReplaceCopySkill
    self.ui.btnOkBtn.gameObject:SetActive(not needsCost)
    self.ui.btnReChooseBtn.gameObject:SetActive(needsCost)
    if self.preview then
        self.ui.btnOkBtn.gameObject:SetActive(false)
        self.ui.bgPreviewRTrans.gameObject:SetActive(true)
    end
    if not needsCost then
        return
    end
    if self.type == CommonConst.ChooseObjectUIType.ReplaceCopySkill then
        local costNum = self:GetReplaceCopySkillCost()
        local selfNum = ClientProxy:GetMoneyById(CommonConst.MoneyType.Gold)
        if costNum <= selfNum then
            -- [unhandled ISTC A=5 B=0 C=2 D=2]
        else
        end
        self.ui.shopConsumecntTxt.text = ClientProxy
    end
end
ChooseObjectUI.GetReplaceCopySkillCost = function(self)
    local ret = 0
    if self.type == CommonConst.ChooseObjectUIType.ReplaceCopySkill and self.sourceId then
        local cfg = skills_skills[self.sourceId]
        if cfg.is_copy == CommonConst.CopySkillType.Ying then
            local costParams = Util.Split(game_config_common_config.copy_skill_choose_cost_and_cd.content, "|")
            ret = (costParams[1] and tonumber(costParams[1]) or 0)
        else
            if cfg.is_copy == CommonConst.CopySkillType.Jing then
                ret = PromotionHelper:GetCopySkillResetMoney()
            end
        end
    end
    return ret
end
ChooseObjectUI.OnImgBgBtnClick = function(self)
    self:Hide()
end
ChooseObjectUI.OnBtnCloseBtnClick = function(self)
    self:Hide()
end
ChooseObjectUI.OnBtnOkBtnClick = function(self)
    if self.extraInfo and self.extraInfo.isFirstJingCopy then
        self:OnBtnReChooseBtnClick()
    else
        local data = {}
        for v_5, v_6 in pairs(self.chooseIndexNum) do
            if 0 < v_6.val then
                table.insert(data, { key = v_6.key, val = v_6.val })
            end
        end
        if self.okCb then
            self.okCb(data)
        else
            local itemInfo = item_item[self.id]
            if self:GetSelectCount() ~= 0 then
                local useFunc = function()
                    ClientProxy:UseBackpackPropItemById(self.id, nil, data)
                end
                if itemInfo.effect_type == CommonConst.ItemEffectType.PlayerChoose or itemInfo.effect_type == CommonConst.ItemEffectType.PlayerChooseTimeLimitHero or itemInfo.effect_type == CommonConst.ItemEffectType.HexagramBox or itemInfo.effect_type == CommonConst.ItemEffectType.PlayerChooseTimeLimitSkill or itemInfo.effect_type == CommonConst.ItemEffectType.UsedLimitChooseItem or itemInfo.effect_type == CommonConst.ItemEffectType.PlayerChooseHeroSkin then
                    useFunc()
                else
                    if itemInfo.effect_type == CommonConst.ItemEffectType.PlayerChooseCopySkill then
                        local skillId = data[1].key
                        if ClientProxy:GetAvatarSkillBySkillID(skillId) then
                            MessageMgr:ShowMessageByName("ChooseObjectUI_copy_skill_exist")
                            return
                        end
                        local skillName = (skillId and (skills_skills[skillId] and skills_skills[skillId].name))
                        MessageMgr:ShowMessageBox(MessageMgr:FormatMessageByName("ChooseObjectUI_sure_use_copy_skill_" .. skills_skills[skillId].is_copy, { skillName = (skillName and Util.GetSkillNameColorBySkillID(skillId) .. skillName .. "</color>" or "") }), nil, useFunc, function() end)
                    else
                        if itemInfo.effect_type == CommonConst.ItemEffectType.PlayerChooseTalentedPeople then
                            MessageMgr:ShowMessageBox(MessageMgr:FormatMessageByName("ChooseObjectUI_PlayerChooseTalentedPeople_check_tip", { name = RecruitTalentedPeopleHelper:GetPeopleColorNameById(data[1].key) }), nil, function()
                                if self.type == CommonConst.ChooseObjectUIType.TalentedPeople then
                                    useFunc()
                                else
                                    if self.type == CommonConst.ChooseObjectUIType.ReplaceTalentedPeople then
                                        ClientProxy:DRPC_RecruitTalentedPeople_ReplaceCustomTalentedPeople(self.sourceId, self.dropId, self:GetFirstSelectKey())
                                    end
                                end
                                self:Hide()
                            end, function() end)
                            return
                        else
                            MessageMgr:ShowErrorCode(ErrCode.ITEM_USE_NOT_USABLE)
                        end
                    end
                end
            end
        end
        self:Hide()
        return
    end
end
ChooseObjectUI.OnBtnReChooseBtnClick = function(self)
    if self.type == CommonConst.ChooseObjectUIType.ReplaceCopySkill or self.type == CommonConst.ChooseObjectUIType.WorldHistoryReplaceCopySkill or self.extraInfo and self.extraInfo.isFirstJingCopy then
        local targetId = self:GetFirstSelectKey()
        if self:GetSelectCount() <= 0 or not targetId then
            MessageMgr:ShowMessageByName("ChooseObjectUI_not_select_skill")
            return
        end
        local skill = ClientProxy:GetAvatarSkillBySkillID(self.sourceId)
        if skill and skill:GetUserList() and next(skill:GetUserList()) then
            MessageMgr:ShowMessageByName("ChooseObjectUI_copy_skill_in_use")
            return
        end
        local costNum = self:GetReplaceCopySkillCost()
        local selfNum = ClientProxy:GetMoneyById(CommonConst.MoneyType.Gold)
        if selfNum < costNum then
            MessageMgr:ShowResourceTipsUI({ [1] = CommonConst.MoneyType.Gold })
            return
        end
        if ClientProxy:GetAvatarSkillBySkillID(targetId) then
            MessageMgr:ShowMessageByName("ChooseObjectUI_copy_skill_exist")
            return
        end
        local skillName = (skills_skills[targetId] and skills_skills[targetId].name)
        local okFunc = function()
            if skills_skills[targetId].is_copy == CommonConst.CopySkillType.Ying then
                ClientProxy:DRPC_ShadowCopySkill_ExchangeCopySkill(self.sourceId, targetId)
            else
                if PromotionHelper:IsOpen() and skills_skills[targetId].is_copy == CommonConst.CopySkillType.Jing then
                    local info = ClientProxy:GetPromotionLevelCopySkillBySkillId(self.sourceId)
                    ClientProxy:ReqPromotionSelectCopySkill(info.level, targetId)
                else
                    if skills_skills[targetId].is_copy == CommonConst.CopySkillType.Jing then
                        if self.extraInfo.inWorldHistory and self.extraInfo.stageId then
                            ClientProxy:ReqWorldHistorySelectCopySkill(self.extraInfo.stageId, targetId)
                        else
                            ClientProxy:DRPC_JingCopySkillSystem_SelectCopySkill(targetId)
                        end
                    end
                end
            end
        end
        if self.data and self.data.replaceCb then
            okFunc = function()
                self.data.replaceCb(targetId)
            end
        end
        local txt = MessageMgr:FormatMessageByName("ChooseObjectUI_sure_replace_copy_skill_" .. skills_skills[targetId].is_copy, { skillName = (skillName and Util.GetSkillNameColorBySkillID(targetId) .. skillName .. "</color>" or "") })
        MessageMgr:ShowMessageBox(txt, nil, okFunc, function() end)
    end
    self:Hide()
end
ChooseObjectUI.InitChooseIndexNum = function(self, listData)
    local originDropData = drop_drop[self.dropId].drop_param
    local id2Index = {}
    for v_7, v_8 in ipairs(originDropData) do
        id2Index[v_8[1]] = v_7
    end
    local tmp = {}
    for v_8, v_9 in ipairs(listData) do
        local _tbl_1 = { key = v_9[1], val = (self.chooseIndexNum[v_9.index] and self.chooseIndexNum[v_9.index].val or 0) }
        tmp = _tbl_1
        v_9.addCb = Util.BindSelf(self, self.AddNum)
        v_9.subCb = Util.BindSelf(self, self.SubNum)
        v_9.numChangeCb = Util.BindSelf(self, self.NumChangeCb)
        v_9.index = id2Index[v_9[1]]
        self.chooseIndexNum[v_9.index] = tmp
    end
end
ChooseObjectUI.GetSelectCount = function(self)
    local selectCount = 0
    for v_5, v_6 in ipairs(self.chooseIndexNum) do
        selectCount = (selectCount + v_6.val)
    end
    return selectCount
end
ChooseObjectUI.GetFirstSelectKey = function(self)
    for v_4, v_5 in ipairs(self.chooseIndexNum) do
        if 0 < v_5.val then
            return v_5.key
        end
    end
end
ChooseObjectUI.OnOrientationChange = function(self, orientationNew)
    ChooseObjectUI.super.OnOrientationChange(self, orientationNew)
    if self.isItem == nil then
        return
    end
    if self.isItem then
        for v_5, v_6 in pairs(self.ui.listObjectCList:GetCurShowRenders()) do
            local idx = v_6.renderData.index
            local num = (self.chooseIndexNum[idx] and self.chooseIndexNum[idx].val or 0)
            v_6:RefreshNum(num)
        end
    else
        for v_5, v_6 in pairs(self.ui.listCardCList:GetCurShowRenders()) do
            local idx = v_6.renderData.index
            local num = (self.chooseIndexNum[idx] and self.chooseIndexNum[idx].val or 0)
            v_6:RefreshNum(num)
        end
    end
end
ChooseObjectUI.OnBtnMoreBtnClick = function(self)
    local tipsTitle = nil
    local tipsDesc = nil
    if self.type == CommonConst.ChooseObjectUIType.HeroSkin then
        tipsDesc = "ChooseObjectUI_heroskin_tips_desc"
        tipsTitle = "ChooseObjectUI_heroskin_tips_title"
    else
        if self.type == CommonConst.ChooseObjectUIType.returnHero then
            tipsDesc = "ChooseObjectUI_Return_tips_desc"
            tipsTitle = "ChooseObjectUI_Return_tips_title"
        else
            if self.type == CommonConst.ChooseObjectUIType.LimitSkill then
                tipsTitle = "ChooseObjectUI_limit_skill_tips_title"
                tipsDesc = "ChooseObjectUI_limit_skill_tips_desc"
            else
                if self.type == CommonConst.ChooseObjectUIType.SelectCopySkill or self.type == CommonConst.ChooseObjectUIType.ReplaceCopySkill then
                    local config = skills_skills[drop_drop[self.dropId].drop_param[1][1]]
                    tipsDesc = "ChooseObjectUI_CopySkill_tips_desc_" .. config.is_copy
                    tipsTitle = "ChooseObjectUI_CopySkill_tips_title_" .. config.is_copy
                end
            end
        end
    end
    if not tipsTitle or not tipsDesc then
    else
        UIMgr:ShowUI("TipsUI", function(cls)
            local tipsData = { tipsType = CommonConst.TipsType.CommonInfo, commonInfo = { title = MessageMgr:FormatMessageByName(tipsTitle), desc = MessageMgr:FormatMessageByName(tipsDesc) }, tipsDirection = CommonConst.TipsDirection.RightDown }
            cls:InitTips(tipsData, self.ui.btnMoreBtn.transform)
        end)
        return
    end
end
return ChooseObjectUI
