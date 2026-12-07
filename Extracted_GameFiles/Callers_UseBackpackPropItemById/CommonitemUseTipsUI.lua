-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\UI\Control\CommonitemUseTipsUI.lua
local CommonitemUseTipsBaseUI = require("UI.Control.BaseControl.CommonitemUseTipsBaseUI")
local CommonitemUseTipsUI = BaseClass("CommonitemUseTipsUI", CommonitemUseTipsBaseUI)
CommonitemUseTipsUI.OnInit = function(self) end
CommonitemUseTipsUI.OnShow = function(self)
    if self.closeTimer then
        self:CancelTimer(self.closeTimer)
        self.closeTimer = nil
    end
    if self.hideTimer then
        self:CancelTimer(self.hideTimer)
        self.hideTimer = nil
    end
    self.closeTimer = self:AddTimer(self.showTime, function()
        self:PlayAnim2Hide()
    end)
    self.ui.animPanelAnimation:Play("CommonTipsUI_In")
end
CommonitemUseTipsUI.OnReConnect = function(self) end
CommonitemUseTipsUI.PlayAnim2Hide = function(self)
    self.ui.animPanelAnimation:Play("CommonTipsUI_Out")
    self.hideTimer = self:AddTimer(500, function()
        self:Hide()
    end)
end
CommonitemUseTipsUI.OnHide = function(self)
    if self.closeTimer then
        self:CancelTimer(self.closeTimer)
        self.closeTimer = nil
    end
    if self.hideTimer then
        self:CancelTimer(self.hideTimer)
        self.hideTimer = nil
    end
end
CommonitemUseTipsUI.OnUnInit = function(self) end
CommonitemUseTipsUI.OnImgBgBtnClick = function(self)
    if self.itemId == CommonConst.QingtuanItemId then
        local chooseIndex_num = {}
        local keyValue = { key = 0, val = self.itemCount }
        table.insert(chooseIndex_num, keyValue)
        ClientProxy:UseBackpackPropItemById(self.itemId, nil, chooseIndex_num)
    else
        local data = { id = self.itemId, count = self.itemCount, selectId = self.itemId }
        ClientProxy:ClickBackpackItemUseBtn(data)
    end
    UIMgr:HideUI("WeatherAdventureTipsUI")
    self:Hide()
end
CommonitemUseTipsUI.OnBtnCloseBtnClick = function(self)
    self:Hide()
end
CommonitemUseTipsUI.SetData = function(self, itemId, itemCount, showTime, config)
    self.itemId = itemId
    self.itemCount = (itemCount or 1)
    self.showTime = (showTime or 10000)
    local itemConfig = item_item[itemId]
    self.ui.txtNameTxt.text = itemConfig.name
    local r = { id = itemId, count = self.itemCount }
    self.ui.RewardNewSimpleRenderSRender:SetData(r)
    if config then
        local bgKey = config[1]
        if bgKey and bgKey ~= "" then
            self.ui.bgImg.sprite = self:LoadAnyUISprite(bgKey)
        end
        local SetTextColor = function(component, hexStr)
            if not hexStr or hexStr == "" or not component then
                return
            end
            local success, color = CS.UnityEngine.ColorUtility.TryParseHtmlString(hexStr)
            if success then
                component.color = color
            end
        end
        SetTextColor(self.ui.txtNameTxt, config[2])
        SetTextColor(self.ui.txtTipsTxt, config[3])
        if config[4] then
            local showCloseBgVal = tonumber(config[4])
            if showCloseBgVal then
                local isShow = showCloseBgVal == 1
                if self.ui.btnCloseBtn.image then
                    local img = self.ui.btnCloseBtn.image
                    local c = img.color
                    c.a = (isShow and 0.5 or 0)
                    img.color = c
                end
            end
        end
        SetTextColor(self.ui.imgIconImg, config[5])
    end
end
return CommonitemUseTipsUI
