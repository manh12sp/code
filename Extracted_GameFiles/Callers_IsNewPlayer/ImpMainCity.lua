-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\Proxy\AvatarMembers\ImpMainCity.lua
local ArmyTeam = require("ArmyTeam.ArmyTeam")
local ErrorCodeHelper = require("CommonHelper.ErrorCodeHelper")
local EquipmentHelper = require("Backpack.EquipmentHelper")
local VehicleCommonHelper = require("SceneCommon.VehicleCommonHelper")
local HeroHelper = require("heros.HeroHelper")
local TalentSkillHelper = require("Talent.TalentSkillHelper")
local WxMiniGameModeHelper = require("WxMiniGameHelper.WxMiniGameModeHelper")
local MapArmyHelper = require("Map.MapArmyHelper")
local GVGHelper = require("GVG.GVGHelper")
local TalentSkillIdDefine = require("buff.TalentSkillIdDefine")
local SkillHelper = require("buff.SkillHelper")
local AvatarCity = {}
Property(AvatarCity, "moveCityCdEndTime", DataTypes.Int32Type, 0, Property.SyncToClient)
Property(AvatarCity, "buildFoundationCdEndTime", DataTypes.Int32Type, 0, Property.SyncToClient)
Property(AvatarCity, "localRebornTime", DataTypes.Int32Type, 0, Property.SyncToClient)
Property(AvatarCity, "nonLocalRebornTime", DataTypes.Int32Type, 0, Property.SyncToClient)
Property(AvatarCity, "notNewPlayerRebornCrossStateTimes", DataTypes.Int32Type, 0, Property.SyncToClient)
AvatarCity.__CtorComp__ = function(self)
    print("ImpMainCity ctor", self)
    self.mapMainCityId = 0
    self.mainCityCoord = 0
    self.callbackTab = {}
    self.ArmyTeamList = {}
    self.listeners = {}
    self.teamInfoListeners = {}
    self.autoSupplyList = {}
    self.armyAutoConscript = {}
    self.armyAutoConscriptHosting = {}
end
AvatarCity.GetMoveCityCD = function(self)
    local effectNum = self:GetBuffMgr():GetEffect(Effect.EFFECT_MOVE_CITY_CD0)
    local resetCdTime = tonumber(game_config_common_config.move_city_cd_time.content)
    if effectNum and 0 < effectNum then
        resetCdTime = effectNum
    end
    return resetCdTime
end
AvatarCity.GetMoveCityCdEndTime = function(self)
    return self.moveCityCdEndTime
end
AvatarCity.GetBuildFoundationCdEndTime = function(self)
    return self.buildFoundationCdEndTime
end
AvatarCity.GetLocalRebornCDEndTime = function(self)
    return (self.localRebornTime + tonumber(game_config_common_config.local_reborn_cool_down_time.content))
end
AvatarCity.GetNoLocalRebornCDEndTime = function(self)
    return (self.nonLocalRebornTime + tonumber(game_config_common_config.non_local_reborn_cool_down_time.content))
end
AvatarCity.GetArmyTeamList = function(self)
    return self.ArmyTeamList
end
AvatarCity.GetArmyTeamById = function(self, armyId)
    for v_5, v_6 in ipairs(self.ArmyTeamList) do
        if v_6.ID == armyId then
            return v_6
        end
    end
    return nil
end
AvatarCity.IsMyArmy = function(self, armyId)
    local rt = self:GetArmyTeamById(armyId)
    return rt ~= nil
end
AvatarCity.GetArmyStatusById = function(self, armyId)
    local mca = MapMgr:GetArmy(armyId)
    local armyStatus = nil
    local cmd = nil
    if mca then
        armyStatus = mca:GetArmyStatus()
        cmd = mca:GetArmyCmd()
    else
        armyStatus = CommonConst.SCENEARMYSTATUS.INSTRUCT
    end
    return armyStatus, cmd
end
AvatarCity.GetBuildArmyTeams = function(self, buildId, onlyMainCityTeam, onlyHubenTeam)
    local ret = {}
    local armyTeamList = self.ArmyTeamList
    if onlyMainCityTeam then
        armyTeamList = ClientProxy:GetMainCityArmyTeamList()
    elseif onlyHubenTeam then
        armyTeamList = ClientProxy:GetHubenArmyTeamList()
    end
    for v_9, v_10 in ipairs(armyTeamList) do
        if v_10:GetCurBelong() == buildId then
            table.insert(ret, v_10)
        end
    end
    if buildId == 0 then
    else
        table.sort(ret, function(a, b)
            if a.curBelongTime == b.curBelongTime then
                return a.ID < b.ID
            end
            return a.curBelongTime < b.curBelongTime
        end)
        return ret
    end
    return ret
end
AvatarCity.GetArmyTeamByNumber = function(self, number)
    for v_5, v_6 in ipairs(self.ArmyTeamList) do
        if v_6.number == number then
            return v_6
        end
    end
    return nil
end
AvatarCity.SetArmyRecommendPoint = function(self, armyNum)
    local army = ClientProxy:GetArmyTeamByNumber(armyNum)
    for v_6, v_7 in pairs(army.heroList) do
        ClientProxy:RPCHeroSetPoint(v_7:GetID(), nil, true)
    end
end
AvatarCity.GetArmyTeamIdByNumber = function(self, number)
    for v_5, v_6 in ipairs(self.ArmyTeamList) do
        if v_6.number == number then
            return v_6:GetArmyId()
        end
    end
    return nil
end
AvatarCity.GetArmyHeroByIndex = function(self, number, index)
    local curArmyTeam = self:GetArmyTeamByNumber(number)
    if not curArmyTeam then
        return nil
    end
    for v_7, v_8 in pairs(curArmyTeam.heroList) do
        if v_8.index == index then
            return v_8
        end
    end
    return nil
end
AvatarCity.GetArmyHeroById = function(self, heroId)
    for v_5, v_6 in ipairs(self.ArmyTeamList) do
        if v_6 then
            for v_10, v_11 in pairs(v_6.heroList) do
                if v_11:GetHeroId() == heroId then
                    return v_11, v_6
                end
            end
        end
    end
    return nil
end
AvatarCity.IsAllArmyTeamInMainCity = function(self)
    local teamList = self:GetArmyTeamList()
    for v_5, v_6 in pairs(teamList) do
        local status = v_6:GetTeamStatus()
        if status ~= CommonConst.SCENEARMYSTATUS.INSTRUCT and status ~= CommonConst.SCENEARMYSTATUS.NONE then
            return false
        end
    end
    return true
end
AvatarCity.GetArmyNumHeroNumNotEqualToZero = function(self)
    local cnt = 0
    for v_5, v_6 in ipairs(self.ArmyTeamList) do
        if 0 < #v_6.heroList then
            cnt = (cnt + 1)
        end
    end
    return cnt
end
AvatarCity.SwapHeroIndex = function(self, number, srcIndex, targetIndex)
    local srcHero = self:GetArmyHeroByIndex(number, srcIndex)
    if not srcHero then
        return nil
    end
    local targetHero = self:GetArmyHeroByIndex(number, targetIndex)
    srcHero.index = targetIndex
    local rt = { [srcHero.ID] = targetIndex }
    if not targetHero then
        return rt
    end
    targetHero.index = srcIndex
    rt[targetHero.ID] = srcIndex
    return rt
