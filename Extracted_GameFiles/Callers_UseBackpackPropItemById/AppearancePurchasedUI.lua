-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\UI\Control\AppearancePurchasedUI.lua
local AppearancePurchasedBaseUI = require("UI.Control.BaseControl.AppearancePurchasedBaseUI")
local AppearanceHelper = require("CommonHelper.AppearanceHelper")
local AppearancePurchasedUI = BaseClass("AppearancePurchasedUI", AppearancePurchasedBaseUI)
local CSVector3 = CS.UnityEngine.Vector3
local CSGameObject = CS.UnityEngine.GameObject
local LOAD_SPRITE_COUNT_MAX = 3
AppearancePurchasedUI.OnInit = function(self)
    self.curShowIdx = 0
    self.appearanceIdList = {}
    self.getAppearanceNum = 0
    self.curShowSkinInfo = nil
    UIDyCardMgr:AddToFullEnvironmentStacks(self)
end
AppearancePurchasedUI.SetData = function(self, appearanceId, getAppearanceNum)
    table.insert(self.appearanceIdList, appearanceId)
    self.getAppearanceNum = getAppearanceNum
end
AppearancePurchasedUI.AddAppearance = function(self, appearanceId, getAppearanceNum)
    self.getAppearanceNum = math.max(self.getAppearanceNum, getAppearanceNum)
    if not (table.contains(self.appearanceIdList, appearanceId)) then
        table.insert(self.appearanceIdList, appearanceId)
    end
    self:RefreshArrowBtn()
end
AppearancePurchasedUI.RefreshAppearanceShow = function(self, idx)
    self.curShowIdx = idx
    local appearanceId = self.appearanceIdList[self.curShowIdx]
    local skinCfg = appearance_appearance[appearanceId]
    self.ui.txtAppearenceTxt.text = skinCfg.name
    local haveDynamic = AppearanceHelper:GetHeroSkinHaveDynamic(appearanceId)
    local haveStatic = AppearanceHelper:GetHeroSkinHaveStatic(appearanceId)
    local showToggle = (haveDynamic and haveStatic)
    self.ui.imgPaintTitleRTrans.gameObject:SetActive(showToggle)
    self.ui.Toggle1Tog.gameObject:SetActive(showToggle)
    self.ui.Toggle2Tog.gameObject:SetActive(showToggle)
    self:RefreshVerticalDiff()
    self:RefreshHeroSkinBySwitch(appearanceId, (haveDynamic and not haveStatic))
