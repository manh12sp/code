-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\UI\Control\SkillDetailInfoUI.lua
local SkillDetailInfoBaseUI = require("UI.Control.BaseControl.SkillDetailInfoBaseUI")
local ArmsAdvancedHelper = require("heros.ArmsAdvancedHelper")
local SkillDetailInfoUI = BaseClass("SkillDetailInfoUI", SkillDetailInfoBaseUI)
local SkillObj = require("heros.SkillObj")
local TopBarRenderData = require("UI.RenderData.TopBarRenderData")
local V3 = CS.UnityEngine.Vector3
local V2 = CS.UnityEngine.Vector2
local PromotionHelper = require("Promotion.PromotionHelper")
local HeroTalentHelper = require("HeroTalent.HeroTalentHelper")
local HeroAndSkillHelper = require("CommonHelper.HeroAndSkillHelper")
local SwordGuardHelper = require("SwordGuard.SwordGuardHelper")
SkillDetailInfoUI.OnInit = function(self)
    self.usage = CommonConst.SkillUsage.Normal
    self.classifyList = { passive = 3, follow = 4, command = 1, whole = 0, active = 2 }
    self.classify = self.classifyList.whole
    self.grasped = {}
    self.curSkills = {}
    self.curSkill = nil
    self.lookMax = false
    self.advanceLock = false
    self.selectIndex = 1
    self.showMode = false
    self.orignalLevel = 0
    self.reqSkillInstallHistory = false
    self.extraInfo = {}
    self.exchangeInfo = nil
    self:AddListener(self.ui.skillListCList.onSelectRender, self.RefreshRightPanel)
    self:AddListener(self.ui.searchMemberInputFieldInput.onValueChanged, self.OnRefreshSkillScrollList)
    self:AddListener(self.ui.txtReplaceTimeCDText.onCountdownEnd, Util.BindSelf(self, self.RefreshSkillListWithoutSort))
    GameEvent:Register(GameEvent.ON_HERO_INSTALL_SKILL_SUCCESS, self, function()
        self:OnRefreshSkillScrollList()
        UIMgr:HideUI("BaoWuUI")
        UIMgr:HideUI("SkillDetailInfoUI")
    end)
    GameEvent:Register(GameEvent.ON_UPGRADE_SKILL_SUCCESS, self, self.RefreshSkillListWithoutSort)
    GameEvent:Register(GameEvent.ON_ADVANCE_SKILL_SUCCESS, self, self.RefreshSkillListWithoutSort)
    GameEvent:Register(GameEvent.ON_HERO_UNINSTALL_SKILL_SUCCESS, self, self.RefreshSkillListWithoutSort)
    GameEvent:Register(GameEvent.ON_SUPPORT_CHANGE_SUCCESS, self, self.OnArenaSupportChangeRet)
    GameEvent:Register(GameEvent.ON_AVATAR_SKILL_LIST_CHANGE, self, function()
        self:RefreshData()
        self:OnRefreshSkillScrollList()
    end)
    GameEvent:Register(GameEvent.ON_SKILL_USE_APPEARANCE, self, self.OnSkillAppearanceUse)
    GameEvent:Register(GameEvent.ON_ADVANCE_SKILL_RET, self, function()
        self.advanceLock = false
    end)
    GameEvent:Register(GameEvent.ON_GET_ARENA_SELF_INFO_RET, self, function(self)
        self.selectIndex = 1
        self:RefreshData()
        self:OnRefreshSkillScrollList()
    end)
    GameEvent:Register(GameEvent.ON_GET_HERO_INSTALL_SKILL_HISTORY, self, self.OnRefreshSkillScrollList)
    ClientRedDotMgr:Register("skillAppearance", nil, self, self.ui.imgSkillSkinRedDotRedDotNode.gameObject)
end
SkillDetailInfoUI.SetUsage = function(self, usage)
    self.usage = usage
end
SkillDetailInfoUI.OnShow = function(self)
    local topBarData = TopBarRenderData.New()
    if self.usage == CommonConst.SkillUsage.Arena or self.usage == CommonConst.SkillUsage.ArenaPreview then
        topBarData.title = MessageMgr:FormatMessageByName("ArenaMainFlowUI_skill_title")
        topBarData:FormatEmpty()
    else
        topBarData.title = MessageMgr:FormatMessageByName("SkillDetailInfoUI_top_bar_title")
        topBarData.ruleTitle = MessageMgr:FormatMessageByName("Skill_ListUI_Tip_Title")
        topBarData.ruleContent = MessageMgr:FormatMessageByName("Skill_ListUI_Tip_Desc")
    end
    topBarData.func = function()
        self:Hide()
    end
    self.ui.renderTopBarSRender:SetData(topBarData)
    if self.usage == CommonConst.SkillUsage.LineupAssistant or self.usage == CommonConst.SkillUsage.SHTower then
        local renderData = { FilterSkill = Util.BindSelf(self, self.FilterSkill), OnBgBtnClick = Util.BindSelf(self, self.OnBgBtnClick) }
        self.ui.SkillScreenRenderSRender:SetData(renderData, false, false)
        self.ui.SkillScreenRenderSRender.uiObj:SetActive(false)
        self.ui.txtPreviewTxt.text = MessageMgr:FormatMessageByName("lineup_skillpreview_title")
    else
        local renderData = { FilterSkill = Util.BindSelf(self, self.FilterSkill), OnBgBtnClick = Util.BindSelf(self, self.OnBgBtnClick) }
        self.ui.SkillScreenRenderSRender:SetData(renderData)
        self.ui.SkillScreenRenderSRender.uiObj:SetActive(false)
    end
    self:RefreshData()
    self.ui.panelRightRTrans.gameObject:SetActive(not self.reqSkillInstallHistory)
    if not self.reqSkillInstallHistory then
        self:OnRefreshSkillScrollList()
    end
    self.ui.skillListCList:SelectRender(self.selectIndex)
    self.ui.btnLibraryBtn.gameObject:SetActive(self.usage == CommonConst.SkillUsage.Normal)
    self.ui.resharpBtnBtn.gameObject:SetActive(self.usage == CommonConst.SkillUsage.Normal)
    self.ui.btnAppearanceShopBtn.gameObject:SetActive(self.usage == CommonConst.SkillUsage.Normal)
    self.ui.btnPreviewBtn.gameObject:SetActive(self.usage == CommonConst.SkillUsage.LineupAssistant or self.usage == CommonConst.SkillUsage.SHTower or self.usage == CommonConst.SkillUsage.MailLineUpAssistant)