end
AvatarCity.RPCNotifyMoveCityResponse = function(self, msgId, sproto)
    LogMgr:print_r("RPCNotifyMoveCityResponse sproto:%s", sproto)
    self.mainCityCoord = sproto.cityCoord
    self.CityComp.cityCoord = sproto.cityCoord
    GameEvent:Fire(GameEvent.ON_UPDATE_MAINCITY_ICON, true)
    if ClientProxy:CheckAreaResetSystemOpen() then
        ClientProxy:OnAreaResetCityPositionChange()
    end
end
AvatarCity.RPCNotifyStateChangeResponse = function(self, msgId)
    LogMgr:print_r("RPCNotifyStateChangeResponse")
    ClientProxy:ClearChatHistory(CommonConst.ChatType.State)
end
AvatarCity.RPCGetMainCityInfo = function(self)
    LogMgr:info("AvatarCity:RPCGetMainCityInfo")
    self:CallServer("RPCGetMainCityInfo")
end
AvatarCity.RPCGetMainCityInfoResponse = function(self, msgId, sproto)
    if not next(self.ArmyTeamList) then
        if table.Index(sproto.ArmyTeamList, nil, function(teamData)
            return teamData.number == 1
        end) == -1 then
            LogMgr:info("AvatarCity:RPCGetMainCityInfoResponse discard data:%s", sproto.ArmyTeamList)
            return
        end
    end
    self.mapMainCityId = sproto.ID
    self.mainCityCoord = sproto.coord
    LogMgr:info("AvatarCity:RPCGetMainCityInfoResponse msgId:%s mapMainCityId:%s mainCityCoord:%s length:%s", msgId, self.mapMainCityId, self.mainCityCoord, table.Length(sproto.ArmyTeamList))
    for v_6, v_7 in ipairs(sproto.ArmyTeamList) do
        for v_11, v_12 in pairs(v_7.heroList) do
            local hero = self:GetHeroByUniqueID(v_12.ID)
            v_7.heroList[v_11] = hero
            LogMgr:info("AvatarCity:RPCGetMainCityInfoResponse uniqueId:%s heroID:%s heroTroop:%s", v_12.ID, hero.heroID, hero.troop_num)
        end
        local team = self:GetArmyTeamByNumber(v_7.number)
        if team then
            team:InitFromData(v_7)
        else
            team = ArmyTeam.New(v_7)
            table.insert(self.ArmyTeamList, team)
        end
        team.born = self.mapMainCityId
        GameEvent:Fire(GameEvent.ON_TEAM_HERO_UPDATE, v_7.ID)
    end
    self.autoSupplyList = {}
    for v_6, v_7 in ipairs(sproto.armyAutoSupply) do
        self.autoSupplyList[v_7.index] = v_7.switch
    end
    self.armyAutoConscript = {}
    for v_6, v_7 in ipairs((sproto.armyAutoConscript or {})) do
        self.armyAutoConscript[v_7] = 1
    end
    self.armyAutoConscriptHosting = {}
    for v_6, v_7 in ipairs((sproto.armyAutoConscriptHosting or {})) do
        local armyTeam = self:GetArmyTeamById(v_7)
        if armyTeam then
            self.armyAutoConscriptHosting[armyTeam:GetNumber()] = 1
        end
    end
    GameEvent:Fire(GameEvent.ON_MAIN_CITY_INFO)
    GameEvent:Fire(GameEvent.TEAM_OR_HERO_INFO)
end
AvatarCity.ReqMainCityAddHero = function(self, number, index, heroUniqueID)
    local hero = self:GetHeroByUniqueID(heroUniqueID)
    local team = self:GetArmyTeamByNumber(number)
    local code = ErrCode.SUCCESS
    if hero == nil or team == nil or index < 0 or 4 < index then
        MessageMgr:ShowErrorCode(ErrCode.OPERATE_TEAM_NOT_EXIST)
        return
    end
    if hero:GetIndex() ~= 0 then
        MessageMgr:ShowErrorCode(ErrCode.ADD_HERO_USED_IN_ANOTHER_TEAM)
        return
    end
    local checkStatusCode = ErrorCodeHelper:CheckArmyStatus(team:GetTeamStatus(), { [1] = CommonConst.SCENEARMYSTATUS.INSTRUCT, [2] = CommonConst.SCENEARMYSTATUS.NONE })
    if checkStatusCode ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(checkStatusCode)
        return
    end
    for v_11, v_12 in pairs(team:GetHeroList()) do
        if v_12:GetIndex() == index then
            MessageMgr:ShowErrorCode(ErrCode.ADD_HERO_WHEN_ANOTHER_EXIST)
            return
        end
    end
    for v_11, v_12 in pairs(self:GetAllLegalHero()) do
        if v_12:GetHeroId() == hero:GetHeroId() and v_12:GetID() ~= hero:GetID() and v_12:GetIndex() ~= 0 then
            MessageMgr:ShowErrorCode(ErrCode.ADD_SAME_HERO_IN_TEAM)
            break
        end
    end
    if hero:IsInTargetState(CommonConst.HeroState.Invalid) then
        MessageMgr:ShowMessageByName("hero_story_invaild_cant_up")
        return
    end
    local skillMark = {}
    local specialSkillNumMap = {}
    for v_13, v_14 in pairs(hero:GetSkillList()) do
        skillMark[v_14:GetExclusionMark()] = true
        if v_14:IsSpecialSkill() then
            specialSkillNumMap[v_14:GetSpecialSkillType()] = ((specialSkillNumMap[v_14:GetSpecialSkillType()] or 0) + 1)
        end
    end
    for v_13, v_14 in pairs(team:GetHeroList()) do
        if v_14:GetMark() == hero:GetMark() then
            MessageMgr:ShowMessageByName("hero_story_name_hero_limit")
            return
        end
        for v_18, v_19 in pairs(v_14:GetSkillList()) do
            if skillMark[v_19:GetExclusionMark()] then
                MessageMgr:ShowErrorCode(ErrCode.COPY_SKILL_CAN_NOT_INSTALL_ARMY)
                return
            end
            if v_19:IsSpecialSkill() then
                local specialSkillType = v_19:GetSpecialSkillType()
                if specialSkillType == CommonConst.SpecialSkillType.Remould and specialSkillNumMap[specialSkillType] then
                    MessageMgr:ShowErrorCode(ErrCode.MUTEXLOCK_SKILL)
                    return
                end
                if specialSkillType == CommonConst.SpecialSkillType.Fate and specialSkillNumMap[specialSkillType] then
                    MessageMgr:ShowErrorCode(ErrCode.MUTEXLOCK_SKILL)
                    return
                end
                if specialSkillType == CommonConst.SpecialSkillType.Army and specialSkillNumMap[specialSkillType] then
                    MessageMgr:ShowErrorCode(ErrCode.ARMY_SKILL_TEAM_LIMIT)
                    return
                end
            end
        end
    end
    if HeroHelper:CheckTeamAndHeroMutuallyExclusiveAndShowBox(number, hero:GetHeroId(), index) then
        return
    end
    if code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(code)
        return
    end
    local req = { number = number, index = index, heroUniqueID = heroUniqueID }
    self:CallServer("SRPC_RPCMainCityAddHero", req)
