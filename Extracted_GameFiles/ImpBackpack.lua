-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\Proxy\AvatarMembers\ImpBackpack.lua
local ItemManager = require("Backpack.ClientItemMgr")
local AvatarHeroObj = require("heros.AvatarHeroObj")
local BackpackHelper = require("Backpack.BackpackHelper")
local EquipmentHelper = require("Backpack.EquipmentHelper")
local UnionCityUtils = require("UI.Utils.UnionCityUtils")
local AppearanceHelper = require("CommonHelper.AppearanceHelper")
local ItemIdDefine = require("Reward.ItemIdDefine")
local ArmsAdvancedHelper = require("heros.ArmsAdvancedHelper")
local ScenarioSeasonManageHelper = require("CommonHelper.ScenarioSeasonManageHelper")
local GroupSwitchHelper = require("GroupSwitch.GroupSwitchHelper")
local AvatarMember = {}
Property(AvatarMember, "forgeBlueprintNum", DataTypes.Int32Type, 0, Property.SyncToClientAndPersistent)
AvatarMember.__CtorComp__ = function(self)
    self.itemManager = ItemManager.New()
    self.itemType2Func = {}
    for v_4, v_5 in pairs(CommonConst.ItemType) do
        self.itemType2Func[v_5] = Util.BindSelf(self, self["UseBackpack" .. v_4 .. "ItemById"])
    end
    self.canUseLowestLvEquipItem = nil
    self.canUseLowestLvHorseItem = nil
    GameEvent:Register(GameEvent.ON_EQUIP_CHANGED, self, self.OnEquipInfoChange)
    GameEvent:Register(GameEvent.ON_HORSE_CHANGED, self, self.OnHorseInfoChange)
    GameEvent:Register(GameEvent.ON_DIANHUA_EQUIP_END, self, self.OnDianhuaEquipEnd)
end
AvatarMember.__DataInitComp__ = function(self, rData) end
AvatarMember.__WriteDataComp__ = function(self) end
AvatarMember.__DestroyComp__ = function(self)
    if self.itemManager then
        self.itemManager:Destroy()
    end
    self.itemManager = nil
end
AvatarMember.GetItemMgr = function(self)
    return self.itemManager
end
AvatarMember.GetItemNumSum = function(self)
    return self.itemManager:GetItemNumSum()
end
AvatarMember.GetAllItems = function(self)
    return self.itemManager:GetAllItems()
end
AvatarMember.GetAllItemsByType = function(self, type)
    return self.itemManager:GetItemGroupByType(type):GetAllSlot()
end
AvatarMember.GetAllItemsByEffectType = function(self, effectType)
    return self.itemManager:GetItemsByEffectType(effectType)
end
AvatarMember.RPCOnItemRemovedResponse = function(self, msgId, sproto)
    self.itemManager:SetDataByProto(sproto)
end
AvatarMember.RPCUpdateItemUseLimitResponse = function(self, msgId, sproto)
    self.itemManager:UpdateUseLimit(sproto)
end
AvatarMember.RPCOnAddItemsResponse = function(self, msgId, sproto)
    self.itemManager:AddByProto(sproto)
end
AvatarMember.RPCOnItemOverResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMember.GetPackageInfo = function(self)
    self:CallServer("RPCOnGetBackpackInfo")
end
AvatarMember.RPCOnGetBackpackInfoResponse = function(self, msgId, sproto)
    self.itemManager:AddByProto(sproto)
end
AvatarMember.RPCNotifyOneUniqueItemChangeResponse = function(self, msgId, sproto)
    self.itemManager:AddOrChangeByItem({ [1] = sproto.item })
end
AvatarMember.GetSlotNumByType = function(self, type)
    return self.itemManager:GetItemGroupByType(type):GetSlotNum()
end
AvatarMember.GetItemUseLimit = function(self, id)
    return self.itemManager:GetItemUseLimit(id)
end
AvatarMember.UseItemById = function(self, id, num, callback, uniqueId, chooseIndex)
    LogMgr:print_r("UseItemById id:%s num:%s", id, num)
    local designData = item_item[id]
    local func = self.itemType2Func[designData.type]
    if func then
        func(id, num, callback, uniqueId, chooseIndex)
    else
        assert(false, string.format("UseItemById no this func type:%s", designData.type))
    end
end
AvatarMember.RPCUseItemByIdResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCUseItemByIdResponse msgId:%s sproto:%s", msgId, sproto)
    if not sproto then
        return
    end
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    local itemCfg = item_item[sproto.id]
    if itemCfg and itemCfg.effect_type == CommonConst.ItemEffectType.UnLockCGItem then
        local loginThemeId = itemCfg.effect_args[1]
        ClientProxy:InsertActiveLoginTheme(loginThemeId)
    end
    GameEvent:Fire(GameEvent.ON_ITEM_CHANGED, sproto.chooseIndex_num)
    MessageMgr:ShowMessageByName("ImpBackpack_use_item_success")
end
AvatarMember.UseBackpackPropItemById = function(self, id, uniqueId, chooseIndex_num, intList)
    self:CallServer("RPCUseItemById", { id = id, uniqueId = uniqueId, chooseIndex_num = chooseIndex_num, intList = intList })
end
AvatarMember.UseMultiBackpackPropItemById = function(self, useItems)
    self:CallServer("RPCUseMultiItemsById", { items = useItems })
end
AvatarMember.RPCUseMultiItemsByIdResponse = function(self, msgId, sproto)
    if sproto and sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMember.UseAppearEquipItem = function(self, id, num, callback, uniqueId) end
AvatarMember.UseBackpackHeroChipItemById = function(self, id, num, callback, uniqueId)
    self:UseItemOpenUI(id, num, callback)
end
AvatarMember.UseBackpackSkillChipItemById = function(self, id, num, callback, uniqueId)
    self:UseItemOpenUI(id, num, callback)
end
AvatarMember.UseItemOpenUI = function(self, id, num, callback, uniqueId, uiCallBack)
    local designData = item_item[id]
    local uiName = designData.ui_name
    local uiArgs = designData.ui_args
    UIMgr:ShowUI(uiName, function(ui)
        if uiCallBack then
            uiCallBack(ui)
        end
    end)
    local uiCls = UIMgr:GetUIByName(uiName)
    if callback then
        callback(uiCls, uiArgs)
    end
end
AvatarMember.GetItemNumById = function(self, id)
    return self.itemManager:GetItemNumById(id)
end
AvatarMember.GetItemsById = function(self, id)
    return self.itemManager:GetItemsById(id)
end
AvatarMember.HasItemById = function(self, id)
    return self.itemManager:HasItemById(id)