end
SkillDetailInfoUI.OnHide = function(self)
    self.curSkills = {}
end
SkillDetailInfoUI.OnUnInit = function(self) end
SkillDetailInfoUI.OnReturnBtnClick = function(self)
    UIMgr:HideUI("SkillDetailInfoUI")
end
SkillDetailInfoUI.OnDropdownDropChange = function(self, index)
    local classify = index
    if self.classify ~= classify then
        self.classify = classify
    end
    self.selectIndex = 1
    self:OnRefreshSkillScrollList()
end
SkillDetailInfoUI.OnSkillAppearanceUse = function(self, appearanceId, skillId)
    self:RefreshSkillListWithoutSort(skillId)
end
SkillDetailInfoUI.RefreshData = function(self)
    self.grasped = {}
    if self.usage == CommonConst.SkillUsage.Arena or self.usage == CommonConst.SkillUsage.ArenaPreview then
        for v_4, v_5 in pairs((ClientProxy:GetAllArenaSkills() or {})) do
            self.grasped[v_5.skillID] = v_5:GetSkillObj()
        end
    else
        if self.usage == CommonConst.SkillUsage.LineupAssistant then
            for v_4, v_5 in pairs((ClientProxy:GetLineUpSkillObjList() or {})) do
                self.grasped[v_5.skillId] = SkillObj.New(v_5:WritePropData())
            end
        else
            if self.usage == CommonConst.SkillUsage.SHTower then
                for v_4, v_5 in pairs(ClientProxy:GetSHTowerAllSkillObjs()) do
                    self.grasped[v_5:GetID()] = SkillObj.New(v_5:WritePropData())
                end
            else
                if self.usage == CommonConst.SkillUsage.GVGOuterPrepare then
                    for v_4, v_5 in pairs((ClientProxy:GVG_GetAllPrepareSkills() or {})) do
                        self.grasped[v_5.skillId] = SkillObj.New(v_5:WritePropData())
                    end
                else
                    if self.usage == CommonConst.SkillUsage.MailLineUpAssistant then
                        for v_4, v_5 in pairs((ClientProxy:MailLineUp_GetLineUpSkillObjList(self.extraInfo.teamIndex) or {})) do
                            self.grasped[v_5.skillId] = SkillObj.New(v_5:WritePropData())
                        end
                    else
                        if self.usage == CommonConst.SkillUsage.SwordGuard or self.usage == CommonConst.SkillUsage.SwordGuardPreview then
                            local skillLevel = SwordGuardHelper:GetCandidateSkillLevel()
                            for v_5, v_6 in ipairs(ClientProxy:GetTowerDefenseMgr():GetCandidateSkillList()) do
                                local avatarSkill = ClientProxy:GetAvatarSkillBySkillID(v_6.skillId)
                                local equipHero = ClientProxy:SwordGuard_GetPrepareSkillOwner(v_6.skillId)
                                local _tbl_1 = { skillId = v_6.skillId, level = skillLevel, orderLevel = (avatarSkill and avatarSkill:GetOrderLevel() or 0) }
                                if equipHero then
                                    -- [unhandled IST A=0 B=0 C=14 D=14]
                                else
                                end
                                _tbl_1.userList = {}
                                self.grasped[v_6.skillId] = SkillObj.New(_tbl_1)
                            end
                        else
                            for v_4, v_5 in pairs((ClientProxy.avatarSkillsList or {})) do
                                self.grasped[v_5.skillId] = SkillObj.New(v_5:WritePropData())
                            end
                        end
                    end
                end
            end
        end
    end
