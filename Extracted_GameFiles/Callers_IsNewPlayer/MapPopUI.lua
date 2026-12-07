-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScripts\UI\Control\MapPopUI.lua
local MapPopBaseUI = require("UI.Control.BaseControl.MapPopBaseUI")
local MapPopStyle = require("UI.Control.MapPopUI.MapPopStyle")
local BuildHelper = require("Map.BuildHelper")
local UnionCityUtils = require("UI.Utils.UnionCityUtils")
local OverseasHelper = require("OverseasHelper.OverseasHelper")
local PVECrusadeSystemHelper = require("PVESystem.PVECrusadeSystemHelper")
local OneGridMainCityHelper = require("CommonHelper.OneGridMainCityHelper")
local ScenarioSeasonManageHelper = require("CommonHelper.ScenarioSeasonManageHelper")
local GVGHelper = require("GVG.GVGHelper")
local DevelopLevelHelper = require("CommonHelper.DevelopLevelHelper")
local UnionCityHelper = require("UnionCity.UnionCityHelper")
local AppearanceShopHelper = require("CommonHelper.AppearanceShopHelper")
local PersonalAbilityHelper = require("Helper.PersonalAbilityHelper")
local BuildLegionHelper = require("SceneBuilds.SBuildLegion.BuildLegionHelper")
local GVGMajorHelper = require("GVGMajor.GVGMajorHelper")
local MapPopUI = BaseClass("MapPopUI", MapPopBaseUI)
local UIPool = require("UI.Common.UIPool")
local UnionStrategyHelper = require("Helper.UnionStrategyHelper")
local ReputationHelper = require("Reputation.ReputationHelper")
local MapPopSpecialDetailRender = require("UI.CustomRender.MapPopSpecialDetailRender")
local MapPopDetailRender = require("UI.CustomRender.MapPopDetailRender")
local MapPopNameRender2 = require("UI.CustomRender.MapPopNameRender2")
local MapPopUnionNameRender = require("UI.CustomRender.MapPopUnionNameRender")
local MapPopLockRender = require("UI.CustomRender.MapPopLockRender")
local MapPopTimeRender = require("UI.CustomRender.MapPopTimeRender")
local MapPopResRender = require("UI.CustomRender.MapPopResRender")
local MapPopResRender2 = require("UI.CustomRender.MapPopResRender2")
local MapPopArmyRender = require("UI.CustomRender.MapPopArmyRender")
local MapPopTipsRender = require("UI.CustomRender.MapPopTipsRender")
local MapPopTipsRender2 = require("UI.CustomRender.MapPopTipsRender2")
local MapPopTipsRender3 = require("UI.CustomRender.MapPopTipsRender3")
local MapPopOccupyRender = require("UI.CustomRender.MapPopOccupyRender")
local MapPopRankTitleRender = require("UI.CustomRender.MapPopRankTitleRender")
local MapPopRankMemberRender = require("UI.CustomRender.MapPopRankMemberRender")
local MapPopTalentBuildInfoRender = require("UI.CustomRender.MapPopTalentBuildInfoRender")
local TalentQingnangRender = require("UI.CustomRender.TalentQingnangRender")
local QingnangStrongRender = require("UI.CustomRender.QingnangStrongRender")
local MapPopGridPromptRender = require("UI.CustomRender.MapPopGridPromptRender")
local MapPopSpecialCityDesRender = require("UI.CustomRender.MapPopSpecialCityDesRender")
local MapPopStateTimeRender = require("UI.CustomRender.MapPopStateTimeRender")
local MapPopIceInfoRender = require("UI.CustomRender.MapPopIceInfoRender")
local MapConstructBuffRender = require("UI.CustomRender.MapConstructBuffRender")
local MapPopLineRender = require("UI.CustomRender.MapPopLineRender")
local MapPopDebugRender = require("UI.CustomRender.MapPopDebugRender")
local MapPopSuppressRender = require("UI.CustomRender.MapPopSuppressRender")
local MapPopReclamationRender = require("UI.CustomRender.MapPopReclamationRender")
local MapPopUnionTagNameRender = require("UI.CustomRender.MapPopUnionTagNameRender")
local MapPopUnionTagDescRender = require("UI.CustomRender.MapPopUnionTagDescRender")
local MapPopDescRender = require("UI.CustomRender.MapPopDescRender")
local MapPopDecorateRender = require("UI.CustomRender.MapPopDecorateRender")
local MapPopSteadyNpcRender = require("UI.CustomRender.MapPopSteadyNpcRender")
local MapPopSteadyRender = require("UI.CustomRender.MapPopSteadyRender")
local MapPopTalentEnhanceRender = require("UI.CustomRender.MapPopTalentEnhanceRender")
local MapPopForageRender = require("UI.CustomRender.MapPopForageRender")
local MapPopReputationRender = require("UI.CustomRender.MapPopReputationRender")
local MapPopPopularRender = require("UI.CustomRender.MapPopPopularRender")
local MapPopBuffRender = require("UI.CustomRender.MapPopBuffRender")
local MapGridCmdRender = require("UI.CustomRender.MapGridCmdRender")
local MapPopCampNameRender = require("UI.CustomRender.MapPopCampNameRender")
local MapPopRewardIconListRender = require("UI.CustomRender.MapPopRewardIconListRender")
local TalentSkillIdDefine = require("buff.TalentSkillIdDefine")
local CreateCmd = require("SceneCmd.CreateCmd")
local ForageHelper = require("CommonHelper.ForageHelper")
local MapSupplyRangeEffectHelper = require("Map.Helper.MapSupplyRangeEffectHelper")
local TalentSkillHelper = require("Talent.TalentSkillHelper")
local HeroHelper = require("heros.HeroHelper")
local ItemIdDefine = require("Reward.ItemIdDefine")
local BuffIdDefine = require("buff.BuffIdDefine")
local ImageType = CS.UnityEngine.UI.Image.Type
local FactionHelper = require("Faction.FactionHelper")
local MapPopWitcraftBuffRender = require("UI.CustomRender.MapPopWitcraftBuffRender")
local RageBuffHelper = require("buff.Helper.RageBuffHelper")
local ImpRoleHelper = require("Proxy.AvatarMembers.ImpRoleHelper")
local MapPopPositionRender = require("UI.CustomRender.MapPopPositionRender")
local MapPopKeyBelongRender = require("UI.CustomRender.MapPopKeyBelongRender")
local MapPopSpecialQuotaCityRender = require("UI.CustomRender.MapPopSpecialQuotaCityRender")
local MapPopRuleStrategyRender = require("UI.CustomRender.MapPopRuleStrategyRender")
local MapPopCommonNameRender = require("UI.CustomRender.MapPopCommonNameRender")
local MapPopCityS17OccupyRender = require("UI.CustomRender.MapPopCityS17OccupyRender")
local CityRelationOccupyHelper = require("CommonHelper.CityRelationOccupyHelper")
local DualMeritHelper = require("CommonHelper.DualMeritHelper")
local MapPopCampwarCityBuffRender = require("UI.CustomRender.MapPopCampwarCityBuffRender")
local MapPopCampwarCityDesRender = require("UI.CustomRender.MapPopCampwarCityDesRender")
local CampWarNeutralbuildDesRender = require("UI.CustomRender.CampWarNeutralbuildDesRender")
local CrusadeWarlordsHelper = require("CommonHelper.CrusadeWarlordsHelper")
local MAX_KEY_CITY_FOLLOW_CITY_DISPLAY_COUNT = 5
local OccupyExpandUserDataKey = "MapPopUI_Show_Occupy_Fold"
Components(MapPopUI, "UI.Control.MapPopUI", "MapPopUITrebuchetImp", "MapPopUIGrainStorageImp", "MapPopUISpatialJumpImp", "MapPopUIPolicyImp", "MapPopUIInfluenceImp", "MapPopUIPropertiesImp", "MapPopUIDetailInfoImp", "MapPopUICmdImp", "MapPopUIRoleTalentImp")
local TeamInfoShowType = { much = 2, little = 1 }
MapPopUI.Constructor = function(self)
    self.lastExpandedCmdGroupId = nil
    self:InitConfig()
    self.showDetailBaseRender = {}
    self.showCityOccupyRender = {}
    self.shoeDetailEx1Render = {}
    self.constructBuffRender = {}
    self.splitLineData = {}
    self.lastRewardInfo = {}
    self.isOccupyFolded = not (UserData:GetPlayerBool(OccupyExpandUserDataKey, true))
    self:CallComponents("Ctor")
end
MapPopUI.OnInit = function(self)
    self:RecordDefaultLayout()
    self.specialDetailRenderPool = UIPool.New(self.ui.specialDetailRenderRTrans.gameObject, MapPopSpecialDetailRender, self.ui.detailBaseRTrans)
    self.detailRenderPool = UIPool.New(self.ui.detailRenderRTrans.gameObject, MapPopDetailRender, self.ui.detailBaseRTrans)
    self.unionNameRenderPool = UIPool.New(self.ui.nameInfo1RTrans.gameObject, MapPopUnionNameRender, self.ui.detailBaseRTrans)
    self.nameRenderPool = UIPool.New(self.ui.nameInfo2RTrans.gameObject, MapPopNameRender2, self.ui.detailBaseRTrans)
    self.commonNameInfoRenderPool = UIPool.New(self.ui.commonNameInfoRTrans.gameObject, MapPopCommonNameRender, self.ui.detailBaseRTrans)
    self.campNameRenderPool = UIPool.New(self.ui.campNameInfoRTrans.gameObject, MapPopCampNameRender, self.ui.detailBaseRTrans)
    self.lockRenderPool = UIPool.New(self.ui.lockRenderRTrans.gameObject, MapPopLockRender, self.ui.detailBaseRTrans)
    self.timeRenderPool = UIPool.New(self.ui.timeRenderRTrans.gameObject, MapPopTimeRender, self.ui.detailBaseRTrans)
    self.resRenderPool = UIPool.New(self.ui.resRenderRTrans.gameObject, MapPopResRender, self.ui.detailBaseRTrans)
    self.scoreRender2Pool = UIPool.New(self.ui.scoreRender2RTrans.gameObject, MapPopResRender2, self.ui.detailBaseRTrans)
    self.tipsRenderPool = UIPool.New(self.ui.tipsRenderRTrans.gameObject, MapPopTipsRender, self.ui.detailBaseRTrans)
    self.tipsRender2Pool = UIPool.New(self.ui.tipsRender2RTrans.gameObject, MapPopTipsRender2, self.ui.detailBaseRTrans)
    self.tipsRender3Pool = UIPool.New(self.ui.tipsRender3RTrans.gameObject, MapPopTipsRender3, self.ui.detailBaseRTrans)
    self.armyRenderPool = UIPool.New(self.ui.armyRenderRTrans.gameObject, MapPopArmyRender, self.ui.detailBaseRTrans)
    self.occupyRenderPool = UIPool.New(self.ui.occupyRenderRTrans.gameObject, MapPopOccupyRender, self.ui.detailBaseRTrans)
    self.lineRenderPool = UIPool.New(self.ui.lineRenderRTrans.gameObject, MapPopLineRender, self.ui.detailBaseRTrans)
    self.debugRenderPool = UIPool.New(self.ui.debugRenderRTrans.gameObject, MapPopDebugRender, self.ui.detailBaseRTrans)
    self.unionTagNameRenderPool = UIPool.New(self.ui.markNameRenderRTrans.gameObject, MapPopUnionTagNameRender, self.ui.detailBaseRTrans)
    self.unionTagDescRenderPool = UIPool.New(self.ui.markDescRenderRTrans.gameObject, MapPopUnionTagDescRender, self.ui.detailBaseRTrans)
    self.descRenderPool = UIPool.New(self.ui.descRenderRTrans.gameObject, MapPopDescRender, self.ui.detailBaseRTrans)
    self.decorateRenderPool = UIPool.New(self.ui.decorateRenderRTrans.gameObject, MapPopDecorateRender, self.ui.detailBaseRTrans)
    self.steadyNpcRenderPool = UIPool.New(self.ui.steadyNpcRenderRTrans.gameObject, MapPopSteadyNpcRender, self.ui.detailBaseRTrans)
    self.steadyRenderPool = UIPool.New(self.ui.steadyRenderRTrans.gameObject, MapPopSteadyRender, self.ui.detailBaseRTrans)
    self.popularRenderPool = UIPool.New(self.ui.popularRenderRTrans.gameObject, MapPopPopularRender, self.ui.detailBaseRTrans)
    self.leftPopularRenderPool = UIPool.New(self.ui.popularRenderRTrans.gameObject, MapPopPopularRender, self.ui.detailCityOccupyRTrans)
    self.buffRenderPool = UIPool.New(self.ui.buffRenderRTrans.gameObject, MapPopBuffRender, self.ui.detailBaseRTrans)
    self.rewardIconListRenderPool = UIPool.New(self.ui.rewardIconListRenderRTrans.gameObject, MapPopRewardIconListRender, self.ui.detailBaseRTrans)
    self.stateTimeRenderPool = UIPool.New(self.ui.stateTimeRenderRTrans.gameObject, MapPopStateTimeRender, self.ui.detailBaseRTrans)
    self.positionDetailRenderPool = UIPool.New(self.ui.positionRenderRTrans.gameObject, MapPopPositionRender, self.ui.detailBaseRTrans)
    self.campWarCityBuffRenderPool = UIPool.New(self.ui.CampWarCityBuffRenderSRender.uiObj, MapPopCampwarCityBuffRender, self.ui.detailBaseRTrans)
    self.gvgNeutralbuildDesRenderPool = UIPool.New(self.ui.CampWarNeutralbuildDesRenderRTrans.gameObject, CampWarNeutralbuildDesRender, self.ui.detailBaseRTrans)
    self.rankTitleRenderPool = UIPool.New(self.ui.rankTitleRenderRTrans.gameObject, MapPopRankTitleRender, self.ui.panelOccupyFoldRTrans)
    self.rankMemberRenderPool = UIPool.New(self.ui.rankMemberRenderRTrans.gameObject, MapPopRankMemberRender, self.ui.panelOccupyFoldRTrans)
    self.ui.MapGridCmdRenderRTrans.gameObject:SetActive(false)
    self.ui.MapGridSubCmdRenderRTrans.gameObject:SetActive(false)
    self.ui.MapGridSubCmdRender_VerticalRTrans.gameObject:SetActive(false)
    self.cmdRenderPool = UIPool.New(self.ui.MapGridCmdRenderRTrans.gameObject, MapGridCmdRender, self.ui.cmdInfoRTrans)
    self.subCmdRenderPool = UIPool.New(self.ui.MapGridSubCmdRenderRTrans.gameObject, MapGridCmdRender, self.ui.subCmdInfoRTrans)
    self.subCmdRenderVerticalPool = UIPool.New(self.ui.MapGridSubCmdRender_VerticalRTrans.gameObject, MapGridCmdRender, self.ui.subCmdInfo_VerticalRTrans)
    self.ruleStrategyRenderPool = UIPool.New(self.ui.mapRuleStrategyRenderRTrans.gameObject, MapPopRuleStrategyRender, self.ui.detailBaseRTrans)
    self.cmdRenderList = {}
    self.subCmdRenderList = {}
    self.suppressRenderPool = UIPool.New(self.ui.suppressRenderRTrans.gameObject, MapPopSuppressRender, self.ui.detailEx1RTrans)
    self.reclamationRenderPool = UIPool.New(self.ui.reclamationRenderRTrans.gameObject, MapPopReclamationRender, self.ui.detailEx1RTrans)
    self.forageRenderPool = UIPool.New(self.ui.detailForageRenderRTrans.gameObject, MapPopForageRender, self.ui.detailEx1RTrans)
    self.talentBuildInfoRenderPool = UIPool.New(self.ui.talentBuildInfoRenderRTrans.gameObject, MapPopTalentBuildInfoRender, self.ui.detailEx1RTrans)
    self.qingnangStrongRenderPool = UIPool.New(self.ui.qingnangStrongRenderRTrans.gameObject, QingnangStrongRender, self.ui.detailEx1RTrans)
    self.gridPromptRenderPool = UIPool.New(self.ui.gridPromptRenderRTrans.gameObject, MapPopGridPromptRender, self.ui.detailEx1RTrans)
    self.specialCityDesRenderPool = UIPool.New(self.ui.specialCityDesRenderRTrans.gameObject, MapPopSpecialCityDesRender, self.ui.detailCityOccupyRTrans)
    self.mapIceInfoRenderPool = UIPool.New(self.ui.mapIceInfoRenderRTrans.gameObject, MapPopIceInfoRender, self.ui.detailCityOccupyRTrans)
    self.constructBuffRenderPool = UIPool.New(self.ui.constructBuffRenderRTrans.gameObject, MapConstructBuffRender, self.ui.constructBuffRTrans)
    self.buildingBuffRenderPool = UIPool.New(self.ui.buildingBuffRenderRTrans.gameObject, MapPopWitcraftBuffRender, self.ui.detailEx1RTrans)
    self.campWarCityDesRenderPool = UIPool.New(self.ui.CampWarCityDesRenderRTrans.gameObject, MapPopCampwarCityDesRender, self.ui.detailEx1RTrans)
    self.ui.specialDetailRenderRTrans.gameObject:SetActive(false)
    self.buildingBuffRenderLeftPool = UIPool.New(self.ui.buildingBuffRenderRTrans.gameObject, MapPopWitcraftBuffRender, self.ui.detailCityOccupyRTrans)
    self.specialQuotaCityRenderLeftPool = UIPool.New(self.ui.specialQuotaCityRenderRTrans.gameObject, MapPopSpecialQuotaCityRender, self.ui.detailCityOccupyRTrans)
    self.cityS17OccupyRenderPool = UIPool.New(self.ui.cityS17OccupyRenderRTrans.gameObject, MapPopCityS17OccupyRender, self.ui.detailCityOccupyRTrans)
    self.ui.specialDetailRenderRTrans.gameObject:SetActive(false)
    self.ui.detailRenderRTrans.gameObject:SetActive(false)
    self.ui.nameRenderRTrans.gameObject:SetActive(false)
    self.ui.lockRenderRTrans.gameObject:SetActive(false)
    self.ui.timeRenderRTrans.gameObject:SetActive(false)
    self.ui.resRenderRTrans.gameObject:SetActive(false)
    self.ui.scoreRender2RTrans.gameObject:SetActive(false)
    self.ui.tipsRenderRTrans.gameObject:SetActive(false)
    self.ui.tipsRender2RTrans.gameObject:SetActive(false)
    self.ui.tipsRender3RTrans.gameObject:SetActive(false)
    self.ui.armyRenderRTrans.gameObject:SetActive(false)
    self.ui.occupyRenderRTrans.gameObject:SetActive(false)
    self.ui.rankTitleRenderRTrans.gameObject:SetActive(false)
    self.ui.rankMemberRenderRTrans.gameObject:SetActive(false)
    self.ui.lineRenderRTrans.gameObject:SetActive(false)
    self.ui.debugRenderRTrans.gameObject:SetActive(false)
    self.ui.nameInfo1RTrans.gameObject:SetActive(false)
    self.ui.nameInfo2RTrans.gameObject:SetActive(false)
    self.ui.campNameInfoRTrans.gameObject:SetActive(false)
    self.ui.commonNameInfoRTrans.gameObject:SetActive(false)
    self.ui.rewardIconListRenderRTrans.gameObject:SetActive(false)
    self.ui.markNameRenderRTrans.gameObject:SetActive(false)
    self.ui.markDescRenderRTrans.gameObject:SetActive(false)
    self.ui.descRenderRTrans.gameObject:SetActive(false)
    self.ui.decorateRenderRTrans.gameObject:SetActive(false)
    self.ui.steadyNpcRenderRTrans.gameObject:SetActive(false)
    self.ui.steadyRenderRTrans.gameObject:SetActive(false)
    self.ui.popularRenderRTrans.gameObject:SetActive(false)
    self.ui.reputationbelongRTrans.gameObject:SetActive(false)
    self.ui.buffRenderRTrans.gameObject:SetActive(false)
    self.ui.buildingBuffRenderRTrans.gameObject:SetActive(false)
    self.ui.stateTimeRenderRTrans.gameObject:SetActive(false)
    self.ui.positionRenderRTrans.gameObject:SetActive(false)
    self.ui.fatherCityOccupyRenderRTrans.gameObject:SetActive(false)
    self.ui.CampWarNeutralbuildDesRenderRTrans.gameObject:SetActive(false)
    self.ui.suppressRenderRTrans.gameObject:SetActive(false)
    self.ui.reclamationRenderRTrans.gameObject:SetActive(false)
    self.ui.detailForageRenderRTrans.gameObject:SetActive(false)
    self.ui.talentBuildInfoRenderRTrans.gameObject:SetActive(false)
    self.ui.qingnangStrongRenderRTrans.gameObject:SetActive(false)
    self.ui.gridPromptRenderRTrans.gameObject:SetActive(false)
    self.ui.specialCityDesRenderRTrans.gameObject:SetActive(false)
    self.ui.mapIceInfoRenderRTrans.gameObject:SetActive(false)
    self.ui.CampWarCityDesRenderRTrans.gameObject:SetActive(false)
    self.ui.constructBuffRTrans.gameObject:SetActive(false)
    self.ui.constructBuffRenderRTrans.gameObject:SetActive(false)
    self.ui.specialQuotaCityRenderRTrans.gameObject:SetActive(false)
    self.ui.mapRuleStrategyRenderRTrans.gameObject:SetActive(false)
    self.ui.CampWarCityBuffRenderSRender.uiObj:SetActive(false)
    self.ui.CampWarCityDesRenderSRender.uiObj:SetActive(false)
    self.ui.CampWarGrainRenderSRender.uiObj:SetActive(false)
    self.ui.cityS17OccupyRenderRTrans.gameObject:SetActive(false)
    self.needUpdateTeamInfo = false
    self.curShowTeamInfoType = TeamInfoShowType.little
    self.needUpdateRefreshAll = false
    self.curPosType = "normal"
    GameEvent:Register(GameEvent.ON_GET_BUILD_DETAIL_INFO, self, self.RefreshOccupyInfo)
    GameEvent:Register(GameEvent.ON_TAG_STATE_CHANGE, self, self.OnTagStatChange)
    GameEvent:Register(GameEvent.ON_UPDATE_MAP_BLOCK_DATA, self, self.OnUpdateBlockData)
    GameEvent:Register(GameEvent.ON_UPDATE_MAP_CHUNK_DATA, self, self.OnUpdateChunkData)
    GameEvent:Register(GameEvent.ON_UPDATE_MAP_NPC_DATA, self, self.OnUpdateNpcData)
    GameEvent:Register(GameEvent.UNION_ON_BUILD_INFO_CHANGE, self, self.OnUpdateUnionBuildData)
    GameEvent:Register(GameEvent.UNION_ON_SELF_INFO_CHANGE, self, self.OnUpdateUnionBuildData)
    GameEvent:Register(GameEvent.UNION_LEAVE_INFO, self, self.OnUpdateUnionBuildData)
    GameEvent:Register(GameEvent.UNION_ON_TUNNEL_EXIT_INFO_CHANGED, self, self.OnUpdateUnionTunnelData)
    GameEvent:Register(GameEvent.ACTIVITY_MIDREWARD_END, self, function()
        if self.gridDetailInfo and self.gridDetailInfo:IsShowScore() then
            self:DoScoreInfo()
        end
    end)
    GameEvent:Register(GameEvent.UNION_TRY_REGISTER_RESIDENCE, self, self.OnRegisterResidenceResponse)
    GameEvent:Register(GameEvent.CLIENT_ON_CARRIER_COORD, self, self.RefreshTeamInfoByEvent)
    GameEvent:Register(GameEvent.ON_UPDATE_CARRIER, self, self.RefreshTeamInfoByCarrierId)
    GameEvent:Register(GameEvent.ON_UPDATE_CARRIER, self, self.OnUpdateCarrier)
    GameEvent:Register(GameEvent.ON_CHANGE_ARMY_LINE, self, self.OnChangeArmyLine)
    GameEvent:Register(GameEvent.ON_UNION_PERSONAL_BUILD_CHANGED, self, self.OnUpdateUnionPersonalBuildData)
    GameEvent:Register(GameEvent.ON_CHECK_BUILD_VISIT_AUTH_RESPONSE, self, self.OnPaseAuthCheck)
    GameEvent:Register(GameEvent.ON_STEADY_RENDER_COUNT_DOWN_END, self, self.OnSteadyRenderCountDownEnd)
    GameEvent:Register(GameEvent.DYNAMIC_TERRAIN_CHANGED, self, self.OnDynamicTerrainChange)
    GameEvent:Register(GameEvent.ON_SELF_BLOCK_LOCK_CHANGE, self, self.OnLockChange)
    GameEvent:Register(GameEvent.ON_CITY_SINGLE_CITY_NUM_RESPONSE, self, self.OnCitySingleCityNumResponse)
    GameEvent:Register(GameEvent.ON_SPECIAL_EVENT_INFO_UPDATE, self, self.OnSpecialEventInfoUpdate)
    GameEvent:Register(GameEvent.ON_DARK_PASS_SURPRISE_ATTACK_COOL_DOWN_UPDATE, self, self.OnSpecialEventInfoUpdate)
    GameEvent:Register(GameEvent.ON_DETECTIVE_SCOUT_HISTORY_RESULT, self, self.OnDetectiveScoutHistoryResult)
    GameEvent:Register(GameEvent.UNION_BRIEF_INFO_CHANGE, self, self.OnUnionBriefInfoChange)
    GameEvent:Register(GameEvent.UNION_ON_UNIONTAG_CHANGE, self, self.OnUnionTagChange)
    GameEvent:Register(GameEvent.REFRESH_MAP_POP_UI, self, self.SetNeedUpdateRefreshAll)
    self:CallComponents("OnInit")
end
MapPopUI.OnShow = function(self)
    ClientUnitVisibleTool:SetUnitMaskChangeByReason(ClientConst.UnitMaskChangeReason.CameraLv, bit32.bor(ClientConst.UnitHideMaskType.MyArmyHUD, ClientConst.UnitHideMaskType.OtherArmyHUD), false)
    self:SetSubCmdInfo()
    self:RestoreExpandedCmdGroup()
    self:TryUpdateSpecialEventInfo()
    self:TryRequestEliteCampUnionInfo()
end
MapPopUI.OnHide = function(self)
    self.ui.constructBuffRTrans.gameObject:SetActive(false)
    self:CancelBuildAudio()
    ClientUnitVisibleTool:SetUnitMaskChangeByReason(ClientConst.UnitMaskChangeReason.CameraLv, bit32.bor(ClientConst.UnitHideMaskType.MyArmyHUD, ClientConst.UnitHideMaskType.OtherArmyHUD), true)
    HudMgr:HideBuildHud(-1)
    MapGridMgr:RemoveColorGrid()
    self:CallComponents("OnHide")
end
MapPopUI.OnUnInit = function(self)
    self.specialDetailRenderPool:Destroy()
    self.detailRenderPool:Destroy()
    self.nameRenderPool:Destroy()
    self.campNameRenderPool:Destroy()
    self.commonNameInfoRenderPool:Destroy()
    self.unionNameRenderPool:Destroy()
    self.lockRenderPool:Destroy()
    self.timeRenderPool:Destroy()
    self.resRenderPool:Destroy()
    self.scoreRender2Pool:Destroy()
    self.tipsRenderPool:Destroy()
    self.tipsRender2Pool:Destroy()
    self.tipsRender3Pool:Destroy()
    self.armyRenderPool:Destroy()
    self.occupyRenderPool:Destroy()
    self.rankTitleRenderPool:Destroy()
    self.rankMemberRenderPool:Destroy()
    self.qingnangStrongRenderPool:Destroy()
    self.gridPromptRenderPool:Destroy()
    self.specialCityDesRenderPool:Destroy()
    self.mapIceInfoRenderPool:Destroy()
    self.constructBuffRenderPool:Destroy()
    self.campWarCityDesRenderPool:Destroy()
    self.lineRenderPool:Destroy()
    self.debugRenderPool:Destroy()
    self.unionTagNameRenderPool:Destroy()
    self.unionTagDescRenderPool:Destroy()
    self.descRenderPool:Destroy()
    self.decorateRenderPool:Destroy()
    self.steadyNpcRenderPool:Destroy()
    self.steadyRenderPool:Destroy()
    self.popularRenderPool:Destroy()
    self.buffRenderPool:Destroy()
    self.rewardIconListRenderPool:Destroy()
    self.stateTimeRenderPool:Destroy()
    self.cmdRenderPool:Destroy()
    self.subCmdRenderPool:Destroy()
    self.subCmdRenderVerticalPool:Destroy()
    self.buildingBuffRenderPool:Destroy()
    self.positionDetailRenderPool:Destroy()
    self.buildingBuffRenderLeftPool:Destroy()
    self.specialQuotaCityRenderLeftPool:Destroy()
    self.cityS17OccupyRenderPool:Destroy()
    self.ruleStrategyRenderPool:Destroy()
    self.gvgNeutralbuildDesRenderPool:Destroy()
    self.campWarCityBuffRenderPool:Destroy()
    self.specialDetailRenderPool = nil
    self.detailRenderPool = nil
    self.nameRenderPool = nil
    self.campNameRenderPool = nil
    self.commonNameInfoRenderPool = nil
    self.unionNameRenderPool = nil
    self.lockRenderPool = nil
    self.timeRenderPool = nil
    self.resRenderPool = nil
    self.scoreRender2Pool = nil
    self.tipsRenderPool = nil
    self.tipsRender2Pool = nil
    self.tipsRender3Pool = nil
    self.armyRenderPool = nil
    self.occupyRenderPool = nil
    self.rankTitleRenderPool = nil
    self.rankMemberRenderPool = nil
    self.qingnangStrongRenderPool = nil
    self.gridPromptRenderPool = nil
    self.specialCityDesRenderPool = nil
    self.mapIceInfoRenderPool = nil
    self.constructBuffRenderPool = nil
    self.campWarCityDesRenderPool = nil
    self.lineRenderPool = nil
    self.debugRenderPool = nil
    self.unionTagNameRenderPool = nil
    self.unionTagDescRenderPool = nil
    self.descRenderPool = nil
    self.decorateRenderPool = nil
    self.steadyNpcRenderPool = nil
    self.steadyRenderPool = nil
    self.popularRenderPool = nil
    self.buffRenderPool = nil
    self.rewardIconListRenderPool = nil
    self.stateTimeRenderPool = nil
    self.cmdRenderPool = nil
    self.subCmdRenderPool = nil
    self.subCmdRenderVerticalPool = nil
    self.buildingBuffRenderPool = nil
    self.positionDetailRenderPool = nil
    self.buildingBuffRenderLeftPool = nil
    self.specialQuotaCityRenderLeftPool = nil
    self.cityS17OccupyRenderPool = nil
    self.ruleStrategyRenderPool = nil
    self.gvgNeutralbuildDesRenderPool = nil
    self.needUpdateTeamInfo = false
    self.needUpdateRefreshAll = false
    self.suppressRenderPool:Destroy()
    self.suppressRenderPool = nil
    self.reclamationRenderPool:Destroy()
    self.reclamationRenderPool = nil
    self.forageRenderPool:Destroy()
    self.forageRenderPool = nil
    self.talentBuildInfoRenderPool:Destroy()
    self.talentBuildInfoRenderPool = nil
    self.showDetailBaseRender = {}
    self.showCityOccupyRender = {}
    self.shoeDetailEx1Render = {}
    self.constructBuffRender = {}
    self.cmdRenderList = nil
    self.subCmdRenderList = nil
    self.RPCGetSingleBlockMainCityForCity = false
    self:CallComponents("OnUnInit")
end
MapPopUI.OnOrientationChange = function(self, orientationNew)
    self:SetToDefaultPos()
    MapPopUI.super.OnOrientationChange(self, orientationNew)
    self:RecordDefaultLayout()
    self.subCmdRenderList = {}
    self.subCmdRenderPool:RemoveAllRender()
    self.subCmdRenderVerticalPool:RemoveAllRender()
    self:RefreshSubCmdInfo()
    if self.gridDetailInfo then
        self:SetNeedUpdateRefreshAll()
    end
end
MapPopUI.OnUpdateCarrier = function(self, carriers)
    self:CallComponents("OnUpdateCarrier", carriers)
end
MapPopUI.TryUpdateSpecialEventInfo = function(self)
    if self.gridDetailInfo and self.gridDetailInfo:IsShowAISpecialEventInfo() then
        ClientProxy:DRPC_SpecialEventSystem_GetEventTime()
    end
end
MapPopUI.TryRequestEliteCampUnionInfo = function(self)
    if not self.gridDetailInfo then
        return
    end
    local relationType = self.gridDetailInfo:GetRelationType()
    if relationType == CommonConst.RelationType.OwnUnion and self.gridDetailInfo:IsShowEliteCampInfo() then
        local myUnionId = ClientProxy:GetUnionIdInGVGMode()
        local enemyUnionId = ClientProxy:GetEnemyUnionIdInGVGMode()
        if myUnionId and enemyUnionId then
            ClientProxy:SRPC_RpcGetUnionSimpleInfo({ [1] = myUnionId, [2] = enemyUnionId })
        end
    end
end
MapPopUI.SetNeedUpdateRefreshAll = function(self)
    self.needUpdateRefreshAll = true
end
MapPopUI.OnUnionBriefInfoChange = function(self)
    if not self.gridDetailInfo then
        return
    end
    local relationType = self.gridDetailInfo:GetRelationType()
    if relationType == CommonConst.RelationType.OwnUnion and self.gridDetailInfo:IsShowEliteCampInfo() then
        self.needUpdateRefreshAll = true
    end
end
MapPopUI.OnSpecialEventInfoUpdate = function(self)
    self.needUpdateRefreshAll = true