end
AvatarMember.SellItems = function(self, sellItemList)
    for v_5, v_6 in pairs(sellItemList) do
        local uniqueId = v_6.uniqueId
        local num = v_6.num
        if not uniqueId or type(uniqueId) ~= "number" then
            MessageMgr:ShowErrorCode(ErrCode.BACKPACK_SELL_ITEM_ERROR)
            return
        end
        if not num or type(num) ~= "number" then
            MessageMgr:ShowErrorCode(ErrCode.BACKPACK_SELL_ITEM_ERROR)
            return
        end
        local item = self.itemManager:GetItemByUniqueId(uniqueId)
        local totalNum = self.itemManager:GetItemNumByUniqueId(uniqueId)
        if not item:CheckCanSell() then
            MessageMgr:ShowErrorCode(ErrCode.BACKPACK_NOT_SELLABLE_ITEM)
            return
        end
        if totalNum < num then
            MessageMgr:ShowErrorCode(ErrCode.BACKPACK_SELLABLE_ITEM_NOT_ENOUGH)
            return
        end
    end
    LogMgr:print_r("AvatarMember:SellItems sellItemList:%s", sellItemList)
    self:CallServer("RPCSellItems", { sellItems = sellItemList })
end
AvatarMember.RPCSellItemsResponse = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCSellItemsResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
    end
end
AvatarMember.InstallEquipment = function(self, equipItem, heroUniqueId)
    local equipUniqueId = equipItem:GetUniqueID()
    LogMgr:print_r("@lhb InstallEquipment equipUniqueId:%s heroUniqueId:%s", equipUniqueId, heroUniqueId)
    self:CallServer("RPCInstallEquipment", { equipUniqueId = equipUniqueId, heroUniqueId = heroUniqueId })
end
AvatarMember.RPCInstallEquipmentResponse = function(self, msgId, sproto)
    if sproto.code == ErrCode.SUCCESS then
        local hero = self:GetHeroByUniqueID(sproto.heroUniqueId)
        local item = self.itemManager:GetItemByUniqueId(sproto.equipUniqueId)
        hero:AddEquipment(sproto.equipUniqueId, item:GetType())
        item:Equip(sproto.heroUniqueId)
        GameEvent:Fire(GameEvent.ON_INSTALL_EQUIPMENT_SUCCESS, sproto.equipUniqueId)
        GameEvent:Fire(GameEvent.ON_ITEM_CHANGED)
        if item:GetType() == CommonConst.ItemType.Equip then
            GameEvent:Fire(GameEvent.ON_EQUIP_CHANGED)
        else
            if item:GetType() == CommonConst.ItemType.Horse then
                GameEvent:Fire(GameEvent.ON_HORSE_CHANGED)
            end
        end
        self:RefreshHeroDetailRedDot(hero:GetHeroId())
    else
        MessageMgr:ShowErrorCode(sproto.code)
    end
end
AvatarMember.UninstallEquipment = function(self, equipUniqueId)
    local equipItem = self.itemManager:GetItemByUniqueId(equipUniqueId)
    if not equipItem then
        return
    end
    self:CallServer("RPCUninstallEquipment", { equipUniqueId = equipUniqueId })
end
AvatarMember.RPCUninstallEquipmentResponse = function(self, msgId, sproto)
    if sproto.code == ErrCode.SUCCESS then
        local item = self.itemManager:GetItemByUniqueId(sproto.equipUniqueId)
        local heroUniqueId = EquipmentHelper.GetHeroUniqueId(item)
        local hero = self:GetHeroByUniqueID(heroUniqueId)
        hero:RemoveEquipment(sproto.equipUniqueId)
        item:UnEquip()
        GameEvent:Fire(GameEvent.ON_UNINSTALL_EQUIPMENT_SUCCESS, sproto.equipUniqueId)
        GameEvent:Fire(GameEvent.ON_ITEM_CHANGED)
        if item:GetType() == CommonConst.ItemType.Equip then
            GameEvent:Fire(GameEvent.ON_EQUIP_CHANGED)
        else
            if item:GetType() == CommonConst.ItemType.Horse then
                GameEvent:Fire(GameEvent.ON_HORSE_CHANGED)
            end
        end
        self:RefreshHeroDetailRedDot(hero:GetHeroId())
    else
        MessageMgr:ShowErrorCode(sproto.code)
    end
end
AvatarMember.ShareItem = function(self, uniqueId)
    UIMgr:ShowUI("TipsWndUI", function(uiObj)
        uiObj:SetDefaultData(CommonConst.TipsWndUIType.ItemShare, params)
    end)
    local params = { uniqueId = uniqueId }
