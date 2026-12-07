-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\UI\Control\BaoWuUI.lua
local SeasonHelper = require("CommonHelper.SeasonHelper")
local BaoWuBaseUI = require("UI.Control.BaseControl.BaoWuBaseUI")
local V2 = CS.UnityEngine.Vector2
local SkillObj = require("heros.SkillObj")
local ArmsAdvancedHelper = require("heros.ArmsAdvancedHelper")
local GVGHelper = require("GVG.GVGHelper")
local ErrorCodeHelper = require("CommonHelper.ErrorCodeHelper")
local BaoWuUI = BaseClass("BaoWuUI", BaoWuBaseUI)
BaoWuUI.OnInit = function(self)
    self.fullLevelView = false
    self.advanceLock = false
    self.upgradeLock = false
    self.heroID = nil
    self.heroUniqueID = nil
    self.orignalLevel = nil
    self.orignalOrderLevel = nil
    self.position = nil
    self.canUpgrade = false
    self.showLevel = nil
    self.usage = CommonConst.SkillUsage.Normal
    self.maxConstLevel = CommonConst.SkillMaxLevel
    self.maxLevel = self.maxConstLevel
    self.canSwitchInTeam = false
    self.arenaTrickIndex = nil
    self.supportQuality = nil
    self.hero = nil
    self.extraInfo = {}
    GameEvent:Register(GameEvent.ON_MONEY_CHANGED, self, self.OnRefreshConsume)
    GameEvent:Register(GameEvent.ON_HERO_UNINSTALL_SKILL_SUCCESS, self, self.OnBtnCloseBtnClick)
    GameEvent:Register(GameEvent.ON_UPGRADE_SKILL_SUCCESS, self, self.OnSkillLevelUp)
    GameEvent:Register(GameEvent.ON_ADVANCE_SKILL_SUCCESS, self, self.OnSkillAdvance)
    GameEvent:Register(GameEvent.ON_ADVANCE_SKILL_RET, self, function()
        self.advanceLock = false
    end)
    GameEvent:Register(GameEvent.ON_UPDATE_SKILL_RET, self, function()
        self.upgradeLock = false
    end)
    GameEvent:Register(GameEvent.ON_SUPPORT_CHANGE_SUCCESS, self, function(self)
        if self.usage == CommonConst.SkillUsage.ArenaAddSupport then
            self:Hide()
        end
    end)
    GameEvent:Register(GameEvent.ON_APPEARANCE_INFO_CHANGE, self, self.OnSkillAppearanceUpdate)
    GameEvent:Register(GameEvent.ON_SKILL_USE_APPEARANCE, self, self.OnSkillAppearanceUpdate)
    GameEvent:Register(GameEvent.ON_AVATAR_SKILL_LIST_CHANGE, self, self.OnSkillListChange)
    ClientRedDotMgr:Register("skillAdvance", {}, self, self.ui.advanceRedDotRedDotNode.gameObject)
    ClientRedDotMgr:Register("skillAppearance", nil, self, self.ui.imgSkillSkinRedDotRedDotNode.gameObject)
end
BaoWuUI.OnShow = function(self)
    self.ui.btnAnniuBtn.gameObject:SetActive(false)
    self:Refresh()
end
BaoWuUI.ShowArms = function(self)
    local config = skills_skills[self.skillId]
    if not config then
        return
    end
    if not config.learn_condition then
        return
    end
    for i_5 = 1, 4 do
        self.ui.learnCorps[i_5].imgIconBgRTrans.gameObject:SetActive(false)
    end
    local arms = Util.Split(config.learn_condition, "|")
    for v_6, v_7 in pairs(arms) do
        self.ui.learnCorps[tonumber(v_7)].imgIconBgRTrans.gameObject:SetActive(true)
    end
end
BaoWuUI.Refresh = function(self)
    self:ShowArms()
    self:RefreshInfo()
    self:OnRefreshConsume()
    self:RefreshSwitchBtn()
    ClientProxy:RefreshSkillDetailRedDot(self.skill.skillId)
end
BaoWuUI.GetPreSkill = function(self)
    if not self.canSwitchInTeam then
    else
        local skillList = self:GetSkillListInTeam()
        if skillList then
            local idx = table.Index(skillList, self.skillId, function(target)
                return target.id == self.skillId
            end)
            if idx then
                return skillList[(idx - 1)]
            end
        end
        return nil
    end
    return self.canSwitchInTeam
end
BaoWuUI.GetNextSkill = function(self)
    if not self.canSwitchInTeam then
    else
        local skillList = self:GetSkillListInTeam()
        if skillList then
            local idx = table.Index(skillList, self.skillId, function(target)
                return target.id == self.skillId
            end)
            if idx then
                return skillList[(idx + 1)]
            end
        end
        return nil
    end
    return self.canSwitchInTeam
end
BaoWuUI.RefreshSwitchBtn = function(self)
    self.ui.preBtnBtn.gameObject:SetActive(self:GetPreSkill())
    self.ui.afterBtnBtn.gameObject:SetActive(self:GetNextSkill())
end
BaoWuUI.OnHide = function(self)
    if self.hideCallback then
        self.hideCallback()
        self.hideCallback = nil
    end