end
SkillDetailInfoUI.OnRefreshSkillScrollList = function(self)
    local isEmpty = table.Length(self.grasped) == 0
    self.ui.panelRightRTrans.gameObject:SetActive(not isEmpty)
    self.ui.panelEmptyRTrans.gameObject:SetActive(isEmpty)
    if isEmpty then
    else
        local ret = {}
        if self.usage == CommonConst.SkillUsage.Arena or self.usage == CommonConst.SkillUsage.ArenaPreview or self.usage == CommonConst.SkillUsage.LineupAssistant or self.usage == CommonConst.SkillUsage.SHTower or self.usage == CommonConst.SkillUsage.GVGOuterPrepare or self.usage == CommonConst.SkillUsage.MailLineUpAssistant or self.usage == CommonConst.SkillUsage.SwordGuard or self.usage == CommonConst.SkillUsage.SwordGuardPreview then
            if self.showMode then
                ret = HeroAndSkillHelper:SortSkillInEquip(Util.SortSkillDetail(self.grasped), self.heroUniqueID, self.heroUniqueID)
            else
                for v_6, v_7 in pairs(Util.SortSkillDetail(self.grasped)) do
                    table.insert(ret, v_7)
                end
            end
        else
            if self.showMode then
                local heroID = ClientProxy:GetHeroByUniqueID(self.heroUniqueID):GetHeroId()
                local sortedSkills = HeroAndSkillHelper:SortSkillInEquip(Util.SortSkillDetail(self.grasped), heroID, self.heroUniqueID)
                for v_8, v_9 in pairs(sortedSkills) do
                    local talentHeroId = HeroTalentHelper:GetHeroIdBySkillId(v_9.skillId)
                    if not talentHeroId or talentHeroId == heroID then
                        table.insert(ret, v_9)
                    end
                end
            else
                for v_6, v_7 in pairs(Util.SortSkillDetail(self.grasped)) do
                    local talentHeroId = HeroTalentHelper:GetHeroIdBySkillId(v_7.skillId)
                    if not talentHeroId then
                        table.insert(ret, v_7)
                    end
                end
            end
        end
        local data = {}
        local searchStr = Util.TMPRemoveRichTags((self.ui.searchMemberInputFieldInput.text or ""))
        for v_8, v_9 in pairs(ret) do
            local skillData = skills_skills[v_9.skillId]
            local canAdd = false
            v_9.sort = 1
            if (self.classify ~= self.classifyList.whole or skillData.type == self.classify) and self.ui.SkillScreenRenderSRender:CheckAll(skillData.quality, skillData.show_target, skillData.type, true) then
                if #searchStr == 0 then
                    canAdd = true
                else
                    local searchRet, searchSort = HeroAndSkillHelper:SearchSkillByText(v_9, searchStr)
                    if searchRet then
                        canAdd = true
                        v_9.sort = searchSort
                    end
                end
            end
            if canAdd and HeroAndSkillHelper:ShouldHideFateSkillByUsage(v_9.skillId, self.usage) then
                canAdd = false
            end
            if canAdd then
                v_9.showMode = self.showMode
                v_9.usage = self.usage
                v_9.lookMax = self.lookMax
                if self.heroUniqueID then
                    v_9.heroUniqueID = self.heroUniqueID
                    v_9.pos = self.pos
                else
                    v_9.heroUniqueID = nil
                    v_9.pos = nil
                end
                table.insert(data, v_9)
            end
        end
        if 0 < #searchStr then
            table.sort(data, function(a, b)
                return a.sort < b.sort
            end)
        end
        self.curSkills = data
        local index = (self.selectIndex or 1)
        if self.curSkill and not self.selectIndex then
            local selectId = self.curSkill.skillId
            for v_10, v_11 in ipairs(data) do
                if v_11.skillId == selectId then
                    index = v_10
                    break
                end
            end
        end
        local AddSupport = (ClientProxy:CheckIfCanAddArenaSupport(true) and (self.usage == CommonConst.SkillUsage.Arena and not self.showMode and not ClientProxy:CheckIfCanDrawArenaCard()))
        if AddSupport then
            local _, supportNum = ClientProxy:CheckIfCanAddArenaSupport(true)
            for i_12 = 1, supportNum do
                local skill = SkillObj.New({ skillId = 20000 })
                skill.arenaState = CommonConst.ArenaHeroState.AddSupport
                index = (index + 1)
                table.insert(data, 1, skill)
            end
        end
        self.ui.skillListCList:SetData(data, index)
        self.ui.skillListCList:GotoItemIdx((AddSupport and 1 or index))
        self.ui.skillListCList:UpdateListRange()
        self.ui.imgBgRightRTrans.gameObject:SetActive(0 < table.Length(data))
        self.ui.panelNoResultRTrans.gameObject:SetActive(table.Length(data) == 0 and 0 < #searchStr)
        self.ui.btnListRTrans.gameObject:SetActive(0 < table.Length(data))
        self.selectIndex = nil
        return
    end
end
SkillDetailInfoUI.RefreshSkillListWithoutSort = function(self, ret, doLocate)
    if not ret then
        return
    end
    local originSkillId = (tonumber(ret) and ret or (ret[1] and ret[1].key))
    if not originSkillId or self.usage == CommonConst.SkillUsage.Arena or self.usage == CommonConst.SkillUsage.SHTower or self.usage == CommonConst.SkillUsage.GVGOuterPrepare then
        return
    end
    local index = 0
    for v_8, v_9 in ipairs(self.curSkills) do
        if v_9.skillId == originSkillId then
            index = v_8
            break
        end
    end
    if 0 < index then
        local skill = ClientProxy:GetAvatarSkillBySkillID(originSkillId)
        if skill then
            self.curSkills[index]:InitFromData(skill:WritePropData())
            local selectIdx = (doLocate and index or self.ui.skillListCList.selectedIdx)
            self.ui.skillListCList:SetData(self.curSkills, selectIdx)
            if doLocate then
                self.ui.skillListCList:GotoItemIdx(index)
            end
        end
    end
end
SkillDetailInfoUI.RefreshRightPanel = function(self, oldIdx, newIdx)
    self.curSkill = self.curSkills[newIdx]
    if not self.curSkill then
        return
    end
    self.ui.normalRightRTrans.gameObject:SetActive(self.curSkill.arenaState ~= CommonConst.ArenaHeroState.AddSupport)
    self.ui.addSupportRightRTrans.gameObject:SetActive(self.curSkill.arenaState == CommonConst.ArenaHeroState.AddSupport)
    self.ui.btnLookBtn.gameObject:SetActive(self.curSkill.arenaState ~= CommonConst.ArenaHeroState.AddSupport)
    self.ui.btnAdvanceBtn.gameObject:SetActive(false)
    self.ui.btnSkillSkinBtn.gameObject:SetActive(false)
    self.ui.btnSetBtn.gameObject:SetActive(false)
    self.ui.btnExchangeBtn.gameObject:SetActive(false)
    self.ui.btnReplaceCopyBtn.gameObject:SetActive(false)
    self.ui.btnAddSupportBtn.gameObject:SetActive(self.curSkill.arenaState == CommonConst.ArenaHeroState.AddSupport)
    self.ui.btnReplaceSupportBtn.gameObject:SetActive((self.curSkill.arenaState == CommonConst.ArenaHeroState.Support and not self.showMode and ClientProxy:CheckIfCanChangeSupport(self.curSkill.skillId)))
    self.ui.btnCampResearchBtn.gameObject:SetActive(false)
    if self.curSkill.arenaState ~= CommonConst.ArenaHeroState.AddSupport then
        local userList = {}
        self.orignalLevel = (self.curSkill.level or 1)
        local skillId = self.curSkill.skillId
        userList = self.curSkill.userList
        self.userList = (userList or {})
        require("Data.skill.skills")
        local skillData = skills_skills[skillId]
        self.skillData = skillData
        self.ui.heroImage1Img.gameObject:SetActive(false)
        self.ui.txtContentHeroStateTxt.text = MessageMgr:FormatMessageByName("SkillDetailInfoUI_right_unUse")
        self.ui.btnGroupMaxRTrans.gameObject:SetActive(self.orignalLevel < 10)
        self.ui.ScrollViewSRect.verticalNormalizedPosition = 1
        local invalid = (self.curSkill.IsInTargetState and self.curSkill:IsInTargetState(CommonConst.SkillState.Invalid))
        if self.exchangeInfo then
            self.ui.btnExchangeBtn.gameObject:SetActive((self.showMode and not invalid))
        else
            self.ui.btnSetBtn.gameObject:SetActive((self.showMode and not invalid))
        end
        self:RefreshSkillDes()
        if not self.showMode and self.usage == CommonConst.SkillUsage.Normal then
            if self.curSkill.orderLevel < 5 and not self.curSkill:IsCopySkill() then
                local chipNeed = Util.Split(game_config_common_config.skill_upgrade_star_cost_chip.content, ",")
                local spend = tonumber(chipNeed[(self.curSkill.orderLevel + 1)])
                local has = ClientProxy:GetChipBySkillId(self.curSkill.skillId)
                local enough = spend <= has
                if enough then
                    self.ui.txtadvChipNumTxt.text = string.format("<color=#4CB48B>%s</color>/%s", has, spend)
                else
                    self.ui.txtadvChipNumTxt.text = string.format("<color=#F05656>%s</color>/%s", has, spend)
                end
                self.ui.btnAdvanceBtn.gameObject:SetActive(enough)
            end
            if self.curSkill:IsCopySkill() then
                local endTime = nil
                local canReplace = false
                if PromotionHelper:IsOpen() and self.curSkill:GetCopySkill() == CommonConst.CopySkillType.Jing then
                    local info = ClientProxy:GetPromotionLevelCopySkillBySkillId(skillId)
                    endTime = PromotionHelper:GetCopySkillNextChangeTime(info.lastSwitchTime)
                    canReplace = true
                else
                    if ClientProxy:IsOfficialSealSystemOpen() and self.curSkill:GetCopySkill() == CommonConst.CopySkillType.Jing then
                        local info = ClientProxy:GetOfficialSealCopySkillInfoBySkillId(skillId)
                        if info then
                            endTime = PromotionHelper:GetCopySkillNextChangeTime(info.lastSwitchTime)
                            canReplace = true
                        end
                    else
                        if self.curSkill:GetCopySkill() == CommonConst.CopySkillType.Ying then
                            local copySkillParams = Util.Split(game_config_common_config.copy_skill_choose_cost_and_cd.content, "|")
                            local copySkillCd = (copySkillParams[2] and tonumber(copySkillParams[2]) or 0)
                            endTime = (ClientProxy:GetLastSelectCopySkillTime(self.curSkill.skillId) + copySkillCd)
                            canReplace = HeroAndSkillHelper:GetYingCopySkillDropId(self.curSkill.skillId) ~= nil
                        else
                            if self.curSkill:GetCopySkill() == CommonConst.CopySkillType.Jing then
                                endTime = (ClientProxy:GetLastSelectCopySkillTime(self.curSkill.skillId) + tonumber(game_config_common_config.jing_copy_skill_refresh_time.content))
                                canReplace = HeroAndSkillHelper:GetYingCopySkillDropId(self.curSkill.skillId) ~= nil
                            end
                        end
                    end
                end
                if canReplace then
                    local isInCd = TimeHelper:GetCurTimestamp() < endTime
                    self.ui.txtReplaceTimeCDText:SetEndTime(endTime)
                    self.ui.txtReplaceTimeCDText.uiObj:SetActive(isInCd)
                    self.ui.btnReplaceCopyBtn.transform:SetChildrenGray(isInCd)
                    self.ui.btnReplaceCopyBtn.interactable = not isInCd
                    self.ui.btnReplaceCopyBtn.gameObject:SetActive(true)
                end
            end
            local specialSkillType = self.curSkill:GetSpecialSkillType()
            if specialSkillType == CommonConst.SpecialSkillType.Group or specialSkillType == CommonConst.SpecialSkillType.Army then
                self.ui.btnCampResearchBtn.gameObject:SetActive(true)
            end
        end
        if self.usage == CommonConst.SkillUsage.Normal then
            local appearanceList = ClientProxy:GetSkillSkinListByID(self.curSkill.skillId)
            if appearanceList and next(appearanceList) then
                self.ui.btnSkillSkinBtn.gameObject:SetActive(true)
                local info = ClientProxy:GetMySkillUseSkinInfo(self.curSkill.skillId)
                local useSkin = (info and 0 < info.skinId)
                self.ui.imgActiveRTrans.gameObject:SetActive(useSkin)
                local skinRedDotValue = ClientRedDotMgr:GetValue("skillAppearance", { [1] = self.curSkill.skillId })
                self.ui.imgSkillSkinRedDotRedDotNode.gameObject:SetActive((skinRedDotValue and 0 < skinRedDotValue))
            end
            ClientProxy:DelOneSkillRedDot(self.curSkill, "advance", true)
        end
    end
    local lookBtnWidth = 306
    if self.ui.btnAdvanceBtn.gameObject.activeSelf or self.ui.btnSetBtn.gameObject.activeSelf or self.ui.btnAddSupportBtn.gameObject.activeSelf or self.ui.btnReplaceSupportBtn.gameObject.activeSelf or self.ui.btnReplaceCopyBtn.gameObject.activeSelf or self.ui.btnCampResearchBtn.gameObject.activeSelf or self.ui.btnExchangeBtn.gameObject.activeSelf then
        lookBtnWidth = 240
    end
    self.ui.btnLookBtn.transform.sizeDelta = V2(lookBtnWidth, self.ui.btnLookBtn.transform.sizeDelta.y)
    local cost = ClientProxy:GetSkillResetCost()
    cost = (cost[1] and cost[1].count or 0)
    self.ui.imgFreeRTrans.gameObject:SetActive(self.usage == CommonConst.SkillUsage.Normal and 1 < self.orignalLevel and cost == 0)
end
SkillDetailInfoUI.OnResharpBtnBtnClick = function(self)
    if self.orignalLevel <= 1 then
        MessageMgr:ShowMessage(MessageMgr:FormatMessageByName("itemRender_reset"))
    else
        if ClientProxy:IsNewPlayer() then
            ClientProxy:RPCResetAvatarSkill(self.curSkill.skillId, self.orignalLevel)
        else
            UIMgr:ShowUI("SkillResetWndUI", function(ui)
                ui:SetSkillId(self.curSkill.skillId, self.curSkill)
            end)
        end
        return
    end
end
SkillDetailInfoUI.OnBtnLookBtnClick = function(self)
    if not self.curSkill then
    else
        UIMgr:ShowUI("BaoWuUI", function(sdu)
            if self.heroUniqueID and self.pos then
                local _tbl_1 = {}
                _tbl_1.isExchangeMode = self.exchangeInfo ~= nil
                sdu:SetData({ skill = self.curSkill, heroUniqueID = self.heroUniqueID, pos = self.pos }, self.usage, nil, _tbl_1)
            else
                if self.usage == CommonConst.SkillUsage.ArenaPreview or self.usage == CommonConst.SkillUsage.SwordGuardPreview then
                    sdu:SetPreviewData(self.curSkill)
                else
                    sdu:SetData({ skill = self.curSkill }, self.usage)
                end
            end
        end)
        return
    end
end
SkillDetailInfoUI.OnPreviewToggleTogChange = function(self, isOn, i)
    if isOn then
        self.lookMax = i == 2
        self:RefreshSkillDes()
        self:OnRefreshSkillScrollList()
    end
end
SkillDetailInfoUI.OnBtnSkillSkinBtnClick = function(self)
    if not self.curSkill or self.usage ~= CommonConst.SkillUsage.Normal then
    else
        UIMgr:ShowUI("SkillAppearanceUI", function(uiCls)
            uiCls:SetData(self.curSkill.skillId)
        end)
        return
    end
end
SkillDetailInfoUI.RefreshSkillDes = function(self)
    local skill = SkillObj.New(self.curSkill:WritePropData())
    if self.lookMax then
        skill.level = 10
        self.ui.SkillBigRenderSRender:SetData(skill)
        self.ui.txtContentRightTxt.text = HeroAndSkillHelper:SkillDescriptionClr(skill)
    else
        self.ui.SkillBigRenderSRender:SetData(skill)
        self.ui.txtContentRightTxt.text = HeroAndSkillHelper:SkillDescriptionClr(skill)
    end
end
SkillDetailInfoUI.OnBtnLibraryBtnClick = function(self)
    UIMgr:ShowUI("SkillLibraryUI")
end
SkillDetailInfoUI.OnBtnPreviewBtnClick = function(self)
    local heros = ClientProxy:GetLineupPreviewHeroList()
    local skills = ClientProxy:GetLineupPreviewSkillList()
    UIMgr:ShowUI("RecruitPreviewUI", function(uiCls)
        uiCls.type = 2
        uiCls:SetShowType(CommonConst.RecruitPreviewShowType.LineupPreview)
        uiCls:SetHeroAndSkillData(heros, skills)
    end)
end
SkillDetailInfoUI.OnBtnAppearanceShopBtnClick = function(self)
    GoToMgr:GotoMainCitySkin(nil, CommonConst.AppearanceType.SkillSkin)
end
SkillDetailInfoUI.SetShowMode = function(self, mode, usage)
    self.showMode = mode
    self.usage = (usage or self.usage)
    self.heroUniqueID = nil
    self.pos = nil
    self.exchangeInfo = nil
end
SkillDetailInfoUI.ForHeroEquipSkill = function(self, heroUniqueID, pos, extraInfo)
    self.heroUniqueID = heroUniqueID
    self.pos = pos
    self.extraInfo = (extraInfo or {})
    local hero = ClientProxy:GetHeroByUniqueID(self.heroUniqueID)
    if hero then
        self.reqSkillInstallHistory = true
        ClientProxy:SRPC_GetHeroSkillInstallHistory(hero:GetHeroId())
    else
        if heros_heros[self.heroUniqueID] then
            self.reqSkillInstallHistory = true
            ClientProxy:SRPC_GetHeroSkillInstallHistory(self.heroUniqueID)
        end
    end
end
SkillDetailInfoUI.ForHeroExchangeSkill = function(self, heroUniqueID, pos, exchangeInfo)
    self.heroUniqueID = heroUniqueID
    self.pos = pos
    self.exchangeInfo = { oldSkillId = exchangeInfo.oldSkillId, oldSkillLevel = exchangeInfo.oldSkillLevel }
    self.extraInfo = (exchangeInfo or {})
    local hero = ClientProxy:GetHeroByUniqueID(self.heroUniqueID)
    if hero then
        self.reqSkillInstallHistory = true
        ClientProxy:SRPC_GetHeroSkillInstallHistory(hero:GetHeroId())
    else
        if heros_heros[self.heroUniqueID] then
            self.reqSkillInstallHistory = true
            ClientProxy:SRPC_GetHeroSkillInstallHistory(self.heroUniqueID)
        end
    end
end
SkillDetailInfoUI.OnBtnGetSkillBtnClick = function(self)
    UIMgr:ShowUI("RecruitUI")
end
SkillDetailInfoUI.OnBtnSetBtnClick = function(self)
    local hero = ClientProxy:GetHeroByUniqueID(self.heroUniqueID)
    if self.usage == CommonConst.SkillUsage.Arena then
        hero = ClientProxy:GetArenaHeroByHeroID(self.heroUniqueID, true)
    else
        if self.usage == CommonConst.SkillUsage.LineupAssistant then
            hero = ClientProxy:GetShareLineUpHeroByHeroID(self.heroUniqueID)
        else
            if self.usage == CommonConst.SkillUsage.SHTower then
                hero = ClientProxy:GetSHTowerHero(self.heroUniqueID)
            else
                if self.usage == CommonConst.SkillUsage.GVGOuterPrepare then
                    hero = ClientProxy:GVG_GetPrepareHeroByHeroId(self.heroUniqueID)
                else
                    if self.usage == CommonConst.SkillUsage.MailLineUpAssistant then
                        hero = ClientProxy:MailLineUp_GetShareLineUpHeroByHeroID(self.extraInfo.teamIndex, self.heroUniqueID)
                    else
                        if self.usage == CommonConst.SkillUsage.SwordGuard then
                            hero = ClientProxy:SwordGuard_GetPrepareHeroByHeroId(self.heroUniqueID)
                        end
                    end
                end
            end
        end
    end
    if not hero then
    else
        if not (Util.CheckSkillCanEquipByArms(ArmsAdvancedHelper:GetArmyAdvancedIdForHero(hero), self.skillData)) then
            MessageMgr:ShowMessageByName("BaoWu_CannotEquip")
            return
        end
        if 0 < table.Length(self.userList) then
            local targetHero = nil
            if self.usage == CommonConst.SkillUsage.Arena then
                targetHero = ClientProxy:GetArenaHeroByHeroID(self.userList[1], true)
            else
                if self.usage == CommonConst.SkillUsage.LineupAssistant then
                    targetHero = ClientProxy:GetShareLineUpHeroByHeroID(self.userList[1])
                else
                    if self.usage == CommonConst.SkillUsage.SHTower then
                        targetHero = ClientProxy:GetSHTowerHero(self.userList[1])
                    else
                        if self.usage == CommonConst.SkillUsage.GVGOuterPrepare then
                            targetHero = ClientProxy:GVG_GetPrepareHeroByHeroId(self.userList[1])
                        else
                            if self.usage == CommonConst.SkillUsage.MailLineUpAssistant then
                                targetHero = ClientProxy:MailLineUp_GetShareLineUpHeroByHeroID(self.extraInfo.teamIndex, self.userList[1])
                            else
                                if self.usage == CommonConst.SkillUsage.SwordGuard then
                                    targetHero = ClientProxy:SwordGuard_GetPrepareHeroByHeroId(self.userList[1])
                                else
                                    targetHero = ClientProxy:GetHeroByUniqueID(self.userList[1])
                                end
                            end
                        end
                    end
                end
            end
            local heroName = ""
            if hero then
                heroName = Util.New_GetHeroNameColorByHeroID(hero:GetHeroId()) .. heros_heros[hero:GetHeroId()].name .. "</color>"
            end
            local args = { color1 = Util.New_GetHeroNameColorByHeroID(targetHero:GetHeroId()), color2 = Util.GetSkillNameColorBySkillID(self.skillData.ID), color3 = Util.New_GetHeroNameColorByHeroID(hero:GetHeroId()), equiphero = Util.New_GetHeroNameColorByHeroID(targetHero:GetHeroId()) .. heros_heros[targetHero:GetHeroId()].name .. "</color>", skill = self.skillData.name, hero = heroName }
            local str = MessageMgr:FormatMessageByName("BaoWu_EquipGiveTips", args)
            local subStr = nil
            MessageMgr:ShowMessageBox(str, subStr, function()
                if self.usage == CommonConst.SkillUsage.Arena then
                    ClientProxy:SRPC_YanWuHeroAdjustSkill(self.heroUniqueID, self.curSkill.skillId, self.pos)
                else
                    if self.usage == CommonConst.SkillUsage.LineupAssistant then
                        ClientProxy:InstallLineUpHeroSkill(hero, self.pos, self.curSkill)
                    else
                        if self.usage == CommonConst.SkillUsage.SHTower then
                            ClientProxy:DRPC_SHTower_AdjustHeroSkill(self.heroUniqueID, self.curSkill.skillId, self.pos)
                        else
                            if self.usage == CommonConst.SkillUsage.GVGOuterPrepare then
                                ClientProxy:GVG_PrepareInstallSkill(self.heroUniqueID, self.curSkill.skillId, self.pos, true)
                            else
                                if self.usage == CommonConst.SkillUsage.MailLineUpAssistant then
                                    ClientProxy:MailLiueUp_InstallLineUpHeroSkill(self.extraInfo.teamIndex, hero, self.pos, self.curSkill)
                                else
                                    if self.usage == CommonConst.SkillUsage.SwordGuard then
                                        ClientProxy:SwordGuard_PrepareInstallSkill(self.heroUniqueID, self.curSkill.skillId, self.pos, true)
                                    else
                                        ClientProxy:ReqHeroInstallSkill(self.heroUniqueID, self.pos, self.curSkill.skillId)
                                    end
                                end
                            end
                        end
                    end
                end
                self:Hide()
            end, function() end)
        else
            if self.usage == CommonConst.SkillUsage.Arena then
                ClientProxy:SRPC_YanWuHeroAdjustSkill(self.heroUniqueID, self.curSkill.skillId, self.pos)
            else
                if self.usage == CommonConst.SkillUsage.LineupAssistant then
                    ClientProxy:InstallLineUpHeroSkill(hero, self.pos, self.curSkill)
                else
                    if self.usage == CommonConst.SkillUsage.SHTower then
                        ClientProxy:DRPC_SHTower_AdjustHeroSkill(self.heroUniqueID, self.curSkill.skillId, self.pos)
                    else
                        if self.usage == CommonConst.SkillUsage.GVGOuterPrepare then
                            ClientProxy:GVG_PrepareInstallSkill(self.heroUniqueID, self.curSkill.skillId, self.pos, true)
                        else
                            if self.usage == CommonConst.SkillUsage.MailLineUpAssistant then
                                ClientProxy:MailLiueUp_InstallLineUpHeroSkill(self.extraInfo.teamIndex, hero, self.pos, self.curSkill)
                            else
                                if self.usage == CommonConst.SkillUsage.SwordGuard then
                                    ClientProxy:SwordGuard_PrepareInstallSkill(self.heroUniqueID, self.curSkill.skillId, self.pos, true)
                                else
                                    ClientProxy:ReqHeroInstallSkill(self.heroUniqueID, self.pos, self.curSkill.skillId)
                                end
                            end
                        end
                    end
                end
            end
            self:Hide()
        end
        return
    end
end
SkillDetailInfoUI.OnTxtContentRightTmpLinkClick = function(self, linkId, pos)
    if skills_tag[linkId] then
        UIMgr:ShowUI("TipsUI", function(cls)
            local tipsData = { tipsType = CommonConst.TipsType.CommonInfo, commonInfo = { title = "", desc = skills_tag[linkId].description }, tipsDirection = CommonConst.TipsDirection.LeftDown }
            cls:InitTips(tipsData, V2(pos.x, (pos.y - 28)))
        end)
    else
        UIUtil:OnClickTMPLink(linkId, pos)
    end
end
SkillDetailInfoUI.OnBtnAdvanceBtnClick = function(self)
    if self.advanceLock then
        return
    end
    ClientProxy:DelOneSkillRedDot(self.curSkill, "advance", true)
    ClientProxy:RPCUpgradeAvatarSkillOrder({ [1] = { key = self.curSkill.skillId, val = (self.curSkill:GetOrderLevel() + 1) } })
    self.advanceLock = true
end
SkillDetailInfoUI.OnFilterBtnBtnClick = function(self)
    if self.ui.SkillScreenRenderSRender.uiObj.activeSelf then
        self.ui.SkillScreenRenderSRender.uiObj:SetActive(false)
        return
    end
    self.ui.SkillScreenRenderSRender.uiObj:SetActive(true)
end
SkillDetailInfoUI.OnBgBtnClick = function(self)
    self.ui.SkillScreenRenderSRender.uiObj:SetActive(false)
end
SkillDetailInfoUI.FilterSkill = function(self)
    self.ui.searchMemberInputFieldInput.text = ""
    self.ui.dropdownDrop:SetValueWithoutNotify(0)
    self.classify = self.classifyList.whole
    self.selectIndex = 1
    self:OnRefreshSkillScrollList()
end
SkillDetailInfoUI.OnSearchMemberBtBtnClick = function(self) end
SkillDetailInfoUI.OnBtnAddSupportBtnClick = function(self)
    if self.usage == CommonConst.SkillUsage.Arena and not ClientProxy:IfCanEditArenaTeam() then
        MessageMgr:ShowMessageByName("ArenaMainFlowUI_team_is_lock_tip")
    else
        local _, supportSkillNum, extraSupportNum = ClientProxy:CheckIfCanAddArenaSupport(true)
        UIMgr:HideUI("SkillLibraryUI")
        UIMgr:ShowUI("SkillLibraryUI", function(ui)
            ui:SetUsage(CommonConst.SkillUsage.ArenaAddSupport)
            if (supportSkillNum - extraSupportNum) >= self.ui.skillListCList:GetSelectedIdx() or not CommonConst.HeroQuality.A then
            end
            ui.supportQuality = self.ui.skillListCList:GetSelectedIdx()
        end)
        return
    end
end
SkillDetailInfoUI.OnBtnReplaceSupportBtnClick = function(self)
    if self.usage == CommonConst.SkillUsage.Arena and not ClientProxy:IfCanEditArenaTeam() then
        MessageMgr:ShowMessageByName("ArenaMainFlowUI_team_is_lock_tip")
    else
        local isExtra = ClientProxy:GetArenaSkillBySkillID(self.curSkill.skillId):CheckIsExtraSupportViaStrategy()
        UIMgr:HideUI("SkillLibraryUI")
        UIMgr:ShowUI("SkillLibraryUI", function(ui)
            ui:SetUsage(CommonConst.SkillUsage.ArenaAddSupport, self.curSkill.skillId)
            ui.supportQuality = (isExtra and CommonConst.HeroQuality.A or CommonConst.HeroQuality.S)
        end)
        return
    end
end
SkillDetailInfoUI.OnArenaSupportChangeRet = function(self, skillId)
    if self.usage ~= CommonConst.SkillUsage.Arena then
        return
    end
    self:RefreshData()
    self.selectIndex = 1
    for v_5, v_6 in ipairs(Util.SortSkillDetail(self.grasped)) do
        if v_6.skillId == skillId then
            self.selectIndex = v_5
            break
        end
    end
    self:OnRefreshSkillScrollList()
end
SkillDetailInfoUI.OnBtnReplaceCopyBtnClick = function(self)
    if not self.curSkill then
    else
        if PromotionHelper:IsOpen() and self.curSkill:GetCopySkill() == CommonConst.CopySkillType.Jing then
            local info = ClientProxy:GetPromotionLevelCopySkillBySkillId(self.curSkill.skillId)
            local dropId = PromotionHelper:GetPromotionCopySkillDropId(ClientProxy.faction, info.level)
            ClientProxy:TryChooseOrSwitchCopySkill(info.level, dropId, 1)
            return
        end
        if ClientProxy:IsOfficialSealSystemOpen() and self.curSkill:GetCopySkill() == CommonConst.CopySkillType.Jing then
            local info = ClientProxy:GetOfficialSealCopySkillInfoBySkillId(self.curSkill.skillId)
            if info then
                local dropId = official_seal_official_level[info.level].jing_skill_drop_id
                ClientProxy:TryChooseOrSwitchOfficialSealCopySkill(info.level, dropId)
                return
            end
        end
        if self.curSkill:GetCopySkill() == CommonConst.CopySkillType.Ying or self.curSkill:GetCopySkill() == CommonConst.CopySkillType.Jing then
            local copySkillItemId = nil
            local copySkillDropId = HeroAndSkillHelper:GetYingCopySkillDropId(self.curSkill.skillId)
            for v_6, v_7 in pairs(item_item) do
                if v_7.effect_type == CommonConst.ItemEffectType.PlayerChooseCopySkill and v_7.effect_args and v_7.effect_args[1] == copySkillDropId then
                    copySkillItemId = v_7.id
                    break
                end
            end
            if not copySkillItemId then
                return
            end
            local chooseType = CommonConst.ChooseObjectUIType.ReplaceCopySkill
            if self.curSkill:GetCopySkill() == CommonConst.CopySkillType.Jing and not ClientProxy.lastSelectCopySkillTimes[self.curSkill.skillId] then
                chooseType = CommonConst.ChooseObjectUIType.SelectCopySkill
            end
            local _tbl_1 = {}
            _tbl_1.isFirstJingCopy = chooseType == CommonConst.ChooseObjectUIType.SelectCopySkill
            UIMgr:ShowUI("ChooseObjectUI", function(cls)
                cls:SetData(data, chooseType)
            end)
            local data = { count = 1, id = copySkillItemId, sourceId = self.curSkill.skillId, extraInfo = _tbl_1 }
            return
        end
        return
    end
end
SkillDetailInfoUI.OnBtnCampResearchBtnClick = function(self)
    if not self.curSkill then
        return
    end
    local specialSkillType = self.curSkill:GetSpecialSkillType()
    if specialSkillType == CommonConst.SpecialSkillType.Army then
        UIMgr:ShowUI("ArmySkillMainUI")
    else
        UIMgr:ShowUI("W7_CampSkillMainUI")
    end
end
SkillDetailInfoUI.OnBtnExchangeBtnClick = function(self)
    if not self.curSkill or not self.exchangeInfo then
    else
        local hero = ClientProxy:GetHeroByUniqueID(self.heroUniqueID)
        if not hero then
            return
        end
        if not (Util.CheckSkillCanEquipByArms(ArmsAdvancedHelper:GetArmyAdvancedIdForHero(hero), self.skillData)) then
            MessageMgr:ShowMessageByName("BaoWu_CannotEquip")
            return
        end
        if self.curSkill.skillId == self.exchangeInfo.oldSkillId then
            MessageMgr:ShowMessageByName("SkillExchangeWndUI_same_skill")
            return
        end
        local sourceHeroUniqueID = nil
        local sourcePos = nil
        if self.curSkill:GetUserList() and 0 < table.Length(self.curSkill:GetUserList()) then
            sourceHeroUniqueID = self.curSkill:GetUserList()[1]
            local sourceHero = ClientProxy:GetHeroByUniqueID(sourceHeroUniqueID)
            if sourceHero then
                sourcePos = sourceHero:GetSkillPosById(self.curSkill.skillId)
            end
        end
        UIMgr:ShowUI("SkillExchangeWndUI", function(wnd)
            wnd:SetData({ heroUniqueID = self.heroUniqueID, pos = self.pos, oldSkillId = self.exchangeInfo.oldSkillId, oldSkillLevel = self.exchangeInfo.oldSkillLevel, newSkillId = self.curSkill.skillId, newSkillLevel = self.curSkill.level, sourceHeroUniqueID = sourceHeroUniqueID, sourcePos = sourcePos })
        end)
        return
    end
end
SkillDetailInfoUI.OnOrientationChange = function(self, orientationNew)
    SkillDetailInfoUI.super.OnOrientationChange(self, orientationNew)
    UIMgr:HideUI("TipsUI")
end
return SkillDetailInfoUI