end
AvatarCity.SRPC_RPCMainCityAddHeroResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
    else
        print(" RPCMainCityAddHero Successful", self)
        local heroID = nil
        for v_7, v_8 in ipairs(self.ArmyTeamList) do
            if v_8.number == sproto.number then
                local hv = self:GetHeroByUniqueID(sproto.heroUniqueID)
                heroID = hv:GetHeroId()
                if not v_8:GetHeroByHeroId(hv:GetHeroId()) then
                    v_8:AddHero(sproto.index, hv)
                end
                if v_8.number == 1 and 3 <= v_8:GetHeroNum() then
                    GameEvent:Fire(GameEvent.GUIDE_RECEIVE_EVENT, "Team1Full")
                end
                self:RefreshHeroDetailRedDot(hv:GetHeroId())
                break
            end
        end
        GameEvent:Fire(GameEvent.ON_TEAM_HERO_CHANGED)
        GameEvent:Fire(GameEvent.TEAM_OR_HERO_INFO)
        if heroID then
            VOAudio:PlayCMDVO(heroID, CommonConst.VOAudioType.March, nil, true)
        end
        if sproto.number == 2 and #self.ArmyTeamList[2].heroList == 3 then
            SDKMgr:OneSDK_OnGameAddiction("sg_deploy_secondteam_heroes")
            local farmFightCounts = self:GetFarmFightCounts()
            local exchangeHeroCount = UserData:GetPlayerInt("ExchangeHeroCount", 0)
            if 10 <= farmFightCounts and 1 <= exchangeHeroCount then
                SDKMgr:OneSDK_OnGameAddiction("sg_replacement_general+exploitation_resources_10+deploy_secondteam_heroes")
            end
        end
    end
end
AvatarCity.ReqMainCityExchangeHero = function(self, heroUniqueId, teamIndex, pitIndex)
    local hero = self:GetHeroByUniqueID(heroUniqueId)
    local team = self:GetArmyTeamByNumber(teamIndex)
    if hero == nil or team == nil or pitIndex < 0 or 4 < pitIndex then
        MessageMgr:ShowErrorCode(ErrCode.OPERATE_TEAM_NOT_EXIST)
    else
        if hero:GetIndex() ~= 0 then
            MessageMgr:ShowErrorCode(ErrCode.ADD_HERO_USED_IN_ANOTHER_TEAM)
            return
        end
        local checkStatusCode = ErrorCodeHelper:CheckArmyStatus(team:GetTeamStatus(), { [1] = CommonConst.SCENEARMYSTATUS.INSTRUCT, [2] = CommonConst.SCENEARMYSTATUS.NONE })
        if checkStatusCode ~= ErrCode.SUCCESS then
            MessageMgr:ShowErrorCode(checkStatusCode)
            return
        end
        for v_10, v_11 in pairs(self:GetAllLegalHero()) do
            if v_11:GetHeroId() == hero:GetHeroId() and v_11:GetID() ~= hero:GetID() and v_11:GetIndex() ~= 0 then
                MessageMgr:ShowErrorCode(ErrCode.ADD_SAME_HERO_IN_TEAM)
                return
            end
        end
        if hero:IsInTargetState(CommonConst.HeroState.Invalid) then
            MessageMgr:ShowMessageByName("hero_story_invaild_cant_up")
            return
        end
        for v_10, v_11 in pairs(team:GetHeroList()) do
            if v_11:GetMark() == hero:GetMark() and v_11:GetIndex() ~= pitIndex then
                MessageMgr:ShowMessageByName("hero_story_name_hero_limit")
                return
            end
        end
        local heroHasFateSkill = false
        local heroHasArmySkill = false
        for v_12, v_13 in pairs(hero:GetSkillList()) do
            if v_13:IsSpecialSkill() and v_13:GetSpecialSkillType() == CommonConst.SpecialSkillType.Fate then
                heroHasFateSkill = true
            end
            if v_13:IsSpecialSkill() and v_13:GetSpecialSkillType() == CommonConst.SpecialSkillType.Army then
                heroHasArmySkill = true
            end
        end
        if heroHasFateSkill or heroHasArmySkill then
            for v_12, v_13 in pairs(team:GetHeroList()) do
                if v_13:GetIndex() ~= pitIndex then
                    for v_17, v_18 in pairs(v_13:GetSkillList()) do
                        if heroHasFateSkill and v_18:IsSpecialSkill() and v_18:GetSpecialSkillType() == CommonConst.SpecialSkillType.Fate then
                            MessageMgr:ShowErrorCode(ErrCode.MUTEXLOCK_SKILL)
                            return
                        end
                        if heroHasArmySkill and v_18:IsSpecialSkill() and v_18:GetSpecialSkillType() == CommonConst.SpecialSkillType.Army then
                            MessageMgr:ShowErrorCode(ErrCode.ARMY_SKILL_TEAM_LIMIT)
                            return
                        end
                    end
                end
            end
        end
        if HeroHelper:CheckTeamAndHeroMutuallyExclusiveAndShowBox(teamIndex, hero:GetHeroId(), pitIndex) then
            return
        end
        local realDo = function()
            local proto = { heroUniqueID = heroUniqueId, number = teamIndex, index = pitIndex }
            self:CallServer("SRPC_RPCMainCityExchangeHero", proto)
        end
        self:CommonExpelCheckAndTwicePop(team:GetArmyId(), team:GetHeroByIndex(pitIndex), realDo)
        return
    end
end
AvatarCity.ReqMainCityExpelHero = function(self, number, index, cancelCallback)
    local team = self:GetArmyTeamByNumber(number)
    if team == nil then
        MessageMgr:ShowErrorCode(ErrCode.EXPEL_HERO_AT_NONE_TEAM)
    else
        local checkStatusCode = ErrorCodeHelper:CheckArmyStatus(team:GetTeamStatus(), { [1] = CommonConst.SCENEARMYSTATUS.INSTRUCT, [2] = CommonConst.SCENEARMYSTATUS.NONE })
        if checkStatusCode ~= ErrCode.SUCCESS then
            MessageMgr:ShowErrorCode(checkStatusCode)
            return
        end
        local hero = team:GetHeroByIndex(index)
        if not hero then
            MessageMgr:ShowErrorCode(ErrCode.EXPEL_HERO_AT_EMPTY)
            return
        end
        self:CommonExpelCheckAndTwicePop(team:GetArmyId(), hero, function()
            self:__RealMainCityExpelHero(number, index)
        end, cancelCallback)
        return
    end