end
BaoWuUI.OnUnInit = function(self) end
BaoWuUI.OnImgBgBtnClick = function(self)
    self:Hide()
end
BaoWuUI.OnBtnCloseBtnClick = function(self)
    self:Hide()
end
BaoWuUI.OnResharpBtnBtnClick = function(self)
    if self.position and self.position == 1 then
        if self.usage ~= CommonConst.SkillUsage.Normal then
            return
        end
        if self.heroUniqueID then
            local team = ClientProxy:GetArmyTeamByHeroUniqueID(self.heroUniqueID)
            if team then
                local code = ErrorCodeHelper:CheckArmyOperate(nil, team, CommonConst.ArmyOperateType.ResetSkill)
                if code ~= ErrCode.SUCCESS then
                    MessageMgr:ShowErrorCode(code)
                    return
                end
            end
        end
        if ClientProxy:IsNewPlayer() then
            ClientProxy:RPCHeroResetSkill(self.heroUniqueID, self.skill.level)
        else
            UIMgr:ShowUI("SkillResetWndUI", function(ui)
                ui:SetHeroUniqueId(self.heroUniqueID, self.skill)
            end)
        end
    else
        if self.usage ~= CommonConst.SkillUsage.Normal then
            return
        end
        if ClientProxy:IsNewPlayer() then
            ClientProxy:RPCResetAvatarSkill(self.skillId, self.skill.level)
        else
            UIMgr:ShowUI("SkillResetWndUI", function(ui)
                ui:SetSkillId(self.skillId, self.skill)
            end)
        end
    end
end
BaoWuUI.OnBtnAnniuBtnClick = function(self) end
BaoWuUI.OnTxtNeiRongTmpLinkClick = function(self, linkId, pos)
    if skills_tag[linkId] then
        UIMgr:ShowUI("TipsUI", function(cls)
            local tipsData = { tipsType = CommonConst.TipsType.CommonInfo, commonInfo = { title = "", desc = skills_tag[linkId].description }, tipsDirection = CommonConst.TipsDirection.RightDown }
            cls:InitTips(tipsData, V2(pos.x, (pos.y - 28)))
        end)
    else
        UIUtil:OnClickTMPLink(linkId, pos, nil, nil, { level = self.orignalLevel, orderLevel = self.orignalOrderLevel })
    end
end
BaoWuUI.OnBtnSkillSkinBtnClick = function(self)
    if not self.skill or self.usage ~= CommonConst.SkillUsage.Normal then
    else
        UIMgr:ShowUI("SkillAppearanceUI", function(uiCls)
            uiCls:SetData(self.skillId)
        end)
        return
    end
end
BaoWuUI.OnTxtHeroNameBtnClick = function(self)
    if self.heroUniqueID then
    else
        local hero = ClientProxy:GetHeroByUniqueID(self.userList[1])
        if self.usage == CommonConst.SkillUsage.Arena then
            hero = ClientProxy:GetArenaHeroByHeroID(self.userList[1], true)
        else
            if self.usage == CommonConst.SkillUsage.SHTower then
                hero = ClientProxy:GetSHTowerHero(self.userList[1])
            else
                if self.uasge == CommonConst.SkillUsage.GVGOuterPrepare then
                    hero = ClientProxy:GVG_GetPrepareHeroByHeroId(self.userList[1])
                end
            end
        end
        if hero then
            UIMgr:HideUI("HeroDetailUI")
            UIMgr:ShowUI("HeroDetailUI", function(hdu)
                hdu:SetUsage(self.usage)
                hdu:SetHeroDetailData(hero, CommonConst.HeroLibraryUsage.Normal, true)
            end)
            self:Hide()
        end
        return
    end
end
BaoWuUI.OnPreviewToggleTogChange = function(self, isOn, i)
    if self.orignalLevel == self.maxLevel then
        return
    end
    self.fullLevelView = (isOn and i == 2)
    if not self.fullLevelView then
        self.showLevel = (self.orignalLevel + 1)
    else
        self.showLevel = self.maxLevel
    end
    local showSkill = SkillObj.New(self.skill:WritePropData())
    if self.fullLevelView then
        showSkill.level = self.showLevel
    end
    self.ui.SkillBigRenderSRender:SetData(showSkill)
    self.ui.txtLevelRightTxt.text = MessageMgr:FormatMessageByName("BuildingUpgradeUI_lvl", { level = self.showLevel })
    if self.skillData.skill_probability_levelup ~= 0 then
        self.ui.txtFaDongNum1Txt.text = HeroAndSkillHelper:CalLaunchProbability(self.skillId, self.orignalLevel, self.orignalOrderLevel)
        self.ui.txtFaDongNum2Txt.text = HeroAndSkillHelper:CalLaunchProbability(self.skillId, self.showLevel, self.orignalOrderLevel)
    end
    self.ui.txtNeiRongTxt.text = HeroAndSkillHelper:SkillDescriptionClr(self.skill, self.showLevel, self.orignalOrderLevel, self.hero)
end
BaoWuUI.OnBtnCustomHeroTrainBtnClick = function(self)
    UIMgr:ShowUI("CustomHeroTrainUI", function(uiCls)
        uiCls:SetData(ClientConst.CustomHeroTrainUIType.Skill)
    end)
    self:Hide()
