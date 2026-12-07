-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\UI\Control\HeroSelectLibraryUI\HeroSelectLibraryUIAddFateHandle.lua
local HeroSelectLibraryUIHandle = require("UI.Control.HeroSelectLibraryUI.HeroSelectLibraryUIHandle")
local AvatarHeroObj = require("heros.AvatarHeroObj")
local ErrorCodeHelper = require("CommonHelper.ErrorCodeHelper")
local HeroSelectLibraryUIAddFateHandle = BaseClass("HeroSelectLibraryUIAddFateHandle", HeroSelectLibraryUIHandle)
local TopBarRenderData = require("UI.RenderData.TopBarRenderData")
local ArmsAdvancedHelper = require("heros.ArmsAdvancedHelper")
local HeroHelper = require("heros.HeroHelper")
HeroSelectLibraryUIAddFateHandle.SetChooseList = function(self, itemId)
    self.heroList = {}
    self.itemId = itemId
    self:SetTopBar()
    local noFateHeros = {}
    local gotFateheros = {}
    local heroList = ClientProxy:GetAllLegalHero(true, true, nil, true)
    if heroList and next(heroList) then
        for v_8, v_9 in pairs(heroList) do
            if not v_9:IsCustomHero() then
                if v_9:HaveKnotFate() then
                    table.insert(gotFateheros, v_9)
                else
                    table.insert(noFateHeros, v_9)
                end
            end
        end
    end
    gotFateheros = Util.SortHeroTable(gotFateheros)
    noFateHeros = Util.SortHeroTable(noFateHeros)
    self.heroList = table.MergeList(noFateHeros, gotFateheros)
end
HeroSelectLibraryUIAddFateHandle.OnHeroListChange = function(self)
    if self.itemId then
        self:SetChooseList(self.itemId)
        self:OnShow()
    end
end
HeroSelectLibraryUIAddFateHandle.SetTopBar = function(self)
    local topBarData = TopBarRenderData.New()
    topBarData:FormatEmpty()
    topBarData.title = MessageMgr:FormatMessageByName("HeroSelectLibraryUI_addfate_title")
    topBarData.ruleTitle = MessageMgr:FormatMessageByName("HeroSelectLibraryUI_addfate_rule_title")
    topBarData.ruleContent = MessageMgr:FormatMessageByName("HeroSelectLibraryUI_addfate_rule_desc")
    topBarData.func = function()
        self:Hide()
    end
    self.ui.topBarSRender:SetData(topBarData)
end
HeroSelectLibraryUIAddFateHandle.OnShow = function(self)
    self.data = {}
    for v_4, v_5 in ipairs(self.heroList) do
        local ret = { hero = AvatarHeroObj.New(v_5:WritePropData()) }
        ret.hero.isPit = true
        ret.state = false
        ret.showKnotFateMask = v_5:HaveKnotFate()
        ret.callback = Util.BindSelf(self, self.ClickHeroCallback)
        table.insert(self.data, ret)
    end
    self.ui.heroScrollListCList:SetData(self.data)
    local renderData = { FilterHero = Util.BindSelf(self, self.FilterHero), OnBtnAllBtnClick = Util.BindSelf(self, self.OnBtnAllBtnClick), OnBgBtnClick = Util.BindSelf(self, self.OnBgBtnClick) }
    self.ui.HeroScreenRenderSRender:SetData(renderData)
    self.ui.filterPanelRTrans.gameObject:SetActive(true)
    self.ui.panelBtnBarRTrans.gameObject:SetActive(false)
    self.ui.bottomPanelRTrans.gameObject:SetActive(false)
end
HeroSelectLibraryUIAddFateHandle.ClickHeroCallback = function(self, renderData)
    local hero = renderData.hero
    local itemCfg = item_item[self.itemId]
    if itemCfg.effect_type == CommonConst.ItemEffectType.KnotFateSymbol then
        if not ClientProxy:CheckCanUseKnotFateSymbol(hero:GetID()) then
            return
        end
        UIMgr:ShowUI("RedCliffsTieConfirmWndUI", function(ui)
            ui:SetData(hero, self.itemId)
        end)
    else
        if hero:HaveKnotFate() then
            local fateName = fate_fate[fate_knot_fate[hero:GetKnotFate()].base_fate].name
            MessageMgr:ShowMessageBox(nil, MessageMgr:FormatMessageByName("hero_add_fate_check_tip_2", { fate = fateName }), function()
                UIMgr:ShowUI("HeroResetWndUI", function(ui)
                    ui:SetData(hero, false)
                end)
            end, function() end)
        else
            local knotFateId = item_item[self.itemId].effect_args[1]
            local fateName = fate_fate[fate_knot_fate[knotFateId].base_fate].name
            local heroName = Util.New_GetHeroNameColorByHeroID(hero:GetHeroId()) .. heros_heros[hero:GetHeroId()].name .. "</color>"
            local content = MessageMgr:FormatMessageByName("hero_add_fate_check_tip_1", { name = heroName, fate = fateName }) .. fate_knot_fate[knotFateId].extra_text
            MessageMgr:ShowMessageBox(nil, content, function()
                ClientProxy:UseBackpackPropItemById(self.itemId, nil, { [1] = { val = 1, key = hero:GetHeroId() } })
                self:Hide()
            end, function() end)
        end
    end
end
HeroSelectLibraryUIAddFateHandle.FilterHero = function(self)
    local data = {}
    for v_5, v_6 in ipairs(self.data) do
        if self:CheckFlagInHero(v_6.hero) then
            table.insert(data, v_6)
        end
    end
    self.ui.heroScrollListCList:SetData(data)
end
HeroSelectLibraryUIAddFateHandle.CheckFlagInHero = function(self, hero)
    return self.ui.HeroScreenRenderSRender:CheckAllForHeroObj(hero)
end
HeroSelectLibraryUIAddFateHandle.OnBgBtnClick = function(self)
    self.ui.HeroScreenRenderSRender.uiObj:SetActive(false)
end
HeroSelectLibraryUIAddFateHandle.OnBtnAllBtnClick = function(self, filterState)
    self:FilterHero()
end
return HeroSelectLibraryUIAddFateHandle
