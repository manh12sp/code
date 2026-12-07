-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\UI\Control\UseObjectUI.lua
local UseObjectBaseUI = require("UI.Control.BaseControl.UseObjectBaseUI")
local UseObjectUI = BaseClass("UseObjectUI", UseObjectBaseUI)
UseObjectUI.OnInit = function(self)
    self.id = 0
    self.haveCount = 0
    self.uniqueId = 0
    self.stepCount = 1
    self.ui.redifNumSliderSlid.value = 0
    self.maxCanUseCount = 0
    self:AddListener(self.ui.redifNumSliderSlid.onValueChanged, function(_, value)
        self.selectCount = (math.max(math.floor(((value / self.stepCount) + 0.5)), 1) * self.stepCount)
        if self.stepCount < self.maxCanUseCount and (math.floorX((self.maxCanUseCount / self.stepCount)) * self.stepCount) < value then
            self.selectCount = value
        end
        self.selectCount = math.min(self.selectCount, self.maxCanUseCount)
        self:RefreshNum()
    end)
end
UseObjectUI.OnShow = function(self)
    self.maxCanUseCount = math.min(self.maxCount, self.haveCount)
    if IdIsItem(self.id) then
        local itemInfo = item_item[self.id]
        self.ui.txtItemNameBgTxt.text = itemInfo.name
        local items = ClientProxy:GetItemsById(self.id)
        if items[1] then
            self.maxCanUseCount = math.min(self.maxCanUseCount, items[1]:GetStackMaxNum())
        end
    else
        if IdIsCurrency(self.id) then
            self.ui.txtItemNameBgTxt.text = money_money[self.id].Name
        end
    end
    self.ui.txtNumTxt.text = self.haveCount
    self.ui.redifNumSliderSlid.maxValue = self.maxCanUseCount
    self.selectCount = (self.selectCount and math.min(self.selectCount, self.maxCanUseCount) or self.maxCanUseCount)
    self.ui.redifNumSliderSlid.value = self.selectCount
    self:RefreshNum()
    self.ui.RewardNewRenderLeftSRender:SetData({ id = self.id, count = self.haveCount })
end
UseObjectUI.OnHide = function(self) end
UseObjectUI.OnUnInit = function(self) end
UseObjectUI.SetData = function(self, data)
    self.data = data
    self.id = data.id
    self.haveCount = data.count
    self.maxCount = (data.maxCount or data.count)
    self.uniqueId = data.uniqueId
    self.selectCount = data.selectCount
    self.stepCount = (data.stepCount or 1)
    self.msgKey = (data.msgKey or "UseObjectUI_Num")
    if data.title then
        self.ui.txtTitleTxt.text = data.title
    end
    if data.btnStr then
        self.ui.txtQueRenTxt.text = data.btnStr
    end
    self.queRenCallback = data.queRenCallback
end
UseObjectUI.RefreshNum = function(self)
    self.ui.redifNumSliderSlid.value = self.selectCount
    self.ui.txtChooseNumTxt.text = MessageMgr:FormatMessageByName(self.msgKey, { curNum = self.selectCount, maxNum = self.maxCanUseCount })
end
UseObjectUI.OnImgBgBtnClick = function(self)
    self:Hide()
end
UseObjectUI.OnBtnCloseBtnClick = function(self)
    self:Hide()
end
UseObjectUI.OnAddBtnClick = function(self)
    self.selectCount = math.floor(math.min((self.selectCount + self.stepCount), self.maxCanUseCount))
    self.ui.redifNumSliderSlid.value = self.selectCount
end
UseObjectUI.OnSubBtnClick = function(self)
    self.selectCount = math.floor(math.max((self.selectCount - self.stepCount), self.stepCount))
    self.ui.redifNumSliderSlid.value = self.selectCount
end
UseObjectUI.OnMaxBtnClick = function(self)
    self.selectCount = math.floor(self.maxCanUseCount)
    self.ui.redifNumSliderSlid.value = self.selectCount
end
UseObjectUI.OnBtnQueRenBtnClick = function(self)
    local costItemId = equipment_forge_consume[CommonConst.ItemType.Horse].base_material[1]
    if self.id == costItemId then
        ClientProxy:RPCPickHorse(self.selectCount, true)
        self:Hide()
        return
    end
    if self.id == 27 then
        if self.selectCount <= 0 then
            MessageMgr:ShowErrorCode(ErrCode.CARD_ARENA_BETTING_MONEY_ERROR)
            return
        end
        ClientProxy:SRPC_YanWuDoBetting(self.data.process, self.data.index, self.data.winner, self.selectCount)
        self:Hide()
        return
    end
    if self.queRenCallback then
        self.queRenCallback(self.selectCount)
        return
    end
    local itemInfo = item_item[self.id]
    if itemInfo.effect_type == CommonConst.ItemEffectType.AddInventory or itemInfo.effect_type == CommonConst.ItemEffectType.AddRandomEquipment or itemInfo.effect_type == CommonConst.ItemEffectType.AddTalentPoint or itemInfo.effect_type == CommonConst.ItemEffectType.UnlockBadge or itemInfo.effect_type == CommonConst.ItemEffectType.AddInventoryWithGuarantee or itemInfo.effect_type == CommonConst.ItemEffectType.UnLockCGItem then
        local chooseIndex_num = {}
        local keyValue = { key = 0, val = self.selectCount }
        table.insert(chooseIndex_num, keyValue)
        ClientProxy:UseBackpackPropItemById(self.id, nil, chooseIndex_num)
    else
        MessageMgr:ShowErrorCode(ErrCode.ITEM_USE_NOT_USABLE)
    end
    self:Hide()
end
return UseObjectUI