end
AvatarMember.ClickBackpackItemUseBtn = function(self, data)
    local itemInfo = item_item[data.id]
    local itemType = item_item[data.id].type
    if itemType == CommonConst.ItemType.HeroChip then
        local heroID = tonumber(itemInfo.ui_args)
        local hero = ClientProxy:GetHeroByHeroId(heroID)[1]
        if hero then
            UIMgr:ShowUI("HeroAdvanceUI", function(su)
                su:SetHeroData(hero)
            end)
        end
    else
        if itemType == CommonConst.ItemType.SkillChip then
            local skillID = tonumber(itemInfo.ui_args)
            local skill = ClientProxy:GetAvatarSkillBySkillID(skillID)
            if skill then
                UIMgr:ShowUI("BaoWuUI", function(sdu)
                    sdu:SetData({ skill = skill })
                end)
            end
        else
            if itemType == CommonConst.ItemType.EnlightenChip then
                local heroID = tonumber(itemInfo.ui_args)
                local hero = ClientProxy:GetHeroByHeroId(heroID)[1]
                if hero then
                    UIMgr:ShowUI("HeroAwakeUI", function(su)
                        su:SetHeroEnlightData(hero)
                    end)
                end
            else
                if IdIsWarbookItem(data.id) then
                    local list, code = ClientProxy:GetFitHeroesByWarbookItem(data.id)
                    if #list == 0 then
                        MessageMgr:ShowErrorCode(code)
                        return
                    end
                    if #list == 1 then
                        local hero = list[1]
                        MessageMgr:ShowMessageBox(nil, MessageMgr:FormatMessageByName("Warbook_use_item_tip", { item = item_item[data.id].name, hero = hero:GetHeroName() }), function()
                            ClientProxy:SRPC_UseWarbookItem(data.id, hero:GetID())
                        end, function() end)
                    else
                        ClientProxy:UseItemOpenUI(data.id, 1, nil, nil, function(uiCls)
                            uiCls:SetWarbookChooseList(list, data.id)
                        end)
                    end
                else
                    if itemInfo.effect_type == CommonConst.ItemEffectType.AddInventory or itemInfo.effect_type == CommonConst.ItemEffectType.AddRandomEquipment or itemInfo.effect_type == CommonConst.ItemEffectType.AddTalentPoint or itemInfo.effect_type == CommonConst.ItemEffectType.UnlockBadge or itemInfo.effect_type == CommonConst.ItemEffectType.AddInventoryWithGuarantee or itemInfo.effect_type == CommonConst.ItemEffectType.UnLockCGItem then
                        UIMgr:ShowUI("UseObjectUI", function(cls)
                            cls:SetData(data)
                        end)
                        if itemInfo.client_args1 then
                            ClientProxy:UseItemOpenUI(data.id, 1, nil, nil, function(uiCls)
                                uiCls:SetDecorationType(itemInfo.client_args1)
                            end)
                        end
                    else
                        if itemInfo.effect_type == CommonConst.ItemEffectType.PlayerChoose or itemInfo.effect_type == CommonConst.ItemEffectType.UsedLimitChooseItem then
                            UIMgr:ShowUI("ChooseObjectUI", function(cls)
                                cls:SetData(data)
                            end)
                        else
                            if itemInfo.effect_type == CommonConst.ItemEffectType.PlayerChooseTimeLimitHero then
                                UIMgr:ShowUI("ChooseObjectUI", function(cls)
                                    cls:SetData(data, CommonConst.ChooseObjectUIType.returnHero)
                                end)
                            else
                                if itemInfo.effect_type == CommonConst.ItemEffectType.PlayerChooseTimeLimitSkill then
                                    UIMgr:ShowUI("ChooseObjectUI", function(cls)
                                        cls:SetData(data, CommonConst.ChooseObjectUIType.LimitSkill)
                                    end)
                                else
                                    if itemInfo.effect_type == CommonConst.ItemEffectType.ReturnPassChooseTimeLimitHero then
                                        if ClientProxy:CheckIsBackPlayerServer() then
                                            MessageMgr:ShowMessageByName("item_cant_use_in_back_server")
                                            return
                                        end
                                        UIMgr:ShowUI("ChooseItemCommonUI", function(cls)
                                            local ret = { maxCount = 1, type = CommonConst.ChooseItemCommonType.ReturnPassChooseTimeLimitHero, itemId = data.id }
                                            cls:SetData(ret)
                                        end)
                                    else
                                        if itemInfo.effect_type == CommonConst.ItemEffectType.ReturnPassChooseTimeLimitSkill then
                                            if ClientProxy:CheckIsBackPlayerServer() then
                                                MessageMgr:ShowMessageByName("item_cant_use_in_back_server")
                                                return
                                            end
                                            UIMgr:ShowUI("ChooseItemCommonUI", function(cls)
                                                local ret = { maxCount = 1, type = CommonConst.ChooseItemCommonType.ReturnPassChooseTimeLimitSkill, itemId = data.id }
                                                cls:SetData(ret)
                                            end)
                                        else
                                            if itemInfo.effect_type == CommonConst.ItemEffectType.PlayerChooseCopySkill then
                                                UIMgr:ShowUI("ChooseObjectUI", function(cls)
                                                    cls:SetData(data, CommonConst.ChooseObjectUIType.SelectCopySkill)
                                                end)
                                            else
                                                if itemInfo.effect_type == CommonConst.ItemEffectType.PlayerChooseResource then
                                                    UIMgr:ShowUI("ResourceBoxUseWndUI", function(cls)
                                                        cls:SetData(data)
                                                    end)
                                                else
                                                    if itemInfo.effect_type == CommonConst.ItemEffectType.PlayerChooseTalentedPeople then
                                                        UIMgr:ShowUI("ChooseObjectUI", function(cls)
                                                            cls:SetData(data, CommonConst.ChooseObjectUIType.TalentedPeople)
                                                        end)
                                                    else
                                                        if itemInfo.effect_type == CommonConst.ItemEffectType.AddArmyEnergy or itemInfo.effect_type == CommonConst.ItemEffectType.AddArmyRedif or itemInfo.effect_type == CommonConst.ItemEffectType.DelInjuredState or itemInfo.effect_type == CommonConst.ItemEffectType.DelInjuredAndAddRedif or itemInfo.effect_type == CommonConst.ItemEffectType.AddArmyMorale then
                                                            UIMgr:ShowUI("TeamAddEnergyUI", function(cls)
                                                                cls:SetData(itemInfo.effect_type, data)
                                                            end)
                                                        else
                                                            if itemInfo.effect_type == CommonConst.ItemEffectType.AddArmyBuff then
                                                                UIMgr:ShowUI("TeamAddBuffUI", function(cls)
                                                                    cls:SetData(data)
                                                                end)
                                                            else
                                                                if itemInfo.effect_type == CommonConst.ItemEffectType.TryToDo then
                                                                    local args = itemInfo.ui_args
                                                                    if self[args] then
                                                                        self[args](self)
                                                                    else
                                                                        local argList = Util.split2(args, ";")
                                                                        local funcName = argList[1]
                                                                        if self[funcName] then
                                                                            self[funcName](self, itemInfo)
                                                                        end
                                                                    end
                                                                else
                                                                    if itemInfo.effect_type == CommonConst.ItemEffectType.OpenUI then
                                                                        if data.id == ItemIdDefine.RecruitCommand or data.id == ItemIdDefine.FamousCommand then
                                                                            UIMgr:ShowUI(item_item[data.id].ui_name, function(ui)
                                                                                ui:OpenUIByBackpack(data.id)
                                                                            end)
                                                                        else
                                                                            UIMgr:ShowUI(item_item[data.id].ui_name)
                                                                        end
                                                                    else
                                                                        if itemInfo.effect_type == CommonConst.ItemEffectType.UseAppearanceItem then
                                                                            local appearanceId = (itemInfo.get_effect_arg[2] or 0)
                                                                            local appearanceType = (itemInfo.get_effect_arg[1] or 0)
                                                                            local isCanSell = BackpackHelper:IsItemCanSell(data.id)
                                                                            local timeType = AppearanceHelper:GetAppearanceTimeTypeCfgById(appearanceId)
                                                                            local appearanceInfo = ClientProxy:GetAppearanceInfo(appearanceId, appearanceType)
                                                                            local failedFunc = function()
                                                                                if isCanSell then
                                                                                    MessageMgr:ShowErrorCode(ErrCode.APPEARANCE_ALREADY_HAVE_CAN_SELL)
                                                                                else
                                                                                    MessageMgr:ShowErrorCode(ErrCode.APPEARANCE_ALREADY_UNLOCKED)
                                                                                end
                                                                            end
                                                                            if timeType == CommonConst.PlayerAppearanceTimeType.Normal then
                                                                                if appearanceInfo and appearanceInfo.permanent then
                                                                                    failedFunc()
                                                                                    return
                                                                                end
                                                                            else
                                                                                if ClientProxy:IsHaveAppearance(appearanceId, appearanceType) then
                                                                                    failedFunc()
                                                                                    return
                                                                                end
                                                                            end
                                                                            if appearanceType == CommonConst.AppearanceType.HeroSkin then
                                                                                local cfg = ClientProxy:GetHeroSkinCfg(appearanceId)
                                                                                if cfg then
                                                                                    local heroData = (ClientProxy:GetHeroDataById(cfg.heroID) or nil)
                                                                                    if heroData == nil then
                                                                                        heroData = AvatarHeroObj.New({ heroID = cfg.heroID, level = ClientProxy:GetGlobalMinHeroLevel() })
                                                                                        heroData.isChip = true
                                                                                        heroData.chipNum = 0
                                                                                    end
                                                                                    UIMgr:ShowUI("HeroDetailUI", function(hdu)
                                                                                        hdu:SetHeroPreSkinData(heroData, CommonConst.HeroLibraryUsage.Skin, true, appearanceId)
                                                                                    end)
                                                                                end
                                                                            else
                                                                                if appearanceType == CommonConst.AppearanceType.SkillSkin then
                                                                                    local checkLockHeroMsg = AppearanceHelper:GetAppearanceSingleLockMsg(appearanceType, appearanceId, "item")
                                                                                    local cfg = ClientProxy:GetAppearanceCfgById(appearanceId)
                                                                                    local isLimit = 0 < (AppearanceHelper:GetAppearanceLastTimeByItem(data.id) or 0)
                                                                                    local hasSkill = nil
                                                                                    local isInitSkill, heroId = HeroAndSkillHelper:CheckIsInitSkill(cfg.skill_id)
                                                                                    if isInitSkill then
                                                                                        hasSkill = ClientProxy:HaveHeroById(heroId)
                                                                                    else
                                                                                        hasSkill = ClientProxy:GetAvatarSkillBySkillID(cfg.skill_id)
                                                                                    end
                                                                                    local buyLimitCheckFunc = function()
                                                                                        if isLimit and not hasSkill then
                                                                                            MessageMgr:ShowMessageBox("", MessageMgr:FormatMessageByName("backpack_item_skill_limit_check"), function()
                                                                                                ClientProxy:UnlockedAppearanceHandle(appearanceId, appearanceType, data.id, true)
                                                                                            end, function() end)
                                                                                        else
                                                                                            ClientProxy:UnlockedAppearanceHandle(appearanceId, appearanceType, data.id, true)
                                                                                        end
                                                                                    end
                                                                                    if checkLockHeroMsg then
                                                                                        MessageMgr:ShowMessageBox("", checkLockHeroMsg, function()
                                                                                            buyLimitCheckFunc()
                                                                                        end, function() end)
                                                                                    else
                                                                                        buyLimitCheckFunc()
                                                                                    end
                                                                                else
                                                                                    if appearanceType == CommonConst.AppearanceType.EmojiAndMsg then
                                                                                        ClientProxy:RPCUseAppearanceItems(appearanceId, appearanceType, { [1] = { count = 1, id = data.id } }, false)
                                                                                    else
                                                                                        ClientProxy:UnlockedAppearanceHandle(appearanceId, appearanceType, data.id, true)
                                                                                    end
                                                                                end
                                                                            end
                                                                        else
                                                                            if itemInfo.effect_type == CommonConst.ItemEffectType.UseUnionHistoryItem then
                                                                                if ClientProxy:CheckSeasonProcessByFunction("RPCOnLockUnion") then
                                                                                    MessageMgr:ShowErrorCode(ErrCode.ERR_CAN_NOT_USE_UNION_HISTORY_AFTER_SEASON_SETTLE)
                                                                                else
                                                                                    if ClientProxy:CheckJoinedUnion() then
                                                                                        ClientProxy:TryBindUnionHistory(data.uniqueId)
                                                                                    else
                                                                                        UIMgr:ShowUI("UnionCreateUI")
                                                                                    end
                                                                                end
                                                                            else
                                                                                if itemInfo.effect_type == CommonConst.ItemEffectType.UseTeamHistoryItem then
                                                                                    local seasonprocess = ClientProxy:GetCurSeasonProcessId()
                                                                                    if seasonprocess ~= CommonConst.SeasonProcess.CrossCreateTeam then
                                                                                        MessageMgr:ShowMessageByName("season_no_create_team_process")
                                                                                        return
                                                                                    end
                                                                                    if ClientProxy:HasSeasonTeam() then
                                                                                        MessageMgr:ShowMessageByName("season_create_team_already_has")
                                                                                        return
                                                                                    end
                                                                                    UIAgent:OpenSeasonTeamSelectUI()
                                                                                    UIMgr:ShowUI("SeasonCreateTeamWndUI")
                                                                                    UIMgr:HideUI("BackpackUI")
                                                                                else
                                                                                    if itemInfo.effect_type == CommonConst.ItemEffectType.RemoveSkillOnEquip then
                                                                                        UIMgr:ShowUI("BackpackItemUsingUI", function(ui)
                                                                                            ui:SetData(data, ui.OperationType.Unseal)
                                                                                        end)
                                                                                    else
                                                                                        if itemInfo.effect_type == CommonConst.ItemEffectType.AddSkillEffectOnEquip or itemInfo.effect_type == CommonConst.ItemEffectType.AddSkillEffectOnHorse then
                                                                                            UIMgr:ShowUI("BackpackItemUsingUI", function(cls)
                                                                                                cls:SetData(data)
                                                                                            end)
                                                                                        else
                                                                                            if itemInfo.effect_type == CommonConst.ItemEffectType.SendWorldHorn then
                                                                                                UIMgr:HideUI("MainSocialUI")
                                                                                                UIMgr:ShowUI("MainSocialUI", function(ui)
                                                                                                    ui:SetMainState(CommonConst.ChatMainStateType.Public)
                                                                                                    ui:RefreshWorldHornSpriteAndRT(true)
                                                                                                end)
                                                                                            else
                                                                                                if itemInfo.effect_type == CommonConst.ItemEffectType.AddArmyTypeForHero then
                                                                                                    local addType = ArmsAdvancedHelper:GetArmsAddType(data.id)
                                                                                                    local list = ArmsAdvancedHelper:GetAllCanAddArmsHeroList(addType)
                                                                                                    if not next(list) then
                                                                                                        MessageMgr:ShowErrorCode(ErrCode.ADD_ARMY_NO_HERO)
                                                                                                        return
                                                                                                    end
                                                                                                    ClientProxy:UseItemOpenUI(data.id, 1, nil, nil, function(uiCls)
                                                                                                        uiCls:SetAddArmyChooseList(list, data.id)
                                                                                                    end)
                                                                                                else
                                                                                                    if itemInfo.effect_type == CommonConst.ItemEffectType.ChargeMonthlyCard then
                                                                                                        local payId = item_item[data.id].effect_args[2]
                                                                                                        local backTrackDay = WelfareMgr:GetCurMonthCardBackTrackingDay(payId)
                                                                                                        local configInfo = welfare_monthly_card[payId]
                                                                                                        local args = { itemName1 = pay_config[payId].name, itemName2 = money_money[configInfo.item_id].Name, itemNum2 = configInfo.item_num, itemName3 = money_money[configInfo.every_day_item_id].Name, itemNum3 = configInfo.every_day_num, day = configInfo.duration_time }
                                                                                                        local otherData = { monthlyCardGift = { backTrackDay = backTrackDay, clickRuleBtnCallback = function(uiBtnObj)
                                                                                                            UIMgr:ShowUI("TipsUI", function(cls)
                                                                                                                local tipsData = { tipsType = CommonConst.TipsType.CommonInfo, commonInfo = { title = "", desc = MessageMgr:FormatMessageByName("monthly_card_reissue_tip2") }, tipsDirection = CommonConst.TipsDirection.RightUp }
                                                                                                                cls:InitTips(tipsData, uiBtnObj.transform)
                                                                                                            end)
                                                                                                        end } }
                                                                                                        MessageMgr:ShowMessageBox(nil, MessageMgr:FormatMessageByName("welfare_monthly_card_gift_use_tip1", args), function()
                                                                                                            ClientProxy:UseItemById(data.id, data.uniqueId, { [1] = { val = 1, key = data.id } })
                                                                                                        end, function() end, nil, nil, nil, nil, nil, otherData)
                                                                                                    else
                                                                                                        if itemInfo.effect_type == CommonConst.ItemEffectType.HexagramBox then
                                                                                                            UIMgr:ShowUI("ChooseObjectUI", function(cls)
                                                                                                                cls:SetData(data, CommonConst.ChooseObjectUIType.Trigram)
                                                                                                            end)
                                                                                                        else
                                                                                                            if itemInfo.effect_type == CommonConst.ItemEffectType.GotoRandomGroundArmy then
                                                                                                                local team = {}
                                                                                                                local armyTeamList = ClientProxy:GetMainCityArmyTeamList()
                                                                                                                for v_9, v_10 in pairs((armyTeamList or {})) do
                                                                                                                    if v_10:CheckHaveHero() and not v_10:IsArmyInBuilding() then
                                                                                                                        table.insert(team, v_10)
                                                                                                                    end
                                                                                                                end
                                                                                                                if next(team) then
                                                                                                                    local idx = math.random(1, #team)
                                                                                                                    local armyId = team[idx].ID
                                                                                                                    local army = MapMgr:GetArmy(armyId)
                                                                                                                    local carrierId = 0
                                                                                                                    if army then
                                                                                                                        carrierId = army:GetCarrierId()
                                                                                                                        UIMgr:HideUI("BackpackUI")
                                                                                                                        GoToMgr:GotoImitateSelectTeam(carrierId, armyId, false, false)
                                                                                                                    end
                                                                                                                else
                                                                                                                    MessageMgr:ShowMessageByName("cur_has_not_ground_army")
                                                                                                                end
                                                                                                            else
                                                                                                                if itemInfo.effect_type == CommonConst.ItemEffectType.KnotFate then
                                                                                                                    ClientProxy:UseItemOpenUI(data.id, 1, nil, nil, function(uiCls)
                                                                                                                        uiCls:SetAddFateChooseList(data.id)
                                                                                                                    end)
                                                                                                                else
                                                                                                                    if itemInfo.effect_type == CommonConst.ItemEffectType.KnotFateSymbol then
                                                                                                                        ClientProxy:UseItemOpenUI(data.id, 1, nil, nil, function(uiCls)
                                                                                                                            uiCls:SetAddFateChooseList(data.id)
                                                                                                                        end)
                                                                                                                    else
                                                                                                                        if itemInfo.effect_type == CommonConst.ItemEffectType.TreatmentMedicine then
                                                                                                                            MessageMgr:ShowMessageBox(nil, MessageMgr:FormatMessageByName("treatment_medicine_use_check_tip"), function()
                                                                                                                                ClientProxy:UseItemById(data.id, data.uniqueId, { [1] = { val = 1, key = data.id } })
                                                                                                                            end, function() end)
                                                                                                                        else
                                                                                                                            if itemInfo.effect_type == CommonConst.ItemEffectType.GroupSwitch then
                                                                                                                                local list = GroupSwitchHelper:GetGroupSwitchHeroList()
                                                                                                                                if not next(list) then
                                                                                                                                    MessageMgr:ShowErrorCode(ErrCode.ADD_ARMY_NO_HERO)
                                                                                                                                    return
                                                                                                                                end
                                                                                                                                ClientProxy:UseItemOpenUI(data.id, 1, nil, nil, function(uiCls)
                                                                                                                                    uiCls:SetGroupSwitchChooseList(list, data.id)
                                                                                                                                end)
                                                                                                                            else
                                                                                                                                if itemInfo.effect_type == CommonConst.ItemEffectType.ActivityCommonLetter then
                                                                                                                                    ClientProxy:UseItemOpenUI(data.id, 1, nil, nil, function(uiCls)
                                                                                                                                        uiCls:SetDecorationType(item_item[data.id].effect_args)
                                                                                                                                    end)
                                                                                                                                else
                                                                                                                                    if itemInfo.effect_type == CommonConst.ItemEffectType.AddFreeChangeName then
                                                                                                                                        local canFreeChangeNameCount = ClientProxy:CheckCanFreeChangeName()
                                                                                                                                        local title = ""
                                                                                                                                        local contentKey = (canFreeChangeNameCount and "name_change_card_use_check_tip_free" or "name_change_card_use_check_tip_use_item")
                                                                                                                                        local content = MessageMgr:FormatMessageByName(contentKey)
                                                                                                                                        MessageMgr:ShowMessageBox(title, content, function()
                                                                                                                                            if canFreeChangeNameCount then
                                                                                                                                                UIMgr:ShowUI("PersonalNameUI")
                                                                                                                                            else
                                                                                                                                                ClientProxy:UseItemById(data.id, data.uniqueId, { [1] = { val = 1, key = data.id } })
                                                                                                                                            end
                                                                                                                                        end, function() end)
                                                                                                                                    else
                                                                                                                                        if itemInfo.effect_type == CommonConst.ItemEffectType.PlayerChooseHeroSkin then
                                                                                                                                            UIMgr:ShowUI("ChooseObjectUI", function(cls)
                                                                                                                                                cls:SetData(data, CommonConst.ChooseObjectUIType.HeroSkin)
                                                                                                                                            end)
                                                                                                                                        end
                                                                                                                                    end
                                                                                                                                end
                                                                                                                            end
                                                                                                                        end
                                                                                                                    end
                                                                                                                end
                                                                                                            end
                                                                                                        end
                                                                                                    end
                                                                                                end
                                                                                            end
                                                                                        end
                                                                                    end
                                                                                end
                                                                            end
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end
AvatarMember.TryOpenCityManager = function(self)
    local buildId = UnionCityUtils:GetSelfBelongCity()
    if buildId then
        UIMgr:ShowUI("UnionCityManageUI", function(uiObj)
            uiObj:SetDefaultCity(buildId)
        end)
    else
        MessageMgr:ShowMessageByName("city_not_belong_to")
    end
end
AvatarMember.TryOpenRecruitHorseUI = function(self, showType)
    local manorList = ClientProxy:GetManorListByType(CommonConst.ManorBuildingType.HorseMarket)
    if 0 < #manorList then
        UIMgr:ShowUI("RecruitHorseUI", function(cls)
            cls:PreSelectEnterWindow((showType or ClientConst.RecruitHorsePanelType.picking))
        end)
    else
        MessageMgr:ShowMessageByName("RecruitHorseUI_horse_not_build")
    end
end
AvatarMember.TryOpenRecruitHorseHighPick = function(self)
    self:TryOpenRecruitHorseUI(ClientConst.RecruitHorsePanelType.highPick)
end
AvatarMember.TryOpenRecruitHorseHighFeed = function(self)
    self:TryOpenRecruitHorseUI(ClientConst.RecruitHorsePanelType.eat)
end
AvatarMember.TryOpenMixHorseUI = function(self, preSelectLeftHorseId)
    local manorList = ClientProxy:GetManorListByType(CommonConst.ManorBuildingType.HorseMarket)
    if 0 < #manorList then
        local taskId = ClientProxy:GetTaskIdByFunction("RPCHorseComposite")
        if ClientProxy:GetCurGlobalTaskId() < taskId then
            MessageMgr:ShowMessageByName("SpeedTrain_Unlock_Tips", { stageName = global_task_global_task[taskId].name })
            return
        end
        UIMgr:ShowUI("RecruitHorseUI", function(cls)
            cls:PreSelectEnterWindow(ClientConst.RecruitHorsePanelType.mix)
            if preSelectLeftHorseId then
                cls:PreSelectLeftHorseMixId(preSelectLeftHorseId)
            end
        end)
    else
        MessageMgr:ShowMessageByName("RecruitHorseUI_horse_not_build")
    end
end
AvatarMember.TryOpenEquipmentHouseUI = function(self, optType, data)
    local manorList = ClientProxy:GetManorListByType(CommonConst.ManorBuildingType.Smithy)
    if 0 < #manorList then
        local equipHouseUI = UIMgr:GetUIByName("EquipHouseUI")
        if equipHouseUI and equipHouseUI:IsShow() then
            equipHouseUI:SetData(optType, data)
            equipHouseUI:OnShow()
        end
        UIMgr:ShowUI("EquipHouseUI", function(ui)
            ui:SetData(optType, data)
        end)
        return true
    else
        MessageMgr:ShowMessageByName("RecruitHorseUI_EquipHouse_not_build")
        return false
    end
end
AvatarMember.TryOpenEquipDazaoUI = function(self, itemInfo)
    if itemInfo then
        local itemId = itemInfo.id
        local equipmentType = Util.split2(itemInfo.ui_args, ";")[2]
        equipmentType = (tonumber(equipmentType) or equipmentType)
        self:TryOpenEquipmentHouseUI(CommonConst.EquipHouseOptType.Dazao, { matId = itemId, equipmentType = equipmentType })
    else
        self:TryOpenEquipmentHouseUI(CommonConst.EquipHouseOptType.Dazao)
    end
end
AvatarMember.TryOpenEquipCuilianUI = function(self)
    self:TryOpenEquipmentHouseUI(CommonConst.EquipHouseOptType.Cuilian)
end
AvatarMember.TryOpenEquipDianhuaUI = function(self)
    self:TryOpenEquipmentHouseUI(CommonConst.EquipHouseOptType.Dianhua)
end
AvatarMember.TryOpenLotteryActivityUI = function(self, itemInfo)
    local targetActivityId = nil
    if itemInfo and not string.isNilOrEmpty(itemInfo.ui_args) then
        local activityId = Util.split2(itemInfo.ui_args, ";")[2]
        if activityId and tonumber(activityId) then
            targetActivityId = tonumber(activityId)
        end
    end
    if targetActivityId then
        ActivityMgr:ShowActivityByType(ActivityMgr:GetActivityTypeById(targetActivityId), nil, nil, targetActivityId)
    else
        local lotteryType = activity_ActivityType.AppearanceLottery.content
        local springLotteryType = activity_ActivityType.SpringFestivalLottery.content
        if ActivityMgr:CheckOpenByActivityType(springLotteryType) then
            ActivityMgr:ShowActivityByType(springLotteryType)
        else
            if ActivityMgr:CheckOpenByActivityType(lotteryType) then
                ActivityMgr:ShowActivityByType(lotteryType)
            end
        end
    end
end
AvatarMember.ClickFromWhereBtn = function(self, id, renderData, i)
    local objectData = self:GetObjectDataFormatCfg(id, renderData)
    local gainWayList = objectData.gainWayList
    if gainWayList and gainWayList[i] and not item_item[gainWayList[i][1]] and gainWayList[i][2] then
        local funcStr = gainWayList[i][2]
        load("return " .. funcStr)()
        return true
    end
    return false
end
AvatarMember.ClickFromWhereUseBtn = function(self, id, renderData, i)
    local objectData = self:GetObjectDataFormatCfg(id, renderData)
    local gainWayList = objectData.gainWayList
    if gainWayList and gainWayList[i] and item_item[gainWayList[i][1]] then
        local canUseItemId = self:CheckHasItem(gainWayList[i])
        if canUseItemId then
            ClientProxy:ClickBackpackItemUseBtn({ id = canUseItemId, count = ClientProxy:GetItemNumById(canUseItemId), uniqueId = ClientProxy:GetItemsById(canUseItemId)[1]:GetUniqueID() })
            return true
        end
    end
    return false
end
AvatarMember.ClickResourcesUseBtn = function(self, id, renderData, i, lackRes)
    local objectData = self:GetObjectDataFormatCfg(id, renderData)
    local gainWayList = objectData.gainWayList
    if gainWayList and gainWayList[i] and item_item[gainWayList[i][1]] then
        local canUseItemId = self:CheckHasItem(gainWayList[i])
        if canUseItemId then
            ClientProxy:ClickBackpackItemUseBtn({ id = canUseItemId, lackRes = lackRes, count = ClientProxy:GetItemNumById(canUseItemId) })
            return true
        end
    end
    return false
end
AvatarMember.GetObjectName = function(self, id)
    if IdIsCurrency(id) or IdIsUnionCurrency(id) then
        return money_money[id].Name
    else
        if IdIsItem(id) then
            return item_item[id].name
        else
            LogMgr:error("do not support this id:%s", id)
        end
    end
end
AvatarMember.GetObjectDataFormatCfg = function(self, id, renderData)
    local data = {}
    if IdIsCurrency(id) or IdIsUnionCurrency(id) then
        local moneyData = money_money[id]
        data.name = moneyData.Name
        data.desc = MessageMgr:FormatMessageByString(moneyData.desc)
        if moneyData.gain_way then
            data.gainWayList = {}
            for v_8, v_9 in ipairs(moneyData.gain_way) do
                local gainWay = { [1] = MessageMgr:FormatMessageByName(v_9[1]), [2] = v_9[2] }
                table.insert(data.gainWayList, gainWay)
            end
        end
    else
        if IdIsItem(id) then
            local itemData = item_item[id]
            data.name = itemData.name
            data.desc = Util.FormatItemDescription(id, renderData)
            if itemData.gain_way then
                data.gainWayList = {}
                for v_8, v_9 in ipairs(itemData.gain_way) do
                    local gainWay = { [1] = MessageMgr:FormatMessageByName(v_9[1]), [2] = v_9[2] }
                    table.insert(data.gainWayList, gainWay)
                end
                data.gainWayTitle = itemData.tips_gain_way_title
            end
            data.item_label = itemData.item_label
        else
            LogMgr:error("do not support this id:%s", id)
        end
    end
    if IdIsEquipItem(id) then
        data.attrData = renderData.attrData
        local equipData = equipment_equip[id]
        data.equipType = equipData.type
    end
    if IdIsHorseItem(id) then
        data.attrData = renderData.attrData
        local equipData = equipment_horse[id]
        data.equipType = equipData.type
    end
    if renderData.item then
        data.count = renderData.item.num
    else
        if renderData.count and renderData.count ~= "" then
            data.count = renderData.count
        end
    end
    return data
end
AvatarMember.CheckHasItem = function(self, itemIdList)
    for v_5, v_6 in pairs(itemIdList) do
        local num = ClientProxy:GetItemNumById(v_6)
        if num and 0 < num then
            return v_6
        end
    end
end
AvatarMember.GetEquipForHeroHelper = function(self, equipUniqueId)
    local equip = ClientProxy.itemManager:GetItemByUniqueId(equipUniqueId)
    if not equip then
        return nil
    end
    return equip
end
AvatarMember.GetItemInfoByUniqueId = function(self, uniqueId)
    local item = ClientProxy.itemManager:GetItemByUniqueId(uniqueId)
    if not item then
        return nil
    end
    return item
end
AvatarMember.GetBluePrintCount = function(self)
    return self.forgeBlueprintNum
end
AvatarMember.RPCExchangeBlueprintEquipment = function(self)
    self:CallServer("RPCExchangeBlueprintEquipment")
end
AvatarMember.RPCExchangeBlueprintEquipmentResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
end
AvatarMember.ForgeForEquipment = function(self, materialId, num)
    LogMgr:print_r("AvatarMember:ForgeForEquipment materialId:%s num:%s", materialId, num)
    self:CallServer("RPCForgeForEquipment", { materialId = materialId, num = num })
end
AvatarMember.RPCForgeForEquipmentResponse = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCForgeForEquipmentResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    for v_6, v_7 in pairs(sproto.equipInfoList) do
        local cfg = item_item[v_7.id]
        if CommonConst.ItemRaity.S <= cfg.raity then
            SDKMgr:OneSDK_TrackEvent("adCommonReport", "game", nil, rapidJson.encode({ resource_type = 1, resourse_value = 0, action = "get_gold_equip", resourse_num = 1, resource_name = cfg.name }))
        end
    end
    GameEvent:Fire(GameEvent.ON_EQUIPMENT_FORGE_SUCCESS, sproto.equipInfoList)
end
AvatarMember.TryOpenScrollShop = function(self)
    GoToMgr:TryOpenFunctionUI("ManorShopUI", function()
        return ClientProxy:CheckShopOpenByType(CommonConst.ShopType.ScrollShop)
    end, "scroll_shop_not_open", function(ui)
        ui:SetData(ClientProxy:GetShopDataList(), CommonConst.ShopType.ScrollShop)
    end)
end
AvatarMember.TryOpenSeasonShop = function(self)
    GoToMgr:TryOpenFunctionUI("ManorShopUI", function()
        return ClientProxy:CheckShopOpenByType(CommonConst.ShopType.SeasonShop)
    end, "season_shop_not_open", function(ui)
        ui:SetData(ClientProxy:GetShopDataList(), CommonConst.ShopType.SeasonShop)
    end)
end
AvatarMember.DianhuaEquip = function(self, equipUniqueId)
    self:CallServer("RPCDianhuaEquip", { equipUniqueId = equipUniqueId })
end
AvatarMember.RPCDianhuaEquipResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        GameEvent:Fire(GameEvent.ON_DIANHUA_EQUIP_FAILED)
        return
    end
    local item = self.itemManager:GetItemByUniqueId(sproto.newEquipItem.uniqueId)
    item:SetData(sproto.newEquipItem)
    GameEvent:Fire(GameEvent.ON_DIANHUA_EQUIP_SUCCESS, sproto.newEquipItem)
end
AvatarMember.ConfirmDianhuaEquipAttr = function(self, dianhuaAction)
    self:CallServer("RPCDianhuaEquipEnd", { action = dianhuaAction })
end
AvatarMember.RPCDianhuaEquipEndResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    local item = self.itemManager:GetItemByUniqueId(sproto.newEquipItem.uniqueId)
    item:SetData(sproto.newEquipItem)
    GameEvent:Fire(GameEvent.ON_DIANHUA_EQUIP_END)
end
AvatarMember.RefineEquip = function(self, equipUniqueId, num, action, isContinue)
    self:CallServer("RPCRefineEquip", { equipUniqueId = equipUniqueId, num = num, action = action, isContinue = isContinue })
end
AvatarMember.RPCRefineEquipResponse = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCRefineEquipResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        GameEvent:Fire(GameEvent.ON_EQUIP_REFINE_FAILED)
        return
    end
    local item = self.itemManager:GetItemByUniqueId(sproto.newEquipItem.uniqueId)
    item:SetData(sproto.newEquipItem)
    if sproto.isContinue then
        GameEvent:Fire(GameEvent.ON_REFINE_MULTI_SUCCESS, item)
    else
        GameEvent:Fire(GameEvent.ON_REFINE_ONCE_SUCCESS, item)
    end
end
AvatarMember.GetRefineDoingEquipmentInfo = function(self)
    self:CallServer("RPCGetRefineDoingEquipmentInfo")
end
AvatarMember.RPCGetRefineDoingEquipmentInfoResponse = function(self, msgId, sproto)
    GameEvent:Fire(GameEvent.ON_GET_REFINE_DOING_EQUIP_INFO, sproto)
end
AvatarMember.RefineEquipEnd = function(self, refineAction)
    self:CallServer("RPCRefineEquipEnd", { action = refineAction })
end
AvatarMember.RPCRefineEquipEndResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCRefineEquipEndResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    local item = self.itemManager:GetItemByUniqueId(sproto.newEquipItem.uniqueId)
    item:SetData(sproto.newEquipItem)
    GameEvent:Fire(GameEvent.ON_EQUIP_REFINE_END)
end
AvatarMember.MultiRefineEquip = function(self, equipUniqueId, n, refineAction)
    LogMgr:print_r("MultiRefineEquip equipUniqueId:%s n:%s refineAction:%s", equipUniqueId, n, refineAction)
    local item = self.itemManager:GetItemByUniqueId(equipUniqueId)
    self.refineOldItemData = item:WriteData()
    GameEvent:Fire(GameEvent.ON_MULTI_EQUIP_REFINE_START, equipUniqueId, n, refineAction, true)
    self:RefineEquip(equipUniqueId, n, refineAction, true)
end
AvatarMember.GetDianhuaDoingEquipmentInfo = function(self)
    self:CallServer("RPCGetDianhuaDoingEquipmentInfo")
end
AvatarMember.RPCGetDianhuaDoingEquipmentInfoResponse = function(self, msgId, sproto)
    GameEvent:Fire(GameEvent.ON_GET_DIAN_HUA_DOING_EQUIP_INFO, sproto)
end
AvatarMember.IsCuilianOrDianhuaShow = function(self, item)
    if item.CheckCanRefine and item.CheckCanDianhua and item:CheckCanRefine() ~= ErrCode.SUCCESS and item:CheckCanDianhua() ~= ErrCode.SUCCESS then
        return false
    end
    return CommonConst.ItemRaity.S <= item:GetRaity()
end
AvatarMember.IsCuilianOrDianhuaCanOpt = function(self, item)
    return self:IsCuilianOrDianhuaShow(item)
end
AvatarMember.RPCDingXiangDianhuaEquip = function(self, equipUniqueId, itemUniqueId)
    LogMgr:print_r("RPCDingXiangDianhuaEquip %s %s", equipUniqueId, itemUniqueId)
    self:CallServer("RPCDingXiangDianhuaEquip", { equipUniqueId = equipUniqueId, itemUniqueId = itemUniqueId })
end
AvatarMember.RPCDingXiangDianhuaEquipResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCDingXiangDianhuaEquipResponse sproto:%s", sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    local item = self.itemManager:GetItemByUniqueId(sproto.newEquipItem.uniqueId)
    local oldItem = item:WriteData()
    item:SetData(sproto.newEquipItem)
    GameEvent:Fire(GameEvent.ON_DINGXIANG_DIANHUA_SUCCESS, { [1] = oldItem, [2] = sproto.newEquipItem })
end
AvatarMember.RPCUnsealEquip = function(self, equipUniqueId, itemUniqueId)
    self:CallServer("RPCUnsealEquip", { equipUniqueId = equipUniqueId, itemUniqueId = itemUniqueId })
end
AvatarMember.RPCUnsealEquipResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    self.itemManager:AddOrChangeByItem({ [1] = sproto.newEquipItem })
    MessageMgr:ShowMessageByName("ImpBackpack_use_item_success")
    GameEvent:Fire(GameEvent.ON_UNSEAL_EQUIP_SUCCESS)
end
AvatarMember.CheckChipCanRecovery = function(self, item)
    if item:GetType() == CommonConst.ItemType.HeroChip then
        local heroData = ClientProxy:GetHeroDataById(item:GetHeroId())
        return (heroData and CommonConst.TEAM_HERO_MAX_EVOLUTION_LEVEL <= heroData.evolutionLevel)
    else
        if item:GetType() == CommonConst.ItemType.SkillChip then
            local SkillData = ClientProxy:GetAvatarSkillBySkillID(item:GetSkillId())
            return (SkillData and CommonConst.TEAM_HERO_MAX_EVOLUTION_LEVEL <= SkillData.orderLevel)
        else
            if item:GetType() == CommonConst.ItemType.EnlightenChip then
                local heroData = ClientProxy:GetHeroDataById(item:GetHeroId())
                return (heroData and CommonConst.TEAM_HERO_MAX_ENLIGHTEN_LEVEL <= heroData:GetEnlightenLevel())
            else
                return false
            end
        end
    end
end
AvatarMember.CheckChipCanAdvance = function(self, item)
    if item:GetType() == CommonConst.ItemType.HeroChip then
        local heroData = ClientProxy:GetHeroDataById(item:GetHeroId())
        return ClientProxy:CheckHeroCanAdvance(heroData)
    else
        if item:GetType() == CommonConst.ItemType.SkillChip then
            local SkillData = ClientProxy:GetAvatarSkillBySkillID(item:GetSkillId())
            return ClientProxy:CheckSkillCanAdvance(SkillData)
        else
            if item:GetType() == CommonConst.ItemType.EnlightenChip then
                local heroData = ClientProxy:GetHeroDataById(item:GetHeroId())
                return (heroData and self:CheckHeroCanAwake(heroData))
            else
                return false
            end
        end
    end
end
AvatarMember.SortItemByIsRecovery = function(self, items)
    local num = #items
    local i = 1
    while i <= num do
        if ClientProxy:CheckChipCanRecovery(items[i]) then
            for i_7 = i, (#items - 1) do
                items[i_7] = items[(i_7 + 1)]
                items[(i_7 + 1)] = items[i_7]
            end
            i = (i - 1)
            num = (num - 1)
        end
        i = (i + 1)
    end
end
AvatarMember.OnEquipInfoChange = function(self)
    local oldRaity = nil
    local minRaity = nil
    self.canUseLowestLvEquipItem = nil
    local equipItems = ClientProxy:GetAllItemsByType(CommonConst.ItemType.Equip)
    for v_7, v_8 in pairs(equipItems) do
        local heroUniqueId = EquipmentHelper.GetHeroUniqueId(v_8)
        if not heroUniqueId then
            if not minRaity then
                minRaity = v_8:GetRaity()
                self.canUseLowestLvEquipItem = v_8
            else
                if v_8:GetRaity() < minRaity then
                    minRaity = v_8:GetRaity()
                    self.canUseLowestLvEquipItem = v_8
                end
            end
        end
    end
    local newRaity = nil
    if oldRaity ~= newRaity then
        ClientProxy:RefreshAllHeroReddot()
    end
end
AvatarMember.GetCanUseLowestLvEquipItem = function(self)
    return self.canUseLowestLvEquipItem
end
AvatarMember.OnHorseInfoChange = function(self)
    local oldRaity = nil
    local minRaity = nil
    self.canUseLowestLvHorseItem = nil
    local equipItems = ClientProxy:GetAllItemsByType(CommonConst.ItemType.Horse)
    for v_7, v_8 in pairs(equipItems) do
        local heroUniqueId = EquipmentHelper.GetHeroUniqueId(v_8)
        if not heroUniqueId then
            if not minRaity then
                minRaity = v_8:GetRaity()
                self.canUseLowestLvHorseItem = v_8
            else
                if v_8:GetRaity() < minRaity then
                    minRaity = v_8:GetRaity()
                    self.canUseLowestLvHorseItem = v_8
                end
            end
        end
    end
    local newRaity = nil
    if oldRaity ~= newRaity then
        ClientProxy:RefreshAllHeroReddot()
    end
end
AvatarMember.GetCanUseLowestLvHorseItem = function(self)
    return self.canUseLowestLvHorseItem
end
AvatarMember.ShowOneMessage = function(self, itemInfo)
    local messageKey = Util.split2(itemInfo.ui_args, ";")[2]
    MessageMgr:ShowMessageByName(messageKey)
end
AvatarMember.OnDianhuaEquipEnd = function(self)
    if UIMgr:IsShowOrLoading("ComposeSuccessUI") then
        UIMgr:HideUI("ComposeSuccessUI")
    end
end
AvatarMember.IsBlueprintForgeOpen = function(self)
    return ScenarioSeasonManageHelper:CheckFuncOpenInScenario("blueprint_forge")
end
AvatarMember.IsShowTeamStateInUI = function(self, effectType)
    return effectType == CommonConst.ItemEffectType.DelInjuredState or effectType == CommonConst.ItemEffectType.DelInjuredAndAddRedif
end
return AvatarMember