end
BaoWuUI.OnUnequipLeftBtnBtnClick = function(self)
    if self.usage == CommonConst.SkillUsage.Arena and not ClientProxy:IfCanEditArenaTeam() then
        MessageMgr:ShowMessageByName("ArenaMainFlowUI_team_is_lock_tip")
    else
        local hero = ClientProxy:GetHeroByUniqueID(self.heroUniqueID)
        if self.usage == CommonConst.SkillUsage.Arena then
            hero = ClientProxy:GetArenaHeroByHeroID(self.userList[1], true)
            ClientProxy:SRPC_YanWuHeroAdjustSkill(self.heroUniqueID, 0, self.position)
            self:Hide()
            return
        else
            if self.usage == CommonConst.SkillUsage.LineupAssistant then
                hero = ClientProxy:GetShareLineUpHeroByHeroID(self.userList[1])
            else
                if self.usage == CommonConst.SkillUsage.MailLineUpAssistant then
                    hero = ClientProxy:MailLineUp_GetShareLineUpHeroByHeroID(self.extraInfo.teamIndex, self.userList[1])
                else
                    if self.usage == CommonConst.SkillUsage.SHTower then
                        hero = ClientProxy:GetSHTowerHero(self.userList[1])
                        ClientProxy:DRPC_SHTower_AdjustHeroSkill(self.heroUniqueID, 0, self.position)
                        self:Hide()
                        return
                    else
                        if self.usage == CommonConst.SkillUsage.GVGOuterPrepare then
                            ClientProxy:GVG_PrepareInstallSkill(self.heroUniqueID, self.skillId, self.position, false)
                            self:Hide()
                            return
                        else
                            if self.usage == CommonConst.SkillUsage.SwordGuard then
                                ClientProxy:SwordGuard_PrepareInstallSkill(self.heroUniqueID, self.skillId, self.position, false)
                                self:Hide()
                                return
                            end
                        end
                    end
                end
            end
        end
        local heroName = Util.New_GetHeroNameColorByHeroID(hero:GetHeroId()) .. heros_heros[hero:GetHeroId()].name .. "</color>"
        local skillName = HeroAndSkillHelper:FormatColorNameBySkillId(self.skillId)
        local showResetSkillTog = (ClientProxy:IsNewPlayer() and 1 < self.orignalLevel and self.usage == CommonConst.SkillUsage.Normal)
        MessageMgr:ShowMessageBox(MessageMgr:FormatMessageByName("Uninstall_skill_tip", { hero = heroName, skill = skillName }), nil, function()
            if self.usage == CommonConst.SkillUsage.LineupAssistant then
                ClientProxy:UnInstallLineUpHeroSkill(hero, self.position)
                self:Hide()
            else
                if self.usage == CommonConst.SkillUsage.MailLineUpAssistant then
                    ClientProxy:MailLineUp_UnInstallHeroSkill(self.extraInfo.teamIndex, hero, self.position)
                    self:Hide()
                else
                    if self.usage == CommonConst.SkillUsage.SHTower then
                        self:Hide()
                    else
                        ClientProxy:RPCHeroUnInstallSkill(self.heroUniqueID, self.position, CommonConst.SkillUsage.Normal)
                        if showResetSkillTog and UserData:GetPlayerBool("AutoResetSkill", false) then
                            self:OnResharpBtnBtnClick()
                        end
                    end
                end
            end
        end, function() end, nil, nil, nil, nil, nil, { showResetSkillTog = showResetSkillTog })
        return
    end
end
BaoWuUI.OnBtnAdvanceBtnClick = function(self)
    if self.usage ~= CommonConst.SkillUsage.Normal then
        return
    end
    ClientRedDotMgr:SetValue("skillAdvance", {}, 0)
    if self.position ~= 1 then
        if self.ui.btnAdvanceImg.isGray then
            MessageMgr:ShowErrorCode(ErrCode.AWAKE_HERO_NOT_ENOUGH)
            return
        end
        if self.advanceLock then
            return
        end
        ClientProxy:DelOneSkillRedDot(self.skill, "advance", true)
        ClientProxy:RPCUpgradeAvatarSkillOrder({ [1] = { key = self.skillId, val = (self.skill:GetOrderLevel() + 1) } })
        self.advanceLock = true
    end
end
BaoWuUI.OnUpgradeBtnBtnClick = function(self)
    if self.usage ~= CommonConst.SkillUsage.Normal or self.upgradeLock then
        return
    end
    if not self.canUpgrade then
        MessageMgr:ShowResourceTipsUI({ Util.GetCurrencyIdByField("copper") })
        return
    end
    self.upgradeLock = true
    if self.position == 1 then
        ClientProxy:RPCUpgradeHeroInitSkill(self.heroUniqueID, (self.orignalLevel + 1))
    else
        ClientProxy:RPCUpgradeAvatarSkill(self.skillId, (self.orignalLevel + 1))
    end
    UIAudio:PlayAudio(AudioConst.Play_skill_up)