end
MapPopUI.InitConfig = function(self)
    self:InitCmdGroupList()
    self.detailBaseConfig = { [1] = { funcName = "DoDebugInfo", checkFunc = "IsShowDebugInfo" }, [2] = { funcName = "DoSpecialDetailInfo", checkFunc = "IsShowSpecialDetailInfo" }, [3] = { funcName = "DoDetailInfo", checkFunc = "IsShowDetailInfo" }, [4] = { funcName = "DoLockInfo", checkFunc = "IsShowLock" }, [5] = { funcName = "DoWaterMilitaryCampRuinInfo", checkFunc = "ShowWaterMilitaryRuinInfo" }, [6] = { funcName = "DoSimpleDetailInfo", checkFunc = "IsShowSimpleDetailInfo" }, [7] = { funcName = "DoCityBurningState", checkFunc = "IsShowCityBurningState" }, [8] = { funcName = "DoReputationStage", checkFunc = "IsShowReputationStage" }, [9] = { funcName = "DoUnionName", checkFunc = "IsShowUnionName" }, [10] = { funcName = "DoAddLine", checkFunc = "IsShowLine" }, [11] = { funcName = "DoPopularityBuff", checkFunc = "IsShowPopularityBuff" }, [12] = { funcName = "DoCounterAttack", checkFunc = "IsShowCounterAttack" }, [13] = { funcName = "DoNpcSteadyInfo", checkFunc = "IsShowNpcSteadyInfo" }, [14] = { funcName = "DoCrossNpcSteadyInfo", checkFunc = "IsShowCrossNpcSteadyInfo" }, [15] = { funcName = "DoStrongholdSteadyInfo", checkFunc = "IsShowStrongholdSteadyInfo" }, [16] = { funcName = "DoAddLine", checkFunc = "IsShowLine" }, [17] = { funcName = "DoCampWarCityGVGScore", checkFunc = "IsShowCampWarCityGVGScore" }, [18] = { funcName = "DoFarmsteadInfo", checkFunc = "IsShowFarmsteadInfo" }, [19] = { funcName = "DoEliteCampInfo", checkFunc = "IsShowEliteCampInfo" }, [20] = { funcName = "DoAINameInfo", checkFunc = "IsShowAIBuildNameInfo" }, [21] = { funcName = "DoUnionStrategy", checkFunc = "IsShowUnionStrategy" }, [22] = { funcName = "DoDaXingTuMuStrategy", checkFunc = "IsShowDaXingTuMuStrategy" }, [23] = { funcName = "DoOneWayLockInfo", checkFunc = "IsShowOneWayLock" }, [24] = { funcName = "DoManageName", checkFunc = "IsShowManageName" }, [25] = { funcName = "DoPlayerName", checkFunc = "IsShowPlayerName" }, [26] = { funcName = "DoAddLine", checkFunc = "IsShowLine" }, [27] = { funcName = "DoProtectTime", checkFunc = "IsShowProtectTime" }, [28] = { funcName = "DoBelongCityWarFreeInfo", checkFunc = "IsShowBelongCityWarFreeInfo" }, [29] = { funcName = "DoShowTimeCD", checkFunc = "IsShowTimeCD" }, [30] = { funcName = "DoRiverBankStateInfo", checkFunc = "IsRiverBankBuild" }, [31] = { funcName = "DoSXTunnelInfo", checkFunc = "IsShowSXTunnelInfo" }, [32] = { funcName = "DoWheatFieldInfo", checkFunc = "IsShowWheatFieldInfo" }, [33] = { funcName = "DoCityDevInfo", checkFunc = "IsShowCityDevInfo" }, [34] = { funcName = "DoShowTieSuoInfo", checkFunc = "IsShowTieSuoInfo" }, [35] = { funcName = "DoAIStrongholdCampName", checkFunc = "IsAIStronghold" }, [36] = { funcName = "DoAIStrongholdName", checkFunc = "IsAIStronghold" }, [37] = { funcName = "DoDifficulty", checkFunc = "IsShowDifficult" }, [38] = { funcName = "DoAIArmySoldierNum", checkFunc = "IsAIStrongholdCamp" }, [39] = { funcName = "DoHavenArmyNum", checkFunc = "IsSelfHaven" }, [40] = { funcName = "DoRedifNum", checkFunc = "IsSelfHaven" }, [41] = { funcName = "DoRedifRecoverSpeed", checkFunc = "IsSelfHaven" }, [42] = { funcName = "DoAddLine", checkFunc = "IsShowLine" }, [43] = { funcName = "DoAIStrongholdReward", checkFunc = "IsShowAIStrongholdReward" }, [44] = { funcName = "DoSteadyInfo", checkFunc = "IsShowSteadyInfo" }, [45] = { funcName = "DoMilitaryCampStrength", checkFunc = "IsShowMilitaryCampEnhance" }, [46] = { funcName = "DoTrickSteadyInfo", checkFunc = "IsShowTrickSkillSteadyInfo" }, [47] = { funcName = "DoAddLine", checkFunc = "IsShowLine" }, [48] = { funcName = "DoAIArmyInfo", checkFunc = "IsShowAIArmyInfo" }, [49] = { funcName = "DoArmyInfo", checkFunc = "IsShowArmyInfo" }, [50] = { funcName = "DoCityArmyResetTime", checkFunc = "IsShowCityArmyResetTime" }, [51] = { funcName = "DoAddLine", checkFunc = "IsShowLine" }, [52] = { funcName = "DoResList", checkFunc = "IsShowResList" }, [53] = { funcName = "DoPeopleInfo", checkFunc = "IsShowPeopleInfo" }, [54] = { funcName = "DoTransferInfo", checkFunc = "IsShowTransferInfo" }, [55] = { funcName = "DoDarkPassTransferInfo", checkFunc = "IsShowDarkPassTransferInfo" }, [56] = { funcName = "DoNewStrongholdInfo", checkFunc = "IsShowNewStrongholdInfo" }, [57] = { funcName = "DoSingleMainCityFoundationInfo", checkFunc = "IsShowSingleMainCityFoundationInfo" }, [58] = { funcName = "DoAIHostingInfo", checkFunc = "IsShowAIHostingInfo" }, [59] = { funcName = "DoShenJiCampInfo", checkFunc = "IsShowShenJiCampInfo" }, [60] = { funcName = "DoForageInfo", checkFunc = "IsShowForageInfo" }, [61] = { funcName = "DoSupplyEffectNum", checkFunc = "IsShowSupplyEffect" }, [62] = { funcName = "DoShowMedicalClinicInfo", checkFunc = "IsShowMedicalClinicInfo" }, [63] = { funcName = "DoSupplyRangeInfo", checkFunc = "IsShowSupplyRangeInfo" }, [64] = { funcName = "DoPopularInfo", checkFunc = "IsShowPopular" }, [65] = { funcName = "DoMemberIncrease", checkFunc = "IsShowMemberIncrease" }, [66] = { funcName = "DoScoreInfo", checkFunc = "IsShowScore" }, [67] = { funcName = "DoCityQuotaInfo", checkFunc = "IsShowCityQuota" }, [68] = { funcName = "DoFirstOccupyBaye", checkFunc = "IsShowFirstOccupyBaye" }, [69] = { funcName = "DoUniqueFirstOccupyQuota", checkFunc = "IsShowUniqueFirstOccupyQuota" }, [70] = { funcName = "DoShowJiuZhouBuffTips", checkFunc = "IsShowJiuZhouBuffTips" }, [71] = { funcName = "DoSiegeCost", checkFunc = "IsShowSiegeCost" }, [72] = { funcName = "DoJointReclaimInfo", checkFunc = "IsShowJointReclaimInfo" }, [73] = { funcName = "DoAddLine", checkFunc = "IsShowLine" }, [74] = { funcName = "DoRewardInfo", checkFunc = "IsShowRewardInfo" }, [75] = { funcName = "DoDiWeiScore", checkFunc = "IsShowDiWeiScore" }, [76] = { funcName = "DoAddLine", checkFunc = "IsShowLine" }, [77] = { funcName = "DoUnionTagInfo", checkFunc = "IsShowUnionTag" }, [78] = { funcName = "DoPopularityInfo", checkFunc = "IsShowPopularity" }, [79] = { funcName = "DoJointReclaimReward", checkFunc = "IsShowJointReclaimReward" }, [80] = { funcName = "DoArrowTowerLvInfo", checkFunc = "IsShowArrowTowerLvInfo" }, [81] = { funcName = "DoBarricadeLvInfo", checkFunc = "IsShowBarricadeLvInfo" }, [82] = { funcName = "DoAddLine", checkFunc = "IsShowLine" }, [83] = { funcName = "DoDescInfo", checkFunc = "IsShowDescInfo" }, [84] = { funcName = "DoAddLine", checkFunc = "IsShowLine" }, [85] = { funcName = "DoDecorateInfo", checkFunc = "IsShowDecorateInfo" }, [86] = { funcName = "DoAttackRange", checkFunc = "IsShowAttackRange" }, [87] = { funcName = "DoUnionRoleConstructionEffectRange", checkFunc = "IsShowUnionRoleConstructionEffectRange" }, [88] = { funcName = "DoWarFortressEffectRange", checkFunc = "IsShowWarFortressEffectRange" }, [89] = { funcName = "DoShowQingnangHospitalEffectRange", checkFunc = "IsShowQingnangHospitalEffectRange" }, [90] = { funcName = "DoTalentEnhanceRender", checkFunc = "IsShowZhenjunRender" }, [91] = { funcName = "DoTalentEnhanceRender", checkFunc = "IsShowQingnangRenderMasterPower" }, [92] = { funcName = "DoTunnelInfo", checkFunc = "IsShowTunnelInfo" }, [93] = { funcName = "DoFactionInfo", checkFunc = "IsShowFactionInfo" }, [94] = { funcName = "DoRichSoilSeasonExtraInfo", checkFunc = "IsShowRichSoilSeasonExtraInfo" }, [95] = { funcName = "DoRichSoilStateInfo", checkFunc = "IsShowRichSoilStateInfo" }, [96] = { funcName = "DoStealthAmbushRange", checkFunc = "IsShowStealthAmbushRange" }, [97] = { funcName = "DoShowPVEStateTime", checkFunc = "IsShowPVEStateTime" }, [98] = { funcName = "DoDualBuildCityInfo", checkFunc = "IsShowDualBuildCityInfo" }, [99] = { funcName = "DoSealFireSignalTime", checkFunc = "IsShowSealFireSignalTime" }, [100] = { funcName = "DoExpandTerritoryInfo", checkFunc = "IsChangeResType" }, [101] = { funcName = "DoBuildStrengthCount", checkFunc = "IsShowBuildStrengthenCount" }, [102] = { funcName = "DoBelongCitySiegeCampLockedInfo", checkFunc = "IsBelongCitySiegeCampLocked" }, [103] = { funcName = "DoCampRenovatedWaterInfo", checkFunc = "IsCampRenovatedWaterType" }, [104] = { funcName = "DoCampwarCityBuffInfo", checkFunc = "IsShowCampwarCityBuff" }, [105] = { funcName = "DoUnionShipInfo", checkFunc = "IsShowUnionShipInfo" } }
    self.detailEx1Config = { [1] = { funcName = "DoWildEnemy", checkFunc = "IsShowWildEnemy" }, [2] = { funcName = "DoReclamationRenderInfo", checkFunc = "IsShowReclamationRenderInfo" }, [3] = { funcName = "DoForageDetailInfo", checkFunc = "IsShowForageDetailInfo" }, [4] = { funcName = "DoShowTalentZhenjunRender", checkFunc = "IsShowZhenjunRender" }, [5] = { funcName = "DoShowTalentQingnangRender", checkFunc = "IsShowQingnangRender" }, [6] = { funcName = "DoShowQingnangStrongRender", checkFunc = "IsShowQingnangSkillRender" }, [7] = { funcName = "DoGridPrompt", checkFunc = "IsShowGridPrompt" }, [8] = { funcName = "DoWircraftBuffRenderInfo", checkFunc = "IsShowWitcraftBuffInfo" }, [9] = { funcName = "DoArmyFlagRange", checkFunc = "IsShowArmyFlagRange" }, [10] = { funcName = "DoQiMenBuffRenderInfo", checkFunc = "IsShowQiMenInfo" }, [11] = { funcName = "DoRenXinBuffRenderInfo", checkFunc = "IsShowRenXinInfo" }, [12] = { funcName = "DoYiZengnBuffRenderInfo", checkFunc = "IsCanPickupYiZeng" }, [13] = { funcName = "DoShowHoldOnAndWaitForHelp", checkFunc = "IsShowHoldOnAndWaitForHelp" }, [14] = { funcName = "DoBuildStrengthenInfo", checkFunc = "IsShowBuildStrengthen" }, [15] = { funcName = "DoCampwarCityDesInfo", checkFunc = "IsShowCampwarCityDes" }, [16] = { funcName = "DoUnionShipDetailExInfo", checkFunc = "IsShowUnionShipInfo" } }
    self.detailCityOccupyConfig = { [1] = { funcName = "DoCityOccupyInfo", checkFunc = "IsShowCityOccupy" }, [2] = { funcName = "DoCityImprintInfo", checkFunc = "IsShowCityImprint" }, [3] = { funcName = "DoCityLegacyInfo", checkFunc = "IsShowCityLegacy" }, [4] = { funcName = "DoReputationInfo", checkFunc = "IsShowReputationInfo" }, [5] = { funcName = "DoAIArmyDefence", checkFunc = "IsShowAIArmyDefence" }, [6] = { funcName = "DoAISpecialEventInfo", checkFunc = "IsShowAISpecialEventInfo" }, [7] = { funcName = "DoShowRenXinAndQiMenEffectInfo", checkFunc = "IsShowRenXinAndQiMenEffectInfo" }, [8] = { funcName = "DoSpecialQuotaCity", checkFunc = "IsShowSpecialQuotaCity" }, [9] = { funcName = "DoSpecialCityDescLeft", checkFunc = "IsShowSpecialCityDescLeft" }, [10] = { funcName = "DoCampWarFoodEscortInfo", checkFunc = "IsShowCampWarFoodEscortInfo" }, [11] = { funcName = "DoDualMeritOccupyInfo", checkFunc = "IsShowDualMeritOccupyInfo" }, [12] = { funcName = "DoKeyCityInfo", checkFunc = "IsKeyCity" }, [13] = { funcName = "DoBelongCityInfo", checkFunc = "IsBelongCity" }, [14] = { funcName = "DoWuhouPointInfo", checkFunc = "IsShowWuhouPointInfo" } }
    self.detailTipsConfig = { [1] = { funcName = "DoDynamicTerrainInfo", checkFunc = "IsShowDynamicTerrainInfo" }, [2] = { funcName = "DoRiverBankStormRainInfo", checkFunc = "IsShowRiverBankStormRain" }, [3] = { funcName = "DoSpecialCityDesc", checkFunc = "IsShowSpecialCityDesc" }, [4] = { funcName = "DoWaterRegionDesc", checkFunc = "IsShowWaterRegionDesc" }, [5] = { funcName = "DoOtherStateInfo", checkFunc = "IsShowOtherStateInfo" }, [6] = { funcName = "DoSupplyConsumptionScale", checkFunc = "IsShowSupplyConsumptionScale" } }
end
MapPopUI.InitCmdGroupList = function(self)
    self.cmdGroupList = {}
    self.cmdGroupMap = {}
    for v_4, v_5 in pairs(map_pop_item) do
        local gourp = self.cmdGroupMap[v_5.group]
        if gourp == nil then
            local _tbl_1 = {}
            if 0 >= v_5.group or not v_5.group then
            end
            _tbl_1.groupId = v_5.group
            _tbl_1.itemList = {}
            gourp = _tbl_1
            self.cmdGroupMap[gourp.groupId] = gourp
            table.insert(self.cmdGroupList, gourp)
        end
        table.insert(gourp.itemList, v_5)
    end
    for v_4, v_5 in pairs(self.cmdGroupList) do
        table.sort(v_5.itemList, function(a, b)
            local orderA = (a.order or a.id)
            local orderB = (b.order or b.id)
            return orderA < orderB
        end)
    end
    table.sort(self.cmdGroupList, function(a, b)
        local orderA = (a.itemList[1].order or a.itemList[1].id)
        local orderB = (b.itemList[1].order or b.itemList[1].id)
        return orderA < orderB
    end)
end
MapPopUI.SetPanelPos = function(self, screenX, screenY)
    local uiX, uiY = UIMgr:ScreenPosToUIPos(screenX, screenY)
    local pos = V2(uiX, uiY)
    self.ui.panelRTrans.anchoredPosition = pos
    self.ui.topSpecialPanelRTrans.anchoredPosition = pos
end
MapPopUI.IsDynamicPosition = function(self)
    return self:GetCurOrientation() == CommonConst.OrientationType.Vertical
end
MapPopUI.SetToDefaultPos = function(self)
    if self.curPosType == "normal" then
        return
    end
    self.curPosType = "normal"
    self.ui.detailInfoRTrans.anchorMin = self.defaultDetailAnchorMin
    self.ui.detailInfoRTrans.anchorMax = self.defaultDetailAnchorMax
    self.ui.detailInfoRTrans.pivot = self.defaultDetailPivot
    self.ui.detailInfoRTrans.anchoredPosition = self.defaultDetailPosition
    self.ui.cmdInfoRTrans.anchoredPosition = self.defaultCmdPosition
end
MapPopUI.RecordDefaultLayout = function(self)
    self.defaultDetailPosition = self.ui.detailInfoRTrans.anchoredPosition
    self.defaultDetailAnchorMin = self.ui.detailInfoRTrans.anchorMin
    self.defaultDetailAnchorMax = self.ui.detailInfoRTrans.anchorMax
    self.defaultDetailPivot = self.ui.detailInfoRTrans.pivot
    self.defaultCmdPosition = self.ui.cmdInfoRTrans.anchoredPosition
end
MapPopUI.SetToVerticalPos = function(self)
    self.curPosType = "Vertical"
    self.ui.detailInfoRTrans.anchorMin = CSU.Vector2(0.5, 0)
    self.ui.detailInfoRTrans.anchorMax = CSU.Vector2(0.5, 0)
    self.ui.detailInfoRTrans.pivot = CSU.Vector2(0.5, 0)
    if self.ui.panelTeamTitleRTrans.gameObject.activeSelf then
        self.ui.detailInfoRTrans.anchoredPosition = CSU.Vector2(0, 495)
    else
        self.ui.detailInfoRTrans.anchoredPosition = CSU.Vector2(0, 437)
    end
    local cmdLeft = false
    local pos = UIUtil:WorldToLocalRT(self.uiObj.transform, self.ui.cmdInfoRTrans.position)
    local totalW = self.uiObj.transform.rect.width
    local outSize = (((pos.x + self.defaultCmdPosition.x) - self.ui.cmdInfoRTrans.anchoredPosition.x) - (totalW / 2))
    if 42 <= outSize then
        cmdLeft = true
    end
    if cmdLeft then
        self.ui.cmdInfoRTrans.anchoredPosition = CSU.Vector2(-self.defaultCmdPosition.x, self.defaultCmdPosition.y)
    else
        self.ui.cmdInfoRTrans.anchoredPosition = self.defaultCmdPosition
    end
end
MapPopUI.AdjustPosition = function(self)
    if not self:IsDynamicPosition() then
        self:SetToDefaultPos()
        return
    end
    if not self.gridDetailInfo then
        self:SetToDefaultPos()
        return
    end
    local structureType = self.gridDetailInfo:GetStructureType()
    if IdIsStructure(structureType) or self.gridDetailInfo:IsShowRenXinAndQiMenEffectInfo() then
        self:SetToDefaultPos()
        return
    end
    if not self:IsDetailCityOccupyEmpty() then
        self:SetToDefaultPos()
        return
    end
    self:SetToVerticalPos()
end
MapPopUI.LateUpdate = function(self)
    if self.needUpdateRefreshAll == true then
        self:RefreshAllUI()
    else
        if self.needUpdateTeamInfo == true then
            self:SetTeamInfo()
        end
    end
end
MapPopUI.PlayBuildAudio = function(self)
    self:CancelBuildAudio()
    local doPlayAvatarCityAudio = function(skinId)
        if not skinId then
            return
        end
        local appearanceDesign = appearance_appearance[skinId]
        if not appearanceDesign or not appearanceDesign.select_audio then
            return
        end
        for v_5, v_6 in ipairs(appearanceDesign.select_audio) do
            UIAudio:PlayAudioOnce(v_6)
        end
        self.playingAudios = appearanceDesign.deselect_audio
    end
    if self.gridDetailInfo:GetStructureType() == CommonConst.StructureType.AvatarCity then
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        if not buildInfo then
            return
        end
        local skinId = buildInfo:GetBuildSkin()
        doPlayAvatarCityAudio(skinId)
    else
        if self.gridDetailInfo.coord == ClientProxy.mainCityCoord then
            local skinId = ClientProxy:GetCurUseAppearanceIdByType(CommonConst.AppearanceType.MainCitySkin)
            doPlayAvatarCityAudio(skinId)
        end
    end
end
MapPopUI.CancelBuildAudio = function(self)
    if self.playingAudios then
        for v_4, v_5 in ipairs(self.playingAudios) do
            UIAudio:PlayAudioOnce(v_5)
        end
        self.playingAudios = nil
    end
end
MapPopUI.SetGridIdx = function(self, intCoord, displayCoord)
    r3, r4 = MapHelper:GetCoordByInt(intCoord)
    self.coordY = r4
    self.coordX = r3
    r3, r4 = MapHelper:GetCoordByInt((displayCoord or intCoord))
    self.displayCoordY = r4
    self.displayCoordX = r3
    self.gridDetailInfo = MapGridMgr:GetGridDetailInfo(intCoord)
    if not self.gridDetailInfo then
        UIMgr:HideUI("MapPopUI")
        LogMgr:error("MapPopUI:SetGridIdx no detail")
        return
    end
    HudMgr:HideBuildHud(intCoord)
    self.ui.wndAllTeamRTrans.gameObject:SetActive(false)
    self.ui.cmdInfoRTrans.gameObject:SetActive(true)
    self:RefreshAllUI()
    if self:IsShow() then
        self:RestoreExpandedCmdGroup()
    end
    self:DoExtraOperation()
    if MapMgr:GetWildEnemyShowData(intCoord) then
        GameEvent:Fire(GameEvent.ON_TRIGGER_ROOKIE_POPUP, "select_out_enemy")
    else
        GameEvent:Fire(GameEvent.ON_TRIGGER_ROOKIE_POPUP, "select_out_land", self.gridDetailInfo:GetStructureType(), self.gridDetailInfo)
    end
end
MapPopUI.DoJiLueCampTaskManage = function(self)
    local buildInfo = (self.gridDetailInfo and self.gridDetailInfo:GetBuildInfo())
    if not buildInfo then
    else
        UIMgr:ShowUI("StrategyCampTaskListUI", function(ui)
            ui:SetData({ buildId = buildInfo.buildId })
        end)
        self:Hide()
        return
    end
end
MapPopUI.DoJiLueCampTargetManage = function(self)
    local buildId = (self.gridDetailInfo and self.gridDetailInfo:GetTargetNearestJiLueCampId())
    if not buildId then
        MessageMgr:ShowMessageByName("strategy_camp_target_invalid")
    else
        UIMgr:ShowUI("StrategyCampTaskListUI", function(ui)
            ui:SetData({ buildId = buildId, targetCoord = self.gridDetailInfo.coord })
        end)
        self:Hide()
        return
    end
end
MapPopUI.DoJiLueCampTransfer = function(self)
    local buildInfo = (self.gridDetailInfo and self.gridDetailInfo:GetBuildInfo())
    if not buildInfo then
    else
        if TimeHelper:CheckInNightTime(TimeHelper:GetCurTimestamp()) then
            MessageMgr:ShowMessageByName("strategy_camp_transfer_night_limit")
            return
        end
        MessageMgr:ShowMessageBox(nil, MessageMgr:FormatMessageByName("strategy_camp_transfer_confirm"), function()
            ClientProxy:RPCJiLueCampTransfer(buildInfo.buildId)
        end, function() end)
        return
    end
end
MapPopUI.RefreshAllUI = function(self)
    self.needUpdateRefreshAll = false
    local isSpecial = self:_IsShowTopSpecialPanel()
    self.ui.panelRTrans.gameObject:SetActive(not isSpecial)
    self.ui.topSpecialPanelRTrans.gameObject:SetActive(isSpecial)
    if isSpecial then
        self.ui.topSpecialPanelSRender:SetData(self.gridDetailInfo, self)
    else
        self:SetBaseInfo()
        self:SetCmdInfo()
        self:SetDetailInfo()
        self:SetTeamInBuilding()
        self:AdjustPosition()
        self:AfterRefreshAllUI()
    end
end
MapPopUI._IsShowTopSpecialPanel = function(self)
    return ClientProxy:IsCoordInAreaResetFog(self.gridDetailInfo.coord)
end
MapPopUI.DoExtraOperation = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    local buildType = self.gridDetailInfo:GetStructureType()
    local buildState = self.gridDetailInfo:GetBuildState()
    local unionId = self.gridDetailInfo:GetUnionId()
    if buildInfo and buildType == CommonConst.StructureType.UnionCamp and buildState ~= CommonConst.StructureStatus.BUILDING and unionId and 0 < unionId and ClientProxy:GetUnionId() == unionId then
        local buildId = buildInfo:GetBuildId()
        local forageData = ClientProxy:GetForageBuildForage(buildId)
        if forageData and 0 < forageData.forage then
            MapSupplyRangeEffectHelper:TryShowEffect(buildId, self.gridDetailInfo.coord)
        end
    end
    self:PlayBuildAudio()
