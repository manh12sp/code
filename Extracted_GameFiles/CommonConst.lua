-- Decompiled from LuaJIT 2.1: @F:\nslg_release_win\Program\trunk\Client\LuaScriptsCommon\common\common_lib\CommonConst.lua
local CommonConst = { __reloadAll__ = true, REAL_COORD_OFFSET = 10001, ARMY_HERO_FREE_REDIF_NUM = 1, ARMY_TEAM_MAX_NUM = 5, ARMY_TEAM_OTHER_VEHICLE_NUM = 10, TEAM_HERO_MAX_NUM = 3, TEAM_HERO_MAX_EVOLUTION_LEVEL = 5, TEAM_HERO_MAX_ENLIGHTEN_LEVEL = 5, Skill_MAX_EVOLUTION_LEVEL = 5, UNION_ACCESS_TYPE_MAX = 6, PERSONAL_AI_ARMY_MAX_NUM = 3, SKILL_DEFAULT_LEVEL = 1, HERO_DEFAULT_LEVEL = 5, UNION_STRATEGY_MAX_NUM = 3, GoldHeroPackageId = 6, UnionHistoryItemId = 1500003, TeamChampionItemId = 1500030, SeasonBagEquipItemId = 1000950, SeasonBagHorseItemId = 1000951, ArmyAddItemId = 2100001, SpecialArmyAddItemId = 2100002, GroupSwitchItemId = 1500600, AuctionExtraRedBoxItemId = 1000857, TalentPointItemId = 1500027, MultiSellMaxNum = 200, DuplicateKeyCode = 11000, NormalGuideCheckInterval = 100, GuideCheckTimeout = 5000, UNION_MEMBER_UPBOUND = 500, GIVE_GIFT_BATCH_MAX_NUM = 220, UNION_NUM_MAX = 9999, RPC_STATISTICS_INTERVAL = 3, RPC_STATISTICS_TIME_LIMIT = 120, BACK_PLAYER_SCENARIO_INDEX = 1000, LOGIN_THEMES_SAVE_KEY = "Video_Login_Themes", BuildChangeNotifyReason = { richSoilPillageDebuffExpire = 47, cityConstructionSkillUpdateAndFindSkill = 35, forageUpdateForageProduceSpeed = 40, buildOpRpcCancelAbandonBlockDemolishCancel = 2, fireTowerIgniteSmokeSignal = 52, unionCampCampingEnd = 64, richSoilOnPillageOver = 48, darkPassOnSecretAttackPrepareFinish = 59, fireTowerSmokeSignalWork = 50, constructAbandonConstructBuildDemolishStart = 3, newStrongholdOnDevelopLevelChange = 26, grainStorageAddSurroundingGrainStorage = 12, cityConstructionUpdateAvatarMainCityFoundationMap = 28, militaryCampReconstructionStart = 9, npcBaseOnBuildBeOccupy = 17, strategyAddStrategy = 65, waterMilitaryCampSetWaterMilitaryCampState = 56, cityConstructionResetCloseCity = 31, fireTowerSmokeSignalEnd = 51, paperHorseUsePaperHorseTeleport = 55, newStrongholdActivateEffect = 24, darkPassActivateSecretAttack = 58, cityConstructionBuildUnionChangeUpdateNewAvatarMainCityNum = 29, cityConstructionRpcOperateCloseCity = 32, newStrongholdUpdateDevelopDirectionDirect = 20, newStrongholdDeactivateEffect = 23, fireTowerOnArmyFastHelpStart = 49, npcCityUpdateNationBuild = 16, cityConstructionSkillRefreshSkillTimeout = 33, strategyOnStrategyTimeout = 66, holdDefensiveAppointChange = 68, npcCityFirstOccupyMemberBuff = 70, strategyCheckStrategyCanEffectResult = 45, militaryCampReconstructionEnd = 10, forageRpcChangeCityForageRatio = 43, forageUpdateForageTaxRatio = 41, cityConstructionCloseCityAppointChange = 69, constructEngineerBuildingTimeChange = 6, richSoilAddOneMoreReclamation = 46, newStrongholdUpdateDevelopEffectStart = 22, buildOpRpcBuildingUpgradeStart = 1, cityConstructionSkillUpdateSkillCDEndTimestamp = 34, strategyDeleteStrategyForce = 67, grainStorageDelSurroundingGrainStorage = 13, newStrongholdUpdateDevelopDirectionStart = 21, darkPassOnSecretAttackEffectFinish = 60, grainStorageSetProficientAdvanced = 14, forageUpdateForageLimit = 38, unionShipOnInfoChange = 57, forageUpdateForageSpeed = 37, newStrongholdChangeTimeout = 19, cityConstructionCloseCityGoWork = 30, farmsteadAddCollectNum = 7, developLevelCalDevelopLevel = 62, newStrongholdOnDevelopDirectionChange = 27, forageOnBuildForageChange = 42, militaryCampHideStrategyWork = 11, forageOnForageLimitChangeByBuff = 39, reputationSetStage = 61, constructOnBuildBuildingEnd = 4, forageRpcUpdateForageUseEnable = 44, paperHorseCheckAndSetCreateUnionId = 54, newStrongholdCancelDevelopChange = 25, militaryCampClearAllState = 8, grainStorageSetExtraLimit = 15, developLevelGmSetDevelopScore = 63, forageForageUseEnableChange = 36, constructOnBuildUpLvEnd = 5, paperHorseOnTriggerTunnelCollapse = 53, npcBaseRpcAbandonNpcBuild = 18 }, EnumMapLayer = { MapLayerGrid = 4, MapLayerBuild1 = 1, MapLayerBuildEffect = 5, MapLayerResource = 3, MapLayerBuild2 = 2 }, DefaultCameraHeightH = 5, DefaultCameraHeightV = 6.5 }
CommonConst.DefaultCameraHeight = CommonConst.DefaultCameraHeightH
CommonConst.HudType = { OwnBuildingHud = 13, ManorArmyHead = 10, ArmyHead = 5, ManorBuilding = 8, TalentSkill = 12, DetailBlood = 4, UnionTag = 7, ReplayHpChange = 19, ManorTimer = 9, Building = 1, SimpleBlood = 3, Result = 6, ReplaySkill = 21, TacticsCmd = 23, TacticsSpCommand = 27, OwnerArmyHead = 14, TacticsCmdName = 25, NpcBuildingHud = 16, TacticsInfo = 24, HorseRaceHead = 28, FastMarchSwitch = 29, Max = 30, BattleText = 2, ReplayPropertyChange = 20, ReplayHeroHead = 18, ArmyBattle = 15, TacticsMoveCity = 26, ReplayText = 17, ReplaySpecialEffect = 22, HUDPreviewLayer = 1001, None = 0 }
CommonConst.InteractableHudType = { TourActivityIcon = 1, ManorBuilding = 2, Max = 2, None = 0 }
CommonConst.PreviewHudID = 99999991111197
CommonConst.LoadingState = { ReLogin = 1, MaxState = 7, LoadEnd = 7, PreLoadRes = 5, PreLoadProto = 2, LoadingScene = 3, MinState = 1, LoadTerrain = 6, LoadingNode = 4 }
CommonConst.CLIENT_BI_ACT_ID = { ENTER_CREATE_NAME = 6, CREATE_NAME_END = 7, COMPLETE_QINWANG_TUTORIAL = 9, MINI_TIMELINE_MIN = 1000, ENTER_NEW_PLAYER_SCENE = 4, ENTER_QINWANG_TUTORIAL = 8, ENTER_SELECT_STATE = 3, ENTER_PLAY_CG = 1, ENTER_PLAY_CG_END = 2, ENTER_SELECT_ROLE = 5 }
CommonConst.LoadingStateWeight = { [CommonConst.LoadingState.ReLogin] = 0, [CommonConst.LoadingState.PreLoadProto] = 70, [CommonConst.LoadingState.LoadingScene] = 10, [CommonConst.LoadingState.LoadingNode] = 0, [CommonConst.LoadingState.PreLoadRes] = 15, [CommonConst.LoadingState.LoadTerrain] = 5, [CommonConst.LoadingState.LoadEnd] = 0 }
CommonConst.LoadingState2Message = { [CommonConst.LoadingState.ReLogin] = nil, [CommonConst.LoadingState.PreLoadProto] = "loading_message_state_preload_proto", [CommonConst.LoadingState.LoadingScene] = "loading_message_state_loading_scene", [CommonConst.LoadingState.LoadingNode] = "loading_message_state_loading_node", [CommonConst.LoadingState.PreLoadRes] = "loading_message_state_preload_res", [CommonConst.LoadingState.LoadTerrain] = "loading_message_state_load_terrain", [CommonConst.LoadingState.LoadEnd] = "loading_message_state_load_end" }
CommonConst.AppointTransferRunStep = { Transfer = 1, End = 3, Wait = 2, Appoint = 0 }
CommonConst.CloudLodLevel = 3
CommonConst.HeroTextureType = { HeadIcon = 1, HeadIconAvatar = 2, HeadIconRound = 3, HalfBody = 5, HeadIconMid = 4, FullSize = 6 }
CommonConst.HeroTextureType2AppearanceKeyName = { [CommonConst.HeroTextureType.HeadIcon] = "headIconSkin", [CommonConst.HeroTextureType.HeadIconAvatar] = "headIconAvatarSkin", [CommonConst.HeroTextureType.HeadIconRound] = "headIconRoundSkin", [CommonConst.HeroTextureType.HeadIconMid] = "headIconMidSkin", [CommonConst.HeroTextureType.HalfBody] = "halfBodySkin", [CommonConst.HeroTextureType.FullSize] = "fullSizeSkin" }
CommonConst.SkillTextureType = { CardSize = 1, ItemSize = 2 }
CommonConst.ItemCornerTextureType = { Common = 1, Big = 2 }
CommonConst.ScenarioTexType = { FullBg = 1, BackPictureOpen = 7, SeasonSwitch = 10, BackPictureClose = 8, Picture = 3, SmallPicture = 4, PreviewBg = 2, Name = 5, BackPictureName = 9, NameC = 6 }
CommonConst.ScenarioTextureType2Path = { [CommonConst.ScenarioTexType.FullBg] = "FullBg", [CommonConst.ScenarioTexType.PreviewBg] = "PreviewBg", [CommonConst.ScenarioTexType.Picture] = "Picture", [CommonConst.ScenarioTexType.SmallPicture] = "SmallPicture", [CommonConst.ScenarioTexType.Name] = "Name", [CommonConst.ScenarioTexType.NameC] = "NameC", [CommonConst.ScenarioTexType.BackPictureOpen] = "BackPictureOpen", [CommonConst.ScenarioTexType.BackPictureClose] = "BackPictureClose", [CommonConst.ScenarioTexType.BackPictureName] = "BackPictureName", [CommonConst.ScenarioTexType.SeasonSwitch] = "SeasonSwitch" }
CommonConst.CountType = { HMS = 0, TimeInterval_2 = 3, TimeInterval_3 = 4, MS = 1, TimeInterval_1 = 2 }
CommonConst.TipsType = { TacticsGroupSelect = 37, Housekeeper = 19, UnionCityDevelopInfo = 51, BuffLevelPreview = 48, NationMeetingBuff = 17, InfluencePointRule = 23, MulCommonInfo = 25, ProposeFeature = 27, FenghuaInfo = 42, CommonObjectInfo = 11, TacticsGroupView = 39, BadgeTips = 31, FactionFeature = 26, Policy = 16, CommonGridInfo = 62, RewardPreview = 18, PlayerList = 40, StrongholdEffectInfo = 52, ProposeFeatureInfo = 28, ToggleList = 14, SelectForageBuild = 35, CityAdditionalPointInfo = 36, S13FactionCity = 47, DailyMaxCurrency = 5, TalentSkill = 15, OccupationNumber = 73, TowerDefenseSuperBuff = 66, ActivityMoneyInfo = 24, CustomHeroFeature = 32, InfluenceTalent = 22, TrigramInfo = 21, TexasPlayerInfo = 69, PreviewContent = 29, ResourceInfo = 4, TimeInfo = 67, AISkill = 30, DynamicData = 56, CountDownInfo = 6, NumberWinningLotteryMyNumber = 49, TexasBet = 68, OfficialBattleData = 57, RewardItem = 7, UnionHistoryOverview = 55, CommonInfo = 2, RewardItemList = 8, NumberWinningLotteryAllNumber = 50, MechanismBoxInfo = 60, FormationAccessories = 63, RemouldInfo = 34, TeamManagerMenu = 44, OfficialSealFeatureTips = 41, StrategyCampInfo = 65, ArmyAdvancedInfo = 12, ProposeFeatureSkill = 45, SoldierTypeRestrain = 13, TimeSet = 38, S13FactionQuota = 46, AntiquitiesHuntProgress = 53, TowerDefenseSuperBuffList = 72, SupplyRule = 33, TitleMenu = 20, CityScoreOverview = 71, RewardVideo = 59, RewardLimits = 58, S17CityOccupy = 64, SuppliesCityInfo = 54, BattleSkillDetail = 61, Menu = 1, RuleArmyProposeFeature = 43 }
CommonConst.TipsDirection = { Down = 13, DownWithRightAlign = 15, LeftDown = 2, LeftUp = 1, LeftWithBottomAlign = 33, RightUp = 4, RightDown = 8, DownWithLeftAlign = 14, RightWithBottomAlign = 34, Up = 12, Right = 11, LeftWithTopAlign = 16, Left = 10, RightWithTopAlign = 32 }
CommonConst.LoginType = { BLSDK = 1, Dev = 0 }
CommonConst.CombineRoleSource = { Preview = 2, Back = 3, Normal = 1 }
CommonConst.ConnectionResult = { Fail = 0, Success = 1 }
CommonConst.SortType = { Small2Big = 2, Big2Small = 1, None = 0 }
CommonConst.AccountLoginStage = { LOGIN_CONNECT_OK = 2, INIT = 0, BASE_CONNECTING = 5, LOGINAPP_OK = 4, ENTER_GAME_SVR_OK = 8, LOGIN_BASE_OK = 9, AVATAR_RECONNECT = 11, LOGINAPP_WAIT = 3, ENTER_GAME_SVR = 7, BASE_CONNECT_OK = 6, BASE_RECONNECT = 10, LOGIN_CONNECTING = 1 }
CommonConst.LoginStageMarker = { LoginAppConnected = 3, LoginAppDone = 4, ServerListDone = 2, RequestAccountDone = 5, SDKLoginDone = 1, None = 0 }
CommonConst.AvatarNetStage = { RECONNECTING = 10, Normal = 0 }
CommonConst.GlobalSceneName = { ManorScene = "ManorScene", XinshouMiniScene = "ManorScene_xinshou_mini", TimelineScene = "xinshou", ReloginScene = "ReloginScene", ReplayScene_Desert = "ReplayScene_Desert", NSLG = "NSLG", LoginScene = "LoginScene", RaceHorse = "race01", ReplayScene_Snow = "ReplayScene_Snow", ReplayScene_Grass = "ReplayScene_Grass", MinigameTimelineScene = "xinshouMinigame" }
CommonConst.HudUIGlobalSceneType = { ManorScene = 1, ReplayScene = 3, HorseRace = 5, NSLG = 2, Global = 4 }
CommonConst.SceneModuleType = { Block = bit32.lshift(1, 0), Army = bit32.lshift(1, 1) }
CommonConst.GuideRunState = { WAIT = 1, RUNING = 2, END = 3, NONE = 0 }
CommonConst.GuideCircleEffectType = { NORMAL = 1, NONE = 0 }
CommonConst.GuideArrowEffectType = { Down = 7, LeftDown = 6, LeftUp = 1, RightUp = 3, RightDown = 8, Up = 2, Right = 5, Left = 4, None = 0 }
CommonConst.ArrowType2Euler = { [CommonConst.GuideArrowEffectType.None] = 0, [CommonConst.GuideArrowEffectType.LeftUp] = 45, [CommonConst.GuideArrowEffectType.Up] = 0, [CommonConst.GuideArrowEffectType.RightUp] = -45, [CommonConst.GuideArrowEffectType.Left] = 90, [CommonConst.GuideArrowEffectType.Right] = -90, [CommonConst.GuideArrowEffectType.LeftDown] = 135, [CommonConst.GuideArrowEffectType.Down] = 180, [CommonConst.GuideArrowEffectType.RightDown] = -135 }
CommonConst.SkillMaxLevel = 10
CommonConst.SkillMaxOrderLevel = 5
CommonConst.HeroMaxLevel = 50
CommonConst.HeroSkillMaxNum = 3
CommonConst.HEROSPOST = { OFFICIAL = 20, NONE = 0 }
CommonConst.AccountAvatarStatus = { Recycled = 2, CreateSuccess = 1, InMigrate = 3 }
CommonConst.RESOURCE = { Union = 1, MainCity = 4, Other = 2, City = 5, Area = 3, MainCityLand = 6 }
CommonConst.ARMYPOSTYPE = { POS = 2, BUILD = 1 }
CommonConst.ReservistsAddType = { CrusadePass = 3, CITY = 0, CAMP = 1, LevelExchange = 2 }
CommonConst.ControlTrebuchetType = { ATTACK = 2, STOP = 3, IN = 1 }
CommonConst.AccouteredMarchOper = { START = 1, STOP = 2 }
CommonConst.StrikeDrumStage = { Accoutered = 3, End = 4, WarCry = 2, Strike = 1, None = 0 }
CommonConst.ARMYCMD = { TakeVehicle = 27, FarmFight = 14, SkipCmd = 10, Repair = 62, HubenDraft = 88, Trap = 34, Training = 20, Dissolve = 28, BattleWait = 11, AdvancedTrap = 54, BlockRefresh = 47, SecretPassageRaid = 59, AdvancedSuspiciousTrap = 55, Dash = 63, SuspiciousTrap = 39, Fire = 33, CityLegionMarch = 38, SpatialJump = 57, CityLegionAttackCity = 37, BlockUpgrade = 45, RuinVehicle = 30, CityLegionIn = 40, Extinguish = 46, GamePlay = 18, LeaveEntrust = 36, BlockExploit = 44, SmokeSignal = 89, Battle = 3, FastHelp = 69, BurnBlock = 72, CrusadePassTeleport = 79, TacticsPredetermine = 78, LureSnake = 81, BuildStageStrikeDrum = 82, ControlTrebuchet = 51, LeaveVehicle = 29, BBDefender = 9, CancelRuinVehicle = 84, Predetermine = 32, Mass = 17, CityLegionDissolve = 42, AccouteredMarch = 83, CityLegionLeaveEntrust = 43, FoodTransport = 86, Recuperation = 48, PaperHorseTeleport = 70, Hosting = 94, UnionShipOut = 97, HoldPosition = 98, UnionShipReturn = 102, MedicalBoat = 92, HengJiangGarrison = 103, ReturnHome = 104, Catapult = 31, TransformTrebuchet = 87, Bless = 106, JointReclaim = 64, CancelHengJiang = 101, QimenTeleport = 77, PickupLegacy = 80, AttackCity = 2, WitchcraftTeleport = 71, ManorSweep = 60, HengJiang = 100, AdvancedFire = 53, UnionShipIn = 96, IDLE = 21, Entrust = 35, Transport = 50, CollectOnFarmstead = 91, Garrison = 6, StartCmd = 19, LeaveTrebuchet = 52, Conscript = 16, Embody = 58, Suppress = 13, Sweep = 49, Transfer = 12, LeaveHosting = 95, Ambush = 74, KickOutVehicle = 85, SuppressCamp = 24, FireBoat = 93, SXTunnelTeleport = 76, CollectResource = 26, Pullout = 4, BuildStrengthen = 75, PolicyAssist = 61, TurnBeansIntoSoldiers = 105, SeekHelp = 67, Teleport = 15, March = 1, CityLegionOut = 41, Reclamation = 25, FixedSpeedMarch = 1000, PickupRenxin = 73, CStatus = 5, Occupy = 7, Termination = 8, FightJusticeVisit = 56 }
CommonConst.ARMYCMDSTM = { [CommonConst.ARMYCMD.Fire] = CommonConst.ARMYCMD.AdvancedFire, [CommonConst.ARMYCMD.Trap] = CommonConst.ARMYCMD.AdvancedTrap, [CommonConst.ARMYCMD.SuspiciousTrap] = CommonConst.ARMYCMD.AdvancedSuspiciousTrap, [CommonConst.ARMYCMD.Extinguish] = CommonConst.ARMYCMD.Extinguish, [CommonConst.ARMYCMD.SeekHelp] = CommonConst.ARMYCMD.SeekHelp }
CommonConst.ARMYCMDMTS = { [CommonConst.ARMYCMD.AdvancedFire] = CommonConst.ARMYCMD.Fire, [CommonConst.ARMYCMD.AdvancedTrap] = CommonConst.ARMYCMD.Trap, [CommonConst.ARMYCMD.AdvancedSuspiciousTrap] = CommonConst.ARMYCMD.SuspiciousTrap, [CommonConst.ARMYCMD.Extinguish] = CommonConst.ARMYCMD.Extinguish, [CommonConst.ARMYCMD.SeekHelp] = CommonConst.ARMYCMD.SeekHelp }
CommonConst.BattleCMDList = { [1] = CommonConst.ARMYCMD.Battle }
CommonConst.GroupCMDList = { [1] = CommonConst.ARMYCMD.Suppress }
CommonConst.SCENEARMYSTATUS = { MEDICALBOATREMAIN = 58, WAITBATTLE = 9, SUSPICIOUSDEPLOY = 22, INVEHICLE = 18, ADVANCEDSUSPICIOUSDEPLOY = 32, INENTRUSTROAD = 24, THROWING = 29, INSTRUCT = 1, RECUPERATION = 27, OCCUPY = 7, CONSCRIPT = 12, RECLAMATION = 15, MARCH = 2, WARCRY = 34, PULLOUT = 5, EMBODY = 35, REPAIR = 36, STATION = 28, INFASTHELPROAD = 38, TREBUCHETTRANSFORM = 45, BURNINGBLOCK = 40, INMASSROAD = 23, ONCOLLECWAIT = 52, UNMATCHEDTRANSFER = 17, AMBUSH = 42, SMOKESIGNAL = 44, HENGJIANGGARRISON = 64, MEDICALBOATTRANSFORM = 57, ACCOUTERED = 51, EXTINGUISH = 25, TREBUCHETUNDOTRANSFORM = 46, BATTLEING = 4, BUILDSTRENGTHEN = 41, COLLECTRESOURCE = 16, INHOSTINGROAD = 56, TREBUCHETREMAIN = 48, INMASS = 13, STRIKEDRUM = 50, TRANSFER = 10, FIGHTJUSTICEVISIT = 33, SEEKHELP = 37, BATTLERESET = 8, GARRISON = 6, MEDICALBOATUNDOTRANSFORM = 59, ADVANCEDFIREDEPLOY = 30, TREBUCHETATTACK = 47, FIREDEPLOY = 19, HOLDPOSITION = 60, BLOCKREFRESH = 26, REMAIN = 3, INCAMP = 11, HENGJIANG = 61, TRAPDEPLOY = 20, HENGJIANGSUCCESS = 62, ADVANCEDTRAPDEPLOY = 31, INHOSTING = 55, CANCELHENGJIANG = 63, INFASTHELP = 39, TURNBEANSINTOSOLDIERS = 65, BLESSING = 66, INENTRUST = 21, TRAINING = 14, NONE = 0 }
CommonConst.FINDPATHCMD = { TakeVehicle = 16, Ambush = 71, LureSnake = 84, Repair = 61, VolunteerVisit = 30, BlockUpgrade = 24, None = 0, PickupRenxin = 70, QimenTeleport = 69, Suppress = 6, BlockRefresh = 25, SpatialJump = 32, DarkPassSurpriseAttack = 86, Dash = 62, ThrowingTrebuchet = 29, Strategies = 21, SEEKHELP = 63, BuildStageStrikeDrum = 78, ForageTask = 11, PolicyAssist = 60, CityLegionMarch = 20, Predetermine = 15, SetFireBoat = 89, CrusadePassTeleport = 79, SuppressCampMarch = 12, BlockExploit = 23, FastHelpS10 = 77, UnionShipMarch = 93, FastHelp = 65, GarrisonUnionShip = 96, UnionShipHengJiang = 95, TacticsPredetermine = 76, TunnelTransport = 33, UnionShipAttack = 94, ControlTrebuchet = 28, ReturnHome = 97, FoodEscort = 81, Mass = 10, CityLegionGarrison = 75, PaperHorseTransport = 66, MedicalBoat = 90, FireTransformTrebuchet = 92, Catapult = 17, TransformTrebuchet = 88, JointReclaim = 68, SuppressMarch = 7, PickupLegacy = 83, AttackCity = 5, WitchcraftTeleport = 67, HospitalVisit = 31, SXTunnelTransport = 74, ForcedMarch = 64, Entrust = 18, Transport = 27, PullOut = 22, CollectOnFarmstead = 82, Garrison = 4, HoldPosition = 91, BurnBlock = 72, Sweep = 26, Transfer = 3, AIHosting = 85, FoodTransport = 87, CollectResource = 14, BuildStrengthen = 73, FarmFight = 9, TurnBeansIntoSoldiers = 98, CityLegionAttackCity = 19, March = 2, Reclamation = 13, Train = 8, FireBlockSignal = 80, Occupy = 1 }
CommonConst.TakeVehicleType = { Passenger = 2, Controller = 1, None = 0 }
CommonConst.ArmyHandlerBtn = { Pullout = 2, BackCity = 1, Stop = 3 }
CommonConst.ArmyAnimState = { idle = 1, left = 2 }
CommonConst.BATTLETIMETYPE = { TWO_AND_TURNNUM = 1, ONE_AND_TURNNUM = 0 }
CommonConst.BATTLEOBJECTMATCHTYPE2TIME = { [CommonConst.BATTLETIMETYPE.ONE_AND_TURNNUM] = 1, [CommonConst.BATTLETIMETYPE.TWO_AND_TURNNUM] = 2 }
CommonConst.FINDPATH2ARMY = { [CommonConst.FINDPATHCMD.Occupy] = CommonConst.ARMYCMD.Occupy, [CommonConst.FINDPATHCMD.March] = CommonConst.ARMYCMD.March, [CommonConst.FINDPATHCMD.Transfer] = CommonConst.ARMYCMD.Transfer, [CommonConst.FINDPATHCMD.Garrison] = CommonConst.ARMYCMD.Garrison, [CommonConst.FINDPATHCMD.AttackCity] = CommonConst.ARMYCMD.AttackCity, [CommonConst.FINDPATHCMD.Suppress] = CommonConst.ARMYCMD.Suppress, [CommonConst.FINDPATHCMD.Train] = CommonConst.ARMYCMD.Training, [CommonConst.FINDPATHCMD.FarmFight] = CommonConst.ARMYCMD.FarmFight, [CommonConst.FINDPATHCMD.Mass] = CommonConst.ARMYCMD.Mass, [CommonConst.FINDPATHCMD.SuppressCampMarch] = CommonConst.ARMYCMD.SuppressCamp, [CommonConst.FINDPATHCMD.Reclamation] = CommonConst.ARMYCMD.Reclamation, [CommonConst.FINDPATHCMD.CollectResource] = CommonConst.ARMYCMD.CollectResource, [CommonConst.FINDPATHCMD.Predetermine] = CommonConst.ARMYCMD.Predetermine, [CommonConst.FINDPATHCMD.TakeVehicle] = CommonConst.ARMYCMD.TakeVehicle, [CommonConst.FINDPATHCMD.Catapult] = CommonConst.ARMYCMD.Catapult, [CommonConst.FINDPATHCMD.ControlTrebuchet] = CommonConst.ARMYCMD.ControlTrebuchet, [CommonConst.FINDPATHCMD.ThrowingTrebuchet] = CommonConst.ARMYCMD.ControlTrebuchet, [CommonConst.FINDPATHCMD.Entrust] = CommonConst.ARMYCMD.Entrust, [CommonConst.FINDPATHCMD.CityLegionAttackCity] = CommonConst.ARMYCMD.CityLegionAttackCity, [CommonConst.FINDPATHCMD.CityLegionMarch] = CommonConst.ARMYCMD.CityLegionMarch, [CommonConst.FINDPATHCMD.BuildStageStrikeDrum] = CommonConst.ARMYCMD.BuildStageStrikeDrum, [CommonConst.FINDPATHCMD.BlockExploit] = CommonConst.ARMYCMD.BlockExploit, [CommonConst.FINDPATHCMD.BlockUpgrade] = CommonConst.ARMYCMD.BlockUpgrade, [CommonConst.FINDPATHCMD.BlockRefresh] = CommonConst.ARMYCMD.BlockRefresh, [CommonConst.FINDPATHCMD.Sweep] = CommonConst.ARMYCMD.Sweep, [CommonConst.FINDPATHCMD.Transport] = CommonConst.ARMYCMD.Transport, [CommonConst.FINDPATHCMD.SpatialJump] = CommonConst.ARMYCMD.SpatialJump, [CommonConst.FINDPATHCMD.VolunteerVisit] = CommonConst.ARMYCMD.FightJusticeVisit, [CommonConst.FINDPATHCMD.HospitalVisit] = CommonConst.ARMYCMD.Embody, [CommonConst.FINDPATHCMD.PolicyAssist] = CommonConst.ARMYCMD.PolicyAssist, [CommonConst.FINDPATHCMD.Repair] = CommonConst.ARMYCMD.Repair, [CommonConst.FINDPATHCMD.TunnelTransport] = CommonConst.ARMYCMD.SecretPassageRaid, [CommonConst.FINDPATHCMD.Dash] = CommonConst.ARMYCMD.Dash, [CommonConst.FINDPATHCMD.SEEKHELP] = CommonConst.ARMYCMD.SeekHelp, [CommonConst.FINDPATHCMD.ForcedMarch] = CommonConst.ARMYCMD.Transfer, [CommonConst.FINDPATHCMD.FastHelp] = CommonConst.ARMYCMD.FastHelp, [CommonConst.FINDPATHCMD.PaperHorseTransport] = CommonConst.ARMYCMD.PaperHorseTeleport, [CommonConst.FINDPATHCMD.WitchcraftTeleport] = CommonConst.ARMYCMD.WitchcraftTeleport, [CommonConst.FINDPATHCMD.JointReclaim] = CommonConst.ARMYCMD.JointReclaim, [CommonConst.FINDPATHCMD.BurnBlock] = CommonConst.ARMYCMD.BurnBlock, [CommonConst.FINDPATHCMD.QimenTeleport] = CommonConst.ARMYCMD.QimenTeleport, [CommonConst.FINDPATHCMD.PickupRenxin] = CommonConst.ARMYCMD.PickupRenxin, [CommonConst.FINDPATHCMD.Ambush] = CommonConst.ARMYCMD.Ambush, [CommonConst.FINDPATHCMD.BuildStrengthen] = CommonConst.ARMYCMD.BuildStrengthen, [CommonConst.FINDPATHCMD.SXTunnelTransport] = CommonConst.ARMYCMD.SXTunnelTeleport, [CommonConst.FINDPATHCMD.CityLegionGarrison] = CommonConst.ARMYCMD.Garrison, [CommonConst.FINDPATHCMD.TacticsPredetermine] = CommonConst.ARMYCMD.TacticsPredetermine, [CommonConst.FINDPATHCMD.FastHelpS10] = CommonConst.ARMYCMD.FastHelp, [CommonConst.FINDPATHCMD.CrusadePassTeleport] = CommonConst.ARMYCMD.CrusadePassTeleport, [CommonConst.FINDPATHCMD.FireBlockSignal] = CommonConst.ARMYCMD["SmokeSignal"], [CommonConst.FINDPATHCMD["CollectOnFarmstead"]] = CommonConst.ARMYCMD["CollectOnFarmstead"], [CommonConst.FINDPATHCMD["AIHosting"]] = CommonConst.ARMYCMD["Hosting"], [CommonConst.FINDPATHCMD["DarkPassSurpriseAttack"]] = CommonConst.ARMYCMD.Transfer, [CommonConst.FINDPATHCMD["PickupLegacy"]] = CommonConst.ARMYCMD["PickupLegacy"], [CommonConst.FINDPATHCMD["LureSnake"]] = CommonConst.ARMYCMD["LureSnake"], [CommonConst.FINDPATHCMD["SetFireBoat"]] = CommonConst.ARMYCMD["FireBoat"], [CommonConst.FINDPATHCMD["TransformTrebuchet"]] = CommonConst.ARMYCMD["TransformTrebuchet"], [CommonConst.FINDPATHCMD["FireTransformTrebuchet"]] = CommonConst.ARMYCMD["TransformTrebuchet"], [CommonConst.FINDPATHCMD["MedicalBoat"]] = CommonConst.ARMYCMD["MedicalBoat"], [CommonConst.FINDPATHCMD["HoldPosition"]] = CommonConst.ARMYCMD["HoldPosition"], [CommonConst.FINDPATHCMD["FoodTransport"]] = CommonConst.ARMYCMD["FoodTransport"], [CommonConst.FINDPATHCMD["UnionShipMarch"]] = CommonConst.ARMYCMD.March, [CommonConst.FINDPATHCMD["UnionShipAttack"]] = CommonConst.ARMYCMD.AttackCity, [CommonConst.FINDPATHCMD["UnionShipHengJiang"]] = CommonConst.ARMYCMD["HengJiang"], [CommonConst.FINDPATHCMD["GarrisonUnionShip"]] = CommonConst.ARMYCMD["HengJiangGarrison"], [CommonConst.FINDPATHCMD["ReturnHome"]] = CommonConst.ARMYCMD["ReturnHome"], [CommonConst.FINDPATHCMD["TurnBeansIntoSoldiers"]] = CommonConst.ARMYCMD["TurnBeansIntoSoldiers"] }
CommonConst["LegionFindPathCmd"] = { [CommonConst.FINDPATHCMD.CityLegionAttackCity] = true, [CommonConst.FINDPATHCMD.CityLegionMarch] = true, [CommonConst.FINDPATHCMD.CityLegionGarrison] = true, [CommonConst.FINDPATHCMD.BuildStageStrikeDrum] = true }
CommonConst["RemoteCarrierFindPathCmd"] = { [CommonConst.FINDPATHCMD["UnionShipMarch"]] = true, [CommonConst.FINDPATHCMD["UnionShipAttack"]] = true, [CommonConst.FINDPATHCMD["UnionShipHengJiang"]] = true }
CommonConst["TEAMTYPE"] = { ALL = 0, DEMOLITION = 2, MAINFORCE = 1 }
CommonConst["ArmyTeamType"] = { MainCity = 0, Huben = 1 }
CommonConst["ArmyTeamType2StartNumber"] = { [CommonConst["ArmyTeamType"]["MainCity"]] = 1, [CommonConst["ArmyTeamType"]["Huben"]] = 6 }
CommonConst["HeroQuality"] = { A = 4, S = 5, C = 2, B = 3 }
CommonConst["SkillQuality"] = { A = 2, S = 3, B = 1 }
CommonConst["WarbookQulity"] = { A = 2, S = 3, C = 0, B = 1 }
CommonConst["HeroProposeFeatureQuality"] = { A = 2, S = 3, B = 1 }
CommonConst["ForageTransportTypeOfTruck"] = { GIB = 1, SMALL = 0 }
CommonConst["ARMYEVENTMASK"] = { IGNORE = 1, NORMAL = 0, ["TERMINATION"] = bit32.lshift(1, 1), ["STOP"] = bit32.lshift(1, 2) }
CommonConst["AgentType"] = { AI = 2, Min = 0, Max = 3, Soul = 1 }
CommonConst["SCENEARMYSTATUS2ORDER"] = { [CommonConst.SCENEARMYSTATUS["NONE"]] = 60, [CommonConst.SCENEARMYSTATUS["INSTRUCT"]] = 0, [CommonConst.SCENEARMYSTATUS["MARCH"]] = 70, [CommonConst.SCENEARMYSTATUS["REMAIN"]] = 0, [CommonConst.SCENEARMYSTATUS["BATTLEING"]] = 80, [CommonConst.SCENEARMYSTATUS["PULLOUT"]] = 90, [CommonConst.SCENEARMYSTATUS["GARRISON"]] = 0, [CommonConst.SCENEARMYSTATUS["OCCUPY"]] = 0, [CommonConst.SCENEARMYSTATUS["BATTLERESET"]] = 100, [CommonConst.SCENEARMYSTATUS["WAITBATTLE"]] = 110, [CommonConst.SCENEARMYSTATUS["TRANSFER"]] = 120, [CommonConst.SCENEARMYSTATUS["INCAMP"]] = 0, [CommonConst.SCENEARMYSTATUS["CONSCRIPT"]] = 130, [CommonConst.SCENEARMYSTATUS["INMASS"]] = 0 }
CommonConst["GameEventCMD"] = { SuppressTask = 1004, SuppressCampTask = 1006, DeclareWar = 1000, PostForageTransportTask = 1001, PVECrusadeTask = 1010, ForageTransportTask = 1002, CallToArmyTask = 1008, AppointTransferTask = 1009, BuildReservistsTask = 1003, CrusadeWarlordsGarrisonTask = 1011, AutoPavingTask = 1005, FoodEscortTask = 1100, EliteCampAITask = 1101, VillageForageTransportTask = 1007 }
CommonConst["SCENECMDSTR"] = {}
for v_4, v_5 in pairs(CommonConst.ARMYCMD) do
    CommonConst["SCENECMDSTR"][v_5] = v_4
end
for v_4, v_5 in pairs(CommonConst["GameEventCMD"]) do
    CommonConst["SCENECMDSTR"][v_5] = v_4
end
CommonConst["OrientationType"] = { Auto = 2, Vertical = 1, Horizontal = 0 }
CommonConst["ArmyActionGamePlayOpType"] = { END = 2, WAKE = 1, START = 0, IGNORE = 3 }
CommonConst["RelationType"] = { Own = 1, Enemy = 4, FactionFriend = 5, FriendUnion = 3, OwnUnion = 2, None = 0 }
CommonConst["CoordArmyType"] = { waiting = 3, battling = 1, preparing = 2, InRoad = 4 }
CommonConst["TerrainType"] = { MountainRoadFoundation = 29, CityBuild = 12, PlankRoad = 21, CityRoad = 10, CityNormal = 13, OneWayCenter = 18, FloatingBridgeCenter = 24, Forest = 4, MountainRoadCenter = 28, BlockMisc = 33, SingleMainCityFoundation = 35, RoadBuildExit = 38, DarkPassCenter = 41, OneWayGentle = 19, BlockPalaceWall = 32, PlankRoadExit = 25, DarkPassBody = 42, WartimeLand = 43, CityGate = 8, Water = 45, UnionPassCenter = 26, FloatingBridgeEnd = 23, TunnelTeleport = 17, Ford = 48, Marsh = 101, RoadBuildCenter = 36, RoadBuildBody = 37, None = 0, River = 2, IceGround = 100, CityFoundationSR = 15, UnionPassFoundation = 27, Mountain = 3, WaterRoad = 49, TalentFoundation = 16, Road = 7, HightRoad = 34, Desert = 5, CityCenter = 11, Ground = 1, FloatingBridgeRiver = 22, SnowGround = 6, CityFoundation = 14, BlockReef = 47, CityWall = 9, BlockCityWall = 31, MountainRoadBody = 30, WaterBank = 46, OneWaySteep = 20 }
CommonConst["IceWaterReplaceTerrainList"] = { [1] = CommonConst["TerrainType"]["Water"], [2] = CommonConst["TerrainType"]["WaterBank"], [3] = CommonConst["TerrainType"]["WaterRoad"] }
CommonConst["DynamicTerrainReplaceType"] = { AccessReplaceMode = 3, FullReplaceMode = 2, NoAccessReplaceMode = 0, TypeSetReplaceMode = 4, TypeReplaceMode = 1 }
CommonConst["DynamicTerrainEndType"] = { TimeEnd = 0 }
CommonConst["DynamicTerrainReason"] = { TECH_BLOCK_TO_ROCK = 4, RIVER_BANK_RIVER_TO_MARSH = 2, TIMELINE_DYNAMIC_TERRAIN = 5, FLOOD_THE_SEVEN_ARMIES_BLOCK_TO_MARSH = 3, WEATHER_ICE = 1 }
CommonConst["DynamicDisappearMode"] = { CLEAR_BLOCK = 0, NOTHING = 1 }
CommonConst["DynamicTerrainProcMode"] = { NO_SYNC = 1, NORMAL = 0, ["EXTERNAL_TRIGGER"] = bit32.lshift(1, 1), ["COORD_FROM_EVENT"] = bit32.lshift(1, 2), ["COORD_FROM_AREA"] = bit32.lshift(1, 3) }
CommonConst["OneWayDir2Euler"] = { 180, 0, 90, 270 }
CommonConst["FloatingBridgeDir2Euler"] = { 0, 90 }
CommonConst["FoundationDir2Euler"] = { 0, 90 }
CommonConst["MountainRoadFoundationDir2Euler"] = { 90, 0 }
CommonConst["TContentType"] = { road = 6, build5 = 12, none = 0, build8 = 15, foundation = 18, gate1 = 1, build2 = 9, gate3 = 3, build7 = 14, build1 = 8, build10 = 17, build4 = 11, build3 = 10, singleMainCityFoundation = 19, center = 7, roadBuildCenter = 20, roadBuildExit = 22, darkPassCenter = 23, darkPassBody = 24, gate2 = 2, cityShipYard1 = 26, dTerrain1 = 31, dTerrain2 = 32, build6 = 13, cityShipYard2 = 27, build9 = 16, roadBuildBody = 21, wall = 5, warTimeLand = 25, gate4 = 4 }
CommonConst["ArmyEntrustToBuildStatus"] = { Finish = 2, OnTheWay = 1, RetCity = 3, None = 0 }
CommonConst["ContentType2ModelName"] = { [CommonConst["TContentType"]["center"]] = "center", [CommonConst["TContentType"]["wall"]] = "wall", [CommonConst["TContentType"]["gate1"]] = "gate1", [CommonConst["TContentType"]["gate2"]] = "gate2", [CommonConst["TContentType"]["gate3"]] = "gate3", [CommonConst["TContentType"]["gate4"]] = "gate4" }
CommonConst["InnerBuildDirection"] = { Left = 1, Right = 2 }
CommonConst["UnionBuildingWndType"] = { NewBuild = 2, Normal = 1 }
CommonConst["UnionCityManageTab"] = { Overview = 1, Settled = 2, UnionShip = 5, Develop = 4, Build = 3 }
CommonConst["ReplaySubUI"] = { RightBuffTag = 4, BottomReport = 3, LeftAction = 1, TopBar = 2 }
CommonConst["MiniMapWarSubUI"] = { Comment = 1 }
CommonConst["CityAppointmentOption"] = { CancelAssign = 0, Assign = 1 }
CommonConst["UnionCityOption"] = { Assigned = 3, CanDistribute = 4, Canceling = 2, Build = 1, None = 0 }
CommonConst["UnionSettleOption"] = { High = 1, None = 3, Homeless = 4, Normal = 2 }
CommonConst["CityResidenceProgress"] = { HaveAppiled = 1, ApplicationPassed = 2, None = 0 }
CommonConst["ApproveAction"] = { Reject = 2, Approve = 1 }
CommonConst["CityType"] = { SmallCity = 2, Cross = 5, MiddleCity = 3, Town = 1, BigCity = 4, None = 0 }
CommonConst["BuildTitleType"] = { Dock = 1, Ferry = 3, COUNTYSEAT = 6, QueGate = 11, FeiGe = 12, CITY = 5, NORMAL = 2, FeiGeBelongCity = 15, CAPITAL = 8, ROYALCITADEL = 9, STRONGHOLD = 10, CrossCity = 4, STATECAPITAL = 7 }
CommonConst["StructureId"] = { Haven_HuangJin = 152, AIStrongholdCamp_HanShi = 147, Haven_HanShi = 151, AIStrongholdCamp_HuangJin = 148 }
CommonConst["StructureType"] = { QueGate = 19, Trebuchet = 1011, CityCamp = 201, UnionSiegeCamp = 5001, FerryCityInternal = 6, Farmstead = 18, UnionYZConstruction = 5012, InnerBuild = 99, NormalFerry = 2, StoneThrowMachine = 1007, CrossingCityInternal = 5, UnionXJConstruction = 5011, UnionYXConstruction = 5016, FloatingBridge = 5021, Foundation = 1002, UnionTKConstruction = 5015, UnionMedicalClinic = 5010, MilitaryCamp = 12, CityGate = 100, ExploitBlock = 1010, Barricade = 1003, Haven = 1015, NewStronghold = 21, UnionWeiGuardBarracks = 5009, Acropolis = 9, FerryCity = 4, Hamlet = 10, TunnelExit = 5017, AISingleStronghold = 5018, TribalTurretChariot = 5019, ArmyFlag = 5023, None = 0, VillagesAndTowns = 7, FloatingBridgeEnd = 5022, WaterPort = 23, MedicalLodge = 1014, MountainRoad = 5024, City = 1, MountainRoadEnd = 5025, DarkPass = 5050, AIStronghold = 9002, AIBarricade = 9003, AIArrowTower = 9004, FightJusticeConstruction = 1012, WaterMilitaryCamp = 22, Village = 8, CrusadePass = 15, Catapult = 1009, CrossingCity = 3, UnionPaperHorse = 5040, IronChain = 5051, FeiGe = 20, MedicalClinic = 1021, AIStrongholdCamp = 5003, GrainStorage = 1013, WatchTower = 1017, HeavyWall = 5053, ConscriptGrainElevator = 1030, UnionCamp = 5002, RoadBuild = 5026, ShenJiCampSeal = 1022, SXTunnelOut = 1019, UnionPass = 5004, ShenJiCamp = 1016, Camp = 1001, BatteringRam = 1008, Stronghold = 14, WheatField = 1031, RoadBuildEnd = 5027, AvatarCity = 1000, CityShipYard = 24, JiLueCamp = 5054, RiverBank = 13, UnionFireTower = 5030, RichSoil = 11, BarbarianOutpost = 16, GrainElevator = 1020, SXTunnelIn = 1018, WarFortress = 5052, EnemyCamp = 9001, FeiGeBelongCity = 25, UnionMSConstruction = 5014, UnionJSConstruction = 5013, EliteCamp = 17, UnionFortress = 5020, ArrowTower = 1004 }
CommonConst["BuildDecorateType"] = { SuspensionBridge = 1 }
CommonConst["StructureTemplateId"] = { WaterPortCivilian2_S15 = 1515, CityGate_S13 = 1301, WaterPortCivilian1_S15 = 1514, WaterPortNaval4_S15 = 1513, WaterPortNaval1_S15 = 1510, WaterMilitaryCamp1_S15 = 1518, WaterPortCivilian4_S15 = 1517, WaterPortNaval2_S15 = 1511, WaterMilitaryCamp2_S15 = 1519, WaterPortNaval3_S15 = 1512, WaterPortCivilian3_S15 = 1516 }
CommonConst["RelationEnum"] = { One2One = 1, One2Many = 2 }
CommonConst["StructureStatus"] = { BUILDING = 2, WARFREE = 4, DEFAULT = 1, UPLVING = 3, RENOVATE = 7, RECONSTRUCTION = 6, DEMOLITION = 5, ABANDON_RENOVATE = 8 }
CommonConst["ProficiencyBuildTypeStart"] = 1011
CommonConst["ProficiencyBuildTypeEnd"] = 1014
CommonConst["TerrainType2AudioKey"] = { [CommonConst["TerrainType"]["CityFoundation"]] = "play_click_build", [CommonConst["TerrainType"]["CityFoundationSR"]] = "play_click_build", [CommonConst["TerrainType"]["River"]] = "play_click_grid_river", [CommonConst["TerrainType"]["TunnelTeleport"]] = "play_click_grid_tunnel_teleport", [CommonConst["TerrainType"]["Mountain"]] = "play_click_grid_mountain", [CommonConst["TerrainType"]["OneWayCenter"]] = "play_click_grid_mountain", [CommonConst["TerrainType"]["IceGround"]] = "play_click_grid_ice", [CommonConst["TerrainType"]["PlankRoad"]] = "UI_Click_PlankRoad", [CommonConst["TerrainType"]["PlankRoadExit"]] = "UI_Click_PlankRoad", [CommonConst["TerrainType"]["FloatingBridgeRiver"]] = "UI_Click_PontoonBase", [CommonConst["TerrainType"]["FloatingBridgeEnd"]] = "UI_Click_PontoonBase", [CommonConst["TerrainType"]["FloatingBridgeCenter"]] = "UI_Click_PontoonBase", [CommonConst["TerrainType"]["Marsh"]] = "UI_Click_Swamp", [CommonConst["TerrainType"]["BlockMisc"]] = "UI_Click_MinFang", [CommonConst["TerrainType"]["BlockPalaceWall"]] = "UI_Click_PalaceWall", [CommonConst["TerrainType"]["HightRoad"]] = "UI_Click_HightRoad", [CommonConst["TerrainType"]["BlockCityWall"]] = "UI_Click_Pass", [CommonConst["TerrainType"]["SingleMainCityFoundation"]] = "play_click_build", [CommonConst["TerrainType"]["BlockReef"]] = "UI_Click_Reef", [CommonConst["TerrainType"]["Ford"]] = "UI_Click_Shoal", [CommonConst["TerrainType"]["Water"]] = "play_click_grid_river", [CommonConst["TerrainType"]["WaterRoad"]] = "play_click_grid_river" }
CommonConst["ConstructionId"] = { WatchTower = 158, UnionPaperHorse = 142, UnionYZConstruction = 130, HeavyWall = 335, Foundation = 102, UnionCamp = 113, RoadBuild = 169, ShenJiCampSeal = 168, SXTunnelOut = 160, StoneThrowMachine = 107, SingleBlockAvatarMainCity = 150, UnionXJConstruction = 129, UnionYXConstruction = 134, FloatingBridge = 154, ShenJiCamp = 164, UnionSiegeCamp = 112, SCLiangCang = 161, Camp = 101, BatteringRam = 108, HighArrowTower = 106, Barricade = 103, AvatarMainCity = 100, HighCatapult = 111, MountainRoad = 166, OriginUnionSiegeCamp = 153, ExploitBlock = 115, TribalTurretChariot = 171, S12GrainElevator = 177, S12GrainStorage = 176, JiLueCamp = 336, DarkPass = 333, None = 0, UnionTKConstruction = 133, AISingleStronghold = 170, UnionPass = 300, UnionFireTower = 141, HighBarricade = 105, SXTunnelIn = 159, WarFortress = 334, EnemyCamp = 114, UnionSiegeCampDualBuild = 1121, Catapult = 109, FoundationSG = 1021, UnionMSConstruction = 132, UnionJSConstruction = 131, TunnelExit = 139, IronChain = 196, UnionFortress = 140, ArrowTower = 104, HighBatteringRam = 110 }
CommonConst["StructureBaseLv"] = { [CommonConst["StructureType"]["Village"]] = 100, [CommonConst["StructureType"]["Acropolis"]] = 200, [CommonConst["StructureType"]["Hamlet"]] = 300, [CommonConst["StructureType"]["RichSoil"]] = 400, [CommonConst["StructureType"]["MilitaryCamp"]] = 500, [CommonConst["StructureType"]["RiverBank"]] = 600, [CommonConst["StructureType"]["CityCamp"]] = 700, [CommonConst["StructureType"]["Stronghold"]] = 800, [CommonConst["StructureType"]["CrusadePass"]] = 900, [CommonConst["StructureType"]["BarbarianOutpost"]] = 1000, [CommonConst["StructureType"]["EliteCamp"]] = 99000, [CommonConst["StructureType"]["Farmstead"]] = 99100, [CommonConst["StructureType"]["NewStronghold"]] = 800, [CommonConst["StructureType"]["QueGate"]] = 1100, [CommonConst["StructureType"]["FeiGe"]] = 1200, [CommonConst["StructureType"]["FeiGeBelongCity"]] = 1200, [CommonConst["StructureType"]["WaterMilitaryCamp"]] = 1300, [CommonConst["StructureType"]["WaterPort"]] = 1400 }
CommonConst["MapGridClickGroundStatus"] = { OnlyClickEvent = 3, Lock = 2, Normal = 1 }
CommonConst["FerryModuleType"] = { Level = 2, Normal = 1 }
CommonConst["FerryDirectionType"] = { Sawtooth = 2, Straight = 1 }
CommonConst["LevelType"] = { FinalLevel = 3, ExtraLevel2 = 7, InnerLevel = 4, SpecialFinalLevel = 5, BirthToResourceLevel = 2, BirthLevel = 1, ExtraLevel1 = 6 }
CommonConst["UIBuildType"] = { Military = 3, Construct = 1, Manor = 2 }
CommonConst["UIBuildState"] = { UpgradePreview = 2, ManorEnqueue = 9, ManorLevelMax = 11, ManorUpgradePreview = 12, ManorDuringUpgrade = 5, Construct = 1, ManorAfterQueueLevelMax = 10, UnionConstructionUpgradePreview = 14, DuringUpgrade = 3, UpgradeLimit = 6, UpgradeCostZero = 7, FullLevel = 4, UnionConstructionDuringUpgrade = 13, ManorUpgradable = 8 }
CommonConst["UIFindPathState"] = { Forage = 2, Suppress = 3, Normal = 1 }
CommonConst["RegionStatus"] = { FREE = 1, FULL = 3, CROWDED = 2 }
CommonConst["ResourceType"] = { IRON = 2, MIN = 1, WOOD = 1, FOOD = 4, MAX = 4, STONE = 3, NONE = 0 }
CommonConst["RelationTypeToTempCityFarmUIName"] = { [CommonConst["ResourceType"]["WOOD"]] = "LinChang", [CommonConst["ResourceType"]["STONE"]] = "ShiKuang", [CommonConst["ResourceType"]["IRON"]] = "TieKuang", [CommonConst["ResourceType"]["FOOD"]] = "NongTian" }
CommonConst["ReclamationMoneyTypes"] = { [1] = CommonConst["ResourceType"]["WOOD"], [2] = CommonConst["ResourceType"]["IRON"], [3] = CommonConst["ResourceType"]["STONE"], [4] = CommonConst["ResourceType"]["FOOD"] }
CommonConst["TaskStatus"] = { Finished = 2, Rewarded = 3, Accepted = 1 }
CommonConst["RoleTaskType"] = { SideQuest = 2, MainTask = 1, EngagedTaskWeekly = 6, TimelimitedTask = 8, DailyTask = 3, ActivityTask = 11, EngagedTaskDaily = 5 }
CommonConst["CurrencyType"] = { JADE = 1, GOLD = 2, COPPER = 3 }
CommonConst["StateType"] = { RESOURCE_STATE = 2, CAPITAL_STATE = 3, OTHER_STATE = 4, BORN_STATE = 1 }
CommonConst["OccupyBlockType"] = { PavingBlock = 2, Collect = 5, ResourceBlock = 1, SelfBuilding = 3, FarmBlock = 4 }
CommonConst["OccupyBlockUseType"] = { NORMAL = 1, DemolishBuilding = 2 }
CommonConst["BlockSpecialStatus"] = { Burning = 1, GrainElevatorEffect = 2 }
CommonConst["HarvestInterval"] = 60
CommonConst["ResourceStrType2Currency"] = { IRON = 11, FOOD = 13, WOOD = 12, STONE = 10, NONE = 13 }
CommonConst["ResourceType2CurrencyType"] = {}
for v_4, v_5 in pairs(CommonConst["ResourceStrType2Currency"]) do
    CommonConst["ResourceType2CurrencyType"][CommonConst["ResourceType"][v_4]] = v_5
end
CommonConst["GridColor"] = { Blue = 5, N_Green = 12, B_GREEN = 19, Gray = 16, GREEN = 1, SkyBlueUp = 18, Orange = 3, N_LightBlue = 11, N_Purple = 15, N_Red = 8, N_Pink = 7, B_Orange = 21, DeepYellow = 6, B_Blue = 22, N_Yellow = 9, B_RED = 20, MAX = 25, SkyBlue = 4, RED = 2, N_Orange = 10, Gray2 = 25, ICE = 23, Neutral = 17, N_Cyan = 13, B_SkyBlue = 24, N_DeepBlue = 14, NONE = 0 }
CommonConst["GridHoverColor"] = { Blue = 4, Min = 1, Red2 = 2, Green = 3, Max = 4, RedSelect = 5, Red1 = 1, None = 0 }
CommonConst["NationColorStartIdx"] = 6
CommonConst["GridColorType"] = { Pure = 2, DynamicTerrain = 5, Terrain = 6, ColorFoundation = 7, Foundation = 4, Build = 3, Normal = 1 }
CommonConst["LineColor"] = { Orange = 4, N_Green = 12, PullOUT_MY_GREEN = 16, DarkOrange = 6, N_Red = 8, PullOut_OTHER_GREY = 17, B_BLUE = 20, N_LightBlue = 11, N_Purple = 15, B_GREEN = 18, N_Pink = 7, B_Orange = 21, GREEN = 1, B_PullOut_MY_GREEN = 22, N_Yellow = 9, B_RED = 19, B_MARCH_AI = 25, SkyBlue = 5, RED = 2, N_Orange = 10, MAX = 26, BLUE = 3, N_Cyan = 13, MARCH_AI = 24, B_SkyBlue = 23, N_DeepBlue = 14, NONE = 0 }
CommonConst["ArmyLineSpecialTag"] = { JiLueCampAILegion = 1, Normal = 0 }
CommonConst["LineType"] = { WitchcraftEffect = 20, NewSupplyRange = 15, FloodRange = 22, CampBindChain = 18, NotConnect = 8, TowerFireSignal = 19, UnionTag = 6, EasterEggGrid = 17, SupplyRangeEffect = 13, Min = 1, CityRange = 10, RangeBorder = 14, ScorchedEarthEffect = 21, IronChainLink = 30, FastMarchLine = 28, TacticsRangeBorder = 27, PreViewGrid = 3, SupplyAddition = 12, GridLine = 2, TacticsRange = 26, GridFlag = 4, GridRange = 5, StraightLine = 1, FireStrategy = 11, Max = 31, CombineSupplyRange = 16, GridRangePreview = 9, Reclamation = 7, GridCommonEffect = 24, TacticsLine = 25, FordBorder = 29, HeavyWallLink = 31, GridTag = 23 }
CommonConst["LineLayer"] = { Common = 1, Min = 1, Supply = 2, Tactics = 4, CityRange = 3, TacticsMoveCity = 5, Max = 5 }
CommonConst["ClientArmyCmdType"] = { DelUnionTag = 52, CancelWar = 14, CollectResource = 19, Repair = 106, VolunteerVisit = 91, BrotherJoinSuppressCamp = 84, InnerCollect = 56, CloseForage = 78, PostForageTask = 15, Attack = 1, BlockRefresh = 22, InnerBuild = 53, Entrust = 71, BlockUpgrade = 75, PrepareWar = 12, Treatment = 20, Catapult = 61, SpatialJump = 99, ForageTask = 17, CityLegionAttackCity = 72, BrotherSuppressEnemy = 83, ChangeQimenAuth = 136, Garrison = 3, TownPortal = 85, JoinSuppressCamp = 32, Stealth = 65, GetArmy = 7, CreateUnionTag = 50, FastHelp = 127, CityManage = 31, VolunteerSetUp = 93, DesignatedArmsBuff1 = 114, HospitalSetUp = 96, DeclareWar = 13, ControlTrebuchet = 86, AddHealRate = 98, Strategies = 64, InnerUpgrade = 54, ChangeFightJusticeAuth = 100, Mass = 6, ChangeMedicalLodgeAuth = 101, DesignatedArmsBuff0 = 113, CancelSetUpNation = 58, LevelUp = 10, PolicyAssist = 105, Challenge = 121, Construction = 9, BreakThrough = 107, Charge = 108, Task = 4, ReConstruction = 109, ArmyGroup = 70, TrebuchetStop = 90, CityLegionMarch = 73, GetRedif = 112, MoveNation = 79, TunnelManager = 102, Appearance = 95, OrganizeTeam = 115, CounterAttack = 110, AttackCity = 8, Dash = 119, Remould = 120, WheatFieldHarvest = 190, Recuperation = 23, GetResourceCoin = 111, HospitalVisit = 94, Witchcraft = 124, WitchcraftTransport = 125, Appointment = 59, CancelAppointment = 60, VolunteerSupplement = 92, ForcedMarch = 123, StoreWater = 132, DischargeWater = 133, MemberManage = 122, CancelMoveNation = 80, BrotherMass = 81, FloodWater = 134, Qimen = 135, Settle = 29, BrotherTransfer = 82, StealthAmbush = 141, ReleaseRenxin = 145, AddMedicalNum = 146, Engineering = 148, FireSignal = 126, Sweep = 76, Transfer = 5, TrebuchetGetAway = 89, TransportForage = 63, MoveCity = 30, SupplyForage = 21, AIHosting = 200, GranaryReload = 97, BlockExploit = 74, PredetermineAttackCity = 62, YinSheChuDong = 189, StartForage = 77, EditUnionTag = 51, AIAction = 131, GetBlockDefender = 149, TunnelPortal = 104, TrebuchetShoot = 88, SuppressEnemy = 11, CancelForageTask = 16, InnerDemolish = 55, SeekHelp = 118, TrebuchetReload = 87, March = 2, AddHoldOnAndWaitForHelpBuff = 147, Reclamation = 18, SetUpNation = 57, TunnelCityEntry = 103 }
CommonConst["TacticsCmdType"] = { Garrison = 4, Forbit = 5, Transfer = 3, Max = 7, Build = 6, DotAttack = 2, Attack = 1, MoveCity = 7, None = 0 }
CommonConst["TacticalCommandType"] = { Manifesto = 4, DraftCommission = 3, ForageTransport = 2, PVECrusade = 5, FreeDrawing = 1 }
CommonConst["TacticsTimeType"] = { Limit = 2, Long = 1 }
CommonConst["TacticalCommandTypeColor"] = { [CommonConst["TacticalCommandType"]["ForageTransport"]] = "#b4c0cc", [CommonConst["TacticalCommandType"]["DraftCommission"]] = "#e0d19d", [CommonConst["TacticalCommandType"]["Manifesto"]] = "#FFFFFF" }
CommonConst["TacticsDrawType"] = { Free = 1, LinkLine = 2, MoveCity = 3, None = 0 }
CommonConst["TacticsColorType"] = { Max = 6, None = 0 }
CommonConst["TacticsColorRGB"] = { [1] = { 255, 184, 102 }, [2] = { 133, 230, 133 }, [3] = { 255, 124, 117 }, [4] = { 133, 204, 255 }, [5] = { 196, 147, 230 }, [6] = { 255, 231, 133 } }
CommonConst["TacticsColorRGB_BLD"] = { [1] = { 255, 112, 41 }, [2] = { 19, 191, 134 }, [3] = { 255, 240, 240 }, [4] = { 117, 159, 255 }, [5] = { 229, 194, 255 }, [6] = { 255, 237, 163 } }
CommonConst["TacticsPartType"] = { Group = 2, Union = 1, Max = 3, Personal = 3 }
CommonConst["TacticsCommentType"] = { Suggest = 3, Info = 2, Cmd = 1 }
CommonConst["TacticsInfoType"] = { Mass = 1, Fire = 4, UnderAttack = 5, Battle = 3, Max = 5, Build = 2, None = 0 }
CommonConst["TacticsInfoTypeColor"] = { [CommonConst["TacticsInfoType"].Mass] = "#ffb866", [CommonConst["TacticsInfoType"]["Build"]] = "#ffb866", [CommonConst["TacticsInfoType"].Battle] = "#ffb866", [CommonConst["TacticsInfoType"].Fire] = "#e55d4e", [CommonConst["TacticsInfoType"]["UnderAttack"]] = "#e55d4e" }
CommonConst["TacticsInfoTypeColor_BLD"] = { [CommonConst["TacticsInfoType"].Mass] = "#66ccff", [CommonConst["TacticsInfoType"]["Build"]] = "#66ccff", [CommonConst["TacticsInfoType"].Battle] = "#66ccff", [CommonConst["TacticsInfoType"].Fire] = "#ffc847", [CommonConst["TacticsInfoType"]["UnderAttack"]] = "#ffc847" }
CommonConst["TacticsCmdGirdRange"] = 8
CommonConst["CBlockDetailType"] = { PlayerName = 1, RankInfo = 7, OccupyInfo = 6, ArmyInfo = 3, SplitLine = 2, ProtectTime = 4, ResInfo = 5 }
CommonConst["BATTLEOBJECTMATCHTYPE"] = { PVP = 1, TOWER = 101, TRAP = 103, PVSP = 11, PVAR = 7, PVSHTO = 12, PVDM = 16, FIRE = 102, PVGAE = 14, PVCGE = 3, TREBUCHET = 104, PVTO = 6, FIRETOBUILD = 105, PVSCE = 9, PVSG = 15, PVSE = 5, PVFF = 8, PVC = 100, PVTO_STORY = 13, PVEPD = 10, PVBE = 2, PVCE = 4 }
CommonConst["NotSceneBattleObjectMatchType"] = { [CommonConst["BATTLEOBJECTMATCHTYPE"]["PVAR"]] = true, [CommonConst["BATTLEOBJECTMATCHTYPE"]["PVC"]] = true, [CommonConst["BATTLEOBJECTMATCHTYPE"]["PVTO"]] = true, [CommonConst["BATTLEOBJECTMATCHTYPE"]["PVEPD"]] = true, [CommonConst["BATTLEOBJECTMATCHTYPE"]["PVSHTO"]] = true, [CommonConst["BATTLEOBJECTMATCHTYPE"]["PVTO_STORY"]] = true, [CommonConst["BATTLEOBJECTMATCHTYPE"]["PVSG"]] = true, [CommonConst["BATTLEOBJECTMATCHTYPE"]["PVDM"]] = true }
CommonConst["NotSendToBattleReportServer"] = { [CommonConst["BATTLEOBJECTMATCHTYPE"]["PVAR"]] = true, [CommonConst["BATTLEOBJECTMATCHTYPE"]["PVSHTO"]] = true, [CommonConst["BATTLEOBJECTMATCHTYPE"]["PVTO_STORY"]] = true, [CommonConst["BATTLEOBJECTMATCHTYPE"]["PVDM"]] = true }
CommonConst["BATTLEBUSINESSDIVISIONTYPE"] = { OTHER = 2, SCENE = 1 }
CommonConst["SeasonStorageActionType"] = { TakeOut = 1, TakeBack = 2 }
CommonConst["BATTLEBUSINESSPROCESSINGNUM"] = 5
CommonConst["BATTLEBUSINESSPROCESSINGSCENERATIO"] = 0.8
CommonConst["HeroAttrList"] = { "might", "intelligence", "defence", "speed", "siege" }
CommonConst["HeroAttrAPList"] = { "mightAP", "intelligenceAP", "defenceAP", "speedAP", "siegeAP" }
CommonConst["NpcArmyId"] = -100000
CommonConst["NpcGroupId"] = -100000
CommonConst["NpcArmyType"] = { RebelArmy = 12, TribeArmy = 14, Defend = 3, FarmFight = 6, Suppress = 5, ReliefForce = 10, TowerEnemy = 7, SwordGuardAttacker = 16, Carrier = 8, Normal = 1, SwordGuardDefender = 17, BarbarianArmy = 13, AIArmy = 11, Garrsion = 2, BlockDefender = 4, FarmsteadArmy = 15, Fake = 9 }
CommonConst["UnionRelationOp"] = { Submit = 1, Dismiss = 2 }
CommonConst["UnionOfficialType"] = { CityOwner = 8, ZheChongGeneral = 14, NoUnion = -1, Leader = 1, CommanderOfTheLegion = 7, XiaJunGeneral = 11, DeputyLeader = 2, ShangJunGeneral = 9, Diplomat = 6, HuBenGeneral = 16, ZhongJunGeneral = 10, YingYangGeneral = 15, MilitaryAdviser = 5, ZhuJunGeneral = 13, DianJunGeneral = 12, DeputyLeader3 = 4, DeputyLeader2 = 3, Member = 0 }
CommonConst["UnionOfficialClass"] = { Leader = 1, General = 5, MilitaryAdviser = 3, Diplomat = 4, DeputyLeader = 2, None = 0 }
CommonConst["AccessType"] = { Diplomacy = 2, Manager = 1, Command = 6, Mail = 5, City = 3, Build = 4 }
CommonConst["UnionMoney"] = { UnionFund = 802, UnionGloryScore = 806, UnionRage = 804, UnionForage = 803, UnionIron = 801, UnionWaterTech = 805 }
CommonConst["UnionOfficialSalaryState"] = { NotReceived = 2, Received = 3, None = 1 }
CommonConst["UnionBonusSourceType"] = { Auction = 2, SuppressCamp = 1, Purchase = 3 }
CommonConst["UnionBonusProcessState"] = { WaitToDistribute = 2, Distributing = 3, None = 1 }
CommonConst["UnionMemberBonusState"] = { NotReceived = 2, Received = 3, None = 1 }
CommonConst["UnionBonusMoneyType"] = 7
CommonConst["UnionOfficialSalaryMoneyType"] = 7
CommonConst["UnionBonusDistributeTypeNum"] = 3
CommonConst["UnionAuctionType"] = { BuyOut = 2, Auction = 1 }
CommonConst["UnionAuctionItemState"] = { NotStart = 1, FinishAndUnSaled = 5, OnAuction = 2, PurchaseSaled = 6, Purchasable = 3, Saled = 4 }
CommonConst["UnionAuctionState"] = { PreLook = 1, Finish = 4, OnAuction = 2, Purchasable = 3, None = 0 }
CommonConst["UnionAuctionDealState"] = { AvatarPreRemoveForAuction = 1, UnionAuctionItemSend = 4, AvatarPreRemoveForPurchasable = 2, UnionBidSuccess = 3 }
CommonConst["UnionOfficialTypePriority"] = {}
CommonConst["UnionOfficialTypePriority"][CommonConst["UnionOfficialType"]["Leader"]] = 1
CommonConst["UnionOfficialTypePriority"][CommonConst["UnionOfficialType"]["DeputyLeader"]] = 2
CommonConst["UnionOfficialTypePriority"][CommonConst["UnionOfficialType"]["DeputyLeader2"]] = 2
CommonConst["UnionOfficialTypePriority"][CommonConst["UnionOfficialType"]["DeputyLeader3"]] = 2
CommonConst["UnionOfficialTypePriority"][CommonConst["UnionOfficialType"]["MilitaryAdviser"]] = 3
CommonConst["UnionOfficialTypePriority"][CommonConst["UnionOfficialType"]["Diplomat"]] = 4
CommonConst["UnionOfficialTypePriority"][CommonConst["UnionOfficialType"]["CommanderOfTheLegion"]] = 5
CommonConst["UnionOfficialTypePriority"][CommonConst["UnionOfficialType"]["CityOwner"]] = 6
CommonConst["UnionOfficialTypePriority"][CommonConst["UnionOfficialType"]["ShangJunGeneral"]] = 7
CommonConst["UnionOfficialTypePriority"][CommonConst["UnionOfficialType"]["ZhongJunGeneral"]] = 8
CommonConst["UnionOfficialTypePriority"][CommonConst["UnionOfficialType"]["XiaJunGeneral"]] = 9
CommonConst["UnionOfficialTypePriority"][CommonConst["UnionOfficialType"]["DianJunGeneral"]] = 10
CommonConst["UnionOfficialTypePriority"][CommonConst["UnionOfficialType"]["ZhuJunGeneral"]] = 11
CommonConst["UnionOfficialTypePriority"][CommonConst["UnionOfficialType"]["ZheChongGeneral"]] = 12
CommonConst["UnionOfficialTypePriority"][CommonConst["UnionOfficialType"]["YingYangGeneral"]] = 13
CommonConst["UnionOfficialTypePriority"][CommonConst["UnionOfficialType"]["HuBenGeneral"]] = 14
CommonConst["UnionOfficialTypePriority"][CommonConst["UnionOfficialType"]["Member"]] = 10000
CommonConst["UnionLogType"] = { CampSelect = 11, NpcCity = 9, FriendlyTransfer = 8, Harvest = 7, ForageType = 4, PacifyTribe = 10, Manage = 5, Profession = 3, FriendlyBuild = 6, AttackCityType = 2, MemberType = 1 }
CommonConst["UnionLogType2Name"] = {}
for v_4, v_5 in pairs(CommonConst["UnionLogType"]) do
    CommonConst["UnionLogType2Name"][v_5] = v_4
end
CommonConst["UnionLogEventType"] = { CampSelectChooseCamp = 69, CloseCity = 50, TacticalAuthChange = 57, CreateUnionTag = 54, DelCityAppoint = 51, Trap = 25, AbandonUnionSelfBuild = 48, CancelDeclareWar = 19, DevolvePaperHorse = 41, OccupyAvatarMainCity = 67, Fire = 23, ConstructUnionBuild = 38, PVECrusadeCancel = 60, PVECrusadeModifyOpenTime = 59, Harvest = 44, Treatment = 28, UseHengJiang = 64, ForageTaskEndOverLimit = 17, RefuseFriendlyUnion = 34, UseUnionSmokeSignal = 40, Stealth = 29, CreateForageTask = 13, DemolishEnemyUnionBuild = 68, GiveCityAccess = 11, CampSelectAutoChooseCamp = 70, PVECrusadeSetOpenTime = 58, Export = 43, CreateLegion = 4, DeclareWar = 18, KickOutUnion = 3, AbandonUnionBuild = 39, JoinUnion = 1, PVECrusadeUnionNpcBuffChange = 61, Construction = 42, StopForageUse = 52, SiegeEngines = 27, Extinguish = 24, CancelHengJiang = 65, AgreeFriendlyUnion = 33, ApplyFriendlyUnion = 31, AttackCity = 7, BeAttackedCity = 8, UseHengJiangSuccess = 66, Pillage = 45, ChangeLegionLeader = 10, BuyUnionGift = 20, ActivateSecretAttack = 63, DisbandLegion = 5, ForageTaskCancel = 16, RenameLegion = 6, SupplyForage = 22, CreateUnion = 9, ForageTaskResume = 15, TakeBackCityAccess = 12, UseTribeSkill = 62, StartForageUse = 53, LeaveUnion = 2, MoveMainCityApproved = 56, DelUnionTag = 55, StealthAmbush = 46, DelFriendlyUnion = 32, Reclamation = 21, InFalse = 30, AbandonUnionConstructBuild = 49, UseExchangeWarStrategy = 71, ForageTaskEnd = 14, UnionTransferBuild = 47, Suspicious = 26 }
CommonConst["UnionLogEvenType2Name"] = {}
for v_4, v_5 in pairs(CommonConst["UnionLogEventType"]) do
    CommonConst["UnionLogEvenType2Name"][v_5] = v_4
end
CommonConst["CloseCityState"] = { Prepare = 1, Working = 2, None = 0 }
CommonConst["PullOutType"] = { LastCoord = 2, AvatarCity = 3, Normal = 1 }
CommonConst["PullOutReason"] = { InVehicleChangeUnionId = 2, HeroBecomInvalid = 4, BattleFailed = 1, BeAttackInMainCity = 3 }
CommonConst["NormalBlockRange"] = 2
CommonConst["WaitQueueEmptyId"] = -1
CommonConst["BRInterval"] = 1
CommonConst["TriggerBattleType"] = { SAME_BLOCK = 1, ANOTHER_BLOCK = 2 }
CommonConst["CommandTaskType"] = { Common = 1, AtkCity = 2, None = 0 }
CommonConst["CommandTaskTypeName"] = {}
CommonConst["CommandTaskTypeName"][CommonConst["CommandTaskType"]["Common"]] = 1
CommonConst["CommandTaskState"] = { Confirm = 2, Create = 1, ConfirmComplete = 3, None = 0 }
CommonConst["CommandTaskInsCodeType"] = { AtkCity = 5, GarrisonArea = 3, EncampArea = 4, Assembly = 1, MarchRoute = 2, AtkNormal = 6, None = 0 }
CommonConst["InsCodeName"] = {}
CommonConst["InsCodeName"][CommonConst["CommandTaskInsCodeType"]["Assembly"]] = 1
CommonConst["InsCodeName"][CommonConst["CommandTaskInsCodeType"]["MarchRoute"]] = 2
CommonConst["InsCodeName"][CommonConst["CommandTaskInsCodeType"]["GarrisonArea"]] = 3
CommonConst["InsCodeName"][CommonConst["CommandTaskInsCodeType"]["EncampArea"]] = 4
CommonConst["InsCodeName"][CommonConst["CommandTaskInsCodeType"]["AtkCity"]] = 5
CommonConst["InsCodeName"][CommonConst["CommandTaskInsCodeType"]["AtkNormal"]] = 6
local imagePath = { [CommonConst["CommandTaskInsCodeType"]["Assembly"]] = "jijiedian", [CommonConst["CommandTaskInsCodeType"]["MarchRoute"]] = "xingjunluxian", [CommonConst["CommandTaskInsCodeType"]["GarrisonArea"]] = "zhushou", [CommonConst["CommandTaskInsCodeType"]["EncampArea"]] = "zhaying", [CommonConst["CommandTaskInsCodeType"]["AtkCity"]] = "gongcheng", [CommonConst["CommandTaskInsCodeType"]["AtkNormal"]] = "jingong" }
CommonConst["InsCodeImage"] = imagePath
CommonConst["MailType"] = { BDIPMail = 30, Decree = 1, NormalTemple = 5, Command = 10, GmMail = 20, Legion = 3, Union = 2, DefaultTemple = 4 }
CommonConst["MailType2Name"] = {}
for v_5, v_6 in pairs(CommonConst["MailType"]) do
    CommonConst["MailType2Name"][v_6] = v_5
end
CommonConst["MailCategory"] = { Decree = 1, Union = 2, Notice = 5, Collect = 6, System = 4, Legion = 3 }
CommonConst["MailCategory2Name"] = {}
for v_5, v_6 in pairs(CommonConst["MailCategory"]) do
    CommonConst["MailCategory2Name"][v_6] = v_5
end
CommonConst["MailTypeBelongCategory"] = {}
CommonConst["MailTypeBelongCategory"][CommonConst["MailType"]["Decree"]] = CommonConst["MailCategory"]["Decree"]
CommonConst["MailTypeBelongCategory"][CommonConst["MailType"]["Command"]] = CommonConst["MailCategory"]["System"]
CommonConst["MailTypeBelongCategory"][CommonConst["MailType"]["Union"]] = CommonConst["MailCategory"]["Union"]
CommonConst["MailTypeBelongCategory"][CommonConst["MailType"]["Legion"]] = CommonConst["MailCategory"]["Legion"]
CommonConst["BlockInStatus"] = { InWar = 1, Normal = 0 }
CommonConst["BlockStep"] = { CrossState = 5, Abandon = 2, ResourceChanging = 8, Reclamation = 3, NotConnect = 4, Renxin = 7, ResourceChanged = 9, Protect = 1, UnionAbandon = 6, Normal = 0 }
CommonConst["CannotAddBuildBlock"] = { [CommonConst["BlockStep"]["ResourceChanging"]] = true, [CommonConst["BlockStep"]["ResourceChanged"]] = true }
CommonConst["BlockStepMain"] = { [CommonConst["BlockStep"]["Normal"]] = 1, [CommonConst["BlockStep"]["Protect"]] = 1, [CommonConst["BlockStep"]["Abandon"]] = 1, [CommonConst["BlockStep"]["UnionAbandon"]] = 1 }
CommonConst["BlockEventStatus"] = { OTHER = 3, GARRISON = 1, INSTRUCT = 2 }
CommonConst["DefaultTeamFormationId"] = 101
CommonConst["PackageType"] = { Enlighten = 5, COMMON = 2, WenDingSelfSelect = 6, TokenPoint = 3, MidSettle = 4, FAMOUS = 1 }
CommonConst["SelectHeroUI"] = { EVOLUTION = 1, AWAKE = 2 }
CommonConst["HEROMAXNUM"] = 300
CommonConst["SupplyLineState"] = { Destroy = 2, Create = 1 }
CommonConst["SupplyQuadNodeType"] = { Build = 2, Army = 1 }
CommonConst["CityStatus"] = { NORMAL = 0, CAPITAL = 3, COUNTYSEAT = 1, OUTDOOR = 4, STRONGHOLD = 6, ROYALCITADEL = 5, STATECAPITAL = 2 }
CommonConst["CityStatusAll"] = { NORMAL = 0, CAPITAL = 4, COUNTYSEAT = 1, BORNSTATECAPITAL = 2, RESOURCESTATECAPITAL = 3 }
CommonConst["SeasonSettleReqType"] = { Silent = 2, OnlyData = 3, Normal = 1 }
CommonConst["SeasonSettleState"] = { UnionSettle = 4, End = 5, NotStart = 1, StartWork = 3, GetInfos = 2 }
CommonConst["PreSeasonSettleState"] = { NotStart = 1, End = 4, StartWork = 3, GetOccupyInfos = 2 }
CommonConst["InfluenceSeasonSettleState"] = { UnionSettle = 8, End = 9, SolveCaneHaveExtraQuotaMemberUnionIdList = 4, NotStart = 1, GetUnionExtraQuotaMembers = 5, WriteAllSettleResult = 7, StartWork = 3, GetAllSettleQuatoMembers = 6, GetInfos = 2 }
CommonConst["SeasonSettleStateV2"] = { NotStart = 1, End = 6, UnionSettle = 5, StartWork = 3, WriteAllSettleResult = 4, GetInfos = 2 }
CommonConst["SeasonSettleStateV3"] = { NotStart = 1, End = 6, UnionSettle = 5, StartWork = 3, WriteAllSettleResult = 4, GetInfos = 2 }
CommonConst["FactionScenarioEnding"] = { Ending82 = 82, Ending83 = 83, Ending5 = 5, Ending84 = 84, Ending2 = 2, Ending92 = 92, Ending101 = 101, Ending102 = 102, Ending4 = 4, Ending91 = 91, Ending81 = 81, Ending1 = 1, Ending3 = 3, None = 0 }
CommonConst["FactionEnding"] = { LoseBig = 101, WinSmall = 2, LoseSmall = 102, WinBig = 1 }
CommonConst["FactionScenarioEndingCalcType"] = { S10 = 4, S8 = 2, S7 = 1, S9 = 3 }
CommonConst["SettleType"] = { Default = 1, WithAIProgress = 8, UnionCityQuota = 4, DefenseFaction = 10, FactionUnionRank = 6, MultiPhaseFaction = 5, Faction = 3, PeriodSettle = 7, Union2Faction = 9, Influence = 2 }
CommonConst["SeasonSettleRewardType"] = { Default = 1, DependOnPeriodSettle = 7, DependOnFactionCenterCity = 5, DependOnFaction = 3, DependOnUnionRank = 2, DependOnFactionUnionRank = 6, DependOnAIProgress = 8, DependOnUnion2Faction = 9, DependOnDefenseFaction = 10, DependOnCity = 4 }
CommonConst["SeasonRewardType"] = { SecondGroup = 2, FirstGroup = 1, SecondGroup2 = 3 }
CommonConst["SeasonRewardPackageItemType"] = { ZHULU = 2, BAYE = 1 }
CommonConst["SeasonSettlePlayerState"] = { Settled = 2, Finished = 3, NotSettled = 1 }
CommonConst["SettleRewardGetType_S16"] = { UnionWending = 4, OfficialWending = 1, ZhuLu = 9, FactionWending1 = 3, FactionWending2 = 5, FactionBaye1 = 6, FactionBaye2 = 8, LeaderWending = 2, UnionBaye = 7 }
CommonConst["SEASON_CONTRIBUTE_VERSION"] = 1
CommonConst["SeasonContri"] = { SiegeForOther = 5, Feat = 1, SiegeForNaturalBuild = 9, SiegeForWhiteNpcCity = 4, TotalScore = 1000, SiegeForRedNpcCity = 3, KillWhiteNpcCityTroop = 7, OccupyRedBlock = 2, KillAvatarCityTroop = 8, PersonScore = 1001, KillRedNpcCityTroop = 6 }
CommonConst["SeasonContriNew"] = { TotalScore = 1000, PeriodRankReward = 6, KillTroop = 5, FoodEscortTask = 8, PersonScore = 1001, SiegeNpcCity = 2, SiegeOthers = 3, Feat = 1, Occupy = 4, CollectOnFarmstead = 7 }
CommonConst["SeasonContriCalcType"] = { NormalAdd = 1, TwoParamAdd = 2 }
CommonConst["RoleCancelStatus"] = { Canceling = 1, CancelFinish = 2, CancelFinishForever = 3, Normal = 0 }
CommonConst["ServerAccountCheckState"] = { ContinueCreate = 2, LoginOrCreate = 5, ErrorAndDel = 6, CreateNewAvatar = 1, Error = 4, Login = 3 }
CommonConst["RoleInAccountState"] = { HaveOnlyZeroRole = 2, ERROR = 5, HaveOnlyNoZeroRole = 3, HaveAll = 4, HaveNoRole = 1 }
CommonConst["AtkCityRankLen"] = 3
CommonConst["AvatarCityStartId"] = 200000000000000
CommonConst["AvatarMainCityIdPrefix"] = 100000000000000
CommonConst["CostEnergyType"] = { Battle = 1, FarmBattle = 2, Training = 3, Normal = 0 }
CommonConst["edgesName"] = { "D0", "D0E0", "E0F0", "E0F1", "F0E0", "F0E1", "F0A0", "A0", "A0B0", "B0C0", "B0C1", "C0B1", "C0B0", "C0D0" }
local edges = { [1] = {}, [2] = {}, [3] = {}, [4] = {}, [5] = {}, [6] = {}, [7] = {}, [8] = {}, [9] = {}, [10] = {}, [11] = {}, [12] = {}, [13] = {}, [14] = {} }
edges[1][1] = 0
edges[2][1] = 0
edges[2][6] = 0
edges[3][6] = 0
edges[3][5] = 0
edges[4][6] = 0
edges[4][5] = 1
edges[5][5] = 0
edges[5][6] = 0
edges[6][5] = 0
edges[6][6] = 1
edges[7][5] = 0
edges[7][4] = 0
edges[8][4] = 0
edges[9][4] = 0
edges[9][3] = 0
edges[10][3] = 0
edges[10][2] = 0
edges[11][3] = 0
edges[11][2] = 1
edges[12][3] = 1
edges[12][2] = 0
edges[13][2] = 0
edges[13][3] = 0
edges[14][2] = 0
edges[14][1] = 0
CommonConst["edges"] = edges
CommonConst["RoleType"] = { XJ = 2, MIN = 1, TK = 1, YX = 6, JS = 4, MAX = 6, YZ = 5, MS = 3, None = 0 }
CommonConst["SupRoleType"] = { YZM = 50, XJM = 20, YXM = 60, JSM = 40, TKM = 10, MSM = 30, None = 0 }
CommonConst["RoleTypeToS3Build"] = { [CommonConst["RoleType"]["TK"]] = CommonConst["StructureType"]["GrainStorage"], [CommonConst["RoleType"]["XJ"]] = CommonConst["StructureType"]["FightJusticeConstruction"], [CommonConst["RoleType"]["JS"]] = CommonConst["StructureType"]["Trebuchet"], [CommonConst["RoleType"]["YZ"]] = CommonConst["StructureType"]["MedicalLodge"] }
CommonConst["RoleTypeToS3SelectColor"] = { [CommonConst["RoleType"]["TK"]] = "#DDB0574C", [CommonConst["RoleType"]["XJ"]] = "#EF877F4C", [CommonConst["RoleType"]["MS"]] = "#7AA5F54C", [CommonConst["RoleType"]["JS"]] = "#EB96644C", [CommonConst["RoleType"]["YZ"]] = "#8DF5C14C", [CommonConst["RoleType"]["YX"]] = "#8B88D84C" }
CommonConst["RoleTypeToS3UnSelectColor"] = { [CommonConst["RoleType"]["TK"]] = "#E7BE6B4C", [CommonConst["RoleType"]["XJ"]] = "#E98D854C", [CommonConst["RoleType"]["MS"]] = "#8CAEEC4C", [CommonConst["RoleType"]["JS"]] = "#F3B8964C", [CommonConst["RoleType"]["YZ"]] = "#8BEABA4C", [CommonConst["RoleType"]["YX"]] = "#ADA9FF4C" }
CommonConst["RoleTypeNum"] = 6
CommonConst["RoleTypeEnglishName"] = { [CommonConst["RoleType"].None] = "None", [CommonConst["RoleType"]["TK"]] = "sicang", [CommonConst["RoleType"]["XJ"]] = "zhenjun", [CommonConst["RoleType"]["MS"]] = "qizuo", [CommonConst["RoleType"]["JS"]] = "tiangong", [CommonConst["RoleType"]["YZ"]] = "qingnang", [CommonConst["RoleType"]["YX"]] = "shenxing" }
CommonConst["BlockInStatus"]["InWar"] = 2
CommonConst["GroupType"] = { SHU = 2, WU = 3, WEI = 1, QUN = 4 }
CommonConst["ManorScheduleMaxNum"] = 2
CommonConst["ScheduleOperateType"] = { ACCELERATE = 1, CANCEL = 2, FINISHDIRECTLY = 3 }
CommonConst["ManorTimer"] = { Garrison = 3, Building = 5, Conscription = 2, Occupy = 4, Upgrade = 1 }
CommonConst["ConscriptionResult"] = { NORMAL = 1, VIP = 4, CANCEL = 2, INTERRUPT = 3 }
CommonConst["ManorPlaceMode"] = { NORMAL = 1, PLACE = 2 }
CommonConst["ManorStage"] = { Idle = 1, PreBuild = 2 }
CommonConst["ManorEffectType"] = { BuildSuccess = 4, FarmFightFailed = 5, UpgradeSuccessBig = 3, FarmFightSuccess = 1, UpgradeSuccessSmall = 2 }
CommonConst["ManorBuildingStage"] = { Waiting = 5, Building = 4, Idle = 1, Selected = 2, Upgrading = 6, PreBuild = 3 }
CommonConst["ManorBuildingState"] = { UNABLE = 3, COMPLETE = 4, QUEUEFULL = 5, ENQUEUEABLE = 1, BUILDABLE = 2 }
CommonConst["ManorGridMap"] = { Hieght = 150, Width = 150 }
CommonConst["BuildingType"] = { FarmLandFood = 3, Building = 4, FarmLandIron = 1, FarmLandWood = 0, FarmLandStone = 2 }
CommonConst["SuppressType"] = { FightMarch = 3, FightJoined = 8, AssemblyMarch = 2, Assembly = 1, Fighting = 4, Destroy = 6, FightPrepare = 7, FightFailed = 5 }
CommonConst["ManorBuildingID"] = { JunWangDian = 1, trainStation = 11, barrack = 12, Conscription = 3 }
CommonConst["ConstructionId2Name"] = { [1001] = "camp" }
CommonConst["TowerState"] = { SelectHero = 1, Failed = 3, InTower = 2, Closed = 4 }
CommonConst["TowerBoxState"] = { Rewarded = 3, Available = 2, Lock = 1 }
CommonConst["TowerNodeState"] = { IsLock = 3, Passed = 2, CanOperate = 1, Invalid = 5, Rewarded = 4 }
CommonConst["TowerNodeType"] = { Batte = 1, Event = 2, Empty = 3 }
CommonConst["TowerBattleTeam"] = { Our = 1, Enemy = 2 }
CommonConst["SHTowerNodeState"] = { IsLock = 3, Passed = 2, CanOperate = 1, Invalid = 5, Rewarded = 4 }
CommonConst["SkillUsage"] = { MailLineUpAssistant = 11, SHTower = 9, Arena = 2, ArenaAddSupport = 5, SwordGuard = 12, SwordGuardPreview = 13, LineupAssistantPreview = 7, LineupAssistant = 6, ArenaPreview = 4, ArenaChooseTrick = 8, Preview = 3, GVGOuterPrepare = 10, Normal = 1 }
CommonConst["HideKnotFateUsageSet"] = { [CommonConst["SkillUsage"]["Arena"]] = true, [CommonConst["SkillUsage"]["ArenaPreview"]] = true, [CommonConst["SkillUsage"]["GVGOuterPrepare"]] = true, [CommonConst["SkillUsage"]["LineupAssistant"]] = true, [CommonConst["SkillUsage"]["LineupAssistantPreview"]] = true, [CommonConst["SkillUsage"]["MailLineUpAssistant"]] = true }
CommonConst["HeroLibraryUsage"] = { Library = 1, Equip = 5, AddPoint = 3, Story = 6, EquipSlot = 7, Skin = 4, Normal = 2 }
CommonConst["HeroLibraryMode"] = { Default = 1, Preview = 2 }
CommonConst["EquipPanelState"] = { Horse = 2, Equip = 1 }
CommonConst["ITEM_SEND_TYPE"] = { BACKPACK = 1, STORAGE = 2 }
CommonConst["HeroDetailUsage"] = { Arena = 2, ArenaPreview = 3, Normal = 1 }
CommonConst["HeroUsage"] = { Train = 2, Normal = 1 }
CommonConst["TowerBattleResult"] = { Lose = 2, Win = 1 }
CommonConst["BattleResult"] = { Error = -1, Lose = 2, Draw = 0, Win = 1 }
CommonConst["TowerEventType"] = { SelectBuff = 1, RecoverTroop = 2, RandomBuff = 3 }
CommonConst["ArenaState"] = { Ended = 6, DrawCard = 2, KnockoutMatch = 5, PointMatchReady = 4, PointMatch = 3, Prepare = 1 }
CommonConst["ArenaCompetitionState"] = { KnockoutMatchRound1 = 3, KnockoutMatchRound2 = 4, KnockoutMatchRound4 = 6, KnockoutMatchRound3 = 5, End = 7, PointMatch = 2, None = 1 }
CommonConst["DraftRank"] = { Level2 = 2, Level3 = 3, LevelMax = 3, Level1 = 1, LevelMin = 1 }
CommonConst["ArenaBattleState"] = { Settlement = 5, InBattle = 4, WaitSoulData = 2, SoulDataReady = 3, Init = 1 }
CommonConst["AttrsTransType"] = { SceneBuild = 1, Soul = 0 }
CommonConst["ProtoMessageLimit"] = { RPCGetAllAvatarHero = 40, RPCGetAllMentionInfo = 1000, RPCGetAllUnionSimpleInfo = 50, RPCGetAllServerRedDotInfo = 100, RPCGetAllBackpackItem = 50, RPCGetAllAppearanceInfo = 50, RPCGetBuildPrepareWarTeamOnceLimit = 200, RPCGetPropertyOnceLimit = 10, PRCGetTacticalCommandOnceLimit = 10, RPCGetAllFacilityInfo = 50 }
CommonConst["SuppressPerSyncCnt"] = 12
CommonConst["SuppressPerSyncMaxCnt"] = 50
CommonConst["HeroState"] = { Healthy = 0, ["Fatigue"] = bit32.lshift(1, 0), ["SeriouslyInjured"] = bit32.lshift(1, 1), ["Rest"] = bit32.lshift(1, 2), ["Invalid"] = bit32.lshift(1, 3), ["TimeLimit"] = bit32.lshift(1, 5) }
CommonConst["HeroTag"] = { Min = 1, Damage = 1, Tank = 2, Support = 3, Max = 4 }
CommonConst["SkillState"] = { TimeLimit = 1, Invalid = 2 }
CommonConst["HeroStateCanRefreshOrOverlay"] = { [CommonConst["HeroState"]["Rest"]] = true }
CommonConst["CoordTagNum"] = 20
CommonConst["farmWoodLimitId"] = 100
CommonConst["farmIronLimitId"] = 200
CommonConst["farmStoneLimitId"] = 300
CommonConst["farmFoodLimitId"] = 400
CommonConst["pavingblockLimitID"] = 19
CommonConst["resourceblockID"] = 18
CommonConst["interiorblockID"] = 17
CommonConst["SEG_LEN"] = 10
CommonConst["UpdateSoulPropType"] = { SelectStateMoveCity = "SelectStateMoveCity", Talnet = "Talnet", CitySkill = "CitySkill", TalentSkill = "TalentSkill", NpcCity = "NpcCity", CityConstruction = "CityConstruction" }
CommonConst["BuffSourceType"] = { Promotion = 33, WeatherSeason = 38, Legend = 55, BaseSoulBuff = 68, Homeless = 12, Acropolis = 15, WeakAction = 16, ExchangeWarStrategy = 212, PersonalAbility = 114, AI = 37, BattleInnerEquipSkill = 101, CounterAttackSignal = 25, UnionFortressMarch = 26, Item = 11, PVECrusade = 104, CustomHero = 41, UnionSkillToBuild = 13, InfluenceSpecialTalent = 31, RoleTitle = 4, UnionRage = 36, LuoyangRuins = 30, Rebirth = 8, SecretLandAmbush = 43, NewNationalParliament = 109, NpcCityBuff = 42, WaterMilitaryCampInRuin = 118, StrongholdAssault = 65, CommandPlatform = 58, AbNormalUnionCheck = 102, Noob = 7, OfficialSeal = 106, SpecialEvent = 57, SmokeSignal = 108, CityScience = 100, TalentSkill = 2, HeroTalent = 110, NpcCityFirstOccupyUnion = 215, UnionPromotion = 34, UnionStrategy = 9, LuoyangBurning = 67, NpcCityBuild = 6, WarAndChaosInWar = 116, StrongholdEffectBuff = 117, NpcCity = 5, Imprint = 18, GVGTrait = 113, UnionGloryAchievement = 120, PopularityIndex = 24, Bless = 122, UnionGloryLevel = 119, WaterBattleTalent = 202, WaterBattleTalentSkill = 203, System = 3, IronChain = 205, Renxin = 52, ReputationInWar = 23, TimeLine = 60, UnionShipInSupply = 208, TianJiBox = 210, NationalParliament = 20, MilitaryCampReconstruction = 39, GVGCityBuff = 111, MilitaryCampEnhance = 44, RecruitTalentedPeople = 69, HengJiang = 207, HeavyWall = 214, UnionStrategyToBuild = 27, ShenJiCampSeal = 107, IngeniousStrategy = 29, DevelopLevel = 115, Policy = 19, UnionPass = 56, ShenJiCamp = 53, HoldPosition = 206, BATTLE_GVGTrait = 10109, ChampionServer = 103, GVGStrategyCityBuff = 112, ProfTalent = 17, WaterCampRenovate = 201, Ambush = 54, WaterBattleBoat = 204, UnionTech = 59, UnionFireTower = 35, WeatherSeasonUnionStrategy = 40, JNMJ = 28, Wenlue = 211, BuffSkill = 32, BirthLevelProtect = 21, PVECrusadeAppearance = 105, ReturnActivity = 45, BuildRangeBattleBuff = 213, Talent = 1, GVGCityInitBuff = 121, BirthState = 14, MilitaryGovernance = 66, GM = 22, Rebuild = 10 }
CommonConst["SkillSourceType"] = { InfluenceSpecialTalent = 1, WeatherSeason = 3, RecruitTalentedPeople = 9, WaterBattleTalent = 10, GlobalTaskStage = 12, Wenlue = 13, WeatherSeasonUnionStrategy = 4, PersonalAbility = 8, TianJiBox = 11, CommandPlatform = 5, MilitaryGovernance = 7, OfficialSeal = 6, PromotionSkillSource = 2 }
CommonConst["RemouldSourceType"] = { WaterCampGlobalTask = 51 }
for v_6, v_7 in pairs(CommonConst["SkillSourceType"]) do
    CommonConst["RemouldSourceType"][v_6] = v_7
end
CommonConst["BuffSourceType2SkillSourceType"] = { [CommonConst["BuffSourceType"]["WeatherSeasonUnionStrategy"]] = CommonConst["SkillSourceType"]["WeatherSeasonUnionStrategy"] }
CommonConst["BUFF_LIMIT_STRATEGY_TYPE"] = { MAX = 3, MIN = 1, ZERO_HOUR_REFRESH = 3, DAILY_REFRESH = 2, DURATION_LIMIT = 1 }
CommonConst["BUFF_RECORD_SYNC_TYPE"] = { IMMEDIATE = 2, DELAY = 1 }
CommonConst["ArmyExtraFlags"] = { BattleTribeLegionHaloRange = 7, BattleAtUnionCityRange = 5, BattleInsideArmyFlagRange = 6, StateCapitalImprintCounty = 4, BirthState = 1, StateCapitalImprint = 3, BirthStateCity = 2 }
CommonConst["UnionSpecialStrategyState"] = { Work = 1, Default = 0, Recover = 2 }
CommonConst["UnionStrategyTargetType"] = { BuildingSpree = 3, EnemyCityInGVG = 4, UnionManage = 2, City = 1, BuildingSpreeWithSeat = 8, Union = 0, MyUnionCityWithSpecialCityInGVG = 7, MyUnionCityWithSeatInGVG = 6, MyUnionCityInGVG = 5 }
CommonConst["UnionStrategyInBuildState"] = { Prepare = 1, Effect = 3, Check = 2, None = 0 }
CommonConst["UnionStrategy"] = { SeasonStrategyDefendCityFortification = 132, LockDefend = 101, LockReputationNoInWar = 102, LockTransferAbount = 100, SeasonStrategyStrengthenCityWalls = 133, SeasonStrategyFoodEscortSpeedUp = 134, Beishui = 1000, SeasonStrategyWuSuoChongLou = 116, JieDongFeng = 30, PoFuChenZhou = 23, BuildingSpree = 103, SeasonStrategyCrushEnemyFormation = 131, SeasonStrategyLiuYanSiQi = 114, TieSuoHengJiang = 29 }
CommonConst["UNION_STRATEGY_TYPE"] = { REGIONAL = 7, WEATHER_SEASON = 2, STATE_ROTATION = 4, TECH_TREES13 = 6, WATER_BATTLE = 8, TIME_REFRESH = 1, EXCHANGE_WAR = 9, TECH_TREE = 3, GVG_TIME_REFRESH = 5 }
CommonConst["DestroyWay"] = { Immediate = 1, Time = 2, None = 0 }
CommonConst["ResourceSource"] = { NpcCity = 5, Union = 1, ManorBuild = 4, Other = 2, ManorLand = 6, Block = 3 }
CommonConst["ArmyRole"] = { Player = 1, Npc = 2 }
CommonConst["StubDisConncetReason"] = { DISCONNECT = 3, LEAVE_CLUSTER = 2, KICK_BY_CENTER = 1 }
CommonConst["ArmyHeroRow"] = 3
CommonConst["ArmyHeroCol"] = 3
CommonConst["TrebuchetShotFlyTime"] = 5
CommonConst["TrebuchetShotRockTime"] = 2.1
CommonConst["TrebuchetShootAllTime"] = ((CommonConst["TrebuchetShotFlyTime"] + CommonConst["TrebuchetShotRockTime"]) + 1)
CommonConst["UIEffectPath"] = "Assets/Bundles/effect/prefab/UI"
CommonConst["NewFeiShiPrefabPath"] = "Assets/Bundles/effect/prefab/Map/NormalRock.prefab"
CommonConst["NewFeiShiHuoPrefabPath"] = "Assets/Bundles/effect/prefab/Map/FireRock.prefab"
CommonConst["TrebuchetRockPrefabPath"] = "Assets/Bundles/effect/prefab/Map/NormalRock_jushi.prefab"
CommonConst["ReplayArmyPrefabPath"] = "Assets/Bundles/Army/replay"
CommonConst["ReplayGeneralPrefabPath"] = "Assets/Bundles/Army/replay/general"
CommonConst["ReplaySoldierPrefabPath"] = "Assets/Bundles/Army/replay/soldier"
CommonConst["ReplayLaunchSkillHeadEffect"] = "Assets/Bundles/effect/prefab/UI/replayHeroHeadHud_guang.prefab"
CommonConst["ReplayDeadHeadEffect"] = "Assets/Bundles/effect/prefab/UI/rout.prefab"
CommonConst["ReplayAtlasPath"] = "Assets/Bundles/UI/Replay/Atlas/"
CommonConst["ReplayTexPath"] = "Assets/Bundles/UI/Textures/Replay/"
CommonConst["AppearancePackageImgFolder"] = "Assets/Bundles/UI/RawTextures/Shop/AppearanceShop/"
CommonConst["StraightLine"] = "Assets/Bundles/Terrain/Common/Prefabs/straightLine.prefab"
CommonConst["GridLine"] = "Assets/Bundles/Terrain/Common/Prefabs/arrowGreen.prefab"
CommonConst["GridPreView"] = "Assets/Bundles/Terrain/Common/Prefabs/colorGrid.prefab"
CommonConst["FlagRed"] = "Assets/Bundles/effect/prefab/Object/qizhi_r.prefab"
CommonConst["FlagBlue"] = "Assets/Bundles/effect/prefab/Object/qizhi_b.prefab"
CommonConst["FlagYellow"] = "Assets/Bundles/effect/prefab/Object/qizhi_g.prefab"
CommonConst["FlagCorss"] = "Assets/Bundles/effect/prefab/Object/qizhi_Q.prefab"
CommonConst["FlagPifu01"] = "Assets/Bundles/effect/prefab/Object/qizhi_pifu_01.prefab"
CommonConst["GridReclamation"] = "Assets/Bundles/effect/prefab/Object/tuntian_guangzhu.prefab"
CommonConst["GridNotConnect"] = "Assets/Bundles/effect/prefab/Object/teshudikuai.prefab"
CommonConst["GridLevel"] = "Assets/Bundles/Terrain/Common/Prefabs/gridLevel.prefab"
CommonConst["SupplyAddition"] = "Assets/Bundles/effect/prefab/Object/zizhongzengjia.prefab"
CommonConst["SupplyRangeEffect"] = "Assets/Bundles/effect/prefab/Map/dianji_kuosan.prefab"
CommonConst["GridRangeBorder"] = "Assets/Bundles/effect/prefab/Map/grid_range_border.prefab"
CommonConst["FordRangeBorder"] = "Assets/Bundles/effect/prefab/Map/ford_range_border.prefab"
CommonConst["FordRangeBorderGray"] = "Assets/Bundles/effect/prefab/Map/ford_range_border_gray.prefab"
CommonConst["NewSupplyRangeMini"] = "Assets/Bundles/effect/prefab/Map/GrainStorageSupplyRegionLine.prefab"
CommonConst["NewSupplyRange"] = "Assets/Bundles/effect/prefab/Map/CitySupplyRegionLine.prefab"
CommonConst["NewSupplyRangeBig"] = "Assets/Bundles/effect/prefab/Map/CampSupplyRegionLine.prefab"
CommonConst["NewCombineSupplyRange"] = "Assets/Bundles/effect/prefab/Map/SupplyRange.prefab"
CommonConst["ArmyHeroScale"] = 0.8
CommonConst["ArmyPosY"] = 0
CommonConst["BuildPosY"] = 0.012
CommonConst["TacticsBorderType"] = { Red = 2, Normal = 1 }
CommonConst["CombatState"] = { Prepare = 2, Battling = 4, End = 5, Init = 6, Confirm = 1, Draw = 7, Start = 3, None = 0 }
CommonConst["SpecialBattleOccurLocation"] = { ManorSweep = -4, StrongHoldTowerBattle = -5, TowerBattle = -2, SwordGuardBattle = -6, FarmFight = -1, ExpeditionBattle = -3 }
CommonConst["HudTranslationType"] = { ForageChange = 9, Skill = 1, DamageNumber = 3, CostEnergy = 5, RedifBloodChange = 8, CityBloodChange = 7, Buff = 2, Result = 4, DamageNormalNumber = 6, None = 0 }
CommonConst["ArmyType"] = { Cavalry = 4, SpearMan = 3, Peltast = 1, Archr = 2 }
CommonConst["AdvancedArmyIdType"] = { BaiZhanGongBing = 17, BaiZhanDunBing = 19, QingQiBing = 7, BaiZhanQiBing = 20, Cavalry = 4, DanYangJingBing = 13, ChangQiangBing = 6, XiLiangTieQi = 14, WuDangFeiJun = 15, Peltast = 1, QingZhouBing = 16, ZhongQiBing = 8, ZhongDunBing = 11, NuBing = 10, ChangGongBing = 9, SpearMan = 3, Archr = 2, MaoBing = 5, JianDunBing = 12, BaiZhanQiangBing = 18 }
CommonConst["ArmyType2Prefix"] = { [CommonConst["ArmyType"]["Cavalry"]] = "cavalry", [CommonConst["ArmyType"]["SpearMan"]] = "spearman", [CommonConst["ArmyType"]["Archr"]] = "archer", [CommonConst["ArmyType"]["Peltast"]] = "infantry" }
CommonConst["SignTxtLimitLn"] = 10
CommonConst["PowerSourceType"] = { FarmFight = 2, OtherBuild = 5, HubenTech = 6, ManorBuilding = 3, ExpolitBlock = 4, Area = 1 }
CommonConst["AvatarBoomRoleRankTypeBegin"] = 100
CommonConst["AvatarFeatRoleRankTypeBegin"] = 140
CommonConst["StateAvatarFeatRankTypeBegin"] = 800
CommonConst["StateAvatarFeatRankTypeMaxNum"] = 19
CommonConst["StateAvatarBoomRankTypeBegin"] = 900
CommonConst["StateAvatarBoomRankTypeMaxNum"] = 19
CommonConst["SeasonScoreInfluenceTypeBegin"] = 600
CommonConst["SeasonScoreInfluenceTypeMaxNum"] = 20
CommonConst["SeasonScoreFactionRankTypeBegin"] = 650
CommonConst["SeasonScoreFactionRankTypeMaxNum"] = 20
CommonConst["RankUIType"] = { FactionS13Quota = 7, FactionS15Quota = 9, FactionS16Quota = 11, DualMeritUnion = 13, SimplePersonal = 3, DualMeritFaction = 12, DualMeritFactionRound = 14, Faction = 5, TeamSocietyPlayer = 15, Union = 2, FactionQuota = 6, Personal = 1, UnionMilitary = 10, Influence = 4, FactionAllQuota = 8 }
CommonConst["RankBigType"] = { Faction = 4, Union = 2, Influence = 3, Personal = 1 }
CommonConst["SeasonScoreRankIndex"] = { AllServer = 2, Union = 1, Influence = 3 }
CommonConst["RankType"] = { YanWuInStateFinalMatch_BINGZHOU = 748, YanWuInStateFinalMatch_QINGZHOU = 742, YanWuInStatePointsMatch_LIANGZHOU = 707, AvatarOccupy10 = 9, YanWuInStateGroupMatch_QINGZHOU = 722, YanWuInStateFinalMatch_YANZHOU = 741, YanWuInStateGroupMatch_JINGZHOU = 729, YanWuInStateGroupMatch_BINGZHOU = 728, YanWuInStateGroupMatch_YOUZHOU = 725, AvatarBoomYX = 106, YanWuInStatePointsMatch_QINGZHOU = 702, AvatarBoomTK = 101, YanWuInStateGroupMatch_XUZHOU = 723, YanWuInStateGroupMatch_YANZHOU = 721, YanWuInStatePointsMatch_JINGZHOU = 709, AvatarCulturalRelics = 200, YanWuInStatePointsMatch_BINGZHOU = 708, YanWuInStatePointsMatch_YIZHOU = 706, YanWuInStatePointsMatch_YOUZHOU = 705, YanWuInStateFinalMatch_XUZHOU = 743, YanWuCrossStateGroupMatch = 781, AvatarStrength = 1, AvatarOccupy7 = 6, AvatarOccupy8 = 7, FactionRank = 630, YanWuInStatePointsMatch_XUZHOU = 703, AvatarOccupy12 = 11, AvatarFeatXJ = 142, YanWuInStateFinalMatch_YANGZHOU = 744, AvatarBoomYZ = 105, AvatarOccupy9 = 8, AvatarFeatMS = 143, AvatarFeatJS = 144, YanWuInStatePointsMatch_YANGZHOU = 704, UnionInregral = 1000, UnionQuota = 1001, AvatarHuangJinOfficialPointsScore = 631, WuhouPoint = 16000000, Max = 16010000, AvatarBuildingDamage = 20, AvatarBoomMS = 103, FactionS13QuotaRank = 13000000, AvatarBoomJS = 104, AvatarFeat = 3, AvatarHarvestCollect = 21, AvatarBoom = 2, AvatarOccupy11 = 10, AvatarRankMax = 1000, YanWuInStateFinalMatch_YOUZHOU = 745, InfluenceInregral = 1100, YanWuInStateGroupMatch_YIZHOU = 726, YanWuCrossStateFinalMatch = 782, YanWuSeasonScore = 783, PeriodSettleRankMax = 12999999, AvatarFeatYZ = 145, AvatarOccupy = 4, AvatarOccupy6 = 5, TeamSocietyPlayer = 22, AvatarFeatTK = 141, YanWuInStateFinalMatch_YIZHOU = 746, YanWuInstatePointsAndGroup = 784, PeriodSettleRankOffset = 12000000, AvatarFeatYX = 146, YanWuInStateGroupMatch_YANGZHOU = 724, FactionS16QuotaRank = 16010000, YanWuInStateGroupMatch_LIANGZHOU = 727, AvatarOccupyMax = 12, AvatarBoomXJ = 102, FactionQuotaRank = 640, YanWuInStateFinalMatch_JINGZHOU = 749, AvatarSeasonScore = 600, YanWuInStatePointsMatch_YANZHOU = 701, YanWuInStateFinalMatch_LIANGZHOU = 747, AvatarHanShiOfficialPointsScore = 632 }
CommonConst["YanWuInStatePointsMatchSimpleFileds"] = { "score", "winCount", "loseCount", "teamLeader", "leaderSkinId", "battleLoss", "battleKillNum" }
CommonConst["YanWuInStateGroupMatchSimpleFileds"] = { "score", "winCount", "loseCount", "teamLeader", "leaderSkinId", "groupNum", "battleLoss", "battleKillNum" }
CommonConst["YanWuInStateFinalMatchSimpleFileds"] = { "winCount", "loseCount", "teamLeader", "leaderSkinId", "finalRank", "avatarFromState" }
CommonConst["YanWuCrossStateGroupMatchSimpleFileds"] = { "score", "winCount", "loseCount", "teamLeader", "leaderSkinId", "avatarFromState", "groupNum", "battleLoss", "battleKillNum" }
CommonConst["YanWuCrossStateFinalMatchSimpleFileds"] = { "finalRank", "winCount", "loseCount", "teamLeader", "leaderSkinId", "avatarFromState" }
CommonConst["RankTypeSimpleKey"] = { [CommonConst["RankType"]["YanWuInStatePointsMatch_YANZHOU"]] = CommonConst["YanWuInStatePointsMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStatePointsMatch_QINGZHOU"]] = CommonConst["YanWuInStatePointsMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStatePointsMatch_XUZHOU"]] = CommonConst["YanWuInStatePointsMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStatePointsMatch_YANGZHOU"]] = CommonConst["YanWuInStatePointsMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStatePointsMatch_YOUZHOU"]] = CommonConst["YanWuInStatePointsMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStatePointsMatch_YIZHOU"]] = CommonConst["YanWuInStatePointsMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStatePointsMatch_LIANGZHOU"]] = CommonConst["YanWuInStatePointsMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStatePointsMatch_BINGZHOU"]] = CommonConst["YanWuInStatePointsMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStatePointsMatch_JINGZHOU"]] = CommonConst["YanWuInStatePointsMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStateGroupMatch_YANZHOU"]] = CommonConst["YanWuInStateGroupMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStateGroupMatch_QINGZHOU"]] = CommonConst["YanWuInStateGroupMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStateGroupMatch_XUZHOU"]] = CommonConst["YanWuInStateGroupMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStateGroupMatch_YANGZHOU"]] = CommonConst["YanWuInStateGroupMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStateGroupMatch_YOUZHOU"]] = CommonConst["YanWuInStateGroupMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStateGroupMatch_YIZHOU"]] = CommonConst["YanWuInStateGroupMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStateGroupMatch_LIANGZHOU"]] = CommonConst["YanWuInStateGroupMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStateGroupMatch_BINGZHOU"]] = CommonConst["YanWuInStateGroupMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStateGroupMatch_JINGZHOU"]] = CommonConst["YanWuInStateGroupMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStateFinalMatch_YANZHOU"]] = CommonConst["YanWuInStateFinalMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStateFinalMatch_QINGZHOU"]] = CommonConst["YanWuInStateFinalMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStateFinalMatch_XUZHOU"]] = CommonConst["YanWuInStateFinalMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStateFinalMatch_YANGZHOU"]] = CommonConst["YanWuInStateFinalMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStateFinalMatch_YOUZHOU"]] = CommonConst["YanWuInStateFinalMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStateFinalMatch_YIZHOU"]] = CommonConst["YanWuInStateFinalMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStateFinalMatch_LIANGZHOU"]] = CommonConst["YanWuInStateFinalMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStateFinalMatch_BINGZHOU"]] = CommonConst["YanWuInStateFinalMatchSimpleFileds"], [CommonConst["RankType"]["YanWuInStateFinalMatch_JINGZHOU"]] = CommonConst["YanWuInStateFinalMatchSimpleFileds"], [CommonConst["RankType"]["YanWuCrossStateGroupMatch"]] = CommonConst["YanWuCrossStateGroupMatchSimpleFileds"], [CommonConst["RankType"]["YanWuCrossStateFinalMatch"]] = CommonConst["YanWuCrossStateFinalMatchSimpleFileds"] }
CommonConst["AudioType"] = { PV = "pv", Effect = "effect", Voice = "voice", Music = "music" }
CommonConst["VOAudioType"] = { AttackCity = 2, OccupyStart = 1004, March = 1, ReplaySelfSkill = 1002, Idle = 1005, BattleBroadcast = 1001, Transfer = 12, Pullout = 4, BattleFail = 1003, Battle = 3, Occupy = 7, Termination = 8 }
CommonConst["ArmyOpInCoord"] = { Exit = 1, Enter = 0 }
CommonConst["DungeonAvatarIdSet"] = { Enemy = 3, Friend = 2, Owner = 1, None = 0 }
CommonConst["DungeonUnionIdSet"] = { EnemyUnion = 2, FriendUnion = 1, None = 0 }
CommonConst["GlobalTaskType"] = { Union_Member_Count = 50, State_Capital_Occupied = 40, Union_Integral = 70, SlayRebellion = 30, Farmland = 20, City_Occupied = 10, OCCUPY_CITY_TYPE = 1, Union_Occupy_City = 60, ACC_OCCUPY_BLOCK_TYPE = 2 }
CommonConst["BuildIntegralType"] = { unionTransfer = "unionTransfer" }
CommonConst["BUILD_INTEGRAL_CHANGE_TYPE"] = { MIDREWARD = 3, CITY = 1, HEGEMON = 2 }
CommonConst["GlobalTaskEndType"] = { ONLE_EVENT_CONDITION = 2, MIN_TIME_AND_CONDITION = 3, ONLY_TIME = 1, FOREVER = 5, DAY_OFFSET_TIME = 4 }
CommonConst["WeakBuffReason"] = { CrossRegionJoinUnion = 2, CrossRegionReborn = 3, Hitted = 1 }
CommonConst["SoulBlockType"] = { PavingBlock = 2, ResourceBlock = 1, ExploitBlock = 3 }
CommonConst["ItemType"] = { HeroChip = 4, Equip = 2, SkillChip = 5, Hexagram = 8, Appear = 3, EnlightenChip = 9, CustomHero = 10, BattleBoatPart = 15, Horse = 7, WarBook = 6, Prop = 1, None = 0 }
CommonConst["ItemFuncType"] = { WarbookOpration = 6, EquipOpration = 2, AppearOpration = 3, BattleBoatPartOpration = 15, SkillChipOpration = 5, HeroChipOpration = 4, GoldOpration = 1, HexagramOpration = 7, EnlightenChipOpration = 8, None = 0 }
CommonConst["ItemEffectType"] = { UseAppearanceItem = 8, TreatmentMedicine = 28, GotoRandomGroundArmy = 24, UseUnionHistoryItem = 11, KnotFateSymbol = 36, ChargeMonthlyCard = 20, AddRandomEquipment = 5, AddInventory = 1, AddArmyBuff = 6, AddArmyEnergy = 3, SendMonthlyCard = 19, UseTeamHistoryItem = 23, AddSkillEffectOnHorse = 13, OpenUI = 4, AddSkillEffectOnEquip = 12, SendWorldHorn = 15, PlayerChooseHeroSkin = 35, AddArmyTypeForHero = 16, UsedLimitChooseItem = 32, PlayerChooseTimeLimitSkill = 30, HexagramBox = 22, ReturnPassChooseTimeLimitHero = 37, ReturnPassChooseTimeLimitSkill = 38, PlayerChooseTalentedPeople = 40, PlayerChooseTimeLimitHero = 18, RemoveSkillOnEquip = 41, AddArmyMorale = 14, DelInjuredState = 9, PlayerChooseCopySkill = 21, PlayerChooseResource = 17, GroupSwitch = 29, AddFreeChangeName = 34, DelInjuredAndAddRedif = 90, ActivityCommonLetter = 31, UnLockCGItem = 39, PlayerChoose = 2, UnlockBadge = 25, KnotFate = 26, AddArmyRedif = 10, AddInventoryWithGuarantee = 33, AddTalentPoint = 27, TryToDo = 7 }
CommonConst["ItemDescType"] = { NumberWinningLotteryTicket = 1 }
CommonConst["ItemAutoDropType"] = { Equip = 2, EquipBlueprint = 1, Horse = 3 }
CommonConst["FreeChangeNameReason"] = { NewPlayerFirstChangeName = 1, UseFreeChangeNameCount = 2, None = 0 }
CommonConst["ItemRaity"] = { S = 3, A = 2, SS = 4, B = 1 }
CommonConst["ItemRaityQuality"] = { [CommonConst["ItemRaity"]["A"]] = 1, [CommonConst["ItemRaity"]["S"]] = 2, [CommonConst["ItemRaity"]["SS"]] = 3 }
CommonConst["ItemRaityColor"] = { [CommonConst["ItemRaity"]["B"]] = "#76b5f5", [CommonConst["ItemRaity"]["A"]] = "#ce85ff", [CommonConst["ItemRaity"]["S"]] = "#ffdb70", [CommonConst["ItemRaity"]["SS"]] = "#ff6445" }
CommonConst["ItemLastTimeType"] = { NextDay = 1 }
CommonConst["ItemUsableType"] = { NextSeason = 1 }
CommonConst["MoveCityReason"] = { Reborn = 4, Passive = 2, Recycle = 6, Born = 0, RebornOther = 5, PassiveAtkInfo = 8, MoveOutOfPublicMainCity = 9, Active = 1, CrossJoinUnion = 7 }
CommonConst["DemolishBuildingReason"] = { AvatarMoveMainCity = 1, PersonalNpcBuildBeOccupied = 2 }
CommonConst["MoneyType"] = { TreasureMap = 63, Antiquities = 64, EnlightenTokenPoint = 40, Prestige = 42, SpringFestivalCoin26 = 66, HuofengCoin = 44, Power = 15, BattleBoatMaterial = 70, MoonJade = 73, GVGMajorBetToken = 71, ActivePoints = 39, GvgPoint = 901, Gold = 7, RepairMaterial = 25, PermanentLotteryTicket = 67, WaterPoint = 805, CardArenaBettingPoints = 27, Copper = 5, Food = 4, Wood = 1, WorldCupPoint = 69, Feat = 10, SpringFestivalCoin = 37, ReserveExp = 11, LimitedTimeJade = 51, HonorPoints = 29, Command = 16, Iron = 2, PermanentLotteryJade = 68, Redif = 13, fantasticJade = 28, rareSkinGem = 34, Jade = 6, SealCoin = 50, TokenPoint = 26, Stone = 3 }
CommonConst["BasicResources"] = { [1] = CommonConst["MoneyType"]["Wood"], [2] = CommonConst["MoneyType"]["Iron"], [3] = CommonConst["MoneyType"]["Stone"], [4] = CommonConst["MoneyType"]["Food"] }
if IS_CLIENT and not IS_PRESSURETEST then
    CommonConst["ArmyState"] = CS["NSLGame"]["Map"]["MapNewArmyState"]
else
    CommonConst["ArmyState"] = { idle = 3, run = 6, walkback = 1, dead = 7, attack = 4, dfidle = 5, walk = 2 }
end
CommonConst["SoldierTypeToPY"] = { "dun", "gong", "qiang", "qi", dunqiqiang = "dun1qi1qiang1", dungongqi = "gong1qi1dun1", gongqiqiang = "gong1qi1qiang1", dungongqiang = "gong1dun1qiang1" }
CommonConst["SoldierTypeToCommonIcon"] = { "commom_icon_shield", "commom_icon_shooter", "commom_icon_sword", "commom_icon_cavalry" }
CommonConst["SkinState"] = { unwear = 3, wearing = 1, notOwned = 2 }
CommonConst["REWARDTYPE"] = { CHIP = 5, MONEY = 1, BACKPACK = 4, PROPS = 2, HERO = 3 }
CommonConst["ChatMessageSplitLimit"] = 25
CommonConst["ChatMainStateType"] = { QiaoMei = 3, Public = 1, Private = 2 }
CommonConst["PrivateChannelIdx"] = { QiaoMei = 3, Friend = 1, NormalChatGroup = 4, Lately = 2 }
CommonConst["ChatType"] = { Group = 4, Camp = 13, Union = 3, Season1 = 14, Season = 7, SeasonZone = 6, Danmaku = 12, WorldHorn = 10, LineupAssistant = 9, SeasonTeam = 8, World = 1, State = 2, System = 5, PublicMax = 100, BrotherHood = 11 }
CommonConst["ChatType"]["Lately"] = (CommonConst["PrivateChannelIdx"]["Lately"] + CommonConst["ChatType"]["PublicMax"])
CommonConst["ChatType"]["Friend"] = (CommonConst["PrivateChannelIdx"]["Friend"] + CommonConst["ChatType"]["PublicMax"])
CommonConst["ChatType"]["QiaoMei"] = (CommonConst["PrivateChannelIdx"]["QiaoMei"] + CommonConst["ChatType"]["PublicMax"])
CommonConst["ChatType"]["NormalChatGroup"] = (CommonConst["PrivateChannelIdx"]["NormalChatGroup"] + CommonConst["ChatType"]["PublicMax"])
CommonConst["TipsWndBtnType"] = { Group = 6, Union = 4, World = 3, State = 5, Copy = 1, Friend = 2, LineupAssistantShare = 8 }
CommonConst["ChatType2TipsWndBtnType"] = { [CommonConst["ChatType"]["World"]] = CommonConst["TipsWndBtnType"]["World"], [CommonConst["ChatType"]["State"]] = CommonConst["TipsWndBtnType"]["State"], [CommonConst["ChatType"]["Union"]] = CommonConst["TipsWndBtnType"]["Union"], [CommonConst["ChatType"]["Group"]] = CommonConst["TipsWndBtnType"]["Group"], [CommonConst["ChatType"]["LineupAssistant"]] = CommonConst["TipsWndBtnType"]["LineupAssistantShare"] }
CommonConst["SuggestFriendPerPage"] = 4
CommonConst["ChatOutLimitInfo"] = { costNum = 10, limitNum = 10, ["costType"] = CommonConst["MoneyType"]["Gold"] }
CommonConst["MessgeType"] = { RobotDatabase = 24, HeroHonorShare = 40, GiveMonthlyCardGift = 28, RedPackageShare = 46, Team = 4, LineupCommitInfo = 22, Danmaku = 31, SuppressCamp = 8, JNMJAchievementShare = 30, PoetryTimeShare = 36, Item = 9, SprGuessNumberShare = 33, LiveShare = 35, GVGTeamShare = 47, CustomHeroStoryShare = 37, BalatroRecord = 54, Mention = 16, TacticsCmdShare = 41, ShotGameShare = 42, GoldRecycleShare = 43, SystemTips = 6, ChatGroupSysTips = 34, Suppress = 3, GlodenJadeThanksShare = 44, BattleContinuous = 14, NationCelebHongBao = 23, BadgeWallShare = 53, Battle = 2, WarBook = 12, UnionHistory = 15, SpringFestivalLotteryNumber = 48, RedPackage = 45, LineupGroupShare = 21, UnionTagNotify = 32, SendAppearanceGift = 26, HorseRace = 49, FlipCardTimeShare = 39, TianJiBox = 50, FormationAccessoriesShare = 52, Text = 1, LineupAssistant = 19, SanmouGirl = 38, TexasRankShare = 55, Reply = 17, GiveMonthlyCardUnionGift = 29, EmojiBig = 5, CoopTowerDefense = 56, TowerDefense = 51, WorldHorn = 10, RoleCareer = 11, Equipment = 13, MiddleNew = 18, UnionWishShare = 27, GiftInfo = 7, LineupSingleTeamShare = 20, DatabaseShare = 25 }
CommonConst["CoopTowerDefenseShareResult"] = { Defeat = 1, Victory = 2 }
CommonConst["ChatType2RenderType"] = { [CommonConst["MessgeType"]["SystemTips"]] = "SystemTips", [CommonConst["MessgeType"]["WorldHorn"]] = "WorldHorn", [CommonConst["MessgeType"]["MiddleNew"]] = "MiddleNew", [CommonConst["MessgeType"]["RobotDatabase"]] = "RobotDatabase", [CommonConst["MessgeType"]["GiveMonthlyCardUnionGift"]] = "GiveMonthlyCardUnionGift", [CommonConst["MessgeType"]["ChatGroupSysTips"]] = "ChatGroupSysTips" }
CommonConst["MessageInfoType"] = { Text = 1, Emoji = 3, Coord = 2 }
CommonConst["EmojiType"] = { Big = 2, Small = 1 }
CommonConst["FriendBriefType"] = { Black = 3, Friend = 1, Apply = 7, Lately = 2 }
CommonConst["RequestType"] = { Total = 1, Increment = 2 }
CommonConst["GM_CLOSE_CONNECT_BLOCK_JUDGMENT"] = false
CommonConst["FilterScreenState"] = { AllChoose = 2, AllCancel = 1 }
CommonConst["OfficalType"] = { Publish = 1 }
CommonConst["ArmyGroupType"] = { CityLegion = 2003, TransferFood = 1000, SuppressCreeps = 1500 }
CommonConst["FPXModule"] = { NOTICE = "notice", PLATFORM = "platform", PRIVACY = "privacy", TRACKING = "tracking", ADVERT = "advert", CMS = "cms", PERMISSION = "permission", PUSH = "push", TOOLS = "tools" }
CommonConst["FPXFunc"] = { GET_COUNTRY = "getCountry", SWITCH_ACCOUNT = "switchAccount", INIT = "init", GET_DEVICE_ID = "getDeviceId", REQUEST_PERMISSION = "requestPermission", OPEN_NOTIFICATION_SETTING = "openNotificationSetting", REGISTER_DEVICE_TOKEN = "registerDeviceToken", OPEN_USER_CENTER = "openUserCenter", CREATE_ROLE = "createRole", SUBSCRIBE_TOPICS = "subscribeRemoteTopics", LOGIN_WITH_TYPE = "loginWithType", UNSUBSCRIBE_TOPICS = "unsubscribeRemoteTopics", CANCEL_LOCAL_NOTIFICATION = "cancelLocalNotification", GET_LANGUAGE = "getLanguage", OPEN_NOTICE = "openNotice", TRACE = "trace", GET_FPX_CONFIG = "getFPXConfig", GET_SHORT_VERSION = "getShortVersion", SET_LANG = "setLang", TRACK = "track", PAY = "pay", IS_BOUND = "isBound", EXIT = "exit", OPEN_PRIVACY = "open", SESSION_LOGIN = "sessionLogin", BIND = "bind", SEND_LOCAL_NOTIFICATION = "sendLocalNotification", GET_BUILD_VERSION = "getBuildVersion", OPEN_LOGIN_PAGE = "openLoginPage", GET_PACKAGE_NAME = "getPackageName", ENTER_GAME = "enterGame", GET_APP_NAME = "getAppName", HAS_USER_CENTER = "hasUserCenter", GET_ACCOUNT_INFO = "getAccountInfo", UNBIND = "unbind", CHECK_PERMISSION = "checkPermission", LOGIN = "login", IS_NOTIFICATION_ENABLED = "isNotificationEnabled", CREATE_NEW_ACCOUNT = "createNewAccount", GET_PRODUCTS_INFO = "getProductsInfo", HAS_LOGOUT = "hasLogout", LOGOUT = "logout", CLEAR_ALL_NOTIFICATION = "clearAllNotifications", CANCEL_ALL_LOCAL_NOTIFICATIONS = "cancelAllLocalNotifications", ACCOUNT_UPGRADE = "accountUpgrade" }
CommonConst["FPXKey"] = { SUBTITLE = "subtitle", AID = "aid", TITLE = "title", ROLE_NAME = "roleName", EXTRA = "extra", CREATE_ROLE_TIME = "roleCreateTime", SERVER_NAME = "serverName", EVENT_ID = "event_id", NOTIFICATION_DELAY_SECOND = "notificationDelaySecond", PERMISSION = "permission", DELAY_INTERVAL = "delayInterval", TYPE = "type", NOTIFICATION_DATA = "notificationData", NOTIFICATION_MESSAGE = "notificationMessage", FPID = "fpId", REPEAT_INTERVAL = "repeatInterval", VIP_GRADE = "vipLevel", REPEATS = "repeats", NOTIFICATION_TITLE = "notificationTitle", PRODUCT_NAME = "productName", NOTIFICATION_IS_REPEAT = "notificationIsRepeat", LGON_TYPE_FUNPLUS = "FunPlus", NOTIFICATION_SUB_TITLE = "notificationSubTitle", LANG = "lang", SERVER_ID = "serverId", PERMISSION_RECORD_AUDIO = "android.permission.RECORD_AUDIO", PERMISSION_PHONE_STATE = "android.permission.READ_PHONE_STATE", LGON_TYPE = "loginType", ROLE_LEVEL = "level", ROLE_AVATAR = "roleAvatar", BODY = "body", PRICE = "price", USER_INFO = "userInfo", LGON_TYPE_GUEST = "Guest", NOTIFICATION_INTERVAL_SECOND = "notificationIntervalSecond", SOUND_NAME = "soundName", EVENT_NAME = "event_name", PRODUCT_DESC = "productDesc", PAY_EXTRA = "payExtra", TOPICS = "topics", PRODUCT_ID = "productId", ROLE_ID = "roleId", NOTIFICATION_ID = "notificationId" }
CommonConst["FPXCode"] = { FAILURE = -1, SUCCESS = 1, READ_CONFIG_FAILURE = -2 }
CommonConst["Platform"] = { PC = 0, OPENHARMONY = 3, EDITOR = -1, WEBGL = 4, ANDROID = 1, IOS = 2 }
CommonConst["PlatformName"] = { [CommonConst["Platform"]["EDITOR"]] = "editor", [CommonConst["Platform"]["PC"]] = "windows", [CommonConst["Platform"]["ANDROID"]] = "android", [CommonConst["Platform"]["IOS"]] = "ios", [CommonConst["Platform"]["OPENHARMONY"]] = "openharmony", [CommonConst["Platform"]["WEBGL"]] = "webgl" }
CommonConst["CreateOperationPlatform"] = { Default = 1, WxMiniGame = 2, TTMiniGame = 3 }
CommonConst["CreateOperationPlatformString"] = { [CommonConst["CreateOperationPlatform"]["WxMiniGame"]] = "wechat", [CommonConst["CreateOperationPlatform"]["TTMiniGame"]] = "douyin" }
CommonConst["BlankSDKFunc"] = { CALLBACKTYPE_GETUSERINFO = "getUserInfo", CALLBACKTYPE_CHANNELID = "channelId", CALLBACKTYPE_LOGIN = "login", CALLBACKTYPE_INIT = "init", CALLBACKTYPE_AGREEMENTWITHPRIVACY = "agreementWithPrivacy", CALLBACKTYPE_SDKTYPE = "sdkType", CALLBACKTYPE_FINGERPRINT = "fingerprint", CALLBACKTYPE_QUIT = "quit", CALLBACKTYPE_PAY = "pay", CALLBACKTYPE_AGREEMENTWITHLICENCE = "agreementWithLicence" }
CommonConst["BlankSDKStatusCode"] = { Failed = "10011", Sucess = "10010" }
CommonConst["LogInBtnState"] = { Default = 1, EnterAccount = 2, Maintenance = 3 }
CommonConst["ServerState"] = { OpenServerMaintenance = 5, HeavyLoad = 3, LightLoad = 1, Maintenance = 4, MediumLoad = 2 }
CommonConst["MaintainState"] = { Default = 1, Maintenance = 2, OpenServerMaintenance = 3 }
CommonConst["ServerStateText"] = { [CommonConst["ServerState"]["LightLoad"]] = "ServerState_LightLoad", [CommonConst["ServerState"]["MediumLoad"]] = "ServerState_MediumLoad", [CommonConst["ServerState"]["HeavyLoad"]] = "ServerState_HeavyLoad", [CommonConst["ServerState"]["Maintenance"]] = "ServerState_Maintenance", [CommonConst["ServerState"]["OpenServerMaintenance"]] = "ServerState_OpenServerMaintenance" }
CommonConst["ServerStateColorPath"] = { [CommonConst["ServerState"]["LightLoad"]] = "CR_icon_smooth", [CommonConst["ServerState"]["MediumLoad"]] = "CR_icon_crowded", [CommonConst["ServerState"]["HeavyLoad"]] = "CR_icon_full", [CommonConst["ServerState"]["Maintenance"]] = "CR_icon_repair", [CommonConst["ServerState"]["OpenServerMaintenance"]] = "CR_icon_repair" }
CommonConst["MapArmyLevel"] = 15
CommonConst["SearchRoadCacheTime"] = 60
CommonConst["SearchRoadType"] = { marchQueryGrainWagon = 4, marchQueryRouteCongestion = 6, marchQueryGrainWagonToCamp = 5, marchQueryPullout = 3, marchQueryRoute = 1, marchQueryAttackCity = 2 }
CommonConst["RecruitCardType"] = { Skill = 2, Hero = 1, SkillChip = 4, HeroChip = 3 }
CommonConst["SysMessageSendType"] = { All = 3, Union = 4, Self = 2, Target = 5, None = 1 }
CommonConst["SystemMessageType"] = { CurrencyMax = 8, DecreeUpdate = 7, MapBattle = 9, EnemyNear = 10, ConstructComplete = 5, GetSkill = 2, Fire = 12, AddInventory = 6, BuildingComplete = 3, BlockRefresh = 11, GetHero = 1, ResearchComplete = 4 }
CommonConst["SystemMessageTypeToSetting"] = { [CommonConst["SystemMessageType"]["BuildingComplete"]] = "btnProductPanel1Switch1SRender", [CommonConst["SystemMessageType"]["ConstructComplete"]] = "btnProductPanel1Switch2SRender", [CommonConst["SystemMessageType"]["DecreeUpdate"]] = "btnUnionDailySRender", [CommonConst["SystemMessageType"]["CurrencyMax"]] = "btnProductPanel2Switch1SRender", [CommonConst["SystemMessageType"]["MapBattle"]] = "btnTeamFightSRender", [CommonConst["SystemMessageType"]["EnemyNear"]] = "btnDomainAggressionSRender" }
CommonConst["SettingType"] = { Push = 6, Security = 4, SafeLock = 7, Normal = 1 }
CommonConst["SettingToggleType"] = { Push = 3, Advanced = 2, Security = 4, Normal = 1 }
CommonConst["CityAdditionSeatType"] = { High = 2, Normal = 1, None = 0 }
CommonConst["RedDotType"] = { CommonSmallRedDot = 1, NumRedDot = 2, JumpRedDot = 5, CommonRedDot = 0, HiddenNumRedDot = 3, NumRedDotRight = 4 }
CommonConst["CityProsperityDefaultPosId"] = 0
CommonConst["ID_Segments"] = { EquipEnd = 2099999, Skill = 999999, EquipStart = 2000000, Item = 9999999, HorseEnd = 3099999, WarBookStart = 1200000, Currency = 800, WarBookEnd = 1299999, UnionCurrency = 999, Hero = 9999, HorseStart = 3000000 }
CommonConst["CityIBuildStep"] = { Building = 3, Demolish = 4, Upgrade = 2, Start = 1, None = 0 }
CommonConst["CityIBuildMaxLevel"] = 3
CommonConst["BuildNeedBlockNumType"] = { All = 0, NeedZero = 2, IgnoreOtherBlockOwner = 4, NeedOne = 1, EmptyConnect = 3 }
CommonConst["ArmyVisibleMask"] = { Line = 4, Head = 2, MinMask = 3, NormMask = 7, Visual = 1, None = 0, ["Vo"] = bit32.lshift(1, 3), Garrison = bit32.lshift(1, 4), ["Group"] = bit32.lshift(1, 5), ["Boat"] = bit32.lshift(1, 6), ["All"] = (bit32.lshift(1, 20) - 1) }
CommonConst["UIUnionTagType"] = { Edit = 2, Create = 1 }
CommonConst["SpecialUnionTag"] = { AbandonLand = 1, UnionCamp = 3, MoveCity = 2 }
CommonConst["UnionTagType"] = { UnionBuild = 3, Union = 2, Max = 3, Battle = 1 }
CommonConst["UnionTagColor"] = { Blue = 3, Green = 4, Red = 2, Yellow = 1, Max = 4 }
CommonConst["UnionTagPath"] = { [CommonConst["UnionTagColor"]["Yellow"]] = "Assets/Bundles/effect/prefab/Object/biaoji_huang.prefab", [CommonConst["UnionTagColor"]["Red"]] = "Assets/Bundles/effect/prefab/Object/biaoji_hong.prefab", [CommonConst["UnionTagColor"]["Blue"]] = "Assets/Bundles/effect/prefab/Object/biaoji_lan.prefab", [CommonConst["UnionTagColor"]["Green"]] = "Assets/Bundles/effect/prefab/Object/biaoji_lv.prefab" }
CommonConst["UnionTagPath_BLD"] = { [CommonConst["UnionTagColor"]["Yellow"]] = "Assets/Bundles/effect/prefab/Object/biaoji_huang_bld.prefab", [CommonConst["UnionTagColor"]["Red"]] = "Assets/Bundles/effect/prefab/Object/biaoji_hong_bld.prefab", [CommonConst["UnionTagColor"]["Blue"]] = "Assets/Bundles/effect/prefab/Object/biaoji_lan_bld.prefab", [CommonConst["UnionTagColor"]["Green"]] = "Assets/Bundles/effect/prefab/Object/biaoji_lv_bld.prefab" }
CommonConst["BlockBattleRule"] = { NormalPVE = 2, GroupPVP = 3, ArmyGroupPVE = 6, ArmyGroupPVP = 5, GroupPVE = 4, NormalPVP = 1 }
CommonConst["TipsWndUIType"] = { GlodenJadeThanksShare = 24, HeroHonorShare = 20, GoldRecycleShare = 23, RedPackageShare = 25, UnionHistoryShare = 7, SanmouGirlShare = 17, FormationAccessoriesShare = 31, FlipTimeShare = 19, JNMJAchievementShare = 13, TianJiBox = 29, PoetryTimeShare = 15, TacticsCmdShare = 21, ShotGameShare = 22, GVGTeamShare = 26, TeamShare = 3, BalatroRecord = 33, LineupSingleTeamShare = 9, TexasRankShare = 34, SprGuessNumberShare = 14, BadgeWallShare = 32, LineupSingleGroupShare = 10, HorseRace = 28, BattleContinuousShare = 6, SpringFestivalLotteryNumber = 27, LineupAssistantShare = 8, RoleShare = 5, HuarongTimeShare = 18, CoopTowerDefense = 35, TowerDefense = 30, ItemShare = 4, UnionWishShare = 12, CustomHeroStoryShare = 16, BlockShare = 1, BattleShare = 2, DatabaseShare = 11 }
CommonConst["UnionWarStrategyStatus"] = { Available = 1, Locked = 0, CoolDown = 2, InEffect = 3 }
CommonConst["UnionWarStrategyCamp"] = { Defend = 2, Attack = 1, None = 0 }
CommonConst["ExchangeWarStrategyUnlockType"] = { DefenseLostNormalCityCount = 3, Time = 1, Direct = 0 }
CommonConst["ExchangeWarStrategyTargetType"] = { Union = 3, City = 2, Coord = 1, None = 0 }
CommonConst["ExchangeWarStrategyEffectType"] = { BuildHeavyWall = 4, AddCityStrategy = 3, AddUnionBuff = 2, BuildWarFortress = 1, CityRangeBuff = 5, None = 0 }
CommonConst["ExchangeWarStrategyEffectEndTime"] = { NoTimedExpire = -1 }
CommonConst["PacifyTribeSkillStatus"] = { Active = 1, CD = 2, None = 0 }
CommonConst["PacifyTribeSkillId"] = { DefensiveAssist = 1, TribalTurretChariot = 3, BeatDrumWar = 2 }
CommonConst["RecruitTalentedPeopleCardTag"] = { Item = 0, Aides = 2, Retainer = 1 }
CommonConst["RetainerOpType"] = { Replace = 2, Appoint = 1 }
CommonConst["AidesOpType"] = { UnbindHero = 4, BindHero = 3, BindSlot = 1, UnbindSlot = 2 }
CommonConst["RTPTypeEnum"] = { FortOwner = 29, Hireling = 10, Pioneer = 28, JunSima = 5, Chengwei = 9, Menhou = 6, Sinong = 36, Disciple = 31, Diviner = 18, Craftsman = 7, WorkshopOwner = 34, Xuanshi = 38, PaozeJieshi = 16, CangCaoyuan = 30, Guard = 11, Scout = 17, Xianshi = 15, Doctor = 33, CountryFrugal = 19, Merchant = 21, Hillfolk = 20, Strategist = 32, Alchemist = 22, XianzhenRuishi = 13, XiandengRuishi = 8, Prefect = 37, AverageOfficial = 1, ZhisuWei = 12, Wangqishi = 14, Yimin = 24, Jianjun = 35, Farmer = 23, JiaoTou = 27, VanguardGuard = 2, Cangguan = 4, MedicalOfficer = 3 }
CommonConst["RTPCharacterTypeEnum"] = { Farmer = 4, Daoist = 2, Craftsman = 5, Soldier = 1, Merchant = 3, Scholar = 6, Taoist = 7 }
CommonConst["TalentNodeStatus"] = { MaxLevel = 5, NotActice = 2, ActiveNotUpgrade = 4, NotUnLocked = 1, Active = 3 }
CommonConst["TalentSkillStatus"] = { Destroy = 4, Prepare = 1, CD = 3, Active = 2, None = 0 }
CommonConst["TalentSkillValSource"] = { launch = 2, effect = 1, cd = 3, cdStore = 4 }
CommonConst["TimeRefreshType"] = { WeeklyTimestamp = 2, TimeGap = 1 }
CommonConst["SBuildSkillStatus"] = { RUN = 1, CD = 2, NONE = 0 }
CommonConst["UnionFlagGetType"] = { Default = 1 }
CommonConst["DefaultFrameId"] = 20001
CommonConst["ChatSkinID"] = { MonthlyCardGift = 30008 }
CommonConst["AppearanceType"] = { WorldHornSkin = 7, CampSkin = 5, EmojiAndMsg = 10, MarchBanner = 12, MarchEffect = 13, HeroSkin = 9, BattleRecordFrame = 17, MainCitySkin = 4, HeadIcon = 1, KillingspreeSkin = 6, MainCityUIBox = 15, SkillSkin = 14, HeadFrame = 2, CampUIBox = 16, PersonalBg = 11, ChatSkin = 3 }
CommonConst["AppearancePreviewType"] = { [CommonConst["AppearanceType"].HeadIcon] = true, [CommonConst["AppearanceType"]["HeadFrame"]] = true, [CommonConst["AppearanceType"]["ChatSkin"]] = true, [CommonConst["AppearanceType"]["WorldHornSkin"]] = true, [CommonConst["AppearanceType"]["MainCitySkin"]] = true, [CommonConst["AppearanceType"]["KillingspreeSkin"]] = true, [CommonConst["AppearanceType"]["BattleRecordFrame"]] = true, [CommonConst["AppearanceType"]["PersonalBg"]] = true, [CommonConst["AppearanceType"]["MarchBanner"]] = true, [CommonConst["AppearanceType"]["MarchEffect"]] = true, [CommonConst["AppearanceType"]["SkillSkin"]] = true, [CommonConst["AppearanceType"]["MainCityUIBox"]] = true, [CommonConst["AppearanceType"]["HeroSkin"]] = true, [CommonConst["AppearanceType"]["EmojiAndMsg"]] = true }
CommonConst["AppearanceTypeNotRedDot"] = { [CommonConst["AppearanceType"]["MainCitySkin"]] = true, [CommonConst["AppearanceType"]["CampSkin"]] = true, [CommonConst["AppearanceType"]["HeroSkin"]] = true, [CommonConst["AppearanceType"]["EmojiAndMsg"]] = true, [CommonConst["AppearanceType"]["SkillSkin"]] = true }
CommonConst["AppearanceIDDefine"] = { MainCity_BaiHongYinJian = 40002, MainCity_YunXiuLv3 = 40006, MainCity_YunXiuLv1 = 40004, MainCity_FengWuJiuXiao = 40003, MainCity_YunXiuLv2 = 40005 }
CommonConst["PersonalInfoBgType"] = { Static = 0, Dynamic = 1 }
CommonConst["ArmyAppearanceTypes"] = { [1] = CommonConst["AppearanceType"]["KillingspreeSkin"], [2] = CommonConst["AppearanceType"]["MarchEffect"] }
CommonConst["DebugBtnType"] = { ["All"] = { id = 0, name = "全部", sort = 10 }, ["Collect"] = { id = 1, name = "收藏", sort = 11 }, ["MainCity"] = { id = 2, name = "主城" }, ["Union"] = { id = 3, name = "联盟" }, ["CrossZone"] = { id = 4, name = "跨服战区" }, ["Recruit"] = { id = 5, name = "抽卡" }, ["Arena"] = { id = 6, name = "演武大会" }, ["Activity"] = { id = 7, name = "活动" }, ["JNMJ"] = { id = 8, name = "锦囊妙计" }, ["AI"] = { id = 9, name = "AI" }, ["Performance"] = { id = 10, name = "性能测试" }, Battle = { id = 11, name = "战斗" }, ["CustomHero"] = { id = 12, name = "自定义武将" }, ["XinshouMini"] = { id = 13, name = "小游戏新手前期" }, ["HeroBadge"] = { id = 14, name = "武将徽章" }, ["System"] = { id = 15, name = "系统" }, ["SHTower"] = { id = 16, name = "据点军演" }, ["CommandPlatform"] = { id = 17, name = "军令台" }, ["Voice"] = { id = 18, name = "语音" }, ["PVECursade"] = { id = 19, name = "PVE讨蛮" }, ["PacifyTribe"] = { id = 20, name = "镇抚部族" }, ["MilitaryGovernance"] = { id = 21, name = "治军方略" }, ["PlayerDeal"] = { id = 22, name = "交易行" }, ["GVG"] = { id = 23, name = "GVG" }, ["History"] = { id = 24, name = "所有最近", sort = 20 }, ["LuoyangBurning"] = { id = 25, name = "洛阳焚烧" }, ["HorseRace"] = { id = 26, name = "赛马" }, ["RecruitTalentedPeople"] = { id = 27, name = "养贤纳士" }, Army = { id = 28, name = "军队" }, ["Backpack"] = { id = 29, name = "背包道具" }, ["RunConsole"] = { id = 30, name = "调试" }, ["WorldCup"] = { id = 31, name = "世界杯" }, ["GVGMajor"] = { id = 32, name = "GVG赛事" }, ["TIANJI"] = { id = 33, name = "天机" }, ["MiniGameMode"] = { id = 34, name = "小游戏玩法" }, ["CROSSDUNGEON"] = { id = 35, name = "跨服副玩法" }, ["LineupAssistantLike"] = { id = 36, name = "配将达人榜" } }
CommonConst["AppearanceTypeCodeName"] = { [CommonConst["AppearanceType"].HeadIcon] = "Icon", [CommonConst["AppearanceType"]["HeadFrame"]] = "Frame", [CommonConst["AppearanceType"]["ChatSkin"]] = "Pop", [CommonConst["AppearanceType"]["KillingspreeSkin"]] = "Broadcast", [CommonConst["AppearanceType"]["BattleRecordFrame"]] = "BattleKillNum", [CommonConst["AppearanceType"]["WorldHornSkin"]] = "Announcement", [CommonConst["AppearanceType"]["MainCitySkin"]] = "MainCity", [CommonConst["AppearanceType"]["CampSkin"]] = "Camp", [CommonConst["AppearanceType"]["EmojiAndMsg"]] = "EmojiWords", [CommonConst["AppearanceType"]["PersonalBg"]] = "PersonalBg", [CommonConst["AppearanceType"]["MarchBanner"]] = "ArmyFlag", [CommonConst["AppearanceType"]["MarchEffect"]] = "ArmyLightEffect", [CommonConst["AppearanceType"]["MainCityUIBox"]] = "Wenshi", [CommonConst["AppearanceType"]["CampUIBox"]] = "Wenshi" }
CommonConst["StructureType2Appearance"] = { [CommonConst["StructureType"]["Camp"]] = CommonConst["AppearanceType"]["CampSkin"], [CommonConst["StructureType"]["AvatarCity"]] = CommonConst["AppearanceType"]["MainCitySkin"], [CommonConst["StructureType"]["Foundation"]] = CommonConst["AppearanceType"]["MainCitySkin"] }
CommonConst["AppearanceIdParam"] = 10000
CommonConst["UniqueAppearanceId"] = { ForageCamp = 50003, WaterCamp = 50004 }
CommonConst["PlayerAppearanceState"] = { UnLocked = 3, Locked = 1, OutOfTime = 5, Using = 4, CanUnLock = 2, CanRenewal = 6 }
CommonConst["PlayerAppearanceTimeType"] = { Season = 2, Duration = 3, Normal = 4, Forever = 1 }
CommonConst["PlayerAppearanceAction"] = { Get = 4, UnLock = 2, OverTime = 3, GetNoRedDot = 5, Renewal = 6, UpdateRedDot = 7, Use = 1, MultiUseItem = 8 }
CommonConst["PlayerAppearanceGetType"] = { ByNStarHero = 3, ByItem = 2, Default = 1, ByNLevelRole = 4, RoleDefault = 5, None = 0 }
CommonConst["PlayerAppearanceSimpleState"] = { Has = 1, None = 0 }
CommonConst["PlayerAppearanceGetSource"] = { Default = 0, Buy = 1, ItemUse = 3, PlayerSend = 2 }
CommonConst["MinEvolutionLevel"] = 0
CommonConst["MaxEvolutionLevel"] = 5
CommonConst["TalentType"] = { Common = 0, Skill = 1, ProfSkill = 3, ProfCommon = 2 }
CommonConst["AddContriType"] = { OccupyBlock = 1, SuppressCamp = 5, ForageTransport = 2, BlockCollected = 4, AttackCity = 3, DonateCityConstruction = 6, Suppress = 7, TopLimit = 999 }
CommonConst["UnionTechType"] = { Idle = 1, Upgrade = 2 }
CommonConst["UnionTechAddType"] = { GetMin = 2, Add = 3, GetMax = 1 }
CommonConst["UnionTechShowType"] = { Max = 3, Upgrade = 5, CanUpgrade = 4, Lock = 1, UnLockNotUpgrade = 2 }
CommonConst["UnionTechAddOnAttrs"] = { "maxMemberNum", "unionFundMax", "unionFundDailyMax", "unionIronMax", "unionIronProduction", "occupyCityNumMax", "unionCampNumLimit", "unionCampLevelLimit", "unionStrategyRecoverTime", "unionPassNumLimit", "unionPassLevelLimit", "mountainRoadNumLimit", "unionFireTowerNumLimit" }
CommonConst["UnionExtraTechAddOnAttrs"] = { unionPassLevelLimit = 1, unionPassNumLimit = 1, unionFireTowerNumLimit = 1, mountainRoadNumLimit = 1 }
CommonConst["NoTipsMoney"] = { 7 }
CommonConst["RewardTaskState"] = { Stop = 3, Running = 2, End = 4, Init = 1 }
CommonConst["GlobalMailFilterType"] = { OnlineAvatar = 3, SpecificAvatar = 1, AnyAvatar = 2 }
CommonConst["NpcCityEffectObj"] = { UnionMember = 2, AdditionAvatar = 1 }
CommonConst["ShowArmyType"] = { All = 2, Map = 1 }
CommonConst["TeamIdShowInRightMap"] = { [1] = true, [2] = true }
CommonConst["ShowArmyAllTypeAddTeamLimit"] = 3
CommonConst["SingTimeRedDotState"] = { Active = 2, NotActive = 1, Seen = 3 }
CommonConst["PlayerAction"] = { InfluenceSpecialReward = 13106, HuarongRoadActivityReward = 14324, RecoverCheckPoints = 14321, ScenarioAdvancedSystem = 14444, CulturalRelicsCatalog = 19211, Trap = 14124, ActivityTigerTentUnion = 14149, ActivityFirstCapture = 102, JingCopySkill = 19120, Fire = 14122, QingmingReward = 14322, PolicyOccupyGetResource = 14157, RemoveByGMT = 5, ActivityReturnTask = 14143, PVECrusade = 19110, BreakThrough = 14153, SkillAdvance = 18, SpatialJump = 5022, CityReturnRedif = 5005, ActivityAppearanceLotteryDraw = 111, AppUpdateToTarget = 14138, UnionQingNangRetRedif = 5019, BackGameServerCalenderRegister = 80, ReturnInviteShare = 14134, ReturnBinding = 14132, ArrowTower = 14123, UseItem = 3000, PolicyPvpDeadToMoney = 14150, GVGEmerMobilization = 19123, UnionHistoryUnBindFailed = 14105, YanWuBetting = 14000, ActivityTour = 116, WorldHornHasSensitiveWord = 13302, DungeonEnterCost = 19029, ActivityAppearanceLotteryGetAccReward = 110, HubenExchangeAmount = 138, ReturnInviteProgress = 14133, PickHorse = 13101, EquipRepair = 11007, RecycleChips = 11004, AddExtraArmsAdvanced = 5023, LineupAssistantRankReward = 19510, EquipForgeConsume = 13003, BUFF = 79, OccupyCamp = 77, OccupyZoneReward = 140, UnsealEquip = 13107, JadeExchange = 23, TokenPointExchangeItem = 11005, SeasonStorage = 11001, AlchemistRetElixir = 6671, CompositeHorse = 13104, UnlockArmsAdvancedSkill = 5018, NationCelebVote = 69, DailySalaryGet = 6666, SpeedTrain = 50, ProficientTradeSuccess = 19006, ActivityCommonRiddle = 14137, ChaperReward = 15, ManorUpgrade = 19, HeroExpel = 29, WarbookLibraryBuy = 14140, SendGift = 5000, SpringFestivalCardGetReward = 14315, SellRemove = 13300, TraitUpgrade = 134, SendRedPacket = 19133, GiveFriendShopItem = 14141, BuildConscript = 52, Recruit = 2000, RecyleItemByRoleReset = 5012, SelectCopySkill = 14446, TIANJI_BOX_OPERATION = 19500, HalfYearAnniversaryCheckIn = 14313, ActivityCommonSignIn = 114, AddReidfByManor = 10, TeamChampionItemSend = 14107, ReturnMonthCardReward = 14136, UnionBindUnionHistoryFailed = 14101, GOLDJADE_SIGNIN_REWARD = 19130, JNMJUseTipsBagSackItem = 75, HexagramRemoveByComposite = 14402, HuofengStoryGamesReward = 19015, PoetryActivityReward = 14314, GetCityDailyReward = 62, AddRedifOverReturn = 5016, Suppress = 6000, SpeedConscript = 51, Military = 5010, DeadToRedifInSoul = 2105, EquipExchange = 15569, SendRedPacketFailedReturn = 19135, SupplyForage = 5004, RewardFromSendRedPackage = 19204, WXMiniGameDirectPayPackage = 15559, KnotFateFlagUse = 136, FenghuaReward = 15577, EquipForge = 13002, MakeEquip = 5007, MGSubscribe = 15578, UnionZhenJunRetFood = 5020, RoamAllOverTheWorld = 2101, TowerDailyReward = 54, ProficientTradeFailed = 19005, Garrison = 13, CrossSeasonPoint = 19008, TalentedPeopleRefresh = 6668, CULTURAL_VIDEO_REWARD = 19028, TalentedPeopleRecruit = 6669, Undefined = 0, ReceiveUnionBonus = 14120, SustainFight = 5009, CommandPlatform = 19012, HuofengShotGameReward = 19014, ResourceCompensation = 64, RuleLandSettleReward = 19309, GetMailReward = 53, NormalLottery = 19303, UpgradeCampRightNow = 19023, CreateUnion = 19025, WarbookLibraryCost = 14139, RefreshWarbook = 19027, EquipBlueprintForge = 15573, SwordGuardPass = 13201, TalentedPeopleDismiss = 6670, FixedTimeLog = 10000, GroupSwitch = 19009, ReceiveUnionOfficialSalary = 14121, ActivityAppearanceLotteryExchange = 113, DungeonSettleReward = 19030, AppointmentAcc = 15572, Trebuchet = 14125, OfficialSealLevelReward = 19111, ReturnFeatReward = 19414, OfficialSealSkillArmyExp = 19113, SellGet = 13301, TowerBoxReward = 56, CreateUnionFail = 20, ShopTrade = 28, GOLDRECYCLE_LOTTERY = 19117, GOLDRECYCLE_REWARD = 19118, OppoDeadToFood = 15557, DonateItemsToCity = 63, ActivityCommonShare = 115, AuctionAutoToManual = 15583, SecondAnniversaryReward = 19409, WANTONG_VIDEO_REWARD = 19125, SuperCopySkill = 19127, PublicOpinionReward = 19128, SpringFestivalGuessNumber = 14316, Reclamation = 5002, ActivitySeasonShare = 14135, DingXiangDianhuaEquip = 13105, GOLDJADE_TASK_REWARD = 19131, WorldHornFailed = 13303, SpringFestivalReward = 14317, HeadIconRewardFromRedPackage = 19134, BattleHarderSkill = 19000, SPRING_FESTIVAL_SIGNIN = 19138, SPRING_FESTIVAL_LOTTERY_GETNUMBER = 19139, FeatToRedif = 5024, ReturnDefenseInviteProgress = 19140, HalfYearAnniversaryCommiunity = 14312, FellowshipFeastCheers = 15565, FailReturn = 11000, YanWuReceiveInitBetting = 14002, ReturnDefenseInviteTotalProgress = 19141, SPRING_FESTIVAL_TOUR_GETREWARD = 19142, AdvancedHorsePick = 19200, AdvancedHorseReward = 19201, FeedHorse = 19202, ActivityCommunity = 101, DirectUpgrade = 15568, AchievementScoreReward = 59, AdvancedPickHorse = 19203, BuildUpgrade = 4000, UnionHistoryUnBindSuccess = 14106, RAndDDirectReward = 74, PromotionLevelReward = 15555, EnlightenTokenPointCompensate = 11003, DanmakuSendFailedReturn = 13305, TalentRobust = 19003, CulturalRelicsDig = 19205, RemoveByBDIP = 3, BodyguardSpeedConscript = 131, CulturalRelicsIdentify = 19206, CulturalRelicsRecycle = 19207, WarehouseUse = 5017, AddFeatByTreatment = 5021, ResourceBox = 5011, RetainerUseSlot = 19300, TeleportCityFarmFight = 19020, ReturnGift = 14130, CustomHeroReset = 15564, FellowshipDanmuEasterEgg = 15566, MoneyExchange = 19304, ActivityAppearanceLotteryActivityEnd = 112, DualPoolLottery = 19305, RebuildWarBook = 61, WaterCampRenovate = 19311, BoatPartRecycle = 19313, OCCUPY_CRUSADE_WARLORDS_BUILD = 19411, OutSideSkillUse = 19317, HorseRaceSettle = 19161, DevelopLevel = 19400, HostingConscriptFailReturn = 19402, CancelConscriptReturn = 19017, worldCupExchangeToken = 19403, BLGActivityPower = 14158, worldCupBetPut = 19404, worldCupBetSettle = 19405, GVGMajorBetSettle = 19505, AppointmentLog = 15570, TTGameStationReward = 19407, HeroExchangeLevel = 26, ReturnBP = 19408, MonthlyCardReward = 19018, Auction = 11, CollectResource = 5003, GVGSettleReward = 19122, HostingConscriptByRedif = 19410, NationCelebDSSJBox = 66, ReceiveGift = 5001, BoatMaterialTimeProduct = 19314, TalentPolicyAssist = 19002, CRUSADE_WARLORDS_DEAD_RETURN_FOOD = 19412, ReturnPass = 19413, OfficialSealSkillWatchPerformance = 19112, TIME_LIMIT_HERO_TO_FOREVER = 19415, TIME_LIMIT_HERO_TO_INVALID = 19416, TIME_LIMIT_SKILL_TO_FOREVER = 19417, NationalColorAndHeavenlyFragrance = 2102, GroupSkillAdd = 19010, CommonShopBuyItem = 19013, GVGMajorBetClaimFreeToken = 19503, worldCupBetEnd = 19406, HostingConscript = 19401, SuperHorse = 13103, GVGMajorBetExchangeTokenByGold = 19506, RealmshakingSettleReward = 19507, IFStoryReward = 71, BuildConstruct = 25, GMAdd = 2, ShangJinReward = 19508, AppointmentTask = 15571, PolicyGetRedif = 14156, DungeonTowerDefenceGetAllReward = 19509, SPRING_FESTIVAL_TOUR_GETFINALREWARD = 19143, MonthlyCardBackTrack = 132, AuctionAutoBidReturn = 15581, ResetSkill = 16, SiegeToResource = 5025, SpringFestivalVideoReward = 14318, ReturnResourceCompensation = 14320, SkillGetRedif = 5006, TIME_LIMIT_SKILL_TO_INVALID = 19418, TIANJI_BOX_LMIT_REDUCE = 19501, BattleExpToReserveExp = 15561, OppoDeadToRedif = 15556, EquipReshape = 13001, PolicyGetResourceCoin = 14155, Rebirth = 24, EquipCompose = 13000, HeroAdvance = 22, NationCelebPTTQSign = 68, HeroTalent = 19119, NationCelebStageBox = 70, SprintFestivalSharedReward = 14319, NationCelebBuyPTTQ = 67, ActivityAmazingMeet = 118, TeleportCity = 19019, DanmakuColor = 19022, FromBattle = 12000, HeroReset = 73, ActivityMobileBinding = 109, BarTheBridgeByWater = 2103, GVGMajorBetPlaceBet = 19504, SEASON_TEAM_REWARD = 19132, CrossStatePunish = 11002, NationalParliamentPlan = 14145, UnionWeiGuardBarracksRetRedif = 5027, RebelResetGuard = 135, WorldHorn = 19026, GodEquipStorage = 11006, Legend = 15580, ShopRefresh = 21, CbtPayCashOut = 2104, ExpeditionPass = 13200, HeroEnlighten = 14160, UnionHistoryUnBind = 14104, GlobalTaskReward = 57, GrabRedPacket = 19136, HexagramDivination = 14400, GMTRewardItem = 19116, CompleteEngagedTask = 14159, BuyUnionGift = 5014, ActivitySevenDaysTask = 105, ReturnSignIn = 14131, CommunitySubscribe = 108, UnionHistoryItemSend = 14103, Sweep = 6001, OfficialSealCoinModify = 19115, SkillUpgrade = 17, ShopBuy = 12, TowerLevelReward = 55, ScenarioAdvancedSystemUnlock = 14445, UnionHistoryItemClear = 14102, JNMJUseStratagem = 76, AlchemyElixir = 5008, ActivityProsperityStage = 103, ResetCustomHero = 15576, GarinStorage = 19004, CustomHeroUnLockMaster = 15562, UnionBindUnionHistory = 14100, PolicyAssist = 14151, UnlockBoat = 19316, Assault = 14154, DanmakuHasSensitiveWord = 13304, MinuteHarvest = 1, IFStoryHeroExchange = 72, ActivityBattlePass = 117, CustomHeroTravelSkill = 15563, RedPackageReFund = 19137, PlayerDealFinished = 11008, Repair = 14152, GroupSkillReset = 19011, EquipRefineConsume = 13004, OfficialSealSkillArmyRecruit = 19114, UnionTask = 27, BoatMaterialPVPProduct = 19315, NationCelebBuyDSSJ = 65, GratitudeReward = 14311, ApplyTemplateArmyTeam = 14110, EquipDianhuaConsume = 13005, ChangeRole = 5013, PromotionOfficialPoints = 15558, FameRewardGet = 6667, OutSideSkillFailReturn = 19308, NewDeadToRedif = 19007, GiveFriendShopItemRevert = 14142, ActivitySevenDaysCheckIn = 104, UnlockWarbook = 60, WATCHVIDEO_SHARE_REWARD = 19126, TalentCallToArmy = 19001, HexagramComposite = 14401, ActivityTigerTentPersonal = 14148, DuanwuReward = 15567, UnlockArmsAdvanced = 5015, QimenTeleport = 5026, TaskReward = 14, AchievementReward = 58, AvatarRename = 19024, CommunityNotOfficialFollow = 133, DeadToRedifInSoulLimit = 15575, CardArenaPointsWinnerReward = 14001, AllocationTroops = 130, CommunityFollowUs = 107, ReturnInviteTotalProgress = 14144, StrongHoldTowerLevelReward = 78, GVGScoreToTalentExp = 19124, PoetryActivityDailyReward = 14323, GVGSupport = 19121, GetFamousHeroSelect = 19021, SPRING_FESTIVAL_LOTTERY_GETREWARD = 19144, AnniversaryPackageDrawGetAccReward = 119, BoatPartComposite = 19312, EquipExchangeForge = 15574, Pay = 2100, CommunityJoinGroup = 106, HubenTechUpgrade = 137, PickHorseConmuse = 13100, AuctionManualToAuto = 15582, ActivityDayCheckIn = 100, CBTCarnival = 19016, OccupyGetResource = 15560, TIANJI_BOX_TREASURE_GENERATE = 19502 }
CommonConst["UnionAction"] = { CreateLegion = 300, AddLegionMember = 330, DelLegionMember = 340, ChangeLegionLeader = 350, RenameLegion = 360, OccupyCity = 100, DismissLegion = 301, RemoveMember = 410, AddConstruct = 500, Create = 1, DelConstruct = 510, UpgradeTech = 200, DelLegionCity = 320, LossCity = 101, AddMember = 400, AddLegionCity = 310 }
CommonConst["BUFFDispatchType"] = { UNION_CITY_ADDITHION_SEAT_NORAML = 3, UNION_CITY_ADDITHION_SEAT = 1, UNION_CITY_ADDITHION_SEAT_HIGHT = 2 }
CommonConst["BUFFDispatchType2Str"] = {}
for v_6, v_7 in pairs(CommonConst["BUFFDispatchType"]) do
    CommonConst["BUFFDispatchType2Str"][v_7] = v_6
end
CommonConst["UnionBuildingType"] = { IronWorks = 4, BaseTrick = 12, Market = 5, Barback = 2, WareHouse = 3, StrategyHouse = 6, Palace = 1 }
CommonConst["UnionNationState"] = { NotFoundNation = 1, IsNation = 3, FoundingNation = 2 }
CommonConst["UnionNationSelectState"] = { disable = 1, enable = 0 }
CommonConst["ManorBuildingType"] = { Smithy = 14, Stargazing = 28, Recruit = 26, Conscription = 3, TrainStation = 11, MilitaryCamp = 12, RoleBuild = 27, Hall = 1, CombatTrainingCamp = 15, Research = 10, ShopAndTrade = 9, BattleBoat = 30, HorseMarket = 13, Huben = 29 }
CommonConst["ManorBuildingUIDict"] = { [CommonConst["ManorBuildingType"]["Hall"]] = "ThroneHallUI", [CommonConst["ManorBuildingType"]["Research"]] = "NewMilitaryInstituteUI", [CommonConst["ManorBuildingType"]["ShopAndTrade"]] = "ManorShopUI", [CommonConst["ManorBuildingType"]["TrainStation"]] = "TrainStationNewUI", [CommonConst["ManorBuildingType"]["Conscription"]] = "ConscriptUI" }
CommonConst["ConscriptType"] = { MainCity = 1, BodyGuard = 2 }
CommonConst["RoleBuildInfoIdx"] = { RoleId = 1, Name = 11, Prefab = 4, Icon = 2, BuildingIcon = 3 }
CommonConst["FormationIndex2seatIndex"] = { 1, 1, 4, 4, 2, 5, 3, 3, 6, 6 }
CommonConst["COST_MAX_ENERGY"] = 20
CommonConst["FormationPopType"] = { Edit = 1, Read = 2 }
CommonConst["AdditionType"] = { Formation = 1, Fate = 2 }
CommonConst["PerspectiveState"] = { HeadsUp = 1, Overlooking = 2 }
CommonConst["PerspectiveStateStrKey"] = { [CommonConst["PerspectiveState"]["HeadsUp"]] = "PerspectiveSwitch_Overlooking", [CommonConst["PerspectiveState"]["Overlooking"]] = "PerspectiveSwitch_HeadsUp" }
CommonConst["UnionWarStatisticsType"] = { TotalTeamNum = 4, TotalSoldierNum = 5, TotalDefense = 3, CountDown = 1, TotalKill = 2 }
CommonConst["UnionWarStatisticsRank"] = { Kill = 1, Defense = 2 }
CommonConst["BuildingUpgradeUIHandle"] = { Research = 2, Manor = 1, GridDetailInfo = 3 }
CommonConst["HeroSelectLibraryUIHandle"] = { WarbookItemUse = 1, AddArmy = 3, HeroFollow = 5, ArenaTrick = 6, GroupSwitch = 7, ReturnFeatReward = 11, HeroFollowDefense = 9, HeroAides = 10, AddFate = 4, Exchange = 2, HuofengPlotHeros = 8 }
CommonConst["TalentSkillCDType"] = { CDRefresh = 1, DailyRefresh = 0, CDUse = 2, Strategy = 3, CDStore = 4 }
CommonConst["ContentType"] = { X_WWW_Form_Urlencoded = 2, Raw = 3, Json = 1 }
CommonConst["OrderTaskType"] = { questionnaire = 3, biligame_account_cancellation = 2, funplus_pay = 1, bilibili_pay = 4, report = 5 }
CommonConst["TTMiniGameDiamondNumTimes"] = 10
CommonConst["SeasonProcess"] = { Begin = 1, LocalCreateTeam = 4, Match = 6, CrossCreateTeam = 5, Wait = 7, Close = 8, RewardPreview = 3, LockUnion = 2 }
CommonConst["WarBattleType"] = { Max = 3, Min = 1, Big = 3, Mid = 2, Small = 1 }
CommonConst["WarBattleRankType"] = { Union = 3, AvatarFeat = 1, AvatarDead = 4, AvatarKill = 2 }
CommonConst["WarBattleRankInfoType"] = { Union = 1, Avatar = 0 }
CommonConst["WarBattleInfoGenType"] = { CalcProcess = 3, CalcService = 2, Outer = 1 }
CommonConst["WarBattleBlockPageSize"] = 10000
CommonConst["WarBattleConfig"] = { GET_WAR_BATTLE_VIEW_SLICE_NUM = 10, GET_WAR_BATTLE_VIEW_HISTORY_SLICE_NUM = 100, CALC_RESULT_SEND_DELAY_SECONDS = 1, AVATAR_BROADCAST_MAX_DELAY_SECONDS = 1 }
CommonConst["GlobalMidRewardActivityStatus"] = { Settled = 2, GetRankList = 3, None = 1 }
CommonConst["ActivityStatus"] = { NotStart = 1, Running = 2, End = 3 }
CommonConst["ActivityGlobalState"] = { WaitToEnd = 3, FinalEnd = 4, WaitToOpen = 1, WaitToSettle = 2 }
CommonConst["ActivityGlobalLoopState"] = { Destroy = 2, End = 5, Open = 3, Settled = 4, Start = 1, None = 0 }
CommonConst["ActivityGlobalAction"] = { GLOBALRECYCLE_GET_WINNER = 12, GMDrawHorseRaceCustomCards = 18, GetGlobalFireValue = 7, GMAddGlobalFireValue = 5, HorseRacing_GetResult = 2, SpringFestivalGuessNumber_GetResult = 4, GMFinishHorseRacingImmediately = 17, GMTSetFireValueArgs = 9, GMShowFireValueArgs = 10, GOLDRECYCLE_LOTTERY = 11, GOLDRECYCLE_GETPOOLGOLD = 13, SpringFestivalGuessNumber_Guess = 3, SPRINGFESTIVAL_LOTTERY_GETNUMBER = 16, GMTExportTodayData = 8, GMModifyGlobalFireValueScale = 6, HorseRace_GameAction = 15, CenterUpdateRuleLandRank = 19, HorseRacing_Join = 1, HorseRace_Match = 14 }
CommonConst["WorldCupGlobalAction"] = { Last16PredictSettle = 12, QueryOdds = 3, GroupStagePredictClose = 5, QueryMatchData = 2, FinalPredictClose = 23, QuarterPredictSettle = 15, ThirdPredictClose = 20, GMClearAllSoulMatch = 107, SemiPredictOpen = 16, PlaceBetBatch = 11, GroupStagePredictOpen = 4, QuarterPredictOpen = 13, Last16PredictClose = 11, GMSettleCurBet = 104, FinalPredictSettle = 24, CallSoulUploadData = 32, ThirdPredictOpen = 19, GMClearAllMatchCenter = 106, SemiPredictClose = 17, Last32PredictClose = 8, GroupStagePredictSettle = 6, GMUpdateMatchInfo = 103, SemiPredictSettle = 18, GMClearAllMatchSoul = 105, FinalPredictOpen = 22, Last32PredictOpen = 7, Last16PredictOpen = 10, GMTDeleteSingleMatch = 102, UpdateMatchData = 31, GMTUpSingleMatch = 101, ThirdPredictSettle = 21, QuarterPredictClose = 14, Last32PredictSettle = 9, PlaceBet = 1 }
CommonConst["PrizeType"] = { THIRD = 3, FIRST = 1, SECOND = 2, NONE = 0 }
CommonConst["ActivityLoopType"] = { Week = 1, Daily = 2 }
CommonConst["ActivityLoopEndType"] = { NoEnd = 0, TimeToEnd = 1 }
CommonConst["HorseRacingState"] = { Settled = 3, InPlay = 2, Open = 1 }
CommonConst["ActivityUnionAction"] = { FELLOWSHIP_GETTASK = 1, TIGERTENT_CHECKCANREWARD = 3, FELLOWSHIP_ADDTASKPROCESS = 2, TIGERTENT_GETINFO = 4 }
CommonConst["ActivityModuleType"] = { Only = 1, Hide = -1, Main = 0 }
CommonConst["ACTIVITY_GLOBAL_CUSTOM_STATE"] = { End = 2, NotOpen = 0, Open = 1 }
CommonConst["ReturnFeatRewardRewardType"] = { Hero = 1, Skill = 0 }
CommonConst["CommonLotteryPoolStatus"] = { Available = 1, Locked = 0, DrawLimitReached = 2 }
CommonConst["DualPoolLotteryPoolType"] = { Advanced = 2, Basic = 1 }
CommonConst["DualPoolLotteryMaxDrawCountPerRequest"] = 300
CommonConst["DualPoolLotteryRewardPoolScope"] = { Both = 3, Advanced = 2, Basic = 1 }
CommonConst["ActivityAction"] = { SpringFestivalTour_Reward = 337, TigerTent_GetInfo = 311, ReturnTask_GetInfo = 155, Return_ResourceCompensation = 247, BLGActivityPower_GetReward = 202, MobileBinding_GetInfo = 101, CommonSignIn_SignIn = 147, WarbookLibrary_Buy = 191, ReturnGuide_ClickCurServer = 246, BattlePass_ClaimWeeklyTask = 165, PoetryActivity_Success = 223, HeroFollow_SetHero = 269, PoetryActivity_GetInfo = 220, Gratitude_CollectWish = 215, CulturalRelicsCataLogReward = 342, BattlePass_ClaimAllReward = 163, Gratitude_GetReward = 213, GOLDRECYCLE_GETPOOLGOLD = 305, SpringFestivalGuessNumber_GetInfo = 237, AppearanceLottery_ExchangeTicket = 144, RedPackage_SendGrabWish = 329, GetRedPointInfo = 289, SpringFestivalOther_GetReward = 244, ReturnInvite_GetReward = 122, ReturnInvite_MessageRecall = 124, SpringFestivalMain_GetInfo = 233, ProsperityStage_GetInfo = 11, CommonSignIn_GetInfo = 146, HorseRacing_GetResult = 93, BattlePass_ClaimExp = 161, HorseRacing_Join = 92, BLGActivityPower_GetInfo = 201, BattlePass_GetInfo = 160, ReturnTask_GetReward = 153, PoetryActivity_DrawLine = 222, HeroFollow_ReceiveHero = 270, SpringFestivalGuessNumber_GetReward = 239, SpringFestivalOther_Video = 242, GVGMajorBet_GetInfo = 431, Return_SignIn = 113, ReturnTask_GetAccReward = 154, HorseRacing_GetBaseInfo = 400, SignIn_GetInfo = 3, Appointment_GetInfo = 275, AppointmentTask_Like = 279, SpringFestivalLottery_ChangeNotifySetting = 232, GOLDRECYCLE_LOTTERY = 301, AmazingMeet_GetReward = 37, MGSubscribe_GetReward = 283, CommonRiddle_MarkAnswer = 181, MGSubscribe_changeState = 323, Return_GetInfo = 111, PreServerReward_GetInfo = 218, AppearanceLottery_ExchangeItem = 145, WorldCupGroupStagePredictClose = 416, Huofeng_GetReward = 295, PoetryActivity_Fail = 224, MarkRedPoint = 286, Appointment_Log = 276, SevenDaysTask_GetReward = 82, Gratitude_ReceiveOfficialReward = 214, Fellowship_Cheers = 262, SpringFestivalLottery_GetInfo = 227, Gratitude_GiveWine = 212, CBTCarnival_Reward = 300, AppointmentTask_GetInfo = 277, PoetryActivity_StartGame = 221, AppointmentTask_GetAccReward = 282, CommonShop_GetInfo = 290, GOLDRECYCLE_GETCHEST = 302, GOLDRECYCLE_GETTICKET = 303, AppointmentTask_Log = 278, SpringFestivalLottery_ExchangeItem = 231, GOLDRECYCLE_GETWINNER = 304, AppearanceLottery_Draw = 142, RedPackage_GetChannelInfo = 333, MobileBinding_Binding = 103, GOLDJADE_SIGNIN_FINALREWARD = 309, ResourceCompensation_GetInfo = 250, AppearanceLottery_GetReward = 143, CommonShare_GetInfo = 148, PoetryActivity_GetDailyReward = 252, TigerTent_GetReward = 312, TigerTent_UnionGetReward = 313, SignIn_Complement = 2, Realmshaking_GetInfo = 437, AppointmentTask_Share = 280, MidRewardSettle_GetInfo = 71, Fellowship_GetOtherWishesById = 254, InvitationDefense_GetInfo = 318, InvitationDefense_GetReward = 319, Fellowship_GetBaseInfo = 255, CBTCarnival_GetInfo = 298, GVGMajorBet_ExchangeTokenByGold = 435, InvitationDefense_RefreshRecommend = 322, NationRank_GetInfo = 51, InvitationDefense_MessageRecall = 321, HalfYearAnniversaryActivity_Reward = 209, Return_Binding = 114, SevenDaysTask_GetInfo = 81, Fellowship_CancelCollectWish = 260, SpringFestivalTour_Start = 338, Gratitude_GetOtherWishesById = 210, InvitationDefense_CopyReturnCode = 324, RedPackage_Send = 325, RedPackage_Grab = 326, OBT_VideoWangtong_VideoReward = 307, HalfYearAnniversaryActivity_CheckIn = 208, RedPackage_GetPackageList = 327, RedPackage_GetRedPackageDetailInfo = 328, SpringFestivalLottery_GetReward = 229, CommonShop_ImportantItem = 292, ReturnInvite_GetInfo = 121, RedPackage_GetBaseInfo = 330, RedPackage_ReceiveAccReward = 331, OBT_VideoWangtong_VideoGetInfo = 308, Fellowship_SendWish = 256, HeroFollowDefense_SetHero = 316, SpringFestivalTour_Unlock = 336, Fellowship_DanmuEasterEgg = 263, LeagueAttackCity_GetInfo = 61, ReturnGuide_PopUp = 249, HeroFollowDefense_GetInfo = 314, FirstCapture_GetInfo = 21, WarbookLibrary_GetInfo = 192, HuarongRoadActivity_GetInfo = 440, OBT_VideoWantong_Video = 306, CulturalRelicsDig = 340, StoryGamesActivity_GetInfo = 296, CommonShare_GetReward = 149, AnniversaryPackageDraw_GetInfo = 265, FlipCard_GetDailyReward = 267, CulturalRelicsIndentification = 341, ProsperityStage_GetReward = 12, ServerHeat_GetInfo = 350, RuleLand_GetInfo = 351, SpringFestivalCard_GetReward = 236, CommonActivityTaskShare = 344, ReturnPass_GetInfo = 345, ReturnPass_GetReward = 346, ReturnFeatReward_GetInfo = 347, ReturnFeatReward_Select = 348, ReturnFeatReward_Reward = 349, FactionMidRewardSettle_GetInfo = 274, GOLDJADE_TASK_REWARD = 310, HorseRacing_MatchOperate = 401, SpringFestivalGuessNumber_Guess = 238, SignIn_SignIn = 1, WorldCupPhase2QueryBetRecords = 412, CommonRiddle_RecordBiLog = 183, CommonShop_BuyItem = 291, CulturalRelicsSell = 343, ShangJin_GetReward = 95, HorseRacing_GameAction = 403, HeroFollowDefense_Bind = 315, ChampionServer_GetInfo = 285, AnniversaryPackageDraw_GetReward = 266, GOLDJADE_TASK_REWARD_ALL = 405, SpringFestivalCard_GetInfo = 234, HeroFollow_GetInfo = 268, WorldCupGeInfo = 406, WorldCupPhase1SubmitPrediction = 407, WorldCupClaimReward = 408, WorldCupPhase2PlaceBet = 409, Community_GetReward = 32, HorseRacing_GetHistory = 402, ShangJin_GetInfo = 94, Fellowship_CollectWish = 259, ReturnGuide_GetInfo = 245, InvitationGroupActivity_ClickNewServer = 273, HorseRacing_GetInfo = 91, SignIn_Acc = 4, Gratitude_CancelCollectWish = 216, WorldCupExchangeTokenByGold = 413, SpringFestivalLottery_ExchangeTicket = 230, WorldCupUpdateMatch = 414, PreServerReward_ReceiveReward = 219, Fellowship_DeleteWish = 261, Huofeng_GetInfo = 293, RemedySignIn_SignInRemedy = 430, WorldCupPredictOpen = 418, SecondAnniversaryBack_GetInfo = 425, TTGameStationClaimReward = 421, ReturnGuide_ClickNewServer = 248, ReturnBattlepass_GetInfo = 422, CommonRiddle_GetReward = 182, MobileBinding_RequestCaptcha = 102, ReturnBattlepass_GetReward = 423, SeasonSharing_GetInfo = 131, Huofeng_RecordScore = 294, Community_GetInfo = 31, SpringFestivalOther_VideoGetInfo = 241, SprintFestivalOther_GetInfo = 240, ReturnMonthCardWelfare_GetInfo = 424, WorldCupPredictSettle = 420, InvitationGroupActivity_GetInfo = 271, OperationalTaskActivity_GetInfo = 253, Fellowship_ReceiveOfficialReward = 258, RedPackage_MyPackageReceiveInfo = 332, SecondAnniversaryBack_GetReward = 426, Tour_GetInfo = 151, ProsperityRank_GetInfo = 41, Gratitude_DeleteWish = 217, ReturnInvite_GetRecommendList = 123, Fellowship_GetUnlockTaskList = 264, AnniversaryMonthlyCard_GetInfo = 427, SpringFestivalOther_VideoReward = 243, BattlePass_ClaimReward = 162, CommonRiddle_GetInfo = 180, RemedySignIn_GetInfo = 428, StoryGamesActivity_StartGame = 297, SpringFestivalCard_Complete = 235, ResourceCompensation_GetReward = 251, Fellowship_GetReward = 257, RemedySignIn_SignIn = 429, Return_Gift = 112, BattlePass_ClaimDailyTask = 164, AppearanceLottery_GetInfo = 141, WorldCupGroupStagePredictSettle = 417, WorldCupQueryOdds = 410, SPRINGFESTIVAL_LOTTERY_GETINFO = 334, AppointmentTask_GetReward = 281, SpringFestivalTour_GetInfo = 335, InvitationGroupActivity_LevelUp = 272, SpringFestivalLottery_Draw = 228, Return_BindingCheck = 115, GVGMajorBet_ClaimFreeToken = 432, GVGMajorBet_PlaceBet = 433, InvitationDefense_GetRecommendList = 320, SeasonSharing_FirstShare = 132, PoetryActivity_EndGame = 226, MGSubscribe_GetInfo = 284, Gratitude_GetBaseInfo = 211, PoetryActivity_GetReward = 225, Return_MonthCardReward = 150, GVGMajorBet_MatchSettled = 436, HeroFollowDefense_Reward = 317, Tour_Start = 152, CBTCarnival_OrderReward = 299, CulturalRelicsInfo = 339, FirstCapture_GetReward = 22, AmazingMeet_GetInfo = 36, WorldCupGroupStagePredictOpen = 415, HuarongRoadActivity_Success = 441, HuarongRoadActivity_GetReward = 442, CommonLottery_GetInfo = 443, CommonLottery_Draw = 438, WorldCupPredictClose = 419, CommonLottery_ClaimAccReward = 439, ReturnInvite_RefreshReommend = 125, SevenDaysTask_GetAccReward = 83 }
CommonConst["PullAccOfficialDataStatus"] = { Done = 2, Requesting = 1, None = 0 }
CommonConst["ActivityShopItemStatus"] = { Saled = 2, Normal = 1 }
CommonConst["StrategyToID"] = { QiuShiXingFa = 115, PoFuChenZhou = 23 }
CommonConst["ActivityCloseReason"] = { NotOpen = 0, MaxPower = 2, ThisSeaonNotOpen = 4, Other = 5, End = 1, AllRewarded = 3, LockTips = 6 }
CommonConst["ActivityTaskType"] = { Rewarded = 2, Available = 1, UnReward = 0 }
CommonConst["ActivitySettledState"] = { Settled = 1, ActivityEnd = 2, NotSettled = 0 }
CommonConst["RewardStatus"] = { Rewarded = 2, Available = 1, UnReward = 0 }
CommonConst["ActivityBeginTimeType"] = { NotOpen = 4, WithSeasonProcess = 7, ByTimestampGlobalManaged = 12, ByTrigger = 8, WithSeasonProcessToEnd = 9, ByLogoutTime = 6, WithSeasonProcessMinWindow = 10, AfterServerBeginNextDay = 11, WithGlobalTask = 2, Min = 1, ByTimestamp = 5, AfterPlayerCreate = 3, AfterServerBegin = 1, Max = 12 }
CommonConst["ActivityLastTimeType"] = { NextDay = 1, LastToSeasonEnd = 3, Immediately = 2 }
CommonConst["ActivityPermanentType"] = { LotteryPool = 1, None = 0 }
CommonConst["PermanentLotteryId"] = { RareSkinGem = 1001, SPZhouyuSkin = 1002 }
CommonConst["ActivityEndTimeType"] = { AfterActivityEnd = 1, WithGlobalTask = 2 }
CommonConst["UnionPostInActivity"] = { Leaders = 1, OtherMember = 3, OtherOfficial = 2 }
CommonConst["FeastOfficialType"] = { LeaderOrDeputyLeader = 1, OtherOfficial = 2 }
CommonConst["MainActivityCountDownType"] = { NearEnd = 2, Normal = 1, None = 0 }
CommonConst["DBQueryType"] = { Ascending = 1, Descending = -1 }
CommonConst["DBTableMaxNum"] = 2147483647
CommonConst["ScheduleStatus"] = { Idle = 1, Upgrade = 3, Build = 2, Wait = 4 }
CommonConst["ScheduleType"] = { Military = 3, Manor = 2, None = 1 }
CommonConst["ResearchType"] = { Military = 2, Money = 1, Battle = 3 }
CommonConst["ControlArmyAuthType"] = { ["AuthUnion"] = bit32.lshift(1, 0) }
CommonConst["BattleBaseMapType"] = { UNION = 2, PLAYER = 1, UNION_BLOCK = 4, PLAYER_BLOCK = 3 }
CommonConst["BattleBaseRelationType"] = { ALL = 1000, PlayerManorSweep = 10, StrongHoldTower = 11, SwordGuard = 12, Expedition = 7, Arena = 6, PlayerStar = 9, CoordExploit = 5, Tower = 3, UnionExploit = 4, PVP = 1, PlayerOccupy = 8, Exploit = 2 }
CommonConst["BattleBaseRelationReqType"] = { SyncStarInfo = 5, JustFind = 2, StarInfo = 3, AppendBattle = 1, UnStarInfo = 4 }
CommonConst["BattleLoaderType"] = { Muti = 3, Relation = 1, Normal = 2 }
CommonConst["BattleLoaderErrCode"] = { BattleIdInValid = 1 }
CommonConst["BattleReportType"] = { Block = 2, Single = 1 }
CommonConst["BattleRelationState"] = { LoadBattleReport = 1, Normal = 0 }
CommonConst["BattleSearchUnitState"] = { LoadBattleReport = 1, Normal = 0 }
CommonConst["BattleBlockGetWay"] = { FromStar = 1, Normal = 0 }
CommonConst["ItemUseCmd"] = { Unload = 2, Equip = 1 }
CommonConst["ArmyMarchEmojiType"] = { Word = 2, Emoji = 1 }
CommonConst["ArmyMapShowMaxNum"] = 6
CommonConst["AOILevel2DataType"] = { "LAYERDETAILINFO", "LAYERSIMPLEINFO", "LAYEROVERALLINFO" }
CommonConst["AOILodChunkState"] = { NeedUpdate = 1, UpToData = 2 }
CommonConst["AOILodLayer"] = { None = 0, Block = bit32.lshift(1, 1), ["Resource"] = bit32.lshift(1, 2), ["Enemy"] = bit32.lshift(1, 3), ["Tag"] = bit32.lshift(1, 4), ["Tactics"] = bit32.lshift(1, 5) }
local _AOILodLayerAll = 0
for v_7, v_8 in pairs(CommonConst["AOILodLayer"]) do
    _AOILodLayerAll = bit32["bor"](_AOILodLayerAll, v_8)
end
CommonConst["AOILodLayer"]["All"] = _AOILodLayerAll
CommonConst["SynWhenUnionDataChange"] = { "unionNationTitleId", "unionName", "unionShortName", "unionNationBuildId", "curAppearanceDict", "faction" }
CommonConst["EquipmentBaseAttr"] = { Might = "might", Intelligence = "intelligence", Defence = "defence", Speed = "speed" }
local realBaseAttr = {}
for v_8, v_9 in pairs(CommonConst["EquipmentBaseAttr"]) do
    realBaseAttr[v_9] = true
end
CommonConst["RealEquipmentBaseAttr"] = realBaseAttr
CommonConst["EquipmentSpecialAttr"] = { Effect = "effect", Skill = "skill" }
CommonConst["EquipRelationAttr"] = { HeroUniqueId = "heroUniqueId", InSeasonBag = "inSeasonBag", IsGodBreak = "isGodBreak", IsCrossSeason = "isCrossSeason" }
CommonConst["EquipmentMaxSkillNum"] = 1
CommonConst["EquipmentMaxEffectNum"] = 1
CommonConst["EquipmentMaxSkillEffectNum"] = (CommonConst["EquipmentMaxSkillNum"] + CommonConst["EquipmentMaxEffectNum"])
CommonConst["AOIBroadcastType"] = { BroadcastArmyEWCmd = 1, BroadcastEventIdByCoord = 2 }
CommonConst["CarrierType"] = { RebelArmy = 13, BaggageVehicle = 8, Catapult = 5, AvatarSceneArmy = 1, CityLegion = 6, TribalTurretChariot = 19, FoodEscortVehicle = 30, EliteCampAIArmy = 31, RammingVehicle = 3, ReliefForce = 10, AILegion = 12, MainCityLegion = 9, HubenLegion = 15, ReinforceLegion = 25, BarbarianArmy = 17, AIArmy = 11, SceneArmyGroup = 2, OfficialLegion = 16, RebelLegion = 14, TribeLegion = 18, UnionShip = 20, ThunderboltVehicle = 4, Suspicious = 7 }
CommonConst["UnionShipOperationType"] = { TeamIn = 2, Build = 1, TeamOut = 3 }
CommonConst["CityShipYardState"] = { Building = 1, Normal = 0 }
CommonConst["ArmyCfgCarrierID"] = { TribalTurretChariot = 15 }
if IS_CLIENT then
    CommonConst["CarrierType"]["ClientWildEnemy"] = 100000
    CommonConst["CarrierType"]["ClientNPC"] = 100001
end
CommonConst["LegionFindPathCmdToCarrierTypes"] = { [CommonConst.FINDPATHCMD.CityLegionGarrison] = { [1] = CommonConst["CarrierType"]["MainCityLegion"], [2] = CommonConst["CarrierType"]["HubenLegion"], [3] = CommonConst["CarrierType"]["RebelLegion"] }, [CommonConst.FINDPATHCMD.BuildStageStrikeDrum] = { [1] = CommonConst["CarrierType"]["TribeLegion"] } }
CommonConst["BuildConstructionCode"] = { notInGlobalTask = 13, noConnectingGrid = 15, ForageCostConInSupplyRange = 3, maxUpperLimit = 10, notActiveStrategy = 16, notInUnionRoleFoundation = 12, TalentNotEnough = 8, Success = 1, CrossingUnLockValid = 6, ResNotEnough = 2, curCanBuildLimit = 9, GridNotEnough = 4, onlyCanBuildInOwnUnion = 14, DisValid = 5, notInFoundation = 11, TalentIsInCD = 18, NeedHaveUnion = 7, resTypeAndLvNotMatch = 17 }
CommonConst["NeutralitySetp"] = { End = 2, Start = 1, None = 0 }
CommonConst["NoticePullFailRequestCD"] = 3000
CommonConst["ServerExtraDataPullFailRequestCD"] = 3000
CommonConst["GamePlayOperate"] = { Predetermine = 1, ModifyPVECrusadeNPCBuffNum = 4, ModifyPVECrusadeStartTs = 5, ModifyAppointInfo = 3, JoinFoodEscort = 10, CancelPredetermine = 2 }
CommonConst["ArmyPredetermineOperate"] = { Add = 1, Remove = 2 }
CommonConst["GamePlayOperateFunc"] = { [CommonConst["GamePlayOperate"].Predetermine] = "ProcessPredetermineEvent", [CommonConst["GamePlayOperate"]["CancelPredetermine"]] = "ProcessCancelPredetermineEvent", [CommonConst["GamePlayOperate"]["ModifyAppointInfo"]] = "ProcessModifyAppointInfoEvent", [CommonConst["GamePlayOperate"]["ModifyPVECrusadeNPCBuffNum"]] = "ProcessModifyPVECrusadeNPCBuffNumEvent", [CommonConst["GamePlayOperate"]["ModifyPVECrusadeStartTs"]] = "ProcessModifyPVECrusadeStartTsEvent", [CommonConst["GamePlayOperate"]["JoinFoodEscort"]] = "ProcessJoinFoodEscortEvent" }
CommonConst["AvatarNotAllowEventCmd"] = { [CommonConst["GameEventCMD"]["PVECrusadeTask"]] = true, [CommonConst["GameEventCMD"]["CrusadeWarlordsGarrisonTask"]] = true }
CommonConst["BattleBroadcastType"] = { BATTLE_NUM = 1, BATTLE_MAX = 2 }
CommonConst["NOTIFY_CODE_LEVEL"] = { RE_LOGIN = 2, QUIT = 1 }
CommonConst["ShopConditionType"] = { WenDing = 2, BaYe = 1, SaiJi = 3 }
CommonConst["ShopRefreshWay"] = { System = 1, Unlock = 3, Player = 2 }
CommonConst["ShopRefreshType"] = { WeekZero = 3, WeekFive = 4, DayFive = 2, ConsumeLevelUp = 7, RestartServer = 6, DayZero = 1, LevelChange = 5, LevelChangeKeepItems = 8 }
CommonConst["ShopRefreshMethod"] = { Reset = 1, Incre = 2 }
CommonConst["ShopType"] = { YanWu = 5, HeroSkin = 6, SeasonShop = 7, FeatShop = 3, HoldemPokerShop = 25, FamousRecruitShop = 8, AppearanceShop = 9, WeeklyShop = 26, RareSkinGemShop = 16, ActivityShop = 11, UnionShop = 2, CrossSeasonShop = 13, ScrollShop = 12, DailyShop = 1, GVGInRoomShop = 15, BattleBoatShop = 20, GVGShop = 14, ActiveShop = 10, WarbookLibrary = -100, None = 0 }
CommonConst["ShopFreeRefreshType"] = { Time = 1, LevelUp = 2 }
CommonConst["ShopBuyCondition"] = { Conquer = 2, FirstGroup = 1 }
CommonConst["AppearanceShopItemType"] = { SkillAppearancePackage = 4, ComboAppearance = 5, HeroAppearance = 1, SkillAppearance = 3, SinglePrizeActivity = 6, DoublePrizeActivity = 7, HeroAppearanceSet = 8, HeroAppearancePackage = 2 }
CommonConst["ParcelType"] = { FireParcel = 1, TrapParcel = 2, SmokeSignalParcel = 4, BurnBlockParcel = 3 }
CommonConst["EquipmentPool"] = { All = 0, BoxPool = 1, ComposePool = 2 }
CommonConst["LegionSpecialCMD"] = { All = 0, Legion = 1, LegionArmy = 2 }
CommonConst["LegionOpTargetType"] = { UnionNpcCity = 1, AvatarMainCity = 2, HavenBuild = 3 }
CommonConst["ScreenEffectLevel"] = { Ultra = 5, Low = 2, Lowest = 1, High = 4, Mid = 3 }
CommonConst["UnionFacilityType"] = { Engine = 2, Fire = 3, Reclamation = 1, Role = 4 }
CommonConst["UnionRoleFacilityType"] = { MedicalLodge = 5, TunnelIn = 4, QiMen = 1, ShenJiCamp = 3, Trebuchet = 2 }
CommonConst["UnionRoleFacilityType2RoleType"] = { [CommonConst["UnionRoleFacilityType"]["QiMen"]] = CommonConst["RoleType"]["MS"], [CommonConst["UnionRoleFacilityType"]["Trebuchet"]] = CommonConst["RoleType"]["JS"], [CommonConst["UnionRoleFacilityType"]["ShenJiCamp"]] = CommonConst["RoleType"]["YX"], [CommonConst["UnionRoleFacilityType"]["TunnelIn"]] = CommonConst["RoleType"]["YX"], [CommonConst["UnionRoleFacilityType"]["MedicalLodge"]] = CommonConst["RoleType"]["YZ"] }
CommonConst["UnionRoleFacilityMaxShowCnt"] = 100
CommonConst["CommunityType"] = { WeChatOfficialAccount = 1, WeChatOfficialAccount2 = 7, YouTube = 1002, WeChatGameCircle = 10, RedNote = 11, BilibiliUP = 4, Channel = 9, Facebook = 1001, WeChatMiniProgram = 8, Bahamut = 1003, WeChatEnterpriseGroup = 2, Discord = 1004, QQGroup = 3, TapTap = 5 }
CommonConst["ActivityOfficialType"] = { NotOfficial = 2, Official = 1 }
CommonConst["TalentSkillDescType"] = { CDRefresh = 1, DailyRefresh = 0, Passive = 2 }
CommonConst["TalentSkillType"] = { Common = 0, Building = 1 }
CommonConst["CardState"] = { Static = 1, Dynamic = 2 }
CommonConst["AttrValueMap"] = { [1] = { maxValueKey = "attr_max_value", minValueKey = "attr_min_value" }, [2] = { maxValueKey = "sub_attr_max_value", minValueKey = "sub_attr_min_value" } }
CommonConst["battleFailNum"] = 3
CommonConst["UnionConstructionType"] = { Role = 4, UnionSiegeCamp = 5001, UnionConstruction = 5000, Reclamation = 1, UnionCamp = 5002, UnionOtherBuild = 6000, UnionAICamp = 5003, FireStrategy = 3, Instrument = 2 }
CommonConst["RoleTypeToUnionRoleStructureType"] = { [CommonConst["RoleType"]["XJ"]] = CommonConst["StructureType"]["UnionXJConstruction"], [CommonConst["RoleType"]["YZ"]] = CommonConst["StructureType"]["UnionYZConstruction"], [CommonConst["RoleType"]["JS"]] = CommonConst["StructureType"]["UnionJSConstruction"], [CommonConst["RoleType"]["MS"]] = CommonConst["StructureType"]["UnionMSConstruction"], [CommonConst["RoleType"]["TK"]] = CommonConst["StructureType"]["UnionTKConstruction"], [CommonConst["RoleType"]["YX"]] = CommonConst["StructureType"]["UnionYXConstruction"] }
CommonConst["RoleTypeToMasterSkillID"] = { [CommonConst["RoleType"]["XJ"]] = 2103, [CommonConst["RoleType"]["YZ"]] = 5103, [CommonConst["RoleType"]["JS"]] = 4103, [CommonConst["RoleType"]["MS"]] = 3103, [CommonConst["RoleType"]["TK"]] = 1103, [CommonConst["RoleType"]["YX"]] = 6103 }
CommonConst["UnionMemActiveState"] = { Inactive = 3, New = 1, Weak = 2, None = 0 }
CommonConst["UnionDismissingState"] = { NotStart = 0, End = 2, Start = 1 }
CommonConst["JoinTeamReason"] = { CreateJoin = 3, Invited = 2, AutoJoin = 4, Normal = 1 }
CommonConst["PlayerRecycleState"] = { NotStart = 0, End = 2, Start = 1, HardRecycle = 3 }
CommonConst["PlayerMasterAvatarRecycleState"] = { End = 2, Running = 1 }
CommonConst["DBAsyncLoadType"] = { ByCondition = 1, ByKey = 0 }
CommonConst["MarkType"] = { SelfBuild = 3, Union = 1, Player = 2 }
CommonConst["SkillPanelType"] = { Aid = 5, Damage = 1, Trick = 2, Heal = 3, Defend = 4 }
CommonConst["TalentSkillRecordId"] = { CampForageTimes = 50, BlockUpgradeTimes = 49, FalseReportProficientTimes = 58, BuildStrengthenTimes = 61, RecuperationNum = 31, FireDuraDamage = 21, ExtinguishTimes = 22, StealthOther = 30, Resource = 36, SaveSelfLives = 70, BlockRefresh = 28, BattleHarderReturnRedifNum = 52, FakeArmyTroop = 23, BurnBlockCnt = 73, RenXinPickUpTimes = 65, PolicyAssistTimes = 66, RepairHpNum = 63, SXTunnelInAndOutTimes = 68, AmbushBattleTimes = 69, QiMenTeleportTimes = 60, CatapultDamage = 12, TrapEnhanceTimes = 43, BringBackLife = 25, MedicalNum = 71, SaveLives = 15, ArrowTowerDamage = 10, FightToSustain = 27, ShenJiCampBuildTimes = 67, ReturnFood = 37, FakeArmyEnhanceTimes = 44, DashGOGOGOCnt = 74, BattleHarderExtraRedif = 75, VisitTimes = 45, BuildBarricade = 7, EmerMobilizationCnt = 76, TrapSiegeDamage = 19, BatteringRamDamage = 11, CallToArmyTimes = 54, ReduceInjured = 26, ConscriptGrainElevatorBuildTimes = 79, WheatFieldForageNum = 80, FireArmyDamage = 20, StealthSelf = 29, GiftResource = 16, RobustReturnRedifNum = 64, AssaultRedif = 47, ExtraCollectNum = 78, TrebuchetArmyDamage = 39, FakeArmyAttack = 24, BuildBatteringRam = 8, BingXingGuiDaoTotalTime = 59, GiftElixir = 14, BuildCatapult = 9, PvpBattleGetTroop = 5, AddExRedif = 4, ProficientTradeNum = 55, AssaultDead = 17, BeforeBattleBuffTotalTime = 51, TrebuchetDuraDamage = 38, Copper = 35, FireEnhanceTimes = 42, SeekHelpProficientTimes = 57, SeekHelpFeatNum = 56, SupplyForage = 2, OrganizeTeamExpeditionTimes = 53, FastHelpTimes = 72, RecuperationArmy = 32, AlchemyElixir = 13, MakeEquip = 33, ReserveExp = 34, WatchTowerFeatNum = 62, XuanhujishiCurlTroop = 77, GrainElevatorBuildTimes = 48, IncorporateTimes = 46, BumperHarvest = 3, SpatialJumpUseTimes = 41, BuildArrowTower = 6, TrapArmyDamage = 18, GrainStorageForageUse = 40, BlockCollect = 1 }
CommonConst["SupplyForageType"] = { Directly = 1, Slowly = 2 }
CommonConst["NewsTickerHeroUpLvId"] = 10
CommonConst["NewsTickerGMTId"] = 1
CommonConst["NewsTickerType"] = { GVGLeftMessage = 7, System = 1, FeatRankWorldHorn = 34, FactionChooseWorldHorn = 35, PlayerMessage = 3, GVGHonorMessage = 8, RedPackage26 = 30, Player = 2, HeroUpLevel = 4 }
CommonConst["AIXiwenType"] = { FeatRank = 1, FactionChoose = 2 }
CommonConst["NewsTickerMoveDire"] = { Right2Left = 1, Down2Up = 2 }
CommonConst["WorldHornSpriteType"] = { NewTicker = 3, SampleNode = 2, ChatBg = 1, TopChat = 4 }
CommonConst["PayType"] = { INAPP = 0, SUBS = 1 }
CommonConst["RechargeType"] = { NORMAL = 0, MONTHLYCARD = 1 }
CommonConst["WelfareAction"] = { GetInfo = 1, GetReward = 2 }
CommonConst["WelfareTaskType"] = { Rewarded = 2, Available = 1, UnReward = 0 }
CommonConst["DirectPayMonthCardState"] = { DirectUse = 1, TransToItem = 2, None = 0 }
CommonConst["WelfareType"] = { MonthlyCardGift = 6, Shop = 1, AccRecharge = 4, MonthlyCardBuyBoth = 10, AccRechargeDetail = 5, ReturnBP = 13, AnniversaryShop = 9, DirectPayPackageSix = 7, AnniversaryShop2026 = 14, MonthlyCard = 2, AnniversaryMonthlyCard = 15, DirectPayPackageEighteen = 8, FristRecharge = 3, MinigameCardBundle = 11, SpringFestivalRedPacket = 12, ReturnPass = 16 }
CommonConst["WelfareTypeAutoCreateType"] = { UNCREATE = 0, SOUL_AUTO = 21, SOUL_MANUAL = 20, AVATAR_AUTO = 11, AVATAR_MANUAL = 10 }
CommonConst["WelfareState"] = { SwitchNotOpen = -2, NotOpen = -1, Start = 1, End = 2 }
CommonConst["AccRechargeBoxType"] = { AccRecharge = 1, Rebate = 2 }
CommonConst["GiveGiftType"] = { MonthlyCardGift = 1 }
CommonConst["GiveGiftTarget"] = { SwornMember = 2, UnionMember = 1 }
CommonConst["GuideViewType"] = { StrategyWebsite = 1, QiaoMeiAssistant = 2 }
CommonConst["DatabaseFirstToggleType"] = { Information = 3, Role = 5, Union = 6, Guide = 1, Season = 7, Featured = 9, Phrase = 8, Personal = 4, Team = 2 }
CommonConst["DatabaseFirstToggleType2Name"] = { [CommonConst["DatabaseFirstToggleType"]["Guide"]] = "Guide", [CommonConst["DatabaseFirstToggleType"]["Personal"]] = "Personal", [CommonConst["DatabaseFirstToggleType"]["Role"]] = "Role", [CommonConst["DatabaseFirstToggleType"]["Union"]] = "Union", [CommonConst["DatabaseFirstToggleType"]["Season"]] = "Season", [CommonConst["DatabaseFirstToggleType"]["Phrase"]] = "Phrase", [CommonConst["DatabaseFirstToggleType"]["Featured"]] = "Featured" }
CommonConst["DatabaseInformationType"] = { Card = 3, Hero = 1, Skill = 2 }
CommonConst["DatabasePageType"] = { Skill = 3, Guide = 1, Hero = 2, TeamRec = 5, Package = 4 }
CommonConst["DatabaseHeroDetailToggleType"] = { Get = 2, Info = 1, Skill = 3, Team = 4 }
CommonConst["DatabaseBottomBarShowType"] = { ReturnHero = 3, ReturnSkill = 4, FilterSkill = 2, ReturnPackage = 5, FilterHero = 1, None = 6 }
CommonConst["Equipment"] = { Horse = 2, Equip = 1 }
CommonConst["CardArenaMatchState"] = { InitKnockoutMatch = 5, AdjustCardStage = 3, End = 7, KnockoutMatch = 6, OpenActivity = 1, PointMatch = 4, InitPointMatch = 2, None = 0 }
CommonConst["ShareType"] = { AppearanceLottery = 12, UnionThanks = 8, SpringFestivalLotteryNumber = 17, RedPackageShare = 15, SpringFestivalLottery = 11, Recruit = 3, Share_Pic_Goldjade = 14, GVGSettle = 19, LaborDay26Lottery = 20, PermanentLottery = 22, SpringFestival26Lottery = 16, SPHeroSkinLottery = 25, SPHeroSkinLotteryActivity = 26, Hero = 2, ActivityAntiquities = 18, GoldShare = 10, NationalDay26Lottery = 28, Activity = 6, Return = 4, SeasonActivity = 5, SMS = 9, PermanentLotterySurprise = 23, GetHeroSkin = 7, Battle = 1, WorldCupGroupStage = 24, AnniversaryLottery = 13, HonorBadge = 27 }
CommonConst["EquipDataFactor"] = 10
CommonConst["EquipmentForgeType"] = { DianHuaRed = 10, RefineRed = 5, PickHorse = 7, ForgeBlue = 1, ForgeBluePrintArmor = 12, AddEquipDurability = 8, ForgeBluePrintTreasure = 13, ForgeBluePrintStart = 11, ForgeStart = 1, RefineOrange = 4, HighPickHorse = 14, ForgeOrange = 3, ForgeEnd = 3, AddHorseDurability = 9, DianHuaOrange = 6, ForgeBluePrintWeapon = 11, FeedHorse = 15, ForgeBluePrintEnd = 13, ForgePurple = 2, None = 0 }
CommonConst["EquipmentRefineAction"] = { MIN = 0, ChooseTotalMax = 2, ChooseMainMax = 3, ChooseSubMax = 4, ChooseNew = 1, ChooseOld = 0, MAX = 4 }
CommonConst["EquipmentDianhuaAction"] = { ChooseOld = 0, ChooseNew = 1 }
CommonConst["HorseCompositeSourceType"] = { Orange = 3, PurpleOrOrange = 2, Purple = 1 }
CommonConst["HorseCompositeSourceCitiaoNumType"] = { ZeroTwo = 3, OneTwo = 4, TwoTwo = 5, OneOne = 2, ZeroOne = 1, ZeroZero = 0 }
CommonConst["HorseCompositeType"] = { TwoCitiao = 3, ZeroCitiao = 1, OneCitiao = 2 }
CommonConst["SharePlatformAndroid"] = { WB = 7, DOUYIN_PUBLISH = 13, DOUYIN_CONTACT = 14, LINE = 11, SMS = 99, TAPTAP = 0, QZONE = 4, WX_CIRCLE = 6, FB_GROUP = 10, WX = 5, QQ = 3, FB_SNAP = 9, FB = 1, KAKAO = 15, WHATSAPP = 12, DYNAMIC = 8, TW = 2 }
CommonConst["SharePlatformAndroidOverseas"] = { FB_SNAP = 9, FB = 1, FB_GROUP = 10, KAKAO = 15, WHATSAPP = 12, LINE = 11 }
CommonConst["SharePlatformIOS"] = { WB = 4, FB = 7, QZONE = 1, LINE = 10, KAKAO = 13, TAPTAP = 8, WHATSAPP = 9, DYNAMIC = 5, SMS = 99, WX_CIRCLE = 3, WX = 2, Twitter = 6, QQ = 0 }
CommonConst["SharePlatformIOSOverseas"] = { KAKAO = 13, FB = 7, WHATSAPP = 9, LINE = 10 }
CommonConst["SharePlatform"] = {}
CommonConst["SharePlatformOverseas"] = {}
if UNITY_ANDROID then
    CommonConst["SharePlatform"] = CommonConst["SharePlatformAndroid"]
    CommonConst["SharePlatformOverseas"] = CommonConst["SharePlatformAndroidOverseas"]
else
    if UNITY_IOS then
        CommonConst["SharePlatform"] = CommonConst["SharePlatformIOS"]
        CommonConst["SharePlatformOverseas"] = CommonConst["SharePlatformIOSOverseas"]
    end
end
CommonConst["PremiumCustomerType"] = { WHALE_USER = "WHALE_USER", ALLIANCE_MANAGER = "ALLIANCE_MANAGER" }
CommonConst["ExpeditionNodeStatus"] = { Lock = 1, Passed = 3, Unlock = 2 }
CommonConst["ExpeditionNodeEventType"] = { Recover = 2, Buff = 1, None = 0 }
CommonConst["ExpeditionRecoverType"] = { Duration = 2, All = 1, Common = 4, OneTeam = 3 }
CommonConst["MailWriteType"] = { ModifyDecree = 2, Write = 1 }
CommonConst["CongrasTipsType"] = { clickReceive = 2, showReward = 1 }
CommonConst["DelInjuredStateReason"] = { Buff = 5, Skill = 2, Item = 1, Strategy = 4, GM = 3 }
CommonConst["EquipHouseOptType"] = { Dianhua = 3, Dazao = 1, DingxiangDianhua = 4, Cuilian = 2 }
CommonConst["EquipmentType"] = { All = 0, Weapon = 1, Horse = 4, Defence = 2, Cimelia = 3 }
CommonConst["ITEM_MONEY_ID"] = { DianHuaShi = 1000021, TieYingSha = 1000019, UnlockFate = 2101007, Copper = 5 }
CommonConst["ChipType"] = { HeroChip = 1, SkillChip = 2, None = 3 }
CommonConst["ArenaMainFlowUIType"] = { Score = 1, KnockBattleFlow = 6, TeamBattleRule = 2, Result = 7, TeamBattle = 3, TeamBattleWatch = 4, KnockOutBattle = 5 }
CommonConst["ArenaHeroState"] = { AddSupport = 2, Support = 3, RepeatHero = 4, Normal = 1 }
CommonConst["DailyTaskTipsStatus"] = { NotStart = 1, End = 3, Lock = 0, InProcessing = 2 }
CommonConst["BeStrongType"] = { Skill = 3, Hero = 2, Troops = 1, Other = 4 }
CommonConst["BeStrongOtherSubType"] = { Equip = 1, Formation = 4, Horse = 2, WarBook = 5, Hero = 3 }
CommonConst["BeStrongState"] = { Preview = 1, TryAttack = 2, Fail = 3 }
CommonConst["PushType"] = { Mail = 2, Other = 3, Season = 4, Battle = 1 }
CommonConst["RelationCacheNum"] = 2000
CommonConst["BattleIdCacheNum"] = 1000
CommonConst["UnionBlockCacheNum"] = 100000
CommonConst["PlayerBlockCacheNum"] = 100000
CommonConst["BaseMapSaveDiffTime"] = 300
CommonConst["RelationSaveDiffTime"] = 1
CommonConst["RelationClearDiffTime"] = 60
CommonConst["RelationSaveLimitNum"] = 5
CommonConst["RelationShutDownLimitNum"] = 10
CommonConst["RelationClearLimitNum"] = 10
CommonConst["ClearCacheDiffTime"] = 600
CommonConst["BattleBlockMaxNum"] = 100
CommonConst["BattleReportMaxNum"] = 100
CommonConst["BattleBlockPlayerPVPNum"] = 200
CommonConst["BattleBlockUnionPVPNum"] = 300
CommonConst["IncreaseRelationCacheNum"] = 10
CommonConst["BattleSlaveMinAliveNum"] = 4
CommonConst["CachePerFrameProcessNum"] = 5
CommonConst["DeleteQueuePerFrameNum"] = 10
CommonConst["DeleteNumPerOnce"] = 2
CommonConst["MaxSyncBattleListNum"] = 1
CommonConst["MaxSyncSimpleBattleListNum"] = 4
CommonConst["SaveBaseMapKeysNum"] = 5
CommonConst["SaveBaseMapKeysDiffTime"] = 1
CommonConst["BaseMapKeysShutDownLimitNum"] = 10
CommonConst["ShutDownCommonDiffTime"] = 1
CommonConst["ClearBattleMapKeyOutOfDateTime"] = 259200
CommonConst["ClearBattleMapKeyDiffTime"] = 7200
CommonConst["ClearBattleMapKeyMaxNum"] = 100
CommonConst["MAX_SAVE_BATTLE_INFO_ONCE"] = 10
CommonConst["MAX_NOT_DELETE_BATTLE_ID_NUM"] = 500000
CommonConst["BattleStarCacheNum"] = 2000
CommonConst["BattleStarSaveLimitNum"] = 1
CommonConst["BattleStarSaveDiffTime"] = 1
CommonConst["BattleStarShutDownLimitNum"] = 10
CommonConst["BattleSearchTimeDelay"] = 0.1
CommonConst["BattleSearhMaxNum"] = 10
CommonConst["BattleSearchHashPrefix"] = "s"
CommonConst["BattleSearchUnitMaxCacheNum"] = 7000
CommonConst["BattleSearchRequestWorkingNum"] = 100
CommonConst["BattleSearchLoadMaxNum"] = 300
CommonConst["OpenBattleSearch"] = false
CommonConst["BattleReqDelayTime"] = 0.1
CommonConst["PerOnceBattleRecordSaveNum"] = 2
CommonConst["BattleRecordSaveDiffTime"] = 0.1
CommonConst["BattleMasterIdCacheNum"] = 1000
CommonConst["BattleSnapRecordGroupNum"] = 100
CommonConst["BattleSnapReqLockTime"] = 5
CommonConst["UnionMergeState"] = { Accept = 2, Comfirm = 3, Apply = 1, None = 0 }
CommonConst["UnionMergeSide"] = { Recive = 2, Send = 1, None = 0 }
CommonConst["EquipNameColorType"] = { BackpackEquip = 1, EquipHouseEquip = 2 }
CommonConst["UnionBuildingCannotUpgradeReason"] = { LevelAlreadyMax = 2, MoneyNotEnough = 3, PreconditionNotMeet = 4, Upgrading = 1 }
CommonConst["StageFlowType"] = { Expedition = 1, Tower = 0, StrongHold = 2 }
CommonConst["DatabaseFlowAct"] = { LeftTab = 2, CancelDislikes = 13, EnterStrategy = 5, Question = 7, AskQusetion2Ai = 14, Enter = 1, TopTab = 3, Search = 6, ClickAnswer = 8, text = 4, AiReply = 15, AiRetracted = 16, Likes = 10, Dislikes = 11, CancelLikes = 12 }
CommonConst["DatabaseFlowEntrance"] = { NewPlayer = 5, Skill = 3, Chat = 6, Main = 1, Role = 4, Hero = 2 }
CommonConst["BatteryStatus"] = { Charging = "1", NotCharging = "0" }
CommonConst["Permission"] = { ["Push"] = { "android.permission.POST_NOTIFICATIONS" }, ["Photo"] = { "android.permission.READ_EXTERNAL_STORAGE", "android.permission.WRITE_EXTERNAL_STORAGE" } }
CommonConst["AndroidPermissionRequestCode"] = { Photo = 1002, Push = 1001 }
CommonConst["IOSPhotoLibraryPermissionStatus"] = { NotDetermined = "0", Denied = "2", Authorized = "3", Restricted = "1" }
CommonConst["FormatCheckType"] = { SoulFormat = 1 }
CommonConst["AndroidVersion"] = { Android_8_0 = 26, Android_7_0 = 24, Android_7_1_1 = 25, Android_10 = 29, Android_12L = 32, Android_5_0 = 21, Android_6 = 23, Android_12 = 31, Android_14 = 34, Android_11 = 30, Android_5_1 = 22, Android_9 = 28, Android_8_1 = 27, Android_13 = 33 }
CommonConst["ReportCBType"] = { BanByAvatarId = 11, SealByAvatarId = 1 }
CommonConst["BLOCKSCENE_OP_LOCK"] = { BBDEFENDER = 1, OCCUPY = 2 }
CommonConst["ArmyTextureType"] = { Big = 1, Middle = 5, IconWhite = 3, Icon = 2, Small = 4 }
CommonConst["WarBattleDataManagerConfig"] = { MAX_CACHE_NUM = 100 }
CommonConst["StarBattleType"] = { BattleContinuous = 3, Single = 1, Block = 2 }
CommonConst["BattleContinousReportType"] = { PVBarbarianArmy = 1, Normal = 0 }
CommonConst["SelectRightArmyType"] = { Default = 1, ShowBackBtn = 2 }
CommonConst["EventRecordType"] = { DAMAGE_PLAYER_BUILD = 103, FORAGE_TRANS_DESTROY = 214, BUILD_DONE = 108, UNION_PURCHASE_GIFT = 204, ARMY_PULLOUT = 604, BATTLE_PVC = 11, FIRE_PARCEL_DAMAGE_ARMY = 105, UNKNOWN = 0, DECLARE_WAR = 210, CARD_ARENA_FINAL_MATCH_RANK = 403, UNION_CREATE_SOUL = 205, UNION_ATK_NPC_CITY = 107, SOUL_UNION_OFFICIAL_CHANGE = 209, LINEUP_ASSISTANT_LIKE = 506, UNION_CREATE = 203, ARMY_TRANSFER = 605, FORGE_EQUIP = 503, CARD_ARENA_KNOCKOUT_MATCH = 402, BATTLE_PVTO = 6, AVATAR_RECRUIT = 501, AVATAR_CHAT_SCORE = 502, MID_REWARD_SETTLE = 216, PICK_HORSE = 504, LEAVE_UNION_BY_SELF = 208, OCCUPY_CITY = 101, ARMY_MARCH = 602, BATTLE_PVP = 1, FORAGE_TRANS_CREATE = 212, BATTLE_PVEPD = 10, BATTLE_PVCGE = 3, NATION_FOUND = 201, CARD_ARENA_CHAMPION_SOUL = 508, BUILD_DESTROY = 109, BATTLE_PVAR = 7, SOUL_JOIN_UNION = 206, LINEUP_ASSISTANT_COLLECT = 507, ARMY_MASS = 606, LINEUP_ASSISTANT_HELP = 505, ARMY_ATTACK = 603, ADD_FORAGE = 110, NATION_DESTROYED = 202, BATTLE_PVFF = 8, LEAVE_UNION_BY_OTHER = 207, FORAGE_TRANS_CANCEL = 213, BATTLE_PVCE = 4, DAMAGE_CITY = 102, FORAGE_TRANS_END = 215, OCCUPY_BLOCK = 601, ARMY_GARRISON = 608, MOVE_MAIN_CITY = 609, SUPPRESS_TASK = 401, WAR_BATTLE_ID_UPDATE = 404, DAMAGE_GATE = 104, ICE_FORECAST = 701, ICE_START = 702, FIRE_PARCEL_DAMAGE_BUILD = 106, ICE_END = 703, BATTLE_PVSCE = 9, BATTLE_PVSE = 5, ARMY_ENTRUST = 607, DECLARE_WAR_TERMINATE = 211, BATTLE_PVBE = 2 }
CommonConst["MuMuIntegerPair"] = { 9024, 35398 }
CommonConst["RecruitBgUIType"] = { RecruitUI_bg_1105 = 1105, RecruitUI_bg_1403 = 1403, RecruitUI_bg_403 = 403, RecruitUI_bg_9999 = 16, RecruitUI_bg_1201 = 1201, RecruitUI_bg_1203 = 1203, RecruitUI_bg_1503 = 1503, RecruitUI_bg_1103 = 1103, RecruitUI_bg_1007 = 1007, RecruitUI_bg_004 = 4, RecruitUI_bg_1005 = 1005, RecruitUI_bg_903 = 903, RecruitUI_bg_503 = 503, RecruitUI_bg_001_minigram = 14, RecruitUI_bg_1205 = 1205, RecruitUI_bg_1003 = 1003, RecruitUI_bg_901 = 901, RecruitUI_bg_003 = 3, RecruitUI_bg_803 = 803, RecruitUI_bg_801 = 801, RecruitUI_bg_1305 = 1305, RecruitUI_bg_704 = 704, RecruitUI_bg_603 = 603, RecruitUI_bg_702 = 702, RecruitUI_bg_504 = 504, RecruitUI_bg_1303 = 1303, RecruitUI_bg_301 = 301, RecruitUI_bg_006 = 6, RecruitUI_bg_009 = 9, RecruitUI_bg_1803 = 1803, RecruitUI_bg_703 = 703, RecruitUI_bg_1801 = 1801, RecruitUI_bg_802 = 802, RecruitUI_bg_402 = 402, RecruitUI_bg_007 = 7, RecruitUI_bg_902 = 902, RecruitUI_bg_005 = 5, RecruitUI_bg_1401 = 1401, RecruitUI_bg_502 = 502, RecruitUI_bg_008 = 8, RecruitUI_bg_1501 = 1501, RecruitUI_bg_602 = 602, RecruitUI_bg_401 = 401, RecruitUI_bg_1603 = 1603, RecruitUI_bg_1805 = 1805, RecruitUI_bg_1601 = 1601, RecruitUI_bg_001 = 1, RecruitUI_bg_1703 = 1703, RecruitUI_bg_501 = 501, RecruitUI_bg_1001 = 1001, RecruitUI_bg_1701 = 1701, RecruitUI_bg_013 = 13, RecruitUI_bg_1101 = 1101, RecruitUI_bg_002 = 2, RecruitUI_bg_601 = 601, RecruitUI_bg_011 = 11, RecruitUI_bg_203 = 203, RecruitUI_bg_014 = 15, RecruitUI_bg_1405 = 1405, RecruitUI_bg_201 = 201, RecruitUI_bg_701 = 701, RecruitUI_bg_012 = 12, RecruitUI_bg_1505 = 1505, RecruitUI_bg_303 = 303, RecruitUI_bg_1301 = 1301, RecruitUI_bg_202 = 202, RecruitUI_bg_1605 = 1605, RecruitUI_bg_010 = 10, RecruitUI_bg_1705 = 1705 }
CommonConst["PVPCostEnergyReason"] = { InBuildAttack = 1 }
CommonConst["MacroEventType"] = { SmallUnionOccupyCity = 12, TwoSideWarBattle = 7, Tianxiawushuang = 16, OccupyCrossingCityPVP = 4, WarBattleNationDestroy = 1015, Unknown = 0, ForgeRedEquipment = 20, FourSideWarBattle1V3 = 10, OccupyCityPVE = 1, OccupyCrossingCityPVE = 3, RecruitMaster = 13, FirstOccupyResourceBlock = 15, RecruitRedHorse = 21, WarBattleFrontLinePushAdvantage = 1003, NationDestroyed = 6, MicroEventMax = 2000, WarBattleStartSiegeSuccess = 1007, FourSideWarBattle2V2 = 9, Juedifanji = 17, WarBattleNationFound = 1014, MacroEventMin = 1, WarBattleStartSiegeFail = 1009, WarBattleOccupyCityPVP = 1010, WarBattleOccupyCrossingCityPVP = 1012, WarBattleFrontLinePushEqual = 1004, WarBattleOccupyCrossingCityPVE = 1013, WarBattleStartSiegeCrossingSuccess = 1008, Qizuohuoshao = 18, OccupyCityPVP = 2, CreateUnion = 23, WarBattleMapGridUpdate = 1020, WarBattleSiegeCampBuild = 1016, WarBattleAddForage = 1017, WarBattleTransportForage = 1019, Toutiefanche = 19, WarBattleFrontLinePushDisadvantage = 1005, WarBattleOccupyCityPVE = 1011, MicroEventMin = 1001, WarBattleOccupyCity_Unknown = 100002, WarBattleRegroup_Unknown = 100003, WarBattle_Unknown = 100001, LineupAssistantMaster = 26, WarBattleDeclareWar = 1018, WarBattleMicro = 200001, CardArenaMaster = 22, WarBattleStartSiege_Unknown = 100005, WarBattleFrontLinePush_Unknown = 100004, WarBattleFrontLineRegroup = 1002, NationFound = 5, ThreeSideWarBattle = 8, TangledWarBattle = 11, WarBattleCityRegroup = 1001, UnionLeaderChange = 24, ChatMaster = 14, MacroEventMax = 1000, TopFeatJoinUnion = 25 }
CommonConst["MacroEventTypeToName"] = { [CommonConst["MacroEventType"]["Unknown"]] = "未知", [CommonConst["MacroEventType"]["OccupyCityPVE"]] = "攻占城池", [CommonConst["MacroEventType"]["OccupyCityPVP"]] = "攻占敌对城池", [CommonConst["MacroEventType"]["OccupyCrossingCityPVE"]] = "攻占关卡", [CommonConst["MacroEventType"]["OccupyCrossingCityPVP"]] = "攻占敌对关卡", [CommonConst["MacroEventType"]["NationFound"]] = "立国", [CommonConst["MacroEventType"]["NationDestroyed"]] = "灭国", [CommonConst["MacroEventType"]["TwoSideWarBattle"]] = "两方战役", [CommonConst["MacroEventType"]["ThreeSideWarBattle"]] = "三方战役1v2", [CommonConst["MacroEventType"]["FourSideWarBattle2V2"]] = "四方战役2v2", [CommonConst["MacroEventType"]["FourSideWarBattle1V3"]] = "四方战役1v3", [CommonConst["MacroEventType"]["TangledWarBattle"]] = "混战战役", [CommonConst["MacroEventType"]["SmallUnionOccupyCity"]] = "小盟攻城", [CommonConst["MacroEventType"]["RecruitMaster"]] = "抽卡欧皇", [CommonConst["MacroEventType"]["ChatMaster"]] = "聊天龙王", [CommonConst["MacroEventType"]["FirstOccupyResourceBlock"]] = "资源地首占", [CommonConst["MacroEventType"]["Tianxiawushuang"]] = "天下无双", [CommonConst["MacroEventType"]["Juedifanji"]] = "绝地反击", [CommonConst["MacroEventType"]["Qizuohuoshao"]] = "奇佐火烧", [CommonConst["MacroEventType"]["Toutiefanche"]] = "头铁翻车", [CommonConst["MacroEventType"]["ForgeRedEquipment"]] = "绝世装备", [CommonConst["MacroEventType"]["RecruitRedHorse"]] = "绝世马匹", [CommonConst["MacroEventType"]["CardArenaMaster"]] = "演武冠军", [CommonConst["MacroEventType"]["CreateUnion"]] = "建盟" }
CommonConst["MacroEventWarBattleSituation"] = { B_ADVANTAGE_A_LOST_CITY = 6, A_ADVANTAGE_B_LOST_CITY = 3, A_ADVANTAGE_B_FALLBACK = 4, A_ADVANTAGE_B_NATION_DESTROYED = 2, B_ADVANTAGE_A_NATION_DESTROYED = 5, B_ADVANTAGE_A_FALLBACK = 7, EQUAL = 1 }
CommonConst["MacroEventAITemplateArg"] = { ORIGIN_VALUE = 0, STRING_FORMAT = 1, FORMULA = 3, STRING_FORMAT_WITH_VERTICLE_LINE_SPLIT = 2 }
CommonConst["MacroEventAITemplateCacheType"] = { CACHE = 1, NONE = 0 }
CommonConst["PersonalNamePageType"] = { ChangeLineupName = 2, ChangeName = 1, ChangeGVGTeam = 6, ChangeChatGroup = 5, ChangeSwornName = 4, ChangeRoutePlanName = 7, ChangeGVGMajorTeam = 8, ChangeLineupCustomName = 3 }
CommonConst["SocietyPreviewType"] = { Preview = 2, Edit = 1, PreviewHistory = 4, ConfigPreview = 3 }
CommonConst["AddEnergyTeamRenderType"] = { GVGPreImport = 3, UseItem = 1, BattleBondSelect = 4, LineupApply = 2 }
CommonConst["LineupApplyCheckType"] = { haveFormation = 4, changeArmy = 1, usedWarBook = 6, usedArmySkill = 7, haveAllSkill = 3, usedPoint = 5, haveAllHero = 2 }
CommonConst["RecruitPreviewShowType"] = { Common = 1, LineupPreview = 2 }
CommonConst["ServerStatus"] = { SHUTDOWN = 2, MAINTENANCE = 1, NORMAL = 0 }
CommonConst["LinupQueryTeamType"] = { PreviewHistory = 6, Collect = 2, MailPreview = 7, CopyTeam = 4, Preview = 1, ChatPreview = 3, InsertHistory = 5 }
CommonConst["WelfareMonthlyCardType"] = { BOTH_SHI_LU = 1107, QIAN_SHI_LU = 1102, ONE_SMALL_CARD = 1108, WAN_SHI_LU = 1101 }
CommonConst["WelfareMonthlyCardBuyBothType"] = 1107
CommonConst["WelfareMonthlyCardState"] = { Big = 1, Small = 2, All = 3, None = 0 }
CommonConst["MonthlyCardPopupPageChapterLimit"] = 3
CommonConst["WelfareRedPackagePayId"] = 1313
CommonConst["AtkCrossingCityStateType"] = { ResourceStateToBornState = 3, SiliToResourceState = 5, BornStateToBornState = 1, ResourceStateToSili = 4, BornStateToResourceState = 2, LuoyangToSili = 7, SiliToLuoyang = 6, None = 0 }
CommonConst["SandboxDataManagerConfig"] = { MAX_CACHE_NUM = 100, QueryBatchNum = 1 }
CommonConst["SANDBOX_COMMENT_MAX_LENGTH"] = 50
CommonConst["SANDBOX_EVENT_REMARK_MAX_LENGTH"] = 50
CommonConst["SandboxDataType"] = { WarBattle = 2, Daily = 1, Weekly = 3 }
CommonConst["SandboxCommentType"] = { SHIGUAN_COMMENT = 1, WARBATTLE_EVENT_DESC = 3, PLAYER_COMMENT = 2, UNKNOWN = 0 }
CommonConst["SandboxConfig"] = { MAX_PLAYER_NUM_PER_QUERY = 50, GET_ACCESS_TOKEN_MAX_RETRY_COUNT = 3 }
CommonConst["ScreenTouchType"] = { ACTION_MOVE = 3, ACTION_UP = 4, ACTION_DOWN = 2, ACTION_CLICK = 1 }
CommonConst["ScreenMonitorType"] = { StoneProduceLv = 3, ClickBlockTag = 7, MainChat = 11, GoManor = 8, BuildingLv = 4, OutManor = 9, UnionBattleInfo = 14, Login = 2, UnionForageCost = 13, ResearchLv = 5, CoordJump = 1, UnionMember = 12, ClickBlockList = 6, ClickCityMass = 15, CampAddRedif = 10, UnionCoordJump = 16 }
CommonConst["ScreenTouchType2String"] = { [CommonConst["ScreenTouchType"]["ACTION_CLICK"]] = "ACTION_CLICK", [CommonConst["ScreenTouchType"]["ACTION_DOWN"]] = "ACTION_DOWN", [CommonConst["ScreenTouchType"]["ACTION_MOVE"]] = "ACTION_MOVE", [CommonConst["ScreenTouchType"]["ACTION_UP"]] = "ACTION_UP" }
CommonConst["MatchServiceState"] = { DataReady = 3, MatchFinished = 5, Matching = 4, ManualMatchResultWriteToDB = 7, PrepareData = 2, ManualMatchResultWriteToDBFinished = 8, MatchResultWriteToDBDown = 6, None = 1 }
CommonConst["MatchAvatarState"] = { DataFinished = 3, DataInDB = 2, None = 1 }
CommonConst["MatchUnitType"] = { Team = 2, Avatar = 1 }
CommonConst["TeamMatchResultState"] = { WaitForMatchFinish = 2, ReadMatchResultFinished = 5, ReadMatchResult = 4, WaitForMatchResult = 3, None = 1 }
CommonConst["ServerReadMatchResultState"] = { MatchFinished = 2, ReadMatch = 3, None = 1 }
CommonConst["HeroLvExchangeCostType"] = { ForceFree = 4, Money = 2, Item = 3, Free = 1, None = 0 }
CommonConst["SkillResetCostType"] = { Free = 1, Money = 2, Item = 3 }
CommonConst["MuteType"] = { Mute = 1, ChatOnlySelfCanSee = 2, None = 0 }
CommonConst["OpenRatingViewType"] = { InAppRating = 1, OutAppWithStore = 3, InAppWithAppStoreDetail = 2 }
CommonConst["RecruitWishListLimit"] = 2
CommonConst["RecruitBlackListLimit"] = 3
CommonConst["ResearchBattleBuffName"] = "battlebuff"
CommonConst["NationCelebrationStage"] = { Stage1 = 1, Stage2 = 2, Stage4 = 4, StageEnd = 5, StageClose = 6, Stage3 = 3 }
CommonConst["NationCelebrationOpeningStage"] = { [1] = CommonConst["NationCelebrationStage"]["Stage1"], [2] = CommonConst["NationCelebrationStage"]["Stage2"], [3] = CommonConst["NationCelebrationStage"]["Stage3"], [4] = CommonConst["NationCelebrationStage"]["Stage4"] }
CommonConst["NationCelebLimitA"] = { [1] = CommonConst["UnionOfficialType"]["Leader"] }
CommonConst["NationCelebLimitB"] = { [1] = CommonConst["UnionOfficialType"]["DeputyLeader"], [2] = CommonConst["UnionOfficialType"]["DeputyLeader2"], [3] = CommonConst["UnionOfficialType"]["DeputyLeader3"] }
CommonConst["NationCelebLimitB1"] = { [1] = CommonConst["UnionOfficialType"]["Diplomat"] }
CommonConst["NationCelebLimitB2"] = { [1] = CommonConst["UnionOfficialType"]["MilitaryAdviser"] }
CommonConst["NationCelebLimitB3"] = { [1] = CommonConst["UnionOfficialType"]["ShangJunGeneral"], [2] = CommonConst["UnionOfficialType"]["ZhongJunGeneral"], [3] = CommonConst["UnionOfficialType"]["XiaJunGeneral"], [4] = CommonConst["UnionOfficialType"]["DianJunGeneral"], [5] = CommonConst["UnionOfficialType"]["ZhuJunGeneral"], [6] = CommonConst["UnionOfficialType"]["ZheChongGeneral"], [7] = CommonConst["UnionOfficialType"]["YingYangGeneral"], [8] = CommonConst["UnionOfficialType"]["HuBenGeneral"] }
CommonConst["NationCelebGiftID"] = { PTTQ = 2, DSSJ = 1 }
CommonConst["NationCelebAuthType"] = { PTTQOpenAuth = 6, DSSJOpenAuth = 5, PTTQPurchaseAuth = 2, StageBoxAuth = 4, ParticipateAuth = 3, DSSJPurchaseAuth = 1 }
CommonConst["NationCelebAuthAddType"] = { CanAcc = 1, CanNotAcc = -1, NotConsiderCross = 0 }
CommonConst["VoteType"] = { Down = 2, Up = 1, None = 0 }
CommonConst["VoteScene"] = { UnionCelebDecree = 1, UnionCelebCongratsForm = 2 }
CommonConst["NationCelebGiftDropCfgIndex"] = { FirstBuy = 3, Buyer = 1, Player = 2 }
CommonConst["UnionMemberQNGiftState"] = { HaveAdvancedPillGift = 3, InStock = 2, Unlock = 1, None = 0 }
CommonConst["QingNangGiftOptions"] = { OnlyFriendOrBrother = 2, AcceptAll = 1, RefuseAll = 4, OnlyBrother = 3, None = 0 }
CommonConst["ExpGainSource"] = { HubenTrain = 6, Suppress = 4, ReserveExp = 3, Battle = 1, DirectUpgrade = 5, GM = 0, Train = 2 }
CommonConst["RookieNotifyType"] = { UnionKickOut = 11, MainCityKnockOff = 10, GetSkill = 2, GetHero = 1, BlockFail = 3 }
CommonConst["SendQiaoMeiType"] = { Ask = 0, Notify = 1 }
CommonConst["ChatSysAvatarId"] = -7111
CommonConst["ChatRobotAvatarId"] = -7777
CommonConst["ChatRobotGotoType"] = { TutorialBranch = 1, TeamBranch = 4, TutorialDesc = 3, Skill = 6, Notify = 7, Hero = 5, Community = 8, TutorialTitle = 2 }
CommonConst["ChatRobotGotoPriority"] = { [CommonConst["ChatRobotGotoType"]["Hero"]] = 1, [CommonConst["ChatRobotGotoType"]["Skill"]] = 2, [CommonConst["ChatRobotGotoType"]["TeamBranch"]] = 3, [CommonConst["ChatRobotGotoType"]["TutorialBranch"]] = 4, [CommonConst["ChatRobotGotoType"]["TutorialTitle"]] = 5, [CommonConst["ChatRobotGotoType"]["TutorialDesc"]] = 6, [CommonConst["ChatRobotGotoType"]["Notify"]] = 7, [CommonConst["ChatRobotGotoType"]["Community"]] = 8 }
CommonConst["ChatRobotShowSpecType"] = { Skill = 2, TeamBranch = 3, TutorialDesc = 6, Fate = 4, Role = 5, Hero = 1 }
CommonConst["ChatRobotGotoType2SpecType"] = { [CommonConst["ChatRobotGotoType"]["Hero"]] = CommonConst["ChatRobotShowSpecType"]["Hero"], [CommonConst["ChatRobotGotoType"]["Skill"]] = CommonConst["ChatRobotShowSpecType"]["Skill"], [CommonConst["ChatRobotGotoType"]["TeamBranch"]] = CommonConst["ChatRobotShowSpecType"]["TeamBranch"], [CommonConst["ChatRobotGotoType"]["TutorialDesc"]] = CommonConst["ChatRobotShowSpecType"]["TutorialDesc"] }
CommonConst["ChatRobotAskType"] = { Text = 1, Detail = 2 }
CommonConst["ChatRobotRequest"] = "https://le3-api.game.bilibili.com/sg/api/customer/articlesuggest"
CommonConst["ChatRobotRequestOverseas"] = "https://l11-api.biligames.net/newslg/customer/articlesuggest"
CommonConst["ChatRobotUrlPrefix"] = "https://game.bilibili.com/nslg/glznew/h5/#/article/"
CommonConst["ChatRobotUrlPrefixOverseas"] = "https://newslg.biligames.com/gameguide/h5/?lang=zh#/article/"
CommonConst["AppearanceEmojiMsgType"] = { ArmyEmoji = 2, ArmyTxt = 3, ChatEmoji = 1 }
CommonConst["ChatGroupUnionGroupId"] = -5478
CommonConst["ChatGroupBrotherGroupId"] = -5477
CommonConst["ChatGroupRobot"] = -5476
CommonConst["AppearanceEmojiMsgJudgeName"] = { [CommonConst["AppearanceEmojiMsgType"]["ChatEmoji"]] = "canEmoji", [CommonConst["AppearanceEmojiMsgType"]["ArmyEmoji"]] = "canArmyEmoji", [CommonConst["AppearanceEmojiMsgType"]["ArmyTxt"]] = "canArmyMsg" }
CommonConst["AgreeState"] = { Max = 2, Min = 0, Agree = 1, Disagree = 2, None = 0 }
CommonConst["WarSubmitCommentMaxNum"] = 5
CommonConst["MaxGetAvatarSimpleDataOneBatch"] = 10
CommonConst["MaxGetAvatarAppearanceDataOneBatch"] = 30
CommonConst["SeasonTeamEventId"] = { Join = 2, Create = 1, AutoJoin = 4, Leave = 3 }
CommonConst["TeamLogEvenId2Name"] = {}
for v_8, v_9 in pairs(CommonConst["SeasonTeamEventId"]) do
    CommonConst["TeamLogEvenId2Name"][v_9] = v_8
end
CommonConst["RegionType"] = { Default = 0, Water = 4, Desert = 2, Snow = 1, Marble = 3 }
CommonConst["BuildAppearanceStatus"] = { Champion3 = 2, Ruins = 1, Normal = 0 }
CommonConst["RecordMayBecomeFriendActionType"] = { CollectResource = 4, Stealth = 6, ChatRecently = 1, UnionMember = 7, BattleSuppressTogether = 2, NoUnionMember = 8, GiveMeDrug = 3, Treatment = 5 }
CommonConst["RecordMayBecomeFriendActionTypeSortWeight"] = { [CommonConst["RecordMayBecomeFriendActionType"]["ChatRecently"]] = 1, [CommonConst["RecordMayBecomeFriendActionType"]["UnionMember"]] = 2, [CommonConst["RecordMayBecomeFriendActionType"]["BattleSuppressTogether"]] = 3, [CommonConst["RecordMayBecomeFriendActionType"]["GiveMeDrug"]] = 4, [CommonConst["RecordMayBecomeFriendActionType"].CollectResource] = 5, [CommonConst["RecordMayBecomeFriendActionType"]["Treatment"]] = 6, [CommonConst["RecordMayBecomeFriendActionType"]["Stealth"]] = 7, [CommonConst["RecordMayBecomeFriendActionType"]["NoUnionMember"]] = 8 }
CommonConst["FrontLineUpdateType"] = { Hide = 1, hppy = 2 }
CommonConst["SandboxFlowType"] = { PlayComplete = 4, ClickReplayBtn = 1, PausePlay = 3, StartPlay = 2, ExitReplay = 5 }
CommonConst["ChatSkinColorType"] = { Text = 1, Link = 3, MentionReplay = 2, Glossary = 4 }
CommonConst["GlossaryType"] = { hero = 2, skill = 3, term = 1 }
CommonConst["AddTroopReason"] = { Recuperation = 2, IFStoryAutoAdd = 10, BuildConscript = 1, Embody = 11, HubenDraft = 13, LegionSupply = 5, BorrowLifeBuff = 16, HostingConscriptByRedif = 17, HostingConscript = 15, UseItem = 4, PersonalWenlueMassRecruit = 18, ApplyTeam = 6, CrusadePass = 14, JNMJStratagem1002 = 12, HeroExchange = 7, AutoSupply = 3, ManorSupply = 8, ForageSupply = 9 }
CommonConst["MailMiniProgramType"] = { UnionManager = "unionmgr" }
CommonConst["BrotherTransferType"] = { SuppressCamp = 2, Min = 1, UnionCamp = 4, SiegeCamp = 3, Suppress = 1, Max = 4 }
CommonConst["BrotherTransferClientType"] = { "Suppress", "SiegeCamp", "SuppressCamp", "UnionCamp" }
CommonConst["BondValueType"] = { Battle = 2, IncWithTime = 3, Contribute = 1 }
CommonConst["SocialTopPanelShowType"] = { Common = 1, Expand = 2 }
CommonConst["SocialTopPanelType"] = { MonthlyCardGift = 3, WorldHorn = 1, UnionCongratsForm = 2 }
CommonConst["ForbidSendMonthlyCardType"] = { Allow = 0, ForbidPermanently = 2, ForbidByTime = 1 }
CommonConst["NextSeasonIntervalTime"] = 36000
CommonConst["AddSkillEffectItemType"] = { Effect = 2, Skill = 1 }
CommonConst["StoryLevelState"] = { Completed = 1, None = 0 }
CommonConst["IFStoryTask"] = { UnlockHero = 2, Open = 1, RecycleHero = 3, None = 0 }
CommonConst["IFStoryRewardStatus"] = { Received = 2, Locked = 0, CanReceive = 1 }
CommonConst["MainCityHeroChangeType"] = { ExchangeTeamHero = 3, AddHero = 1, ExchangeHero = 2, ExpelHero = 4 }
CommonConst["ImpeachVoteType"] = { Default = 0, Support = 1, Oppose = 2, Abstain = 3 }
CommonConst["SeasonIntroduceLoadingSubUI"] = { Video = 3, Picture = 2, Word = 1 }
CommonConst["ArenaTeamTempleteType"] = { Team = 1, Select = 2 }
CommonConst["GenderState"] = { Man = 1, Woman = 2, None = 0 }
CommonConst["CertificationStatus"] = { Cancel = 2, Click = 0, Success = 1 }
CommonConst["CListItemCrossBorderType"] = { Left = 3, Right = 4, Top = 1, Bottom = 2, None = 0 }
CommonConst["WeatherType"] = { Season = 1, WindDirection = 5, CityWeather = 4, WaterAccumulation = 6, BasicWeather = 2, SpecialWeatherForecast = 8, Min = 1, Invalid = 0, ExtremeWeather = 7, SpecialWeather = 3, Max = 8 }
CommonConst["SeasonWeather"] = { Spring = 1, Min = 1, Max = 4, Invalid = 0, Summer = 2, Winter = 4, Autumn = 3 }
CommonConst["BasicWeatherType"] = { Max = 4, Min = 1, Invalid = 0, Rain = 3, Cloudy = 2, Snow = 4, Sunny = 1 }
CommonConst["SpecialWeatherType"] = { Min = 1, HeavySnow = 3, HeavyRain = 2, Max = 3, None = 1 }
CommonConst["ExtremeWeatherType"] = { Ice = 2, Min = 1, Max = 2, None = 1 }
CommonConst["CityWeatherType"] = { HeavyRain = 2000, HeavySnow = 3000, Invalid = 0, Rain = 3, Cloudy = 2, Snow = 4, Sunny = 1 }
CommonConst["WindDirectionType"] = { Min = 1, West = 6, East = 2, NorthEast = 3, SouthEast = 9, Max = 9, North = 4, South = 8, SouthWest = 7, NorthWest = 5, None = 1 }
CommonConst["WindPowerType"] = { Small = 2, Min = 1, Max = 3, Big = 3, None = 1 }
CommonConst["WaterAccumulationType"] = { Max = 1, Min = 1, None = 1 }
CommonConst["ConquerScenarioStartId"] = 4
CommonConst["GVGScenarioId"] = 999
CommonConst["ExtraAPPointType"] = { GVGFlashFeatures = 3, GVGSupportHero = 4, IFStoryHeroExceed = 1, CustomFeatures = 2 }
CommonConst["QuestionnaireTimectrType"] = { ByTimeStamp = 1, ByReturnActivity = 2, ByNaturlDay = 0 }
CommonConst["ReturnActivityTaskType"] = { SignIn = 2, MonthCardReward = 4, Binding = 3, Gift = 1 }
CommonConst["ReturnInviteTaskType"] = { TotalProgress = 3, Share = 2, Progress = 1 }
CommonConst["ReturnInviteAwardType"] = { Progress = 1, TotalProgress = 2 }
CommonConst["ReturnInviteMaxRecommendNumPerPage"] = 20
CommonConst["RefluxTriggerActType"] = { StartActivity = 0, ReturnTaskProgressAward = 4, ReturnTaskAward = 3, ReturnActivityAward = 5, StartCrossSeasonReturn = 6, CrossSeasonReturnSignin = 7 }
CommonConst["InviteCodeActivityType"] = { ReturnDefenseInvite = 10 }
CommonConst["ShowItemsType"] = { Drop = 1, ShowItem = 2, None = 0 }
CommonConst["ArmyPVEOccupyPowerType"] = { TroopNum = 2, HeroAveLv = 1, SkillNum = 3, SkillAveLv = 4 }
CommonConst["ArmyPVEEnemyInfoLvType"] = { Normal = 3, NotWeak = 2, Doubt = 5, Strong = 4, Easy = 1 }
CommonConst["ArmyPVEEnemyInfoLvType2Color"] = { [CommonConst["ArmyPVEEnemyInfoLvType"]["Easy"]] = "#58db7f", [CommonConst["ArmyPVEEnemyInfoLvType"]["NotWeak"]] = "#58db7f", [CommonConst["ArmyPVEEnemyInfoLvType"]["Normal"]] = "#f5ac58", [CommonConst["ArmyPVEEnemyInfoLvType"]["Strong"]] = "#eb574f", [CommonConst["ArmyPVEEnemyInfoLvType"]["Doubt"]] = "#eb574f" }
CommonConst["ArmyPVEEnemyInfoLvType2BgColor"] = { [CommonConst["ArmyPVEEnemyInfoLvType"]["Easy"]] = "#3ac263", [CommonConst["ArmyPVEEnemyInfoLvType"]["NotWeak"]] = "#3ac263", [CommonConst["ArmyPVEEnemyInfoLvType"]["Normal"]] = "#ec9c40", [CommonConst["ArmyPVEEnemyInfoLvType"]["Strong"]] = "#e54c44", [CommonConst["ArmyPVEEnemyInfoLvType"]["Doubt"]] = "#e54c44" }
CommonConst["ArmyPVEEnemyInfoLvType2BlindColor"] = { [CommonConst["ArmyPVEEnemyInfoLvType"]["Easy"]] = "#18DFF5", [CommonConst["ArmyPVEEnemyInfoLvType"]["NotWeak"]] = "#18DFF5", [CommonConst["ArmyPVEEnemyInfoLvType"]["Normal"]] = "#7ACC29", [CommonConst["ArmyPVEEnemyInfoLvType"]["Strong"]] = "#FF9900", [CommonConst["ArmyPVEEnemyInfoLvType"]["Doubt"]] = "#FF9900" }
CommonConst["RookiePopupGuideType"] = { TipsPopup = 3, SidePopup = 2, StrongPopup = 1 }
CommonConst["RookieGuideLevel"] = { Rookie = 1, God = 2 }
CommonConst["GuideNewPopupMainEventId"] = 1
CommonConst["GuideNextPopupMainEventId"] = 28
CommonConst["DefaultArmyTeamFormation"] = 101
CommonConst["BeStrongPopType"] = { UpHero = 2, LearnSkill = 3, Formation = 4, Horse = 6, WarBook = 7, UpSoldier = 1, Equip = 5, ChangHero = 8 }
CommonConst["BeStrongPopLogType"] = { horseNotEnough = 7, formationNotChange = 5, skillLvNotEnough = 4, equipmentNotEnough = 6, heroLvNotEnough = 2, warBookNotEnough = 8, heroQualityNotEnough = 9, troopNotEnough = 1, skillNumNotEnough = 3 }
CommonConst["EnegryChangeBIReason"] = { PVE = 2, ENERY_ITEM = 3, PVP = 1, ATKCITY = 4, JNMJ = 5 }
CommonConst["UnionSelectMemberUIUsage"] = { AppointOfficial = 4, MonthlyGift = 5, AppointCityOwner = 2, TacticsInfoList = 7, AppointLegionLeader = 3, TacticsCmd = 6, Custom = 1 }
CommonConst["LineupTeamRecTag"] = { god = 3, War = 5, all = 0, Tech = 6, new = 1, advanced = 2, Progression = 4 }
CommonConst["PVETeamRecTagStartIdx"] = 2
CommonConst["PVETeamRecTag"] = { land5 = 3, land11 = 9, land4 = 2, land12 = 10, land7 = 5, land9 = 7, land10 = 8, all = 0, land3 = 1, land6 = 4, land8 = 6 }
CommonConst["PlayerTeamRecTag"] = { all = 0, junyan = 1, yuanzheng = 2 }
CommonConst["TeamSocietyPageType"] = { God = 5, Self = 1, OtherSuggest = 2, Collect = 4, FirstClear = 7, GamePlay = 8, TeamRec = 6, SelfLearn = 3 }
CommonConst["WarBookLockState"] = { Unlocked = 4, Studied = 3, Lock = 1, Empty = 2 }
CommonConst["NationalMeetingType"] = { Union = 2, Nation = 1 }
CommonConst["PersonalUIBgType"] = { common = 1, heroSkin = 2, effectPrefab = 3 }
CommonConst["BlurTextureCutOutPos"] = { left = 2, middle = 1 }
CommonConst["MasterSkillState"] = { Active = 1, InCD = 2, None = 0 }
CommonConst["BuildVisitAuth"] = { Brotherhood = 3, Union = 1, Friend = 2, None = 0 }
CommonConst["SkillReleaseTipsType"] = { Legacy = 15, EmbodyFail = 11, VisitFail = 9, GranaryReload = 7, FalseReport = 4, Trap = 2, FireBoat = 16, VisitSupplement = 10, Fire = 1, BlockRefresh = 5, SuspiciousTrap = 3, AddHealRateSuccess = 13, VisitSuccess = 8, TrebuchetReload = 6, Renxin = 14, EmbodySuccess = 12, FoodTransport = 17 }
CommonConst["TrebuchetID"] = 9
CommonConst["TrebuchetBoatID"] = 900
CommonConst["ArmyAsyncRet"] = { Success = 1, Wait = 3, Fail = 2, None = 0 }
CommonConst["SeasonTeamPost"] = { SubLeader = 2, Leader = 1, Member = 0, None = -1 }
CommonConst["SeasonTeamPostPriority"] = { [CommonConst["SeasonTeamPost"]["Leader"]] = 1, [CommonConst["SeasonTeamPost"]["SubLeader"]] = 2, [CommonConst["SeasonTeamPost"]["Member"]] = 3, [CommonConst["SeasonTeamPost"].None] = 999 }
CommonConst["RookiePopupFlowActType"] = { ClickCareUI = 4, PopBeStrongUI = 5, PopFailedBeStrongUI = 6, PopCareUI = 3, ClickBeStrongFunc = 7, PopNormal = 1, SelectGodRookie = 2 }
CommonConst["ChatVerticalPanelType"] = { Common = 1, Expand = 2 }
CommonConst["PackageMergeType"] = { MergeToGlobal = 1, MergeToAvatar = 2, None = 0 }
CommonConst["UnionCityRecordSubUI"] = { Imprint = 1, Tunnel = 2 }
CommonConst["TunnelExitStatus"] = { Idle = 0, Building = 1 }
CommonConst["TunnelType"] = { NORMAL = 3, BUILDTWO = 2, BUILDONE = 1, NONE = 0 }
CommonConst["BuildSeasonContriType"] = { NaturalBuild = 1, Normal = 0 }
CommonConst["RolePreviewMasterID"] = 999
CommonConst["RoleMapPopSkillSource"] = 99
CommonConst["JNMJStratagemType"] = { STRATAGEM_5402 = 5402, STRATAGEM_3004 = 3004, STRATAGEM_5301 = 5301, STRATAGEM_5201 = 5201, STRATAGEM_5204 = 5204, STRATAGEM_5501 = 5501, STRATAGEM_3002 = 3002, STRATAGEM_1001 = 1001, STRATAGEM_5001 = 5001, STRATAGEM_5202 = 5202, STRATAGEM_5004 = 5004, STRATAGEM_5403 = 5403, STRATAGEM_3003 = 3003, STRATAGEM_5101 = 5101, STRATAGEM_5002 = 5002, STRATAGEM_5104 = 5104, STRATAGEM_5401 = 5401, STRATAGEM_2001 = 2001, STRATAGEM_5102 = 5102, STRATAGEM_3001 = 3001, STRATAGEM_5303 = 5303, STRATAGEM_5502 = 5502, STRATAGEM_1002 = 1002, STRATAGEM_5203 = 5203, STRATAGEM_5503 = 5503, STRATAGEM_1003 = 1003, STRATAGEM_5003 = 5003, STRATAGEM_4001 = 4001, STRATAGEM_2002 = 2002, STRATAGEM_5103 = 5103, STRATAGEM_4002 = 4002, STRATAGEM_2003 = 2003, STRATAGEM_5302 = 5302 }
CommonConst["TipsBagType"] = { TIPS_4003 = 4003, TIPS_1003 = 1003, TIPS_2001 = 2001, TIPS_3002 = 3002, TIPS_2002 = 2002, TIPS_3001 = 3001, TIPS_4002 = 4002, TIPS_4004 = 4004, TIPS_2005 = 2005, TIPS_1002 = 1002, TIPS_4001 = 4001, TIPS_1001 = 1001, TIPS_2003 = 2003, TIPS_2004 = 2004 }
CommonConst["JNMJTipsBagClass"] = { ZENG_PAI = 1, QIANG_HUA = 4, HUAN_PAI = 2, XI_PAI = 3 }
CommonConst["JNMJEvent"] = { DAILY_REFRESH_TIPS_BAGS = 7, ON_CHANGE_ROLE = 9, TIPS3001 = 1008, TIPS1003 = 1003, DAILY_REFRESH_TIPS_BAG_SACK = 2, TIPS2004 = 1007, TIPS2002 = 1005, TIPS2001 = 1004, DAILY_REFRESH_STRATAGEMS = 1, USE_TIPS_BAG_SACK = 4, TIPS2003 = 1006, USE_STRATAGEM = 5, TIPS3002 = 1013, TIPS4001 = 1009, TIPS4002 = 1010, TIPS1001 = 1001, TIPS4004_TRIGGER = 2002, TIAN_MING_ZHI_REN = 8, MIAO_JI_DIE_CHU = 3, TIPS4003 = 1011, TIPS2005 = 1014, TIPS4003_TRIGGER = 2001, TIPS4004 = 1012, TIPS1002 = 1002, GM_REFRESH_ALL_ROLE_STRATAGEMS = 103, GM_REFRESH_ALL_TIPS_BAGS = 102, GM_REFRESH_ALL_STRATAGEMS = 101, NONE = 0 }
CommonConst["JNMJClientEvent"] = { USE_STRATAGEM = 6, CHANGE_SELF_TIPS_BAG = 2, SELECT_STRATAGEM = 3, CHANGE_STRATAGEM_BUFF = 8, SELECT_SUIT = 5, USE_TIPS_BAG = 7, SELECT_TIPS_BAG = 4, CHANGE_SELF_STATAGEM = 1 }
CommonConst["JNMJCardType"] = { Stratagem = 1, TipsBag = 2, Suit = 3, Invalid = 0 }
CommonConst["JNMJSelectFilterField"] = { ID = 1, Role = 4, Suit = 2, Type = 3 }
CommonConst["JNMJSelectSpecialRule"] = { SINGLE_AMONG_ALL = 1, FILTER_WITH_BUFF = 4, FILTER_SELF_ROLE = 3, FILTER_LOCKED = 2 }
CommonConst["JnmjSelectExtraOrder"] = 40
CommonConst["JNMJStratagemSuitType"] = { Ignis = 3, Role = 5, Aer = 1, Surprise = 6, Herba = 2, Terra = 4 }
CommonConst["JNMJStratagemSuitCombine"] = { ["ALL"] = { [1] = CommonConst["JNMJStratagemSuitType"]["Aer"], [2] = CommonConst["JNMJStratagemSuitType"]["Herba"], [3] = CommonConst["JNMJStratagemSuitType"]["Ignis"], [4] = CommonConst["JNMJStratagemSuitType"]["Terra"], [5] = CommonConst["JNMJStratagemSuitType"]["Role"], [6] = CommonConst["JNMJStratagemSuitType"]["Surprise"] }, ["DEFAULT4"] = { [1] = CommonConst["JNMJStratagemSuitType"]["Aer"], [2] = CommonConst["JNMJStratagemSuitType"]["Herba"], [3] = CommonConst["JNMJStratagemSuitType"]["Ignis"], [4] = CommonConst["JNMJStratagemSuitType"]["Terra"] }, ["DEFAULT4_WITH_ROLE"] = { [1] = CommonConst["JNMJStratagemSuitType"]["Aer"], [2] = CommonConst["JNMJStratagemSuitType"]["Herba"], [3] = CommonConst["JNMJStratagemSuitType"]["Ignis"], [4] = CommonConst["JNMJStratagemSuitType"]["Terra"], [5] = CommonConst["JNMJStratagemSuitType"]["Role"] }, ["ONLY_ROLE"] = { [1] = CommonConst["JNMJStratagemSuitType"]["Role"] }, ["SURPRISE"] = { [1] = CommonConst["JNMJStratagemSuitType"]["Surprise"] }, ["GENERAL_STRATAGEM"] = { [1] = CommonConst["JNMJStratagemSuitType"]["Aer"], [2] = CommonConst["JNMJStratagemSuitType"]["Herba"], [3] = CommonConst["JNMJStratagemSuitType"]["Ignis"], [4] = CommonConst["JNMJStratagemSuitType"]["Terra"], [5] = CommonConst["JNMJStratagemSuitType"]["Surprise"] } }
CommonConst["JNMJTaskGenPoolRule"] = { Special_TipsBag1003 = 4, InfluenceByYesterday = 2, ByFilter = 1, Special_TipsBag3001 = 5, DrawEachOne = 3 }
CommonConst["JNMJTaskCheckRule"] = { ByFilter = 1, NoSameSuit = 4, ByCnt = 2, NoLocked = 3 }
CommonConst["JNMJTaskCheckResult"] = { SUCCESS = "success", FAIL = "fail" }
CommonConst["JNMJTaskType"] = { TIPS_BAG = 2, STRATAGEM = 4, ONCE_TASK = 5, DAILY_TASK = 1, TIPS_BAG_SACK = 3, GM = 1000 }
CommonConst["JNMJStratagemBuffType"] = { BONUS_DOUBLE_EFFECT = 2, BONUS_LASTTIME_100 = 1, BONUS_LASTTIME_20 = 3 }
CommonConst["JNMJStratagemShowType"] = { Default = 1, DropMode = 2 }
CommonConst["JNMJStratagemTimeType"] = { Duration = 2, Immediately = 1 }
CommonConst["JNMJRoleUIType"] = 9999
CommonConst["JNMJStratagemLastTimeType"] = { Day = 2, Seconds = 1, None = 0 }
CommonConst["JNMJVerticalCardNum"] = 7
CommonConst["JNMJHorizontalCardNum"] = 20
CommonConst["ClientSettingBIType"] = { Min = 1, ColorPlus = 3, GridBound = 1, DeleteAccount = 4, SwitchMax = 3, GridColor = 2, StartDeleteAccount = 5 }
CommonConst["ClientBuffShowType"] = { Multi = 1, Single = 0 }
CommonConst["BattlePassTaskType"] = { Weekly = 2, Daily = 1 }
CommonConst["PolicyType"] = { Field = 3, Economy = 1, Battle = 2 }
CommonConst["SpolicySlotState"] = { Empty = 2, Choosed = 3, CountDown = 4, Lock = 1, None = 0 }
CommonConst["LiveAction"] = { Listen = 2, Watching = 3, Close = 0, Open = 1 }
CommonConst["HeroStoryDuringTimeMax"] = 8640000
CommonConst["ReputationStage"] = { MakingPeace = 1, Stable = 2, MakingWar = 3, None = 0 }
CommonConst["SeasonSystem"] = { PublicOpinionSystem = "PublicOpinionSystem", TunnelWarfare = "TunnelWarfare", Reputation = "Reputation", IFStory = "IFStory", Influence = "Influence" }
CommonConst["RichSoilState"] = { Default = 0, Destroy = 3, Foison = 2 }
CommonConst["BuildEffectEnum"] = { richsoilHarvest = 3, richsoilPillage = 4, secretAttack = 9, HOLD_DEFENSIVE = 7, cityRelationOccupy = 10, aicampAttack = 5, luoyangBurning = 8, counterAttackSignal = 2, richsoilDebuff = 6, popularityIndex = 1 }
CommonConst["DualBuildState"] = { OVER = 2, Occupied = 1, None = 0 }
CommonConst["popularityIndex"] = { aboutToTakeEffect = 1, effecting = 2, aboutToExpire = 3, none = 0 }
CommonConst["counterAttackSignal"] = { effecting = 1, cooling = 2, none = 0 }
CommonConst["richsoilHarvest"] = { effecting = 1, none = 0 }
CommonConst["richsoilPillage"] = { effecting = 1, none = 0 }
CommonConst["richsoilDebuff"] = { effecting = 1, none = 0 }
CommonConst["HOLD_DEFENSIVE"] = { EFFECTING = 2, COOLING = 3, PREPARING = 1, NONE = 0 }
CommonConst["luoyangBurning"] = { burning = 1, burned = 2, none = 0 }
CommonConst["secretAttack"] = { active = 2, preparing = 1, none = 0 }
CommonConst["ForageTransportType"] = { Remove = 2, Add = 1, None = 0 }
CommonConst["UnionFlagType"] = { Default = 0, Champion = 1 }
CommonConst["PersonalInfoIDToProperty"] = { "dayOfBattle", "maxPower", "avatarHighestBoomRank", "settleFirstGroupNum", "maxFeat", "avatarHighestFeatRank", "unionChampionCount", "accSeasonNum" }
CommonConst["SkillType"] = { JNMJ = 2, Talent = 1, OutSideSkill = 3, None = 0 }
CommonConst["DefalutPersonalOrderSetting"] = { [1] = { open = true, personalInfoPropertyId = 1 }, [2] = { open = true, personalInfoPropertyId = 2 }, [3] = { open = true, personalInfoPropertyId = 3 }, [4] = { open = true, personalInfoPropertyId = 4 }, [5] = { open = true, personalInfoPropertyId = 5 }, [6] = { open = true, personalInfoPropertyId = 6 }, [7] = { open = false, personalInfoPropertyId = 7 }, [8] = { open = false, personalInfoPropertyId = 8 } }
CommonConst["UnionSettingUIToggle"] = { SettingChangGui = 1 }
CommonConst["MoneyId2ExtraMul"] = { [CommonConst["MoneyType"]["Food"]] = "garrison_food_revenue", [CommonConst["MoneyType"]["Wood"]] = "garrison_wood_revenue", [CommonConst["MoneyType"]["Iron"]] = "garrison_iron_revenue", [CommonConst["MoneyType"]["Stone"]] = "garrison_stone_revenue" }
CommonConst["NPCCitybuildSkin"] = { Champion = 1, Champion3 = 3, Champion2 = 2, None = 0 }
CommonConst["PlaybackRecorderMode"] = { Playback = 2, Record = 1, Stop = 0 }
CommonConst["SensitiveWordContentType"] = { DecreeMailTitle = 24, UnionTagName = 4, MailTitle = 6, TeamIntroduction = 2, UnionTagTplName = 37, TacticalContent = 43, UnionRecruit = 18, LineupAssistantName = 13, ApplyFriendMessage = 9, HelpToQiaoMei = 5, BrotherhoodTeamName = 22, GratitudeText = 34, WarEventComment = 15, MailContent = 8, UnionAnnouncement = 10, BDIPPrivate = 35, Danmaku = 36, AccountName = 31, UnionName = 17, TeamName = 27, Unknow = 0, UnionScheduleTemplate = 39, AvatarDesc = 21, ChatGroupName = 40, ChatGroupIconName = 41, UnionShortName = 16, TacticalAnnotation = 44, TacticalAdvice = 46, UnionImpeachDeclaration = 19, UnionLegionName = 29, SetTargetCoordTag = 1, GVGTeamName = 47, UnionHistorySlogan = 30, LineContact = 48, ElectionStatement = 42, UnionForageTransportPlanTplName = 49, UnionHistorySeasonLeaveMessage = 50, GVGMajorTeamName = 51, LineupAssistantContent = 12, TacticalInfo = 45, StructName = 23, Chat = 33, UnionTagDesc = 3, AvatarName = 20, UnionMailTitle = 25, WarEventRemark = 14, WorldHorn = 11, FriendRemark = 28, BuyGiftPTTQ = 26, UnionSchedule = 38, MailName = 7, DatabaseShare = 32 }
CommonConst["ChooseObjectUIType"] = { ReplaceTalentedPeople = 8, LimitSkill = 5, HeroSkin = 6, SelectCopySkill = 3, TalentedPeople = 7, Trigram = 2, returnHero = 1, ReplaceCopySkill = 4, None = 0 }
CommonConst["ChooseItemCommonType"] = { ReturnPassChooseTimeLimitHero = 1, ReturnPassChooseTimeLimitSkill = 2 }
CommonConst["SkillMarkIconType"] = { Little = 2, Normal = 1 }
CommonConst["CopySkillType"] = { Jing = 2, Ying = 1, None = 0 }
CommonConst["SpecialSkillType"] = { Group = 1, Army = 6, HeroTalent = 2, Fate = 5, HeroPropose = 3, Remould = 4, None = 0 }
CommonConst["MUTEX_LOCK_SKILL_TYPE"] = { [CommonConst["SpecialSkillType"]["Remould"]] = true, [CommonConst["SpecialSkillType"]["Fate"]] = true, [CommonConst["SpecialSkillType"].Army] = true }
CommonConst["PolicyActType"] = { SelectPolicy = 2, ClearPolicy = 3, RandomPolicy = 1 }
CommonConst["HeroTagType"] = { Position = 1, Status = 0 }
CommonConst["LineupHeroBookType"] = { Item = 1, Custom = 0 }
CommonConst["LineupCustomWarBookIdx"] = 1
CommonConst["RoleUIToggleType"] = { WaterMaster = 4, Master = 2, Trick = 3, Normal = 1 }
CommonConst["RoleTrickSkillUIState"] = { InCD = 4, UnLock = 3, InEffecting = 5, CanLearn = 1, Lock = 2 }
CommonConst["QZTrickType"] = { Water = 3, Fire = 2, Trap = 1, SeekHelp = 5, FakeEffect = 4 }
CommonConst["JNMJFlipTime"] = 0.5
CommonConst["CheckErrorType"] = { PopMsg = 1, TwiceCheckReverse = 5, TwiceCheck = 2, Error = 4, Success = 3 }
CommonConst["HousekeeperType"] = { Personal = 2, Super = 3, None = 1 }
CommonConst["GridPromptType"] = { ManorBuild = 4, ManorCmd = 5, Terrain = 1, ExistCmd = 3, Structure = 2, None = 0 }
CommonConst["DLCDownloadMode"] = { DownloadWhenPlay = 2, DLCDownload = 1, None = 0 }
CommonConst["DWPUIDownloadingState"] = { Downloading = 2, Pause = 1 }
CommonConst["ActivityPopIds"] = { EighteenPackage = 10118, ReturnGuide = 10001, HalfYear = 1, BeautifulNightLive = 2 }
CommonConst["ActivitySimplePopIdBorder"] = 9999
CommonConst["ActivityPopType"] = { CommonPic = 1 }
CommonConst["ActivityPopSkipType"] = { OptionDay = 1, Every = 2, Once = 3 }
CommonConst["SkillRefrehType"] = { Default = 0 }
CommonConst["InfluenceTalentType"] = { Default = 0, FakeExclusive = 2, Exclusive = 1 }
CommonConst["InfluenceTalentOperation"] = { ResetAll = 2, Active = 1, None = 0 }
CommonConst["InfluenceTalentState"] = { Limit = 3, Lock = 4, Active = 1, Deactive = 2, None = 0 }
CommonConst["InfluenceTalentEffectType"] = { Buff = 0, Skill = 1 }
CommonConst["BossKey2Name"] = { RightShift = "Shift", RightAlt = "Alt", LeftControl = "Ctrl", Alpha1 = "1", Alpha2 = "2", Alpha7 = "7", Alpha8 = "8", UpArrow = "↑", RightControl = "Ctrl", DownArrow = "↓", Alpha3 = "3", Alpha4 = "4", RightArrow = "→", Alpha9 = "9", LeftArrow = "←", Alpha0 = "0", LeftAlt = "Alt", Alpha5 = "5", Alpha6 = "6", LeftShift = "Shift" }
CommonConst["BossMutualExclusionKey"] = { RightShift = "LeftShift", RightAlt = "LeftAlt", LeftAlt = "RightAlt", LeftControl = "RightControl", RightControl = "LeftControl", LeftShift = "RightShift" }
CommonConst["UnityKeyCode2WindowsKey"] = { CapsLock = 20, Num9 = 105, F3 = 114, Alpha1 = 49, NumPlus = 107, Backspace = 8, Alpha0 = 48, Pause = 19, P = 80, D = 68, M = 77, UpArrow = 38, E = 69, Alpha7 = 55, O = 79, Enter = 13, Insert = 45, RightAlt = 165, F = 70, Escape = 27, Num6 = 102, Shift = 16, LeftArrow = 37, Num5 = 101, Num8 = 104, L = 76, H = 72, Num4 = 100, Num7 = 103, J = 74, Tab = 9, K = 75, PageDown = 34, NumMultiply = 106, Q = 81, LeftControl = 162, NumPeriod = 110, F1 = 112, Num1 = 97, I = 73, F12 = 123, Alpha8 = 56, Num0 = 96, Num3 = 99, U = 85, F5 = 116, Home = 36, Num2 = 98, G = 71, F8 = 119, F10 = 121, F11 = 122, F2 = 113, LeftShift = 160, RightShift = 161, NumMinus = 109, Delete = 46, Alt = 18, Space = 32, B = 66, C = 67, RightWindows = 92, Ctrl = 17, A = 65, RightControl = 163, Alpha3 = 51, Alpha4 = 52, Alpha9 = 57, LeftWindows = 91, Z = 90, LeftAlt = 164, Alpha5 = 53, Alpha6 = 54, F9 = 120, End = 35, V = 86, Y = 89, NumEnter = 108, Alpha2 = 50, X = 88, W = 87, DownArrow = 40, RightArrow = 39, N = 78, F7 = 118, T = 84, F6 = 117, NumDivide = 111, PageUp = 33, R = 82, S = 83, Menu = 93, F4 = 115 }
CommonConst["WindowsKey2UnityKeyCode"] = { "Backspace", "Tab", "Enter", "Shift", "Ctrl", "Alt", "Pause", "CapsLock", "Escape", "Space", "PageUp", "PageDown", "End", "Home", "LeftArrow", "UpArrow", "RightArrow", "DownArrow", "Insert", "Delete", "Alpha0", "Alpha1", "Alpha2", "Alpha3", "Alpha4", "Alpha5", "Alpha6", "Alpha7", "Alpha8", "Alpha9", "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z", "LeftWindows", "RightWindows", "Menu", "Num0", "Num1", "Num2", "Num3", "Num4", "Num5", "Num6", "Num7", "Num8", "Num9", "NumMultiply", "NumPlus", "NumEnter", "NumMinus", "NumPeriod", "NumDivide", "F1", "F2", "F3", "F4", "F5", "F6", "F7", "F8", "F9", "F10", "F11", "F12", "LeftShift", "RightShift", "LeftControl", "RightControl", "LeftAlt", "RightAlt" }
CommonConst["PCShowWindowType"] = { SW_SHOWNORMAL = 1, SW_RESTORE = 9, SW_HIDE = 0, SW_SHOWMINIMIZED = 2, SW_SHOWMAXIMIZED = 3 }
CommonConst["PCWindowKeyParam"] = { WM_KEYUP = 257, WM_SYSKEYUP = 261, WM_SYSKEYDOWN = 260, WM_KEYDOWN = 256 }
CommonConst["HalfYearActivityType"] = { UnionThanks = 3, SingIn = 2, HeroSendWish = 1 }
CommonConst["HeroGenderType"] = { Male = 0, FeMale = 1 }
CommonConst["ChatGroupType"] = { Brotherhood = 2, UnionLegion = 3, AreaChooseSystem = 4, Normal = 1 }
CommonConst["FightPropSegNum"] = { Max = 10000 }
CommonConst["AddArmsType"] = { Special = 2, Normal = 1 }
CommonConst["HexagramType"] = { Qian = 1, Xun = 4, Kan = 5, Li = 6, Kun = 2, Zhen = 3, Dui = 8, Gen = 7 }
CommonConst["PoetryLevelState"] = { NotStart = 0, Running = 1, End = 2 }
CommonConst["DanmakuType"] = { Special = 2, Normal = 1 }
CommonConst["DanmakuSource"] = { FellowshipAppreciationFeast = 2, WarBattle = 1 }
CommonConst["DanmakuSourceName"] = { [CommonConst["DanmakuSource"]["WarBattle"]] = "WarBattle", [CommonConst["DanmakuSource"]["FellowshipAppreciationFeast"]] = "Fellowship" }
CommonConst["PKSeasonStartSeason"] = 4
CommonConst["RecruitPackageOpenType"] = { AvatarCreate = 5, ActivityOpen = 3, GlobalTask = 2, ServerOpen = 1, DirectOpen = 4, FixedTimestamp = 7, PKTimeStamp = 6, None = 0 }
CommonConst["CPServerArea"] = { NORTH_AMERICA = 3, EUROPE = 2, ASIA_PACIFIC = 1 }
CommonConst["ServerRedDotName"] = { heroNewRedDotEndTime = "heroNewRedDotEndTime" }
CommonConst["ScheduleChangeType"] = { Remove = 2, Add = 1, Modify = 3 }
CommonConst["MaxGiveFriendAppearanceRecord"] = 200
CommonConst["ParcelDestroyReason"] = { Flood = 2, TerrainChange = 1 }
CommonConst["BadgeUIType"] = { HeroProficiency = 2, HeroRank = 1, Common = 3, All = 4 }
CommonConst["BadgeAreaRankType"] = { Province = 3, City = 4, Country = 2, None = 1 }
CommonConst["UnionAssistantWndGropID"] = 299
CommonConst["GuideNewUIType"] = { UnionGuide = 2, NewPlayer = 1 }
CommonConst["ScheduleChangeType"] = { Remove = 2, Add = 1, Modify = 3 }
CommonConst["UnionGuideCheckType"] = { CreateUnionOffset = 1 }
CommonConst["ChatType2RedDot"] = { [CommonConst["ChatType"]["World"]] = "worldChat", [CommonConst["ChatType"]["State"]] = "stateChat", [CommonConst["ChatType"]["Union"]] = "unionChat", [CommonConst["ChatType"]["Camp"]] = "campChat", [CommonConst["ChatType"]["Season1"]] = "season1Chat" }
CommonConst["ChatSkinType"] = { Default = 1 }
CommonConst["SprCardType"] = { Num45 = 3, Num44 = 2, Num34 = 1 }
CommonConst["DeafultLoadingImageId"] = 13
CommonConst["OfflineRecordType"] = { AvatarBuildDone = 5, ReceiveAppearanceGift = 8, SwornBrotherTransferSiegeCamp = 12, SwornBrotherTransferSuppressCamp = 11, RecoverCommand = 3, SwornBrotherTransferSuppress = 10, Resources = 1, HeroLvUpgrade = 4, ReceiveMonthlyCardGift = 7, SwornBrotherTransferUnionCamp = 13, RecoverRedif = 6, ReceiveQingNangGift = 9, BattleInfo = 2 }
CommonConst["AIType"] = { CrusadeGarrison = 5, Camp = 2, CrusadeVanguard = 4, EliteCamp = 3, Hosting = 6, Stronghold = 1 }
CommonConst["CampAIStatus"] = { Attack = 2, Defence = 1, None = 0 }
CommonConst["CampAITargetStatus"] = { Wait = 1, Action = 2, None = 0 }
CommonConst["PromotionCamp"] = { CaoWei = 12, CaoCao = 9, SunQuan = 8, HanShi = 2, SunLiu = 10, HuangJin = 1, Max = 902, LiuBei = 7, South = 6, GVGLiuBei = 901, SunWu = 11, Southmilitary = 14, Northmilitary = 13, GVGCaoCao = 902, North = 5, Shu = 4, Wei = 3, None = 0 }
CommonConst["PromotionLevelEffectType"] = { UnlockPropose = 7, AddWage = 6, ReplaceTechnology = 3, CanGetBestOneEffect = 9, AddBuff = 1, CopySkill = 4, AddProposeCount = 8, CanGetWage = 5, AddSkill = 2 }
CommonConst["OutSideSkillRecoverType"] = { EveryDay = 1, Time = 2, None = 0 }
CommonConst["MilitaryCampState"] = { Reconstruction = 1, ReconstructionDone = 2, None = 0 }
CommonConst["MilitaryCampOperateType"] = { AllHide = 1 }
CommonConst["WaterMilitaryCampState"] = { Reconstruction = 1, ReconstructionDone = 2, Ruin = 0 }
CommonConst["MGSubPlanEnum"] = { Divination = 6, StrengthenBuild = 5, PreWarRally = 7, HoldOutForRescue = 9, MobilizeForWar = 11, Shenjiying = 10, OneTileMainCity = 12, ExploitUpgrade = 2, CampRenovate = 8, ExpandTerritory = 1, GrainElevator = 3, ProficientTrade = 4 }
CommonConst["RiverBankState"] = { Default = 0, FullWater = 2, Destroy = 3, StoreWater = 1 }
CommonConst["RiverBankOperateType"] = { WuSuoChongLou = 10, Flood = 3, OpenWater = 2, StoreWater = 1 }
CommonConst["RefreshGrainElevatorEffectReason"] = { BuildOnBlock = 3, StartServer = 8, DestroyGrainElevator = 2, BlockOccupied = 5, BlockChangeUnion = 6, BuildGrainElevator = 1 }
CommonConst["BlockMgrRegisterOtherTriggerType"] = { Season = 1, None = 0 }
CommonConst["DiplomacyType"] = { Friendly = 2, Enemy = 1, None = 0 }
CommonConst["HeroExtraSkillSource"] = { S16BondSKill = 5, RecruitTalentedPeople = 4, Propose = 1, S12HeroTalent = 2, S13SuperSkill = 3 }
CommonConst["UnionStrategyRefreshCondition"] = { Faction = 1, None = 0 }
CommonConst["UnionExtraStrategyId"] = { MilitaryAllHide = 200, WeatherStrategy_QiuShiXingFa = 115 }
CommonConst["PromotionUnionStage"] = { Stage1 = 1, Stage2 = 2, None = 0 }
CommonConst["SmokeSignalState"] = { Prepare = 1, Fire = 2, None = 0 }
CommonConst["HeroGroupType"] = { SHU = 2, QUN = 4, DEFAULT = 0, WU = 3, WEI = 1, NONE = 1000 }
CommonConst["OperateBuildType"] = { armyAutoBuild = 2, build = 1 }
CommonConst["EngagedTaskLimitType"] = { GreaterOrEqual = 2, LessLimit = 1, None = 0 }
CommonConst["PromotionOfficialPointsSource"] = { RebelArmyBattleWithPlayer = 5, OtherNpcBattleWithPlayer = 8, AICampBuildDamage = 9, BattleWithPlayer = 3, HostilityBuildDamage = 2, RebelArmyBattleWithAI = 6, RebelArmyBattle = 10, BattleWithAI = 4, NPCCity = 1, RebelArmyBattleBuildDamage = 7, None = 0 }
CommonConst["OFFICIAL_SEAL_POINTS_SOURCE"] = { Feat = 2, WeakNpcCity = 3, PVEBattle = 1, None = 0 }
CommonConst["FeatSource"] = { PVP = 1, NPC = 2 }
CommonConst["AIResearchStatus"] = { MaxLevel = 4, Unlock = 3, PreConditionInvalid = 2, Lock = 1 }
CommonConst["UnionExportType"] = { Group = 3, GroupMemberWeek = 4, GroupMemberHistory = 5, ConsumeToday = 7, Max = 8, ConsumeWeek = 6, MemberWeek = 1, MemberHistory = 2 }
CommonConst["ScenarioType"] = { GVG = 3, BackPlay = 4, PK = 2, Normal = 1 }
CommonConst["ScenarioChooseType"] = { Team = 2, Personal = 1, AutoChoose = 3, None = 0 }
CommonConst["ScenarioChooseChangeReason"] = { PersonalChoose = 1, TeamJoin = 3, TeamChoose = 2, BackServerAutoChoose = 5, TeamCreate = 4 }
CommonConst["ScenarioSwitchReason"] = { ServerEcosystem = 2, PeopleNotEnough = 1, None = 0 }
CommonConst["HeroIdRange"] = { ["CustomHero"] = { 8000, 9000 } }
CommonConst["CustomHeroChooseEventId"] = 1000
CommonConst["CustomHeroReaction"] = { BattleBuff = 6, Intelligence = 1, AllAttr = 5, Might = 2, Speed = 3, SceneBuff = 7, Defend = 4 }
CommonConst["CustomHeroAttr"] = { "init_might", "init_intelligence", "init_defend", "init_speed", "inc_might", "inc_intelligence", "inc_defend", "inc_speed" }
CommonConst["CustomItemType"] = { FutureComp = 4, CustomHeroAdvanceItem = 5, BaseSkillComp = 2, SpecialSkillComp = 1, SkillEnhanceComp = 3 }
CommonConst["CustomHeroFeatureType"] = { SkillBuff = 4, ChangeArmy = 2, AddFate = 3, ChangeGroup = 1, BattleBuff = 6, OutsideBuff = 7, ExtraAPPoint = 5 }
CommonConst["FellowshipAppreciationFeastTaskType"] = { AccSuppressSuccessCount = 2, AccOccupyBlockCount = 3, AccSendWishCount = 1, AccUnContribution = 4 }
CommonConst["FellowshipAppreciationFeastStage"] = { Preparation = 1, Feasting = 2, None = 0 }
CommonConst["FeatureId"] = { Brotherhood = 12, ActivityArea = 21, Infomation = 23, Setting = 11, Mail = 27, Recruit = 34, RankList = 6, Hall = 10, Tower = 1, Backpack = 5, Team = 9, Chat = 26, Policy = 13, Hero = 4, HideModel = 30, BattleReport = 29, MapZoom = 25, Task = 24, LandLv = 31, Mark = 32, TeamList = 33, Friend = 28, Skill = 8, Resource = 22, WorldTrend = 7, Union = 3, Build = 35, Fenghua = 16, Role = 2, AppearanceShop = 36, GVGTeam = 41 }
CommonConst["BadgeBelongType"] = { Player = 1, Hero = 2 }
CommonConst["HeroRankTab"] = { score = 1, nationRank = 2, provinceRank = 3, cityRank = 4 }
CommonConst["WXSubscribeMessageTmplId"] = "cLgMUsf4x2bD-C1dZcP67st43efrZq-J6O7xpLU1sdk"
CommonConst["DYSubscribeMessageTmplId"] = "MSG2183053137237589244116622379299"
CommonConst["WXUpdateSubscribeMessageTmplId"] = "SYS_MSG_TYPE_WHATS_NEW"
CommonConst["WXSubscribeMessageCode"] = { SubscribedAlwaysAuthorized = 601, NotSubscribedOrSubscribedOnceAuthorized = 605, SubscribedAlwaysNotAuthorized = 602, SubscribedAlwaysAuthorizedWithAlert = 607, SubscribedManualClose = 604, SubscribedBan = 603, Failed = -1, SubscribedAlwaysAuthorizedWithForcePush = 606 }
CommonConst["DYSubscribeMessageCode"] = { SubscribedAlwaysAuthorized = 608, SubscribedBan = 4002, SubscribedNotAuthorized = 3001, ActivitySlotClose = 4003 }
CommonConst["SeasonAbilityUse"] = { UseSkill = 1 }
CommonConst["StrategyType"] = { Season = 2, Regional = 3, Common = 1 }
CommonConst["UNION_STRATEGY_TYPE2TOGGLE_TYPE"] = { [CommonConst["UNION_STRATEGY_TYPE"]["TIME_REFRESH"]] = CommonConst["StrategyType"]["Common"], [CommonConst["UNION_STRATEGY_TYPE"]["WEATHER_SEASON"]] = CommonConst["StrategyType"]["Season"], [CommonConst["UNION_STRATEGY_TYPE"]["TECH_TREE"]] = CommonConst["StrategyType"]["Common"], [CommonConst["UNION_STRATEGY_TYPE"]["STATE_ROTATION"]] = CommonConst["StrategyType"]["Common"], [CommonConst["UNION_STRATEGY_TYPE"]["TECH_TREES13"]] = CommonConst["StrategyType"]["Common"], [CommonConst["UNION_STRATEGY_TYPE"]["REGIONAL"]] = CommonConst["StrategyType"]["Regional"], [CommonConst["UNION_STRATEGY_TYPE"]["EXCHANGE_WAR"]] = CommonConst["StrategyType"]["Common"] }
CommonConst["WXClubButton"] = { GameClubActivity = 1, GameCircle = 0 }
CommonConst["ArenaRankListType"] = { ScoreRank = 101, SeasonRank = 100 }
CommonConst["BroadcastRoleStr2Type"] = { Enemy = 3, Union = 2, Me = 1 }
CommonConst["QingtuanItemId"] = 1500415
CommonConst["ActivityID"] = { SpringFestivalTourHMT = 2064, SpringFestivalTour = 2030, HuofengShare = 1092, NewYear26 = 1118, AntiquitiesTask = 1451, FellowshipAppreciationFeast_202511 = 1122, DY_AddDesktop = 1302, LinlangActivity = 1123, SanmouGirl = 1063, HMTVideo = 2065, SpringFestivalShare26 = 2029, ReturnBattlePass26 = 1164, ObtZhanBaFang = 1131, KRVideo = 1152, RedDot = 1088, FellowshipAppreciationFeast = 1064, HuofengSignInPhaseTwo = 1171, WeChatAddMiniProgram = 1304, LaborLotterySignin = 1034, PoetryActivity = 1018, SpringFestivalShare = 1017, SpringFestival25 = 1025, SpringFestivalLottery = 1015, SpringFestival26LotteryNumber = 2063, SpringFestivalSignIn26 = 2027, HMTRedirect = 1075, SpringFestival26LotteryReturn = 1135, LinlangShare = 1121, LaborDay26LotteryReturn = 1146, KrLotterySignIn = 1098, GVGTask = 2010, SpringFestival26HorseRace = 1163, CulturalRelics = 1450, DY_RecommendSubscribe = 1464, SpringFestival26 = 2026, LaborLotteryShare = 1035, CulturalRelics_S1 = 1452, AntiquitiesTask_S1 = 1453, GVGMajorBet = 2066, WorldCup = 1187, SpringFestival26LotteryCity = 2061, WorldCupShop = 1188, QiXi = 1082, AnniversarySpringFestivalLottery = 1070, HmtAnniversary26Shop = 2052, AppearanceLottery = 1011, MG_Subscribe = 1102, LinlangTask = 1125, Anniversary = 1065, ObtWanTongVideo = 1130, QiXi2026 = 1189, TTGameStation = 1454, SPHeroSkinLottery = 1460, GoldRecycle = 1463, Anniversary26Main = 1160, AnniversaryLotterySignin = 1067, HuofengPlot = 1084, SpringFestivalSignIn = 1016, DY_Slider = 1301, LinlangSignIn = 1124, Zhongqiu = 1094, AppearanceSignIn = 1012, Anniversary26Share = 1162, AnniversayFlipCard = 1062, Anniversary26Signin = 1161, Anniversary26Return = 1168, HuofengSignIn = 1093, SpringFestivalRiddle = 1028, HuofengShop = 1087, crossSeasonReturnSignin = 1165, SpringFestival26APPStore = 1106, ReturnMonthCard26 = 1166, Anniversary26ReturnHeroFollow = 1167, KrLottery = 1097, SpringFestival26Lottery = 1105, SPHeroSkinLotteryShare = 1461, LaborDay26LotteryShare = 1147, HuofengShotGame = 1110, SpringFestivalGuess = 1026, LaborDay26Lottery = 1145, DY_Subscribe = 1403, HMTBLG = 2051, AnniversaryRedPackage = 1156, TigerTentProvingGround = 1100, SevenDaysSignIn = 5, GVGMajorBetShop = 2067, BaiHong = 1004, PandoraActivity = 1071, LoginGift = 1083, LaborPoetryActivity = 1024, SpringFestivalFlipCard = 1027, ObtGongpushanhe = 1132, CNGongpushanhe = 1108, LinlangShop = 1120, HuofengActivity = 1089, SpringFestival26Riddle = 1119, SpringFestivalHeroSkin = 1031, Qingming = 1054, HuarongRoad = 1061, SmallMonthCardWelfare = 1169, LaborLottery = 1033, SpringFestivalRedPackage = 1155, SpringFestivalOther = 1029, AnniversaryLottery = 1068 }
CommonConst["WenDingRuleType"] = { Personal = 2, Union = 1 }
CommonConst["WenDingSettleType"] = { WenDing = 1, ZhengFeng2 = 3, ZhengFeng1 = 2 }
CommonConst["SpEventType"] = { WanChengZhiLuan = 2, BaiYiDuJiang = 1 }
CommonConst["CustomHeroSyncType"] = { ["MasterInfo"] = bit32.lshift(1, 1), ["ItemComp"] = bit32.lshift(1, 2), ["Events"] = bit32.lshift(1, 3), ["HeroBaseInfo"] = bit32.lshift(1, 4), ["Features"] = bit32.lshift(1, 5), ["BaseInfo"] = bit32.lshift(1, 6) }
CommonConst["GvoiceRole"] = { ANCHOR = 1, AUDIENCE = 2 }
CommonConst["SetNextScenarioSource"] = { Preview = 1, FinalResult = 2 }
CommonConst["NeedAdEventItemList"] = { 1000600, 1000601, 1000022, 1500006 }
CommonConst["NeedAdEventCurrencyList"] = { 24 }
CommonConst["WarBookQuality"] = { Blue = 1, Gold = 3, Purple = 2, Green = 0 }
CommonConst["GVGUnionScoreType"] = { ContinuedOccupy = 2, Collect = 5, FoodEscort = 4, FirstOccupy = 1 }
CommonConst["SanmouGirlStage"] = { Final = 4, AuditionPublic = 3, Signup = 1, Audition = 2, FinalPublic = 5 }
CommonConst["RecruitPackageID"] = { Anniversary = 9999 }
CommonConst["BuildDamageSource"] = { Catapult = 2, Fire = 1, Trebuchet = 3 }
CommonConst["HeroReformStatus"] = { CD = 3, Locked = 1, Selectable = 2, Changeable = 4 }
CommonConst["DualBuildFailReason"] = { UnionDismiss = 1 }
CommonConst["WarBookFeatureType"] = { Select = 1, Steady = 2 }
CommonConst["CreateAIState"] = { ALL_VALID_COORD_TRY = 6, CREATE_AI_ONE_FAILED = 2, AI_TYPE_REACH_LIMIT = 4, CREATE_AI_ONE_SUCCESS = 5, CREATE_ALL_AI_SUCCESS = 1, CREATE_AI_BREAK = 3, None = 0 }
CommonConst["MiniGame6PackPayId"] = 1201
CommonConst["MiniGame18PackPayId"] = 1202
CommonConst["MilitarySyncType"] = { All = 1, Official = 2 }
CommonConst["PostType"] = { MilitaryInfo = 1, TacticalAdvice = 2 }
CommonConst["TacticsShareType"] = { cmdFree = 1, info = 2, DraftCommission = 3 }
CommonConst["MiniGameCardBundleFreePayId"] = 1210
CommonConst["CREATE_All_ACTIVITY_REASON"] = { AVATAR_CREATE = 1, NONE = 0 }
CommonConst["SafePoolType"] = { BigPackage = 1, Min = 1, Others = 2, EnlightenPackage = 3, Max = 3 }
CommonConst["TacticalCommandActType"] = { Annotation = 7, Del = 3, Reserved = 6, Modify = 2, CancelReserved = 5, Publish = 1, Ack = 4 }
CommonConst["MilitaryActType"] = { Annotation = 3, Del = 2, Add = 1 }
CommonConst["AccountType"] = { None = 0, ["Type1"] = bit32.lshift(1, 0) }
CommonConst["LegalHeroPos"] = { max = 3, min = 1 }
CommonConst["LegalSkillPos"] = { max = 3, min = 2 }
CommonConst["DashSkillType"] = { WaterBattle = 2, CommandPlatForm = 1, Normal = 0 }
CommonConst["PRE_SEASON_SETTLE_TYPE"] = { FINAL_SETTLE = 2, PRE_SETTLE = 1, CAPITAL_SETTLE = 3 }
CommonConst["GVGMemberType"] = { BACKUP = 2, UNEMPLOYED = 3, MAIN = 1 }
CommonConst["GVGLeadType"] = { Captain = 3, Commander = 1, SubCaptain = 2, Max = 4 }
CommonConst["StrategyRenderInfoType"] = { Library = 1, GVG = 2 }
CommonConst["MapColoringMode"] = { Faction = 2, Union = 1 }
CommonConst["CRUSADE_PASS_STATE"] = { NORMAL = 0, BURNING = 1 }
CommonConst["COUNTY_GRID_TYPE"] = { FRONTIER_LAND = 1, NONE = 0 }
CommonConst["PVE_CRUSADE_LEVEL"] = { VERY_HARD = 3, MIN = 1, ENDLESS = 4, MAX = 4, NORMAL = 1, HARD = 2 }
CommonConst["SPECIAL_NPC_LEGION_ID"] = -999
CommonConst["SPECIAL_NPC_CAMP_ID"] = -999
CommonConst["PVE_CRUSADE_BUFF_TARGET_TYPE"] = { UNION = 2, PERSONAL = 1, ENEMY = 3 }
CommonConst["FactionUnionNeedOfficial"] = { [1] = 2, [2] = 1 }
CommonConst["BID_TYPE"] = { AUTO = 2, MANUAL = 1 }
CommonConst["AUCTION_RETURN_PRICE_REASON"] = { CANCEL_AUTO_BID = 2, AUTO_BID_FAILED = 1 }
CommonConst["Huofeng_RedDotID"] = { Huofeng_Plot = 2, Huofeng_Shot = 4, Huofeng_Shop = 6, Huofeng_Skins = 3, Huofeng_Share = 5, Huofeng_SignIn = 1, Max = 7 }
CommonConst["HUOFENG_REWARD_STATE"] = { UnPass = 1, Claimed = 3, UnClaim = 2 }
CommonConst["ActivityShopItemType"] = { Skin = 1, Other = 2 }
CommonConst["MilitaryAuthModeType"] = { All = 1, WhiteAvatars = 2, BlackAvatars = 3 }
CommonConst["BackGameTargetType"] = { WenDing = 1, SeasonThree = 3, SeasonTwo = 2, ERROR = 0 }
CommonConst["BackGameSelectServerHotType"] = { High = 3, Middle = 2, Low = 1 }
CommonConst["BackGameServerCalenderRegisterRewardStatus"] = { REWARDED = 1, NONE = 0 }
CommonConst["PlayerDataMigrateStateType"] = { NotStart = 1, Running = 2, NoTask = 0, Done = 3 }
CommonConst["PlayerInMigrateState"] = { NotStart = 0, Start = 1 }
CommonConst["StubSingleConnState"] = { Connect = 1, Closing = 2 }
CommonConst["BackPlayerBroadcastZoneDelayMin"] = 3
CommonConst["BackPlayerBroadcastZoneDelayRandom"] = 10
CommonConst["CHAMPION_SERVER_SETTLE_STATE"] = { NotStart = 0, End = 2, InProgress = 1 }
CommonConst["FIRE_VALUE_SETTLE_STATE"] = { NotStart = 0, WaitForCalc = 2, WaitGmtCover = 3, WaitForFeat = 1 }
CommonConst["ClientMarkType"] = { GVGPreConfig = 1, QinwangMatchTutorial = 2 }
CommonConst["ClientMarkTypeMax"] = 100
CommonConst["CHAMPION_SERVER_FIRE_VALUE_REFRESH_HOUR"] = 11
CommonConst["ShopBuyWndType"] = { WorldCup = 3, Linlang = 2, Huofeng = 1 }
CommonConst["TacticsSwitch2"] = true
CommonConst["LoadingTipsType"] = { MiniGame = 1, Normal = 0 }
CommonConst["GLOBAL_TASK_LOG_TYPE"] = { AutoCompleteByTime = 2, CompleteGlobalTask = 1, ChampionServerFireValue = 3 }
CommonConst["GuideID"] = { ArcheryGameEnd = 418016 }
CommonConst["OFFICIAL_LINE_TYPE"] = { Military = 2, Civil = 1, None = 0 }
CommonConst["OFFICIAL_SEAL_SKILL"] = { HaoDuo = 100124 }
CommonConst["SkillGetBlockDefender"] = 100112
CommonConst["BuildExtraMarkType"] = { Engineering = 1 }
CommonConst["AreaResetState"] = { Reset = 2, Close = 1, None = 0 }
CommonConst["AreaChooseState"] = { EffectFinish = 4, ChooseFinishAndWaitEffect = 2, Choosing = 1, None = 0 }
CommonConst["SimplePlayerCubeRenderType"] = { ROLE = 1, UNION_OFFICIAL = 2 }
CommonConst["GlobalTimeLineNodeState"] = { Finished = 3, Triggering = 2, Close = 0, Countdown = 1 }
CommonConst["CampSelectAccessType"] = { LeaderAndDeputy = 2, LeaderOnly = 1 }
CommonConst["NewNationalParliamentState"] = { End = 5, Voting = 2, Preview = 1, Strategic = 4, Publish = 3, None = 0 }
CommonConst["SixPartyParliamentTargetType"] = { Union = 2, City = 1, UnionCity = 3, None = 0 }
CommonConst["PERIOD_RANK_TYPE"] = { PERSON_IN_SERVER = 3, PERSON_IN_UNION = 2, PERSON_IN_FACTION = 1, FACTION_IN_SERVER = 5, UNION_IN_SERVER = 4, NONE = 0 }
CommonConst["PERIOD_ROUND_STATUS"] = { END = 2, NOT_START = 0, RUNNING = 1 }
CommonConst["SEASON_SETTLE_QUOTA_BELONG_TYPE"] = { SERVER_BAYE = 4, SERVER_CHAMPION = 1, UNION_CHAMPION = 2, UNION_BAYE = 5, FACTION_BAYE = 6, FACTION_CHAMPION = 3 }
CommonConst["MapChooseBuildType"] = { SixPartyParliament = 1 }
CommonConst["ChooseUnionType"] = { SixPartyParliament = 1 }
CommonConst["ReplaceSkillType"] = { ReplaceSelf = 1, ReplaceInstallSkill = 2, ActiveFate = 3, None = 0 }
CommonConst["TaskNotifyChangeType"] = { Delete = 2, NewOrUpdata = 1, All = 3 }
CommonConst["AchievementPage"] = { Season = 1, Role = 3, Personal = 2 }
CommonConst["AchievementScoreRewardResetType"] = { Season = 1, Never = 0 }
CommonConst["TrackEventType"] = { AppsFlyer = 0, Default = 2, Firebase = 1 }
CommonConst["MainUIPage"] = { GVG_Main = 1 }
CommonConst["GVGCampType"] = { Wei = 3, Shu = 4 }
CommonConst["GVGCampResult"] = { Lose = 2, Win = 1 }
CommonConst["GVGOfficialType"] = { TEAM_SUB_LEADER = "team_sub_leader", UNION_LEADER = "union_leader", TEAM_BACKUP_MEMBER = "team_backup_member", TEAM_COMMANDER = "team_commander", TEAM_MEMBER = "team_member", TEAM_LEADER = "team_leader" }
CommonConst["GVGAccessType"] = { DECIDE_ENTER_TIME = 6, EDIT_WITHIN_ALL = 9, DEPOSE_CAPTAIN = 10, APPLY_COMMANDERS = 3, CHANGE_MEMBERTYPE = 11, POPO = 12, KICK_MEMBER = 13, TRANSFER_LEADER = 4, APPLY_SUB_LEADER = 2, EDIT_WITHIN_STRATEGY = 8, APPLY_LEADER = 1, EDIT_MEMBER = 7, DIS_TEAM = 5 }
CommonConst["FOOD_ESCORT_STATUS"] = { SUCCESS = 3, FAIL = 4, START = 2, CD = 5, PREPARE = 1, NONE = 0 }
CommonConst["FOOD_ESCORT_STEP"] = { PREPARE = 1, CD = 3, START = 2, INIT = 0 }
CommonConst["GVGBattleSetUIType"] = { TeamInfo = 4, EnhanceHero = 2, TeamPrepare = 3, WarFeature = 1 }
CommonConst["JUNLVE_BUILD_TYPE"] = { FOUNDATION = 0, STRATEGY = 3, COST_IRON_SAME_CIYT = 1, STRATEGT_SAME_CITY = 2 }
CommonConst["UnionStrategyUnlockType"] = { GlobalTask = 1, DefaultUnlock = 0 }
CommonConst["SIMPLE_DATA_KEY"] = { LAST_EMBODY_TS = "LAST_EMBODY_TS", DEVELOP_LEVEL_RETURN_REDIF_NUM = "DEVELOP_LEVEL_RETURN_REDIF_NUM", SIEGE_HOSTING_ASSISTANT_DAILY_TIMES = "SIEGE_HOSTING_ASSISTANT_DAILY_TIMES", LAST_BE_POLICY_ASSIST_TS = "LAST_BE_POLICY_ASSIST_TS", WATER_CAMP_RENOVATE_DAILY_USED_COUNT = "WATER_CAMP_RENOVATE_DAILY_USED_COUNT", LAST_USE_RETURN_HOME_TS = "LAST_USE_RETURN_HOME_TS" }
CommonConst["NeedBuildInUnionCityList"] = { [1] = CommonConst["StructureType"]["WheatField"] }
CommonConst["AchievementTaskEventType"] = { RoleTitle = 5062 }
CommonConst["GetNewItemNoneTrigger"] = { [CommonConst["PlayerAction"]["GetMailReward"]] = true, [CommonConst["PlayerAction"]["RAndDDirectReward"]] = true, [CommonConst["PlayerAction"]["SeasonStorage"]] = true, [CommonConst["PlayerAction"]["GodEquipStorage"]] = true, [CommonConst["PlayerAction"]["GMTRewardItem"]] = true }
CommonConst["SafeLockType"] = { UnionOperation = 6, CrossRegionReborn = 4, EquipmentOrSkillRewash = 3, UseValuableItem = 10, GetGodHorseOrWeapon = 11, Max = 12, TeamOperation = 5, SearchForTarget = 7, ScrollShopPurchase = 9, SeasonShopPurchase = 8, BreedOrConsumeHorse = 1, SellEquipment = 2 }
CommonConst["SafeLockMaxErrorCount"] = 5
CommonConst["SeasonShopHonorPointSafeLockLimit"] = 200
CommonConst["SafeLockCheckUsage"] = { Token = 1, ChangePwd = 2, Max = 3 }
CommonConst["SAFE_LOCK_GMT_RESULT"] = { PASS = 1, REFUSE = 2, NONE = 0 }
CommonConst["SMS_ACTION"] = { ResetSafeLockPwd = 1 }
CommonConst["LotteryState"] = { NotWin = 1, WaitSettle = 2, Win = 3 }
CommonConst["LotteryType"] = { All = 2, Single = 1 }
CommonConst["LotterySettleStage"] = { RewardPrize = 2, SyncResult = 1, None = 0 }
CommonConst["UnionTaskType"] = { OccupyCityOrBuild = 1, KillTroops = 109, TaskTypeCommonCountMin = 100, DemolishOpposingFactionBuilding = 104, CityNumChangeAdd = 100, TaskTypeCommonCountMax = 200, BuildUnionCampFacility = 105, GetFeatInOpposingFactionCity = 107, AddOverlordPoint = 101, UnionFactionRank = 103, ConsumeStrategyBook = 110, UnionOverlordRank = 102, OccupyCertainCityOrBuild = 3, OccupyCityDurationTime = 2, GetFeatInOwnFactionCounty = 108, OccupyOpposingFactionBlock = 111, GetFeatUnion = 106 }
CommonConst["UnionTaskSource"] = { NewNationalParliament = 1 }
CommonConst["TaskCheckType"] = { GreaterEqual = 0, Equal = 1 }
CommonConst["SpecialRuinsStyle"] = { Shuyao = 4 }
CommonConst["SixPartyParliamentSettleTimeType"] = { FixedTime = 2, InTime = 1 }
CommonConst["CityRuinsStyle"] = { FengHuo = 6, ShuYao = 4, ZhengHeng = 5 }
CommonConst["SixPartyParliamentCardUseType"] = { OtherUnionFeatToRedif = 2, AddOverlordPointInCertainCity = 4, AddUnionForage = 1, AddBuff = 0, GetRedif = 3 }
CommonConst["BuffListDataType"] = { S13WorldStory = 1 }
CommonConst["LegendStageState"] = { Lock = 1, MulEndingKnownAndOpen = 5, MulEndingUnknow = 3, Unlock = 2, MulEndingKnownNotOpen = 4 }
CommonConst["TaskEventId"] = { WaitResearchTechLevel = 5002, WaitManorBuildingLevel = 5001 }
CommonConst["PlayerDealOrderState"] = { Created = 1, Locked = 3, UnLocked = 5, Finished = 6, ChangeOwnership = 4, Locking = 2 }
CommonConst["PlayerDealOrderFinishReason"] = { SELLER_AVATAR_NOT_EXIST = 4, Unknow = -1, SELLER_ACCOUNT_NOT_EXIST = 3, Success = 1, UnlockAndFinish = 2, SELLER_AVATAR_IN_DEAL_NEED_LOGIN = 5, ACCOUNT_OR_AVATAR_NOT_EXIST = 6, None = 0 }
CommonConst["PlayerDealFlag"] = { Bought = 2, Sold = 1, None = 0 }
CommonConst["ResourceGroupType"] = { WorldHornSkin = 7, Skill = 1001, MarchEffect = 13, SkillSkin = 14, SkinMax = 999, HeroSkin = 9, MainCitySkin = 4, Equipment = 1002, KillingspreeSkin = 6, MarchBanner = 12, Horse = 1003, HeadFrame = 2, Hero = 1000, PersonalBg = 11, ChatSkin = 3, ["BattleRecordFrame"] = CommonConst["AppearanceType"]["BattleRecordFrame"] }
CommonConst["PlayerDealRequestType"] = { ChangeDealOrderOwnership = 2, UnlockDealOrderPlayer = 3, CreateAndLockDealOrderPlayer = 1, NotifyPlayerGoodsEvent = 4 }
CommonConst["BPlayerDealGoodsEventType"] = { CREATED = "CREATED", APPLY_AUDIT = "APPLY_AUDIT", OFFLINE = "OFFLINE", OFFLINE_IN_PUBLISH = "OFFLINE_IN_PUBLISH", REJECT_AUDIT = "REJECT_AUDIT", AUTO_OFFLINE = "AUTO_OFFLINE", PAID_WITH_LOCK = "PAID_WITH_LOCK", SYNC_SUCCESS = "SYNC_SUCCESS", REFUND = "REFUND", FINISHED = "FINISHED", REMOVED = "REMOVED", ONLINE = "ONLINE", PAID = "PAID", OFFLINE_WITH_LOCK = "OFFLINE_WITH_LOCK", SYNC_FAILED = "SYNC_FAILED" }
CommonConst["BPlayerDealEventTargetStateType"] = { CREATED = 1, WAIT_OFFLINE = 13, PUBLISHED = 3, WAIT_AUDIT = 2, PAYED = 20, SOLD = 30, REMOVED = 19, ONLINE = 5, OFFLINED = 14 }
CommonConst["PlayerDealSoulState"] = { Created = 1, Selling = 2, None = 0 }
CommonConst["NotifyPlayerDealClientType"] = { SET_TO_SELL = 2, CREATED = 1, DEAL_FINISHED = 3 }
CommonConst["SUPER_SKILL_GENERATE_STATE"] = { Generated = 1, NotGenerate = 0 }
CommonConst["PUBLIC_OPINION_REWARD_STATE"] = { Claimed = 2, CanClaim = 1 }
CommonConst["REDPACKAGE_TYPE"] = { ItemPackage = 2, BigGoldPackage = 3, GoldPackage = 1 }
CommonConst["REDPACKAGE_CHANNEL"] = { [1] = CommonConst["ChatType"]["World"], [2] = CommonConst["ChatType"]["Union"] }
CommonConst["REDPACKAGE_ACC_REWARD_TYPE"] = { HeadIcon = 2, Badge = 1 }
CommonConst["Linlang_RedDotID"] = { Linlang_Share = 4, Linlang_Task = 2, Linlang_Shop = 5, Linlang_SignIn = 1, Linlang_Thanks = 3 }
CommonConst["MGSubscribeState"] = { Finish = 1, None = 0 }
CommonConst["Linlang_Item"] = { other_final_item = 1500522, one_final_item = 1500521, Linlang_SkinBox = 1600010 }
CommonConst["DEVELOP_LEVEL_SOURCE"] = { SUPPRESS_SUCCESS = 1, OCCUPY_STRONGHOLD = 3, BLOCK_EXPLOIT_OR_UPGRADE = 2, MAINCITY_OR_FOUNDATION = 4 }
CommonConst["StrongholdChangeType"] = { Direction = 1, Effect = 2 }
CommonConst["StrongholdLogOperationType"] = { UpgradeLevel = 1, CancelChangeEffect = 5, CancelChangeDirection = 4, ChangeEffect = 3, ChangeDirection = 2 }
CommonConst["UNION_GLORY_EFFECT"] = { ADD_UNION_APPEARANCE = 1, ADD_BUFF = 2 }
CommonConst["UNION_APPEARANCE_TYPE"] = { SiegeCamp = 2, CapitalEffect = 3, UnionBadge = 8, UnionCard = 7, UnionFlag = 5, UnionCamp = 1, CapitalModel = 4, UnionHomePage = 6 }
CommonConst["BUILD_APPEARANCE_TYPE"] = { SiegeCamp = 2, UnionCamp = 1, CapitalModel = 4, CapitalEffect = 3 }
CommonConst["UNION_APPEARANCE_CAPITAL"] = { [1] = CommonConst["UNION_APPEARANCE_TYPE"]["CapitalEffect"], [2] = CommonConst["UNION_APPEARANCE_TYPE"]["CapitalModel"] }
CommonConst["UNION_APPEARANCE_UNION_CONSTRUCTION"] = { [CommonConst["UNION_APPEARANCE_TYPE"]["UnionCamp"]] = CommonConst["StructureType"]["UnionCamp"], [CommonConst["UNION_APPEARANCE_TYPE"]["SiegeCamp"]] = CommonConst["StructureType"]["UnionSiegeCamp"] }
CommonConst["UNION_APPEARANCE_SYNC_TYPE"] = { Search = 2, Scene = 1, Soul = 3 }
CommonConst["UnionAppearanceState"] = { UnLocked = 3, Locked = 1, OutOfTime = 5, Using = 4, CanUnLock = 2, CanRenewal = 6 }
CommonConst["UnionAppearanceGetType"] = { GloryLevel = 2, Champion = 3, Achievement = 1 }
CommonConst["UNION_HISTORY_REQ_TYPE"] = { CLIENT_SIMPLE_INFO = 2, FOR_CREATE_ITEM = 1, FULL = 0 }
CommonConst["UnionHistoryAvatarRecordType"] = { TopMember = 2, Official = 1 }
CommonConst["UnionHistoryTopMemberType"] = { FeatFirst = 1, SiegeFirst = 2, AttackGridFirst = 3 }
CommonConst["UnionHistoryEventType"] = { Settle = 8, OccupyCrossingCity = 4, OccupyCenterCity = 6, Battle = 7, OccupyBornStateCapital = 2, SetUpNation = 3, MidSettle = 5, CreateUnion = 1 }
CommonConst["WarBattleNameType"] = { Structure = 3, Region = 1, County = 2 }
CommonConst["UNION_ACHIEVEMENT_TYPE"] = { LEVEL_UP = 3, PVP_KILL = 2, IS_CHAMPION = 10002, OCCUPY_NPC_CITY = 1, COMPLETE_SEASON = 10003, ACC_BONUS_GOLD = 10004, CONTINOUS_CHAMPION = 10001, OCCUPY_STATE_CAPITAL = 4 }
CommonConst["UNION_ACHIEVEMENT_COMBINE_TYPE"] = { UNION_CONTINUOUS_CHAMPION = 3, ADD = 1, MAX = 2 }
CommonConst["UNION_GLORY_EFFECT_SOURCE"] = { ACHIEVEMENT = 2, LEVEL = 1 }
CommonConst["UnionAchievementPage"] = { Season = 1, Special = 2 }
CommonConst["GMDIYWarbookFearureId"] = 999
CommonConst["UnionTaskCompleteState"] = { Complete = 2, None = 1 }
CommonConst["HORSE_RACE_MATCH_STATE_FOR_SOUL"] = { InGame = 2, Matching = 1, None = 0 }
CommonConst["HORSE_RACE_MATCH_OPERATE"] = { MatchFail = 4, CancelMatch = 2, JoinMatch = 1, QueryState = 3 }
CommonConst["HORSE_RACE_MATCH_STATE"] = { InGame = 3, InTempPool = 2, InRateLimiter = 1, None = 0 }
CommonConst["HORSE_RACE_GAME_PLAYERS"] = 4
CommonConst["HORSE_RACE_MAX_PLAYERS"] = 1000
CommonConst["HORSE_RACE_GAME_STAGE"] = { ChooseHorse = 2, ShowResult = 6, Loading = 3, Racing = 5, ShowMember = 1, CountDown = 4, FinalResult = 7, None = 0 }
CommonConst["ExpireKey"] = { GOLDJADE_SIGNIN_FLAG = "GoldJadeSignFinalReward" }
CommonConst["Identifier"] = { Overseas_IOS_VN = "com.loulan.ios.newslgvn", Overseas_ONE_KR = "com.bhk.one.newslgkr", Overseas_Official = "com.bhk.newslgfzgw", Overseas_XiaoMi = "com.bhk.newslgfz.mi", Overseas_HuaWei = "com.bhk.newslgfz.huawei", Overseas_Samsung_KR = "com.bhk.samsung.newslgkr", Overseas_Official_VN = "com.loulan.newslgvngw", Overseas_IOS_KR = "com.bhk.ios.newslgkr", Overseas_Google_VN = "com.loulan.newslgvn", Overseas_Google = "com.bhk.newslgfz", Overseas_IOS = "com.bhk.ios.newslgfz", Overseas_Google_KR = "com.bhk.newslgkr", CN_Official = "com.bilibili.nslg" }
CommonConst["IdentifierList_CN"] = { [1] = CommonConst["Identifier"]["CN_Official"] }
CommonConst["IdentifierList_Overseas"] = { [1] = CommonConst["Identifier"]["Overseas_Official"], [2] = CommonConst["Identifier"]["Overseas_IOS"], [3] = CommonConst["Identifier"]["Overseas_Google"], [4] = CommonConst["Identifier"]["Overseas_IOS_KR"], [5] = CommonConst["Identifier"]["Overseas_Google_KR"], [6] = CommonConst["Identifier"]["Overseas_IOS_VN"], [7] = CommonConst["Identifier"]["Overseas_Google_VN"], [8] = CommonConst["Identifier"]["Overseas_ONE_KR"], [9] = CommonConst["Identifier"]["Overseas_HuaWei"], [10] = CommonConst["Identifier"]["Overseas_XiaoMi"], [11] = CommonConst["Identifier"]["Overseas_Samsung_KR"], [12] = CommonConst["Identifier"]["Overseas_Official_VN"] }
CommonConst["SkillGetType"] = { Detachable = 1, Own = 0, WarBook = 2, Evolve = 4, Lottery = 3 }
CommonConst["SkillPinType"] = { Recommand = 30, Talent = 10, EquipHistory = 40, UnequipHistory = 20, None = 0 }
CommonConst["WAR_AND_CHAOS_STATE"] = { IN_WAR = 1, NONE = 0 }
CommonConst["StrongholdDevelopId"] = 2
CommonConst["ItemRewardExtraTag"] = { Random = 1, None = 0 }
CommonConst["TTRecommendScene"] = { Two = 2, TeamStart = 4, LogoutCrossDay = 5, Three = 3, One = 1 }
CommonConst["HeroExtraTag"] = { GVGShare = 1, None = 0 }
CommonConst["AppellationType"] = { UnionOfficial = 1 }
CommonConst["AppellationTimeType"] = { Season = 2, Duration = 3, Forever = 1 }
CommonConst["AppellationNotifyOperationType"] = { Update = 3, Remove = 2, Add = 1 }
CommonConst["GloryRankType"] = { Occupy = 3, Demolish = 2, Feat = 1 }
CommonConst["SnapshotReqType"] = { SettleCityList = 1, OverseasRegionLanguageStatus = 5, S17Round2Settle = 3, S16FirstSettle = 4, S17Round1Settle = 2 }
CommonConst["GVGDefaultMaxHeroTroopNum"] = 10000
CommonConst["IDENTIFY_OPERATE"] = { Sell = 1, Identify = 0 }
CommonConst["CampRenovateType"] = { Water = 2, Normal = 1 }
CommonConst["CampRenovateSupportSys"] = { MilitaryGovernanceSeasonSystem = 1, SoulBuff = 2, SoulBuilding = 4, SoulTalent = 3, RecruitTalentedSystem = 5 }
CommonConst["ArmyOperateType"] = { AddHero = 10, Skill = 3, ExpelHero = 6, Equipment = 1, HeroReset = 12, ApplyTeam = 7, Traits = 18, AddHeroByMainCity = 11, ExchangeHeroByMainCity = 9, ExchangeHero = 8, MainCity = 17, MoveCity = 19, Talent = 20, ExchangeSameTeam = 21, Hexagram = 15, CustomHero = 23, Group = 16, UninstallSkillAndEquip = 24, BoatPart = 25, GetArmyBuildForageInfo = 26, HeroPropose = 5, Warbook = 2, HeroAddTroop = 13, ResetSkill = 14, Advanced = 4, SetTeamInfo = 22 }
CommonConst["WaterMilitaryCampOperateType"] = { ReBuild = 1 }
CommonConst["BattleBoatType"] = { HitBoat = 3, FastBoat = 2, LightBoat = 1, BattleBoat = 4 }
CommonConst["BILogPlatform"] = { TT_MINIGAME = 3, WX_MINIGAME = 2, APP = 1 }
CommonConst["IGNORE_TRANSFER_NUM_STATUS"] = { [CommonConst.SCENEARMYSTATUS["INFASTHELP"]] = true, [CommonConst.SCENEARMYSTATUS["INHOSTING"]] = true }
CommonConst["MAIL_MARK_ACTION"] = { Smile = 3, Likes = 1, Dislikes = 2, Max = 4 }
CommonConst["MAIL_MARK_ACTION_2_PROTO_KEY"] = { [CommonConst["MAIL_MARK_ACTION"]["Likes"]] = { "likes", "myLikesMark" }, [CommonConst["MAIL_MARK_ACTION"]["Dislikes"]] = { "dislikes", "myDislikesMark" }, [CommonConst["MAIL_MARK_ACTION"]["Smile"]] = { "smile", "mySmileMark" } }
CommonConst["MAIL_MARK_OPPOSITE"] = { [CommonConst["MAIL_MARK_ACTION"]["Likes"]] = CommonConst["MAIL_MARK_ACTION"]["Dislikes"], [CommonConst["MAIL_MARK_ACTION"]["Dislikes"]] = CommonConst["MAIL_MARK_ACTION"]["Likes"] }
CommonConst["MAIL_MARK_TARGET"] = { Mail = 1, Decree = 2, Max = 3 }
CommonConst["HeroShareTagType"] = { MailLineUp = 2, LineUp = 1 }
CommonConst["SupRoleS15Type"] = { YZM = 500, XJM = 200, YXM = 600, JSM = 400, TKM = 100, MSM = 300, None = 0 }
CommonConst["RoleWaterTalentType"] = { bigSkill = 1, defualt = 0 }
CommonConst["FateKnotType"] = { FateSymbol = 2, FateItem = 1 }
CommonConst["FateSymbolItemId"] = 2101006
CommonConst["TRANSFORM_TREBUCHET_ACTION_TYPE"] = { REFILL = 5, END = 2, START = 1, ATTACK = 3, STOP = 4 }
CommonConst["TRANSFORM_TREBUCHET_STAGE"] = { UNDO_TRANSFORM = 3, READY = 2, TRANSFORM = 1, NONE = 0 }
CommonConst["MEDICAL_BOAT_ACTION_TYPE"] = { REFILL = 3, END = 2, START = 1 }
CommonConst["MEDICAL_BOAT_STAGE"] = { UNDO_TRANSFORM = 3, READY = 2, TRANSFORM = 1, NONE = 0 }
CommonConst["SpeedType"] = { Water = 4, Base = 0 }
CommonConst["AvatarLanguage"] = { Chinese = "Chinese", Korean = "Korean", English = "English", Japanese = "Japanese", Vietnamese = "Vietnamese" }
CommonConst["MailLineUpTeamMaxCount"] = 8
CommonConst["FIRE_VALIE_ORIGIN_ACTIVITY_ID"] = 1126
CommonConst["FIRE_VALUE_EXPIRE_TIME_FOR_CENTER"] = 8640000
CommonConst["LOTTERY_TYPE"] = { OneMajor = 2, Normal = 1 }
CommonConst["MaxOnceResetSkillCount"] = 10
CommonConst["TianJiDeviceCategory"] = { Warbook = 1, Abacus = 2, Apparatus = 4, Talisman = 3, Rare = 5 }
CommonConst["TianJiDeviceType"] = { MoZiGui = 11, Magnifier = 15, ShiJingTuoPian = 6, TanLongZhen = 14, DianBingChou = 7, YouZhuSuanBan = 5, MuNiuLiuMa = 17, WuQinXi = 2, BaiBaoXiang = 18, XianDengFu = 10, QiXingDeng = 19, KongMingSuo = 8, KongMingYi = 13, SaDouChengBing = 20, TaiPingYaoShu = 4, ChuShiBiao = 16, SunZiWarbook = 1, JiXingZhou = 9, LuBanJing = 3, ShenJiLing = 12 }
CommonConst["TIANJITPYE2NAME"] = {}
for v_8, v_9 in pairs(CommonConst["TianJiDeviceType"]) do
    CommonConst["TIANJITPYE2NAME"][v_9] = v_8
end
CommonConst["BadgeWallMaxNum"] = 8
CommonConst["PersonalHomeDefaultWallType"] = { DataWall = 2, BadgeWall = 1 }
CommonConst["TianJiDeviceQuality"] = { Orange = 4, Blue = 2, Red = 5, White = 1, Purple = 3 }
CommonConst["GVoiceMemberStatus"] = { Speaking = 1, None = 0 }
CommonConst["GVoiceMemberState"] = { Mute = 2, Normal = 1, None = 0 }
CommonConst["PLAYER_HOSTING_ROUTE"] = { MID = 2, UP = 1, DOWN = 3 }
CommonConst["PLAYER_HOSTING_ACTION_TYPE"] = { TELEPORT = 1, MARCH = 2 }
CommonConst["GVGMajorFlowUIType"] = { GroupStage = 2, TeamBattleUI = 1, KnockoutStage = 3 }
CommonConst["GVGMajorTeamBattleUIType"] = { GroupStage = 1 }
CommonConst["DualMeritOccupyState"] = { Unoccupied = 1, Activated = 3, Occupied = 2, None = 0 }
CommonConst["FormationAccessoriesActivePosType"] = { Eye = 4, LockEye = 5 }
CommonConst["COMMON_LOTTERY_ORIGIN_TYPE"] = { Activity = 2, Soul = 1 }
CommonConst["WenlueType"] = { ProficientTrade = 4, YushijuFen = 13, Xiufu = 15, ZhanshiMainCity = 12, Tunkeng = 1, Qingzhu = 7, Fuji = 10, Benxi = 9, JianshouDaiyuan = 14, Junlingzhuang = 8, Paoze = 16, Youzhen = 2, ShenxingShanxian = 17, MassRecruit = 5, Yongjin = 11, MainCityZhengBian = 6, TudiZhuanhuan = 3 }
CommonConst["TIME_LINE_NODE_RESULT"] = { DONE = 1, FAILED = 3, WAITING = 2 }
CommonConst["DungeonPlayerStatus"] = { Creating = 4, Confirming = 2, Idle = 0, Enterable = 3, Matching = 1 }
CommonConst["DungeonRankType"] = { MilitaryMerit = 1 }
CommonConst["ChessWithinPaintResetProgressType"] = { Base = 2, Advanced = 1 }
CommonConst["FirstOccupyMemberBuffNotifyState"] = { Initializing = 0, Ready = 2, Pending = 1 }
return CommonConst