end
BaoWuUI.OnFastUpBtnBtnClick = function(self)
    if not self.canUpgrade then
        MessageMgr:ShowResourceTipsUI({ Util.GetCurrencyIdByField("copper") })
        return
    end
    local targetLevel = (self.orignalLevel + 1)
    local curCopper = ClientProxy:GetMoneyByField("copper")
    for i_6 = (self.orignalLevel + 1), CommonConst.SkillMaxLevel do
        local need = ClientProxy:GetNeedSkillCooper(self.skillData, self.orignalLevel, i_6)
        if need <= curCopper then
            targetLevel = i_6
        end
    end
    self.upgradeLock = true
    if self.position == 1 then
        ClientProxy:RPCUpgradeHeroInitSkill(self.heroUniqueID, targetLevel)
    else
        ClientProxy:RPCUpgradeAvatarSkill(self.skillId, targetLevel)
    end
    UIAudio:PlayAudio(AudioConst.Play_skill_up)
end
BaoWuUI.OnSkillLevelUp = function(self, skillId)
    if self.skillId ~= skillId then
        return
    end
    local skill = nil
    if self.heroUniqueID then
        local hero = ClientProxy:GetHeroByUniqueID(self.heroUniqueID)
        skill = hero:GetHeroClientSkillByPos(self.position)
    else
        skill = ClientProxy:GetAvatarSkillBySkillID(self.skillId)
    end
    if skill then
        if self.orignalLevel and self.orignalLevel < skill.level then
            self.ui.levelUpEffectRTrans.gameObject:SetActive(false)
            self.ui.levelUpEffectRTrans.gameObject:SetActive(true)
        end
        self:SetOrignalLevel(skill.level)
        self.skill.level = skill.level
        self:RefreshInfo()
        self:OnRefreshConsume()
    end
end
BaoWuUI.OnSkillAdvance = function(self, skills)
    local isSelf = false
    for v_6, v_7 in pairs(skills) do
        if v_7.key == self.skillId then
            isSelf = true
            break
        end
    end
    if not isSelf then
        return
    end
    UIAudio:PlayAudio(AudioConst.Play_hero_advanced)
    local skill = nil
    if self.heroUniqueID then
        local hero = ClientProxy:GetHeroByUniqueID(self.heroUniqueID)
        skill = hero:GetHeroClientSkillByPos(self.position)
    else
        if self.skillData then
            skill = ClientProxy:GetAvatarSkillBySkillID(self.skillId)
        end
    end
    if skill then
        self.skillId = skill.skillId
        self.skillData = skills_skills[self.skillId]
        self.skill.orderLevel = skill.orderLevel
        if self.orignalOrderLevel and self.orignalOrderLevel < skill:GetOrderLevel() then
            self.ui.levelUpEffectRTrans.gameObject:SetActive(false)
            self.ui.levelUpEffectRTrans.gameObject:SetActive(true)
        end
        self:SetOrignalOrderLevel(skill:GetOrderLevel())
        self:RefreshInfo()
        self:OnRefreshConsume()
    end
end
BaoWuUI.OnSkillAppearanceUpdate = function(self)
    if self.skillId then
        self:RefreshInfo()
    end
end
BaoWuUI.OnSkillListChange = function(self)
    self:RefreshInfo()
    self:OnRefreshConsume()
end
BaoWuUI.SetData = function(self, renderData, usage, originSkillId, extraInfo)
    self.skill = (renderData.skill or renderData)
    self.skillId = self.skill.skillId
    self:SetOrignalLevel((self.skill.level or 1))
    self:SetOrignalOrderLevel((self.skill:GetOrderLevel() or 0))
    self.skillData = skills_skills[self.skillId]
    self.usage = (usage or self.usage)
    self.userList = self.skill.userList
    self.originSkillId = originSkillId
    self.extraInfo = (extraInfo or {})
    if renderData.heroUniqueID then
        self.heroID = renderData.heroUniqueID
        self.position = renderData.pos
    end
    if self.skill.isChip then
        self.usage = CommonConst.SkillUsage.Preview
    end
end
BaoWuUI.SetPreviewData = function(self, data, position)
    self.skill = data
    self.skillId = self.skill.skillId
    self.position = position
    self.maxLevel = (data.maxLevel or self.maxConstLevel)
    self:SetOrignalLevel((self.skill.level or 1))
    self:SetOrignalOrderLevel((self.skill:GetOrderLevel() or 0))
    self.skillData = skills_skills[self.skillId]
    self.usage = CommonConst.SkillUsage.Preview
    self.ui.equipPanelRTrans.gameObject:SetActive(false)