end
AvatarCity.CommonExpelCheckAndTwicePop = function(self, armyId, hero, realDo, cancelCallback)
    local checkBattleBondAndDoNext = function()
        self:BattleBond_CheckWillLoseBond(self:GetArmyTeamById(armyId), hero:GetHeroId(), realDo, cancelCallback, true)
    end
    local checkHubenHeroTroopAndDoNext = function()
        if ClientProxy:IsHeroInHuBen(hero:GetHeroId()) and CommonConst.ARMY_HERO_FREE_REDIF_NUM < ClientProxy:GetTroopNum(hero) then
            MessageMgr:ShowMessageBox(nil, MessageMgr:FormatMessageByName("TeamInfoUI_huben_expel_hero_clear_troop_tips"), function()
                checkBattleBondAndDoNext()
            end, function()
                if cancelCallback then
                    cancelCallback()
                end
            end, nil, nil, nil, nil, "ExpelCheckHubenHeroTroop")
        else
            checkBattleBondAndDoNext()
        end
    end
    local checkHubenAutoSupplyAndDoNext = function()
        local army = self:GetArmyTeamById(armyId)
        local teamNumber = (army and army:GetNumber() or nil)
        if ClientProxy:IsHubenTeamAutoSupply(armyId) or teamNumber and ClientProxy.hubenAutoConscript[teamNumber] then
            MessageMgr:ShowMessageBox(nil, MessageMgr:FormatMessageByName("TeamInfoUI_huben_expel_hero_close_auto_tips"), function()
                checkHubenHeroTroopAndDoNext()
            end, function()
                if cancelCallback then
                    cancelCallback()
                end
            end, nil, nil, nil, nil, "ExpelCheckHubenAutoSupply")
        else
            checkHubenHeroTroopAndDoNext()
        end
    end
    if not GVGHelper:IsInGVGMode() and not self:IsNewPlayer() and not ClientProxy:IsHeroInHuBen(hero:GetHeroId()) and hero and CommonConst.ARMY_HERO_FREE_REDIF_NUM < ClientProxy:GetTroopNum(hero) then
        MessageMgr:ShowMessageBox(MessageMgr:FormatMessageByName("not_new_player_time_unload_hero_tips"), "", function()
            checkHubenAutoSupplyAndDoNext()
        end, function()
            if cancelCallback then
                cancelCallback()
            end
        end)
    else
        checkHubenAutoSupplyAndDoNext()
    end
end
AvatarCity.__RealMainCityExpelHero = function(self, number, index)
    local req = { number = number, index = index }
    self:CallServer("SRPC_RPCMainCityExpelHero", req)
end
AvatarCity.SRPC_RPCMainCityExpelHeroResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
    else
        print(" RPCMainCityExpelHero Successful")
        for v_6, v_7 in ipairs(self.ArmyTeamList) do
            if v_7.number == sproto.number then
                local heroId = v_7:GetHeroByIndex(sproto.index):GetHeroId()
                v_7:ExpelHero(sproto.index)
                self:RefreshHeroDetailRedDot(heroId)
                self:RefreshBattleBondReddot()
                break
            end
        end
        GameEvent:Fire(GameEvent.TEAM_OR_HERO_INFO)
        GameEvent:Fire(GameEvent.ON_TEAM_HERO_CHANGED)
    end
end
AvatarCity.RPCExchangeTeamHero = function(self, fromNumber, fromIndex, toNumber, toIndex)
    local ret = {}
    local teamFrom = self:GetArmyTeamByNumber(fromNumber)
    local teamTo = self:GetArmyTeamByNumber(toNumber)
    if not teamTo or not teamFrom then
        print(" team locked ")
    else
        local heroFrom = teamFrom:GetHeroByIndex(fromIndex)
        local heroTo = teamTo:GetHeroByIndex(toIndex)
        if not heroFrom and not heroTo then
            print(" hero nil ")
            return
        elseif fromNumber == toNumber and heroTo and heroFrom:GetHeroId() == heroTo:GetHeroId() then
            print(" hero same")
            return
        end
        local realDo = function()
            ret.fromNumber = fromNumber
            ret.fromIndex = fromIndex
            ret.toNumber = toNumber
            ret.toIndex = toIndex
            self:CallServer("SRPC_RPCExchangeTeamHero", ret)
        end
        if teamFrom ~= teamTo then
            if heroFrom and HeroHelper:CheckTeamAndHeroMutuallyExclusiveAndShowBox(toNumber, heroFrom:GetHeroId(), toIndex) then
                return
            end
            if heroTo and HeroHelper:CheckTeamAndHeroMutuallyExclusiveAndShowBox(fromNumber, heroTo:GetHeroId(), fromIndex) then
                return
            end
            if heroFrom then
                local hasFateSkill = false
                local hasArmySkill = false
                for v_16, v_17 in pairs(heroFrom:GetSkillList()) do
                    if v_17:IsSpecialSkill() and v_17:GetSpecialSkillType() == CommonConst.SpecialSkillType.Fate then
                        hasFateSkill = true
                    end
                    if v_17:IsSpecialSkill() and v_17:GetSpecialSkillType() == CommonConst.SpecialSkillType.Army then
                        hasArmySkill = true
                    end
                end
                if hasFateSkill or hasArmySkill then
                    for v_16, v_17 in pairs(teamTo:GetHeroList()) do
                        if v_17:GetIndex() ~= toIndex then
                            for v_21, v_22 in pairs(v_17:GetSkillList()) do
                                if hasFateSkill and v_22:IsSpecialSkill() and v_22:GetSpecialSkillType() == CommonConst.SpecialSkillType.Fate then
                                    MessageMgr:ShowErrorCode(ErrCode.MUTEXLOCK_SKILL)
                                    return
                                end
                                if hasArmySkill and v_22:IsSpecialSkill() and v_22:GetSpecialSkillType() == CommonConst.SpecialSkillType.Army then
                                    MessageMgr:ShowErrorCode(ErrCode.ARMY_SKILL_TEAM_LIMIT)
                                    return
                                end
                            end
                        end
                    end
                end
            end
            if heroTo then
                local hasFateSkill = false
                local hasArmySkill = false
                for v_16, v_17 in pairs(heroTo:GetSkillList()) do
                    if v_17:IsSpecialSkill() and v_17:GetSpecialSkillType() == CommonConst.SpecialSkillType.Fate then
                        hasFateSkill = true
                    end
                    if v_17:IsSpecialSkill() and v_17:GetSpecialSkillType() == CommonConst.SpecialSkillType.Army then
                        hasArmySkill = true
                    end
                end
                if hasFateSkill or hasArmySkill then
                    for v_16, v_17 in pairs(teamFrom:GetHeroList()) do
                        if v_17:GetIndex() ~= fromIndex then
                            for v_21, v_22 in pairs(v_17:GetSkillList()) do
                                if hasFateSkill and v_22:IsSpecialSkill() and v_22:GetSpecialSkillType() == CommonConst.SpecialSkillType.Fate then
                                    MessageMgr:ShowErrorCode(ErrCode.MUTEXLOCK_SKILL)
                                    return
                                end
                                if hasArmySkill and v_22:IsSpecialSkill() and v_22:GetSpecialSkillType() == CommonConst.SpecialSkillType.Army then
                                    MessageMgr:ShowErrorCode(ErrCode.ARMY_SKILL_TEAM_LIMIT)
                                    return
                                end
                            end
                        end
                    end
                end
            end
            local finalTeamList = {}
            if heroFrom then
                local _tbl_1 = { team = teamFrom, delHeroId = heroFrom:GetHeroId(), addHeroId = (heroTo and heroTo:GetHeroId()) }
                table.insert(finalTeamList, _tbl_1)
            end
            if heroTo then
                local _tbl_2 = { team = teamTo, delHeroId = heroTo:GetHeroId(), addHeroId = (heroFrom and heroFrom:GetHeroId()) }
                table.insert(finalTeamList, _tbl_2)
            end
            if self:BattleBond_CheckWillLoseBondAfterOperate(finalTeamList, realDo) then
                return
            end
        end
        realDo()
        return
    end