end
MapPopUI.SetDetailInfo = function(self)
    self:ClearDetailRender()
    MapGridMgr:RemoveColorGrid()
    local baseRenderNum = 0
    local occupyRenderNum = 0
    self.isOccupyFolded = not (UserData:GetPlayerBool(OccupyExpandUserDataKey, true))
    self:RefreshOccupyFold()
    local canImprint = self.gridDetailInfo:IsShowCityImprint()
    local showLegacy = self.gridDetailInfo:IsShowCityLegacy()
    local showOccupy = self.gridDetailInfo:IsShowCityOccupy()
    local showReputation = self.gridDetailInfo:IsShowReputationInfo()
    local showAIArmyDefence = self.gridDetailInfo:IsShowAIArmyDefence()
    local showAiSpecialEventInfo = self.gridDetailInfo:IsShowAISpecialEventInfo()
    local showStealthAmbush = self.gridDetailInfo:IsShowStealthAmbushDetail()
    local showCampWarGrainEscort = self.gridDetailInfo:IsShowCampWarFoodEscortInfo()
    local isKeyCity = self.gridDetailInfo:IsKeyCity()
    local isBelongCity = self.gridDetailInfo:IsBelongCity()
    local showWuhouPoint = self.gridDetailInfo:IsShowWuhouPointInfo()
    local showDetailCityOccupy = (showOccupy or (canImprint or (showLegacy or (showAIArmyDefence or (showAiSpecialEventInfo or (showStealthAmbush or (showCampWarGrainEscort or (isKeyCity or (isBelongCity or showWuhouPoint)))))))))
    self.ui.unionOccupyRTrans.gameObject:SetActive(showOccupy)
    self.ui.unionImprintRenderSRender.uiObj:SetActive((canImprint or showLegacy))
    self.ui.reputationbelongRTrans.gameObject:SetActive(showReputation)
    self.ui.aiArmyDefenceRTrans.gameObject:SetActive((showAIArmyDefence or showAiSpecialEventInfo))
    self.ui.militaryStealthRenderSRender:SetActive(showStealthAmbush)
    self.ui.CampWarGrainRenderSRender.uiObj:SetActive(showCampWarGrainEscort)
    self.ui.fatherCityOccupyRenderRTrans.gameObject:SetActive(false)
    self.ui.cityMilitaryS16RenderSRender.uiObj:SetActive(false)
    if showStealthAmbush then
        local data = self.gridDetailInfo:GetStealthAmbushDetailData()
        if data then
            self.ui.militaryStealthRenderSRender:SetData(data)
        end
    end
    for v_18, v_19 in ipairs(self.detailBaseConfig) do
        if self.gridDetailInfo[v_19.checkFunc] == nil then
            LogMgr:error("MapPopUI:SetDetailInfo func not exist funcName = %s", v_19.checkFunc)
        else
            if self.gridDetailInfo[v_19.checkFunc](self.gridDetailInfo) then
                self[v_19.funcName](self)
                if v_19.checkFunc ~= "IsShowLine" then
                    baseRenderNum = (baseRenderNum + 1)
                end
            end
        end
    end
    for v_18, v_19 in ipairs(self.detailCityOccupyConfig) do
        if self.gridDetailInfo[v_19.checkFunc] then
            if self.gridDetailInfo[v_19.checkFunc](self.gridDetailInfo) then
                self[v_19.funcName](self)
                if v_19.checkFunc ~= "IsShowLine" then
                    occupyRenderNum = (occupyRenderNum + 1)
                end
            end
        else
            LogMgr:error("MapPopUI:SetDetailInfo func not exist funcName = %s", v_19.checkFunc)
        end
    end
    if baseRenderNum <= 0 then
        self.ui.detailBaseRTrans.gameObject:SetActive(false)
    else
        self.ui.detailBaseRTrans.gameObject:SetActive(true)
    end
    Util.SetActive(self.ui.constructBuffRTrans, false)
    if self.gridDetailInfo:IsConstructBuffInfo() then
        self:DoConstructBuffInfo()
    end
    Util.SetActive(self.ui.detailEx1RTrans, 0 < #self.constructBuffRender)
    CS.UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(self.ui.detailInfoRTrans)
    self.rightDetailHeight = CS.UnityEngine.UI.LayoutUtility.GetPreferredHeight(self.ui.detailInfoRTrans)
    self.tipsOverflow = false
    self.hasRightDetail = (self.ui.detailBaseRTrans.gameObject.activeSelf or self.ui.detailEx1RTrans.gameObject.activeSelf)
    Util.SetActive(self.ui.detailEx1RTrans, true)
    Util.SetActive(self.ui.detailCityOccupyRTrans, true)
    for v_18, v_19 in ipairs(self.detailEx1Config) do
        if self.gridDetailInfo[v_19.checkFunc](self.gridDetailInfo) then
            self[v_19.funcName](self)
            if v_19.checkFunc == "IsShowWildEnemy" and self:IsDynamicPosition() then
                break
            end
        end
    end
    for v_18, v_19 in ipairs(self.detailTipsConfig) do
        if self.gridDetailInfo[v_19.checkFunc](self.gridDetailInfo) then
            self[v_19.funcName](self)
        end
    end
    Util.SetActive(self.ui.detailEx1RTrans, 0 < #self.constructBuffRender)
    Util.SetActive(self.ui.detailCityOccupyRTrans, (showDetailCityOccupy or 0 < occupyRenderNum or 0 < #self.showCityOccupyRender))
    CS.UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(self.ui.detailInfoRTrans)
    CS.UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(self.ui.detailCityOccupyRTrans)
    if self.ui.detailBaseRTrans.rect.height < 248 then
        self.ui.detailBaseImg.sprite = self:LoadAnyUISprite("common_bg_maptips2")
        self.ui.detailBaseImg.type = ImageType.Simple
    else
        self.ui.detailBaseImg.sprite = self:LoadAnyUISprite("common_bg_maptips")
        self.ui.detailBaseImg.type = ImageType.Sliced
    end
    self:AdjustPosition()
end
MapPopUI.IsDetailCityOccupyEmpty = function(self)
    if 0 < #self.showCityOccupyRender then
        return false
    end
    for v_4, v_5 in ipairs(self.detailCityOccupyConfig) do
        if self.gridDetailInfo[v_5.checkFunc](self.gridDetailInfo) and v_5.checkFunc ~= "IsShowLine" then
            return false
        end
    end
    return true
end
MapPopUI.SetCmdInfo = function(self)
    self:SetSubCmdInfo()
    local btnList = {}
    for v_5, v_6 in ipairs(self.cmdGroupList) do
        local showItemList = {}
        for v_11, v_12 in ipairs(v_6.itemList) do
            local cmdCfg = map_pop_cmd[v_12.cmd_id]
            local check_func = (v_12.check_func or cmdCfg.check_func)
            local success, extArgs = self:_CheckCmdFunc(check_func)
            if success then
                table.insert(showItemList, { itemCfg = v_12, extArgs = extArgs })
            end
        end
        if 0 < #showItemList then
            local data = self:GenerateCmdBtnData(v_6.groupId, showItemList)
            table.insert(btnList, data)
        end
    end
    for i_5 = 1, #btnList do
        if self.cmdRenderList[i_5] == nil then
            self.cmdRenderList[i_5] = self.cmdRenderPool:GetRender()
        end
        self.cmdRenderList[i_5].uiObj:SetActive(true)
        self.cmdRenderList[i_5]:SetData(btnList[i_5], self)
    end
    for i_5 = (#btnList + 1), #self.cmdRenderList do
        self.cmdRenderList[i_5].uiObj:SetActive(false)
    end
    CS.UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(self.ui.cmdInfoRTrans)
end
MapPopUI.RestoreExpandedCmdGroup = function(self)
    if not self.lastExpandedCmdGroupId or not self.gridDetailInfo or self:_IsShowTopSpecialPanel() or GVGHelper:IsInGVGWatchMode() then
    else
        local cmdRender = table.Find(self.cmdRenderList, function(render)
            return (render:IsActive() and render.renderData.groupId == self.lastExpandedCmdGroupId and 1 < #render.itemList)
        end)
        if cmdRender then
            cmdRender:SetSelect(true)
            self:SetSubCmdInfo(cmdRender.renderData, cmdRender.uiObj.transform)
        end
        return
    end
end
MapPopUI.GenerateCmdBtnData = function(self, groupId, itemList)
    local btnData = { groupId = groupId, itemList = itemList, extArgs = itemList[1].extArgs, itemCfg = itemList[1].itemCfg }
    return btnData
end
MapPopUI._CheckCmdFunc = function(self, check_func)
    if not check_func then
        return true
    end
    if GVGHelper:IsInGVGWatchMode() then
        return false
    end
    local extArgs = nil
    for v_6, v_7 in ipairs(check_func) do
        local funcName = v_7[1]
        local expectedRet = v_7[2]
        if not self.gridDetailInfo[funcName] then
            LogMgr:error("MapPopUI:_CheckCmdFunc func not exist funcName = %s", funcName)
            return false
        end
        local ret, args = self.gridDetailInfo[funcName](self.gridDetailInfo, table.unpack(v_7, 3))
        if ret == nil then
            ret = false
        end
        if type(ret) == "table" then
            LogMgr:error("MapGridDetailInfo:%s return value is a table, not support", funcName)
            ret = true
        end
        if expectedRet == nil or expectedRet == "true" then
            expectedRet = true
        elseif expectedRet == "false" then
            expectedRet = false
        end
        if ret ~= expectedRet then
            return false
        end
        extArgs = (extArgs or args)
    end
    return true, extArgs
end
MapPopUI.ClearCmdSelect = function(self)
    self.lastExpandedCmdGroupId = nil
    for v_4, v_5 in ipairs(self.cmdRenderList) do
        v_5:SetSelect(false)
    end
    self:SetSubCmdInfo()
end
MapPopUI.SetSubCmdInfo = function(self, cmdBtnData, parentCmdTrans)
    if cmdBtnData then
        self.lastExpandedCmdGroupId = cmdBtnData.groupId
    end
    self.cmdBtnData = cmdBtnData
    self.parentCmdTrans = parentCmdTrans
    self:RefreshSubCmdInfo()
end
MapPopUI.RefreshSubCmdInfo = function(self)
    if not self.cmdBtnData or GVGHelper:IsInGVGWatchMode() then
        self.ui.subCmdInfoRTrans.gameObject:SetActive(false)
        self.ui.subCmdInfo_VerticalRTrans.gameObject:SetActive(false)
        return
    end
    local isVertical = UIUtil:IsVertical(self)
    local renderPool = (isVertical and self.subCmdRenderVerticalPool or self.subCmdRenderPool)
    self.ui.subCmdInfoRTrans.gameObject:SetActive(not isVertical)
    self.ui.subCmdInfo_VerticalRTrans.gameObject:SetActive(isVertical)
    local itemList = self.cmdBtnData.itemList
    for i_7 = 1, #itemList do
        if self.subCmdRenderList[i_7] == nil then
            self.subCmdRenderList[i_7] = renderPool:GetRender()
        end
        self.subCmdRenderList[i_7].uiObj:SetActive(true)
        local data = self:GenerateCmdBtnData(self.cmdBtnData.groupId, { [1] = itemList[i_7] })
        self.subCmdRenderList[i_7]:SetData(data, self)
    end
    for i_7 = (#itemList + 1), #self.subCmdRenderList do
        self.subCmdRenderList[i_7].uiObj:SetActive(false)
    end
    if isVertical then
        self.ui.subCmdInfo_VerticalRTrans:SetAsLastSibling()
        local index = self.parentCmdTrans:GetSiblingIndex()
        self.ui.subCmdInfo_VerticalRTrans:SetSiblingIndex((index + 1))
        CS.UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(self.ui.subCmdInfo_VerticalRTrans)
    else
        local arrowWidth = 8
        local pos = UIUtil:WorldToLocalRT(self.ui.subCmdInfoRTrans.parent.transform, self.parentCmdTrans.position)
        local localPos = Vector3(((pos.x + self.ui.subCmdInfoRTrans.rect.width) + arrowWidth), pos.y, 0)
        self.ui.subCmdInfoRTrans.localPosition = localPos
    end
end
MapPopUI.GetCmdRender = function(self, cmdId)
    for v_5, v_6 in ipairs(self.cmdRenderList) do
        if v_6:IsActive() and v_6.cmdId == cmdId then
            return v_6
        end
    end
end
MapPopUI.SetEnterCityBtnState = function(self, state)
    if state then
        state = not ScenarioSeasonManageHelper:CheckFuncOpenInScenario("close_back_city")
    end
    self.ui.btnEnterCityBtn.gameObject:SetActive(state)
end
MapPopUI.SetDraftBtnState = function(self, state)
    if state then
        state = GVGHelper:IsInGVGMode()
    end
    self.ui.btnDraftBtn.gameObject:SetActive(state)
end
MapPopUI.SetBaseInfo = function(self)
    local structureType = self.gridDetailInfo:GetStructureType()
    local relationType = self.gridDetailInfo:GetRelationType()
    local terrainType = self.gridDetailInfo:GetTerrainType()
    self:SetEnterCityBtnState(self.gridDetailInfo:IsSelfMainCity())
    self:SetDraftBtnState(self.gridDetailInfo:IsSelfMainCity())
    self.ui.btnEnterNpcCityBtn.gameObject:SetActive((self.gridDetailInfo:IsCanCityManage() or self.gridDetailInfo:CanOptNewStrongHoldTech()))
    if self.gridDetailInfo:CanOptNewStrongHoldTech() then
        self.ui.btnEnterNpcCityImg.sprite = self:LoadAnyUISprite("main_btn_enterstronghold")
        self.ui.txtEnterNpcCityTxt.text = MessageMgr:FormatMessageByName("map_pop_enter_new_stronghold")
    else
        self.ui.btnEnterNpcCityImg.sprite = self:LoadAnyUISprite("main_btn_enternpc")
        self.ui.txtEnterNpcCityTxt.text = MessageMgr:FormatMessageByName("map_pop_enter_npc_city")
    end
    if self.gridDetailInfo:IsSelfMainCity() and ClientProxy:IsHuangJin() then
        self.ui.btnEnterCityBtn.transform.localScale = Vector3(0.8, 0.8, 0.8)
    else
        self.ui.btnEnterCityBtn.transform.localScale = Vector3(1, 1, 1)
    end
    local stLv = nil
    if structureType == CommonConst.StructureType.AvatarCity then
        self.ui.txtNameTxt.text = self.gridDetailInfo:GetLandownerName()
    else
        r6, r7 = self.gridDetailInfo:GetPopUITitleName()
        stLv = r7
        self.ui.txtNameTxt.text = r6
    end
    local isNpcCity = BuildHelper:CheckIsNpcCity(self.gridDetailInfo:GetBuildId())
    local titleStyle = (isNpcCity and MapPopStyle.Title.NpcCity or MapPopStyle.Title.Default)
    self.ui.nameDiImg.sprite = self:LoadAnyUISprite(titleStyle.spriteKey)
    self.ui.txtNameTxt.color = titleStyle.textColor
    if stLv and 0 < stLv then
        self.ui.imgLvRTrans.gameObject:SetActive(true)
        self.ui.txtLvTxt.text = stLv
    else
        self.ui.imgLvRTrans.gameObject:SetActive(false)
    end
    self.ui.btnNameTipsBtn.gameObject:SetActive(self:IsShowNameTipsBtn())
    local showLockBtn = self:IsShowLockBtn()
    self.ui.landLockRTrans.gameObject:SetActive(showLockBtn)
    if showLockBtn then
        self:RefreshLocked()
    end
    self:RefreshBuff()
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    self.ui.imgPeaceRTrans.gameObject:SetActive((structureType == CommonConst.StructureType.AvatarCity and buildInfo.FREE_FROM_WAR))
    if buildInfo then
        if IdIsStructure(buildInfo.buildType) and buildInfo.buildType ~= CommonConst.StructureType.CityGate and not BuildHelper:IsOutDoorStructure(buildInfo.buildId) and not BuildHelper:CheckNpcCityIsOnlyOneBuild(buildInfo.buildType) then
            self:SetAndRefreshBloodBar(false)
        else
            if 0 < buildInfo.buildTotalHP then
                self:SetAndRefreshBloodBar(true, buildInfo)
            else
                self:SetAndRefreshBloodBar(false)
            end
        end
    else
        self:SetAndRefreshBloodBar(false)
    end
    local args = { regionName = self.gridDetailInfo.regionName, countyName = self.gridDetailInfo.countyName, cityName = self.gridDetailInfo.cityName }
    local regionStr = MessageMgr:FormatMessageByName("MapPopUI_txtRegion", args)
    if LocalizeMgr:IsCjkLanguage() then
        regionStr = regionStr .. string.format("<color=#58DB7F>(%s,%s)</color>", self.displayCoordX, self.displayCoordY)
    else
        regionStr = regionStr .. "\n" .. string.format("<color=#58DB7F>(%s,%s)</color>", self.displayCoordX, self.displayCoordY)
    end
    self.ui.txtRegionTxt.text = regionStr
    self:SetTagInfo()
    self:SetDelInfo()
    self:SetTeamInfo()
    self.ui.btnPanelRTrans.gameObject:SetActive(true)
    self:RefreshStrategyInfo()
    self:RefreshPVEInfo()
end
MapPopUI.SetAndRefreshBloodBar = function(self, isShow, buildInfo)
    if not isShow then
        self.ui.bloodBarSlid.gameObject:SetActive(false)
        self.ui.panelBloodBarWallRTrans.gameObject:SetActive(false)
    else
        local isStrengthen = buildInfo:IsStrengthen()
        if isStrengthen then
            local leftHp, maxHp = buildInfo:GetStrengthenLeftAndMaxHp()
            self.ui.bloodBarWallSlid.maxValue = maxHp
            self.ui.bloodBarWallSlid.value = leftHp
            self.ui.bloodBarBuildSlid.maxValue = buildInfo.buildTotalHP
            self.ui.bloodBarBuildSlid.value = buildInfo.buildHP
            self.ui.txtBloodWithWallTxt.text = string.format("%s/%s", buildInfo.buildHP, buildInfo.buildTotalHP)
        else
            self.ui.bloodBarSlid.maxValue = buildInfo.buildTotalHP
            self.ui.bloodBarSlid.value = buildInfo.buildHP
            self.ui.txtBloodTxt.text = string.format("%s/%s", buildInfo.buildHP, buildInfo.buildTotalHP)
        end
        self.ui.bloodBarSlid.gameObject:SetActive(not isStrengthen)
        self.ui.panelBloodBarWallRTrans.gameObject:SetActive(isStrengthen)
    end
end
MapPopUI.RefreshBuff = function(self)
    local showBuff = self:CheckBuff()
    self.ui.imgBuffImg.gameObject:SetActive(showBuff)
end
MapPopUI.OnImgBuffBtnClick = function(self)
    local showBuff, buffIdOrList, args = self:CheckBuff()
    if showBuff then
        RageBuffHelper:ShowBuffTips(buffIdOrList, self.ui.imgBuffImg.transform, args)
    end
end
MapPopUI.CheckBuff = function(self)
    if RageBuffHelper:CheckHasCountyBuildingOnlyBuff(self.gridDetailInfo) then
        local _, unionName = RageBuffHelper:CheckHasCountyBuildingOnlyBuff(self.gridDetailInfo)
        return true, RageBuffHelper.ID_DEFINE.COUNTY_BUILDING_ONLY_BUFF, { unionName = unionName }
    else
        if self.gridDetailInfo:GetStructureType() == CommonConst.StructureType.AvatarCity and self.gridDetailInfo:IsSelfMainCity() and RageBuffHelper:CheckHasMainCityBuff() then
            local hasBuff, buffIdList = RageBuffHelper:CheckHasMainCityBuff()
            if hasBuff then
                return true, buffIdList
            end
        end
    end
    return false
end
MapPopUI.AfterRefreshAllUI = function(self)
    self:TryPreCheckDetectiveScoutHistory()
end
MapPopUI.RefreshLocked = function(self)
    local locked = ClientProxy:IsBlockLocked(self.gridDetailInfo.coord)
    self.ui.lockedImg.gameObject:SetActive(locked)
    self.ui.unlockedImg.gameObject:SetActive(not locked)
    if not locked then
        local isGray = (self.gridDetailInfo:IsInAbandonTime() or self.gridDetailInfo:GetBuildState() == CommonConst.StructureStatus.DEMOLITION)
        self.ui.unlockedImg.isGray = isGray
        self.ui.imgUnlockedImg.isGray = isGray
    end
end
MapPopUI.RefreshStrategyInfo = function(self)
    local buildType = self.gridDetailInfo:GetStructureType()
    self.ui.StrategySlid.gameObject:SetActive(false)
    self:RemoveListener(self.ui.txtPrepareTimeCDText.onUpdate, self.OnPrepareCountdownUpdate)
    if buildType == CommonConst.StructureType.City then
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        local strategyInfo = buildInfo:GetStrategyInfo()
        if strategyInfo then
            local isPrepare = strategyInfo.state == CommonConst.UnionStrategyInBuildState.Prepare
            if isPrepare then
                local strategyId = strategyInfo.strategyId
                local cfg = UnionStrategyHelper:GetCfg(strategyId)
                self.ui.txtPrepareStatusNameTxt.text = cfg.strategy_name .. MessageMgr:FormatMessageByName("BuildingHudRender_prepare_post_txt")
                self.ui.txtPrepareStatusNameTxt.color = UnionStrategyHelper:GetTxtColor(strategyId)
                self.ui.txtPrepareTimeCDText:SetEndTime(strategyInfo.endTime)
                self.ui.StrategySlid.value = ((TimeHelper:GetCurTimestamp() - (strategyInfo.endTime - cfg.strategy_extra_params[1])) / cfg.strategy_extra_params[1])
                self.ui.StrategySlid.gameObject:SetActive(TimeHelper:GetCurTimestamp() < strategyInfo.endTime)
                local path = UnionStrategyHelper:GetSliderBgSpriteKey(strategyId)
                self.ui.FillImg.sprite = self:LoadAnyUISprite(path)
                self:AddListener(self.ui.txtPrepareTimeCDText.onUpdate, self.OnPrepareCountdownUpdate)
            end
        end
    end
end
MapPopUI.OnPrepareCountdownUpdate = function(self)
    local buildType = self.gridDetailInfo:GetStructureType()
    if buildType == CommonConst.StructureType.City then
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        if buildInfo then
            local strategyInfo = buildInfo:GetStrategyInfo()
            if strategyInfo then
                local strategyId = strategyInfo.strategyId
                local cfg = UnionStrategyHelper:GetCfg(strategyId)
                self.ui.StrategySlid.value = ((TimeHelper:GetCurTimestamp() - (strategyInfo.endTime - cfg.strategy_extra_params[1])) / cfg.strategy_extra_params[1])
            end
        end
    end
end
MapPopUI.RefreshPVEInfo = function(self)
    self.ui.pvePanelRTrans.gameObject:SetActive(false)
    self:RemoveListener(self.ui.txtPveTimeCDText.onUpdate, self.OnPVETimeCountdownUpdate)
    self:RemoveListener(self.ui.txtPveTimeCDText.onCountdownEnd, self.OnPVETimeCountdownEnd)
    if not self.gridDetailInfo or self.gridDetailInfo:GetStructureType() ~= CommonConst.StructureType.CrusadePass or not self.gridDetailInfo:IsBuildCanUse() then
        return
    end
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    local eventCmd = self.gridDetailInfo:GetGamePlayEventCmd(CommonConst.GameEventCMD.PVECrusadeTask)
    if not buildInfo or not eventCmd then
        return
    end
    self.ui.pveNumPanelRTrans.gameObject:SetActive(false)
    local curTime = TimeHelper:GetCurTimestamp()
    local endTime = eventCmd:GetStartTs()
    if curTime < endTime then
        local createAppointTs = eventCmd:GetCreateAppointTs()
        self.ui.txtPveTitleTxt.text = MessageMgr:FormatMessageByName("pve_crusade_hud_title_start")
        self.ui.txtPveTimeCDText:SetEndTime(endTime)
        self.ui.pveProgressSlid.value = ((curTime - createAppointTs) / (endTime - createAppointTs))
        self:AddListener(self.ui.txtPveTimeCDText.onUpdate, self.OnPVETimeCountdownUpdate)
        self:AddListener(self.ui.txtPveTimeCDText.onCountdownEnd, self.OnPVETimeCountdownEnd)
        self.ui.pvePanelRTrans.gameObject:SetActive(true)
    else
        local config = PVECrusadeSystemHelper:GetLevelConfig(eventCmd:GetCurrentLevelId())
        local duration = PVECrusadeSystemHelper:GetNumberCommonConfig("continue_time_sec")
        local trueEndTime = (endTime + duration)
        if curTime < trueEndTime then
            local buildName = BuildHelper:GetBuildDisplayName(buildInfo, self.gridDetailInfo.coord)
            self.ui.txtPveTitleTxt.text = MessageMgr:FormatMessageByName("pve_crusade_hud_title_running", { buildName = buildName, level = config.name })
            self.ui.txtPveTimeCDText:SetEndTime(trueEndTime)
            self:AddListener(self.ui.txtPveTimeCDText.onCountdownEnd, self.OnPVETimeCountdownEnd)
            self.ui.pveProgressSlid.value = 1
            self.ui.pvePanelRTrans.gameObject:SetActive(true)
        end
    end
end
MapPopUI.OnPVETimeCountdownUpdate = function(self)
    if not self.gridDetailInfo or self.gridDetailInfo:GetStructureType() ~= CommonConst.StructureType.CrusadePass or not self.gridDetailInfo:IsBuildCanUse() then
        return
    end
    local eventCmd = self.gridDetailInfo:GetGamePlayEventCmd(CommonConst.GameEventCMD.PVECrusadeTask)
    if not eventCmd then
        return
    end
    local curTime = TimeHelper:GetCurTimestamp()
    local endTime = eventCmd:GetStartTs()
    if curTime < endTime then
        local createAppointTs = eventCmd:GetCreateAppointTs()
        self.ui.pveProgressSlid.value = ((curTime - createAppointTs) / (endTime - createAppointTs))
    end
end
MapPopUI.OnPVETimeCountdownEnd = function(self)
    self.needUpdateRefreshAll = true
end
MapPopUI.SetTeamInBuilding = function(self)
    local coordMyArmyIds = MapMgr:GetCoordToMyArmyList(self.gridDetailInfo.coord)
    if #coordMyArmyIds == 0 then
        return
    end
    for v_5, v_6 in ipairs(coordMyArmyIds) do
        local army = MapMgr:GetArmy(v_6)
        if army and army:IsArmyInBuilding() == true and army:GetArmyStatus() ~= CommonConst.SCENEARMYSTATUS.INENTRUST then
            GameEvent:Fire(GameEvent.ON_CHANGE_RIGHT_ARMY_POS, v_6, CommonConst.ArmyAnimState.left)
        end
    end
end
MapPopUI.OnTagStatChange = function(self, tagInfo)
    if tagInfo.coord ~= self.gridDetailInfo.coord and tagInfo.coord ~= MapGridMgr.realMapSelectCoord then
        return
    end
    self:SetTagInfo()
end
MapPopUI.SetTagInfo = function(self)
    local hasTag = self.gridDetailInfo:CheckHasTagTargetCoord()
    if self.gridDetailInfo:IsSelfMainCity() then
        -- [jmp goto pc_15]
    else
        local show = true
    end
    self.ui.btnTagBtn.gameObject:SetActive(self.gridDetailInfo:IsSelfMainCity())
    if not self.gridDetailInfo:IsSelfMainCity() then
        return
    end
    if hasTag then
        self.ui.imgTagImg.sprite = self:LoadAnyUISprite("map_icon_unstar")
    else
        self.ui.imgTagImg.sprite = self:LoadAnyUISprite("map_icon_star")
    end
end
MapPopUI.OnBtnTagBtnClick = function(self)
    local coord = self.gridDetailInfo.coord
    local hasTag = self.gridDetailInfo:CheckHasTagTargetCoord()
    local gridName = self.gridDetailInfo:GetGridName()
    local blockType = self.gridDetailInfo:GetStructureType()
    if self.gridDetailInfo:GetStructureType() == CommonConst.StructureType.AvatarCity then
        gridName = self.gridDetailInfo:GetLandownerName()
    end
    if hasTag then
        ClientProxy:RPCSetTargetCoordTag({ isDel = true, coord = hasTag })
    else
        local yesCallBack = function(inputStr)
            local contentLen = Util.GetStrSmartUtf8Length(inputStr)
            if string.isNilOrEmpty(inputStr) then
                MessageMgr:ShowMessageByName("MapPopUI_name_empty")
                return true
            end
            if tonumber(game_config_common_config.mark_grid_name_max_len.content) < contentLen then
                MessageMgr:ShowMessageByName("MapPopUI_exceed_limit")
                return true
            end
            if not OverseasHelper:IsOverseasMode() and not (Util.IfAllChineseStr(inputStr, true)) then
                MessageMgr:ShowMessageByName("MapPopUI_name_only_chinese")
                return true
            end
            ClientProxy:RPCSetTargetCoordTag({ coord = coord, name = inputStr, blockType = blockType })
        end
        local cancelCallBack = function() end
        MessageMgr:ShowInputBox(MessageMgr:FormatMessageByName("MapPopUI_mark"), nil, gridName, yesCallBack, nil, cancelCallBack)
    end
end
MapPopUI.RefreshTeamInfoByEvent = function(self, frameCarrierEventData, frameCoordEventData)
    if not self.isShow then
        return
    end
    local selectCoord = (self.gridDetailInfo and self.gridDetailInfo.coord or 0)
    local selectCoordList = MapHelper:GetChildGridByCoordInt(selectCoord)
    for v_8, v_9 in ipairs(selectCoordList) do
        if frameCoordEventData[v_9] then
            self.needUpdateTeamInfo = true
            break
        end
    end
end
MapPopUI.RefreshTeamInfoByCarrierId = function(self, carriers)
    if not self.isShow then
        return
    end
    local selectCoord = (self.gridDetailInfo and self.gridDetailInfo.coord or 0)
    local selectCoordList = MapHelper:GetChildGridByCoordInt(selectCoord)
    for v_7, v_8 in ipairs(carriers) do
        local carrierId = v_8.carrierId
        local mapCarrier = MapMgr:GetCarrier(carrierId)
        if mapCarrier then
            local carrierCoord = mapCarrier:GetCoord()
            if 0 < table.Index(selectCoordList, carrierCoord) then
                self.needUpdateTeamInfo = true
                break
            end
        end
    end
end
MapPopUI.OnChangeArmyLine = function(self, armyLineCoordDic)
    if not self.isShow then
        return
    end
    local selectCoord = (self.gridDetailInfo and self.gridDetailInfo.coord or 0)
    local selectCoordList = MapHelper:GetChildGridByCoordInt(selectCoord)
    for v_7, v_8 in ipairs((selectCoordList or {})) do
        if armyLineCoordDic[v_8] then
            self.needUpdateTeamInfo = true
            break
        end
    end
end
MapPopUI.SetTeamInfo = function(self, forceUpdateTeam)
    self.needUpdateTeamInfo = false
    local total, friend, enemy, friendGarrison, enemyGarrison, battle, battleReset, inRoadTotal, friendInRoad = MapMgr:GetSelectCoordArmyMovingNums()
    LogMgr:debug("MapPopUI:SetTeamInfo:%d %d %d %d %d %d %d %d %d", total, friend, enemy, friendGarrison, enemyGarrison, battle, battleReset, inRoadTotal, friendInRoad)
    local isDarkPass = self.gridDetailInfo:GetTerrainType() == CommonConst.TerrainType.DarkPassCenter
    local unionAccess = ClientProxy:CheckHasUnionAccess(ClientProxy:GetAvatarId(), "command")
    local relationType = self.gridDetailInfo:GetRelationType()
    if isDarkPass then
        -- [if not unionAccess then goto pc_61 end]
        -- [unhandled ISNEV A=13 B=0 C=14 D=14]
    else
        -- [if 0 < (total + inRoadTotal) then goto pc_60 end]
    end
    -- [jmp goto pc_61]
    local canShow = true
    if not canShow then
        self.ui.panelTeamTitleRTrans.gameObject:SetActive(false)
        self.ui.wndAllTeamRTrans.gameObject:SetActive(false)
        self.ui.cmdInfoRTrans.gameObject:SetActive(true)
        return
    end
    self.ui.panelTeamTitleRTrans.gameObject:SetActive(true)
    self.ui.txtTeamNum3Txt.gameObject:SetActive(false)
    if 0 < battle or 0 < battleReset then
        self.ui.txtTeamNum2Txt.gameObject:SetActive(0 < friend)
        if 0 < friend then
            self.ui.teamNumImg1Img.sprite = self:LoadAnyUISprite("icon_avatar_zhandou")
            self.ui.teamNumImg2Img.sprite = self:LoadAnyUISprite("icon_avatar_zhandou")
            self.ui.txtTeamNum1Txt.text = string.format("<color=#FF6666>x%s</color>", enemy)
            self.ui.txtTeamNum2Txt.text = string.format("<color=#6CCCF5>x%s</color>", friend)
            self.ui.txtTeamNum1Txt.gameObject:SetActive(0 < enemy)
            self.ui.txtTeamNum2Txt.gameObject:SetActive(0 < friend)
        else
            self.ui.teamNumImg1Img.sprite = self:LoadAnyUISprite("icon_avatar_zhandou")
            self.ui.txtTeamNum1Txt.text = string.format("<color=#FF6666>x%s</color>", enemy)
            self.ui.txtTeamNum1Txt.gameObject:SetActive(0 < enemy)
            self.ui.txtTeamNum2Txt.gameObject:SetActive(false)
        end
    else
        if 0 < friend then
            self.ui.teamNumImg1Img.sprite = self:LoadAnyUISprite("icon_avatar_zhushou")
            self.ui.teamNumImg2Img.sprite = self:LoadAnyUISprite("icon_avatar_tingliu")
            self.ui.txtTeamNum1Txt.text = string.format("<color=#6CCCF5>x%s</color>", friendGarrison)
            self.ui.txtTeamNum2Txt.text = string.format("<color=#6CCCF5>x%s</color>", (friend - friendGarrison))
            self.ui.txtTeamNum1Txt.gameObject:SetActive(0 < friendGarrison)
            self.ui.txtTeamNum2Txt.gameObject:SetActive(0 < (friend - friendGarrison))
        else
            self.ui.teamNumImg1Img.sprite = self:LoadAnyUISprite("icon_avatar_zhushou")
            self.ui.teamNumImg2Img.sprite = self:LoadAnyUISprite("icon_avatar_tingliu")
            self.ui.txtTeamNum1Txt.text = string.format("<color=#FF6666>x%s</color>", enemyGarrison)
            self.ui.txtTeamNum2Txt.text = string.format("<color=#FF6666>x%s</color>", (enemy - enemyGarrison))
            self.ui.txtTeamNum1Txt.gameObject:SetActive(0 < enemyGarrison)
            self.ui.txtTeamNum2Txt.gameObject:SetActive(0 < (enemy - enemyGarrison))
        end
        if 0 < inRoadTotal then
            self.ui.teamNumImg3Img.sprite = self:LoadAnyUISprite("icon_avatar_zaitu")
            local strColor = "#D4D4D4"
            if inRoadTotal == friendInRoad then
                strColor = "#6CCCF5"
            elseif friendInRoad == 0 then
                strColor = "#FF6666"
            else
                strColor = "#D4D4D4"
            end
            self.ui.txtTeamNum3Txt.text = string.format("<color=%s>%s</color>", strColor, inRoadTotal)
        end
        self.ui.txtTeamNum3Txt.gameObject:SetActive(0 < inRoadTotal)
    end
    local isActive = self.ui.wndAllTeamRTrans.gameObject.activeSelf
    if isActive then
        self:RefreshAllTeamWindow(total, forceUpdateTeam)
    end
end
MapPopUI.OnBtnMoreBtnClick = function(self)
    local oldActive = self.ui.wndAllTeamRTrans.gameObject.activeSelf
    self.ui.wndAllTeamRTrans.gameObject:SetActive(not oldActive)
    self.ui.cmdInfoRTrans.gameObject:SetActive(oldActive)
    if not oldActive then
        self:SetTeamInfo(true)
    end
end
MapPopUI.RefreshAllTeamWindow = function(self, totalNum, forceUpdateTeam)
    local notRefreshNum = tonumber(game_config_common_config.pop_team_show_type_critical.content)
    if totalNum > notRefreshNum or not TeamInfoShowType.little then
        local curShowTeamInfoType = TeamInfoShowType.much
    end
    if curShowTeamInfoType == TeamInfoShowType.little or curShowTeamInfoType ~= self.curShowTeamInfoType or forceUpdateTeam == true then
        self.curShowTeamInfoType = curShowTeamInfoType
        MapMgr:RefreshCoordArmyInfo()
        local renderData = self:GetCoordTeamRelationInfo(MapMgr:GetCoordArmyInfo())
        self.ui.listTeamCList:SetData(renderData)
    end
    self:RefreshCoordTeamAndSiegeCarrerNum(forceUpdateTeam)
end
MapPopUI.RefreshCoordTeamAndSiegeCarrerNum = function(self, forceUpdateTeam)
    local _, friend, enemy, friendSiege, enemySiege = MapMgr:GetSelectCoordArmySiegeNums()
    local friendArmyNum = math.max(0, (friend - friendSiege))
    local friendCarrierNum = friendSiege
    local enemyArmyNum = math.max(0, (enemy - enemySiege))
    local enemyCarrierNum = enemySiege
    local isShowNewBlue = 0 < friend
    local isShowNewRed = 0 < enemy
    local oldBlueShow = self.ui.panelTeamBlueRTrans.gameObject.activeSelf
    local oldRedShow = self.ui.panelTeamRedRTrans.gameObject.activeSelf
    self.ui.panelTeamBlueRTrans.gameObject:SetActive(isShowNewBlue)
    self.ui.panelTeamRedRTrans.gameObject:SetActive(isShowNewRed)
    if isShowNewBlue ~= oldBlueShow or isShowNewRed ~= oldRedShow or forceUpdateTeam then
        CSU.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(self.ui.wndAllTeamRTrans)
        self.ui.listTeamCList:OnOrientationChange(UIUtil:IsVertical(self))
    end
    if 0 < friend then
        self.ui.txtTeamBlueNumTxt.text = friendArmyNum
        self.ui.txtCarBlueNumTxt.text = friendCarrierNum
    end
    if 0 < enemy then
        self.ui.txtTeamRedNumTxt.text = enemyArmyNum
        self.ui.txtCarRedNumTxt.text = enemyCarrierNum
    end
end
MapPopUI.GetCoordTeamRelationInfo = function(self, coordArmyInfo)
    local renderData = {}
    local idx = 0
    local selectCoord = (self.gridDetailInfo and self.gridDetailInfo.coord or 0)
    for v_8, v_9 in ipairs(coordArmyInfo.battling) do
        idx = (idx + 1)
        if renderData[idx] == nil then
            renderData[idx] = {}
        end
        renderData[idx] = { leftName = v_9.lhsArmyInfo.armyName, leftArmyId = v_9.lhsArmyInfo.armyId, leftRelationType = v_9.lhsArmyInfo.relationType, rightName = v_9.rhsArmyInfo.armyName, rightArmyId = v_9.rhsArmyInfo.armyId, rightRelationType = v_9.rhsArmyInfo.relationType, armyType = CommonConst.CoordArmyType.battling, showType = self.curShowTeamInfoType, selectCoord = selectCoord }
    end
    for v_8, v_9 in ipairs(coordArmyInfo.preparing) do
        idx = (idx + 1)
        if renderData[idx] == nil then
            renderData[idx] = {}
        end
        renderData[idx] = { leftName = v_9.lhsArmyInfo.armyName, leftArmyId = v_9.lhsArmyInfo.armyId, leftRelationType = v_9.lhsArmyInfo.relationType, rightName = v_9.rhsArmyInfo.armyName, rightArmyId = v_9.rhsArmyInfo.armyId, rightRelationType = v_9.rhsArmyInfo.relationType, armyType = CommonConst.CoordArmyType.preparing, showType = self.curShowTeamInfoType, selectCoord = selectCoord }
    end
    for v_8, v_9 in ipairs(coordArmyInfo.waiting) do
        idx = (idx + 1)
        if renderData[idx] == nil then
            renderData[idx] = {}
        end
        local coord = { leftName = v_9.armyName, leftArmyId = v_9.armyId, leftRelationType = v_9.relationType, armyType = CommonConst.CoordArmyType.waiting, showType = self.curShowTeamInfoType, selectCoord = selectCoord }
        renderData[idx] = coord
    end
    local selectCoordLst = MapHelper:GetChildGridByCoordInt(selectCoord)
    for v_9, v_10 in ipairs((selectCoordLst or {})) do
        local armyLinesInRoad = MapLineMgr:GetArmyLinesByEndCoord(v_10)
        for v_15, v_16 in pairs(armyLinesInRoad) do
            idx = (idx + 1)
            if renderData[idx] == nil then
                renderData[idx] = {}
            end
            local relationType = MapLineMgr:GetArmyLineRelationByLine(v_16)
            local leftName = (v_16.avatarName or "")
            if string.isNilOrEmpty(leftName) then
                local carrier = MapMgr:GetCarrier(v_16.armyId)
                if carrier and carrier:GetCarrierType() == CommonConst.CarrierType.UnionShip then
                    leftName = BuildLegionHelper:GetUnionShipName(carrier:GetFromBuildId(), carrier:GetShipYardType())
                end
            end
            renderData[idx] = { leftName = leftName, leftArmyId = v_16.armyId, leftRelationType = relationType, leftStartCoord = v_16.startCoord, armyType = CommonConst.CoordArmyType.InRoad, selectCoord = selectCoord }
        end
    end
    return renderData
end
MapPopUI.SetDelInfo = function(self)
    self.ui.btnDelBtn.gameObject:SetActive(false)
    if self.gridDetailInfo:IsCanInnerDemolish() then
        self.ui.btnDelBtn.gameObject:SetActive(true)
    else
        if self.gridDetailInfo:IsCanAbandonBlock() then
            self.ui.btnDelBtn.gameObject:SetActive(true)
        end
    end
end
MapPopUI.OnDelInnerBuild = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    local centerBuildInfo = self.gridDetailInfo:GetCenterBuildInfo()
    if buildInfo and centerBuildInfo then
        if buildInfo.inBuildData.step == CommonConst.CityIBuildStep.Demolish then
            local buildData = { buildId = centerBuildInfo.buildId, posId = buildInfo.inBuildData.posId }
            ClientProxy:PRCCancelCityBuildingStep(buildData)
        else
            local okFunc = function()
                local buildData = { buildId = centerBuildInfo.buildId, posId = buildInfo.inBuildData.posId }
                ClientProxy:RPCRemoveCityBuilding(buildData)
            end
            local cancelFunc = function() end
            local _tbl_1 = {}
            _tbl_1.buildName = (buildInfo.buildName or "")
            local messageStr = MessageMgr:FormatMessageByName("city_build_demolish_box", _tbl_1)
            MessageMgr:ShowMessageBox(messageStr, nil, okFunc, cancelFunc)
        end
    else
        LogMgr:error("MapPopUI:InnerBuild buildInfo or centerBuildInfo is nil")
    end
    self:Hide()
end
MapPopUI.OnDelWorldGrid = function(self, gridDetailInfo)
    gridDetailInfo = (gridDetailInfo or self.gridDetailInfo)
    local bInfo = gridDetailInfo:GetBlockInfo()
    local blockInfo = gridDetailInfo:GetCenterBlockInfo()
    if not blockInfo or not blockInfo.buildInfo or not blockInfo.buildInfo.buildType then
        local buildType = CommonConst.StructureType.None
    end
    local coord = blockInfo.coord
    if not blockInfo or not blockInfo.buildInfo or not blockInfo.buildInfo.buildId then
        local buildId = 0
    end
    local canGiveUp = BuildHelper:GetBuildCategoryByName(gridDetailInfo, "can_be_give_up")
    local requestByUnion = gridDetailInfo:IsCanUnionAbandonBlock()
    if requestByUnion and gridDetailInfo:IsInPlayerAbandonTime() then
        MessageMgr:ShowErrorCode(ErrCode.BLOCk_IS_IN_ABANDON)
        self:Hide()
    else
        if gridDetailInfo:IsInAbandonTime() then
            if canGiveUp == 1 then
                ClientProxy:RPC_AbandonNpcCity(buildId, true)
            else
                ClientProxy:SRPC_RPCCancelAbandonBlock(coord)
            end
            self:Hide()
            return
        end
        local okFunc = function()
            if canGiveUp == 1 then
                ClientProxy:RPC_AbandonNpcCity(buildId, false)
            else
                ClientProxy:SRPC_RPCAbandonBlock(coord, requestByUnion)
            end
            self:Hide()
        end
        local cancelFunc = function() end
        local buildName = gridDetailInfo:GetPopUITitleName()
        if gridDetailInfo and gridDetailInfo:IsConstruction() then
            local messageStr = MessageMgr:FormatMessageByName("construction_demolish_tips_box", { buildName = buildName })
            local structureType = gridDetailInfo:GetStructureType()
            local buildCfgId = gridDetailInfo:GetBuildCfgId()
            if buildCfgId then
                local buildDesign = map_structure_construction[buildCfgId]
                if buildDesign.can_demolish_by_build_or_upgrade == 0 and gridDetailInfo:GetBuildState() ~= CommonConst.StructureStatus.DEFAULT then
                    MessageMgr:ShowErrorCode(ErrCode.BUILDING_STATUS_NOT_IS_DEFAULT)
                    return
                end
            end
            if requestByUnion and gridDetailInfo:IsInProtectTime() then
                MessageMgr:ShowErrorCode(ErrCode.CITY_BLOCK_STEP_CANNOT_ABANDON_PROTECT)
                return
            end
            if structureType == CommonConst.StructureType.Camp or structureType == CommonConst.StructureType.Barricade or structureType == CommonConst.StructureType.ArrowTower or structureType == CommonConst.StructureType.StoneThrowMachine or structureType == CommonConst.StructureType.BatteringRam or structureType == CommonConst.StructureType.Catapult then
                if gridDetailInfo:GetBuildState() == CommonConst.StructureStatus.BUILDING then
                    messageStr = MessageMgr:FormatMessageByName("construction_demolish_in_build", { buildName = buildName })
                else
                    if gridDetailInfo:GetBuildState() == CommonConst.StructureStatus.UPLVING then
                        messageStr = MessageMgr:FormatMessageByName("construction_demolish_in_upgrade", { buildName = buildName })
                    end
                end
            end
            MessageMgr:ShowMessageBox(messageStr, nil, okFunc, cancelFunc)
        elseif gridDetailInfo and gridDetailInfo:IsOutDoorStructure() then
            local cfg = map_structure_map_structure[gridDetailInfo:GetBuildId()]
            local hour = (BuildHelper:GetBuildAbandonCD(cfg.general_type) / 3600)
            local messageStr = MessageMgr:FormatMessageByName("MapPopUI_structure_abandon_tips", { name = cfg.name, hour = hour })
            MessageMgr:ShowMessageBox(messageStr, nil, okFunc, cancelFunc)
        elseif canGiveUp == 1 then
            local messageStr = ""
            if IdIsPlayerStructure(gridDetailInfo) then
                local structureCfg = map_structure_map_structure[buildId]
                messageStr = MessageMgr:FormatMessageByName("MapPopUI_personal_npcCity_abandon_tips", { name = structureCfg.name })
            else
                local buildLv = BuildHelper:GetNpcCityLevel(buildId)
                local limitLv = (tonumber(game_config_common_config.can_not_give_up_city_level_min.content) or 10)
                if limitLv <= buildLv then
                    MessageMgr:ShowMessageByName("MapPopUI_npcCity_can_not_abandon", { level = limitLv })
                    return
                end
                messageStr = MessageMgr:FormatMessageByName("MapPopUI_npcCity_abandon_tips")
            end
            MessageMgr:ShowMessageBox(messageStr, nil, okFunc, cancelFunc)
        else
            okFunc()
        end
        return
    end
end
MapPopUI.OnBtnDelBtnClick = function(self)
    if self.gridDetailInfo:IsStructureInnerBuild() then
        self:OnDelInnerBuild()
    else
        self:OnDelWorldGrid()
    end
end
MapPopUI.OnSteadyRenderCountDownEnd = function(self)
    self.needUpdateRefreshAll = true
end
MapPopUI.OnDynamicTerrainChange = function(self)
    if not self.gridDetailInfo then
        return
    end
    if self.gridDetailInfo.coord and MapHelper:GetDynamicTerrainCenter(self.gridDetailInfo.coord) then
        self.needUpdateRefreshAll = true
    end
end
MapPopUI.OnUpdateBlockData = function(self, updateCoord)
    if not self.gridDetailInfo then
        return
    end
    local centerBlock = self.gridDetailInfo:GetCenterBlockInfo()
    local centerCoord = (centerBlock and centerBlock.coord or self.gridDetailInfo.coord)
    if updateCoord == self.gridDetailInfo.coord or updateCoord == centerCoord then
        self.needUpdateRefreshAll = true
        return
    end
end
MapPopUI.OnUpdateChunkData = function(self, chunkId)
    if not self.gridDetailInfo then
        return
    end
    if chunkId == self.gridDetailInfo.chunkId then
        self.needUpdateRefreshAll = true
    end
end
MapPopUI.OnUpdateNpcData = function(self)
    if not self.gridDetailInfo then
        return
    end
    local terrainType = self.gridDetailInfo:GetTerrainType()
    if CommonConst.TerrainType.CityGate <= terrainType and terrainType <= CommonConst.TerrainType.CityNormal then
        self.needUpdateRefreshAll = true
    end
end
MapPopUI.OnUpdateUnionBuildData = function(self)
    if not self.gridDetailInfo then
        return
    end
    local terrainType = self.gridDetailInfo:GetStructureType()
    if terrainType == CommonConst.StructureType.City or terrainType == CommonConst.StructureType.UnionCamp or terrainType == CommonConst.StructureType.TunnelExit or terrainType == CommonConst.StructureType.UnionFortress or terrainType == CommonConst.StructureType.Stronghold or terrainType == CommonConst.StructureType.NewStronghold or terrainType == CommonConst.StructureType.WaterMilitaryCamp then
        self.needUpdateRefreshAll = true
    end
end
MapPopUI["OnUpdateUnionTunnelData"] = function(self)
    if not self.gridDetailInfo then
        return
    end
    local terrainType = self.gridDetailInfo:GetTerrainType()
    if terrainType == CommonConst.TerrainType.TunnelTeleport then
        self.needUpdateRefreshAll = true
        return
    end
    local structureType = self.gridDetailInfo:GetStructureType()
    if structureType == CommonConst.StructureType.City or structureType == CommonConst.StructureType.TunnelExit then
        self.needUpdateRefreshAll = true
        return
    end
end
MapPopUI["OnLockChange"] = function(self, coord, isLock)
    if not self.gridDetailInfo then
        return
    end
    if self.gridDetailInfo.coord ~= coord then
        return
    end
    self:RefreshLocked()
end
MapPopUI["OnBtnReportBtnClick"] = function(self)
    UIMgr:ShowUI("BattleUI", function(ui)
        local targetBlock = (ClientProxy:CheckJoinedUnion() or ClientProxy:HasGVGMajorObDetailPermission(GVGMajorHelper.ObPermission.BattleReport) and "unionBlock" or "privateBlock")
        ui:ShowApplyType("blockBattle", targetBlock, { curCoord = self.gridDetailInfo:GetBattleReportCoord() })
    end)
end
MapPopUI["OnBtnShareBtnClick"] = function(self)
    UIMgr:ShowUI("CommonCoordShareWndUI", function(uiObj)
        uiObj:SetDefaultData(CommonConst.TipsWndUIType.BlockShare, data)
    end)
    local data = { coordX = self.coordX, coordY = self.coordY }
end
MapPopUI["OnBtnUnionBtnClick"] = function(self)
    MessageMgr:ShowMessageByName("Message_not_opened")
end
MapPopUI["OnBtnEnterCityBtnClick"] = function(self)
    if ScenarioSeasonManageHelper:CheckFuncOpenInScenario("close_back_city") then
        LogMgr:error("MapPopUI:OnBtnEnterCityBtnClick close_back_city is active")
        return
    end
    if self.gridDetailInfo:IsSelfMainCity() then
        UIAudio:PlayAudioOnce(AudioConst.Play_go_in_city)
        ManorMgr:Switch2ManorScene()
    end
end
MapPopUI["OnBtnDraftBtnClick"] = function(self)
    ClientProxy:ShowGVGDraftUI()
end
MapPopUI["OnBtnEnterNpcCityBtnClick"] = function(self)
    if self.gridDetailInfo:IsCanCityManage() then
        self:CityManage()
    else
        if self.gridDetailInfo:CanOptNewStrongHoldTech() then
            self:NewStrongHoldManage()
        end
    end
end
MapPopUI["MapAttack"] = function(self)
    if self.gridDetailInfo then
        local okFunc = function()
            if ClientProxy:HasArmyTeam() then
                UIMgr:ShowUI("MapFindPathUI", function(uiCls)
                    uiCls:SetData(CommonConst.FINDPATHCMD.Occupy, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_gongzhan") })
                    ClientProxy:RPCGetBlockDefender(self.gridDetailInfo.coord)
                end)
            else
                Util.AutoShowTeamInfo(CommonConst.SkillUsage.Normal)
            end
            UIMgr:HideUI("MapPopUI")
        end
        local checkNotPassList = {}
        if ClientProxy:IsNewPlayer() then
            local _, state = MapHelper:GetRegion(self.gridDetailInfo.coordX, self.gridDetailInfo.coordY)
            if map_region_map_region[state] and map_region_map_region[state].region_level ~= CommonConst.StateType.BORN_STATE then
                table.insert(checkNotPassList, { isRightOk = true, message = MessageMgr:FormatMessageByName("occupy_resource_state_while_newplayer_tip") })
            end
        end
        local isFree, isFriendly = self.gridDetailInfo:CheckIsFriendly()
        if isFree and isFriendly then
            table.insert(checkNotPassList, { isRightOk = true, message = MessageMgr:FormatMessageByName("attack_friendly_avatar_land_tip") })
            table.insert(checkNotPassList, { isRightOk = true, message = MessageMgr:FormatMessageByName("attack_friendly_union_land_tip") })
        elseif isFree then
            table.insert(checkNotPassList, { isRightOk = true, message = MessageMgr:FormatMessageByName("attack_friendly_avatar_land_tip") })
        elseif isFriendly then
            table.insert(checkNotPassList, { isRightOk = true, message = MessageMgr:FormatMessageByName("attack_friendly_union_land_tip") })
        end
        local checkOk = function(success)
            if not success then
            else
                if next(checkNotPassList) then
                    local data = table.remove(checkNotPassList, 1)
                    if data.isRightOk then
                        MessageMgr:ShowMessageBox("", data.message, function()
                            checkOk(true)
                        end, function()
                            checkOk(false)
                        end)
                    else
                        MessageMgr:ShowMessageBox("", data.message, function()
                            checkOk(false)
                        end, function()
                            checkOk(true)
                        end, MessageMgr:FormatMessageByName("MessageBoxUI_cancel"), MessageMgr:FormatMessageByName("MessageBoxUI_confirm"))
                    end
                    return
                end
                okFunc()
                return
            end
        end
        checkOk(true)
        SDKMgr:OverseasAdTrackEvent("af_occupy", "G_occupy")
        local level = (self.gridDetailInfo.resLevel or 0)
        if level == 5 then
            SDKMgr:OverseasAdTrackEvent("af_lv5land", "G_lv5land")
        elseif level == 7 then
            SDKMgr:OverseasAdTrackEvent("af_lv7land", "G_lv7land")
        elseif level == 9 then
            SDKMgr:OverseasAdTrackEvent("af_lv9land", "G_lv9land")
        end
    end
end
MapPopUI["MapSweep"] = function(self)
    if self.gridDetailInfo then
        if ClientProxy:HasArmyTeam() then
            UIMgr:ShowUI("MapFindPathUI", function(uiCls)
                uiCls:SetData(CommonConst.FINDPATHCMD.Sweep, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_saodang") })
                ClientProxy:RPCGetBlockDefender(self.gridDetailInfo.coord)
            end)
        else
            Util.AutoShowTeamInfo(CommonConst.SkillUsage.Normal)
        end
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["Reclamation"] = function(self)
    if self.gridDetailInfo then
        local skillType = CommonConst.SkillType.Talent
        UIMgr:ShowUI("MapReclamationUI", function(uiCls)
            uiCls:SetData({ gridDetailInfo = self.gridDetailInfo, cmdId = CommonConst.FINDPATHCMD.Reclamation, skillType = skillType })
        end)
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["CollectResource"] = function(self)
    if self.gridDetailInfo then
        if ClientProxy:GetCollectResourceMaxCount() <= ClientProxy:GetCollectResourceCount() then
            MessageMgr:ShowErrorCode(ErrCode.FARM_LIMIT)
            return
        end
        UIMgr:ShowUI("MapReclamationUI", function(uiCls)
            uiCls:SetData({ gridDetailInfo = self.gridDetailInfo, cmdId = CommonConst.FINDPATHCMD.CollectResource })
        end)
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["VolunteerVisit"] = function(self)
    if self.gridDetailInfo then
        if tonumber(game_config_talent_config.daily_fight_justice_visit_limit.content) <= ClientProxy.fightJusticeVisitCnt then
            MessageMgr:ShowMessageByName("Today_VolunteerVisit_Insufficient")
            return
        end
        if self.gridDetailInfo:GetBuildInfo():GetLeftVisitCnt() <= 0 then
            MessageMgr:ShowMessageByName("Building_VolunteerVisit_Insufficient")
            return
        end
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        local fuc = function()
            ClientProxy:RPCCheckBuildVisitAuth({ buildId = buildInfo:GetBuildId(), type = buildInfo:GetBuildType() })
        end
        local remain = self.gridDetailInfo:GetBuildInfo():GetLeftVisitCnt()
        if 0 < remain then
            local lineInfo = MapLineMgr.endCoordArmyNum[self.gridDetailInfo.coord]
            if lineInfo then
                for v_8, v_9 in pairs((lineInfo._handles or {})) do
                    local handle = tonumber(v_8:sub(3))
                    local line = MapLineMgr:GetLine(CommonConst.LineType.StraightLine, handle)
                    if line and line.lineColor == CommonConst.LineColor.BLUE then
                        remain = (remain - 1)
                        if remain <= 0 then
                            break
                        end
                    end
                end
            end
            if remain <= 0 then
                local content = MessageMgr:FormatMessageByName("MapVolunteer_remian_times_not_enough")
                MessageMgr:ShowMessageBox(nil, content, fuc, function() end)
            else
                fuc()
            end
        end
    end
end
MapPopUI["VolunteerSupplement"] = function(self, renderData)
    if self.gridDetailInfo then
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        local extArgs = renderData.extArgs
        if extArgs and extArgs.cdTime ~= 0 then
            MessageMgr:ShowMessageByName("skill_in_cd", { time = extArgs.cdTime })
            return
        end
        if extArgs and extArgs.leftNum == 0 then
            MessageMgr:ShowMessageByName("Master_Skill_Recovery_One_Num", { time = Util.GetTimeFmtStr((ClientProxy:GetCurrencyById(ItemIdDefine.Proficient):GetNextRecoverTime() - Util.GetCurTimestamp())) })
            return
        end
        UIMgr:ShowUI("RoleTalentUseConfirmUI", function(uiCls)
            local buildName = self.gridDetailInfo:GetPopUITitleName()
            local coordX = self.coordX
            local coordY = self.coordY
            local money = ClientProxy:GetCurrencyById(ItemIdDefine.Proficient)
            local bidNum = money.currencyNum
            local bidAllNum = money.currencyMax
            local visitNum = buildInfo.leftVisitCnt
            local visitAllNum = BuildHelper:GetConstructionEffect(buildInfo:GetConfigBuildId(), 1, "visitLimit")
            local skill = talent_proficiency[CommonConst.RoleTypeToMasterSkillID[ClientProxy.roleId]]
            local data = { imgBuild = "skill_img_CourageCampsite", imgProfession = "skill_bg_zhenjun", title = map_pop_cmd[CommonConst.ClientArmyCmdType.VolunteerSupplement].name, buildName = string.format("%s", buildName), buildCoord = string.format("(%s,%s)", coordX, coordY), content = MessageMgr:FormatMessageByName("Current_Number_Visit", { num = visitNum, allNum = visitAllNum }), txtTip = MessageMgr:FormatMessageByName("Current_Number_Supplement", { num = bidNum, allNum = bidAllNum }), txtTip1 = MessageMgr:FormatMessageByName("Zhenjun_Supplement_Effect"), btnTxt = map_pop_cmd[CommonConst.ClientArmyCmdType.VolunteerSupplement].name, skillName = skill.talent_name, skillImg = skill.talent_icon, confirmCallback = function()
                if buildInfo.leftVisitCnt == BuildHelper:GetConstructionEffect(buildInfo:GetConfigBuildId(), 1, "visitLimit") then
                    MessageMgr:ShowMessageByName("Full_Num_Noneed_Operator")
                    return
                end
                ClientProxy:RPCPlayerCMD({ cmd = CommonConst.ClientArmyCmdType.VolunteerSupplement, intList = { buildInfo:GetBuildId() } })
                UIAudio:PlayAudio(AudioConst.UI_YiYongYing_Fill)
            end }
            uiCls:SetData(data)
        end)
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["HospitalVisit"] = function(self, renderData)
    if self.gridDetailInfo then
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        local extArgs = renderData.extArgs
        local fuc = function()
            ClientProxy:RPCCheckBuildVisitAuth({ buildId = buildInfo:GetBuildId(), type = buildInfo:GetBuildType() })
        end
        if TalentSkillHelper:IsGVGMedicalLodge() then
            local lastEmbodyTs = ClientProxy:GetSimpleInfo(CommonConst.SIMPLE_DATA_KEY.LAST_EMBODY_TS)
            if (Util.GetCurTimestamp() - lastEmbodyTs) < tonumber(talent_const.embody_cd.content) then
                local leftSec = (tonumber(talent_const.embody_cd.content) - (Util.GetCurTimestamp() - lastEmbodyTs))
                MessageMgr:ShowMessageByName("Collect_Soldiers_InCD", { sec = leftSec })
                return
            end
        end
        if extArgs and extArgs.leftNum == 0 then
            MessageMgr:ShowMessageByName("Collect_Zero_Soldiers")
            return
        end
        if extArgs and extArgs.leftNum < (buildInfo.embodyTroopOnce * 3) then
            local content = MessageMgr:FormatMessageByName("Collect_Lack_Soldiers")
            MessageMgr:ShowMessageBox(nil, content, fuc, function() end)
            return
        end
        fuc()
    end
end
MapPopUI["OnPaseAuthCheck"] = function(self, sproto)
    local type = sproto.type
    if type == CommonConst.StructureType.MedicalLodge then
        UIMgr:ShowUI("MapFindPathUI", function(uiCls)
            uiCls:SetData(CommonConst.FINDPATHCMD.HospitalVisit, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_Collection") })
        end)
    else
        if type == CommonConst.StructureType.FightJusticeConstruction then
            UIMgr:ShowUI("MapFindPathUI", function(uiCls)
                uiCls:SetData(CommonConst.FINDPATHCMD.VolunteerVisit, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_VolunteerVisit") })
            end)
        else
            if sproto.isQimen then
                UIMgr:ShowUI("MapFindPathUI", function(uiCls)
                    local qimenEffectInfo = nil
                    uiCls:SetData(CommonConst.FINDPATHCMD.QimenTeleport, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_PaperhorseTransport"), qimenEffectInfo = qimenEffectInfo })
                end)
            end
        end
    end
    UIMgr:HideUI("MapPopUI")
end
MapPopUI["HospitalSupplement"] = function(self, renderData)
    if self.gridDetailInfo then
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        local extArgs = renderData.extArgs
        if extArgs and extArgs.cdTime ~= 0 then
            MessageMgr:ShowMessageByName("skill_in_cd", { time = extArgs.cdTime })
            return
        end
        if extArgs and extArgs.leftNum == 0 then
            MessageMgr:ShowMessageByName("Master_Skill_Recovery_One_Num", { time = Util.GetTimeFmtStr((ClientProxy:GetCurrencyById(ItemIdDefine.Proficient):GetNextRecoverTime() - Util.GetCurTimestamp())) })
            return
        end
        if BuildHelper:GetConstructionEffect(buildInfo:GetConfigBuildId(), 1, "healRate") < buildInfo.healRate then
            MessageMgr:ShowMessageByName("hospital_haved_strong")
            return
        end
        local uiInfo = ClientProxy:GetTalentUseConfirmUIInfo(TalentSkillIdDefine.JNMJ_MedicalLodge, TalentSkillIdDefine.MedicalLodge, TalentSkillIdDefine.MedicalHut)
        UIMgr:ShowUI("RoleTalentUseConfirmUI", function(uiCls)
            local buildName = self.gridDetailInfo:GetPopUITitleName()
            local coordX = self.coordX
            local coordY = self.coordY
            local visitNum = buildInfo.curHouseTroopNum
            local visitAllNum = tonumber(game_config_talent_config.house_troop_limit.content)
            local data = { imgBuild = "skill_img_hospital", imgProfession = "skill_bg_qinnang", title = map_pop_cmd[CommonConst.ClientArmyCmdType.AddHealRate].name, buildName = string.format("%s", buildName), buildCoord = string.format("(%s,%s)", coordX, coordY), content = MessageMgr:FormatMessageByName("Current_Number_Soldiers", { num = visitNum, allNum = visitAllNum }), txtTip = MessageMgr:FormatMessageByName("Current_Number_Supplement", { num = uiInfo.bidNum, allNum = uiInfo.bidAllNum }), txtTip1 = MessageMgr:FormatMessageByName("Qingnang_Supplement_Effect"), btnTxt = map_pop_cmd[CommonConst.ClientArmyCmdType.AddHealRate].name, trickStratagemId = uiInfo.trickStratagemId, talentSkillId = uiInfo.talentSkillId, confirmCallback = function()
                ClientProxy:RPCPlayerCMD({ cmd = CommonConst.ClientArmyCmdType.AddHealRate, intList = { [1] = buildInfo:GetBuildId(), [2] = uiInfo.skillType, [3] = uiInfo.talentSkillId } })
                UIAudio:PlayAudio(AudioConst.UI_YiLu_Buff)
            end }
            uiCls:SetData(data)
        end)
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["VolunteerSetUp"] = function(self)
    if self.gridDetailInfo then
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        UIMgr:ShowUI("RoleTalentSetPermissionsUI", function(uiCls)
            local data = { openType = CommonConst.ClientArmyCmdType.ChangeFightJusticeAuth, buildInfo = buildInfo }
            uiCls:SetData(data)
        end)
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["HospitalSetUp"] = function(self)
    if self.gridDetailInfo then
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        UIMgr:ShowUI("RoleTalentSetPermissionsUI", function(uiCls)
            local data = { openType = CommonConst.ClientArmyCmdType.ChangeMedicalLodgeAuth, buildInfo = buildInfo }
            uiCls:SetData(data)
        end)
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["Stealth"] = function(self)
    if self.gridDetailInfo then
        local cost = TalentSkillHelper:GetTalentSkillStrategyCost(talent_skill[TalentSkillIdDefine.ArmyStealth], TalentSkillIdDefine.ArmyStealth, ClientProxy)
        local skillType = CommonConst.SkillType.Talent
        local messageStr = ""
        local messageKey = "stealth_tips"
        messageStr = MessageMgr:FormatMessageByName(messageKey, { coordX = self.gridDetailInfo.coordX, coordY = self.gridDetailInfo.coordY })
        if cost and 0 < cost then
            messageStr = messageStr .. "<br>" .. MessageMgr:FormatMessageByName("role_tips_cost_ceshu_tips", { cost = cost })
        end
        MessageMgr:ShowMessageBox(nil, messageStr, function()
            ClientProxy:RPCPlayerCMD({ cmd = CommonConst.ClientArmyCmdType.Stealth, intList = { [1] = self.gridDetailInfo.coord, [2] = skillType } })
        end, function() end, MessageMgr:FormatMessageByName("common_confirm"), MessageMgr:FormatMessageByName("common_cancel"))
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["Treatment"] = function(self)
    if self.gridDetailInfo then
        local cost = TalentSkillHelper:GetTalentSkillStrategyCost(talent_skill[TalentSkillIdDefine.SaveLivesAndHealTheWounded], TalentSkillIdDefine.SaveLivesAndHealTheWounded, ClientProxy)
        MessageMgr:ShowMessageBox(nil, MessageMgr:FormatMessageByName("treatment_tips", { coordX = self.gridDetailInfo.coordX, coordY = self.gridDetailInfo.coordY, cost = cost }), function()
            ClientProxy:RPCPlayerCMD({ cmd = CommonConst.ClientArmyCmdType.Treatment, intList = { [1] = self.gridDetailInfo.coord } })
        end, function() end, MessageMgr:FormatMessageByName("common_confirm"), MessageMgr:FormatMessageByName("common_cancel"))
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["Strategies"] = function(self)
    if self.gridDetailInfo then
        local canUseSkillNum = 0
        local canUseSkillNumNotInCD = 0
        local blockInfo = self.gridDetailInfo:GetBlockInfo()
        local parcelType = (blockInfo and (blockInfo.parcel and blockInfo.parcel.parcelType))
        local qzTrickTypes = { [1] = { parcelCheck = false, type = CommonConst.QZTrickType.Fire }, [2] = { type = CommonConst.QZTrickType.Water, parcelCheck = CommonConst.ParcelType.FireParcel }, [3] = { parcelCheck = false, type = CommonConst.QZTrickType.Trap }, [4] = { parcelCheck = false, type = CommonConst.QZTrickType.FakeEffect }, [5] = { parcelCheck = false, type = CommonConst.QZTrickType.SeekHelp } }
        for v_9, v_10 in ipairs(qzTrickTypes) do
            local isHave, isInCD = ClientProxy:GetIsHaveQZTrickAndIsInCD(v_10.type)
            if isHave and (not v_10.parcelCheck or v_10.parcelCheck == parcelType) then
                canUseSkillNum = (canUseSkillNum + 1)
                isInCD = (isInCD or isInCD)
            end
        end
        if canUseSkillNum == 0 then
            MessageMgr:ShowMessageByName("HeroDetailUI_unawake")
            return
        end
        if ClientProxy:HasArmyTeam() then
            UIMgr:ShowUI("MapFindPathUI", function(uiCls)
                uiCls:SetData(CommonConst.FINDPATHCMD.Strategies, { cmdName = MessageMgr:FormatMessageByName("SingleUnionSuppressRender_join_strategies"), gridDetailInfo = self.gridDetailInfo })
            end)
        else
            Util.AutoShowTeamInfo(CommonConst.SkillUsage.Normal)
        end
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["SupplyForage"] = function(self)
    if self.gridDetailInfo then
        local canOprate, remaintime = ClientProxy:CheckJoinUnionTimeIsSafe(ClientProxy.avatarId)
        if not canOprate and not GVGHelper:IsInGVGMode() then
            local timeStr = Util.GetTimeIntervalFmtEx(remaintime, 3)
            MessageMgr:ShowMessageByName("join_union_time_judge_tip", { num = game_config_common_config.union_operate_join_time_limit.content, time = timeStr })
            return
        end
        local skill = ClientProxy:GetTalentSkill(TalentSkillIdDefine.SupplyForage)
        if not skill then
            MessageMgr:ShowMessageByName("HeroDetailUI_unawake")
            return
        end
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        local forageNum = 0
        local forageMaxNum = 0
        local forageData = ClientProxy:GetForageBuildForage(buildInfo.buildId)
        local structureType = self.gridDetailInfo:GetStructureType()
        local cfg = talent_skill[TalentSkillIdDefine.SupplyForage]
        local skill = ClientProxy:GetTalentSkill(TalentSkillIdDefine.SupplyForage)
        local num = (cfg.param[skill.lv][1] + (ClientProxy:GetBuffMgr():GetEffect(Effect.SUPPLY_FORAGE_SKILL_EXTRA_NUM0) or 0))
        local buildName = BuildHelper:GetBuildDisplayName(buildInfo, self.gridDetailInfo.coord)
        local content = ""
        if structureType == CommonConst.StructureType.UnionCamp or structureType == CommonConst.StructureType.FeiGe or structureType == CommonConst.StructureType.FeiGeBelongCity or structureType == CommonConst.StructureType.WaterMilitaryCamp then
            local time = (((100 / tonumber(game_config_common_config.union_camp_produce_forage_ratio.content)) * tonumber(game_config_common_config.union_camp_produce_forage_tick.content)) / 60)
            content = MessageMgr:FormatMessageByName("supplyforage_tips_camp", { name = buildName, left = Util.MoneyFmtStrHaveOneDecimal(forageNum), right = Util.MoneyFmtStrHaveOneDecimal(forageMaxNum), num = Util.MoneyFmtStrHaveOneDecimal(num), time = time })
        else
            if structureType == CommonConst.StructureType.MilitaryCamp then
                num = math.floor((num * tonumber(game_config_common_config.military_camp_produce_forage_ratio.content)))
                local time = (((100 / tonumber(game_config_common_config.union_camp_produce_forage_ratio.content)) * tonumber(game_config_common_config.union_camp_produce_forage_tick.content)) / 60)
                content = MessageMgr:FormatMessageByName("supplyforage_tips_military_camp", { name = buildName, left = Util.MoneyFmtStrHaveOneDecimal(forageNum), right = Util.MoneyFmtStrHaveOneDecimal(forageMaxNum), num = Util.MoneyFmtStrHaveOneDecimal(num), time = time })
            else
                content = MessageMgr:FormatMessageByName("supplyforage_tips", { name = buildName, left = Util.MoneyFmtStrHaveOneDecimal(forageNum), right = Util.MoneyFmtStrHaveOneDecimal(forageMaxNum), num = Util.MoneyFmtStrHaveOneDecimal(num) })
            end
        end
        MessageMgr:ShowMessageBox(content, nil, function()
            ClientProxy:SRPC_RPCReleaseTalentSkill(TalentSkillIdDefine.SupplyForage, buildInfo.buildId)
        end, function() end)
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["BlockRefresh"] = function(self)
    if self.gridDetailInfo then
        local cost = TalentSkillHelper:GetTalentSkillStrategyCost(talent_skill[TalentSkillIdDefine.BlockRefresh], TalentSkillIdDefine.BlockRefresh, ClientProxy)
        MessageMgr:ShowMessageBox(MessageMgr:FormatMessageByName("BlockRefresh_check_tip", { num = cost }), nil, function()
            if ClientProxy:HasArmyTeam() then
                UIMgr:ShowUI("MapFindPathUI", function(uiCls)
                    uiCls:SetData(CommonConst.FINDPATHCMD.BlockRefresh, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_diaoli") })
                end)
                UIMgr:HideUI("MapPopUI")
            else
                MessageMgr:ShowMessageByName("team_empty_to_teaminfo")
                UIMgr:ShowUI("TeamInfoUI", function(teaminfo)
                    teaminfo:SetNumber(1, CommonConst.SkillUsage.Normal)
                end)
            end
        end, function() end)
    end
end
MapPopUI["Recuperation"] = function(self)
    if self.gridDetailInfo then
        local coordArmyInfo = MapMgr:RefreshCoordArmyInfo()
        local num = 0
        local armyTeam = nil
        for v_7, v_8 in ipairs(coordArmyInfo.waiting) do
            local team = ClientProxy:GetArmyTeamById(v_8.armyId)
            if team and team.armyStatus == CommonConst.SCENEARMYSTATUS.REMAIN then
                num = (num + 1)
                armyTeam = v_8
            end
        end
        if num == 0 then
            MessageMgr:ShowErrorCode(ErrCode.ARENA_OPERATE_TEAM_NOT_EXIST)
        elseif num == 1 then
            local talentSkillId = 0
            if ClientProxy:GetTalentSkill(TalentSkillIdDefine.SecretOccupy) then
                talentSkillId = TalentSkillIdDefine.SecretOccupy
            else
                if ClientProxy:GetTalentSkill(TalentSkillIdDefine.Recuperation) then
                    talentSkillId = TalentSkillIdDefine.Recuperation
                end
            end
            local cost = TalentSkillHelper:GetTalentSkillStrategyCost(talent_skill[talentSkillId], talentSkillId, ClientProxy)
            local army = ClientProxy:GetArmyTeamById(armyTeam.armyId)
            local name = armyTeam.armyName
            local troopNum = 0
            local bodyGuardId = nil
            if army then
                local _ = { name = army:GetLeaderName() }
                name = MessageMgr:FormatMessageByName("common_team", _)
                local armyInfo = {}
                for v_14, v_15 in pairs(army:GetHeroList()) do
                    local index = { index = v_15:GetIndex(), curTroop = v_15:GetTroopNum(), maxTroop = ClientProxy:GetHeroMaxTroopNum(v_15:GetID()) }
                    armyInfo[v_15:GetID()] = index
                end
                local reduceRatio = ClientProxy:GetBuffMgr():GetEffect(Effect.GVG_SECRET_OCCUPY_COST_REDUCE0)
                local redifNum = ClientProxy:GetMoneyById(ItemIdDefine.Redif, { bodyGuardId = bodyGuardId })
                if reduceRatio ~= nil and 0 < reduceRatio and reduceRatio < 1 then
                    redifNum = math.floorX((redifNum / (1 - reduceRatio)))
                end
                local alloc = Util.GetAverageTroop(armyInfo, redifNum)
                for v_17, v_18 in pairs(alloc) do
                    local hero = army:GetHeroByIndex(v_17)
                    if hero ~= nil and 0 < v_18 then
                        local trueTroopNum = v_18
                        if reduceRatio ~= nil and 0 < reduceRatio and reduceRatio < 1 then
                            trueTroopNum = math.floorX((v_18 * (1 - reduceRatio)))
                        end
                        troopNum = (troopNum + trueTroopNum)
                    end
                end
            end
            if bodyGuardId then
            else
                local messageKey = "recuperation_tips"
            end
            local skillType = CommonConst.SkillType.Talent
            local allTroopNum = ClientProxy:GetMoneyById(ItemIdDefine.Redif, { bodyGuardId = bodyGuardId })
            if 0 < cost then
                -- [unhandled IST A=0 B=0 C=13 D=13]
            else
                local costStr = ""
            end
            local titleContent = MessageMgr:FormatMessageByName(ClientProxy, { name = name, costStr = 0, num = troopNum, num2 = allTroopNum })
            if ClientProxy:CheckCanUseJNMJRoleSkill(TalentSkillIdDefine.JNMJ_Recuperation) then
                talentSkillId = 0
                skillType = CommonConst.SkillType.JNMJ
                titleContent = MessageMgr:FormatMessageByName(ClientProxy, { name = name, num = troopNum, num2 = allTroopNum })
            end
            MessageMgr:ShowMessageBox(titleContent, nil, function()
                local cmdToServer = nil
                cmdToServer = CreateCmd:CreateCmd(CommonConst.ARMYCMD.Recuperation)
                cmdToServer.armyId = armyTeam.armyId
                cmdToServer.skillType = skillType
                cmdToServer.talentSkillId = talentSkillId
                ClientProxy:RPCControlSelfOrOtherArmyCMD(cmdToServer:WriteData(), armyTeam.armyId)
            end, function() end)
        else
            MessageMgr:ShowErrorCode(ErrCode.RECUPERATION_MULTI_ARMY_TIP)
        end
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["DoBless"] = function(self)
    if not self.gridDetailInfo then
    else
        if PersonalAbilityHelper.GetBalatroBlessRemainCount() <= 0 then
            MessageMgr:ShowMessageByName("num_empty")
            return
        end
        local coord = self.gridDetailInfo.coord
        local armyIds = PersonalAbilityHelper.GetBalatroBlessArmyIds(coord)
        if #armyIds == 0 then
            MessageMgr:ShowMessageByName("challenge_no_self_army_state")
        else
            if 1 < #armyIds then
                MessageMgr:ShowErrorCode(ErrCode.RECUPERATION_MULTI_ARMY_TIP)
            else
                local armyId = armyIds[1]
                local army = ClientProxy:GetArmyTeamById(armyId)
                local name = MessageMgr:FormatMessageByName("common_team", { name = army:GetLeaderName() })
                MessageMgr:ShowMessageBox(MessageMgr:FormatMessageByName("balatro_bless_confirm", { name = name }), nil, function()
                    if PersonalAbilityHelper.GetBalatroBlessRemainCount() <= 0 then
                        MessageMgr:ShowMessageByName("num_empty")
                        return
                    end
                    local currentArmyIds = PersonalAbilityHelper.GetBalatroBlessArmyIds(coord)
                    if 1 < #currentArmyIds then
                        MessageMgr:ShowErrorCode(ErrCode.RECUPERATION_MULTI_ARMY_TIP)
                        return
                    end
                    if currentArmyIds[1] ~= armyId then
                        MessageMgr:ShowMessageByName("challenge_no_self_army_state")
                        return
                    end
                    local cmdToServer = CreateCmd:CreateCmd(CommonConst.ARMYCMD.Bless)
                    cmdToServer.armyId = armyId
                    ClientProxy:RPCControlSelfOrOtherArmyCMD(cmdToServer:WriteData(), armyId)
                end, function() end)
            end
        end
        UIMgr:HideUI("MapPopUI")
        return
    end
end
MapPopUI["RecuperationSkill"] = function(self)
    if self.gridDetailInfo then
        local num = 0
        local armyTeam = nil
        for v_6, v_7 in pairs(ClientProxy:GetArmyTeamList()) do
            if v_7 and v_7.armyStatus == CommonConst.SCENEARMYSTATUS.REMAIN and not ClientProxy:CheckIsHubenArmyTeamByArmyId(v_7:GetArmyId()) then
                local mapArmy = MapMgr:GetArmy(v_7:GetArmyId())
                if mapArmy and mapArmy:GetCoord() == self.gridDetailInfo.coord then
                    num = (num + 1)
                    armyTeam = v_7
                end
            end
        end
        if num == 0 then
            MessageMgr:ShowErrorCode(ErrCode.ARENA_OPERATE_TEAM_NOT_EXIST)
        elseif num == 1 then
            local army = armyTeam
            local name = armyTeam.armyName
            local troopNum = 0
            local bodyGuardId = nil
            if army then
                local _ = { name = army:GetLeaderName() }
                name = MessageMgr:FormatMessageByName("common_team", _)
                local armyInfo = {}
                for v_11, v_12 in pairs(army:GetHeroList()) do
                    local troop = { index = v_12:GetIndex(), curTroop = v_12:GetTroopNum(), maxTroop = ClientProxy:GetHeroMaxTroopNum(v_12:GetID()) }
                    armyInfo[v_12:GetID()] = troop
                end
                local redifNum = ClientProxy:GetMoneyById(ItemIdDefine.Redif, { bodyGuardId = bodyGuardId })
                local alloc = Util.GetAverageTroop(armyInfo, redifNum)
                for v_13, v_14 in pairs(alloc) do
                    local hero = army:GetHeroByIndex(v_13)
                    if hero ~= nil and 0 < v_14 then
                        troopNum = (troopNum + v_14)
                    end
                end
            end
            if bodyGuardId then
            else
                local messageKey = "recuperation_skill_tips"
            end
            local allTroopNum = ClientProxy:GetMoneyById(ItemIdDefine.Redif, { bodyGuardId = bodyGuardId })
            local titleContent = MessageMgr:FormatMessageByName(ClientProxy, { costStr = "", name = name, num = troopNum, num2 = allTroopNum })
            MessageMgr:ShowMessageBox(titleContent, nil, function()
                local cmdToServer = CreateCmd:CreateCmd(CommonConst.ARMYCMD.Recuperation)
                cmdToServer.armyId = army:GetArmyId()
                cmdToServer.skillType = CommonConst.SkillType.OutSideSkill
                cmdToServer.skillId = ClientProxy:GetSkillMgr():GetSkillIdByEffect(SkillEffect.RECUPERATION0)
                ClientProxy:RPCControlSelfOrOtherArmyCMD(cmdToServer:WriteData(), army:GetArmyId())
            end, function() end)
        else
            MessageMgr:ShowErrorCode(ErrCode.RECUPERATION_MULTI_ARMY_TIP)
        end
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["MapMarch"] = function(self)
    if self.gridDetailInfo then
        if ClientProxy:HasArmyTeam() then
            UIMgr:ShowUI("MapFindPathUI", function(uiCls)
                uiCls:SetData(CommonConst.FINDPATHCMD.March, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_xingjun") })
            end)
        else
            Util.AutoShowTeamInfo(CommonConst.SkillUsage.Normal)
        end
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["CityLegionMarch"] = function(self)
    if self.gridDetailInfo then
        UIMgr:ShowUI("MapFindPathUI", function(uiCls)
            uiCls:SetData(CommonConst.FINDPATHCMD.CityLegionMarch, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_xingjun") })
        end)
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["CityLegionGarrison"] = function(self)
    if self.gridDetailInfo then
        UIMgr:ShowUI("MapFindPathUI", function(uiCls)
            uiCls:SetData(CommonConst.FINDPATHCMD.CityLegionGarrison, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_zhushou") })
        end)
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["ArmyTransfer"] = function(self)
    if self.gridDetailInfo then
        if UnionStrategyHelper:IsCmdBanedCheckAndShowError(self.gridDetailInfo, CommonConst.ClientArmyCmdType.Transfer) then
            return
        end
        if ClientProxy:HasArmyTeam() then
            UIMgr:ShowUI("MapFindPathUI", function(uiCls)
                uiCls:SetData(CommonConst.FINDPATHCMD.Transfer, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_diaodong") })
            end)
        else
            Util.AutoShowTeamInfo(CommonConst.SkillUsage.Normal)
        end
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["ArmyMass"] = function(self)
    if self.gridDetailInfo then
        if ClientProxy:HasArmyTeam() then
            UIMgr:ShowUI("MapFindPathUI", function(uiCls)
                uiCls:SetData(CommonConst.FINDPATHCMD.Mass, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_jijie") })
            end)
        else
            Util.AutoShowTeamInfo(CommonConst.SkillUsage.Normal)
        end
        InputCollectMgr:AddCollector(CommonConst.ScreenMonitorType.ClickCityMass, "00")
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["MapGarrison"] = function(self)
    if self.gridDetailInfo then
        if ClientProxy:HasArmyTeam() then
            UIMgr:ShowUI("MapFindPathUI", function(uiCls)
                uiCls:SetData(CommonConst.FINDPATHCMD.Garrison, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_zhushou") })
            end)
        else
            Util.AutoShowTeamInfo(CommonConst.SkillUsage.Normal)
        end
        UIMgr:HideUI("MapPopUI")
    end
    SDKMgr:OverseasAdTrackEvent("af_defend", "G_defend")
end
MapPopUI["MapAttackCity"] = function(self)
    if self.gridDetailInfo then
        if self.gridDetailInfo:IsMilitaryCampLinkLimit() then
            MessageMgr:ShowErrorCode(ErrCode.MILITARY_NEED_RELATE_BUILD_IS_MINE)
            return
        end
        if self.gridDetailInfo:IsInSealTime() then
            MessageMgr:ShowMessageByName("build_lock_tips")
            return
        end
        local okFunc = function()
            if ClientProxy:HasArmyTeam() then
                UIMgr:ShowUI("MapFindPathUI", function(uiCls)
                    uiCls:SetData(CommonConst.FINDPATHCMD.AttackCity, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_gongcheng") })
                end)
            else
                Util.AutoShowTeamInfo(CommonConst.SkillUsage.Normal)
            end
            UIMgr:HideUI("MapPopUI")
        end
        local isFree, isFriendly = self.gridDetailInfo:CheckIsFriendly()
        if isFriendly or isFree then
            local friendFuc = function()
                MessageMgr:ShowMessageBox("", MessageMgr:FormatMessageByName("attack_friendly_union_land_tip"), okFunc, function() end)
            end
            if isFree and isFriendly then
                MessageMgr:ShowMessageBox("", MessageMgr:FormatMessageByName("attack_friendly_avatar_land_tip"), friendFuc, function() end)
            elseif isFree then
                MessageMgr:ShowMessageBox("", MessageMgr:FormatMessageByName("attack_friendly_avatar_land_tip"), okFunc, function() end)
            elseif isFriendly then
                friendFuc()
            end
        else
            okFunc()
        end
    end
end
MapPopUI["CityLegionAttackCity"] = function(self)
    if self.gridDetailInfo then
        UIMgr:ShowUI("MapFindPathUI", function(uiCls)
            uiCls:SetData(CommonConst.FINDPATHCMD.CityLegionAttackCity, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_gongcheng") })
        end)
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["JoinSuppressCamp"] = function(self)
    if self.gridDetailInfo and self.gridDetailInfo:IsBuilding() and self.gridDetailInfo:GetStructureType() == CommonConst.StructureType.EnemyCamp then
        local cityId = MapHelper:GetCityId(self.gridDetailInfo.coordX, self.gridDetailInfo.coordY)
        if ClientProxy:GetUnionNpcBuild(cityId) then
            if ClientProxy:GetUnionId() ~= 0 then
                UIMgr:ShowUI("MassListUI", function(ui)
                    ui:ShowTarget("thiefCamp")
                end)
            end
        else
            MessageMgr:ShowMessageByName("suppress_camp_other_city_tips")
        end
    end
end
MapPopUI["SuppressEnemy"] = function(self)
    if self.gridDetailInfo then
        if self.gridDetailInfo:IsBuilding() and self.gridDetailInfo:GetStructureType() == CommonConst.StructureType.EnemyCamp then
            local cityId = MapHelper:GetCityId(self.gridDetailInfo.coordX, self.gridDetailInfo.coordY)
            if ClientProxy:CheckHasCityAccess(cityId) then
                UIMgr:ShowUI("DeclareSupCampUI", function(ui)
                    ui:SetCampInfo(self.gridDetailInfo)
                end)
            else
                MessageMgr:ShowMessageByName("CITY_BUILD_SUP_CAMP_NO_ACCESS")
            end
        else
            if ClientProxy:HasArmyTeam() then
                UIMgr:ShowUI("MapFindPathUI", function(uiCls)
                    uiCls:SetData(CommonConst.FINDPATHCMD.Suppress, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_taofa") })
                end)
            else
                Util.AutoShowTeamInfo(CommonConst.SkillUsage.Normal)
            end
        end
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["CounterAttack"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    local status_mgr_list = buildInfo.status_mgr_list
    if not status_mgr_list then
    else
        local counterAttackData = nil
        local popularityData = nil
        for v_8, v_9 in pairs(status_mgr_list) do
            if v_9.effectEnum == CommonConst.BuildEffectEnum.counterAttackSignal then
                counterAttackData = v_9
            else
                if v_9.effectEnum == CommonConst.BuildEffectEnum.popularityIndex then
                    popularityData = v_9
                end
            end
        end
        if popularityData and popularityData.status == CommonConst.popularityIndex.aboutToTakeEffect then
            MessageMgr:ShowMessageByName("counter_attack_popularity_prepare")
            return
        end
        if counterAttackData then
            if counterAttackData.status == CommonConst.counterAttackSignal.cooling then
                local deltaTime = math.max((counterAttackData.endTime - Util.GetCurTimestamp()))
                MessageMgr:ShowMessageByName("counter_attack_signal_cooling", { remainTime = Util.GetTimeIntervalFmtEx(deltaTime, 3) })
                return
            else
                if counterAttackData.status == CommonConst.counterAttackSignal.effecting then
                    MessageMgr:ShowMessageByName("counter_attack_signal_effecting")
                    return
                end
            end
        end
        MessageMgr:ShowMessageBox(MessageMgr:FormatMessageByName("counter_attack_messagebox_tips"), nil, function()
            ClientProxy:RPCActiveCounterAttackSignal(buildInfo.buildId)
            UIMgr:HideUI("MapPopUI")
        end, function() end)
        return
    end
end
MapPopUI["Construction"] = function(self)
    if not self.gridDetailInfo then
    else
        if self.gridDetailInfo:GetTerrainType() == CommonConst.TerrainType.OneWayCenter then
            local unlockTime = BuildHelper:GetConstructionRegionOpenTime(self.gridDetailInfo.coord, CommonConst.ConstructionId.UnionFortress)
            local curTime = Util.GetCurTimestamp()
            if unlockTime and curTime < unlockTime then
                local time = Util.GetTimeIntervalFmtEx((unlockTime - curTime), 2)
                MessageMgr:ShowMessageByName("rebuild_lock_time", { time = time })
                return
            end
        end
        if ClientProxy:CheckTacticsForbitConstruction(self.gridDetailInfo.coord) then
            local str = MessageMgr:FormatMessageByName("tactics_cmd_forbit_build_confirm")
            MessageMgr:ShowMessageBox(str, nil, function()
                self:DoConstruction()
            end, function() end)
            return
        end
        self:DoConstruction()
        return
    end
end
MapPopUI["DoConstruction"] = function(self)
    UIMgr:ShowUI("SelectConstructionUI", function(uiCls)
        uiCls:InitConstruction(self.gridDetailInfo)
    end)
    UIMgr:HideUI("MapPopUI")
end
MapPopUI["LevelUp"] = function(self)
    UIMgr:ShowUI("BuildingUpgradeUI", function(uiCls)
        uiCls:SetBuildData(self.gridDetailInfo:GetBuildCfgId(), self.gridDetailInfo:GetStructureType(), self.gridDetailInfo)
    end)
    self:Hide()
end
MapPopUI["CreateTask"] = function(self)
    ClientProxy:RPCCreateCommandTask(self.gridDetailInfo.coord)
end
MapPopUI["GetArmy"] = function(self)
    UIMgr:ShowUI("BuildingSelectTeamUI", function(cls)
        cls:SetBuildData(self.gridDetailInfo)
    end)
    InputCollectMgr:AddCollector(CommonConst.ScreenMonitorType.CampAddRedif, "00")
end
MapPopUI["DoMemberManage"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if buildInfo then
        if buildInfo:GetBuildType() == CommonConst.StructureType.Haven then
            UIMgr:ShowUI("AIArmyInfoWndUI", function(ui)
                ui:SetData(buildInfo.buildId)
            end)
        else
            UIMgr:ShowUI("BuildingTeamManageWndUI", function(cls)
                cls:SetData(self.gridDetailInfo)
            end)
        end
    end
end
MapPopUI["PrepareWar"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if buildInfo and buildInfo.declareWarBuildId and 0 < buildInfo.declareWarBuildId then
        UIMgr:ShowUI("SiegeDetailUI", function(cls)
            cls:SetBuildData(self.gridDetailInfo)
        end)
    else
        MessageMgr:ShowMessageByName("structure_no_declare_id")
    end
end
MapPopUI["DeclareWar"] = function(self)
    if ClientProxy.unionInfo.unionId <= 0 then
        MessageMgr:ShowMessageByName("city_declarwar_no_union")
    else
        local isFree, isFriendly = self.gridDetailInfo:CheckIsFriendly()
        if isFriendly then
            MessageMgr:ShowMessageByName("city_declarwar_is_friend")
            return
        end
        local campId = self.gridDetailInfo:GetDeclarWarCampId()
        if not campId then
            MessageMgr:ShowMessageByName("city_declarwar_no_camp")
            return
        end
        local unionBuild = ClientProxy:GetUnionBuild(campId)
        if not unionBuild then
            MessageMgr:ShowMessageByName("city_declarwar_no_camp")
            return
        end
        if unionBuild.status and unionBuild.status == CommonConst.StructureStatus.BUILDING then
            MessageMgr:ShowMessageByName("city_declarwar_no_camp")
            return
        end
        local unionAccess = ClientProxy:CheckHasUnionAccess(ClientProxy:GetAvatarId(), "declare_siege")
        if not unionAccess then
            MessageMgr:ShowMessageByName("city_declarwar_no_access")
            return
        end
        if self.gridDetailInfo:IsNeedDeclareStructureGate() and not self.gridDetailInfo:InnerCheckAttackGateIsMatch() then
            MessageMgr:ShowMessageByName("city_declarwar_no_camp")
            return
        end
        UIMgr:ShowUI("DeclareWarUI", function(cls)
            cls:SetBuildData(self.gridDetailInfo)
        end)
        return
    end
end
MapPopUI["CancelWar"] = function(self)
    local cdTime = tonumber(game_config_common_config.siege_camp_assemble_cancel_wait_time.content)
    MessageMgr:ShowMessageBox(MessageMgr:FormatMessageByName("siege_camp_assemble_cd_time", { min = math.floor((cdTime / 60)) }), "", function()
        local warTask, eventId = self.gridDetailInfo:GetGamePlayEventCmd(CommonConst.GameEventCMD.DeclareWar)
        ClientProxy:MRPC_worldLand_RPCCancelEvent(eventId, warTask.cmd)
    end, function() end, nil, nil)
end
MapPopUI["OnRegisterResidenceResponse"] = function(self, sproto)
    if sproto.code ~= ErrCode.SUCCESS then
        MessageMgr:ShowErrorCode(sproto.code)
    end
    if sproto.code == ErrCode.HAVE_NO_RESIDENCE_QUALIFICATION then
        local cityId = MapHelper:GetCityIdByCoordInt(sproto.coord)
        if cityId then
            UnionCityUtils:NoSettleAccessJumpToCity(cityId)
        end
    end
end
MapPopUI["Settle"] = function(self)
    self.foundation = ClientProxy:GetSelfFoundation()
    if self.foundation then
        MessageMgr:ShowErrorCode(ErrCode.BUILDING_NUM_LIMIT_FOUNDATION)
    else
        local nowTime = Util.GetCurTimestamp()
        local buildFoundationCdEndTime = ClientProxy:GetBuildFoundationCdEndTime()
        if nowTime < buildFoundationCdEndTime then
            local remainTime = Util.GetTimeIntervalFmtEx((buildFoundationCdEndTime - nowTime), 2)
            MessageMgr:ShowMessageByName("city_new_sure_build_foundation_in_cd", { remainTime = remainTime })
            return
        end
        local moveCityEndTime = ClientProxy:GetMoveCityCdEndTime()
        if nowTime < moveCityEndTime then
            local remainTime = Util.GetTimeIntervalFmtEx((moveCityEndTime - nowTime), 2)
            MessageMgr:ShowMessageByName("city_new_sure_foundation_in_cd", { remainTime = remainTime })
            return
        end
        if self.gridDetailInfo then
            if self.gridDetailInfo:IsCanSettleSingleMainCityFoundation() then
                local belongCityId = MapHelper:GetCityIdByCoordInt(self.gridDetailInfo.coord)
                local developLevel = (UnionCityHelper:GetCityDevelopLevel(belongCityId) or 0)
                if developLevel < UnionCityHelper:GetSingleMainCityFoundationNeedDevelopLevel() then
                    MessageMgr:ShowMessageByName("DoSingleMainCityFoundation_develop_level_not_enough")
                    return
                end
            end
            local constructionId = MapHelper:GetFoundationTypeByCoord(self.gridDetailInfo.coord)
            UIMgr:ShowUI("SettlePreviewUI", function(uiCls)
                uiCls:SetData(self.gridDetailInfo.coord, CommonConst.StructureType.Foundation, constructionId)
            end)
        end
        return
    end
end
MapPopUI["MoveCity"] = function(self)
    if self.gridDetailInfo then
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        if not buildInfo then
            LogMgr:error("build info is nil！")
            return
        end
        if ReputationHelper:IsCityInWarGridInfo(self.gridDetailInfo) then
            ReputationHelper:ShowErrorMsg()
            return
        end
        local curTaskId = ClientProxy:GetCurGlobalTaskId()
        if curTaskId and curTaskId < ClientProxy:GetTaskIdByFunction("RPCAllowAvatarMoveCity") then
            MessageMgr:ShowMessageByName("Not_Move_City_Stage")
            return
        end
        local buffInfos = BuildHelper:GetMainCityContinueEffects(buildInfo)
        if table.IsEmpty(buffInfos) then
            ClientProxy:RPCAvatarMoveCity({ buildId = buildInfo:GetBuildId() })
        else
            local args = {}
            for v_8, v_9 in pairs(buffInfos) do
                args["effect" .. v_8] = v_9.name
                args["effectId" .. v_8] = v_8
            end
            local tips = MessageMgr:FormatMessageByName("movecity_twicecheck_tips", args)
            MessageMgr:ShowMessageBox(tips, nil, function()
                ClientProxy:RPCAvatarMoveCity({ buildId = buildInfo:GetBuildId() })
            end, function() end, nil, nil, nil, nil, nil, { buffInfos = buffInfos })
        end
    end
end
MapPopUI["HuangJinMoveCity"] = function(self)
    if self.gridDetailInfo then
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        if buildInfo then
            return
        end
        if ReputationHelper:IsCityInWarGridInfo(self.gridDetailInfo) then
            ReputationHelper:ShowErrorMsg()
            return
        end
        local curCityId = MapHelper:GetCityId(self.gridDetailInfo.coordX, self.gridDetailInfo.coordY)
        ClientProxy:RPCGetSingleBlockMainCityForCity(curCityId)
        self.RPCGetSingleBlockMainCityForCity = true
    end
end
MapPopUI["DoAbrogation"] = function(self)
    if self.gridDetailInfo then
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        if not buildInfo then
            LogMgr:error("build info is nil！")
            return
        end
        if ReputationHelper:IsCityInWarGridInfo(self.gridDetailInfo) then
            ReputationHelper:ShowErrorMsg()
            return
        end
        local memberId = self.gridDetailInfo:GetLandowner()
        local memberName = self.gridDetailInfo:GetLandownerName()
        local cityId = MapHelper:GetCityId(self.gridDetailInfo.coordX, self.gridDetailInfo.coordY)
        local cfg = MapHelper:GetCityCfgInfo((cityId or 0))
        if memberId and 0 < memberId and cityId and 0 < cityId and cfg then
            local doFunc = function()
                local opData = { cityId = MapHelper:GetCityId(self.gridDetailInfo.coordX, self.gridDetailInfo.coordY), memberId = memberId, cityResidenceType = CommonConst.CityAdditionSeatType.None }
                ClientProxy:RPCChangeCityResidenceType(opData)
                MapGridMgr:HideMapSelectGrid()
            end
            local title = ""
            local content = MessageMgr:FormatMessageByName("city_settle_abrogation_desc", { name = memberName, city = cfg.name })
            MessageMgr:ShowMessageBox(title, content, doFunc, function() end)
        end
    end
end
MapPopUI["OnCitySingleCityNumResponse"] = function(self, sproto)
    if not self.RPCGetSingleBlockMainCityForCity then
    else
        self.RPCGetSingleBlockMainCityForCity = false
        local x, y = MapHelper:GetCoordByInt(self.gridDetailInfo.coord)
        local cityId = MapHelper:GetCityId(x, y)
        if cityId ~= sproto.cityId then
            return
        end
        local cityName = UnionStrategyHelper:GetCityName(cityId)
        local num = sproto.num
        local maxNum = tonumber(game_config_common_config.one_city_max_single_block_main_city_num.content)
        if maxNum <= num then
            MessageMgr:ShowMessageByName("huangjin_move_main_city_num_limit")
            return
        end
        MessageMgr:ShowMessageBox(MessageMgr:FormatMessageByName("huangjin_city_move_city_confirm", { x = x, y = y, cityName = cityName }), nil, function()
            ClientProxy:RPCAvatarMoveCitySpecial(self.gridDetailInfo.coord)
        end, function() end, nil, nil, nil, nil, nil, { refreshDesc = "", showTipsThree = true, timesDesc = MessageMgr:FormatMessageByName("huangjin_move_main_city_num_tips", { num = num }) })
        return
    end
end
MapPopUI["CityManage"] = function(self)
    UIMgr:ShowUI("UnionCityManageUI", function(uiObj)
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        if buildInfo then
            uiObj:SetDefaultCity(buildInfo.buildId)
        end
    end)
    self:Hide()
end
MapPopUI["NewStrongHoldManage"] = function(self)
    UIMgr:ShowUI("UnionStrongholdManageUI", function(ui)
        ui:SetData(self.gridDetailInfo:GetBuildInfo():GetBuildId())
    end)
end
MapPopUI["CreateUnionTag"] = function(self)
    local coord = self.gridDetailInfo.coord
    UIMgr:ShowUI("UnionMarkUI", function(ui)
        ui:SetCoord(coord)
    end)
    self:Hide()
end
MapPopUI["EditUnionTag"] = function(self)
    local coord = nil
    if ClientProxy:GetUnionTagByCoord(self.gridDetailInfo.coord) then
        coord = self.gridDetailInfo.coord
    else
        if ClientProxy:GetUnionTagByCoord(MapGridMgr.realMapSelectCoord) then
            coord = MapGridMgr.realMapSelectCoord
        end
    end
    UIMgr:ShowUI("UnionMarkEditUI", function(ui)
        ui:SetCoord(coord)
    end)
    self:Hide()
end
MapPopUI["DelUnionTag"] = function(self)
    local coord = nil
    if ClientProxy:GetUnionTagByCoord(self.gridDetailInfo.coord) then
        coord = self.gridDetailInfo.coord
    else
        if ClientProxy:GetUnionTagByCoord(MapGridMgr.realMapSelectCoord) then
            coord = MapGridMgr.realMapSelectCoord
        end
    end
    local tag = ClientProxy:GetUnionTagByCoord(coord)
    if not tag then
        return
    end
    ClientProxy:RPCDelUnionTag(tag.ID)
    self:Hide()
end
MapPopUI["InnerBuild"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    local centerBuildInfo = self.gridDetailInfo:GetCenterBuildInfo()
    if buildInfo and centerBuildInfo then
        UIMgr:ShowUI("UnionCityManageUI", function(uiObj)
            uiObj:SetDefaultCity(centerBuildInfo.buildId, CommonConst.UnionCityManageTab.Build, (buildInfo.inBuildData and buildInfo.inBuildData.posId or nil))
        end)
    else
        LogMgr:error("MapPopUI:InnerBuild buildInfo or centerBuildInfo is nil")
    end
    self:Hide()
end
MapPopUI["InnerCollect"] = function(self) end
MapPopUI["InnerUpgrade"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    local centerBuildInfo = self.gridDetailInfo:GetCenterBuildInfo()
    if buildInfo and centerBuildInfo then
        UIMgr:ShowUI("UnionCityManageUI", function(uiObj)
            uiObj:SetDefaultCity(centerBuildInfo.buildId, CommonConst.UnionCityManageTab.Build, (buildInfo.inBuildData and buildInfo.inBuildData.posId or nil))
        end)
    else
        LogMgr:error("MapPopUI:InnerBuild buildInfo or centerBuildInfo is nil")
    end
    self:Hide()
end
MapPopUI["InnerDemolish"] = function(self) end
MapPopUI["_SetUpOrCancelNation"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    ClientProxy:SetNationFirstShowBuildId(buildInfo.buildId)
    UIMgr:ShowUI("UnionNationWindowUI", function(uiCls)
        uiCls:SetSelectCity(buildInfo.buildId)
    end)
    self:Hide()
end
MapPopUI["SetUpNation"] = function(self)
    self:_SetUpOrCancelNation()
end
MapPopUI["CancelSetUpNation"] = function(self)
    self:_SetUpOrCancelNation()
end
MapPopUI["MoveNation"] = function(self)
    local totalTime = tonumber(game_config_common_config.move_nation_city_cool_down_time.content)
    local endTime = (ClientProxy.unionInfo.moveNationBuildBeginTime + totalTime)
    if Util.GetCurTimestamp() < endTime then
        local hour = math.ceil(((endTime - Util.GetCurTimestamp()) / 3600))
        MessageMgr:ShowMessageByName("move_nation_cd", { hour = hour })
    else
        if ReputationHelper:IsCityInWarGridInfo(self.gridDetailInfo) then
            ReputationHelper:ShowErrorMsg()
            return
        end
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        MessageMgr:ShowMessageBox(nil, MessageMgr:FormatMessageByName("move_nation_confirm_tip", { cityName = map_structure_map_structure[buildInfo.buildId].name }), function()
            ClientProxy:RPCMoveNationCity(buildInfo.buildId)
        end, function() end)
        self:Hide()
        return
    end
end
MapPopUI["CancelMoveNation"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    local hour = (tonumber(game_config_common_config.move_nation_city_cool_down_time.content) / 3600)
    MessageMgr:ShowMessageBox(nil, MessageMgr:FormatMessageByName("cancel_move_nation_confirm_tip", { hour = hour }), function()
        ClientProxy:RPCCancelMoveNationCity(buildInfo.buildId)
    end, function() end)
    self:Hide()
end
MapPopUI["Appointment"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    local cityStatus = BuildHelper:GetCityStatus(buildInfo.buildId)
    local btnName = ""
    if cityStatus ~= CommonConst.CityStatus.NORMAL then
        btnName = MessageMgr:FormatMessageByName("city_new_select_county_manager")
    else
        btnName = MessageMgr:FormatMessageByName("city_new_select_city_manager")
    end
    UIMgr:ShowUI("UnionSelectMemberUI", function(ui)
        ui:SetAppointCityOwnerData(Util.BindSelf(self, self.OnSelectUnionMember), Util.BindSelf(self, self.FilterMemberMainInCity), btnName)
    end)
end
MapPopUI["FilterMemberMainInCity"] = function(self, unionMemberInfo)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    return UnionCityUtils:IsMainCityInCity(unionMemberInfo.avatarId, buildInfo.buildId) and unionMemberInfo.belongCityAdditionType and (unionMemberInfo.belongCityAdditionType == CommonConst.CityAdditionSeatType.Normal or unionMemberInfo.belongCityAdditionType == CommonConst.CityAdditionSeatType.High)
end
MapPopUI["OnSelectUnionMember"] = function(self, info)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    local opData = { op = CommonConst.CityAppointmentOption.Assign, buildId = buildInfo.buildId, avatarId = info.avatarId }
    ClientProxy:RpcCityAppointment(opData)
    self:Hide()
end
MapPopUI["CancelAppointment"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    local unionNpcBuild = ClientProxy:GetUnionNpcBuild(buildInfo.buildId)
    local okFunc = function()
        local opData = { op = CommonConst.CityAppointmentOption.CancelAssign, buildId = buildInfo.buildId, avatarId = unionNpcBuild.manageAvatarId }
        ClientProxy:RpcCityAppointment(opData)
        self:Hide()
    end
    local avatarInfo = ClientProxy:GetUnionMemerInfoByAvId(unionNpcBuild.manageAvatarId)
    local _tbl_1 = {}
    _tbl_1.leagueName = (avatarInfo and avatarInfo.avatarName or "")
    _tbl_1.cityName = (map_structure_map_structure[buildInfo.buildId].name or "")
    local messageStr = MessageMgr:FormatMessageByName("city_build_take_back_access", _tbl_1)
    MessageMgr:ShowMessageBox(messageStr, nil, okFunc, function() end)
end
MapPopUI["PredetermineAttackCity"] = function(self)
    if self.gridDetailInfo then
        if ClientProxy:HasArmyTeam() then
            local warTask = self.gridDetailInfo:GetGamePlayEventCmd(CommonConst.GameEventCMD.DeclareWar)
            if not warTask then
                return
            end
            local predeterTime = (tonumber(game_config_common_config.predetermine_attack_city_time.content) * Util.GetOneMinuteSeconds())
            local armyStartTime = (warTask.startTime - predeterTime)
            local _, eventId = self.gridDetailInfo:GetGamePlayEventCmd(CommonConst.GameEventCMD.DeclareWar)
            UIMgr:ShowUI("MapFindPathUI", function(uiCls)
                uiCls:SetData(CommonConst.FINDPATHCMD.Predetermine, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_yuyue"), armyStartTime = armyStartTime, warEventId = eventId })
            end)
        else
            Util.AutoShowTeamInfo(CommonConst.SkillUsage.Normal)
        end
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["InnerCatapult"] = function(self)
    if self.gridDetailInfo then
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        if not buildInfo then
            return
        end
        if buildInfo:IsStrengthen() then
            MessageMgr:ShowErrorCode(ErrCode.BUILD_ALREADY_STRENGTHEN_NO_CATAPULT)
            return
        end
        local isFree, isFriendly = self.gridDetailInfo:CheckIsFriendly()
        if isFriendly then
            MessageMgr:ShowMessageByName("MapPopUI_Dont_Can_Cap_In_Friend")
            return
        end
        if isFree and not self.gridDetailInfo:IsAIBuilding() then
            MessageMgr:ShowMessageByName("MapPopUI_Dont_Can_Cap_In_Friend")
            return
        end
        if ClientProxy:HasArmyTeam() then
            UIMgr:ShowUI("MapFindPathUI", function(uiCls)
                uiCls:SetData(CommonConst.FINDPATHCMD.Catapult, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_gongzhan") })
            end)
        else
            Util.AutoShowTeamInfo(CommonConst.SkillUsage.Normal)
        end
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["InnerTransportForage"] = function(self)
    if self.gridDetailInfo:IsUnionCamp() and self.gridDetailInfo:IsUnconnectedLand() then
        MessageMgr:ShowMessageByName("union_camp_unconnected_land_no_transport")
    else
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        UIMgr:ShowUI("MapPreviewPathUI", function(uiCls)
            uiCls:PreSelectEndPosId(buildInfo.buildId)
        end)
        return
    end
end
MapPopUI["ManageArmyGroup"] = function(self)
    if UnionStrategyHelper:IsCmdBanedCheckAndShowError(self.gridDetailInfo, CommonConst.ClientArmyCmdType.ArmyGroup) then
    else
        UIMgr:ShowUI("UnionArmyUI", function(uiCls)
            local buildInfo = self.gridDetailInfo:GetBuildInfo()
            if buildInfo then
                uiCls:SetCityId(buildInfo.buildId)
            end
        end)
        self:Hide()
        return
    end
end
MapPopUI["DoEntrust"] = function(self)
    if self.gridDetailInfo then
        if ClientProxy:GetBuffMgr():GetEffect(Effect.FREE_FROM_WAR) then
            MessageMgr:ShowErrorCode(ErrCode.ERR_ENTRUST_IN_FREE_WAR)
            return
        end
        if UnionStrategyHelper:IsCmdBanedCheckAndShowError(self.gridDetailInfo, CommonConst.ClientArmyCmdType.Entrust) then
            return
        end
        if ClientProxy:HasArmyTeam() then
            UIMgr:ShowUI("MapFindPathUI", function(uiCls)
                uiCls:SetData(CommonConst.FINDPATHCMD.Entrust, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_weituo") })
            end)
        else
            Util.AutoShowTeamInfo(CommonConst.SkillUsage.Normal)
        end
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["BlockExploit"] = function(self)
    local resType, blockLevel, resLevel = self.gridDetailInfo:GetExploitTypeAndLevel()
    local data = { name = "", isExploit = true }
    if not blockLevel then
        LogMgr:error("BlockExploit level design error %s %s", self.gridDetailInfo.coord, resLevel)
    else
        local resId = MapHelper:GetResourceIdByType(resType, blockLevel)
        local resDesign = map_resource_map_resource[resId]
        data.name = resDesign.name
    end
    UIMgr:ShowUI("EnemyTeamInfoUI", function(uiCls)
        uiCls:SetData(data, self.gridDetailInfo)
        ClientProxy:RPCGetBlockDefender(self.gridDetailInfo.coord)
    end)
end
MapPopUI["StartForage"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if UnionStrategyHelper:IsCmdBanedCheckAndShowError(self.gridDetailInfo, CommonConst.ClientArmyCmdType.StartForage) then
        return
    end
    ClientProxy:RPCUpdateForageUseEnable(buildInfo.buildId, true)
    self:Hide()
end
MapPopUI["CloseForage"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    MessageMgr:ShowMessageBox(MessageMgr:FormatMessageByName("close_forage_tips"), nil, function()
        ClientProxy:RPCUpdateForageUseEnable(buildInfo.buildId, false)
        self:Hide()
    end, function() end)
end
MapPopUI["BrotherMass"] = function(self)
    local buildInfo = nil
    if self.gridDetailInfo:IsStructureGate() then
        buildInfo = self.gridDetailInfo:GetCenterBuildInfo()
    else
        buildInfo = self.gridDetailInfo:GetBuildInfo()
    end
    if not buildInfo then
    else
        InputCollectMgr:AddCollector(CommonConst.ScreenMonitorType.ClickCityMass, "00")
        UIMgr:ShowUI("MassChooseUI", function(uiCls)
            uiCls:SetBrotherMassData(ClientProxy:GetBrotherhoodId(), buildInfo.buildId)
        end)
        return
    end
end
MapPopUI["BrotherTransfer"] = function(self)
    local buildInfo = nil
    if self.gridDetailInfo:IsStructureGate() then
        buildInfo = self.gridDetailInfo:GetCenterBuildInfo()
    else
        buildInfo = self.gridDetailInfo:GetBuildInfo()
    end
    if not buildInfo then
    else
        local content = MessageMgr:FormatMessageByName("brotherhood_transfer_army_check_tips", { cmd = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_brotherTransfer") })
        MessageMgr:ShowMessageBox(content, nil, function()
            ClientProxy:SRPC_BrotherhoodTransferCMD(CommonConst.BrotherTransferType.UnionCamp, nil, buildInfo.buildId)
        end, function() end)
        return
    end
end
MapPopUI["BrotherSuppressEnemy"] = function(self)
    ClientProxy:RPCRequestSupTaskList()
    local content = MessageMgr:FormatMessageByName("brotherhood_transfer_army_check_tips", { cmd = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_brotherSuppressEnemy") })
    MessageMgr:ShowMessageBox(content, nil, function()
        local task = ClientProxy:GetSupTaskByCoordInt(self.gridDetailInfo.coord)
        if task then
            ClientProxy:SRPC_BrotherhoodTransferCMD(CommonConst.BrotherTransferType.Suppress, task.taskId)
        else
            MessageMgr:ShowErrorCode(ErrCode.COMMAND_TASK_NOT_EXIST)
            return true
        end
    end, function() end)
end
MapPopUI["BrotherJoinSuppressCamp"] = function(self)
    ClientProxy:RPCRequestSupCampTask()
    local content = MessageMgr:FormatMessageByName("brotherhood_transfer_army_check_tips", { cmd = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_brotherJoinSuppressCamp") })
    MessageMgr:ShowMessageBox(content, nil, function()
        local task = ClientProxy:GetSupCampTaskByCoordInt(self.gridDetailInfo.coord)
        if task then
            ClientProxy:SRPC_BrotherhoodTransferCMD(CommonConst.BrotherTransferType.SuppressCamp, task.taskId)
        else
            MessageMgr:ShowErrorCode(ErrCode.COMMAND_TASK_NOT_EXIST)
            return true
        end
    end, function() end)
end
MapPopUI["TownPortal"] = function(self)
    if self.gridDetailInfo then
        local cmd = CommonConst.FINDPATHCMD.Transport
        if ClientProxy:HasArmyTeam() then
            UIMgr:ShowUI("MapFindPathUI", function(uiCls)
                uiCls:SetData(cmd, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_townPortal") })
            end)
        else
            Util.AutoShowTeamInfo(CommonConst.SkillUsage.Normal)
        end
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["ShowAppearance"] = function(self)
    AppearanceShopHelper.ShowSettingCitySkinUI()
end
MapPopUI["ShowUnionAppearance"] = function(self)
    ClientProxy:OpenUnionAppearanceUI(nil, CommonConst.UNION_APPEARANCE_TYPE.CapitalModel)
end
MapPopUI["BuildStageStrikeDrum"] = function(self)
    if self.gridDetailInfo then
        UIMgr:ShowUI("MapFindPathUI", function(uiCls)
            uiCls:SetData(CommonConst.FINDPATHCMD.BuildStageStrikeDrum, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_xingjun") })
        end)
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["TunnelManager"] = function(self)
    if not self.gridDetailInfo then
    else
        local regionId = self.gridDetailInfo.regionId
        UIMgr:ShowUI("UnionCityRecordUI", function(ui)
            ui:SetData(CommonConst.UnionCityRecordSubUI.Tunnel, regionId)
        end)
        return
    end
end
MapPopUI["TunnelCityEntry"] = function(self)
    local tunnelBuild = ClientProxy:GetUnionFinalTunnelBuildingInfo()
    if not tunnelBuild then
    else
        MapGridMgr:JumpPostionByCoord(tunnelBuild.centerCoord, function()
            UIMgr:HideUI("UnionCityRecordUI")
            UIMgr:HideUI("UnionMainUI")
            local mapPopUI = UIMgr:GetUIByName("MapPopUI")
            if mapPopUI and mapPopUI:IsShow() then
                mapPopUI:TunnelPortal()
            end
        end, true)
        return
    end
end
MapPopUI["TunnelPortal"] = function(self)
    if not self.gridDetailInfo then
    else
        if not ClientProxy:HasArmyTeam() then
            Util.AutoShowTeamInfo(CommonConst.SkillUsage.Normal)
        else
            UIMgr:ShowUI("MapFindPathUI", function(uiCls)
                uiCls:SetData(CommonConst.FINDPATHCMD.TunnelTransport, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_TunnelPortal") })
            end)
        end
        return
    end
end
MapPopUI["ClearDetailRender"] = function(self)
    self.splitLineData = {}
    self.showUnionTagId = nil
    for v_4, v_5 in pairs(self.showDetailBaseRender) do
        if v_5[2] ~= self.occupyRenderPool then
            v_5[2]:RemoveRender(v_5[1])
        else
            v_5[1].uiObj.gameObject:SetActive(false)
        end
    end
    self.showDetailBaseRender = {}
    self:ClearCityOccupyRender()
    for v_4, v_5 in pairs(self.shoeDetailEx1Render) do
        v_5[2]:RemoveRender(v_5[1])
    end
    self.shoeDetailEx1Render = {}
    for v_4, v_5 in pairs(self.constructBuffRender) do
        v_5[2]:RemoveRender(v_5[1])
    end
    self.constructBuffRender = {}
end
MapPopUI["GetCustomRender"] = function(self, renderPoolName)
    local pool = self[renderPoolName]
    if pool then
        local render = pool:GetRender()
        self:AddToBaseDetail(render, pool)
        return render
    else
        LogMgr:error("GetCustomRender error renderPoolName %s", renderPoolName)
    end
end
MapPopUI["AddToBaseDetail"] = function(self, render, renderPool, notAddLine)
    if self.splitLineData.needInsertLine then
        local lineRender = self.lineRenderPool:GetRender()
        local childCount = (lineRender.uiObj.transform.parent.childCount - 2)
        lineRender.uiObj.transform:SetSiblingIndex(childCount)
        table.insert(self.showDetailBaseRender, { [1] = lineRender, [2] = self.lineRenderPool })
        self.splitLineData = {}
    end
    if not notAddLine then
        self.splitLineData.hasPreRender = true
    end
    table.insert(self.showDetailBaseRender, { [1] = render, [2] = renderPool })
end
MapPopUI["AddToCityOccupyDetail"] = function(self, render, renderPool)
    table.insert(self.showCityOccupyRender, { [1] = render, [2] = renderPool })
end
MapPopUI["AddToEx1Detail"] = function(self, render, renderPool)
    table.insert(self.shoeDetailEx1Render, { [1] = render, [2] = renderPool })
end
MapPopUI["AddToTipsDetail"] = function(self, render, renderPool, foldContent)
    foldContent = (foldContent or render.ui.panelFolderRTrans)
    local renderTrans = render.uiObj.transform
    local foldContentActive = (foldContent and foldContent.gameObject.activeSelf)
    if foldContent then
        Util.SetActive(foldContent, true)
    end
    CS.UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(renderTrans)
    local height = CS.UnityEngine.UI.LayoutUtility.GetPreferredHeight(renderTrans)
    if foldContent then
        Util.SetActive(foldContent, foldContentActive)
        CS.UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(renderTrans)
    end
    local maxRightHeight = (self:GetCurOrientation() == CommonConst.OrientationType.Vertical and 690 or 800)
    if self.tipsOverflow or maxRightHeight < (self.rightDetailHeight + height) then
        self.tipsOverflow = true
        renderTrans:SetParent(self.ui.detailCityOccupyRTrans, false)
        self:AddToCityOccupyDetail(render, renderPool)
    else
        self.rightDetailHeight = (self.rightDetailHeight + height)
        self.hasRightDetail = true
        renderTrans:SetParent(self.ui.detailInfoRTrans, false)
        self:AddToEx1Detail(render, renderPool)
    end
    renderTrans:SetAsLastSibling()
end
MapPopUI["AddToConstructBuff"] = function(self, render, renderPool)
    table.insert(self.constructBuffRender, { [1] = render, [2] = renderPool })
end
MapPopUI["DoDebugInfo"] = function(self)
    local debugRender = self.debugRenderPool:GetRender()
    local county, state, city = MapHelper:GetRegion(self.gridDetailInfo.coordX, self.gridDetailInfo.coordY)
    local renderData = { titleTxt = "区域数据", contentTxt = string.format("郡:%s 州:%s 县:%s", county, state, city), blockInfo = self.gridDetailInfo:GetBlockInfo() }
    debugRender:SetData(renderData)
    self:AddToBaseDetail(debugRender, self.debugRenderPool)
    local terrainType = MapHelper:GetTerrainType(self.gridDetailInfo.coordX, self.gridDetailInfo.coordY)
    debugRender = self.debugRenderPool:GetRender()
    renderData = { titleTxt = "地形数据", contentTxt = tostring(terrainType), blockInfo = self.gridDetailInfo:GetBlockInfo() }
    debugRender:SetData(renderData)
    self:AddToBaseDetail(debugRender, self.debugRenderPool)
    local resType, resLevel = MapHelper:GetResource(self.gridDetailInfo.coordX, self.gridDetailInfo.coordY)
    debugRender = self.debugRenderPool:GetRender()
    renderData = { titleTxt = "资源数据", contentTxt = string.format("类型:%s 等级:%s", resType, resLevel), blockInfo = self.gridDetailInfo:GetBlockInfo() }
    debugRender:SetData(renderData)
    self:AddToBaseDetail(debugRender, self.debugRenderPool)
end
MapPopUI["DoWildEnemy"] = function(self)
    local structureType = self.gridDetailInfo:GetStructureType()
    if structureType == CommonConst.StructureType.EnemyCamp then
        local cityId = MapHelper:GetCityId(self.gridDetailInfo.coordX, self.gridDetailInfo.coordY)
        local enemyData = UnionCityUtils:GetEnemyCampShowData(cityId, self.gridDetailInfo)
        local supRender = self.suppressRenderPool:GetRender()
        supRender:SetData(enemyData)
        self:AddToTipsDetail(supRender, self.suppressRenderPool)
    else
        local enemyData = MapMgr:GetWildEnemyShowData(self.gridDetailInfo.coord)
        local supRender = self.suppressRenderPool:GetRender()
        supRender:SetData(enemyData)
        self:AddToTipsDetail(supRender, self.suppressRenderPool)
    end
end
MapPopUI["DoReclamationRenderInfo"] = function(self)
    local recRender = self.reclamationRenderPool:GetRender()
    recRender:SetData(self.gridDetailInfo)
    self:AddToTipsDetail(recRender, self.reclamationRenderPool)
end
MapPopUI["DoForageDetailInfo"] = function(self)
    local buildInfo = nil
    if self.gridDetailInfo:IsStructureGate() then
        buildInfo = self.gridDetailInfo:GetCenterBuildInfo()
    else
        buildInfo = self.gridDetailInfo:GetBuildInfo()
    end
    if not buildInfo then
        return
    end
    local buildId = buildInfo.buildId
    local data = ClientProxy:GetForageBuildForage(buildId)
    if data == nil then
        return
    end
    local recRender = self.forageRenderPool:GetRender()
    recRender:SetData(data)
    self:AddToTipsDetail(recRender, self.forageRenderPool)
end
MapPopUI["DoDescInfo"] = function(self)
    local renderData = nil
    local buildType = self.gridDetailInfo:GetBuildType()
    if self.gridDetailInfo:IsCrossState() then
        renderData = { txtContent = MessageMgr:FormatMessageByName("cross_state_grid_pop_desc") }
    end
    if self.gridDetailInfo:IsStructure() then
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        local centerBuildInfo = self.gridDetailInfo:GetCenterBuildInfo()
        local design = map_structure_map_structure[centerBuildInfo.buildId]
        local _tbl_1 = {}
        _tbl_1.txtContent = (design.description or "")
        renderData = _tbl_1
        if buildInfo.buildType == CommonConst.StructureType.InnerBuild then
            if buildInfo.inBuildData.designId and 0 < buildInfo.inBuildData.designId then
                local innerDesign = map_structure_city_build[buildInfo.inBuildData.designId]
                renderData.txtContent = (innerDesign.build_describe or "")
            end
        else
            if buildType == CommonConst.StructureType.CityShipYard then
                local categoryConfig = BuildHelper:GetBuildCategoryCfgByTypeAndCoord(buildType)
                renderData.txtContent = (categoryConfig and categoryConfig.map_pop_desc or "")
            end
        end
    else
        if self.gridDetailInfo:IsConstruction() then
            local buildInfo = self.gridDetailInfo:GetBuildInfo()
            if buildInfo and buildInfo.buildCfgId then
                local buildDesign = BuildHelper:GetBuildConstructionCfgByIdAndCoord(buildInfo.buildCfgId, self.gridDetailInfo.coord)
                if buildDesign and buildDesign.build_description then
                    renderData = { txtContent = MessageMgr:FormatMessageByString(buildDesign.build_description) }
                end
            end
        else
            local terrainType = self.gridDetailInfo:GetTerrainType()
            if terrainType ~= CommonConst.TerrainType.None then
                local cfg = BuildHelper:GetBuildTerrainCfg(self.gridDetailInfo.coord, terrainType)
                if cfg and cfg.description then
                    renderData = { txtContent = MessageMgr:FormatMessageByName(cfg.description) }
                end
            end
        end
    end
    if renderData and renderData.txtContent and 0 < #renderData.txtContent then
        local descRender = self.descRenderPool:GetRender()
        descRender:SetData(renderData)
        self:AddToBaseDetail(descRender, self.descRenderPool)
    end
end
MapPopUI["DoDecorateInfo"] = function(self)
    local decorate = UIUtil:GetBuildDecorateMessage(self.gridDetailInfo:GetStructureType())
    if decorate then
        local decorateRender = self.decorateRenderPool:GetRender()
        local renderData = { txtContent = MessageMgr:FormatMessageByName(decorate) }
        decorateRender:SetData(renderData)
        self:AddToBaseDetail(decorateRender, self.decorateRenderPool)
    end
end
MapPopUI["DoAttackRange"] = function(self)
    if self.gridDetailInfo:GetBuildState() == CommonConst.StructureStatus.BUILDING then
        return
    end
    local structureType = self.gridDetailInfo:GetStructureType()
    if structureType == CommonConst.StructureType.ArrowTower or structureType == CommonConst.StructureType.AIArrowTower then
        MapGridMgr:AddAttackRangeColorGrid(0, tonumber(game_config_common_config.arrow_tower_attack_range.content), self.gridDetailInfo.coord)
    else
        if structureType == CommonConst.StructureType.AIStronghold then
            MapGridMgr:AddAttackRangeColorGrid(0, tonumber(ai_config.stronghold_warn_range.content), self.gridDetailInfo.coord)
        else
            if structureType == CommonConst.StructureType.WatchTower then
                if self.gridDetailInfo:GetBuildInfo() then
                    MapGridMgr:AddAttackRangeColorGrid(0, self.gridDetailInfo:GetBuildInfo():GetWarnRange(), self.gridDetailInfo.coord)
                end
            else
                if structureType == CommonConst.StructureType.MedicalClinic then
                    MapGridMgr:AddAttackRangeColorGrid(0, self.gridDetailInfo:GetBuildInfo():GetEffectRange(), self.gridDetailInfo.coord)
                end
            end
        end
    end
end
MapPopUI["DoUnionRoleConstructionEffectRange"] = function(self)
    local type = self.gridDetailInfo:GetStructureType()
    local config = self.gridDetailInfo:GetBuildDesign()
    if BuildHelper:IsUnionProfessionBuild(type) and config and config.buff_range and 0 < config.buff_range then
        MapGridMgr:AddAttackRangeColorGrid(0, config.buff_range, self.gridDetailInfo.coord)
    end
end
MapPopUI["DoWarFortressEffectRange"] = function(self)
    local buildInfo = (self.gridDetailInfo:GetCenterBuildInfoCommon() or self.gridDetailInfo:GetBuildInfo())
    local centerBlockInfo = self.gridDetailInfo:GetCenterBlockInfoCommon()
    local centerCoord = (centerBlockInfo and centerBlockInfo.coord or self.gridDetailInfo.coord)
    MapGridMgr:AddAttackRangeColorGrid(0, buildInfo:GetAOIRange(), centerCoord)
end
MapPopUI["DoShowQingnangHospitalEffectRange"] = function(self)
    local range = tonumber(game_config_talent_config.heal_effect_range.content)
    if 0 < range then
        MapGridMgr:AddAttackRangeColorGrid(0, range, self.gridDetailInfo.coord)
    end
end
MapPopUI["DoTalentEnhanceRender"] = function(self)
    if self.gridDetailInfo then
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        local render = self.talentEnhanceRenderPool:GetRender()
        if buildInfo:GetBuildType() == CommonConst.StructureType.FightJusticeConstruction then
            local _tbl_1 = {}
            _tbl_1.isEnhance = tonumber(BuildHelper:GetConstructionEffect(buildInfo:GetConfigBuildId(), 1, "fightJusticeTroopLimit")) < buildInfo.fightJusticeTroopLimit
            _tbl_1.desc = MessageMgr:FormatMessageByName("Zhenjun_Strong_Desc")
            _tbl_1.tipsCallback = function(transform)
                UIMgr:ShowUI("TipsUI", function(cls)
                    local tipsData = { tipsType = CommonConst.TipsType.CommonInfo, commonInfo = { title = "", desc = MessageMgr:FormatMessageByName("Zhenjun_Strong_Tips") }, tipsDirection = CommonConst.TipsDirection.RightDown }
                    cls:InitTips(tipsData, transform)
                end)
            end
            render:SetData(_tbl_1)
            self:AddToBaseDetail(render, self.talentEnhanceRenderPool)
        else
            if buildInfo:GetBuildType() == CommonConst.StructureType.MedicalLodge then
                local _tbl_2 = {}
                _tbl_2.isEnhance = tonumber(BuildHelper:GetConstructionEffect(buildInfo:GetConfigBuildId(), 1, "embodyTroopOnce")) < buildInfo.embodyTroopOnce
                _tbl_2.desc = MessageMgr:FormatMessageByName("Qingnang_Strong_Desc")
                _tbl_2.tipsCallback = function(transform)
                    UIMgr:ShowUI("TipsUI", function(cls)
                        local tipsData = { tipsType = CommonConst.TipsType.CommonInfo, commonInfo = { title = "", desc = MessageMgr:FormatMessageByName("Qingnang_Strong_Tips") }, tipsDirection = CommonConst.TipsDirection.RightDown }
                        cls:InitTips(tipsData, transform)
                    end)
                end
                render:SetData(_tbl_2)
                self:AddToBaseDetail(render, self.talentEnhanceRenderPool)
            end
        end
    end
end
MapPopUI["DoShowTalentZhenjunRender"] = function(self)
    if self.gridDetailInfo then
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        if buildInfo:GetBuildType() == CommonConst.StructureType.FightJusticeConstruction then
            local render = self.talentBuildInfoRenderPool:GetRender()
            local authTxt = nil
            local name = UIUtil:ExtractAfterBracketText((self.gridDetailInfo:GetLandownerName() or ""))
            if buildInfo.visitAuth == CommonConst.BuildVisitAuth.Union then
                authTxt = MessageMgr:FormatMessageByName("Visit_Permission_Union", { name = name })
            else
                if buildInfo.visitAuth == CommonConst.BuildVisitAuth.Friend then
                    authTxt = MessageMgr:FormatMessageByName("Visit_Permission_Firend", { name = name })
                else
                    if buildInfo.visitAuth == CommonConst.BuildVisitAuth.Brotherhood then
                        authTxt = MessageMgr:FormatMessageByName("Visit_Permission_Brotherhood", { name = name })
                    end
                end
            end
            local visitData = { buildInfo = buildInfo, detailTxt = MessageMgr:FormatMessageByName("MapPopUI_goto_FightJusticeConstruction_history_txt") }
            local _tbl_1 = { txtL1 = MessageMgr:FormatMessageByName("Zhenjun_build_info_txt1"), txtR1 = string.format("%s/%s", buildInfo.leftVisitCnt, BuildHelper:GetConstructionEffect(buildInfo:GetConfigBuildId(), 1, "visitLimit")), txtL2 = MessageMgr:FormatMessageByName("Zhenjun_build_info_txt2"), txtR2 = buildInfo.fightJusticeTroopLimit, txtL3 = authTxt }
            if self.gridDetailInfo:GetRelationType() == CommonConst.RelationType.Own then
                -- [unhandled ISTC A=10 B=0 C=5 D=5]
            else
            end
            _tbl_1.visitData = self.gridDetailInfo:GetRelationType()
            render:SetData(_tbl_1)
            self:AddToTipsDetail(render, self.talentBuildInfoRenderPool)
        end
    end
end
MapPopUI["DoShowTalentQingnangRender"] = function(self)
    if self.gridDetailInfo then
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        if buildInfo:GetBuildType() == CommonConst.StructureType.MedicalLodge then
            local render = self.talentBuildInfoRenderPool:GetRender()
            local authTxt = nil
            local name = UIUtil:ExtractAfterBracketText((self.gridDetailInfo:GetLandownerName() or ""))
            if buildInfo.visitAuth == CommonConst.BuildVisitAuth.Union then
                authTxt = MessageMgr:FormatMessageByName("Visit_Permission_Union", { name = name })
            else
                if buildInfo.visitAuth == CommonConst.BuildVisitAuth.Friend then
                    authTxt = MessageMgr:FormatMessageByName("Visit_Permission_Firend", { name = name })
                else
                    if buildInfo.visitAuth == CommonConst.BuildVisitAuth.Brotherhood then
                        authTxt = MessageMgr:FormatMessageByName("Visit_Permission_Brotherhood", { name = name })
                    end
                end
            end
            local txtR1 = string.format("%s/%s", buildInfo.curHouseTroopNum, tonumber(game_config_talent_config.house_troop_limit.content))
            local visitData = { buildInfo = buildInfo, detailTxt = MessageMgr:FormatMessageByName("MapPopUI_goto_MedicalLodge_history_txt") }
            local _tbl_1 = { txtL1 = MessageMgr:FormatMessageByName("Qingnang_build_info_txt1"), txtR1 = txtR1, txtL2 = MessageMgr:FormatMessageByName("Qingnang_build_info_txt2"), txtR2 = buildInfo.embodyTroopOnce, txtL3 = authTxt }
            if self.gridDetailInfo:GetRelationType() == CommonConst.RelationType.Own then
                -- [unhandled ISTC A=11 B=0 C=5 D=5]
            else
            end
            _tbl_1.visitData = self.gridDetailInfo:GetRelationType()
            render:SetData(_tbl_1)
            self:AddToTipsDetail(render, self.talentBuildInfoRenderPool)
        end
    end
end
MapPopUI["DoShowQingnangStrongRender"] = function(self)
    if self.gridDetailInfo then
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        local render = self.qingnangStrongRenderPool:GetRender()
        if buildInfo:GetBuildType() == CommonConst.StructureType.MedicalLodge then
            local buildCfgId = BuildHelper:GetConstructBuildConfigIdByBuildType(buildInfo:GetBuildType())
            local bufflist = buildInfo:GetBuffMgr():GetActiveBuffList("HEAL_RATE_EXTRA_NUM0")
            local endTime = 0
            for v_9, v_10 in pairs(bufflist) do
                if endTime < v_10.endTime then
                    endTime = v_10.endTime
                end
            end
            render:SetData({ skillName = BuildHelper:GetConstructionName(buildCfgId), remainTime = endTime, desc = MessageMgr:FormatMessageByName("Medical_Reinforcement_Desc", { num = buildInfo:GetHealRate() }) })
            self:AddToTipsDetail(render, self.qingnangStrongRenderPool)
        end
    end
end
MapPopUI["DoSpecialDetailInfo"] = function(self)
    local type = self.gridDetailInfo:GetStructureType()
    if BuildHelper:IsUnionProfessionBuild(type) then
        local design = self.gridDetailInfo:GetBuildDesign()
        local detailRender = self.specialDetailRenderPool:GetRender()
        local renderData = { txt1 = design.name, txt2 = MessageMgr:FormatMessageByName("UnionSpecialType") }
        detailRender:SetData(renderData)
        self:AddToBaseDetail(detailRender, self.specialDetailRenderPool)
    end
end
MapPopUI["DoGridPrompt"] = function(self)
    if not self.gridDetailInfo then
        return
    end
    local render = self.gridPromptRenderPool:GetRender()
    render:SetData({ promptConfigs = self.gridDetailInfo:SearchGridPrompts() })
    self:AddToTipsDetail(render, self.gridPromptRenderPool)
end
MapPopUI["DoSpecialCityDesc"] = function(self)
    local render = self.specialCityDesRenderPool:GetRender()
    if self.gridDetailInfo:IsScorchedEarth() then
        render:SetData({ iconKey = "map_wordpic_tag_ruins2", bgImageKey = "map_bg_city_ruins", titleImage = self:LoadAnyUISprite("map_wordpic_tag_ruins2"), bgImage = self:LoadAnyUISprite("map_bg_city_ruins"), desc = MessageMgr:FormatMessageByName("scorched_earth_ruins_mappop_desc"), tipsTitle = MessageMgr:FormatMessageByName("scorched_earth_title"), tipsDesc = MessageMgr:FormatMessageByName("scorched_earth_desc"), endTime = self.gridDetailInfo:GetScorchedEarthEndTime(), countFormat = MessageMgr:FormatMessageByName("scorched_earth_countdown_fmt"), onCountDownEnd = function()
            self.needUpdateRefreshAll = true
        end })
    else
        if self.gridDetailInfo:IsLuoyangRuins() or self.gridDetailInfo:GetSpecialRuinsCityStyle() ~= nil then
            local buildId = self.gridDetailInfo:GetBuildId()
            if self.gridDetailInfo:GetSpecialRuinsCityStyle() ~= nil then
                local centerBuild = self.gridDetailInfo:GetCenterBuildInfo()
                if centerBuild then
                    buildId = (centerBuild.buildId or buildId)
                end
            end
            local titleImageKey = CommonCfgHelper:GetLuoyangRuinsSpriteKey(buildId)
            local bgImageKey = CommonCfgHelper:GetLuoyangRuinsBgSpriteKey(buildId)
            local style = CommonCfgHelper:GetCityRuinsStyle(buildId)
            local desc = "luoyang_ruins_mappop_desc"
            local tipsTitle = "luoyang_ruins_and_sili_scorchedearth_title"
            local tipsDesc = "luoyang_ruins_and_sili_scorchedearth_desc"
            if style then
                desc = style.desc
                tipsTitle = style.tips_title
                tipsDesc = style.tips_content
            end
            local _tbl_1 = { titleImage = self:LoadAnyUISprite(titleImageKey), iconKey = titleImageKey, bgImageKey = bgImageKey, bgImage = self:LoadAnyUISprite(bgImageKey), desc = MessageMgr:FormatMessageByName(desc), tipsTitle = MessageMgr:FormatMessageByName(tipsTitle), tipsDesc = MessageMgr:FormatMessageByName(tipsDesc), iconKeyColor1 = (style and (style.icon_name_color and style.icon_name_color[1])), iconKeyColor2 = (style and (style.icon_name_color and style.icon_name_color[2])) }
            render:SetData(_tbl_1)
        else
            if self.gridDetailInfo:IsWarTimeLand() then
                local data = { iconKey = "map_grid_tag_wartimeland", bgImageKey = "map_bg_wartimeland", titleImage = self:LoadAnyUISprite("map_grid_tag_wartimeland"), bgImage = self:LoadAnyUISprite("map_bg_wartimeland"), desc = MessageMgr:FormatMessageByName("WarTimeLand_Buff_Desc"), tipsTitle = MessageMgr:FormatMessageByName("WarTimeLand_Buff_Tips_Title"), tipsDesc = MessageMgr:FormatMessageByName("WarTimeLand_Buff_Tips_Content") }
                render:SetData(data)
            else
                render:SetData({ iconKey = "map_wordpic_tag_scorchedearth", bgImageKey = "map_bg_city_scorchedearth", titleImage = self:LoadAnyUISprite("map_wordpic_tag_scorchedearth"), bgImage = self:LoadAnyUISprite("map_bg_city_scorchedearth"), desc = MessageMgr:FormatMessageByName("city_scorchedearth_mappop_desc"), tipsTitle = MessageMgr:FormatMessageByName("luoyang_ruins_and_sili_scorchedearth_title"), tipsDesc = MessageMgr:FormatMessageByName("luoyang_ruins_and_sili_scorchedearth_desc") })
            end
        end
    end
    self:AddToTipsDetail(render, self.specialCityDesRenderPool)
end
MapPopUI["DoWaterRegionDesc"] = function(self)
    local render = self.specialCityDesRenderPool:GetRender()
    local data = { iconKey = "map_tag_maptips_water", bgImageKey = "map_bg_maptips_water", iconKeyColor1 = "#d2f2ff", iconKeyColor2 = "#83d5ff", titleImage = self:LoadAnyUISprite("map_tag_maptips_water"), bgImage = self:LoadAnyUISprite("map_bg_maptips_water"), desc = MessageMgr:FormatMessageByName("water_region_mappop_desc"), tipsTitle = MessageMgr:FormatMessageByName("water_region_rule_title"), tipsDesc = MessageMgr:FormatMessageByName("water_region_rule_desc") }
    render:SetData(data)
    self:AddToTipsDetail(render, self.specialCityDesRenderPool)
end
MapPopUI["DoSpecialCityDescLeft"] = function(self)
    local render = self.specialCityDesRenderPool:GetRender()
    render.uiObj.transform:SetParent(self.ui.detailCityOccupyRTrans, false)
    render.uiObj.transform:SetAsLastSibling()
    if self.gridDetailInfo:IsShowLuoyangInnerCityBuffDesc() then
        local data = { iconKey = "map_city_tag_ddfr", bgImageKey = "map_bg_city_ddfr", titleImage = self:LoadAnyUISprite("map_city_tag_ddfr"), bgImage = self:LoadAnyUISprite("map_bg_city_ddfr"), desc = MessageMgr:FormatMessageByName("luoyang_inner_city_buff_desc"), tipsTitle = MessageMgr:FormatMessageByName("luoyang_inner_city_buff_title"), tipsDesc = MessageMgr:FormatMessageByName("luoyang_inner_city_buff_content") }
        if self.gridDetailInfo:IsCityBurned() then
            data.stateDesc = MessageMgr:FormatMessageByName("luoyang_inner_city_buff_invalid")
        end
        render:SetData(data)
    else
        if self.gridDetailInfo:IsWarTimeLand() then
            local data = { iconKey = "map_grid_tag_wartimeland", bgImageKey = "map_bg_wartimeland", titleImage = self:LoadAnyUISprite("map_grid_tag_wartimeland"), bgImage = self:LoadAnyUISprite("map_bg_wartimeland"), desc = MessageMgr:FormatMessageByName("WarTimeLand_Buff_Desc"), tipsTitle = MessageMgr:FormatMessageByName("WarTimeLand_Buff_Tips_Title"), tipsDesc = MessageMgr:FormatMessageByName("WarTimeLand_Buff_Tips_Content") }
            render:SetData(data)
        else
            render:SetData({ iconKey = "map_wordpic_tag_scorchedearth", bgImageKey = "map_bg_city_scorchedearth", titleImage = self:LoadAnyUISprite("map_wordpic_tag_scorchedearth"), bgImage = self:LoadAnyUISprite("map_bg_city_scorchedearth"), desc = MessageMgr:FormatMessageByName("city_scorchedearth_mappop_desc"), tipsTitle = MessageMgr:FormatMessageByName("luoyang_ruins_and_sili_scorchedearth_title"), tipsDesc = MessageMgr:FormatMessageByName("luoyang_ruins_and_sili_scorchedearth_desc") })
        end
    end
    self:AddToCityOccupyDetail(render, self.specialCityDesRenderPool)
end
MapPopUI["DoDynamicTerrainInfo"] = function(self)
    local center = MapHelper:GetDynamicTerrainCenter(self.gridDetailInfo.coord)
    local centerMarsh = MapHelper:GetDynamicTerrainMarshCenter(self.gridDetailInfo.coord)
    local areaId = MapHelper:GetCustomAreaIdByCoord(self.gridDetailInfo.coord)
    local centerTide = MapHelper:GetDynamicTerrainTideCenter(self.gridDetailInfo.coord)
    if not center and not centerMarsh and areaId == 0 and not centerTide then
        return
    end
    local dyTerrainInfo = nil
    local dyTerrainReason = nil
    if center then
        dyTerrainInfo = ClientProxy:GetDynamicTerrainInfo(center)
        dyTerrainReason = CommonConst.DynamicTerrainReason.WEATHER_ICE
    elseif centerMarsh then
        dyTerrainInfo = ClientProxy:GetDynamicTerrainInfo(centerMarsh)
        dyTerrainReason = CommonConst.DynamicTerrainReason.RIVER_BANK_RIVER_TO_MARSH
    elseif centerTide then
        dyTerrainInfo = ClientProxy:GetDynamicTerrainInfo(centerTide)
        dyTerrainReason = CommonConst.DynamicTerrainReason.TECH_BLOCK_TO_ROCK
    elseif areaId ~= 0 then
        dyTerrainInfo = ClientProxy:GetDynamicTerrainInfo(MapHelper:DynamicTerrainMarshGroundAreaId2CenterCoord(areaId))
        dyTerrainReason = CommonConst.DynamicTerrainReason.FLOOD_THE_SEVEN_ARMIES_BLOCK_TO_MARSH
    end
    local render = self.mapIceInfoRenderPool:GetRender()
    render:SetData(dyTerrainInfo, self.gridDetailInfo.coord, dyTerrainReason)
    self:AddToTipsDetail(render, self.mapIceInfoRenderPool)
end
MapPopUI["DoSimpleDetailInfo"] = function(self)
    local renderData = nil
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    local terrainType = self.gridDetailInfo:GetTerrainType()
    if terrainType == CommonConst.TerrainType.OneWayCenter then
        renderData = self:GetTerrainSimpleDetailInfo(buildInfo, CommonConst.StructureType.UnionFortress, terrainType)
    else
        if terrainType == CommonConst.TerrainType.DarkPassCenter then
            renderData = self:GetTerrainSimpleDetailInfo(buildInfo, CommonConst.StructureType.DarkPass, terrainType)
        else
            if terrainType == CommonConst.TerrainType.RoadBuildCenter or terrainType == CommonConst.TerrainType.RoadBuildBody or terrainType == CommonConst.TerrainType.RoadBuildExit then
                renderData = self:GetTerrainSimpleDetailInfo(buildInfo, CommonConst.StructureType.RoadBuild, terrainType)
            else
                if self.gridDetailInfo:IsConstruction() then
                    renderData = { txt1 = self.gridDetailInfo:GetGridName(), icon = self:LoadAnyUISprite(UIUtil:GetMappopCityIconKey(self.gridDetailInfo:GetStructureType())) }
                else
                    local terrainCfg = army_config_blockType[terrainType]
                    renderData = { txt1 = self.gridDetailInfo:GetGridName(), icon = self:LoadAnyUISprite(terrainCfg.detail_icon) }
                end
            end
        end
    end
    local detailRender = self.detailRenderPool:GetRender()
    renderData.gridDetailInfo = self.gridDetailInfo
    detailRender:SetData(renderData)
    self:AddToBaseDetail(detailRender, self.detailRenderPool)
end
MapPopUI["GetTerrainSimpleDetailInfo"] = function(self, buildInfo, structureType, terrainType)
    if buildInfo and buildInfo.buildCfgId then
        local design = BuildHelper:GetBuildConstructionCfgByIdAndCoord(buildInfo.buildCfgId, self.gridDetailInfo.coord)
        return { txt1 = design.name, icon = self:LoadAnyUISprite(UIUtil:GetMappopCityIconKey(structureType, buildInfo, self.gridDetailInfo:GetCenterBuildInfo())) }
    else
        local cfg = BuildHelper:GetBuildTerrainCfg(self.gridDetailInfo.coord, terrainType)
        local name = nil
        local iconName = nil
        if cfg and cfg.detail_icon then
            iconName = cfg.detail_icon
            name = cfg.name
        else
            iconName = "map_img_onewayfoundation"
            name = MessageMgr:FormatMessageByName("MapGridDetailInfo_grid_name_one_way_center")
        end
        return { txt1 = name, icon = self:LoadAnyUISprite(iconName) }
    end
end
MapPopUI["DoCounterAttack"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    local status_mgr_list = buildInfo.status_mgr_list
    local counterAttackData = self.gridDetailInfo:GetCounterAttackData(status_mgr_list)
    if counterAttackData then
        local render = self.popularRenderPool:GetRender()
        render:SetData(counterAttackData)
        self:AddToBaseDetail(render, self.popularRenderPool)
    end
end
MapPopUI["DoPopularityInfo"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    local status_mgr_list = buildInfo.status_mgr_list
    local popularityData = self.gridDetailInfo:GetPopularityData(status_mgr_list)
    if popularityData then
        local render = self.popularRenderPool:GetRender()
        render:SetData(popularityData)
        self:AddToBaseDetail(render, self.popularRenderPool)
    end
end
MapPopUI["DoPopularityBuff"] = function(self)
    local buffNum = self.gridDetailInfo:GetPopularityBuffNum()
    local render = self.buffRenderPool:GetRender()
    render:SetData({ iconKey = "map_wordpic_mxgf", buffNum = buffNum, buildId = self.gridDetailInfo:GetBuildInfo():GetBuildId() })
    self:AddToBaseDetail(render, self.buffRenderPool)
end
MapPopUI["DoDetailInfo"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    local buildType = self.gridDetailInfo:GetBuildType()
    local centerBuildInfo = self.gridDetailInfo:GetCenterBuildInfo()
    local design = map_structure_map_structure[centerBuildInfo.buildId]
    local iconPath = UIUtil:GetMappopCityIconKey(buildInfo.buildType, buildInfo, centerBuildInfo)
    local renderData = { txt1 = design.name, txtLv = BuildHelper:GetBuildRealLvByType(design.level, design.general_type), buildTitleType = BuildHelper:GetNpcBuildTitle(centerBuildInfo.buildId), icon = self:LoadAnyUISprite(iconPath), buildType = buildInfo.buildType }
    if buildInfo.buildType == CommonConst.StructureType.InnerBuild then
        if buildInfo.inBuildData.designId and 0 < buildInfo.inBuildData.designId then
            renderData = { txt1 = MessageMgr:FormatMessageByName("city_quality_name_" .. buildInfo.buildQuality), txtLv = math.max(buildInfo.buildLv, 1), icon = self:LoadAnyUISprite(UIUtil:GetMappopCityIconKey(buildInfo.buildType)) }
        end
    else
        if buildType == CommonConst.StructureType.CityShipYard then
            renderData.txt1 = buildInfo.buildName
            renderData.txtLv = math.max(buildInfo.buildLv, 1)
        else
            if buildInfo.buildType == CommonConst.StructureType.RichSoil then
                renderData.icon = (buildInfo:CheckInOutputDeclineStatus() and self:LoadAnyUISprite("map_img_rich_soil_destroy") or self:LoadAnyUISprite("map_img_rich_soil"))
            else
                if buildInfo.buildType == CommonConst.StructureType.MilitaryCamp then
                    local unionId = ClientProxy:GetNpcBelongInfo(buildInfo.buildId)
                    if buildInfo:GetMilitaryCampStatus() == CommonConst.MilitaryCampState.ReconstructionDone and (unionId == nil or unionId == 0) then
                        renderData.tag = MessageMgr:FormatMessageByName("military_camp_no_first_occupy")
                    end
                else
                    if buildInfo.buildType == CommonConst.StructureType.CrusadePass and buildInfo:GetCrusadePassState() == CommonConst.CRUSADE_PASS_STATE.BURNING then
                        renderData.icon = self:LoadAnyUISprite(iconPath .. "_burn")
                    end
                end
            end
        end
    end
    local detailRender = self.detailRenderPool:GetRender()
    renderData.gridDetailInfo = self.gridDetailInfo
    detailRender:SetData(renderData)
    self:AddToBaseDetail(detailRender, self.detailRenderPool)
end
MapPopUI["DoManageName"] = function(self)
    local playerRender = self.nameRenderPool:GetRender()
    local renderData = { type = "city", title = MessageMgr:FormatMessageByName("MapFindPathUI_render_data_title_cityOwner"), name = self.gridDetailInfo:GetCityManageName(), landowner = self.gridDetailInfo:GetCityManageId() }
    playerRender:SetData(renderData)
    self:AddToBaseDetail(playerRender, self.nameRenderPool)
end
MapPopUI["DoPlayerName"] = function(self)
    local playerRender = self.nameRenderPool:GetRender()
    local renderData = { type = "player", title = MessageMgr:FormatMessageByName("MapFindPathUI_render_data_title_person"), name = UIUtil:ExtractAfterBracketText((self.gridDetailInfo:GetLandownerName() or "")), landowner = self.gridDetailInfo:GetLandowner() }
    playerRender:SetData(renderData)
    self:AddToBaseDetail(playerRender, self.nameRenderPool)
end
MapPopUI["DoUnionName"] = function(self)
    local unionRender = self.unionNameRenderPool:GetRender()
    local unionName, unionId = self:GetUnionNameAndIdWithColor()
    local renderData = { name = unionName, unionId = unionId }
    if not self.gridDetailInfo:IsShowDetailInfo() then
        -- [jmp goto pc_26]
    else
    end
    renderData.showBackground = self.gridDetailInfo:IsShowDetailInfo()
    unionRender:SetData(renderData)
    self:AddToBaseDetail(unionRender, self.unionNameRenderPool)
    self.splitLineData.hasPreRender = false
end
MapPopUI["DoLockInfo"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    local structureInfo = map_structure_map_structure[buildInfo.buildId]
    if structureInfo then
        local beginReduceTime = BuildHelper:GetSealBeginReduceTime(buildInfo.buildId)
        local lockRender = self.lockRenderPool:GetRender()
        local renderData = { sealNumber = buildInfo.sealNumber, isShowLock = BuildHelper:CheckInSealTime(buildInfo.buildId), lockEndTime = beginReduceTime, cityType = UnionHelper:GetCityType(structureInfo.general_type, structureInfo.level), buildType = structureInfo.general_type }
        lockRender:SetData(renderData)
        self:AddToBaseDetail(lockRender, self.lockRenderPool, true)
    end
end
MapPopUI["DoOneWayLockInfo"] = function(self)
    local openTime = BuildHelper:GetConstructionRegionOpenTime(self.gridDetailInfo.coord, CommonConst.ConstructionId.UnionFortress)
    local lockRender = self.lockRenderPool:GetRender()
    local renderData = { isShowLock = true, sealNumber = 0, lockEndTime = openTime, buildType = CommonConst.StructureType.UnionFortress }
    lockRender:SetData(renderData)
    self:AddToBaseDetail(lockRender, self.lockRenderPool, true)
end
MapPopUI["AddResRender"] = function(self, txt1, txt2, icon, extraIcon)
    local resRender = self.resRenderPool:GetRender()
    local renderData = { txt1 = txt1, txt2 = txt2, icon = icon, extraIcon = extraIcon }
    resRender:SetData(renderData)
    self:AddToBaseDetail(resRender, self.resRenderPool)
end
MapPopUI["DoProtectTime"] = function(self)
    if self.gridDetailInfo:IsInProtectTime() then
        local timeRender = self.timeRenderPool:GetRender()
        local protectEndTime = self.gridDetailInfo:GetProtectTime()
        local thresholdDays = tonumber(game_config_common_config.permanent_protect_display_threshold_days.content)
        local thresholdTime = (TimeHelper:GetOpenServerTimestamp() + (thresholdDays * TimeHelper:GetDaySeconds()))
        local renderData = { title = MessageMgr:FormatMessageByName("MapFindPathUI_render_data_title_mianzhan"), icon = self:LoadAnyUISprite(Util.GetMapPopOtherIconKey("mianzhan")) }
        if thresholdTime <= protectEndTime then
            renderData.staticText = MessageMgr:FormatMessageByName("MapPopUI_permanent_protect")
        else
            renderData.endTime = protectEndTime
        end
        timeRender:SetData(renderData)
        self:AddToBaseDetail(timeRender, self.timeRenderPool)
    end
end
MapPopUI["DoBelongCityWarFreeInfo"] = function(self)
    local title = MessageMgr:FormatMessageByName("MapFindPathUI_render_data_title_mianzhan")
    local desc = MessageMgr:FormatMessageByName("SingleOccupyInfoRender_desc_occupy")
    local icon = self:LoadAnyUISprite(Util.GetMapPopOtherIconKey("mianzhan"))
    self:AddResRender(title, desc, icon)
end
MapPopUI["DoShowTimeCD"] = function(self)
    local structureType = self.gridDetailInfo:GetStructureType()
    if structureType == CommonConst.StructureType.AISingleStronghold then
        local timeRender = self.timeRenderPool:GetRender()
        local skillData = ClientProxy:CheckNGetUnionRenownSkillData(CommonConst.PacifyTribeSkillId.DefensiveAssist)
        local renderData = { title = MessageMgr:FormatMessageByName("time_remain"), endTime = (skillData and skillData.skillUseEndTime or 0), icon = self:LoadAnyUISprite(Util.GetMapPopOtherIconKey("mianzhan")) }
        timeRender:SetData(renderData)
        self:AddToBaseDetail(timeRender, self.timeRenderPool)
    end
end
MapPopUI["DoSteadyInfo"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if not buildInfo then
        return
    end
    if not buildInfo.GetBuffMgr then
        return
    end
    local endTime = 0
    local buffList = buildInfo:GetBuffMgr():GetBuffList()
    local buffCfgId = (tonumber(game_config_battle_config.close_city_buff_cfg_id.content) or 50000150)
    for v_8, v_9 in pairs(buffList) do
        if v_9.cfgId == buffCfgId then
            endTime = v_9.endTime
        end
    end
    if 0 < endTime then
        local steadyRender = self.steadyRenderPool:GetRender()
        local renderData = { endTime = endTime }
        steadyRender:SetData(renderData)
        self:AddToBaseDetail(steadyRender, self.steadyRenderPool)
    end
end
MapPopUI["DoTrickSteadyInfo"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if not buildInfo then
        return
    end
    if not buildInfo.GetBuffMgr then
        return
    end
    local endTime = 0
    local buffList = buildInfo:GetBuffMgr():GetBuffList()
    local buffCfgId = (BuffIdDefine.JNMJYYDLMainCityBuffId or 0)
    for v_8, v_9 in pairs(buffList) do
        if v_9.cfgId == buffCfgId then
            endTime = v_9.endTime
        end
    end
    if 0 < endTime then
        local steadyRender = self.steadyRenderPool:GetRender()
        local renderData = { steadyType = "TrickSteady", endTime = endTime }
        steadyRender:SetData(renderData)
        self:AddToBaseDetail(steadyRender, self.steadyRenderPool)
    end
end
MapPopUI["DoReputationInfo"] = function(self)
    if self.gridDetailInfo then
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        local data = {}
        local regionId = BuildHelper:GetCityBelongCountryRegionID(buildInfo.buildId)
        local buildId = BuildHelper:GetCountySeatBuildIdByCountyRegionId(regionId)
        local unionId = ReputationHelper:GetCityReputationOwner(buildId)
        if unionId and unionId ~= 0 then
            data = { unionId = unionId }
        end
        self.ui.reputationbelongSRender:SetData(data)
        self.ui.detailCityOccupyRTrans.gameObject:SetActive(true)
        self.ui.reputationbelongRTrans.gameObject:SetActive(true)
    end
end
MapPopUI["DoReputationStage"] = function(self)
    if self.gridDetailInfo then
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        if buildInfo then
            if ReputationHelper:HasRepSystem(buildInfo) then
                local stage = buildInfo:CallFuncBySeasonOS(CommonConst.SeasonSystem.Reputation, "GetState")
                if stage then
                    local iconKey = "reputation_stage_" .. stage
                    local endTime, isPause, duration = buildInfo:CallFuncBySeasonOS(CommonConst.SeasonSystem.Reputation, "GetStageEndTime")
                    local timeFmtStr = MessageMgr:FormatMessageByName("MapPopUI_reputation_stage_time")
                    local rightCDFmt = timeFmtStr
                    if isPause then
                        timeFmtStr = timeFmtStr:gsub("{0}", "%%s")
                        rightCDFmt = string.format(timeFmtStr, Util.GetTimeFmtStr(duration))
                    end
                    if not endTime or endTime == 0 then
                        rightCDFmt = ""
                    end
                    local render = self.popularRenderPool:GetRender()
                    local data = { iconKey = iconKey, rightCDFmt = rightCDFmt, rightEndTime = endTime, desc = MessageMgr:FormatMessageByName("MapPopUI_ReputationStageDesc_" .. stage) }
                    render:SetData(data)
                    self:AddToBaseDetail(render, self.popularRenderPool)
                end
            end
        end
    end
end
MapPopUI["DoUnionStrategy"] = function(self)
    if self.gridDetailInfo then
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        local strategyInfo = buildInfo:GetStrategyInfo()
        if strategyInfo and strategyInfo.strategyId and strategyInfo.strategyId ~= 0 and strategyInfo.state == CommonConst.UnionStrategyInBuildState.Effect then
            local cfg = UnionStrategyHelper:GetCfg(strategyInfo.strategyId)
            if cfg then
                local key = (cfg.effect_icon or "effect_strategy_" .. strategyInfo.strategyId)
                local render = self.popularRenderPool:GetRender()
                local data = { iconKey = key, rightCDFmt = MessageMgr:FormatMessageByName("MapPopUI_union_strategy_effect_countdown_fmt"), rightEndTime = strategyInfo.endTime, desc = cfg.effect_desc }
                render:SetData(data)
                self:AddToBaseDetail(render, self.popularRenderPool)
            end
        end
    end
end
MapPopUI["DoDaXingTuMuStrategy"] = function(self)
    if self.gridDetailInfo then
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        local hukou = buildInfo:GetPolicyExtraHukou()
        if hukou and hukou ~= 0 then
            local strategyId = UnionStrategyHelper:GetDaXingTuMuId()
            local cfg = UnionStrategyHelper:GetCfg(strategyId)
            local render = self.popularRenderPool:GetRender()
            local data = { rightEndTime = 0, iconKey = "effect_strategy_" .. strategyId, rightCDFmt = MessageMgr:FormatMessageByName("MapPopUI_union_strategy_hukou_effect_countdown_fmt"), desc = cfg.effect_desc }
            render:SetData(data)
            self:AddToBaseDetail(render, self.popularRenderPool)
        end
    end
end
MapPopUI["DoCrossNpcSteadyInfo"] = function(self)
    local duartion = tonumber(game_config_common_config.bitrh_to_resource_level_protect_duration_time.content)
    local openServerTimeStamp = ClientProxy:GetOpenServerTimestamp()
    local endTime = (TimeHelper:GetNextDayTimestamp(openServerTimeStamp) + duartion)
    local buildInfo = self.gridDetailInfo:GetCenterBuildInfo()
    local buildId = buildInfo.buildId
    local bornStateName = ""
    for i_10 = 1, 2 do
        local gatePos = BuildHelper:GetBuildGateCenter(buildId, CommonConst.TContentType["gate" .. i_10])
        local _, state = MapHelper:GetRegion(MapHelper:GetCoordByInt(gatePos))
        if map_region_map_region[state] and map_region_map_region[state].region_level == CommonConst.StateType.BORN_STATE then
            bornStateName = map_region_map_region[state].name
        end
    end
    local steadyRender = self.steadyRenderPool:GetRender()
    local renderData = { steadyType = "CrossNpcSteady", endTime = endTime, bornStateName = bornStateName }
    steadyRender:SetData(renderData)
    self:AddToBaseDetail(steadyRender, self.steadyRenderPool)
end
MapPopUI["DoNpcSteadyInfo"] = function(self)
    local buildInfo = self.gridDetailInfo:GetCenterBuildInfo()
    if not buildInfo then
        return
    end
    if not buildInfo.GetBuffMgr then
        return
    end
    local endTime = 0
    local buffList = buildInfo:GetBuffMgr():GetBuffList()
    local buffCfgId = (tonumber(game_config_battle_config.close_city_buff_cfg_id.content) or 50000150)
    for v_8, v_9 in pairs(buffList) do
        if v_9.cfgId == buffCfgId then
            endTime = v_9.endTime
        end
    end
    if 0 < endTime then
        local steadyRender = self.steadyNpcRenderPool:GetRender()
        local renderData = { endTime = endTime }
        steadyRender:SetData(renderData)
        self:AddToBaseDetail(steadyRender, self.steadyNpcRenderPool)
    end
end
MapPopUI["DoStrongholdSteadyInfo"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    local statusData = buildInfo:GetStatusOfBuildData(CommonConst.BuildEffectEnum.HOLD_DEFENSIVE)
    if not statusData or statusData.status ~= CommonConst.HOLD_DEFENSIVE.EFFECTING then
        return false
    end
    local endTime = statusData.endTime
    if endTime <= TimeHelper:GetCurTimestamp() then
        return false
    end
    if 0 < endTime then
        local steadyRender = self.steadyNpcRenderPool:GetRender()
        local renderData = { steadyType = "HoldDefensive", endTime = statusData.endTime }
        steadyRender:SetData(renderData)
        self:AddToBaseDetail(steadyRender, self.steadyNpcRenderPool)
    end
end
MapPopUI["DoForageInfo"] = function(self)
    local buildInfo = nil
    if self.gridDetailInfo:IsStructureGate() then
        buildInfo = self.gridDetailInfo:GetCenterBuildInfo()
    else
        buildInfo = self.gridDetailInfo:GetBuildInfo()
    end
    if not buildInfo then
        return
    end
    local buildId = buildInfo.buildId
    local forageNum = 0
    local forageMaxNum = 0
    local forageData = ClientProxy:GetForageBuildForage(buildId)
    if forageData then
        forageNum = BuildHelper:GetForageByServerData(forageData)
        forageMaxNum = forageData.forageLimit
    else
        forageNum = buildInfo:GetForage()
        forageMaxNum = buildInfo:GetForageStoreLimit()
    end
    if forageMaxNum == 0 then
        local maxNum = ClientProxy:GetForageMaxNum(buildInfo)
        if maxNum then
            forageMaxNum = maxNum
        end
    end
    local icon = self:LoadAnyUISprite("map_icon_tips_forage")
    local title = MessageMgr:FormatMessageByName("map_grid_pop_forage")
    local numStr = string.format("%s/%s", Util.MoneyFmtStr(forageNum), Util.MoneyFmtStr(forageMaxNum))
    self:AddResRender(title, numStr, icon)
    if BuildHelper:IsOutDoorStructure(buildId) then
        local speed, hourSpeed = BuildHelper:GetForageProduceSpeed(buildId)
        if 0 < hourSpeed then
            icon = self:LoadAnyUISprite("map_icon_tips_forage")
            title = MessageMgr:FormatMessageByName("map_grid_pop_forage_speed")
            numStr = MessageMgr:FormatMessageByName("map_grid_pop_forage_hour", { produceSpeed = hourSpeed })
            self:AddResRender(title, numStr, icon)
        end
    end
end
MapPopUI["DoPopularInfo"] = function(self)
    local buildInfo = nil
    if self.gridDetailInfo:IsStructureGate() then
        buildInfo = self.gridDetailInfo:GetCenterBuildInfo()
    else
        buildInfo = self.gridDetailInfo:GetBuildInfo()
    end
    if not buildInfo then
        return
    end
    local title = MessageMgr:FormatMessageByName("map_grid_pop_popular")
    local numStr = buildInfo.cityPopular
    self:AddResRender(title, numStr)
end
MapPopUI["DoResList"] = function(self)
    local structureType = self.gridDetailInfo:GetStructureType()
    if structureType == CommonConst.StructureType.None then
        local resName = self.gridDetailInfo.resName
        local resIcon = self:LoadAnyUISpriteByPath(Util.GetMoneyIconPathById(self.gridDetailInfo.resType))
        local produceNum = self.gridDetailInfo.production
        local extraIcon = nil
        local resProduction = MessageMgr:FormatMessageByName("map_grid_pop_res_info", { produceNum = produceNum })
        local changed = MapGridMgr:GetResourceChangedType(self.gridDetailInfo.coord)
        self:AddResRender(resName, resProduction, resIcon, extraIcon)
        return
    end
    if structureType == CommonConst.StructureType.ExploitBlock then
        local resName = self.gridDetailInfo.resName
        local resType, blockLevel, resLevel = self.gridDetailInfo:GetExploitTypeAndLevel()
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        local production = buildInfo:GetRealProduction()
        local resIcon = self:LoadAnyUISpriteByPath(Util.GetMoneyIconPathById(resType))
        local extraIcon = nil
        local showIncrease = buildInfo:GetRealProduction() ~= buildInfo:GetBaseProduction()
        local resProduction = MessageMgr:FormatMessageByName("map_grid_pop_res_info", { produceNum = production })
        self:AddResRender(resName, resProduction, resIcon, extraIcon)
        return
    end
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if buildInfo and buildInfo.buildId then
        local buildId = buildInfo.buildId
        local buildDesign = map_structure_map_structure[buildInfo.buildId]
        if buildDesign and buildDesign.general_type ~= CommonConst.StructureType.NormalFerry then
            local design = BuildHelper:GetNpcCityLevelConfig(buildId)
            local bCityBurned = self.gridDetailInfo:IsCityBurned()
            if design and design.city_resource_output and 0 < design.city_resource_output then
                local resName = MessageMgr:FormatMessageByName("MapPopUI_npcCity_resTitle")
                local resProduction = nil
                if bCityBurned then
                    resProduction = "0"
                else
                    resProduction = MessageMgr:FormatMessageByName("map_grid_pop_res_info", { produceNum = UIUtil:FmtNumWithComma(design.city_resource_output) })
                end
                self:AddResRender(resName, resProduction, self:LoadAnyUISprite("map_icon_tips_zengyi"))
            end
            if self.gridDetailInfo:IsLuoyangRuins() or self.gridDetailInfo:IsNoTransferAndSeatCity() then
                return
            end
            if buildDesign.general_type == CommonConst.StructureType.City then
                local speed = BuildHelper:GetNpcCityResourceAddByAddSeatType(buildId, CommonConst.CityAdditionSeatType.Normal)
                local countCheck = true
                local bCityBurned = self.gridDetailInfo:IsCityBurned()
                if speed and countCheck then
                    local resProduction = nil
                    if bCityBurned then
                        resProduction = "0"
                    else
                        resProduction = MessageMgr:FormatMessageByName("map_grid_pop_res_info", { produceNum = UIUtil:FmtNumWithComma(speed) })
                    end
                    local resName = MessageMgr:FormatMessageByName("MapPopUI_npcCity_settled_resTitle")
                    self:AddResRender(resName, resProduction, self:LoadAnyUISprite("commom_icon_tongmengzengyi"))
                end
            end
        end
    end
end
MapPopUI["DoPeopleInfo"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if buildInfo and buildInfo.buildId then
        local buildId = buildInfo.buildId
        local design = map_structure_map_structure[buildId]
        if design and map_structure_map_structure_level[design.level] then
            local resName = MessageMgr:FormatMessageByName("MapPopUI_npcCity_people_num")
            local seatNum, effectNum = BuildHelper:GetBuildNormalAdditionSeatNum(buildId, ClientProxy)
            local curPlayerNum = UnionCityUtils:GetCityTotalMemberNum(buildId)
            local seatNumTxt = UnionStrategyHelper:GetHuKouPlusTxt(seatNum, effectNum)
            local resNum = string.format("%s/%s", curPlayerNum, seatNumTxt)
            self:AddResRender(resName, resNum, self:LoadAnyUISprite("map_icon_infodot"))
        end
    end
end
MapPopUI["DoTransferInfo"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if buildInfo and buildInfo.transferMaxNum then
        local resName = MessageMgr:FormatMessageByName("MapPopUI_npcCity_transfer_num")
        local resNum = string.format("%s/%s", buildInfo.transferNum, buildInfo.transferMaxNum)
        self:AddResRender(resName, resNum, self:LoadAnyUISprite("map_icon_tips_diaodong"))
    end
end
MapPopUI["DoDarkPassTransferInfo"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if buildInfo and buildInfo.transferMaxNum and ClientProxy:CheckSelfHasUnionAccess("command") then
        local darkPassInfo = ClientProxy:GetDarkPassInfoByCoord(self.gridDetailInfo.coord)
        local render = self.popularRenderPool:GetRender()
        local data = { iconKey = "map_img_poplabel_qixi", rightCDFmt = MessageMgr:FormatMessageByName("MapPopUI_union_dark_pass_effect_countdown_fmt"), rightEndTime = darkPassInfo.endTime }
        render:SetData(data)
        self:AddToBaseDetail(render, self.popularRenderPool)
        local resName = MessageMgr:FormatMessageByName("MapPopUI_npcCity_dark_pass_transfer_num")
        local resNum = string.format("%s/%s", buildInfo.transferNum, buildInfo.transferMaxNum)
        self:AddResRender(resName, resNum, self:LoadAnyUISprite("map_icon_infodot"))
    end
end
MapPopUI["DoShenJiCampInfo"] = function(self)
    local buildDesign = self.gridDetailInfo:GetBuildDesign()
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if buildDesign and buildDesign.construction_effect_value and buildInfo then
        if buildInfo.buildType == CommonConst.StructureType.ShenJiCamp then
            for v_6, v_7 in ipairs(buildDesign.construction_effect_value) do
                if v_7[1] == "transferSpeedUp" or v_7[1] == "conscriptSpeedUp" then
                    local resName = MessageMgr:FormatMessageByName("buildDesc_" .. v_7[1])
                    local resVal = ImpRoleHelper:CalShenJiCampEffectValByLv(v_7[1], buildInfo.effectLv)
                    self:AddResRender(resName, resVal, self:LoadAnyUISprite("map_icon_infodot"))
                end
            end
        end
        if buildInfo.buildType == CommonConst.StructureType.ShenJiCampSeal then
            local transferSpeedUp, conscriptSpeedUp = BuildHelper:GetShenJiCampSealSpeedScale(self.gridDetailInfo:GetLandowner())
            transferSpeedUp = (transferSpeedUp * 100) .. "%"
            conscriptSpeedUp = (conscriptSpeedUp * 100) .. "%"
            self:AddResRender(MessageMgr:FormatMessageByName("buildDesc_transferSpeedUp"), transferSpeedUp, self:LoadAnyUISprite("map_icon_infodot"))
            self:AddResRender(MessageMgr:FormatMessageByName("buildDesc_conscriptSpeedUp"), conscriptSpeedUp, self:LoadAnyUISprite("map_icon_infodot"))
        end
    end
end
MapPopUI["DoMemberIncrease"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if buildInfo and buildInfo.buildId then
        local buildId = GetStructureCenterId(buildInfo.buildId)
        local limit_increase = BuildHelper:GetNpcCityConfigValue(buildId, "union_maxMemberNum")
        if limit_increase and 0 < limit_increase then
            local title = MessageMgr:FormatMessageByName("map_grid_pop_union_limit")
            local icon = self:LoadAnyUISprite(Util.GetMapPopOtherIconKey("memberLimit"))
            self:AddArmyRender(title, "+" .. limit_increase, icon)
        end
    end
end
MapPopUI["DoScoreInfo"] = function(self)
    local centerBuildInfo = self.gridDetailInfo:GetCenterBuildInfo()
    local buildLv = centerBuildInfo:GetBuildLv()
    if buildLv and 0 < buildLv then
        local levelDesign = map_structure_map_structure_level[buildLv]
        if levelDesign then
            local title = MessageMgr:FormatMessageByName("map_grid_pop_score")
            local icon = self:LoadAnyUISprite(Util.GetMapPopOtherIconKey("score"))
            local score = (ClientProxy:GetCityScore(centerBuildInfo.buildId) or 0)
            self:AddArmyRender(title, score .. "", icon)
        end
    end
end
MapPopUI["DoCityQuotaInfo"] = function(self)
    local id = self.gridDetailInfo:GetCenterBuildInfo():GetConfigBuildId()
    local cfg = season_process_city_depend_quota[id]
    if cfg then
        local title = nil
        local icon = nil
        local score = nil
        if cfg.conquer_quota and 0 < cfg.conquer_quota then
            title = MessageMgr:FormatMessageByName("map_grid_pop_conquer_quota")
            icon = self:LoadAnyUISprite(Util.GetMapPopOtherIconKey("score"))
            score = cfg.conquer_quota
            self:AddArmyRender(title, score .. "", icon)
        end
        if cfg.firstgroup_quota and 0 < cfg.firstgroup_quota then
            title = MessageMgr:FormatMessageByName("map_grid_pop_firstgroup_quota")
            icon = self:LoadAnyUISprite(Util.GetMapPopOtherIconKey("score"))
            score = cfg.firstgroup_quota
            self:AddArmyRender(title, score .. "", icon)
        end
    end
end
MapPopUI["DoSiegeCost"] = function(self)
    local buildId, gateBuildId = BuildHelper:GetUnionSiegeCampAttackBuildObjIdClient(self.gridDetailInfo.coord)
    if buildId then
        local dis = ClientProxy:GetNpcShortestDis(buildId)
        local ironBaseNum = 0
        local costList = UIUtil:GetConstructionBuildCost(CommonConst.ConstructionId.UnionSiegeCamp, 1, self.gridDetailInfo.coord)
        for v_9, v_10 in pairs(costList) do
            if v_10[1] == CommonConst.UnionMoney.UnionIron then
                ironBaseNum = v_10[2]
            end
        end
        local txtTitle = MessageMgr:FormatMessageByName("map_grid_pop_siege_base_cost")
        local txtNum = ironBaseNum
        local icon = self:LoadAnyUISpriteByPath(Util.GetMoneyIconPathById(CommonConst.UnionMoney.UnionIron))
        self:AddTipsRender2(txtTitle, txtNum, icon, function()
            UIMgr:ShowUI("UnionCityIronInfoUI", function(uiCls)
                uiCls:SetBuildId(buildId)
            end)
        end)
        if 0 < dis then
            local buildDesign = map_structure_map_structure[buildId]
            local exCostDesign = (map_structure_map_structure_level[buildDesign.level].not_connect_city_cost or 0)
            local exTitle = MessageMgr:FormatMessageByName("map_grid_pop_siege_addition_cost")
            local exNum = exCostDesign .. MessageMgr:FormatMessageByName("common_symbol_mul") .. dis
            local title = MessageMgr:FormatMessageByName("siege_addition_cost_rule_title")
            local taskId = ClientProxy:GetTaskIdByFunction("RPCOnOpenCityNotConnectExtraCost")
            local stageName = global_task_global_task[taskId].name
            local content = MessageMgr:FormatMessageByName("siege_addition_cost_rule_desc", { stageName = stageName })
            self:AddTipsRender2(exTitle, exNum, icon, function()
                UIMgr:ShowUI("CommonRuleUI", function(ui)
                    ui:SetRule(title, content)
                end)
            end)
        end
    end
end
MapPopUI["AddArmyRender"] = function(self, txtTitle, txtNum, icon)
    local resRender = self.armyRenderPool:GetRender()
    local renderData = { txtTitle = txtTitle, txtNum = txtNum, icon = icon }
    resRender:SetData(renderData)
    self:AddToBaseDetail(resRender, self.armyRenderPool)
end
MapPopUI["AddTipsRender"] = function(self, txtTitle, txtNum, icon, callback)
    local resRender = self.tipsRenderPool:GetRender()
    local renderData = { txtTitle = txtTitle, txtNum = txtNum, icon = icon, callback = callback }
    resRender:SetData(renderData)
    self:AddToBaseDetail(resRender, self.tipsRenderPool)
end
MapPopUI["AddTipsRender2"] = function(self, txtTitle, txtNum, icon, callback)
    local resRender = self.tipsRender2Pool:GetRender()
    local renderData = { txtTitle = txtTitle, txtNum = txtNum, icon = icon, callback = callback }
    resRender:SetData(renderData)
    self:AddToBaseDetail(resRender, self.tipsRender2Pool)
end
MapPopUI["AddTipsRender3"] = function(self, title, endTime, icon, callback)
    local resRender = self.tipsRender3Pool:GetRender()
    local renderData = { title = title, endTime = endTime, icon = icon, callback = callback }
    resRender:SetData(renderData)
    self:AddToBaseDetail(resRender, self.tipsRender3Pool)
end
MapPopUI["AddDecorateRender"] = function(self, txtContent)
    local decorateRender = self.decorateRenderPool:GetRender()
    local renderData = { txtContent = txtContent }
    decorateRender:SetData(renderData)
    self:AddToBaseDetail(decorateRender, self.decorateRenderPool)
end
MapPopUI["OnTipsBtnClick"] = function(self)
    UIMgr:ShowUI("EnemyTeamInfoUI", function(uiCls)
        uiCls:SetData(data, self.gridDetailInfo)
        ClientProxy:RPCGetBlockDefender(self.gridDetailInfo.coord)
    end)
    local data = { name = self.gridDetailInfo.gridName, troop = (self.gridDetailInfo.armyNum * self.gridDetailInfo.armyGroup) }
end
MapPopUI["DoAIArmyInfo"] = function(self)
    local coordList = nil
    local buildCfgId = self.gridDetailInfo:GetBuildInfo().buildCfgId
    if self.gridDetailInfo:IsStructure() then
        buildCfgId = self.gridDetailInfo:GetBuildInfo().buildId
        coordList = BuildHelper:GetBuildAllPos(buildCfgId)
    else
        if self.gridDetailInfo:IsConstruction() then
            coordList = MapHelper:GetBuildOccuCoord(self.gridDetailInfo.coord, buildCfgId)
        else
            coordList = { [1] = self.gridDetailInfo.coord }
        end
    end
    local count = 0
    for v_7, v_8 in ipairs(coordList) do
        count = (count + MapMgr:GetCoordAIArmyCount(v_8))
    end
    local cfg = CrusadeWarlordsHelper:GetBuildCfgByBuildIdOrCoord(buildCfgId, self.gridDetailInfo.coord)
    if table.IsEmpty(cfg) then
        LogMgr:error("MapPopUI:DoAIArmyInfo no cfg in ai_crusade_warlords_config for buildId: %s, coord: %s", buildCfgId, self.gridDetailInfo.coord)
        return
    end
    local groupCfg = guard_group[cfg.guard_groupId]
    local armyNum = MapHelper:GetArmyNum(groupCfg.guardId_pool[1])
    local txtTitle = MessageMgr:FormatMessageByName("map_grid_pop_ai_army_info")
    local txtNum = armyNum .. MessageMgr:FormatMessageByName("common_symbol_mul") .. count
    local icon = self:LoadAnyUISprite(Util.GetMapPopOtherIconKey("defense"))
    self:AddTipsRender(txtTitle, txtNum, icon)
end
MapPopUI["DoArmyInfo"] = function(self)
    local structureType = self.gridDetailInfo:GetStructureType()
    local relationType = self.gridDetailInfo:GetRelationType()
    if structureType == CommonConst.StructureType.None and (relationType == CommonConst.RelationType.None or relationType == CommonConst.RelationType.Own) then
        local txtTitle = MessageMgr:FormatMessageByName("map_grid_pop_army_info")
        local txtNum = UIUtil:FmtNumWithComma(self.gridDetailInfo.armyNum) .. MessageMgr:FormatMessageByName("common_symbol_mul") .. self.gridDetailInfo.armyGroup
        local icon = self:LoadAnyUISprite(Util.GetMapPopOtherIconKey("garrison"))
        if relationType == CommonConst.RelationType.None then
            self:AddTipsRender(txtTitle, txtNum, icon, Util.BindSelf(self, self.OnTipsBtnClick))
        else
            self:AddTipsRender(txtTitle, txtNum, icon)
        end
    else
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        if buildInfo and buildInfo.buildType and buildInfo.buildType == CommonConst.StructureType.AvatarCity and 0 < buildInfo.npcGarrisonLevel then
            local txtTitle = MessageMgr:FormatMessageByName("map_grid_pop_army_garrison")
            local troopPool = map_structure_map_structure_level[buildInfo.npcGarrisonLevel].defense_troop_pool
            local armyNum = MapHelper:GetArmyNum(troopPool[1])
            local txtNum = UIUtil:FmtNumWithComma(armyNum) .. MessageMgr:FormatMessageByName("common_symbol_mul") .. buildInfo.npcGarrisonDefRestNum
            local icon = self:LoadAnyUISprite(Util.GetMapPopOtherIconKey("garrison"))
            self:AddTipsRender2(txtTitle, txtNum, icon, function(btnTrans)
                UIMgr:ShowUI("TipsUI", function(cls)
                    local tipsData = { tipsType = CommonConst.TipsType.CommonInfo, commonInfo = { title = "", desc = MessageMgr:FormatMessageByName("CITY_BUILD_PLAYER_ARMY_RULE") }, tipsDirection = CommonConst.TipsDirection.RightDown }
                    cls:InitTips(tipsData, btnTrans)
                end)
            end)
            return
        end
        if self.gridDetailInfo:IsUnionConstruction() then
            if buildInfo:GetBuildStatus() == CommonConst.StructureStatus.BUILDING then
                return
            end
            local constructionCfg = BuildHelper:GetBuildConstructionCfgByIdAndCoord(buildInfo.buildCfgId, buildInfo.coord)
            if not constructionCfg or constructionCfg.garrison_num == 0 or not constructionCfg.guard_groupId then
                return
            end
            local level = buildInfo:GetBuildLv()
            local groupId = (constructionCfg.guard_groupId[level] or constructionCfg.guard_groupId[#constructionCfg.guard_groupId])
            local guardGroup = guard_group[groupId]
            if guardGroup then
                local soldierNum = HeroHelper:GetMaxTroopByGuardId(guardGroup.guardId_pool[1])
                local maxTeamNum = constructionCfg.garrison_num
                local deathTeamNum = (buildInfo.npcGarrisonDefDeathNum or 0)
                local teamNum = (maxTeamNum - deathTeamNum)
                local txtTitle = MessageMgr:FormatMessageByName("map_grid_pop_army_garrison")
                local txtNum = UIUtil:FmtNumWithComma(soldierNum) .. MessageMgr:FormatMessageByName("common_symbol_mul") .. teamNum
                local icon = self:LoadAnyUISprite(Util.GetMapPopOtherIconKey("garrison"))
                self:AddArmyRender(txtTitle, txtNum, icon)
            end
            local defender_guard = constructionCfg.defender_guard
            if defender_guard and 0 < defender_guard then
                local txtTitle = MessageMgr:FormatMessageByName("map_grid_pop_army_defense")
                local txtNum = UIUtil:FmtNumWithComma(MapHelper:GetArmyNum(defender_guard)) .. MessageMgr:FormatMessageByName("common_symbol_mul") .. 1
                local icon = self:LoadAnyUISprite(Util.GetMapPopOtherIconKey("defense"))
                self:AddArmyRender(txtTitle, txtNum, icon)
            end
        end
        if buildInfo and buildInfo:GetBuildType() == CommonConst.StructureType.Haven then
            if buildInfo:GetBuildStatus() == CommonConst.StructureStatus.BUILDING or relationType ~= CommonConst.RelationType.Own then
                return
            end
            local constructionCfg = BuildHelper:GetBuildConstructionCfgByIdAndCoord(buildInfo.buildCfgId, buildInfo.coord)
            if not constructionCfg or not constructionCfg.guard_groupId then
                return
            end
            local guardGroup = guard_group[constructionCfg.guard_groupId[1]]
            if not guardGroup then
                return
            end
            local techId = ClientProxy:GetAISkillResearchTyeIdByEffect("add_garrison_num")
            local techInfo = ClientProxy:GetAIResearchInfoByLevel(techId, ClientProxy:GetAISkillResearchLevel(techId))
            local maxTeamNum = (techInfo and techInfo.special_effect_list[1][2] or 0)
            if maxTeamNum == 0 then
                return
            end
            local soldierNum = HeroHelper:GetMaxTroopByGuardId(guardGroup.guardId_pool[1])
            local deathTeamNum = (buildInfo.npcGarrisonDefDeathNum or 0)
            local teamNum = (maxTeamNum - deathTeamNum)
            local txtTitle = MessageMgr:FormatMessageByName("map_grid_pop_army_garrison")
            local txtNum = UIUtil:FmtNumWithComma(soldierNum) .. MessageMgr:FormatMessageByName("common_symbol_mul") .. teamNum
            local icon = self:LoadAnyUISprite(Util.GetMapPopOtherIconKey("garrison"))
            self:AddArmyRender(txtTitle, txtNum, icon)
        end
        local centerBuildInfo = self.gridDetailInfo:GetCenterBuildInfo()
        if buildInfo and buildInfo.buildId and centerBuildInfo and centerBuildInfo.buildId then
            local structureDesign = map_structure_map_structure[centerBuildInfo.buildId]
            if not structureDesign then
                return
            end
            local deathNum = (buildInfo.npcGarrisonDefDeathNum or 0)
            local defense_troop_pool = BuildHelper:GetNpcCityDefenseTroopPool(centerBuildInfo.buildId, centerBuildInfo)
            local defense_troop_num = (buildInfo.npcDefendTotalNum or 0)
            if defense_troop_pool and 0 < #defense_troop_pool then
                local troopNum = math.max((defense_troop_num - deathNum), 0)
                local txtTitle = MessageMgr:FormatMessageByName("map_grid_pop_army_garrison")
                local txtNum = UIUtil:FmtNumWithComma(MapHelper:GetArmyNum(defense_troop_pool[1])) .. MessageMgr:FormatMessageByName("common_symbol_mul") .. troopNum
                local icon = self:LoadAnyUISprite(Util.GetMapPopOtherIconKey("garrison"))
                self:AddArmyRender(txtTitle, txtNum, icon)
            end
            local defense_default_troop_pool = BuildHelper:GetNpcCityDefenseDefaultTroopPool(centerBuildInfo.buildId)
            if defense_default_troop_pool then
                local txtTitle = MessageMgr:FormatMessageByName("map_grid_pop_army_defense")
                local txtNum = UIUtil:FmtNumWithComma(MapHelper:GetArmyNum(defense_default_troop_pool)) .. MessageMgr:FormatMessageByName("common_symbol_mul") .. 1
                local icon = self:LoadAnyUISprite(Util.GetMapPopOtherIconKey("defense"))
                self:AddArmyRender(txtTitle, txtNum, icon)
            end
            return
        end
        return
    end
end
MapPopUI["DoCityArmyResetTime"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    local icon = self:LoadAnyUISprite(Util.GetMapPopOtherIconKey("defense"))
    local recoverTime = 0
    if buildInfo.lastRecoverTimestamp and buildInfo.lastRecoverTimestamp ~= 0 then
        recoverTime = (buildInfo.lastRecoverTimestamp + Util.GetOneHourSeconds())
    else
        recoverTime = (buildInfo.buildDefenderRctime or 0)
    end
    self:AddTipsRender3(MessageMgr:FormatMessageByName("CITY_BUILD_PLAYER_ARMY_RESET_TITLE"), recoverTime, icon, function(btnTrans)
        local buildType = self.gridDetailInfo:GetBuildType()
        local desc = ""
        if IdIsStructure(buildType) then
            local percent = 30
            local centerBuildInfo = self.gridDetailInfo:GetCenterBuildInfo()
            desc = MessageMgr:FormatMessageByName("CITY_BUILD_PLAYER_ARMY_RESET_RULE", { percent = percent })
        else
            desc = MessageMgr:FormatMessageByName("AI_CAMP_BUILD_PLAYER_ARMY_RESET_RULE")
        end
        UIMgr:ShowUI("TipsUI", function(cls)
            local tipsData = { tipsType = CommonConst.TipsType.CommonInfo, commonInfo = { title = "", desc = desc }, tipsDirection = CommonConst.TipsDirection.RightDown }
            cls:InitTips(tipsData, btnTrans)
        end)
    end)
end
MapPopUI["GetUnionFactionDiweiScoreLimit"] = function(self, dataList, buildId)
    local maxNum = BuildHelper:GetNpcCityMaxDiweiIntegral(buildId)
    if ClientProxy:IsOpenFaction() and not ScenarioSeasonManageHelper:CheckFuncOpenInScenario("period_settle_rank") then
        local sum = 0
        for v_8, v_9 in pairs((dataList or {})) do
            if v_9.campId == ClientProxy:GetFaction() then
                sum = (sum + v_9.integral)
            end
        end
        return math.max(sum, maxNum)
    else
        return maxNum
    end
end
MapPopUI["DoRewardInfo"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if buildInfo and buildInfo.buildId then
        local buildId = buildInfo.buildId
        if self.gridDetailInfo:IsStructureGate() or self.gridDetailInfo:IsStructureInnerBuild() or self.gridDetailInfo:IsCityShipYard() then
            buildId = GetStructureCenterId(buildId)
            buildInfo = self.gridDetailInfo:GetCenterBuildInfo()
        end
        local one_time_resource_reward = {}
        local one_time_money_reward = {}
        if BuildHelper:CheckIsNpcCitySiegeCampDisabled(buildId) and MapGridMgr:GetSingleGateContentType(buildId) ~= nil then
            one_time_resource_reward = (BuildHelper:GetFirstOccupyRewardWithoutSiegeCamp(buildId) or {})
        else
            one_time_resource_reward = (BuildHelper:GetOneTimeResourceReward(buildId) or {})
            one_time_money_reward = (BuildHelper:GetOneTimeMoneyReward(buildId) or {})
        end
        local showFirstReward = self.gridDetailInfo:IsShowFirstReward()
        local renderData = { rewardItems = {}, showTitle = showFirstReward, showRewardList = showFirstReward }
        for v_10, v_11 in pairs(one_time_money_reward) do
            table.insert(renderData.rewardItems, { customCorner = "icon_canyu;icon_paimai", id = v_11[1], count = v_11[2] })
        end
        for v_10, v_11 in pairs(one_time_resource_reward) do
            table.insert(renderData.rewardItems, { id = v_11[1], count = v_11[2] })
        end
        if 0 < #renderData.rewardItems then
            if self.occupyRender == nil then
                local occupyRender = self.occupyRenderPool:GetRender()
                occupyRender:SetData(renderData)
                self:AddToBaseDetail(occupyRender, self.occupyRenderPool)
                self.occupyRender = occupyRender
            else
                self.occupyRender.uiObj.gameObject.transform:SetAsLastSibling()
                self.occupyRender.uiObj.gameObject:SetActive(true)
                if self:CanUpdateRewardRenderData() == true then
                    self.occupyRender:SetData(renderData)
                end
                self:AddToBaseDetail(self.occupyRender, self.occupyRenderPool)
            end
        end
    end
end
MapPopUI["DoDiWeiScore"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if not buildInfo or not buildInfo.buildId then
    else
        local renderData = nil
        if CommonCfgHelper:IsCityLegacyDecorator() or CommonCfgHelper:IsDiWeiScoreShow() then
            local max = self:GetUnionFactionDiweiScoreLimit(buildInfo.diWeiBuildIntegralInfoList, buildInfo.buildId)
            if ClientProxy:GetUnionId() and ClientProxy:GetUnionId() ~= 0 and self.gridDetailInfo:IsStructureCenter() then
                local isDualMeritRegionBuild = self.gridDetailInfo:DualMerit_IsRegionBuild()
                local info = table.Find(buildInfo.diWeiBuildIntegralInfoList, function(data)
                    return data.unionId == ClientProxy:GetUnionId()
                end)
                if ScenarioSeasonManageHelper:CheckFuncOpenInScenario("period_settle_rank") and buildInfo:GetValueBySeasonOS("PeriodSettleRank", "GetPeriodDiWeiBuildIntegralInfoList") then
                    info = table.TableFind(buildInfo:GetValueBySeasonOS("PeriodSettleRank", "GetPeriodDiWeiBuildIntegralInfoList", {}), function(data)
                        return data.unionId == ClientProxy:GetUnionId()
                    end)
                end
                local _tbl_1 = { txtTitle = MessageMgr:FormatMessageByName("MapPopUI_luoyang_ruins_score_txt") }
                if isDualMeritRegionBuild then
                    _tbl_1.txtTitle = MessageMgr:FormatMessageByName("MapPopUI_luoyang_ruins_s17_score_txt")
                end
                local score = (info and info.integral or 0)
                if isDualMeritRegionBuild then
                    local state, round = ClientProxy:DualMeritGetBattleRoundInfo()
                    if state ~= ClientConst.DualMeritBattleState.Battle or ClientProxy:DualMeritGetSideByFaction(ClientProxy:GetFaction()) == DualMeritHelper.DEFEND_SIDE then
                        score = 0
                    end
                end
                _tbl_1.txtNum = score .. "/" .. max
                _tbl_1.txtTipFunc = function(transform)
                    UIMgr:ShowUI("TipsUI", function(cls)
                        local tipsData = { tipsType = CommonConst.TipsType.CityAdditionalPointInfo, commonInfo = { gridDetailInfo = self.gridDetailInfo, faction = ClientProxy:GetFaction() }, tipsDirection = CommonConst.TipsDirection.RightDown }
                        cls:InitTips(tipsData, transform)
                    end)
                end
            end
        else
            local _tbl_2 = {}
            local score = (tonumber(game_config_common_config.luoyang_ruins_fisrt_occupy_point.content) or 0)
            _tbl_2.txtTitle = MessageMgr:FormatMessageByName("luoyang_ruins_score_title")
            _tbl_2.txtNum = score
            _tbl_2.txtTip = MessageMgr:FormatMessageByName("luoyang_ruins_score_tips_desc", { score = score })
        end
        if renderData then
            local render = self.scoreRender2Pool:GetRender()
            render:SetData(renderData)
            self:AddToBaseDetail(render, self.scoreRender2Pool)
        end
        return
    end
end
MapPopUI["CanUpdateRewardRenderData"] = function(self)
    if self.lastRewardInfo.relation == self.gridDetailInfo:GetRelationType() and self.lastRewardInfo.coord == self.gridDetailInfo.coord and self.lastRewardInfo.diWeiBuildIntegralInfoNum == self.gridDetailInfo.diWeiBuildIntegralInfoNum then
    else
        self.lastRewardInfo.relation = self.gridDetailInfo:GetRelationType()
        self.lastRewardInfo.coord = self.gridDetailInfo.coord
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        local info = nil
        if buildInfo and buildInfo.diWeiBuildIntegralInfoList then
            info = table.Find(buildInfo.diWeiBuildIntegralInfoList, function(data)
                return data.unionId == ClientProxy:GetUnionId()
            end)
        end
        self.lastRewardInfo.diWeiBuildIntegralInfoNum = (info and info.integral or 0)
        return true
    end
    return self.lastRewardInfo.relation
end
MapPopUI["RefreshOccupyInfo"] = function(self, data)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if not buildInfo then
        return
    end
    if GetStructureCenterId(buildInfo.buildId) == data.buildId then
        self:SetDetailInfo()
    end
end
MapPopUI["IsSupplyRange"] = function(self)
    local forage = 0
    if self.gridDetailInfo then
        if self.gridDetailInfo:IsStructure() then
            local buildId = self.gridDetailInfo:GetBuildInfo():GetBuildId()
            forage = ForageHelper:GetSingleUnionBuildForageByBuildId(buildId, ClientProxy, ClientProxy.GetUnionBuild)
        else
            forage = ForageHelper:GetCoordUseForageSingleBuildMax(self.gridDetailInfo.coord, ClientProxy, ClientProxy.GetAllUnionNpcBuild, ClientProxy.GetUnionBuild, ClientProxy.GetAllUnionConstructBuild, ClientProxy.GetAllPersonalBuildInfoMap)
        end
    end
    return 0 < forage
end
MapPopUI["GetCurSelectBlockLevel"] = function(self, relationType)
    local level = 0
    if self.gridDetailInfo then
        level = self.gridDetailInfo.resLevel
        if not self.gridDetailInfo:IsGround() or self.gridDetailInfo:IsBuilding() then
            return level, false
        end
        local terrainType = MapHelper:GetTerrainType(self.gridDetailInfo.coordX, self.gridDetailInfo.coordY)
        local curRelationType = self.gridDetailInfo:GetRelationType()
        local isRelation = not relationType or curRelationType == relationType
        if not self.gridDetailInfo:IsBuilding() and isRelation and terrainType ~= CommonConst.TerrainType.Mountain and terrainType ~= CommonConst.TerrainType.River and terrainType ~= CommonConst.TerrainType.CityWall and terrainType ~= CommonConst.TerrainType.CityRoad and terrainType ~= CommonConst.TerrainType.CityBuild and terrainType ~= CommonConst.TerrainType.CityNormal and terrainType ~= CommonConst.TerrainType.CityFoundation then
            return level, true
        end
    end
    return level, false
end
MapPopUI["GetCurSelectGridDetailInfo"] = function(self)
    return self.gridDetailInfo
end
MapPopUI["AddRankRender"] = function(self, rankData)
    if not rankData.firstUnionId or rankData.firstUnionId <= 0 then
        return
    end
    self.ui.rankUnionRenderRTrans.gameObject:SetActive(true)
    local unionName, unionId = self:GetUnionNameAndIdWithColor(rankData.firstUnionId)
    local briefInfo = ClientProxy:GetUnionBriefInfo(unionId)
    local nationTitle = Util.GetUnionNameById((briefInfo and briefInfo.unionNationTitleId or 0))
    local isGVGMode = GVGHelper:IsInGVGMode()
    if nationTitle ~= "" and briefInfo.unionNationColor and briefInfo.unionNationColor ~= 0 then
        self.ui.ImageRTrans.gameObject:SetActive(false)
        self.ui.imgNationRTrans.gameObject:SetActive(true)
        self.ui.imgNationImg.sprite = self:LoadAnyUISpriteByPath(UnionHelper:GetUnionNationSmallFlagPathByIndex(briefInfo.unionNationColor))
        self.ui.txtNationTxt.text = nationTitle
        self.ui.txtNationTxt.color = UnionHelper:GetUnionNationTextColor(briefInfo.unionNationColor)
    elseif isGVGMode then
        local factionId = ClientProxy:GetUnionFaction(unionId)
        self.ui.ImageRTrans.gameObject:SetActive(false)
        self.ui.imgNationRTrans.gameObject:SetActive(true)
        local faction2Img = { [CommonConst.PromotionCamp.GVGLiuBei] = { "map_icon_campwarflag_liu", "#FFDAB0" }, [CommonConst.PromotionCamp.GVGCaoCao] = { "map_icon_campwarflag_cao", "#B3D1FE" } }
        self.ui.imgNationImg.sprite = self:LoadAnyUISprite(faction2Img[factionId][1])
        self.ui.txtNationTxt.text = faction_faction[factionId].title
        self.ui.txtNationTxt.color = UIUtil:ParseColorH(faction2Img[factionId][2])
    else
        self.ui.ImageRTrans.gameObject:SetActive(true)
        self.ui.imgNationRTrans.gameObject:SetActive(false)
        self.ui.txtEventIconTxt.text = Util.GetUnionDefaultTitle()
    end
    self.ui.txtName2Txt.text = unionName
    self:ClearCityOccupyRender()
    local killRender = self.rankTitleRenderPool:GetRender()
    killRender:SetData({ name = MessageMgr:FormatMessageByName("common_killRank") })
    self:AddToCityOccupyDetail(killRender, self.rankTitleRenderPool)
    for i_11 = 1, 3 do
        if rankData.killsRank[i_11] then
            local rankRender = self.rankMemberRenderPool:GetRender()
            local name = rankData.killsRank[i_11].data.name
            local num = rankData.killsRank[i_11].score
            rankRender:SetData({ name = name, num = num })
            self:AddToCityOccupyDetail(rankRender, self.rankMemberRenderPool)
        end
    end
    local defenseRender = self.rankTitleRenderPool:GetRender()
    defenseRender:SetData({ name = MessageMgr:FormatMessageByName("common_attackCityRank") })
    self:AddToCityOccupyDetail(defenseRender, self.rankTitleRenderPool)
    for i_12 = 1, 3 do
        if rankData.defenseHPRank[i_12] then
            local rankRender = self.rankMemberRenderPool:GetRender()
            local name = rankData.defenseHPRank[i_12].data.name
            local num = rankData.defenseHPRank[i_12].score
            rankRender:SetData({ name = name, num = num })
            self:AddToCityOccupyDetail(rankRender, self.rankMemberRenderPool)
        end
    end
    self:RefreshOccupyFold()
end
MapPopUI["SetOccupyFolded"] = function(self, isFolded)
    self.isOccupyFolded = isFolded
    self:RefreshOccupyFold()
    UserData:SetPlayerBool(OccupyExpandUserDataKey, not self.isOccupyFolded)
end
MapPopUI["RefreshOccupyFold"] = function(self)
    self.ui.btnFoldBtn.gameObject:SetActive(not GVGHelper:IsInGVGMode())
    local isExpanded = (not self.isOccupyFolded and not GVGHelper:IsInGVGMode())
    self.ui.panelOccupyFoldRTrans.gameObject:SetActive(isExpanded)
    self.ui.occupyArrowRTrans.localScale = (isExpanded and Vector3(1, 1, 1) or Vector3(1, -1, 1))
end
MapPopUI["DoCityOccupyInfo"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    local buildId = buildInfo.buildId
    if map_structure_map_structure[buildId] then
        local occupyData = ClientProxy:GetCacheOccupyData(buildId)
        if occupyData then
            self:AddRankRender(occupyData)
        else
            ClientProxy:MRPC_worldLand_RPCBuildDetail(buildId)
        end
    end
end
MapPopUI["DoAIArmyDefence"] = function(self)
    self.ui.aiArmyDefenceSRender:SetData({ gridDetailInfo = self.gridDetailInfo })
end
MapPopUI["DoAISpecialEventInfo"] = function(self)
    local _, rageEventCfg = self.gridDetailInfo:IsShowAISpecialEventInfo()
    local _tbl_1 = { type = "AICommonInfo", title = MessageMgr:FormatMessageByName("city_ai_special_event_info_" .. rageEventCfg.ID), desc = MessageMgr:FormatMessageByName("city_ai_special_event_desc_" .. rageEventCfg.ID), endTime = ((ClientProxy:GetRageSpecialEventCDTime(rageEventCfg.ID) or 0) + union_config_rage_event[rageEventCfg.ID].cd), duration = ClientProxy:IsRageSpecialEventDuration(rageEventCfg.ID) }
    self.ui.aiArmyDefenceSRender:SetData(_tbl_1)
end
MapPopUI["DoShowJiuZhouBuffTips"] = function(self)
    local GetScoreBuffEffectInfo = function()
        local buildId = self.gridDetailInfo:GetCenterBuildInfo():GetBuildId()
        local effectDict = ClientProxy:GetSixPartyParliamentScoreBuffEffectList()
        if effectDict[buildId] then
            return { gameplay = MessageMgr:FormatMessageByName("sixparty_parliament_title"), buffName = parliament_sixparty_plans[effectDict[buildId]].name }
        end
        return nil
    end
    local effectInfo = GetScoreBuffEffectInfo()
    local centerBuildInfo = self.gridDetailInfo:GetCenterBuildInfo()
    local buildLv = centerBuildInfo:GetBuildLv()
    if buildLv and 0 < buildLv then
        local levelDesign = map_structure_map_structure_level[buildLv]
        if levelDesign then
            local title = MessageMgr:FormatMessageByName("map_grid_pop_score")
            local icon = self:LoadAnyUISprite(Util.GetMapPopOtherIconKey("score"))
            local score = "<color=#F5D27F>" .. (ClientProxy:GetCityScore(centerBuildInfo.buildId) or 0) .. "</color>"
            self:AddTipsRender2(title, score, icon, function(uiCls)
                UIMgr:ShowUI("TipsUI", function(cls)
                    local _tbl_1 = { title = "" }
                    local tipsData = { tipsType = CommonConst.TipsType.CommonInfo }
                    if effectInfo then
                        -- [unhandled IST A=0 B=0 C=3 D=3]
                    else
                    end
                    _tbl_1.desc = effectInfo
                    tipsData.commonInfo = _tbl_1
                    tipsData.tipsDirection = CommonConst.TipsDirection.RightDown
                    cls:InitTips(tipsData, uiCls)
                end)
            end)
        end
    end
end
MapPopUI["DoCityImprintInfo"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if buildInfo then
        local unionId = (buildInfo.imprintUnionInfo and buildInfo.imprintUnionInfo.unionId or nil)
        local unionName, occupyUnionId = self:GetUnionNameAndIdWithColor(unionId)
        local renderData = { unionName = unionName, unionId = (unionId or occupyUnionId), gridDetailInfo = self.gridDetailInfo }
        self.ui.unionImprintRenderSRender:SetData(renderData)
    end
end
MapPopUI["GetCityLegacyMessageParams"] = function(self, buildInfo)
    local buildDesign = (buildInfo and (buildInfo.buildId and map_structure_map_structure[buildInfo.buildId]))
    local _tbl_1 = {}
    if not buildDesign or buildDesign.per_diwei_integral == nil then
        -- [jmp goto pc_19]
    else
    end
    _tbl_1.hasSongDe = r4
    if not buildDesign or buildDesign.per_red_box_score == nil then
        -- [jmp goto pc_30]
    else
    end
    _tbl_1.hasLongYun = r4
    return _tbl_1
end
MapPopUI["DoCityLegacyInfo"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if buildInfo then
        local messageParams = self:GetCityLegacyMessageParams(buildInfo)
        local unionName, occupyUnionId = self:GetUnionNameAndIdWithColor()
        local renderData = { type = "CityLegacyInfo", tipDesc = "union_city_legacy_rule_desc", unionName = unionName, unionId = occupyUnionId, gridDetailInfo = self.gridDetailInfo, txtContent = MessageMgr:FormatMessageByName("union_imprint_final_state_buff_desc_simple", messageParams), tipsTitle = MessageMgr:FormatMessageByName("union_city_legacy_rule_title", messageParams), tipDescParams = messageParams, txtTitle = MessageMgr:FormatMessageByName("union_imprint_final_state_buff_title", messageParams) }
        self.ui.unionImprintRenderSRender:SetData(renderData)
    end
end
MapPopUI["DoWuhouPointInfo"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if not buildInfo then
        return
    end
    local buildId = buildInfo.buildId
    local renderData = { buildId = buildId, buildInfo = buildInfo, gridDetailInfo = self.gridDetailInfo }
    self.ui.cityMilitaryS16RenderSRender:SetData(renderData)
    self.ui.cityMilitaryS16RenderSRender.uiObj:SetActive(true)
end
MapPopUI["DoUnionTagInfo"] = function(self)
    local coord = self.gridDetailInfo.coord
    local tag = ClientProxy:GetUnionTagByCoord(coord)
    local doTag = function()
        self.showUnionTagId = tag.ID
        local tagRender = self.unionTagNameRenderPool:GetRender()
        tagRender:SetData(tag)
        self:AddToBaseDetail(tagRender, self.unionTagNameRenderPool)
        if 0 < #tag.desc then
            local tagDescRender = self.unionTagDescRenderPool:GetRender()
            tagDescRender:SetData(tag.desc)
            self:AddToBaseDetail(tagDescRender, self.unionTagDescRenderPool)
        end
    end
    if tag then
        doTag()
    else
        tag = ClientProxy:GetUnionTagCoordListByCoord(coord)
        if tag then
            doTag()
        end
    end
end
MapPopUI["OnUnionTagChange"] = function(self, tag)
    if not self.gridDetailInfo or not tag then
        return
    end
    if tag.coord == self.gridDetailInfo.coord or self.showUnionTagId and tag.ID == self.showUnionTagId then
        self:SetDetailInfo()
    end
end
MapPopUI["DoAddLine"] = function(self)
    if self.splitLineData.hasPreRender then
        self.splitLineData.needInsertLine = true
    end
end
MapPopUI["DoTunnelInfo"] = function(self)
    local costIron = 0
    local coord = self.gridDetailInfo.coord
    local costList = UIUtil:GetConstructionBuildCost(CommonConst.ConstructionId.TunnelExit, 0, coord)
    for v_7, v_8 in pairs(costList) do
        if v_8[1] == CommonConst.UnionMoney.UnionIron then
            costIron = v_8[2]
            break
        end
    end
    local txtTitle = MessageMgr:FormatMessageByName("map_grid_pop_siege_base_cost")
    local icon = self:LoadAnyUISpriteByPath(Util.GetMoneyIconPathById(CommonConst.UnionMoney.UnionIron))
    self:AddTipsRender(txtTitle, costIron, icon)
    local txtContent = MessageMgr:FormatMessageByName("terrian_tunnel_teleport_desc")
    local descRender = self.descRenderPool:GetRender()
    local renderData = { txtContent = txtContent }
    descRender:SetData(renderData)
    self:AddToBaseDetail(descRender, self.descRenderPool)
end
MapPopUI["GetUnionNameAndIdWithColor"] = function(self, _unionId)
    local briefInfo = nil
    local name = MessageMgr:FormatMessageByName("MapFindPathUI_render_data_name")
    local unionId = nil
    local relationType = CommonConst.RelationType.None
    if _unionId == nil then
        briefInfo = self.gridDetailInfo:GetUnionBriefInfo()
        relationType = self.gridDetailInfo:GetRelationType()
    else
        unionId = _unionId
        briefInfo = ClientProxy:GetUnionBriefInfo(_unionId)
        relationType = ClientProxy:GetUnionRelation(_unionId)
    end
    if briefInfo then
        name = string.format("[%s]%s", briefInfo.unionShortName, briefInfo.unionName)
        unionId = briefInfo.unionId
    end
    local nationColorIdx = 0
    name = UnionHelper:GetTextColorByRelation(relationType, name, nationColorIdx)
    return name, unionId
end
MapPopUI["DoSupplyEffectNum"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if buildInfo and buildInfo.produceForageMemberCnt and 0 < buildInfo.produceForageMemberCnt then
        local resName = MessageMgr:FormatMessageByName("MapPopUI_supply_effect_num")
        local resNum = string.format("x%s", buildInfo.produceForageMemberCnt)
        local clickCB = function(uiCls)
            UIMgr:ShowUI("TipsUI", function(cls)
                local tipsData = { tipsType = CommonConst.TipsType.CommonInfo, commonInfo = { title = "", desc = MessageMgr:FormatMessageByName("mappopui_supply_effect_detail_tips") }, tipsDirection = CommonConst.TipsDirection.RightDown }
                cls:InitTips(tipsData, uiCls.ui.btnIconBtn.transform)
            end)
        end
        self:AddTipsRender(resName, resNum, self:LoadAnyUISprite("map_icon_infodot"), clickCB)
    end
end
MapPopUI["IsShowNameTipsBtn"] = function(self)
    if not self.gridDetailInfo then
        return false
    end
    if self:IsShowLockBtn() then
        return false
    end
    local structureType = self.gridDetailInfo:GetStructureType()
    local terrainType = self.gridDetailInfo:GetTerrainType()
    if terrainType == CommonConst.TerrainType.CityFoundation then
        return true
    end
    if structureType == CommonConst.StructureType.None then
        local terrainCfg = BuildHelper:GetBuildTerrainCfg(self.gridDetailInfo.coord, terrainType)
        if terrainCfg and terrainCfg.rule_tips_title then
            return true
        end
    end
    if structureType == CommonConst.StructureType.Camp then
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        if buildInfo and buildInfo:GetCampRenovateType() == CommonConst.CampRenovateType.Water then
            return true
        end
    end
    local categoryCfg = map_structure_category[structureType]
    return categoryCfg and categoryCfg.rule_tips_title
end
MapPopUI["IsShowLockBtn"] = function(self)
    if not self.gridDetailInfo then
        return false
    end
    if not self.gridDetailInfo:IsSelfLand() then
        return false
    end
    if ClientProxy:IsSelfResourceOrPavingBlock(self.gridDetailInfo.coord) then
        return true
    end
    local structureType = self.gridDetailInfo:GetStructureType()
    return structureType == CommonConst.StructureType.ExploitBlock
end
MapPopUI["IsProficiencyBuildType"] = function(self, structureType)
    if not structureType then
        return false
    end
    return CommonConst.ProficiencyBuildTypeStart <= structureType and structureType <= CommonConst.ProficiencyBuildTypeEnd
end
MapPopUI["GetNameTipsBtnClickMessage"] = function(self)
    if not self.gridDetailInfo then
        return
    end
    local titleMessage = ""
    local contentMessage = ""
    local structureType = self.gridDetailInfo:GetStructureType()
    local terrainType = self.gridDetailInfo:GetTerrainType()
    if terrainType == CommonConst.TerrainType.CityFoundation then
        if structureType == CommonConst.StructureType.AIStrongholdCamp then
            titleMessage = MessageMgr:FormatMessageByName("ai_camp_rule_tips_title")
            contentMessage = MessageMgr:FormatMessageByName("ai_camp_rule_tips_content")
        else
            local taskId = ClientProxy:GetTaskIdByFunction("RPCOnOpenCityNotConnectExtraCost")
            local stageName = global_task_global_task[taskId].name
            if self.gridDetailInfo:GetBuildCfgId() ~= CommonConst.ConstructionId.OriginUnionSiegeCamp then
                contentMessage = MessageMgr:FormatMessageByName("foundation_rule_tips", { stageName = stageName })
                titleMessage = MessageMgr:FormatMessageByName("foundation_rule_tips_title")
            else
                contentMessage = MessageMgr:FormatMessageByName("original_foundation_rule_tips", { stageName = stageName })
                titleMessage = MessageMgr:FormatMessageByName("original_foundation_rule_tips_title")
            end
        end
    end
    if structureType == CommonConst.StructureType.None then
        local terrainCfg = BuildHelper:GetBuildTerrainCfg(self.gridDetailInfo.coord, terrainType)
        if terrainCfg and terrainCfg.rule_tips_title then
            titleMessage = MessageMgr:FormatMessageByName(terrainCfg.rule_tips_title)
            contentMessage = MessageMgr:FormatMessageByName(terrainCfg.rule_tips_content)
        end
    end
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if buildInfo then
        local decorateCfg = BuildHelper:GetBuildConstructionCfgByIdAndCoord(buildInfo.buildCfgId, self.gridDetailInfo.coord)
        if structureType == CommonConst.StructureType.Camp and buildInfo:GetCampRenovateType() == CommonConst.CampRenovateType.Water then
            titleMessage = MessageMgr:FormatMessageByName("water_camp_rule_tips_title")
            contentMessage = MessageMgr:FormatMessageByName("water_camp_rule_tips_content")
        end
    end
    local categoryCfg = (string.isNilOrEmpty(titleMessage) and (map_structure_category[structureType] and map_structure_category[structureType]))
    categoryCfg = titleMessage
    return categoryCfg, contentMessage
end
MapPopUI["OnBtnNameTipsBtnClick"] = function(self)
    local titleMessage, contentMessage = self:GetNameTipsBtnClickMessage()
    if titleMessage and contentMessage then
        UIMgr:ShowUI("CommonRuleUI", function(ui)
            ui:SetRule(titleMessage, contentMessage)
        end)
    end
end
MapPopUI["OnUnlockedBtnClick"] = function(self)
    if self.gridDetailInfo:IsInAbandonTime() or self.gridDetailInfo:GetBuildState() == CommonConst.StructureStatus.DEMOLITION then
        MessageMgr:ShowMessageByName("land_lock_abandoning_tip")
        return
    end
    local isTerritory = not ClientProxy:IsSelfPavingBlock(self.gridDetailInfo.coord)
    local buildId = self.gridDetailInfo:GetBuildId()
    ClientProxy:SRPC_LockSelfBlock(self.gridDetailInfo.coord, buildId, true, isTerritory)
end
MapPopUI["OnLockedBtnClick"] = function(self)
    local isTerritory = not ClientProxy:IsSelfPavingBlock(self.gridDetailInfo.coord)
    local buildId = self.gridDetailInfo:GetBuildId()
    ClientProxy:SRPC_LockSelfBlock(self.gridDetailInfo.coord, buildId, false, isTerritory)
end
MapPopUI["OnBtnFoldBtnClick"] = function(self)
    self:SetOccupyFolded(not self.isOccupyFolded)
end
MapPopUI["OnUpdateUnionPersonalBuildData"] = function(self, personalBuildInfoList)
    if not self.gridDetailInfo then
        return
    end
    if not personalBuildInfoList or not next(personalBuildInfoList) then
        return
    end
    for v_5, v_6 in pairs(personalBuildInfoList) do
        if v_6.centerCoord == self.gridDetailInfo.coord then
            self.needUpdateRefreshAll = true
        end
    end
end
MapPopUI["OnBtnStrategyTipsBtnClick"] = function(self)
    local buildType = self.gridDetailInfo:GetStructureType()
    if buildType == CommonConst.StructureType.City then
        local buildInfo = self.gridDetailInfo:GetBuildInfo()
        if buildInfo then
            local strategyInfo = buildInfo:GetStrategyInfo()
            if strategyInfo then
                local strategyId = strategyInfo.strategyId
                local desc = UnionHelper:GetStrategyDesc(strategyId)
                UIMgr:ShowUI("TipsUI", function(cls)
                    local tipsData = { tipsType = CommonConst.TipsType.CommonInfo, commonInfo = { title = "", desc = desc } }
                    cls:InitTips(tipsData, self.ui.btnStrategyTipsBtn.transform)
                end)
            end
        end
    end
end
MapPopUI["DoConstructBuffInfo"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    local relationType = self.gridDetailInfo:GetRelationType()
    if buildInfo and buildInfo.buildType == CommonConst.StructureType.UnionFireTower and (relationType == CommonConst.RelationType.OwnUnion or relationType == CommonConst.RelationType.FactionFriend) then
        if buildInfo:GetBuildStatus() == CommonConst.StructureStatus.BUILDING then
            return
        end
        local buffLevel = FactionHelper:GetFiretowerDefendBonus(self.gridDetailInfo.coord)
        if 0 < buffLevel then
            self.ui.constructBuffRTrans.gameObject:SetActive(true)
            local render = self.constructBuffRenderPool:GetRender()
            render:SetData(MessageMgr:FormatMessageByName("hanshi_fire_tower_buff_name"), buffLevel .. "%")
            self:AddToConstructBuff(render, self.constructBuffRenderPool)
        end
    end
    if buildInfo and buildInfo.buildType == CommonConst.StructureType.UnionPaperHorse then
        self.ui.constructBuffRTrans.gameObject:SetActive(true)
        local render = self.constructBuffRenderPool:GetRender()
        local buildUnionId = (buildInfo.paperHorseInfo and buildInfo.paperHorseInfo.createUnionId or 0)
        local name = nil
        if buildUnionId == 0 then
            name = ClientProxy:GetUnionName()
        else
            local info = ClientProxy:GetUnionBriefInfo(buildUnionId)
            name = (info and info.unionName or "")
        end
        render:SetData(MessageMgr:FormatMessageByName("mappopui_paperhorse_builder"), name)
        self:AddToConstructBuff(render, self.constructBuffRenderPool)
        local render = self.constructBuffRenderPool:GetRender()
        render:SetData(MessageMgr:FormatMessageByName("mappopui_paperhorse_hp"), buildInfo.buildHP)
        self:AddToConstructBuff(render, self.constructBuffRenderPool)
        local render = self.constructBuffRenderPool:GetRender()
        local restTimes = (buildInfo.paperHorseInfo and buildInfo.paperHorseInfo.restTimes or 0)
        local maxTimes = tonumber(game_config_common_config.faction_building_union_paper_horse_maxTimes.content)
        render:SetData(MessageMgr:FormatMessageByName("mappopui_paperhorse_usedTimes"), string.format("%s/%s", (maxTimes - restTimes), maxTimes))
        self:AddToConstructBuff(render, self.constructBuffRenderPool)
    end
end
MapPopUI["DoScorchedEarth"] = function(self)
    local talentSkill = ClientProxy:GetTalentSkill(TalentSkillIdDefine.ScorchesDearth)
    local skill = ClientProxy:GetSkillMgr():GetSkillByEffect(SkillEffect.BURN_BLOCK0)
    local leftNum = 0
    if talentSkill then
        leftNum = ClientProxy:GetSkillCanUseAndMaxNum(talentSkill:GetSkillId())
    elseif skill then
        leftNum = skill:RestUseCount()
    end
    if 0 < leftNum then
        UIMgr:ShowUI("MapFindPathUI", function(uiCls)
            uiCls:SetData(CommonConst.FINDPATHCMD.BurnBlock, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_BurnBlock") })
        end)
    else
        MessageMgr:ShowMessageByName("Master_Skill_Recovery_One_Num")
    end
end
MapPopUI["DoArmyFlagRange"] = function(self)
    local range = MapArmyHelper:GetArmyFlagEffectRange()
    local attackRangeMin = range[1]
    local attackRangeMax = range[2]
    MapGridMgr:AddAttackRangeColorGrid(attackRangeMin, attackRangeMax, self.gridDetailInfo.coord)
end
MapPopUI["AddStateTimeRender"] = function(self, titleStr, endTime, formatStr)
    local stateTimeRender = self.stateTimeRenderPool:GetRender()
    local renderData = { titleStr = titleStr, endTime = endTime, formatStr = formatStr }
    stateTimeRender:SetData(renderData)
    self:AddToBaseDetail(stateTimeRender, self.stateTimeRenderPool)
end
MapPopUI["ClearCityOccupyRender"] = function(self)
    for v_4, v_5 in pairs(self.showCityOccupyRender) do
        v_5[2]:RemoveRender(v_5[1])
    end
    self.showCityOccupyRender = {}
end
MapPopUI["DoStealthAmbushRange"] = function(self)
    local range = tonumber(game_config_common_config.military_camp_atealth_ambush_range.content)
    MapGridMgr:AddAttackRangeColorGrid(0, range, self.gridDetailInfo.coord)
end
MapPopUI["DoDualBuildCityInfo"] = function(self)
    local bualInfo = self.gridDetailInfo:GetDualBuildCityInfo()
    if not bualInfo then
    else
        local render = self.buffRenderPool:GetRender()
        local inVaild = not ClientProxy:IsDualProcessCanceled(bualInfo.ID)
        local buffRenderData = { iconKey = "map_wordpic_cxed", tipsCallback = function()
            UIMgr:ShowUI("CommonRuleUI", function(ui)
                ui:SetRule(MessageMgr:FormatMessageByName("dual_building_rule_title"), MessageMgr:FormatMessageByName("dual_building_rule_desc"))
            end)
        end }
        if TimeHelper:GetCurTimestamp() < bualInfo.start_time and inVaild then
            buffRenderData.endTime = bualInfo.start_time
            buffRenderData.timeFmt = "<color=#E5E5E5>" .. MessageMgr:FormatMessageByName("open_after_seal_reduce_text") .. "</color>"
            buffRenderData.cdType = CS.NSLGame.UI.CountType.TimeInterval_2
        else
            if TimeHelper:GetCurTimestamp() < bualInfo.end_time and inVaild then
                buffRenderData.endTime = bualInfo.end_time
                buffRenderData.timeFmt = "<color=#E5E5E5>" .. MessageMgr:FormatMessageByName("activity_countdown_tips1") .. "</color>"
                buffRenderData.cdType = CS.NSLGame.UI.CountType.TimeInterval_2
            else
                local showInvaild = false
                local buildInfo = self.gridDetailInfo:GetBuildInfo()
                if (buildInfo or not buildInfo.seasonOS or not buildInfo.seasonOS.DualBuild or buildInfo.seasonOS.DualBuild.dualBuildState ~= CommonConst.DualBuildState.OVER) and not inVaild then
                    showInvaild = true
                end
                if showInvaild then
                    buffRenderData.text = "<color=#999999>" .. MessageMgr:FormatMessageByName("nation_meeting_plan_invalid") .. "</color>"
                else
                    buffRenderData.text = "<color=#E5E5E5>" .. MessageMgr:FormatMessageByName("ArenaMainFlowUI_match_end") .. "</color>"
                end
            end
        end
        render:SetData(buffRenderData)
        self:AddToBaseDetail(render, self.buffRenderPool)
        if TimeHelper:GetCurTimestamp() < bualInfo.end_time and inVaild then
            local positionRender = self.positionDetailRenderPool:GetRender()
            local renderData = {}
            if self.gridDetailInfo:IsStructure() then
                local buildId = bualInfo.destination_city_foundation[1]
                renderData.name = MessageMgr:FormatMessageByName("dual_city_name_text", { name = map_structure_map_structure[buildId].name })
                renderData.coord = bualInfo.destination_city_foundation[2]
            else
                local buildId = bualInfo.source_city
                renderData.name = MessageMgr:FormatMessageByName("dual_foundation_name_text", { name = map_structure_map_structure[buildId].name, isFerry = MapHelper:IsCrossingOrFerryCity(buildId) })
                renderData.coord = BuildHelper:GetBuildCenterPos(buildId)
                local belongUnionInfo = ClientProxy:GetDualBuildBelongUnionInfo(bualInfo.ID)
                if belongUnionInfo then
                    local relationType = ClientProxy:GetUnionRelation(belongUnionInfo.unionId)
                    local relation2Color = { [CommonConst.RelationType.OwnUnion] = "#6bc4ff", [CommonConst.RelationType.FactionFriend] = "#93b5e5" }
                    renderData.name = string.format("<color=%s>%s</color>", (relation2Color[relationType] or "#ff6759"), renderData.name)
                    if not ClientProxy:IsNation(belongUnionInfo.unionId) then
                        renderData.infoText = MessageMgr:FormatMessageByName("city_belong_union_is_not_nation")
                    end
                end
            end
            positionRender:SetData(renderData)
            self:AddToBaseDetail(positionRender, self.positionDetailRenderPool)
        end
        return
    end
end
MapPopUI["DoCampwarCityBuffInfo"] = function(self)
    local cityId = MapHelper:GetCityId(self.gridDetailInfo.coordX, self.gridDetailInfo.coordY)
    local cityCfg = MapHelper:GetCityCfgInfo(cityId)
    if not cityCfg then
        return
    end
    local cityBuffCfg = ClientProxy:GetGVGCityBuffCfgByCityId(cityId)
    if cityBuffCfg then
        local cityBuffRender = self.campWarCityBuffRenderPool:GetRender()
        local renderData = { desc = cityBuffCfg.effect_desc, leftIcon = self:LoadAnyUISprite(GVGHelper:GetCityBuffLeftIconSpriteName(cityId)), showEffect = ClientProxy:GetUnionNpcBuild(cityId) }
        cityBuffRender:SetData(renderData)
        self:AddToBaseDetail(cityBuffRender, self.campWarCityBuffRenderPool)
    end
end
MapPopUI["DoCampwarCityDesInfo"] = function(self)
    local render = self.campWarCityDesRenderPool:GetRender()
    render:SetData({ content = MessageMgr:FormatMessageByName("MapPopUI_gvg_campwar_city_des") })
    self:AddToTipsDetail(render, self.campWarCityDesRenderPool)
end
MapPopUI["DoCampWarFoodEscortInfo"] = function(self)
    local eventCmd = self.gridDetailInfo:GetGamePlayEventCmd(CommonConst.GameEventCMD.FoodEscortTask)
    if eventCmd then
        local endTime = eventCmd:GetNextStatusTs()
        if eventCmd and TimeHelper:GetCurTimestamp() < endTime then
            self.ui.CampWarGrainRenderSRender.uiObj:SetActive(true)
            local renderData = { status = eventCmd:GetStatus(), toBuildId = eventCmd:GetToBuildId(), endTime = endTime, roundId = eventCmd:GetRound(), desc = MessageMgr:FormatMessageByName("MapPopUI_food_escort_info_desc") }
            self.ui.CampWarGrainRenderSRender:SetData(renderData)
        else
            self.ui.CampWarGrainRenderSRender.uiObj:SetActive(false)
        end
    else
        self.ui.CampWarGrainRenderSRender.uiObj:SetActive(true)
        local renderData = { bDefault = true, desc = MessageMgr:FormatMessageByName("MapPopUI_food_escort_info_desc") }
        self.ui.CampWarGrainRenderSRender:SetData(renderData)
    end
end
MapPopUI["DoCampWarCityGVGScore"] = function(self)
    local centerBuildInfo = self.gridDetailInfo:GetCenterBuildInfo()
    local buildLv = centerBuildInfo:GetBuildLv()
    if buildLv and 0 < buildLv then
        local levelDesign = map_structure_map_structure_level[buildLv]
        if levelDesign then
            local scoreName = MessageMgr:FormatMessageByName("MapPopUI_gvg_first_occupy_score")
            local scoreNum = (levelDesign.gvg_first_occupy_score or 0)
            self:AddTipsRender(scoreName, scoreNum, self:LoadAnyUISprite("map_icon_tips_jifen"))
            local OccupyScoreName = MessageMgr:FormatMessageByName("MapPopUI_gvg_continued_score_per_minute")
            local _tbl_1 = {}
            _tbl_1.rate = (levelDesign.gvg_continued_score_per_minute or 0)
            local OccupyScoreNum = MessageMgr:FormatMessageByName("MapPopUI_gvg_continued_score_per_minute_desc", _tbl_1)
            local clickCB = function(uiCls)
                UIMgr:ShowUI("TipsUI", function(cls)
                    local tipsData = { tipsType = CommonConst.TipsType.CommonInfo, commonInfo = { title = "", desc = MessageMgr:FormatMessageByName("MapPopUI_gvg_continued_score_per_detail_tips") }, tipsDirection = CommonConst.TipsDirection.RightDown }
                    cls:InitTips(tipsData, uiCls.ui.btnIconBtn.transform)
                end)
            end
            self:AddTipsRender(OccupyScoreName, OccupyScoreNum, self:LoadAnyUISprite("map_icon_tips_jifen"), clickCB)
        end
    end
end
MapPopUI["DoWheatFieldInfo"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    local cfg = buildInfo:GetConstructionConfig()
    local levelName = MessageMgr:FormatMessageByName("common_level_name")
    local level = buildInfo:GetLevel()
    local starIcon = self:LoadAnyUISprite("map_icon_level")
    local openLevelInfoCB = function()
        UIMgr:ShowUI("BuildLvInfoWndUI", function(cls)
            cls:SetData(buildInfo:GetConfigBuildId())
        end)
    end
    self:AddTipsRender(levelName, level, starIcon, openLevelInfoCB)
    if self.gridDetailInfo:GetUnionId() == ClientProxy:GetUnionId() then
        if buildInfo.lastUpgradeTs and 0 < buildInfo.lastUpgradeTs then
            self:DoAddLine()
            local timeRender = self.timeRenderPool:GetRender()
            local extraInfo = table.KVListToMap(cfg.customization_param)
            local nextUpgradeTs = (buildInfo.lastUpgradeTs + extraInfo.upgradeSec)
            local renderData = { title = MessageMgr:FormatMessageByName("wheat_field_next_level_up_time"), endTime = nextUpgradeTs, icon = starIcon }
            timeRender:SetData(renderData)
            self:AddToBaseDetail(timeRender, self.timeRenderPool)
        end
        if 1 < level then
            self:DoAddLine()
            local icon = self:LoadAnyUISprite("common_icon_tongmengzengyi")
            local forage = Util.AchievementFmtStr(buildInfo:GetCurForage(), true)
            local forageName = MessageMgr:FormatMessageByName("wheat_field_havest_forage")
            self:AddTipsRender(forageName, forage, icon)
        end
    end
end
MapPopUI["DoKeyCityInfo"] = function(self)
    local gridDetailInfo = self.gridDetailInfo
    local render = self.ui.fatherCityOccupyRenderSRender
    if not render then
        return
    end
    local unionName, unionId = self:GetUnionNameAndIdWithColor()
    local followCityIdList = CityRelationOccupyHelper:GetFollowCityIdListByKeyBuildId(gridDetailInfo:GetBuildId())
    local followCities = {}
    if followCityIdList then
        for v_10, v_11 in ipairs(followCityIdList) do
            if MAX_KEY_CITY_FOLLOW_CITY_DISPLAY_COUNT < v_10 then
                break
            end
            local design = map_structure_map_structure[v_11]
            if design then
                table.insert(followCities, { name = design.name, coord = BuildHelper:GetBuildCenterPos(v_11) })
            end
        end
    end
    local unlockTaskId = CityRelationOccupyHelper:GetCityRelationOccupyStartTaskId()
    local renderData = { isKeyCity = true, currentOwnerName = unionName, currentOwnerUnionId = unionId, followCities = followCities, unlockTaskId = unlockTaskId, isUnlockTaskReached = CityRelationOccupyHelper:CheckCityRelationOccupyStartTaskReached() }
    if 0 >= (unionId or 0) or not MessageMgr:FormatMessageByName("KeyBelongCity_MapPopKeyCityOccuy") then
    end
    renderData.stateText = (unionId or 0)
    render.uiObj:SetActive(true)
    render:SetData(renderData)
end
MapPopUI["DoDualMeritOccupyInfo"] = function(self)
    if not self.cityS17OccupyRenderPool then
        return
    end
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if not buildInfo then
        return
    end
    local buildId = buildInfo.buildId
    local zoneCfg = DualMeritHelper:GetZoneByCityId(buildId)
    if not zoneCfg then
        return
    end
    local render = self.cityS17OccupyRenderPool:GetRender()
    render:SetData({ buildId = buildId, groupCfg = zoneCfg, zoneId = zoneCfg.id, gridDetailInfo = self.gridDetailInfo })
    self:AddToCityOccupyDetail(render, self.cityS17OccupyRenderPool)
end
MapPopUI["DoBelongCityInfo"] = function(self)
    local gridDetailInfo = self.gridDetailInfo
    local render = self.ui.fatherCityOccupyRenderSRender
    if not render then
        return
    end
    local isChanging = gridDetailInfo:IsChangingOwnership()
    local keyCityInfo = gridDetailInfo:GetKeyCityForBelongCity()
    local renderData = {}
    if isChanging then
        renderData.isBelongCityChanging = true
        renderData.endTime = gridDetailInfo:GetOwnershipChangeEndTime()
        local targetUnionInfo = gridDetailInfo:GetOwnershipChangeTargetUnion()
        local targetUnionName = (targetUnionInfo and targetUnionInfo.unionName or MessageMgr:FormatMessageByName("MapFindPathUI_render_data_name"))
        local relation = (targetUnionInfo and ClientProxy:GetUnionRelation(targetUnionInfo.unionId, 0) or CommonConst.RelationType.None)
        renderData.targetUnionName = UnionHelper:GetTextColorByRelation(relation, targetUnionName)
        renderData.keyCityName = (keyCityInfo and keyCityInfo.name or "???")
        renderData.keyCityCoord = (keyCityInfo and keyCityInfo.coord or 0)
        renderData.stateText = MessageMgr:FormatMessageByName("KeyBelongCity_OwnershipChangingHUD")
    else
        renderData.isBelongCityStable = true
        local unionName, unionId = self:GetUnionNameAndIdWithColor()
        renderData.currentOwnerName = unionName
        renderData.currentOwnerUnionId = unionId
        renderData.keyCityName = (keyCityInfo and keyCityInfo.name or "???")
        renderData.keyCityCoord = (keyCityInfo and keyCityInfo.coord or 0)
        renderData.unlockTaskId = CityRelationOccupyHelper:GetCityRelationOccupyStartTaskId()
        renderData.isUnlockTaskReached = CityRelationOccupyHelper:CheckCityRelationOccupyStartTaskReached()
        if 0 >= (unionId or 0) or not MessageMgr:FormatMessageByName("KeyBelongCity_BelongOwnershipChanged") then
        end
        renderData.stateText = (unionId or 0)
    end
    render.uiObj:SetActive(true)
    render:SetData(renderData)
end
MapPopUI["DoExpandTerritoryInfo"] = function(self)
    self:AddRuleStrategyRender1()
end
MapPopUI["AddRuleStrategyRender1"] = function(self)
    local render = self.ruleStrategyRenderPool:GetRender()
    local renderData = { resType = self.gridDetailInfo.resType, changingResType = MapGridMgr:GetResourceChangingType(self.gridDetailInfo.coord) }
    render:SetData(renderData)
    self:AddToBaseDetail(render, self.ruleStrategyRenderPool)
end
MapPopUI["DoBelongCitySiegeCampLockedInfo"] = function(self)
    local descRender = self.descRenderPool:GetRender()
    local renderData = { txtContent = MessageMgr:FormatMessageByName("areachoose_siegecamp_locked_pop") }
    descRender:SetData(renderData)
    self:AddToBaseDetail(descRender, self.descRenderPool)
end
MapPopUI["DoCampRenovatedWaterInfo"] = function(self)
    local descRender = self.descRenderPool:GetRender()
    local renderData = { txtContent = MessageMgr:FormatMessageByName("MapPopUI_camp_renovated_water_desc") }
    descRender:SetData(renderData)
    self:AddToBaseDetail(descRender, self.descRenderPool)
end
MapPopUI["DoCityBurningState"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    local statusData = buildInfo:GetStatusOfBuildData(CommonConst.BuildEffectEnum.luoyangBurning)
    local data = { iconKey = "map_img_popular_cityburn", onClickBtnRuleCB = function()
        UIMgr:ShowUI("CommonRuleUI", function(ui)
            ui:SetRule(MessageMgr:FormatMessageByName("luoyang_ruins_burning_rule_title"), MessageMgr:FormatMessageByName("luoyang_ruins_burning_rule_desc"))
        end)
    end }
    if statusData and statusData.status == CommonConst.luoyangBurning.burning then
        data.rightEndTime = statusData.endTime
        data.rightCDFmt = MessageMgr:FormatMessageByName("MapPopUI_city_burning_time_fmt")
        data.desc = MessageMgr:FormatMessageByName("MapPopUI_city_burning_desc")
    elseif statusData and statusData.status == CommonConst.luoyangBurning.burned then
        data.rightEndTime = 0
        data.rightCDFmt = MessageMgr:FormatMessageByName("MapPopUI_city_burned")
    end
    local render = self.popularRenderPool:GetRender()
    render:SetData(data)
    self:AddToBaseDetail(render, self.popularRenderPool)
end
MapPopUI["DoCityDevInfo"] = function(self)
    local centerBuildInfo = self.gridDetailInfo:GetCenterBuildInfo()
    if not centerBuildInfo then
    else
        local level = (centerBuildInfo and (centerBuildInfo.seasonOS and (centerBuildInfo.seasonOS.DevelopLevel and centerBuildInfo.seasonOS.DevelopLevel.developLevel)))
        local name = ""
        local clickCB = nil
        if level and 0 < level then
            name = (develop_level_level[level] and develop_level_level[level].name or "")
        else
            name = MessageMgr:FormatMessageByName("common_not_yet")
        end
        if centerBuildInfo.buildId then
            local unionNpcBuild = ClientProxy:GetUnionNpcBuild(centerBuildInfo.buildId)
            if unionNpcBuild then
                clickCB = function()
                    UIMgr:ShowUI("UnionCityManageUI", function(uiObj)
                        uiObj:SetDefaultCity(centerBuildInfo.buildId, CommonConst.UnionCityManageTab.Develop)
                    end)
                    self:Hide()
                end
            else
                clickCB = function()
                    UIMgr:ShowUI("UnionCityDevPreviewWndUI", function(uiObj)
                        uiObj:SetCityBuildId(centerBuildInfo.buildId)
                    end)
                end
            end
            self:AddTipsRender(MessageMgr:FormatMessageByName("MapPopUI_cityDev_tipsRender_title"), name, self:LoadAnyUISprite("map_icon_star"), clickCB)
        end
        return
    end
end
MapPopUI["DoAIHostingInfo"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if buildInfo and buildInfo.GetMaxHostingArmyNum and 0 < buildInfo:GetMaxHostingArmyNum() then
        local resName = MessageMgr:FormatMessageByName("MapPopUI_ai_hosting_info_name")
        local resNum = string.format("%s/%s", buildInfo:GetHostingArmyNum(), buildInfo:GetMaxHostingArmyNum())
        self:AddResRender(resName, resNum, self:LoadAnyUISprite("map_icon_infodot"))
    end
end
MapPopUI["DoAIHosting"] = function(self)
    if self.gridDetailInfo then
        if ClientProxy:GetBuffMgr():GetEffect(Effect.FREE_FROM_WAR) then
            MessageMgr:ShowErrorCode(ErrCode.ERR_ENTRUST_IN_FREE_WAR)
            return
        end
        if UnionStrategyHelper:IsCmdBanedCheckAndShowError(self.gridDetailInfo, CommonConst.ClientArmyCmdType.AIHosting) then
            return
        end
        if ClientProxy:HasArmyTeam() then
            UIMgr:ShowUI("MapFindPathUI", function(uiCls)
                uiCls:SetData(CommonConst.FINDPATHCMD.AIHosting, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_ai_hosting") })
            end)
        else
            Util.AutoShowTeamInfo(CommonConst.SkillUsage.Normal)
        end
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["DoAIHostingMemberManage"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if buildInfo then
        UIMgr:ShowUI("BuildingTeamManageWndUI", function(cls)
            cls:SetData(self.gridDetailInfo)
        end)
    end
end
MapPopUI["DoNewStrongholdInfo"] = function(self)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if buildInfo then
        local buildId = buildInfo:GetBuildId()
        local strongholdInfo = ClientProxy:GetUnionStrongholdInfo(buildId)
        if strongholdInfo then
            local techLevel = (strongholdInfo.developLevel or 0)
            local levelName = MessageMgr:FormatMessageByName(DevelopLevelHelper:GetStrongholdLevelName(techLevel))
            self:AddResRender(MessageMgr:FormatMessageByName("MapPopUI_stronghold_tech_level_name_title"), levelName, self:LoadAnyUISprite("map_icon_star"))
            local cfg = DevelopLevelHelper:GetStrongholdDirCfg(strongholdInfo.developDirection)
            if cfg then
                self:AddResRender(MessageMgr:FormatMessageByName("MapPopUI_stronghold_tech_direction_name_title"), cfg.name, self:LoadAnyUISprite("map_icon_infodot"))
            end
        end
    end
end
MapPopUI["DoSingleMainCityFoundationInfo"] = function(self)
    local txtTitle = MessageMgr:FormatMessageByName("MapPopUI_new_stronghold_single_main_city_foundation_info_title")
    local txtNum, maxNum = UnionCityHelper:GetSingleMainCityFoundationUseNum(self.gridDetailInfo:GetBuildInfo())
    local resNum = string.format("%s/%s", txtNum, maxNum)
    self:AddResRender(txtTitle, resNum, self:LoadAnyUISprite("map_icon_infodot"))
end
MapPopUI["DoStartSurpriseAttack"] = function(self)
    local nowTime = TimeHelper:GetCurTimestamp()
    local hour = TimeHelper:GetCurHour(nowTime)
    local range = map_structure_const.union_surprise_attack_time_range.array
    if nowTime < ClientProxy:GetDarkPassSurpriseAttackCDEndTime() then
        MessageMgr:ShowMessageByName("mappopui_surprise_attack_cd_tip", { time = Util.GetTimeIntervalFmtEx((ClientProxy:GetDarkPassSurpriseAttackCDEndTime() - nowTime), 2) })
    else
        if hour < range[1][1] or range[1][2] <= hour then
            MessageMgr:ShowMessageByName("mappopui_surprise_attack_time_out_of_range_tip")
            return
        end
        MessageMgr:ShowMessageBox(MessageMgr:FormatMessageByName("MessageBox_surprise_attack_tips"), MessageMgr:FormatMessageByName("MessageBox_surprise_attack_tips_2"), function()
            ClientProxy:RPCUnionSurpriseAttackActivate(self.gridDetailInfo.coord)
        end, function() end)
        return
    end
end
MapPopUI["DoSurpriseAttack"] = function(self)
    if self.gridDetailInfo then
        if UnionStrategyHelper:IsCmdBanedCheckAndShowError(self.gridDetailInfo, CommonConst.ClientArmyCmdType.Transfer) then
            return
        end
        if ClientProxy:HasArmyTeam() then
            UIMgr:ShowUI("MapFindPathUI", function(uiCls)
                uiCls:SetData(CommonConst.FINDPATHCMD.DarkPassSurpriseAttack, { gridDetailInfo = self.gridDetailInfo, cmdName = MessageMgr:FormatMessageByName("MapFindPathUI_cmdName_dark_pass_surprise_attack") })
            end)
        else
            Util.AutoShowTeamInfo(CommonConst.SkillUsage.Normal)
        end
        UIMgr:HideUI("MapPopUI")
    end
end
MapPopUI["DoWaterMilitaryCampRuinInfo"] = function(self)
    local render = self.popularRenderPool:GetRender()
    local data = { iconKey = "map_img_popular_sunhui", info1 = MessageMgr:FormatMessageByName("MapPopUI_water_military_camp_ruin_desc_1") }
    render:SetData(data)
    self:AddToBaseDetail(render, self.popularRenderPool)
end
MapPopUI["DoWaterMilitaryCampRemould"] = function(self)
    local unionIconNum = UIUtil:GetPropNumById(CommonConst.UnionMoney.UnionIron)
    local cost = BuildHelper:GetWaterMilitaryCampOperateCost(CommonConst.WaterMilitaryCampOperateType.ReBuild)
    local costNum = cost[1][2]
    local txt2Args = {}
    txt2Args.color = (costNum <= unionIconNum and "#68DA81" or "#E25D52")
    txt2Args.cost = costNum
    txt2Args.cur = unionIconNum
    local _tbl_1 = {}
    _tbl_1.showTips5 = 0 < costNum
    _tbl_1.txt1 = MessageMgr:FormatMessageByName("WaterMilitaryCampRemould_cost")
    _tbl_1.txt2 = string.format("<color=%s>%s</color>/%s", txt2Args.color, txt2Args.cost, Util.MoneyFmtStr(txt2Args.cur))
    _tbl_1.tips5iconPath = UIUtil:GetPropIconPathById(CommonConst.UnionMoney.UnionIron)
    MessageMgr:ShowMessageBox(MessageMgr:FormatMessageByName("WaterMilitaryCampRemould_tips"), nil, function()
        if unionIconNum < costNum then
            MessageMgr:ShowErrorCode(ErrCode.MONEY_NOT_ENOUGH)
            return
        end
        ClientProxy:RPCUnionWaterMilitaryCampOperate(self.gridDetailInfo:GetBuildId(), CommonConst.WaterMilitaryCampOperateType.ReBuild)
    end, function() end, nil, nil, nil, nil, nil, _tbl_1)
end
MapPopUI["DoShowTieSuoInfo"] = function(self)
    local icon = self:LoadAnyUISprite("map_icon_infodot")
    local buffText1 = water_battle_const.tiesuo_reduce_damage.content
    self:AddTipsRender(MessageMgr:FormatMessageByName("tiesuo_mappop_buff_text_1"), buffText1, icon)
    local buildInfo = self.gridDetailInfo:GetBuildInfo()
    if buildInfo and 0 < buildInfo.ironExistEndTime then
        local timeRender = self.timeRenderPool:GetRender()
        local renderData = { title = MessageMgr:FormatMessageByName("UnionStrategyWeatherInfoWndUI_desc_5"), endTime = buildInfo.ironExistEndTime, icon = self:LoadAnyUISprite("map_icon_infodot") }
        timeRender:SetData(renderData)
        self:AddToBaseDetail(timeRender, self.timeRenderPool)
    end
end
MapPopUI["OnDetectiveScoutHistoryResult"] = function(self, coord, innerCity, success)
    if innerCity or not self.gridDetailInfo or self.gridDetailInfo.coord ~= coord then
        return
    end
    if not success then
        self:SetCmdInfo()
    end
end
MapPopUI["TryPreCheckDetectiveScoutHistory"] = function(self)
    if not self.gridDetailInfo then
        return
    end
    local canUse, data = self.gridDetailInfo:IsCanCheckGuardDetail()
    if canUse and data.isHistory then
        ClientProxy:RPCSkillGetLastBlockDefender(self.gridDetailInfo.coord, false)
    end
end
return MapPopUI