end
BaoWuUI.SetDataForHero = function(self, position, heroUniqueID, usage, extraInfo)
    local hero = nil
    self.usage = usage
    extraInfo = (extraInfo or {})
    if self.usage == CommonConst.SkillUsage.Normal then
        hero = ClientProxy:GetHeroByUniqueID(heroUniqueID)
        self.canSwitchInTeam = true
    else
        if self.usage == CommonConst.SkillUsage.Arena then
            hero = ClientProxy:GetArenaHeroByHeroID(heroUniqueID, true)
        else
            if self.usage == CommonConst.SkillUsage.LineupAssistant then
                hero = ClientProxy:GetShareLineUpHeroByHeroID(heroUniqueID, true)
            else
                if self.usage == CommonConst.SkillUsage.MailLineUpAssistant then
                    hero = ClientProxy:MailLineUp_GetShareLineUpHeroByHeroID(extraInfo.teamIndex, heroUniqueID, true)
                else
                    if self.usage == CommonConst.SkillUsage.SHTower then
                        hero = ClientProxy:GetSHTowerHero(heroUniqueID)
                    else
                        if self.usage == CommonConst.SkillUsage.GVGOuterPrepare then
                            hero = ClientProxy:GVG_GetPrepareHeroByHeroId(heroUniqueID)
                        else
                            if self.usage == CommonConst.SkillUsage.SwordGuard then
                                hero = ClientProxy:SwordGuard_GetPrepareHeroByHeroId(heroUniqueID)
                            end
                        end
                    end
                end
            end
        end
    end
    if not hero then
        self:Hide()
        return
    end
    self.hero = hero
    self.position = position
    self.heroUniqueID = heroUniqueID
    self.extraInfo = (extraInfo or {})
    local skill = hero:GetHeroClientSkillByPos(position)
    if skill then
        self.skill = skill
        self.skillId = skill.skillId
        self.skillData = skill:GetSkillData()
        self.userList = self.skill.userList
        self:SetOrignalLevel(skill.level)
        if self.usage == CommonConst.SkillUsage.GVGOuterPrepare and skill:IsCopySkill() then
            local sourceSkill = ClientProxy:GetAvatarSkillBySkillID(skill:GetExclusionMark())
            skill:SetOrderLevel((sourceSkill and sourceSkill:GetOrderLevel() or 0))
        else
            self:SetOrignalOrderLevel((skill:GetOrderLevel() or 0))
        end
    end
end
BaoWuUI.GetSkillOwner = function(self, skillId, heroUniqueId)
    local cfg = skills_skills[skillId]
    if cfg.get_type == 0 then
        local heroId = math.floorX((skillId / 100))
        local hero = ClientProxy:GetHeroByHeroId(heroId)[1]
        if hero then
            return hero:GetID()
        end
    else
        local skill = ClientProxy:GetAvatarSkillBySkillID(skillId)
        local userList = (skill:GetUserList() or {})
        local useHeroUniqueId = userList[1]
        if useHeroUniqueId then
            return useHeroUniqueId
        end
    end
    local hero = ClientProxy:GetHeroByUniqueID(heroUniqueId)
    if hero then
        local skillList = hero:GetClientSkillList()
        for v_9, v_10 in pairs(skillList) do
            if v_10.skillId == skillId then
                return heroUniqueId
            end
        end
    end
    return nil
end
BaoWuUI.GetSkillListInTeam = function(self)
    if self.canSwitchInTeam and self.usage == CommonConst.SkillUsage.Normal then
        local ret = nil
        local heroUniqueId = self:GetSkillOwner(self.skillId, self.heroUniqueID)
        local team = ClientProxy:GetArmyTeamByHeroUniqueID(heroUniqueId)
        if team then
            for i_7 = 1, CommonConst.TEAM_HERO_MAX_NUM do
                local h = team:GetHeroByIndex(i_7)
                if h then
                    for i_12 = 1, CommonConst.HeroSkillMaxNum do
                        local skill = h:GetHeroSkillByPos(i_12)
                        if skill then
                            table.insert({}, { id = skill:GetID(), position = i_12, heroUniqueId = h:GetID() })
                        end
                    end
                end
            end
        else
            local hero = ClientProxy:GetHeroByUniqueID(heroUniqueId)
            if hero then
                for i_8 = 1, CommonConst.HeroSkillMaxNum do
                    local skill = hero:GetHeroSkillByPos(i_8)
                    if skill then
                        table.insert({}, { id = skill:GetID(), position = i_8, heroUniqueId = hero:GetID() })
                    end
                end
            end
        end
        return ret
    end
    return nil
end
BaoWuUI.SetOrignalLevel = function(self, level)
    self.orignalLevel = level
    if not self.fullLevelView then
        self.showLevel = (self.orignalLevel + 1)
        if self.maxLevel < self.showLevel then
            self.showLevel = self.maxLevel
        end
    end
end
BaoWuUI.SetOrignalOrderLevel = function(self, level)
    self.orignalOrderLevel = level