end
AvatarCity.SRPC_RPCExchangeTeamHeroResponse = function(self, msgId, sproto)
    if sproto.code == ErrCode.SUCCESS then
        local teamFrom = self:GetArmyTeamByNumber(sproto.fromNumber)
        local teamTo = self:GetArmyTeamByNumber(sproto.toNumber)
        local heroFrom = teamFrom:GetHeroByIndex(sproto.fromIndex)
        local heroTo = teamTo:GetHeroByIndex(sproto.toIndex)
        if heroFrom then
            teamFrom:ExpelHero(sproto.fromIndex, true)
        end
        if heroTo then
            teamTo:ExpelHero(sproto.toIndex, true)
        end
        if heroFrom then
            teamTo:AddHero(sproto.toIndex, heroFrom)
        end
        if heroTo then
            teamFrom:AddHero(sproto.fromIndex, heroTo)
        end
        self:RefreshBattleBondReddot()
    else
        MessageMgr:ShowErrorCode(sproto.code)
    end
    GameEvent:Fire(GameEvent.ON_TEAM_HERO_CHANGED)
end
AvatarCity.RPCChangeAutoSupply = function(self, index, switch)
    local team = self:GetArmyTeamByNumber(index)
    if not team then
        MessageMgr:ShowErrorCode(ErrCode.OPERATE_TEAM_NOT_EXIST)
        return
    end
    if self.autoSupplyList[index] ~= switch then
        self:CallServer("RPCChangeAutoSupply", { index = index, switch = switch })
    end
end
AvatarCity.RPCChangeAutoSupplyResponse = function(self, msgId, sproto)
    if sproto.code == ErrCode.SUCCESS then
        self.autoSupplyList[sproto.index] = sproto.switch
        GameEvent:Fire(GameEvent.ON_MAINCITY_AUTOSUPPLY_CHANGE)
    else
        MessageMgr:ShowErrorCode(sproto.code)
    end
end
AvatarCity.RPCChangeAutoConscript = function(self, armyId, switch)
    if (switch or self.armyAutoConscript[armyId]) and not switch and not self.armyAutoConscript[armyId] then
        return
    end
    self:CallServer("RPCChangeAutoConscript", { armyId = armyId, switch = switch })
end
AvatarCity.RPCChangeAutoConscriptResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    if sproto.switch then
        self.armyAutoConscript[sproto.armyId] = 1
    else
        self.armyAutoConscript[sproto.armyId] = nil
    end
    GameEvent:Fire(GameEvent.ON_MAINCITY_AUTOSUPPLY_CHANGE)
end
AvatarCity.RPCHeroResetAddPoint = function(self, heroUniqueID)
    self:CallServer("RPCHeroResetAddPoint", { heroUniqueID = heroUniqueID })
