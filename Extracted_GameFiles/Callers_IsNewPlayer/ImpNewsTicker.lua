-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\Proxy\AvatarMembers\ImpNewsTicker.lua
local ScenarioSeasonManageHelper = require("CommonHelper.ScenarioSeasonManageHelper")
local Queue = require("common_lib.Queue")
local AvatarMember = { __CtorComp__ = function(self)
    self.tickerQueues = {}
    for v_4, v_5 in pairs(CommonConst.NewsTickerType) do
        self.tickerQueues[v_5] = Queue.New()
    end
    self.lastTipsTeamNumberTime = {}
    self.teamHeroLvUpTimer = {}
end, __DataInitComp__ = function(self, rData) end, __WriteDataComp__ = function(self) end, __DestroyComp__ = function(self)
    self:CancelTeamHeroLvUpTimer()
end, GetTickerInfoQueue = function(self, type)
    return self.tickerQueues[type]
end, RPCNotifyAddNewsTickerUseConfigResponse = function(self, msgId, sproto)
    LogMgr:print_r("AvatarMember:RPCNotifyAddNewsTickerUseConfigResponse msgId:%s sproto:%s", msgId, sproto)
    if not sproto or not sproto.newsTickerId then
        return
    end
    if self:CheckNeedShowTicker(sproto) then
        self:AddTickerInQueues(sproto)
    end
end, CheckNeedShowTicker = function(self, sproto)
    if sproto.newsTickerId == CommonConst.NewsTickerType.RedPackage26 then
        local canAdd = false
        for v_6, v_7 in pairs((sproto.args or {})) do
            if v_7.key == "scope" then
                canAdd = self:CheckIsCanShowRPWolrdHornMsgByScope((tonumber(v_7.val) or -1))
            end
        end
        return canAdd
    end
    return true
end, AddTickerInQueues = function(self, sproto)
    local newsTickerId = sproto.newsTickerId
    local cfg = newsTicker_newsTicker[newsTickerId]
    local tickerInfoQueue = self.tickerQueues[cfg.newsTickerType]
    if tickerInfoQueue then
        tickerInfoQueue:Push(sproto)
        GameEvent:Fire(GameEvent.ON_ADD_TICKER_IN_QUEUE, cfg.newsTickerType, sproto)
    else
        LogMgr:error("no this newsTickerType newsTickerId:%s", newsTickerId)
    end
end, BuildHeroUpLvNewsTicker = function(self, heroId, level)
    LogMgr:info("BuildHeroUpLvNewsTicker heroId %s level %s", heroId, level)
    if not ClientProxy:IsNewPlayer() then
    else
        if not ScenarioSeasonManageHelper:CheckFuncOpenInScenario("hero_lv_up_tips") then
            return
        end
        if SceneController:IsNSLGScene() == false and SceneController:IsManorScene() == false then
            return
        end
        local heroCfg = heros_heros[heroId]
        if heroCfg == nil then
            return
        end
        local hero, armyTeam = ClientProxy:GetArmyHeroById(heroId)
        if not armyTeam then
            return
        end
        local teamNumber = armyTeam:GetNumber()
        local lastTricksTime = (self.lastTipsTeamNumberTime[teamNumber] or 0)
        if teamNumber == nil or (Util.GetCurTimestamp() - lastTricksTime) < 5 then
            return
        end
        if not self.teamHeroLvUpTimer[teamNumber] then
            self.lastTipsTeamNumberTime[teamNumber] = Util.GetCurTimestamp()
            local delayTime = (tonumber(game_config_common_config.hero_up_tips_delay_time.content) or 3)
            self.teamHeroLvUpTimer[teamNumber] = ClientTimer:AddTimer((delayTime * 1000), function()
                self:AddTickerInQueues(data)
                self.teamHeroLvUpTimer[teamNumber] = nil
            end)
        end
        local data = { newsTickerId = CommonConst.NewsTickerHeroUpLvId, args = { [1] = { key = "teamNumber", val = Util.GetNumberStr(teamNumber) } } }
        return
    end
end, CancelTeamHeroLvUpTimer = function(self)
    for v_4, v_5 in pairs(self.teamHeroLvUpTimer) do
        if v_5 then
            ClientTimer:CancelTimer(v_5)
        end
    end
    self.teamHeroLvUpTimer = {}
end }
return AvatarMember