end
BaoWuUI.RefreshInfo = function(self)
    self.ui.txtTitleTxt.text = self.skillData.name
    local showSkill = SkillObj.New(self.skill:WritePropData())
    self.ui.SkillBigRenderSRender:SetData(showSkill)
    self.ui.txtLevelLeftTxt.text = MessageMgr:FormatMessageByName("BuildingUpgradeUI_lvl", { level = self.orignalLevel })
    self.ui.txtLeiXingTxt.text = Util.SkillType2Str(self.skillData.type)
    local featureConfig = skills_feature[self.skillData.show_target]
    self.ui.imgLabelImg.sprite = self:LoadAnyUISprite(featureConfig.icon)
    self.ui.txtLabelTxt.text = string.format("<color=#%s>%s</color>", featureConfig.color, featureConfig.name)
    self.ui.imgMaxRTrans.gameObject:SetActive(self.orignalLevel == self.maxConstLevel)
    if self.orignalLevel < self.maxLevel then
        self.ui.btnGroupMaxRTrans.gameObject:SetActive(true)
        self.ui.imgArrow1RTrans.gameObject:SetActive(true)
        self.ui.txtLevelRightTxt.text = MessageMgr:FormatMessageByName("BuildingUpgradeUI_lvl", { level = self.showLevel })
        self.ui.txtNeiRongTxt.text = HeroAndSkillHelper:SkillDescriptionClr(self.skill, self.showLevel, self.orignalOrderLevel, self.hero)
        if self.skillData.skill_probability_levelup ~= 0 then
            self.ui.txtFaDongTxt.gameObject:SetActive(false)
            self.ui.txtFaDongNum1RTrans.gameObject:SetActive(true)
            self.ui.txtFaDongNum1Txt.text = HeroAndSkillHelper:CalLaunchProbability(self.skillId, self.orignalLevel, self.orignalOrderLevel)
            self.ui.txtFaDongNum2Txt.text = HeroAndSkillHelper:CalLaunchProbability(self.skillId, self.showLevel, self.orignalOrderLevel)
        else
            self.ui.txtFaDongTxt.text = HeroAndSkillHelper:CalLaunchProbability(self.skillId, self.orignalLevel, self.orignalOrderLevel)
            self.ui.txtFaDongTxt.gameObject:SetActive(true)
            self.ui.txtFaDongNum1RTrans.gameObject:SetActive(false)
        end
    else
        self.ui.btnGroupMaxRTrans.gameObject:SetActive(false)
        self.ui.imgArrow1RTrans.gameObject:SetActive(false)
        self.ui.txtNeiRongTxt.text = HeroAndSkillHelper:SkillDescriptionClr(self.skill, self.showLevel, self.orignalOrderLevel, self.hero)
        self.ui.txtFaDongTxt.text = HeroAndSkillHelper:CalLaunchProbability(self.skillId, self.orignalLevel, self.orignalOrderLevel)
        self.ui.txtFaDongTxt.gameObject:SetActive(true)
        self.ui.txtFaDongNum1RTrans.gameObject:SetActive(false)
    end
    self.ui.btnAdvanceBtn.gameObject:SetActive(false)
    self.ui.btnAwakeBtn.gameObject:SetActive(false)
    if self.usage == CommonConst.SkillUsage.Normal then
        if self.position == 1 and self.skillData.get_type == 0 and self.heroUniqueID then
            local hero = ClientProxy:GetHeroByUniqueID(self.heroUniqueID)
            if hero and ClientProxy:CheckHeroCanAwake(hero) then
                self.ui.btnAwakeBtn.gameObject:SetActive(true)
            end
        end
        if self.position ~= 1 and self.skillData.get_type ~= 0 and item_item[self.skillData.chip_id] then
            local canAdvance = false
            if self.orignalOrderLevel < 5 and not self.skill:IsCopySkill() then
                local chipNeed = Util.Split(game_config_common_config.skill_upgrade_star_cost_chip.content, ",")
                local spend = tonumber(chipNeed[(self.skill.orderLevel + 1)])
                local has = ClientProxy:GetChipBySkillId(self.skillId)
                canAdvance = spend <= has
                if canAdvance then
                    self.ui.txtadvChipNumTxt.text = string.format("<color=#4CB48B>%s</color>/%s", has, spend)
                end
            end
            self.ui.btnAdvanceBtn.gameObject:SetActive(canAdvance)
        end
    end
    self.ui.btnSkillSkinBtn.gameObject:SetActive(false)
    if self.usage == CommonConst.SkillUsage.Normal then
        local appearanceList = ClientProxy:GetSkillSkinListByID(self.skillId)
        if appearanceList and next(appearanceList) then
            self.ui.btnSkillSkinBtn.gameObject:SetActive(true)
            local info = ClientProxy:GetMySkillUseSkinInfo(self.skillId)
            local useSkin = (info and 0 < info.skinId)
            self.ui.imgActiveRTrans.gameObject:SetActive(useSkin)
            local skinRedDotValue = ClientRedDotMgr:GetValue("skillAppearance", { [1] = self.skillId })
            self.ui.imgSkillSkinRedDotRedDotNode.gameObject:SetActive((skinRedDotValue and 0 < skinRedDotValue))
        end
    end