end
AvatarCity.RPCHeroResetAddPointResponse = function(self, msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        print(" RPCHeroResetAddPoint Failed with error code : " .. sproto.code)
    else
        print(" RPCHeroResetAddPoint Successful")
        local hero = self:GetHeroByUniqueID(sproto.heroUniqueID)
        hero:ResetPoint()
        GameEvent:Fire(GameEvent.ON_HERO_OPERATE_POINT_SUCCESS)
    end
end
AvatarCity.RPCHeroSetPoint = function(self, heroUniqueID, APData, asRecommend)
    LogMgr:print_r("AvatarCity:RPCHeroSetPoint heroUniqueID:%s APData:%s asRecommend:%s", heroUniqueID, APData, asRecommend)
    if asRecommend then
        self:CallServer("RPCHeroSetPoint", { heroUniqueID = heroUniqueID, AsRecommend = asRecommend })
    else
        self:CallServer("RPCHeroSetPoint", { AsRecommend = false, heroUniqueID = heroUniqueID, SPData = APData })
    end
end
AvatarCity.RPCHeroSetPointResponse = function(self, msgId, sproto)
    LogMgr:print_r("AvatarCity:RPCHeroSetPointResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    end
    local hero = self:GetHeroByUniqueID(sproto.heroUniqueID)
    hero:ResetPoint()
    hero:AddPoint(sproto.SPData)
    GameEvent:Fire(GameEvent.ON_HERO_OPERATE_POINT_SUCCESS)
    self:RefreshHeroDetailRedDot(hero:GetHeroId())
end
AvatarCity.GetHeroByUniqueID = function(self, heroUniqueID)
    for v_5, v_6 in pairs(self.heroList) do
        if v_6.ID == heroUniqueID then
            return v_6
        end
    end
end
AvatarCity.GetArmyTeamByHeroUniqueID = function(self, heroUniqueID)
    for v_5, v_6 in ipairs(self.ArmyTeamList) do
        for v_10, v_11 in pairs(v_6.heroList) do
            if v_11:GetID() == heroUniqueID then
                return v_6
            end
        end
    end
end
AvatarCity.__DestroyComp__ = function(self)
    print("Imp MainCity destroy", self)
end
AvatarCity.RPCUpdateTeamHeroResponse = function(self, msgId, sproto)
    LogMgr:print_r("AvatarCity:RPCUpdateTeamHeroResponse msgId:%s sproto:%s", msgId, sproto)
    local levelUp = false
    for v_7, v_8 in pairs(sproto.heroList) do
        LogMgr:info("RPCUpdateTeamHeroResponse uniqueId:%s id:%s troop:%s", v_8.ID, v_8.heroID, v_8.troop_num)
        local hero = self:GetHeroByUniqueID(v_8.ID)
        if hero then
            local originLv = hero.level
            local old = hero.energyRTime
            hero:UpdateData(v_8)
            local new = hero.energyRTime
            if old ~= new then
                self.logger:info("hero energy recover speed change, before:%s after:%s", old, new)
            end
            for i_16 = 1, 3 do
                local warbookUnlockLv = warbook_warbook_config[i_16].unlock_level
                if self:GetHeroWarbookLocked(hero:GetID(), i_16) then
                    if i_16 ~= 1 then
                        -- [jmp goto pc_72]
                    else
                        local canUnlock = true
                    end
                end
                if originLv < hero.level and warbookUnlockLv <= hero.level and originLv < warbookUnlockLv and hero.index ~= 0 and self:GetHeroWarbookLocked(hero:GetID(), i_16) then
                    local readSet = UserData:GetPlayerTable("heroWbRead")
                    readSet[hero:GetHeroId()] = nil
                    UserData:SetPlayerTable("heroWbRead", readSet)
                end
            end
            if originLv < hero.level then
                levelUp = true
                if 20 <= hero.level then
                    SDKMgr:OneSDK_OnGameAddiction("sg_hero_max_level_20")
                    if 50 <= hero.level and originLv < 50 then
                        local _tbl_1 = {}
                        _tbl_1.heroName = (heros_heros[hero.heroID] and heros_heros[hero.heroID].name or "")
                        SDKMgr:OverseasAdTrackEvent("af_herolv50", "G_herolv50", _tbl_1)
                    else
                        if 30 <= hero.level and originLv < 30 then
                            SDKMgr:OverseasAdTrackEvent("af_herolv30", "G_herolv30")
                        else
                            if 25 <= hero.level and originLv < 25 then
                                SDKMgr:OverseasAdTrackEvent("af_herolv25", "G_herolv25")
                            else
                                if originLv < 20 then
                                    SDKMgr:OverseasAdTrackEvent("af_herolv20", "G_herolv20")
                                end
                            end
                        end
                    end
                else
                    if 15 <= hero.level then
                        SDKMgr:OneSDK_OnGameAddiction("sg_hero_max_level_15")
                    end
                end
                SDKMgr:OverseasAdTrackEvent("af_herolvlup", "G_herolvlup")
            end
            self:RefreshHeroDetailRedDot(hero.heroID)
        end
    end
    local armyInfo = sproto.armyInfo
    if armyInfo then
        local army = self:GetArmyTeamById(armyInfo.armyId)
        if army then
            army:UpdateCityArmyInfo(armyInfo)
            if MapLineMgr then
                MapLineMgr:OnRunGameEventChange(armyInfo.armyId)
            end
            GameEvent:Fire(GameEvent.ON_TEAM_HERO_UPDATE, armyInfo.armyId)
        end
    end
    GameEvent:Fire(GameEvent.TEAM_OR_HERO_INFO)
    if levelUp then
        GameEvent:Fire(GameEvent.ON_ACTIVITY_UI_REFRESH)
    end
end
AvatarCity.GetCityArmyTeamInfo = function(self, armyId)
    local army = self:GetArmyTeamById(armyId)
    if not army then
        return {}
    end
    return army:GetCityArmyInfo()
end
AvatarCity.GetFirstHero = function(self, armyId)
    local army = self:GetArmyTeamById(armyId)
    if not army then
        return ""
    end
    return army:GetFirstHero()
end
AvatarCity.GetFirstHeroName = function(self, armyId)
    local army = self:GetArmyTeamById(armyId)
    if not army then
        return ""
    end
    local hero = army:GetFirstHero()
    return heros_heros[hero.heroID].name
end
AvatarCity.GetFirstHeroId = function(self, armyId)
    local army = self:GetArmyTeamById(armyId)
    if not army then
        return nil
    end
    return army:GetLeaderId()
end
AvatarCity.GetArmyPos = function(self, armyId)
    local mca = MapMgr:GetArmy(armyId)
    local posx = nil
    local posy = nil
    if mca then
        r5, r6 = MapHelper:GetCoordByInt(mca:GetCoord())
        posy = r6
        posx = r5
    else
        r5, r6 = MapHelper:GetCoordByInt(ClientProxy.CityComp.cityCoord)
        posy = r6
        posx = r5
    end
    return posx, posy
end
AvatarCity.HasArmyTeam = function(self)
    for v_4, v_5 in pairs(self.ArmyTeamList) do
        if 0 < v_5:GetHeroNum() then
            return true
        end
    end
    return false
end
AvatarCity.GetHubenTeamNum = function(self)
    local n = 0
    for v_5, v_6 in pairs(self.ArmyTeamList) do
        if MapArmyHelper.avatar_init_army_limit < v_6:GetNumber() then
            n = (n + 1)
        end
    end
    return n
end
AvatarCity.GetHasHeroHubenTeamNum = function(self)
    local n = 0
    for v_5, v_6 in pairs(self.ArmyTeamList) do
        if MapArmyHelper.avatar_init_army_limit < v_6:GetNumber() and 0 < table.Length(v_6:GetHeroList()) then
            n = (n + 1)
        end
    end
    return n
end
AvatarCity.GetHubenArmyTeamList = function(self)
    local ret = {}
    for v_5, v_6 in pairs(self.ArmyTeamList) do
        if MapArmyHelper.avatar_init_army_limit < v_6:GetNumber() then
            table.insert(ret, v_6)
        end
    end
    return ret
end
AvatarCity.GetMainCityArmyTeamList = function(self)
    local ret = {}
    for v_5, v_6 in pairs(self.ArmyTeamList) do
        if v_6:GetNumber() <= MapArmyHelper.avatar_init_army_limit then
            table.insert(ret, v_6)
        end
    end
    return ret
end
AvatarCity.RPCAvatarRebornAtState = function(self, targetStateId)
    LogMgr:print_r("RPCAvatarRebornAtState %s", targetStateId)
    self:CallServer("RPCAvatarRebornAtState", { targetStateId = targetStateId })
end
AvatarCity.RPCAvatarRebornAtStateResponse = function(self, msgId, proto)
    LogMgr:print_r("RPCAvatarRebornAtStateResponse %s", proto)
    if proto.code == ErrCode.SUCCESS then
        if proto.coord then
            MapGridMgr:JumpPostionByCoord(proto.coord, function()
                UIMgr:HideUI("CreateVersionUI")
                UIMgr:HideUI("AgainCityUI")
                UIMgr:HideUI("MoveCityUI")
                UIMgr:HideUI("ThroneHallUI")
                UIMgr:HideUI("UnionMemberRecruitWndUI")
            end, true)
        else
            UIMgr:HideUI("CreateVersionUI")
            UIMgr:HideUI("AgainCityUI")
            UIMgr:HideUI("MoveCityUI")
            UIMgr:HideUI("ThroneHallUI")
            UIMgr:HideUI("UnionMemberRecruitWndUI")
        end
        GameEvent:Fire(GameEvent.ON_AVATAR_REBORN_AT_STATE_SUCCESS)
    else
        MessageMgr:ShowErrorCode(proto.code)
        GameEvent:Fire(GameEvent.ON_AVATAR_REBORN_AT_STATE_FAIL, proto.code)
    end
    self:ClearChatHistory(CommonConst.ChatType.State)
    self:RPCGetChatMessageByType(CommonConst.ChatType.State)
end
AvatarCity.GetCanCatapultTeamList = function(self, targetCoord, buildInfo)
    local ret = {}
    local targetCoords = { [1] = targetCoord }
    if buildInfo and buildInfo.buildType == CommonConst.StructureType.CityGate and MapGridMgr:IsSingleGateBuild(buildInfo.buildId) then
        local centerBuildId = GetStructureCenterId(buildInfo.buildId)
        local gateContentType = ((CommonConst.TContentType.gate1 + GetStructureSubId(buildInfo.buildId)) - 1)
        targetCoords = BuildHelper:GetBuildContentGrids(centerBuildId, gateContentType)
    end
    for v_8, v_9 in pairs(ClientProxy.ArmyTeamList) do
        local mapArmy = MapMgr:GetArmy(v_9:GetArmyId())
        if mapArmy and mapArmy:IsInCarrier() then
            local carrier = mapArmy:GetCarrier()
            for v_15, v_16 in ipairs(targetCoords) do
                local dis = MapArmyHelper:GetEuclidDistByInt(carrier:GetCoord(), v_16)
                if VehicleCommonHelper:CheckInAttackRangeByVehicleType(carrier:GetCarrierType(), dis) == true then
                    table.insert(ret, v_9)
                    break
                end
            end
        end
    end
    return ret
end
AvatarCity.GetCanTrebuchetTeamList = function(self, centerCoord, buildInfo)
    local ret = {}
    local coordList = {}
    if buildInfo then
        if buildInfo.buildType == CommonConst.StructureType.CityGate or buildInfo.buildType == CommonConst.StructureType.FerryCity then
            coordList = { [1] = centerCoord }
        else
            if BuildHelper:CheckIsNpcCity(buildInfo.buildId) then
                coordList = MapHelper:GetNpcCityOccuCoord(buildInfo.buildId)
            else
                coordList = MapHelper:GetBuildOccuCoord(centerCoord, buildInfo.buildCfgId)
            end
        end
    else
        coordList = { [1] = centerCoord }
    end
    for v_8, v_9 in pairs(ClientProxy.ArmyTeamList) do
        local canAttack = false
        for v_14, v_15 in pairs(coordList) do
            local carrier = MapMgr:GetCarrier(v_9:GetArmyId())
            if carrier then
                local cmd = carrier:GetCurCMD()
                if cmd == CommonConst.ARMYCMD.ControlTrebuchet then
                    local gridDetailInfo = MapGridMgr:GetGridDetailInfo(carrier:GetCoord())
                    local armyBuildInfo = gridDetailInfo:GetBuildInfo()
                    if armyBuildInfo and 0 < armyBuildInfo:GetAmmunition() then
                        local range = MapArmyHelper:GetTrebuchetAttackRange()
                        local dis = MapArmyHelper:GetEuclidDistByInt(carrier:GetCoord(), v_15)
                        if range[1] <= dis and dis <= range[2] then
                            canAttack = true
                            break
                        end
                    end
                end
            end
        end
        if canAttack then
            table.insert(ret, v_9)
        end
    end
    return ret
end
AvatarCity.GetCanSpatialJumpTeamList = function(self, coord)
    local ret = {}
    local maxRange = self:GetSpatialJumpMaxRange()
    for v_7, v_8 in pairs(ClientProxy.ArmyTeamList) do
        if v_8:CheckHaveHero() then
            local carrier = MapMgr:GetCarrier(v_8:GetArmyId())
            if carrier then
                local dis = MapArmyHelper:GetEuclidDistByInt(carrier:GetCoord(), coord)
                if carrier:GetArmyStatus() == CommonConst.SCENEARMYSTATUS.REMAIN and dis ~= 0 and dis <= maxRange then
                    table.insert(ret, v_8)
                end
            end
        end
    end
    return ret
end
AvatarCity.FindHeroByEquipment = function(self, equipItem)
    local heroList = {}
    local retHero = nil
    for v_7, v_8 in pairs(self.ArmyTeamList) do
        for v_12, v_13 in pairs(v_8.heroList) do
            local hero = (v_13 or v_13)
            table.insert(heroList, hero)
        end
    end
    local mainAttr = EquipmentHelper.GetMainAttr(equipItem)
    local key = mainAttr.key
    table.sort(heroList, function(a, b)
        return b:GetAttrValue(key, ClientProxy) < a:GetAttrValue(key, ClientProxy)
    end)
    local getValue = function(hero)
        local equipUniqueId = hero:GetEquipment()
        local v = 0
        if equipUniqueId then
            local equip = self.itemManager:GetItemByUniqueId(equipUniqueId)
            if equip then
                v = (equip:GetAttrDataValue(key) or 0)
            end
        end
        return v
    end
    for v_10, v_11 in pairs(heroList) do
        if getValue(v_11) < mainAttr.val then
            retHero = v_11
            break
        end
    end
    if not retHero then
        for v_10, v_11 in pairs(self.ArmyTeamList) do
            retHero = (retHero or v_11:GetFirstHero())
        end
    end
    retHero = (retHero or Util.SortHeroTable(ClientProxy:GetAllLegalHero(true))[1])
    return retHero
end
AvatarCity.RPCAttackByArrowTowerResponse = function(self, msgId, sproto)
    local armyIds = sproto.armyIds
    local mainUI = UIMgr:GetUIByName("MainUI")
    if not mainUI or not mainUI:IsShow() or bit32.band(UIMgr.uiCamera.cullingMask, UIMgr.layerToMask[UIDef.EnumUILayer.Main]) == 0 then
        return
    end
    for v_8, v_9 in ipairs(armyIds) do
        GameEvent:Fire(GameEvent.ON_DAMAGE_TARGET_ARMY, v_9)
    end
end
AvatarCity.SelectArmyLeader = function(self, teamNumber, heroId)
    LogMgr:print_r("AvatarCity:SelectArmyLeader teamNumber:%s heroId:%s", teamNumber, heroId)
    self:CallServer("RPCSelectArmyLeader", { number = teamNumber, heroId = heroId })
end
AvatarCity.RPCSelectArmyLeaderResponse = function(self, msgId, sproto)
    LogMgr:print_r("AvatarCity:RPCSelectArmyLeaderResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    else
        MessageMgr:ShowMessageByName("common_set_success")
    end
    GameEvent:Fire(GameEvent.ON_TEAM_LEADER_SELECT_SUCCESS)
end
AvatarCity.RPCRemoveWeakBuff = function(self, resource)
    local list = {}
    for v_6, v_7 in ipairs(resource) do
        table.insert(list, { id = v_6, count = v_7 })
    end
    self:CallServer("RPCRemoveWeakBuff", { resourceList = list })
end
AvatarCity.RPCRemoveWeakBuffResponse = function(self, msgId, sproto)
    LogMgr:print_r("AvatarCity:RPCRemoveWeakBuffResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
        return
    else
        MessageMgr:ShowMessageByName("remove_remake_weak_success")
    end
    GameEvent:Fire(GameEvent.ON_REMOVE_REMAKE_WEAK_SUCCESS)
end
AvatarCity.SRPC_MoveOutOfPublicMainCity = function(self)
    self:CallServer("SRPC_MoveOutOfPublicMainCity")
end
AvatarCity.SRPC_MoveOutOfPublicMainCityResponse = function(self, msgId, sproto)
    LogMgr:info("AvatarCity:SRPC_MoveOutOfPublicMainCityResponse msgId:%s sproto:%s", msgId, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        if sproto.code == ErrCode.CREATE_AVATAR_NUM_OVER_LIMIT then
            local alreadyLimit = UserData:GetTable("MINI_GAME_AVATAR_OVER_LIMIT_INFO")
            UserData:SetTable("MINI_GAME_AVATAR_OVER_LIMIT_INFO", { serverId = CS.GameReloginData.serverId, avatarId = ClientProxy.avatarId })
            if self:IsPublicChapterDone() then
                UserData:SetInt("MINI_GAME_CHAPTER_ID", self.chapterId)
            end
            if not alreadyLimit or not alreadyLimit.serverId or not alreadyLimit.avatarId then
                CS.GameReloginData.isFirstLogin = true
            end
            NetMgr:ForceRestartGame("move out of public main city failed")
        else
            MessageMgr:ShowErrorCode(sproto.code)
        end
        return
    end
    self.mapMainCityId = sproto.newMainCityId
    self.mainCityCoord = sproto.newCoord
    local _tbl_1 = { action = "into_world", world_status = 1, player_id = ClientProxy.avatarId, world_source = (self.chapterId < 4 and 1 or 2) }
    SDKMgr:OneSDK_TrackEvent("adCommonReport", "game", nil, rapidJson.encode(_tbl_1))
    SDKMgr:MiniGameReportSoaring()
    if sproto.fromClient and SceneController:IsManorScene() then
        UIMgr:ShowUI("MiniGameRenameUI")
    end
end
AvatarCity.GetMainCityCoord = function(self)
    return self.mainCityCoord
end
AvatarCity.GetCityScore = function(self, cityID)
    local designData = map_structure_map_structure[cityID]
    if designData == nil then
        return 0
    end
    local oldScore = BuildHelper:GetStructureIntegral(cityID)
    local newScore = oldScore
    if map_structure_category[designData.general_type] and map_structure_category[designData.general_type].can_effect_build_integral == 1 then
        local buffBuild = ClientProxy:GetNationalParliamentScoreBuffBuildIds()
        local effectDict = ClientProxy:GetSixPartyParliamentScoreBuffEffectList()
        return newScore
    else
        return 0
    end
end
AvatarCity.GetMyNpcTeamGuardCfg = function(self, carrierId)
    local mapArmy = MapMgr:GetArmy(carrierId)
    if mapArmy and mapArmy:GetGuardId() then
        local guardId = mapArmy:GetGuardId()
        return guard_guard[guardId]
    end
    return nil
end
AvatarCity.GetCanDashArmyTeamList = function(self, coord)
    local talentSkill = ClientProxy:GetTalentSkill(TalentSkillIdDefine.DashGOGOGO)
    local skill = ClientProxy:GetSkillMgr():GetActiveSkillBySkillId(ClientProxy:GetSkillMgr():GetSkillIdByEffect(SkillEffect.DASH0))
    if not skill and not talentSkill then
        return nil
    end
    local result = {}
    local distanceLimit = 0
    if talentSkill then
        local talentSkillId = talentSkill:GetSkillId()
        local skillLv = ClientProxy:GetSkillLevelBySkillId(talentSkillId)
        distanceLimit = TalentSkillHelper:GetDashDisAndRealDisLimit(talentSkillId, skillLv, ClientProxy)
    end
    for v_9, v_10 in pairs(ClientProxy.ArmyTeamList) do
        if v_10:CheckHaveHero() then
            local carrier = MapMgr:GetCarrier(v_10:GetArmyId())
            if carrier then
                local distance = MapArmyHelper:GetEuclidDistByInt(carrier:GetCoord(), coord)
                if skill then
                    local battleBoatType = (v_10:GetSeasonOSDataByKey("battleBoatType") or 0)
                    distanceLimit = SkillHelper:GetDashDisAndRealDisLimit(skill:GetId(), 1, 2, ClientProxy, { battleBoatType = battleBoatType })
                end
                if distance <= distanceLimit then
                    table.insert(result, v_10)
                end
            end
        end
    end
    return result
end
AvatarCity.CheckCanGoToNslg = function(self)
    if WxMiniGameModeHelper:CheckNeedMoveOutNRename() then
        if not ClientProxy:IsPublicChapterDone() then
            local publicChapterId = (tonumber(wxMiniGame_Const.publicMainCityChapterId.content) or 0)
            MessageMgr:ShowMessageByName("mini_game_cannot_out_main_city", { chapterId = publicChapterId })
            return false
        end
        if SceneController:IsManorScene() and not ClientProxy:IsOutMainCityDone() then
            ClientProxy:SRPC_MoveOutOfPublicMainCity()
            return false
        end
        if not ClientProxy.changeNameByMiniGame then
            UIMgr:ShowUI("MiniGameRenameUI")
            return false
        end
    end
    return true
end
AvatarCity.TryGuideMoveOutNRename = function(self)
    if SceneController:IsManorScene() and (not ClientProxy:IsOutMainCityDone() or not ClientProxy.changeNameByMiniGame) then
        GoToMgr:OpenGuide(tonumber(guide_setting.out_of_manor_guide_group.content))
    end
end
AvatarCity.GetSelfBuildingTagList = function(self)
    if GVGHelper:IsInGVGWatchMode() then
    else
        local ret = {}
        for v_5, v_6 in pairs((ClientProxy:GetAllSelfBuilding() or {})) do
            if v_6.type ~= CommonConst.StructureType.ExploitBlock then
                local _tbl_1 = { name = v_6.name, type = v_6.type, cfgId = v_6.buildCfgId, coord = v_6.centerCoord, buildId = v_6.buildId, status = v_6.status, buildEndTime = v_6.buildEndTime, level = (v_6.lv or 0), markType = CommonConst.MarkType.SelfBuild, isRenovate = (v_6.isRenovate or false), renovateType = (v_6.renovateType or 0) }
                table.insert(ret, _tbl_1)
            end
        end
        local mcx, mcy = MapHelper:GetCoordByInt(ClientProxy.CityComp.cityCoord)
        table.sort(ret, function(l, r)
            if l.type == r.type then
                local lcx, lcy = MapHelper:GetCoordByInt(l.coord)
                local rcx, rcy = MapHelper:GetCoordByInt(r.coord)
                local lDis = MapArmyHelper:GetEuclidDist(lcx, lcy, mcx, mcy)
                local rDis = MapArmyHelper:GetEuclidDist(rcx, rcy, mcx, mcy)
                return lDis < rDis
            else
                local lSort = (sortOrderMap[l.type] or 0)
                local rSort = (sortOrderMap[r.type] or 0)
                if lSort ~= rSort then
                    return rSort < lSort
                end
                return l.type < r.type
            end
        end)
        local sortOrderMap = { [CommonConst.StructureType.AvatarCity] = 30, [CommonConst.StructureType.Foundation] = 20, [CommonConst.StructureType.Trebuchet] = 10, [CommonConst.StructureType.FightJusticeConstruction] = 10, [CommonConst.StructureType.GrainStorage] = 10, [CommonConst.StructureType.MedicalLodge] = 10 }
        return ret
    end
    return GVGHelper:IsInGVGWatchMode()
end
AvatarCity.GetCanAmbushArmyTeamList = function(self, coord)
    local ret = {}
    for v_6, v_7 in pairs(ClientProxy.ArmyTeamList) do
        if v_7:CheckHaveHero() then
            local carrier = MapMgr:GetCarrier(v_7:GetArmyId())
            if carrier then
                local dis = MapArmyHelper:GetEuclidDistByInt(carrier:GetCoord(), coord)
                if carrier:GetArmyStatus() == CommonConst.SCENEARMYSTATUS.REMAIN and dis == 0 then
                    table.insert(ret, v_7)
                end
            end
        end
    end
    return ret
end
AvatarCity.GetAiRadnomAiLevelCfgByType = function(self, buildType)
    local ret = {}
    for v_6, v_7 in pairs(ai_random_ai_level) do
        if v_7.category == buildType then
            table.insert(ret, v_7)
        end
    end
    table.sort(ret, function(a, b)
        return a.level < b.level
    end)
    return ret
end
AvatarCity.GetAiLevelCfg = function(self, level, buildType)
    local cfgList = self:GetAiRadnomAiLevelCfgByType(buildType)
    return (cfgList and cfgList[level] or nil)
end
return AvatarCity