end
AppearancePurchasedUI.RefreshArrowBtn = function(self)
    self.ui.preBtnBtn.gameObject:SetActive(2 <= #self.appearanceIdList and 1 < self.curShowIdx)
    self.ui.afterBtnBtn.gameObject:SetActive(2 <= #self.appearanceIdList and self.curShowIdx < #self.appearanceIdList)
end
AppearancePurchasedUI.OnShow = function(self)
    self:RefreshArrowBtn()
    self:RefreshAppearanceShow(1)
end
AppearancePurchasedUI.OnOrientationChange = function(self, orientationNew)
    AppearancePurchasedUI.super.OnOrientationChange(self, orientationNew)
    self:RefreshVerticalDiff()
    if self.curShowSkinInfo then
        local skinId = self.curShowSkinInfo.skinId
        local isDynamic = self.curShowSkinInfo.isDynamic
        self:RefreshHeroSkinBySwitch(skinId, isDynamic)
    end
end
AppearancePurchasedUI.OnReConnect = function(self) end
AppearancePurchasedUI.EnterTopUI = function(self)
    AppearancePurchasedUI.super.EnterTopUI(self)
    UIDyCardMgr:AddToFullEnvironmentStacks(self)
    VOAudio:PlayAudioOnce(AudioConst.Unmute_Dynamic_Card)
    MiniAudio:UnmuteVoice()
end
AppearancePurchasedUI.OnHide = function(self)
    local parentUI = nil
    local uiSkinInfo = nil
    local AppearanceShopUI = UIMgr:GetUIByName("AppearanceShopUI")
    local heroDetail = UIMgr:GetUIByName("HeroDetailUI")
    if AppearanceShopUI and AppearanceShopUI:IsShow() then
        parentUI = AppearanceShopUI
        uiSkinInfo = (AppearanceShopUI.curShowSkinInfo or nil)
    elseif heroDetail and heroDetail:IsShow() then
        parentUI = heroDetail
        uiSkinInfo = (heroDetail.hero and heroDetail.curShowSkinInfo or nil)
    end
    if uiSkinInfo and parentUI then
        VOAudio:PlayAudioOnce(AudioConst.Unmute_Dynamic_Card)
        MiniAudio:UnmuteVoice()
    else
        VOAudio:PlayAudioOnce(AudioConst.Mute_Dynamic_Card)
        MiniAudio:MuteVoice()
    end
end
AppearancePurchasedUI.OnUnInit = function(self)
    UIDyCardMgr:RemoveFromFullEnvironmentStacks(self)
    UIGlassBlurMgr:ClearBlurRenderHandle("GlassBlur_AppearancePurchased")
end
AppearancePurchasedUI.RefreshVerticalDiff = function(self) end
AppearancePurchasedUI.OnShareBtnBtnClick = function(self)
    local data = { appearanceId = self.appearanceIdList[self.curShowIdx], num = self.getAppearanceNum }
    SDKMgr:RealShare(CommonConst.ShareType.GetHeroSkin, data)
end
AppearancePurchasedUI.OnBtnSureBtnClick = function(self)
    self:Hide()
    self:UnlockLoginTheme()
end
AppearancePurchasedUI.UnlockLoginTheme = function(self)
    if not self.appearanceIdList or not next(self.appearanceIdList) then
    else
        local loginThemeIds = {}
        for v_5, v_6 in ipairs(self.appearanceIdList) do
            local skinCfg = appearance_appearance[v_6]
            if skinCfg.loginThemeId and skinCfg.loginThemeId ~= 0 then
                loginThemeIds[skinCfg.loginThemeId] = true
            end
        end
        if not next(loginThemeIds) then
            return
        end
        local useItemIds = {}
        for v_6, v_7 in pairs(item_item) do
            if v_7.effect_type == CommonConst.ItemEffectType.UnLockCGItem and v_7.effect_args[1] and loginThemeIds[v_7.effect_args[1]] then
                table.insert(useItemIds, v_7.id)
            end
        end
        if #useItemIds == 0 then
            return
        end
        MessageMgr:ShowMessageBox(MessageMgr:FormatMessageByName("theme_auto_apply"), nil, function()
            for v_3, v_4 in ipairs(useItemIds) do
                ClientProxy:UseBackpackPropItemById(v_4, nil, { [1] = { val = 1, key = 0 } })
            end
        end, function() end, MessageMgr:FormatMessageByName("common_confirm2"), MessageMgr:FormatMessageByName("common_cancel"))
        return
    end
end
AppearancePurchasedUI.RefreshHeroSkinBySwitch = function(self, skinId, isDynamic)
    if not skinId then
        return
    end
    local skinCfg = ClientProxy:GetHeroSkinCfg(skinId)
    local heroId = skinCfg.heroID
    local skinInfo = { skinId = skinId, isDynamic = isDynamic }
    self.curShowSkinInfo = skinInfo
    local uiModule = { staticTarget = self.ui.heroImgImg, dynamicTarget = self.ui.heroDyRImg }
    local isChange, isDy = UIUtil:RefreshHeroSkin(self, uiModule, heroId, skinInfo)
    self:SetSkinBgImg(heroId, skinId)
    if isChange and isDy ~= nil then
        self.ui.Toggle1Tog:SetIsOnWithoutNotify(not isDy)
        self.ui.Toggle2Tog:SetIsOnWithoutNotify(isDy)
        local unlockHeroOffsetX = skinCfg.unlockHeroOffsetX
        local offsetX = 0
        local showImgTrans = (isDy and self.ui.heroDyRTrans or self.ui.heroImgRTrans)
        if unlockHeroOffsetX then
            local isVertical = UIUtil:IsVertical(self)
            local offsetXIdx = ((isVertical and 1 or 0) + (isDy and 3 or 1))
            offsetX = unlockHeroOffsetX[offsetXIdx]
        end
        local currentPos = Vector2(showImgTrans.anchoredPosition.x, showImgTrans.anchoredPosition.y)
        currentPos.x = offsetX
        showImgTrans.anchoredPosition = currentPos
    end
end
AppearancePurchasedUI.OnToggle1TogChange = function(self, isOn)
    if not isOn then
        return
    end
    if not self.curShowSkinInfo then
        return
    end
    local appearanceId = self.curShowSkinInfo.skinId
    if not ClientProxy:CanShowHeroDySkinInDevice(appearanceId) then
        return
    end
    self:RefreshHeroSkinBySwitch(appearanceId, false)
end
AppearancePurchasedUI.OnToggle2TogChange = function(self, isOn)
    if not isOn then
        return
    end
    if not self.curShowSkinInfo then
        return
    end
    local appearanceId = self.curShowSkinInfo.skinId
    if not ClientProxy:CanShowHeroDySkinInDevice(appearanceId) then
        if not ResourceMgr.IsCardModelDLCReady() then
            MessageMgr:ShowMessageByName("dycard_bundle_dlc_not_ready")
        else
            if MINIGAME then
                MessageMgr:ShowMessageByName("common_not_support_in_minigame")
            else
                MessageMgr:ShowMessageByName("dycard_not_support_dynamic")
            end
        end
        self.ui.Toggle2Tog:SetIsOnWithoutNotify(false)
        self.ui.Toggle1Tog:SetIsOnWithoutNotify(true)
        return
    end
    self:RefreshHeroSkinBySwitch(appearanceId, true)
end
AppearancePurchasedUI.SetSkinBgImg = function(self, heroId, skinId)
    local skinBlurPath = Util.GetHeroSpritePathByHeroID(heroId, CommonConst.HeroTextureType.FullSize, skinId)
    local isVertical = UIUtil:IsVertical(self)
    local blurSprite = self:LoadAnyUISpriteByPath(skinBlurPath)
    local blitPivot = (isVertical and CSU.Vector2(0, 0) or CSU.Vector2(0.5, 0.5))
    local blurBgRImg = self.ui.blurBgRImg
    blurBgRImg.gameObject:SetActive(false)
    UIGlassBlurMgr:RefreshBlurTexture("GlassBlur_AppearancePurchased", isVertical, blurSprite, blurBgRImg, blitPivot, function()
        if blurBgRImg:IsNull() then
            return
        end
        blurBgRImg.gameObject:SetActive(true)
    end)
end
AppearancePurchasedUI.OnPreBtnBtnClick = function(self)
    if 1 < self.curShowIdx then
        self:RefreshAppearanceShow((self.curShowIdx - 1))
        self:RefreshArrowBtn()
    end
end
AppearancePurchasedUI.OnAfterBtnBtnClick = function(self)
    if self.curShowIdx < #self.appearanceIdList then
        self:RefreshAppearanceShow((self.curShowIdx + 1))
        self:RefreshArrowBtn()
    end
end
return AppearancePurchasedUI