end
BaoWuUI.OnRefreshConsume = function(self)
    self.ui.btnCustomHeroTrainBtn.gameObject:SetActive(false)
    self.ui.unequipLeftBtnBtn.gameObject:SetActive(false)
    self.ui.exchangeBtnBtn.gameObject:SetActive(false)
    self.ui.panelUpgradeBtnRTrans.gameObject:SetActive(self:_IsShowUpgradeBtn())
    self.ui.equipPanelRTrans.gameObject:SetActive(false)
    self.ui.supportBtnBtn.gameObject:SetActive(false)
    self.ui.resharpBtnBtn.gameObject:SetActive(false)
    self.ui.fastUpBtnBtn.gameObject:SetActive(false)
    self.ui.imgFreeRTrans.gameObject:SetActive(false)
    local showStrategy = false
    if self.skillData.get_type == 0 then
        local heroId = math.floorX((self.skill.skillId / 100))
        if heros_heros[heroId] then
            showStrategy = SeasonHelper:CheckSeasonCfgOpen(heros_heros[heroId].season, G_SEASON_ID)
        end
    else
        showStrategy = SeasonHelper:CheckSeasonCfgOpen(skills_skills[self.skill.skillId].season, G_SEASON_ID)
    end
    self.ui.btnStrategyBtn.gameObject:SetActive(showStrategy)
    if self.skillData.special_type == CommonConst.SpecialSkillType.Remould then
        -- [if not next(self.skill:GetFeatureCacheList()) then goto pc_138 end]
        if self.usage ~= CommonConst.SkillUsage.Preview then
            -- [unhandled ISEQV A=2 B=0 C=3 D=3]
        end
    else
        -- [jmp goto pc_138]
    end
    local showRemould = true
    self.ui.btnRemouldBtn.gameObject:SetActive(showRemould)
    if self.usage == CommonConst.SkillUsage.Preview then
        return
    end
    if self.usage == CommonConst.SkillUsage.Normal and self.heroUniqueID and self.position == 1 then
        local hero = ClientProxy:GetHeroByUniqueID(self.heroUniqueID)
        if hero and hero:IsCustomHero() and ClientProxy:GetCustomHeroCurMaster() then
            self.ui.btnCustomHeroTrainBtn.gameObject:SetActive(true)
        end
    end
    self.ui.supportBtnBtn.gameObject:SetActive(self.usage == CommonConst.SkillUsage.ArenaAddSupport or self.usage == CommonConst.SkillUsage.ArenaChooseTrick)
    if self.usage == CommonConst.SkillUsage.ArenaAddSupport then
        self.ui.supportBtnTxtTxt.text = MessageMgr:FormatMessageByName("common_support")
    else
        if self.usage == CommonConst.SkillUsage.ArenaChooseTrick then
            self.ui.supportBtnTxtTxt.text = MessageMgr:FormatMessageByName("common_select")
        end
    end
    self.ui.unequipLeftBtnBtn.gameObject:SetActive((self.heroUniqueID and self.position ~= 1))
    local isExchangeMode = (self.extraInfo and self.extraInfo.isExchangeMode)
    if not isExchangeMode then
        -- [if not self.heroUniqueID then goto pc_284 end]
        -- [if self.position == 1 then goto pc_281 end]
        -- [if self.usage ~= CommonConst.SkillUsage.Normal then goto pc_281 end]
        -- [unhandled ISNEP A=7 B=0 C=0 D=0]
    else
        -- [jmp goto pc_284]
    end
    self.ui.exchangeBtnBtn.gameObject:SetActive(true)
    local showReset = (self.usage == CommonConst.SkillUsage.Normal and 1 < self.orignalLevel and not GVGHelper:IsInGVGMode())
    if showReset and self.position and self.position == 1 and self.heroUniqueID then
        local hero = ClientProxy:GetHeroByUniqueID(self.heroUniqueID)
        if hero and hero:IsCustomHero() then
            showReset = false
        end
    end
    local cost = ClientProxy:GetSkillResetCost()
    cost = (cost[1] and cost[1].count or 0)
    self.ui.resharpBtnBtn.gameObject:SetActive(showReset)
    self.ui.imgFreeRTrans.gameObject:SetActive((showReset and cost == 0))
    if self.usage == CommonConst.SkillUsage.Normal then
        local targetLevel = (self.orignalLevel + 1)
        local need = ClientProxy:GetNeedSkillCooper(self.skillData, self.orignalLevel, targetLevel)
        local has = ClientProxy:GetMoneyByField("copper")
        self.canUpgrade = need <= has
        if self.canUpgrade then
            self.ui.txtMoneyTxt.text = string.format("<color=#6EDB8F>%s</color>/%s", Util.MoneyFmtStr(has), UIUtil:FmtNumWithComma(need))
        else
            self.ui.txtMoneyTxt.text = string.format("<color=#F05656>%s</color>/%s", Util.MoneyFmtStr(has), UIUtil:FmtNumWithComma(need))
        end
        local canMaxLevelUp = self:CheckIfCanUseFastLevelUp()
        self.ui.fastUpBtnBtn.gameObject:SetActive(canMaxLevelUp)
        if canMaxLevelUp then
            local maxNeed = ClientProxy:GetNeedSkillCooper(self.skillData, self.orignalLevel, CommonConst.SkillMaxLevel)
            if maxNeed <= ClientProxy:GetMoneyByField("copper") then
                self.ui.txtMoney2Txt.text = string.format("<color=#6EDB8F>%s</color>/%s", Util.MoneyFmtStr(has), UIUtil:FmtNumWithComma(maxNeed))
            else
                self.ui.txtMoney2Txt.text = string.format("<color=#F05656>%s</color>/%s", Util.MoneyFmtStr(has), UIUtil:FmtNumWithComma(maxNeed))
            end
        end
    end
    if self.userList and (self.skillData.get_type ~= 3 or self.skillData.get_type == 4) and self.skillData.learn_times <= table.Length(self.userList) then
        local hero = ClientProxy:GetHeroByUniqueID(self.userList[1])
        if self.usage == CommonConst.SkillUsage.Arena then
            hero = ClientProxy:GetArenaHeroByHeroID(self.userList[1], true)
        else
            if self.usage == CommonConst.SkillUsage.SHTower then
                hero = ClientProxy:GetSHTowerHero(self.userList[1])
            else
                if self.uasge == CommonConst.SkillUsage.GVGOuterPrepare then
                    hero = ClientProxy:GVG_GetPrepareHeroByHeroId(self.userList[1])
                end
            end
        end
        if hero then
            self.ui.equipPanelRTrans.gameObject:SetActive(true)
            self.ui.txtHeroNameTxt.text = hero:GetHeroName()
        end
    end
end
BaoWuUI._IsShowUpgradeBtn = function(self)
    if not self.orignalLevel or self.orignalLevel >= CommonConst.SkillMaxLevel then
        return false
    end
    if self.usage ~= CommonConst.SkillUsage.Normal then
        return false
    end
    return not self.skill or not self.skill.IsInTargetState or not self.skill:IsInTargetState(CommonConst.SkillState.Invalid)
end
BaoWuUI.CheckIfCanUseFastLevelUp = function(self)
    if self.orignalLevel and CommonConst.SkillMaxLevel <= self.orignalLevel then
        return false
    end
    if self.skill and self.skill.IsInTargetState and self.skill:IsInTargetState(CommonConst.SkillState.Invalid) then
        return false
    end
    if self.orignalOrderLevel < 5 and not self.skill:IsCopySkill() then
        local chipNeed = Util.Split(game_config_common_config.skill_upgrade_star_cost_chip.content, ",")
        if tonumber(chipNeed[(self.skill.orderLevel + 1)]) <= ClientProxy:GetChipBySkillId(self.skillId) then
            return false
        end
    end
    if self.position == 1 and self.skillData.get_type == 0 and self.heroUniqueID then
        local hero = ClientProxy:GetHeroByUniqueID(self.heroUniqueID)
        if hero and ClientProxy:CheckHeroCanAwake(hero) then
            return false
        end
    end
    local myHallLevel = ClientProxy:GetManorListByType(CommonConst.ManorBuildingType.Hall)[1].level
    return 1 < G_SEASON_ID or tonumber(game_config_common_config.skill_max_levelup_hall_limit.content) <= myHallLevel
end
BaoWuUI.OnBtnStrategyBtnClick = function(self)
    local skillCfg = skills_skills[self.skillId]
    if skillCfg then
        UIMgr:HideUI("MainSocialUI")
        UIMgr:ShowUI("MainSocialUI", function(ui)
            ui:SetMainState(CommonConst.ChatMainStateType.QiaoMei)
            ui:SendAskQiaoMeiInfo(skillCfg.name)
        end)
    end
end
BaoWuUI.SetOnHideCallback = function(self, callback)
    self.hideCallback = callback
end
BaoWuUI.OnSupportBtnBtnClick = function(self)
    if self.usage == CommonConst.SkillUsage.ArenaAddSupport then
        if self.originSkillId then
            ClientProxy:SRPC_YanWuReplaceSupportSkill(self.originSkillId, self.skill.skillId)
        else
            ClientProxy:SRPC_YanWuAddSupportSkill(self.skill.skillId, self.supportQuality == CommonConst.HeroQuality.A)
        end
    else
        if self.usage == CommonConst.SkillUsage.ArenaChooseTrick then
            GameEvent:Fire(GameEvent.ON_ARENA_TRICK_SELECT_REPLACE_CARD, self.skill.skillId, self.arenaTrickIndex)
            self:Hide()
        end
    end
end
BaoWuUI.OnPreBtnBtnClick = function(self)
    local skillInfo = self:GetPreSkill()
    if skillInfo then
        self:SetDataForHero(skillInfo.position, skillInfo.heroUniqueId, self.usage)
        self:Refresh()
    end
end
BaoWuUI.OnAfterBtnBtnClick = function(self)
    local skillInfo = self:GetNextSkill()
    if skillInfo then
        self:SetDataForHero(skillInfo.position, skillInfo.heroUniqueId, self.usage)
        self:Refresh()
    end
end
BaoWuUI.OnBtnAwakeBtnClick = function(self)
    if self.heroUniqueID then
        local hero = ClientProxy:GetHeroByUniqueID(self.heroUniqueID)
        if hero then
            UIMgr:ShowUI("HeroAwakeUI", function(su)
                su:SetHeroEnlightData(hero)
            end)
        end
    end
end
BaoWuUI.OnBtnRemouldBtnClick = function(self)
    UIMgr:ShowUI("TipsUI", function(cls)
        local _tbl_1 = { selectFeaturesList = self.skill:GetFeatureCacheList(), skillId = self.skillId, isPreview = self.usage ~= CommonConst.SkillUsage.Normal }
        local tipsData = { tipsType = CommonConst.TipsType.ProposeFeatureInfo, skillProposeData = _tbl_1 }
        cls:InitTips(tipsData, self.ui.btnRemouldBtn.transform)
    end)
end
BaoWuUI.OnExchangeBtnBtnClick = function(self)
    if self.usage ~= CommonConst.SkillUsage.Normal then
    else
        UIMgr:ShowUI("SkillDetailInfoUI", function(sdu)
            sdu:SetShowMode(true, self.usage)
            sdu:ForHeroExchangeSkill(self.heroUniqueID, self.position, { oldSkillId = self.skillId, oldSkillLevel = self.skill.level })
        end)
        self:Hide()
        return
    end
end
return BaoWuUI
