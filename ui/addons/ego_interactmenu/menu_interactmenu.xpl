-- ffi setup
local ffi = require("ffi")
local C = ffi.C
ffi.cdef[[
	typedef uint64_t BuildTaskID;
	typedef uint64_t FleetUnitID;
	typedef uint64_t UniverseID;
	typedef struct {
		const char* wareid;
		uint32_t amount;
	} UIWareAmount;

	typedef struct {
		const char* macro;
		const char* ware;
		uint32_t amount;
		uint32_t capacity;
	} AmmoData;
	typedef struct {
		UniverseID controllableid;
		FleetUnitID fleetunitid;
		int32_t groupindex;
	} CommanderInfo;
	typedef struct {
		int x;
		int y;
	} Coord2D;
	typedef struct {
		float dps;
		uint32_t quadranttextid;
	} DPSData;
	typedef struct {
		FleetUnitID fleetunitid;
		const char* name;
		const char* idcode;
		const char* macro;
		BuildTaskID buildtaskid;
		UniverseID replacementid;
	} FleetUnitInfo;
	typedef struct {
		UniverseID attacker;
		double time;
		const char* method;
	} LastAttackerInfo;
	typedef struct {
		UniverseID target;
		UIWareAmount* wares;
		uint32_t numwares;
	} MissionWareDeliveryInfo;
	// @since X4 4.10 - added
	typedef struct {
		UniverseID target;
		uint32_t numwares;
		MissionID missionid;
	} MissionWareDeliveryCounts;
	typedef struct {
		float x;
		float y;
		float width;
		float height;
	} MonitorExtents;
	typedef struct {
		size_t queueidx;
		const char* state;
		const char* statename;
		const char* orderdef;
		size_t actualparams;
		bool enabled;
		bool isinfinite;
		bool issyncpointreached;
		bool istemporder;
	} Order;
	typedef struct {
		size_t queueidx;
		const char* state;
		const char* statename;
		const char* orderdef;
		size_t actualparams;
		bool enabled;
		bool isinfinite;
		bool issyncpointreached;
		bool istemporder;
		bool isoverride;
		bool ispriority;
	} Order3;
	typedef struct {
		const char* id;
		const char* name;
		const char* icon;
		const char* description;
		const char* category;
		const char* categoryname;
		bool infinite;
		uint32_t requiredSkill;
	} OrderDefinition;
	typedef struct {
		const char* id;
		const char* name;
		const char* desc;
		uint32_t amount;
		uint32_t numtiers;
		bool canhire;
	} PeopleInfo;
	typedef struct {
		float x;
		float y;
	} Position2D;
	typedef struct {
		float x;
		float y;
		float z;
		float yaw;
		float pitch;
		float roll;
	} PosRot;
	typedef struct {
		uint32_t id;
		const char* text;
		const char* type;
		bool ispossible;
		bool istobedisplayed;
	} UIAction;
	typedef struct {
		UniverseID component;
		const char* connection;
	} UIComponentSlot;
	typedef struct {
		const char* shape;
		const char* name;
		uint32_t requiredSkill;
		float radius;
		bool rollMembers;
		bool rollFormation;
		size_t maxShipsPerLine;
	} UIFormationInfo;
	typedef struct {
		float x;
		float y;
		float z;
		float yaw;
		float pitch;
		float roll;
	} UIPosRot;
	typedef struct {
		UniverseID contextid;
		const char* path;
		const char* group;
	} UpgradeGroup2;
	typedef struct {
		const char* wareid;
		int32_t amount;
	} YieldInfo;
	void ActivateObject(UniverseID objectid, bool active);
	void AddFleetUnitSubordinate(FleetUnitID fleetunitid, UniverseID subordinateid, FleetUnitID subordinatefleetunitid, int32_t subordinategroupid);
	bool AdjustOrder(UniverseID controllableid, size_t idx, size_t newidx, bool enabled, bool forcestates, bool checkonly);
	bool CanAcceptSubordinate(UniverseID commanderid, UniverseID potentialsubordinateid);
	bool CanBeDismantled(UniverseID componentid);
	bool CanBeTowed(UniverseID componentid);
	bool CancelConstruction(UniverseID containerid, BuildTaskID id);
	bool CanCancelConstruction(UniverseID containerid, BuildTaskID id);
	bool CanClaimOwnership(UniverseID destructibleid);
	bool CanContainerBuildShip(UniverseID containerid, UniverseID shipid);
	bool CanContainerEquipShip(UniverseID containerid, UniverseID shipid);
	bool CanContainerSupplyShip(UniverseID containerid, UniverseID shipid);
	bool CanDockAtDockingBay(UniverseID shipid, UniverseID dockingbayid);
	bool CanPutShipIntoStorage(UniverseID containerid, UniverseID shipid);
	bool CanSetPlayerCameraCinematicView(void);
	bool CanStartTravelMode(UniverseID objectid);
	const char* CanTeleportPlayerTo(UniverseID controllableid, bool allowcontrolling, bool force);
	bool ClaimShip(UniverseID shipid, UniverseID shiptobeclaimedid);
	uint32_t CreateDeployToStationOrder(UniverseID controllableid);
	uint32_t CreateOrder(UniverseID controllableid, const char* orderid, bool defaultorder);
	uint32_t CreateOrder3(UniverseID controllableid, const char* orderid, bool defaultorder, bool isoverride, bool istemp);
	void DeactivateMouseEmulation(void);
	bool DoesConstructionSequenceRequireBuilder(UniverseID containerid);
	uint32_t GetAllFleetUnitSubordinates(UniverseID* result, uint32_t resultlen, FleetUnitID fleetunitid);
	uint32_t GetAllLaserTowers(AmmoData* result, uint32_t resultlen, UniverseID defensibleid);
	uint32_t GetAllMines(AmmoData* result, uint32_t resultlen, UniverseID defensibleid);
	uint32_t GetAllNavBeacons(AmmoData* result, uint32_t resultlen, UniverseID defensibleid);
	uint32_t GetAllResourceProbes(AmmoData* result, uint32_t resultlen, UniverseID defensibleid);
	uint32_t GetAllSatellites(AmmoData* result, uint32_t resultlen, UniverseID defensibleid);
	uint32_t GetAmmoCount(UniverseID defensibleid, const char* macroname);
	CommanderInfo GetCommander(UniverseID controllableid, FleetUnitID fleetunitid);
	uint32_t GetCompSlotPlayerActions(UIAction* result, uint32_t resultlen, UIComponentSlot compslot);
	Coord2D GetCompSlotScreenPos(UIComponentSlot compslot);
	UniverseID GetContextByClass(UniverseID componentid, const char* classname, bool includeself);
	uint32_t GetControllableSubordinateFleetUnits(FleetUnitID* result, uint32_t resultlen, UniverseID controllableid, int subordinategroupid);
	uint32_t GetDefensibleDPS(DPSData* result, UniverseID defensibleid, bool primary, bool secondary, bool lasers, bool missiles, bool turrets, bool includeheat, bool includeinactive);
	float GetDistanceBetween(UniverseID component1id, UniverseID component2id);
	uint32_t GetDockedShips(UniverseID* result, uint32_t resultlen, UniverseID dockingbayorcontainerid, const char* factionid);
	UniverseID GetFleetLead(UniverseID controllableid, FleetUnitID fleetunitid);
	FleetUnitID GetFleetUnit(UniverseID controllableid);
	FleetUnitInfo GetFleetUnitInfo(FleetUnitID fleetunitid);
	uint32_t GetFleetUnitSubordinateFleetUnits(FleetUnitID* result, uint32_t resultlen, FleetUnitID fleetunitid, int subordinategroupid);
	int32_t GetFleetUnitSubordinateGroup(FleetUnitID fleetunitid);
	const char* GetFleetUnitSubordinateGroupAssignment(FleetUnitID fleetunitid, int32_t group);
	uint32_t GetFleetUnitSubordinates(UniverseID* result, uint32_t resultlen, FleetUnitID fleetunitid, int32_t subordinategroupid);
	uint32_t GetFormationShapes(UIFormationInfo* result, uint32_t resultlen);
	uint32_t GetHQs(UniverseID* result, uint32_t resultlen, const char* factionid);
	LastAttackerInfo GetLastAttackInfo(UniverseID destructibleid);
	uint32_t GetMineablesAtSectorPos(YieldInfo* result, uint32_t resultlen, UniverseID sectorid, Coord3D position);
	void GetMissionDeliveryWares(MissionWareDeliveryInfo* result, MissionID missionid);
	uint32_t GetMissionThreadSubMissions(MissionID* result, uint32_t resultlen, MissionID missionid);
	MonitorExtents GetMonitorExtents(const char* monitorid);
	Order3 GetMostRecentOrderFromInteractMenu(UniverseID controllableid);
	uint32_t GetNumAllFleetUnitSubordinates(FleetUnitID fleetunitid);
	uint32_t GetNumAllLaserTowers(UniverseID defensibleid);
	uint32_t GetNumAllMines(UniverseID defensibleid);
	uint32_t GetNumAllRoles(void);
	uint32_t GetNumAllNavBeacons(UniverseID defensibleid);
	uint32_t GetNumAllResourceProbes(UniverseID defensibleid);
	uint32_t GetNumAllSatellites(UniverseID defensibleid);
	uint32_t GetNumCompSlotPlayerActions(UIComponentSlot compslot);
	uint32_t GetNumControllableSubordinateFleetUnits(UniverseID controllableid, int subordinategroupid);
	uint32_t GetNumDockedShips(UniverseID dockingbayorcontainerid, const char* factionid);
	uint32_t GetNumFleetUnitSubordinateFleetUnits(FleetUnitID fleetunitid, int subordinategroupid);
	uint32_t GetNumFleetUnitSubordinates(FleetUnitID fleetunitid, int32_t subordinategroupid);
	uint32_t GetNumFormationShapes(void);
	uint32_t GetNumHQs(const char* factionid);
	uint32_t GetNumMineablesAtSectorPos(UniverseID sectorid, Coord3D position);
	uint32_t GetNumMissionThreadSubMissions(MissionID missionid);
	uint32_t GetNumObjectsWithSyncPoint(uint32_t syncid, bool onlyreached);
	uint32_t GetNumObjectsWithSyncPointFromOrder(UniverseID controllableid, size_t idx, bool onlyreached);
	uint32_t GetNumOrderDefinitions(void);
	uint32_t GetNumRequestedMissionNPCs(UniverseID containerid);
	uint32_t GetNumRequestedMissionWares(UniverseID containerid);
	uint32_t GetNumShowRoomModules(UniverseID defensibleid);
	uint32_t GetNumStoredUnits(UniverseID defensibleid, const char* cat, bool virtualammo);
	uint32_t GetNumSubordinatesOfGroup(UniverseID commanderid, int group);
	uint32_t GetNumUpgradeGroups(UniverseID destructibleid, const char* macroname);
	size_t GetNumUpgradeSlots(UniverseID destructibleid, const char* macroname, const char* upgradetypename);
	uint32_t GetNumVenturePlatformDocks(UniverseID ventureplatformid);
	uint32_t GetNumVenturePlatforms(UniverseID defensibleid);
	uint32_t GetNumWares(const char* tags, bool research, const char* licenceownerid, const char* exclusiontags);
	uint32_t GetOrderDefinitions(OrderDefinition* result, uint32_t resultlen);
	const char* GetOrderQueueOption(void);
	uint32_t GetOrders3(Order3* result, uint32_t resultlen, UniverseID controllableid);
	UniverseID GetPlayerContainerID(void);
	UniverseID GetPlayerID(void);
	UniverseID GetPlayerOccupiedShipID(void);
	uint32_t GetRequestedMissionWares(MissionWareDeliveryCounts* result, uint32_t resultlen, UniverseID containerid);
	const char* GetSubordinateGroupAssignment(UniverseID controllableid, int group);
	uint32_t GetSubordinatesOfGroup(UniverseID* result, uint32_t resultlen, UniverseID commanderid, int group);
	bool GetSyncPointAutoRelease(uint32_t syncid, bool checkall);
	bool GetSyncPointAutoReleaseFromOrder(UniverseID controllableid, size_t orderidx, bool checkall);
	Position2D GetUIAnchorScreenPosition(const char* presentationid, uint32_t index, PosRot additionaloffset);
	uint32_t GetUpgradeGroups2(UpgradeGroup2* result, uint32_t resultlen, UniverseID destructibleid, const char* macroname);
	UniverseID GetUpgradeSlotCurrentComponent(UniverseID destructibleid, const char* upgradetypename, size_t slot);
	UpgradeGroup GetUpgradeSlotGroup(UniverseID destructibleid, const char* macroname, const char* upgradetypename, size_t slot);
	float GetTextWidth(const char*const text, const char*const fontname, const float fontsize);
	UniverseID GetTopLevelContainer(UniverseID componentid);
	UniverseID GetTowedObject(UniverseID shipid);
	uint32_t GetVenturePlatformDocks(UniverseID* result, uint32_t resultlen, UniverseID ventureplatformid);
	uint32_t GetVenturePlatforms(UniverseID* result, uint32_t resultlen, UniverseID defensibleid);
	uint32_t GetWares(const char** result, uint32_t resultlen, const char* tags, bool research, const char* licenceownerid, const char* exclusiontags);
	bool HasContainerFreeInternalShipStorage(UniverseID containerid, UniverseID shipid);
	bool HasContainerProcessingModule(UniverseID containerid);
	bool HasFactionShipyard(const char* factionid);
	bool HasFactionWharf(const char* factionid);
	bool HasSubordinateAssignment(UniverseID controllableid, const char* assignment);
	bool HasVenturerDock(UniverseID containerid, UniverseID shipid, UniverseID ventureplatformid);
	bool IsBuilderBusy(UniverseID shipid);
	bool IsComponentWrecked(const UniverseID componentid);
	bool IsControlPressed(void);
	bool IsDefensibleBeingBoardedBy(UniverseID defensibleid, const char* factionid);
	bool IsExternalViewDisabled();
	bool IsFleetManagerPlayerEnabled(void);
	bool IsMissionLimitReached(bool includeupkeep, bool includeguidance, bool includeplot);
	bool IsMouseEmulationActive(void);
	bool IsObjectKnown(const UniverseID componentid);
	bool IsOrderLoopable(const char* orderdefid);
	bool IsPlayerCameraTargetViewPossible(UniverseID targetid, bool force);
	bool IsShiftPressed(void);
	bool IsShipAtExternalDock(UniverseID shipid);
	bool IsSurfaceElement(const UniverseID componentid);
	bool IsUnit(UniverseID controllableid);
	void LaunchLaserTower(UniverseID defensibleid, const char* lasertowermacroname);
	void LaunchMine(UniverseID defensibleid, const char* minemacroname);
	void LaunchNavBeacon(UniverseID defensibleid, const char* navbeaconmacroname);
	void LaunchResourceProbe(UniverseID defensibleid, const char* resourceprobemacroname);
	void LaunchSatellite(UniverseID defensibleid, const char* satellitemacroname);
	void MakePlayerOwnerOf(UniverseID objectid);
	void MovePlayerToSectorPos(UniverseID sectorid, UIPosRot position);
	void NotifyInteractMenuHidden(const uint32_t id, const bool allclosed);
	void NotifyInteractMenuShown(const uint32_t id);
	bool PerformCompSlotPlayerAction(UIComponentSlot compslot, uint32_t actionid);
	void PutShipIntoStorage(UniverseID containerid, UniverseID shipid);
	void ReassignControllableToFleetUnit(UniverseID controllableid, FleetUnitID commanderfleetunitid, int32_t subordinategroupid);
	void ReleaseOrderSyncPoint(uint32_t syncid);
	void ReleaseOrderSyncPointFromOrder(UniverseID controllableid, size_t idx);
	bool RemoveAllOrders2(UniverseID controllableid, bool onlytrade, bool onlypriority);
	bool RemoveCommander2(UniverseID controllableid);
	void RemoveFleetUnit(FleetUnitID fleetunitid);
	bool RemoveOrder(UniverseID controllableid, size_t idx, bool playercancelled, bool checkonly);
	bool RequestDockAt(UniverseID containerid, bool checkonly);
	const char* RequestDockAtReason(UniverseID containerid, bool checkonly);
	bool RequestShipFromInternalStorage2(UniverseID shipid, bool highpriority, UniverseID refcomponentid);
	void ResetOrderLoop(UniverseID controllableid);
	void SelfDestructComponent(UniverseID componentid);
	void SetAllDronesArmed(UniverseID defensibleid, bool arm);
	void SetDockingBayReservation(UniverseID dockingbayid, double duration);
	void SetFleetManagement(UniverseID controllableid, bool enable);
	void SetFleetUnitCommander(FleetUnitID fleetunitid, UniverseID commanderid, FleetUnitID commanderfleetunitid, int32_t subordinategroupid);
	void SetFleetUnitSubordinateGroupAssignment(FleetUnitID fleetunitid, int group, const char* assignment);
	UIFormationInfo SetFormationShape(UniverseID objectid, const char* formationshape);
	void SetGroupAndAssignment(UniverseID controllableid, int group, const char* assignment);
	void SetGuidance(UniverseID componentid, UIPosRot offset);
	void SetMouseCursorPosition(const int32_t posx, const int32_t posy);
	void SetPlayerCameraCinematicView(UniverseID componentid);
	void SetRelationBoostToFaction(UniverseID componentid, const char* factionid, const char* reasonid, float boostvalue, float decayrate, double decaydelay);
	bool SetSofttarget(UniverseID componentid, const char*const connectionname);
	void SetSubordinateGroupAssignment(UniverseID controllableid, int group, const char* assignment);
	void SetSubordinateGroupAttackOnSight(UniverseID controllableid, int group, bool value);
	void SetSubordinateGroupProtectedLocation(UniverseID controllableid, int group, UniverseID sectorid, UIPosRot offset);
	void SetSubordinateGroupReinforceFleet(UniverseID controllableid, int group, bool value);
	void SetSubordinateGroupRespondToDistressCalls(UniverseID controllableid, int group, bool value);
	void SetSubordinateGroupResupplyAtFleet(UniverseID controllableid, int group, bool value);
	void SetSyncPointAutoRelease(uint32_t syncid, bool all, bool any);
	void SetSyncPointAutoReleaseFromOrder(UniverseID controllableid, size_t orderidx, bool all, bool any);
	void SetTrackedMenuFullscreen(const char* menu, bool fullscreen);
	bool ShouldSubordinateGroupAttackOnSight(UniverseID controllableid, int group);
	bool ShouldSubordinateGroupReinforceFleet(UniverseID controllableid, int group);
	bool ShouldSubordinateGroupRespondToDistressCalls(UniverseID controllableid, int group);
	bool ShouldSubordinateGroupResupplyAtFleet(UniverseID controllableid, int group);
	void SpawnObjectAtPos(const char* macroname, UniverseID sectorid, UIPosRot offset);
	void StartPlayerActivity(const char* activityid);
	void StopPlayerActivity(const char* activityid);
	bool TakeShipFromInternalStorage(UniverseID shipid, bool highpriority, bool checkonly);
	bool TeleportPlayerTo(UniverseID controllableid, bool allowcontrolling, bool instant, bool force);
]]

local utf8 = require("utf8")

local menu = {
	name = "InteractMenu",
	selectedRows = {},
	topRows = {},
	selectedplayerships = {},
	priorityOrderMode = false,
}

local config = {
	layer = 2,
	width = 260,
	rowHeight = 16,
	entryFontSize = Helper.standardFontSize,
	entryX = 3,
	mouseOutRange = 100,
	border = Helper.frameBorder,
	subsectionDelay = 0.5,

	sections = {
		{ id = "behaviourinspection",	text = "",						skippable = false },
		{ id = "main",					text = "",						isorder = false },
		{ id = "interaction",			text = ReadText(1001, 7865),	isorder = false },
		{ id = "hiringbuilderoption",	text = "",						isorder = false,	subsections = {
			{ id = "hiringbuilder",		text = ReadText(1001, 7873) },
			{ id = "assigningbuilder",	text = ReadText(1001, 11141) },
		}},
		{ id = "trade",					text = ReadText(1001, 7104),	isorder = false },

		-- mycu start: add custom actions group
		{ id = "custom_actions",	text = ReadText(101475, 100),		isorder = false,	subsections = {}},
		-- mycu end: add custom actions group

		{ id = "playersquad_orders",	text = ReadText(1001, 1002),	isorder = false },	-- Broadcast
		{ id = "overrideorderoption",	text = ReadText(1001, 11118),	isorder = false,	subsections = {
			{ id = "overrideorder",		text = ReadText(1001, 11248) },
		}},
		{ id = "main_orders",			text = ReadText(1001, 7802),	isorder = false },
		{ id = "formationshapeoption",	text = "",						isorder = false,	subsections = {
			{ id = "formationshape",	text = ReadText(1001, 7862) },
		}},
		{ id = "main_assignments",		text = ReadText(1001, 7803),	isorder = false },
		{ id = "main_assignments_subsections",	text = ReadText(1001, 7805),	isorder = false,	subsections = {
			{ id = "main_assignments_defence",				text = ReadText(20208, 40304),	helpOverlayID = "interactmenu_change_assign_defence",				helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "main_assignments_positiondefence",		text = ReadText(20208, 41504),	helpOverlayID = "interactmenu_change_assign_positiondefence",		helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "main_assignments_attack",				text = ReadText(20208, 40904),	helpOverlayID = "interactmenu_change_assign_attack",				helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "main_assignments_interception",			text = ReadText(20208, 41004),	helpOverlayID = "interactmenu_change_assign_interception",			helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "main_assignments_bombardment",			text = ReadText(20208, 41604),	helpOverlayID = "interactmenu_change_assign_bombardment",			helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "main_assignments_follow",				text = ReadText(20208, 41304),	helpOverlayID = "interactmenu_change_assign_follow",				helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "main_assignments_supplyfleet",			text = ReadText(20208, 40704),	helpOverlayID = "interactmenu_change_assign_supplyfleet",			helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "main_assignments_prospect",				text = ReadText(20208, 41704),	helpOverlayID = "interactmenu_change_assign_prospect",				helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "main_assignments_mining",				text = ReadText(20208, 40204),	helpOverlayID = "interactmenu_change_assign_mining",				helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "main_assignments_trade",				text = ReadText(20208, 40104),	helpOverlayID = "interactmenu_change_assign_trade",					helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "main_assignments_tradeforbuildstorage",	text = ReadText(20208, 40804),	helpOverlayID = "interactmenu_change_assign_tradeforbuildstorage",	helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "main_assignments_assist",				text = ReadText(20208, 41204),	helpOverlayID = "interactmenu_change_assign_assist",				helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "main_assignments_salvage",				text = ReadText(20208, 41404),	helpOverlayID = "interactmenu_change_assign_salvage",				helpOverlayText = " ",	helpOverlayHighlightOnly = true },
		}},
		{ id = "order",					text = "",						isorder = nil },
		{ id = "syncpoint",				text = "",						isorder = nil },
		{ id = "intersectordefencegroup",	text = "",					isorder = nil },
		{ id = "guidance",				text = "",						isorder = nil,		isplayerinteraction = true },
		{ id = "player_interaction",	text = ReadText(1001, 7843),	isorder = false,	isplayerinteraction = true },
		{ id = "consumables",			text = ReadText(1001, 7846),	isorder = false,	subsections = {
			{ id = "consumables_civilian",	text = ReadText(1001, 7847) },
			{ id = "consumables_military",	text = ReadText(1001, 7848) },
		}},
		{ id = "venturereport",			text = ReadText(1001, 12110),	isorder = false },
		{ id = "cheats",				text = "Cheats",				isorder = false }, -- (cheat only)
		{ id = "selected_orders_all",	text = ReadText(1001, 7804),	isorder = true,		showloop = true,		allowmultiloop = true },
		{ id = "selected_orders",		text = ReadText(1001, 7804),	isorder = true,		showloop = true },
		{ id = "mining_orders",			text = "",						isorder = true,		showloop = true,		subsections = {
			{ id = "mining",			text = "\27[order_miningplayer] " .. ReadText(1041, 351), helpOverlayID = "interactmenu_mining", helpOverlayText = " ", helpOverlayHighlightOnly = true },
		}},
		{ id = "venturedockoption",		text = "",						isorder = true,		showloop = true,		subsections = {
			{ id = "venturedock",	text = "\27[order_dockandwait] " .. ReadText(1001, 7844) },
		}},
		{ id = "selected_disable",	text = "",	isorder = true,		subsections = {
			{ id = "selected_disable_attack",		text = ReadText(1001, 11128),	orderid = "Attack",		prioritysupported = true },
		}},
		{ id = "trade_orders",			text = ReadText(1001, 7861),	isorder = true,		showloop = true },

		-- mycu start: add custom orders group
		{ id = "custom_orders",	text = ReadText(101475, 101),			isorder = true,	showloop = true, subsections = {}},
		-- mycu end: add custom orders group

		{ id = "selected_assignments_all", text = ReadText(1001, 7886),	isorder = true },
		{ id = "selected_change_assignments",	text = ReadText(1001, 11119),	isorder = true,		subsections = {
			{ id = "selected_change_assignments_defence",				text = ReadText(20208, 40304),	helpOverlayID = "interactmenu_change_assign_defence",				helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_change_assignments_positiondefence",		text = ReadText(20208, 41504),	helpOverlayID = "interactmenu_change_assign_positiondefence",		helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_change_assignments_attack",				text = ReadText(20208, 40904),	helpOverlayID = "interactmenu_change_assign_attack",				helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_change_assignments_interception",			text = ReadText(20208, 41004),	helpOverlayID = "interactmenu_change_assign_interception",			helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_change_assignments_bombardment",			text = ReadText(20208, 41604),	helpOverlayID = "interactmenu_change_assign_bombardment",			helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_change_assignments_follow",				text = ReadText(20208, 41304),	helpOverlayID = "interactmenu_change_assign_follow",				helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_change_assignments_supplyfleet",			text = ReadText(20208, 40704),	helpOverlayID = "interactmenu_change_assign_supplyfleet",			helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_change_assignments_prospect",				text = ReadText(20208, 41704),	helpOverlayID = "interactmenu_change_assign_prospect",				helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_change_assignments_mining",				text = ReadText(20208, 40204),	helpOverlayID = "interactmenu_change_assign_mining",				helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_change_assignments_trade",					text = ReadText(20208, 40104),	helpOverlayID = "interactmenu_change_assign_trade",					helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_change_assignments_tradeforbuildstorage",	text = ReadText(20208, 40804),	helpOverlayID = "interactmenu_change_assign_tradeforbuildstorage",	helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_change_assignments_assist",				text = ReadText(20208, 41204),	helpOverlayID = "interactmenu_change_assign_assist",				helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_change_assignments_salvage",				text = ReadText(20208, 41404),	helpOverlayID = "interactmenu_change_assign_salvage",				helpOverlayText = " ",	helpOverlayHighlightOnly = true },
		}},
		{ id = "selected_assignments",	text = ReadText(1001, 7805),	isorder = true,		subsections = {
			{ id = "selected_assignments_defence",				text = ReadText(20208, 40304),	helpOverlayID = "interactmenu_assign_defence",				helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_assignments_positiondefence",		text = ReadText(20208, 41504),	helpOverlayID = "interactmenu_assign_positiondefence",		helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_assignments_attack",				text = ReadText(20208, 40904),	helpOverlayID = "interactmenu_assign_attack",				helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_assignments_interception",			text = ReadText(20208, 41004),	helpOverlayID = "interactmenu_assign_interception",			helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_assignments_bombardment",			text = ReadText(20208, 41604),	helpOverlayID = "interactmenu_assign_bombardment",			helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_assignments_follow",				text = ReadText(20208, 41304),	helpOverlayID = "interactmenu_assign_follow",				helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_assignments_supplyfleet",			text = ReadText(20208, 40704),	helpOverlayID = "interactmenu_assign_supplyfleet",			helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_assignments_prospect",				text = ReadText(20208, 41704),	helpOverlayID = "interactmenu_assign_prospect",				helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_assignments_mining",				text = ReadText(20208, 40204),	helpOverlayID = "interactmenu_assign_mining",				helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_assignments_trade",				text = ReadText(20208, 40104),	helpOverlayID = "interactmenu_assign_trade",				helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_assignments_tradeforbuildstorage",	text = ReadText(20208, 40804),	helpOverlayID = "interactmenu_assign_tradeforbuildstorage",	helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_assignments_assist",				text = ReadText(20208, 41204),	helpOverlayID = "interactmenu_assign_assist",				helpOverlayText = " ",	helpOverlayHighlightOnly = true },
			{ id = "selected_assignments_salvage",				text = ReadText(20208, 41404),	helpOverlayID = "interactmenu_assign_salvage",				helpOverlayText = " ",	helpOverlayHighlightOnly = true },
		}},
		{ id = "selected_consumables",	text = ReadText(1001, 7849),	isorder = true,		subsections = {
			{ id = "selected_consumables_civilian",	text = "\27[order_deployobjectatposition] " .. ReadText(1001, 7847),		prioritysupported = true },
			{ id = "selected_consumables_military",	text = "\27[order_deployobjectatposition] " .. ReadText(1001, 7848),		prioritysupported = true },
		}},
		{ id = "shipconsole",			text = "",						isorder = false },
	},

	assignments = {
		["defence"]					= { name = ReadText(20208, 40304) },
		["positiondefence"]			= { name = ReadText(20208, 41504) },
		["attack"]					= { name = ReadText(20208, 40904) },
		["interception"]			= { name = ReadText(20208, 41004) },
		["bombardment"]				= { name = ReadText(20208, 41604) },
		["follow"]					= { name = ReadText(20208, 41304) },
		["supplyfleet"]				= { name = ReadText(20208, 40704) },
		["mining"]					= { name = ReadText(20208, 40204) },
		["trade"]					= { name = ReadText(20208, 40104) },
		["tradeforbuildstorage"]	= { name = ReadText(20208, 40804) },
		["assist"]					= { name = ReadText(20208, 41204) },
		["salvage"]					= { name = ReadText(20208, 41404) },
		["prospect"]				= { name = ReadText(20208, 41704) },
	},

	buildStationModeAllowedActions = {
		["configurestation"] = true,
		["removebuildstorage"] = true,
	}
}

-- kuertee start:
menu.uix_callbacks = {}
function menu.uix_getConfig() return config end
-- kuertee end

local function init()
	Menus = Menus or { }
	table.insert(Menus, menu)
	if Helper then
		Helper.registerMenu(menu)
	end

	RegisterEvent("hideInteractMenu", function () menu.onCloseElement("auto") end)

	-- kuertee start:
	menu.init_kuertee()
	-- kuertee end
end

-- kuertee start:
function menu.init_kuertee ()
	RegisterEvent ("Interact_Menu_API.Add_Custom_Actions_Group_Id", menu.Add_Custom_Actions_Group_Id)
	RegisterEvent ("Interact_Menu_API.Add_Custom_Actions_Group_Text", menu.Add_Custom_Actions_Group_Text)

	-- chemodun start: menu subsection stack
	RegisterEvent ("Interact_Menu_API.Add_Custom_Actions_SubGroup_Id_to_Group_Id", menu.Add_Custom_Actions_SubGroup_Id_to_Group_Id)
	RegisterEvent ("Interact_Menu_API.Add_Custom_Actions_SubGroup_Text", menu.Add_Custom_Actions_SubGroup_Text)
	RegisterEvent ("Interact_Menu_API.Convert_Custom_Actions_Group_Id_To_Root", menu.Convert_Custom_Actions_Group_Id_To_Root)
	RegisterEvent ("Interact_Menu_API.Existence_Query", menu.Existence_Query)
	-- chemodun end: menu subsection stack

end
-- kuertee end

function menu.cleanup()
	menu.mode = nil
	menu.interactMenuID = nil
	menu.componentSlot = nil
	menu.connection = nil
	menu.componentOrder = nil
	menu.syncpoint = nil
	menu.syncpointorder = nil
	menu.intersectordefencegroup = nil
	menu.mission = nil
	menu.componentMissions = nil
	menu.missionoffer = nil
	menu.construction = nil
	menu.fleetunit = nil
	menu.replacingcontrollable = nil
	menu.selectedfleetunit = nil
	menu.selectedreplacingcontrollable = nil
	menu.subordinategroup = nil
	menu.selectedplayerships = {}
	menu.selectedotherobjects = {}
	menu.selectedplayerdeployables = {}
	menu.playerSquad = {}
	menu.removedOccupiedPlayerShip = nil
	menu.showPlayerInteractions = nil
	menu.offsetcomponent = nil
	menu.offset = nil
	menu.mouseX = nil
	menu.mouseY = nil
	menu.dockingbayReserveTime = nil
	menu.isdockedship = nil
	menu.shipswithcurrentcommander = {}
	menu.groupShips = {}

	menu.subsection = nil

	-- chemodun start: menu subsection stack
	menu.subsectionStack = {}
	-- chemodun end: menu subsection stack

	menu.pendingSubSection = nil
	menu.possibleorders = {}
	menu.numdockingpossible = nil
	menu.numremovableorders = nil
	menu.numwaitingforsignal = nil
	menu.numdockingatplayerpossible = nil
	menu.numshipswithcommander = nil
	menu.actions = {}
	menu.holomapcolor = {}
	menu.texts = {}
	menu.colors = {}

	menu.contentTable = nil
	menu.currentOverTable = nil
	menu.selectedRows = {}
	menu.topRows = {}
	menu.mouseOutBox = {}
	menu.wasMonitorAdjusted = {}
	menu.forceSubSectionToLeft = nil

	menu.priorityOrderMode = false
	menu.clearOtherOrders = menu.clearOrderQueueByDefault

	UnregisterAddonBindings("ego_interactmenu")
	Helper.removeAllKeyBindings(menu)

	Helper.ffiClearNewHelper()

	-- kurtee start: multi-rename
	menu.uix_multiRename_removedActionTarget = nil
	-- kurtee end: multi-rename

	-- kuertee start: override subsection table
	menu.uix_overrideSubSectionTableScript = nil
	-- kuertee end: override subsection table

	-- kuertee start: callback
	if menu.uix_callbacks["cleanup"] then
		for uix_id, uix_callback in pairs (menu.uix_callbacks["cleanup"]) do
			uix_callback()
		end
	end
	-- kuertee end: callback
end

-- perform helpers

function menu.orderAssignCommander(component, commander, assignment, group, informfleetmanager)
	if (not C.IsOrderSelectableFor("AssignCommander", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	local orderindex = C.CreateOrder(component, "AssignCommander", false)
	if orderindex > 0 then
		-- commander
		SetOrderParam(component, orderindex, 1, nil, ConvertStringToLuaID(tostring(commander)))
		-- assignment
		SetOrderParam(component, orderindex, 2, nil, assignment)
		-- subordinategroup
		SetOrderParam(component, orderindex, 3, nil, group)
		-- setgroupassignment
		SetOrderParam(component, orderindex, 4, nil, true)
		-- cancelorders
		SetOrderParam(component, orderindex, 5, nil, true)
		-- response
		SetOrderParam(component, orderindex, 6, nil, true)
		-- informfleetmanager
		if informfleetmanager == nil then
			informfleetmanager = true
		end
		SetOrderParam(component, orderindex, 8, nil, informfleetmanager)

		C.EnableOrder(component, orderindex)
		if orderindex ~= 1 then
			C.AdjustOrder(component, orderindex, 1, true, false, false)
		end
	end
end

function menu.orderAttack(component, target, clear, immediate)
	if (not C.IsOrderSelectableFor("Attack", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	local params = {
		primarytarget = ConvertStringToLuaID(tostring(target)),
	}
	CreateOrder(component, "Attack", params, false, immediate, menu.priorityOrderMode, nil, nil, nil, true)
end

function menu.orderAttackInRange(component, sector, offset, clear)
	if (not C.IsOrderSelectableFor("AttackInRange", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	local params = {
		destination = { ConvertStringToLuaID(tostring(sector)), {offset.x, offset.y, offset.z} },
	}
	CreateOrder(component, "AttackInRange", params, false, false, menu.priorityOrderMode, nil, nil, nil, true)
end

function menu.orderAttackSurfaceElements(component, target, targetclasses, clear)
	if (not C.IsOrderSelectableFor("Attack", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	local params = {
		primarytarget = ConvertStringToLuaID(tostring(target)),
		disable = true,
		disablehullpercentagethreshold = 100,
		behaviortargetclasses = targetclasses,
	}
	CreateOrder(component, "Attack", params, false, immediate, menu.priorityOrderMode, nil, nil, nil, true)
end

function menu.orderCollect(component, drop, sector, offset, clear)
	if (not C.IsOrderSelectableFor("Collect", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	local params = {
		targetlist = { ConvertStringToLuaID(tostring(drop)) },
	}
	CreateOrder(component, "Collect", params, false, false, menu.priorityOrderMode, nil, nil, nil, true)
end

function menu.orderCollectDeployable(component, deployable, sector, offset, clear)
	if (not C.IsOrderSelectableFor("CollectDeployables", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	local params = {
		targetlist = { ConvertStringToLuaID(tostring(deployable)) },
	}
	CreateOrder(component, "CollectDeployables", params, false, false, menu.priorityOrderMode, nil, nil, nil, true)
end

function menu.orderCollectLockbox(component, lockbox, clear)
	if (not C.IsOrderSelectableFor("CollectLockbox", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	local params = {
		target = ConvertStringToLuaID(tostring(lockbox)),
	}
	CreateOrder(component, "CollectLockbox", params, false, false, menu.priorityOrderMode, nil, nil, nil, true)
end

function menu.orderCollectRadius(component, sector, offset, clear)
	if (not C.IsOrderSelectableFor("CollectDropsInRadius", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	local params = {
		destination = { ConvertStringToLuaID(tostring(sector)), {offset.x, offset.y, offset.z} },
	}
	CreateOrder(component, "CollectDropsInRadius", params, false, false, menu.priorityOrderMode, nil, nil, nil, true)
end

function menu.orderDeployAtPosition(component, sector, offset, macro, amount, clear)
	if (not C.IsOrderSelectableFor("DeployObjectAtPosition", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	local params = {
		destination = { ConvertStringToLuaID(tostring(sector)), {offset.x, offset.y, offset.z} },
		objectstodeploy = macro,
		amountstodeploy = amount,
	}
	CreateOrder(component, "DeployObjectAtPosition", params, false, false, menu.priorityOrderMode, nil, nil, nil, true)
end

function menu.orderDeployToStation(component, station, clear, isplayerowned)
	if (not C.IsOrderSelectableFor("DeployToStation", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear or (isplayerowned and menu.clearOtherOrders) then
		C.RemoveAllOrders2(component, false, isplayerowned and menu.clearOtherOrders and menu.priorityOrderMode)
	end

	local params = {
		station = ConvertStringToLuaID(tostring(station)),
	}
	CreateOrder(component, "DeployToStation", params, false, false, isplayerowned and menu.priorityOrderMode)
end

function menu.orderDepositInventoryAtHQ(component, clear)
	if (not C.IsOrderSelectableFor("DepositInventory", component)) or (not GetComponentData(ConvertStringTo64Bit(tostring(component)), "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	local params = {}
	CreateOrder(ConvertStringToLuaID(tostring(component)), "DepositInventory", params, false, false, menu.priorityOrderMode)
end

function menu.orderDock(component, target, clear, ventureplatform, showroom)
	if (not C.IsOrderSelectableFor("DockAndWait", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	local params = {
		destination = ConvertStringToLuaID(tostring(target)),
	}
	if ventureplatform then
		params.ventureplatform = ConvertStringToLuaID(tostring(ventureplatform))
	end
	if showroom then
		params.showroom = true
	end
	CreateOrder(component, "DockAndWait", params, false, false, menu.priorityOrderMode)
end

function menu.orderExplore(component, sectororgate, sector, offset, clear)
	if (not C.IsOrderSelectableFor("Explore", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	local params = {
		targetspace = ConvertStringToLuaID(tostring(sectororgate)),
	}
	if C.IsComponentClass(sectororgate, "sector") or (C.IsComponentClass(sectororgate, "gate") and (not GetComponentData(ConvertStringTo64Bit(tostring(menu.componentSlot.component)), "isactive"))) then
		params.destination = { ConvertStringToLuaID(tostring(sector)), {offset.x, offset.y, offset.z} }
	end
	CreateOrder(component, "Explore", params, false, false, menu.priorityOrderMode, nil, nil, nil, true)
end

function menu.orderExploreUpdate(component, sectororgate, sector, offset, clear)
	if (not C.IsOrderSelectableFor("ExploreUpdate", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	local params = {
		targetspace = ConvertStringToLuaID(tostring(sectororgate)),
	}
	if C.IsComponentClass(sectororgate, "sector") or (C.IsComponentClass(sectororgate, "gate") and (not GetComponentData(ConvertStringTo64Bit(tostring(menu.componentSlot.component)), "isactive"))) then
		params.destination = { ConvertStringToLuaID(tostring(sector)), {offset.x, offset.y, offset.z} }
	end
	CreateOrder(component, "ExploreUpdate", params, false, false, menu.priorityOrderMode, nil, nil, nil, true)
end

function menu.orderFollow(component, targetobject, clear)
	if (not C.IsOrderSelectableFor("Follow", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	local params = {
		target = ConvertStringToLuaID(tostring(targetobject)),
	}
	CreateOrder(component, "Follow", params, false, false, menu.priorityOrderMode)
end

function menu.orderGetSupplies(component, clear)
	if (not C.IsOrderSelectableFor("GetSupplies", component)) or (not GetComponentData(ConvertStringTo64Bit(tostring(component)), "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	local params = {}
	CreateOrder(ConvertStringToLuaID(tostring(component)), "GetSupplies", params, false, false, menu.priorityOrderMode)
end

function menu.orderMining(component, ware, sector, offset, clear)
	if (not C.IsOrderSelectableFor("MiningPlayer", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	if GetWareCapacity(component, ware, true) > 0 then
		local params = {
			destination = { ConvertStringToLuaID(tostring(sector)), {offset.x, offset.y,offset.z} },
			ware = ware,
		}
		CreateOrder(component, "MiningPlayer", params, false, false, menu.priorityOrderMode)
	end
end

function menu.orderMoveWait(component, sector, offset, targetobject, playerprecise, clear)
	if (not C.IsOrderSelectableFor("MoveWait", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	if not C.IsComponentClass(targetobject, "sector") then
		local params = {
			destination = ConvertStringToLuaID(tostring(targetobject)),
		}
		CreateOrder(component, "MoveToObject", params, false, false, menu.priorityOrderMode, nil, nil, nil, true)
	else
		local params = {
			destination = { ConvertStringToLuaID(tostring(sector)), { offset.x, offset.y, offset.z } },
		}
		CreateOrder(component, "MoveWait", params, false, false, menu.priorityOrderMode, nil, nil, nil, true)
	end
end

function menu.orderPlayerDockToTrade(component, target, clear)
	if (not C.IsOrderSelectableFor("Player_DockToTrade", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	local params = {
		destination = ConvertStringToLuaID(tostring(target)),
	}
	CreateOrder(component, "Player_DockToTrade", params, false, false, menu.priorityOrderMode)
end

function menu.orderProtect(component, target, clear)
	if (not C.IsOrderSelectableFor("ProtectStation", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	local params = {
		station = ConvertStringToLuaID(tostring(target)),
	}
	CreateOrder(component, "ProtectStation", params, false, false, menu.priorityOrderMode)
end

function menu.orderRemove(ship, removedefaultorder, removeassignment, removedockorder)
	local numorders = C.GetNumOrders(ship)
	local currentorders = ffi.new("Order[?]", numorders)
	numorders = C.GetOrders(currentorders, numorders, ship)
	local assigncommanderfound = false
	for i = numorders, 1, -1 do
		local isdocked, isdocking = GetComponentData(ConvertStringTo64Bit(tostring(ship)), "isdocked", "isdocking")
		local orderdef = ffi.string(currentorders[i - 1].orderdef)
		if (i == 1) and ((orderdef == "DockAndWait") and (isdocked or isdocking)) and (not removedockorder) then
			-- do nothing - removing the dock order would create an undock order ... rather have the ship stay put [Nick]
		elseif (not removeassignment) and (not assigncommanderfound) and (orderdef == "AssignCommander") then
			-- keep the last assign commander order unless we are removing assignments
			assigncommanderfound = true
		else
			C.RemoveOrder(ship, i, false, false)
		end
	end
	if removedefaultorder then
		C.ResetOrderLoop(ship)
		local currentdefaultorder = ffi.new("Order")
		if C.GetDefaultOrder(currentdefaultorder, ship) then
			if (ffi.string(currentdefaultorder.orderdef) ~= "Wait") and (ffi.string(currentdefaultorder.orderdef) ~= "DockAndWait") then
				C.CreateOrder(ship, "Wait", true)
				C.EnablePlannedDefaultOrder(ship, false)
			end
		end
	end
	if removeassignment then
		C.RemoveCommander2(ship)
		C.CreateOrder(ship, "Wait", true)
		C.EnablePlannedDefaultOrder(ship, false)
	end
end

function menu.orderRescueInRange(component, sector, offset, clear)
	if (not C.IsOrderSelectableFor("RescueInRange", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	local params = {
		destination = { ConvertStringToLuaID(tostring(sector)), {offset.x, offset.y, offset.z} },
	}
	CreateOrder(component, "RescueInRange", params, false, false, menu.priorityOrderMode, nil, nil, nil, true)
end

function menu.orderRescueShip(component, targetobject, clear)
	if (not C.IsOrderSelectableFor("RescueShip", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	local params = {
		target = ConvertStringToLuaID(tostring(targetobject)),
	}
	CreateOrder(component, "RescueShip", params, false, false, menu.priorityOrderMode, nil, nil, nil, true)
end

function menu.orderSalvageCollect(component, target, clear)
	if (not C.IsOrderSelectableFor("SalvageCollect", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	local params = {
		target = ConvertStringToLuaID(tostring(target)),
	}
	CreateOrder(component, "SalvageCollect", params, false, false, menu.priorityOrderMode, nil, nil, nil, true)
end

function menu.orderSalvageCrush(component, target, clear)
	if (not C.IsOrderSelectableFor("SalvageCrush", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	local params = {
		target = ConvertStringToLuaID(tostring(target)),
	}
	CreateOrder(component, "SalvageCrush", params, false, false, menu.priorityOrderMode, nil, nil, nil, true)
end

function menu.orderSalvageDeliver(component, target, tradeoffer, amount, clear)
	if (not C.IsOrderSelectableFor("SalvageDeliver", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear then
		C.RemoveAllOrders(component)
	end
	AddTradeToShipQueue(tradeoffer, ConvertStringTo64Bit(tostring(component)), amount, false, true)
end

function menu.orderSalvageDeliver_NoTrade(component, target, clear)
	if (not C.IsOrderSelectableFor("SalvageDeliver_NoTrade", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear then
		C.RemoveAllOrders(component)
	end
	local orderidx = C.CreateOrder(component, "SalvageDeliver_NoTrade", false)
	if orderidx > 0 then
		SetOrderParam(component, orderidx, 1, nil, ConvertStringToLuaID(tostring(target)))
		C.EnableOrder(component, orderidx)
	end

	return orderidx
end

function menu.orderSalvageInRadius(component, sector, offset, clear)
	if (not C.IsOrderSelectableFor("SalvageInRadius", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	local params = {
		destination = { ConvertStringToLuaID(tostring(sector)), {offset.x, offset.y, offset.z} },
	}
	CreateOrder(component, "SalvageInRadius", params, false, false, menu.priorityOrderMode, nil, nil, nil, true)
end

function menu.orderStopAndHoldFire(component, clear, immediate)
	if (not C.IsOrderSelectableFor("Wait", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear then
		C.RemoveAllOrders(component)
	end

	-- ship will stop and hold fire.
	-- params: 1: timeout, 2: allowdocked, 3: holdfire, 4: debugchance
	local orderidx = C.CreateOrder3(component, "Wait", false, immediate, immediate)
	if orderidx > 0 then
		SetOrderParam(component, orderidx, 1, nil, clear and 0 or 3600)
		SetOrderParam(component, orderidx, 3, nil, true)
		C.EnableOrder(component, orderidx)
		if immediate then
			menu.setOrderImmediate(component, orderidx)
		end
	end

	return orderidx
end

function menu.orderTacticalAttack(component, target, clear, immediate)
	if (not C.IsOrderSelectableFor("TacticalOrder", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear or menu.clearOtherOrders then
		C.RemoveAllOrders2(component, false, menu.clearOtherOrders and menu.priorityOrderMode)
	end

	local params = {
		selectedtarget = ConvertStringToLuaID(tostring(target)),
	}
	CreateOrder(component, "TacticalOrder", params, false, immediate, menu.priorityOrderMode, nil, nil, nil, true)
end

function menu.orderWithdrawAndHold(component, clear, immediate)
	if (not C.IsOrderSelectableFor("MoveWait", component)) or (not GetComponentData(component, "assignedpilot")) then
		return
	end

	if clear then
		C.RemoveAllOrders(component)
	end

	local pos = ffi.new("UIPosRot")
	pos = C.GetObjectPositionInSector(component)
	local sectorid = GetComponentData(component, "sectorid")
	if sectorid then
		sectorid = ConvertIDTo64Bit(sectorid)
	end

	-- ship will hold fire and withdraw from combat, then hold position.
	-- params: 1: destination, 2: timeout, 3: withdraw, 4: debugchance
	local orderidx = C.CreateOrder3(component, "MoveWait", false, immediate, immediate)
	if orderidx > 0 then
		-- HACK: MoveWait requires a destination but does not use it when $withdraw is true
		SetOrderParam(component, orderidx, 1, nil, { ConvertStringToLuaID(tostring(sectorid)), {pos.x, pos.y, pos.z} })
		SetOrderParam(component, orderidx, 2, nil, clear and 0 or 3600)
		SetOrderParam(component, orderidx, 3, nil, true)
		C.EnableOrder(component, orderidx)
		if immediate then
			menu.setOrderImmediate(component, orderidx)
		end
	end

	return orderidx
end

function menu.orderWithdrawFromCombat(component, clear, immediate, attacker)
	local convertedComponent = ConvertStringTo64Bit(tostring(component))
	if (not C.IsOrderSelectableFor("Flee", convertedComponent)) or (not GetComponentData(convertedComponent, "assignedpilot")) then
		return
	end

	if clear then
		C.RemoveAllOrders(convertedComponent)
	end

	-- ship will hold fire and withdraw from combat.
	-- params: 1: method ('boost','maneuver','highway','dock'), 2: return, 3: donotdrop, 4: deploydistraction, 5: holdfire, 6: attacker, 7: maxboostdistance, 8: maxboostduration, 9: log, 10: debugchance
	local orderidx = C.CreateOrder3(convertedComponent, "Flee", false, immediate, immediate)
	if orderidx > 0 then
		SetOrderParam(convertedComponent, orderidx, 1, nil, 'boost')
		SetOrderParam(convertedComponent, orderidx, 3, nil, true)
		SetOrderParam(convertedComponent, orderidx, 4, nil, true)
		if attacker then
			SetOrderParam(convertedComponent, orderidx, 6, nil, ConvertStringToLuaID(tostring(attacker)))
		end
		C.EnableOrder(convertedComponent, orderidx)
		if immediate then
			menu.setOrderImmediate(convertedComponent, orderidx)
		end
	end

	return orderidx
end

-- other helpers

function menu.plotCourse(object, offset)
	local convertedObject = ConvertStringToLuaID(tostring(object))
	if (object == C.GetPlayerControlledShipID()) then
		return -- no plot course to playership or when menu.mode is set
	end

	if IsSameComponent(GetActiveGuidanceMissionComponent(), convertedObject) then
		C.EndGuidance()
	else
		if offset == nil then
			offset = ffi.new("UIPosRot", 0)
		elseif C.IsComponentClass(object, "sector") then
			object = C.GetZoneAt(object, offset)
		end
		C.SetGuidance(object, offset)
	end
end

function menu.canCollectCrates(haspilot)
	local iscapship = false
	local hascollector = false
	if haspilot then
		for _, ship in ipairs(menu.selectedplayerships) do
			iscapship = C.IsComponentClass(ship, "ship_l") or C.IsComponentClass(ship, "ship_xl")
			if iscapship then
				hascollector = (C.GetNumStoredUnits(ship, "transport", false) > 0)
			end

			if not iscapship or hascollector then
				break
			end
		end
	end

	local active = haspilot and (not iscapship or hascollector)
	local reason = ""
	if iscapship and not hascollector then
		reason = ReadText(1026, 20014)
	elseif not haspilot then
		reason = ReadText(1026, 7830)
	end
	--print("menu.canCollectCrates. active: " .. tostring(active) .. ", mouseovertext: " .. tostring(reason))
	return active, reason
end

function menu.canSalvage(haspilot)
	local istug = false
	local hasbuilder = false
	if haspilot then
		for _, ship in ipairs(menu.selectedplayerships) do
			istug = (GetComponentData(ship, "shiptype") == "tug")
			if not istug then
				hasbuilder = (C.GetNumStoredUnits(ship, "build", false) > 0)
			end

			if istug or hasbuilder then
				break
			end
		end
	end

	local active = haspilot and (istug or hasbuilder)
	local reason = ""
	if not istug and not hasbuilder then
		reason = ReadText(1026, 20029)
	elseif not haspilot then
		reason = ReadText(1026, 7830)
	end
	--print("menu.canSalvage. active: " .. tostring(active) .. ", mouseovertext: " .. tostring(reason))
	return active, reason
end

function menu.getCanCancelConstructionCount()
	local count = 0
	for _, id in ipairs(menu.construction.ids) do
		if C.CanCancelConstruction(menu.componentSlot.component, id) then
			count = count + 1
		end
	end
	return count
end

function menu.conditionMoveWait()
	return #menu.selectedplayerships > 0 and menu.possibleorders["MoveWait"], true
end

function menu.conditionAttackSurfaceElements(targetclass)
	if (#menu.selectedplayerships > 0) and menu.possibleorders["Attack"] and (not menu.data.isplayerownedtarget) then
		if targetclass == "engine" then
			return C.IsComponentClass(menu.componentSlot.component, "ship_l") or C.IsComponentClass(menu.componentSlot.component, "ship_xl"), true
		else
			return C.IsComponentClass(menu.componentSlot.component, "ship_l") or C.IsComponentClass(menu.componentSlot.component, "ship_xl") or C.IsComponentClass(menu.componentSlot.component, "station"), true
		end
	end
	return false, false
end

function menu.conditionAttack()
	return (#menu.selectedplayerships > 0) and menu.possibleorders["Attack"] and (not menu.data.isplayerownedtarget) and C.IsComponentClass(menu.componentSlot.component, "destructible"), true
end

function menu.conditionAttackInRange()
	if menu.offsetcomponent and (menu.offsetcomponent ~= 0) then
		return (#menu.selectedplayerships > 0) and menu.possibleorders["AttackInRange"], true
	end
	return false, false
end

function menu.conditionCollect()
	if #menu.selectedplayerships > 0 and menu.possibleorders["Collect"] and menu.componentSlot.component and C.IsComponentClass(menu.componentSlot.component, "drop") then
		local active, mouseovertext = menu.canCollectCrates(menu.hasPlayerShipPilot)
		return true, active, mouseovertext
	end
	return false, false
end

function menu.conditionCollectDeployable()
	if (#menu.selectedplayerships > 0) and menu.data.isplayerownedtarget and menu.possibleorders["CollectDeployables"] and menu.componentSlot.component and GetComponentData(menu.data.convertedComponent, "isdeployable") then
		local active, mouseovertext = menu.canCollectCrates(menu.hasPlayerShipPilot)
		return true, active, mouseovertext
	end
	return false, false
end

function menu.conditionCollectLockbox()
	if #menu.selectedplayerships > 0 and menu.possibleorders["CollectLockbox"] and menu.componentSlot.component and C.IsComponentClass(menu.componentSlot.component, "lockbox") then
		-- these variables are used to determine if the button should be active and must be initialized to false because the button activates if nil.
		local isnotcapship = false
		local hasactiveguns = false
		local hasinactiveguns = false
		for _, ship in ipairs(menu.selectedplayerships) do
			-- we need to make sure that at least one ship in the selection has all of the requirements. selection will be further filtered down when the orders on the individual ships start.
			isnotcapship = not C.IsComponentClass(ship, "ship_l") and not C.IsComponentClass(ship, "ship_xl")

			--uint32_t GetDefensibleDPS(DPSData* result, UniverseID defensibleid, bool primary, bool secondary, bool lasers, bool missiles, bool turrets, bool includeheat, bool includeinactive);
			local activedpstable = ffi.new("DPSData[?]", 6)
			local numtotalquadrants = C.GetDefensibleDPS(activedpstable, ship, true, true, true, false, false, false, false)
			hasactiveguns = activedpstable[0].dps > 0

			local inactivedpstable = ffi.new("DPSData[?]", 6)
			local numtotalquadrants = C.GetDefensibleDPS(inactivedpstable, ship, true, true, true, false, false, false, true)
			hasinactiveguns = inactivedpstable[0].dps > 0

			if isnotcapship and hasactiveguns then
				break
			end
		end

		local active = isnotcapship and hasactiveguns and menu.hasPlayerShipPilot
		local mouseovertext
		if not isnotcapship then
			mouseovertext = ReadText(1026, 20039)
		elseif not menu.hasPlayerShipPilot then
			mouseovertext = ReadText(1026, 7801)
		elseif not hasactiveguns then
			if hasinactiveguns then
				mouseovertext = ReadText(1026, 7847)
			else
				mouseovertext = ReadText(1026, 20040)
			end
		end

		return true, active, mouseovertext
	end
	return false, false
end

function menu.conditionCollectRadius()
	if menu.offsetcomponent and (menu.offsetcomponent ~= 0) then
		if #menu.selectedplayerships > 0 and menu.possibleorders["CollectDropsInRadius"] then
			local active, mouseovertext = menu.canCollectCrates(menu.hasPlayerShipPilot)
			return true, active, mouseovertext
		end
	end
	return false, false
end

function menu.conditionDeployAtPosition(macro)
	if menu.offsetcomponent and (menu.offsetcomponent ~= 0) then
		if (#menu.selectedplayerships == 1) and menu.possibleorders["DeployObjectAtPosition"] and (menu.numorderloops == 0) then
			local active = true
			if macro then
				local ammocount = C.GetAmmoCount(menu.selectedplayerships[1], macro)
				local virtualuseddeployables = menu.getDeployAtOrderQueueAmounts(menu.selectedplayerships[1])
				local orderqueueamount = 0
				if virtualuseddeployables[macro] then
					if menu.lastorder.ispriority then
						orderqueueamount = virtualuseddeployables[macro].priority or 0
					else
						orderqueueamount = virtualuseddeployables[macro].all
					end
				end
				active = (ammocount - orderqueueamount) > 0
			end
			return true, active
		end
	end
	return false, false
end

function menu.conditionExplore()
	if (#menu.selectedplayerships > 0) and menu.possibleorders["Explore"] and menu.componentSlot.component then
		return C.IsComponentClass(menu.componentSlot.component, "sector") or C.IsComponentClass(menu.componentSlot.component, "highwayentrygate") or C.IsComponentClass(menu.componentSlot.component, "highway") or (C.IsComponentClass(menu.componentSlot.component, "gate") and GetComponentData(ConvertStringTo64Bit(tostring(menu.componentSlot.component)), "isactive")), true
	end
	return false, false
end

function menu.conditionExploreUpdate()
	if (#menu.selectedplayerships > 0) and menu.possibleorders["ExploreUpdate"] and menu.componentSlot.component then
		return C.IsComponentClass(menu.componentSlot.component, "sector") or C.IsComponentClass(menu.componentSlot.component, "highwayentrygate") or C.IsComponentClass(menu.componentSlot.component, "highway") or (C.IsComponentClass(menu.componentSlot.component, "gate") and GetComponentData(ConvertStringTo64Bit(tostring(menu.componentSlot.component)), "isactive")), true
	end
	return false, false
end

function menu.conditionRescueInRange()
	if menu.offsetcomponent and (menu.offsetcomponent ~= 0) then
		if (#menu.selectedplayerships > 0) and menu.possibleorders["RescueInRange"] then
			local active = (C.GetFreePeopleCapacity(menu.selectedplayerships[1]) > 0)
			local mouseovertext = active and "" or ReadText(1026, 7864)
			return true, active, mouseovertext
		end
	end
	return false, false
end

function menu.conditionRescueShip()
	if #menu.selectedplayerships > 0 and menu.possibleorders["RescueShip"] and GetComponentData(menu.data.convertedComponent, "isreallyplayerowned") then
		local active = (C.GetFreePeopleCapacity(menu.selectedplayerships[1]) > 0)
		local mouseovertext = active and "" or ReadText(1026, 7864)
		return true, active, mouseovertext
	end
	return false, false
end

function menu.conditionSalvageCollect()
	return (#menu.selectedplayerships > 0) and menu.possibleorders["SalvageCollect"] and C.CanBeTowed(menu.componentSlot.component), true
end

function menu.conditionSalvageCrush()
	return (#menu.selectedplayerships > 0) and menu.possibleorders["SalvageCrush"] and C.CanBeDismantled(menu.componentSlot.component), true
end

function menu.conditionSalvageInRadius()
	if menu.offsetcomponent and (menu.offsetcomponent ~= 0) then
		if (#menu.selectedplayerships > 0) and menu.possibleorders["SalvageInRadius"] then
			local active, mouseovertext = menu.canSalvage(menu.hasPlayerShipPilot)
			return true, active, mouseovertext
		end
	end
	return false, false
end

function menu.conditionTacticalAttack()
	if (#menu.selectedplayerships > 0) and menu.possibleorders["TacticalOrder"] and (not menu.data.isplayerownedtarget) and C.IsComponentClass(menu.componentSlot.component, "destructible") then
		local fleetcommanders = {}
		for _, ship in ipairs(menu.selectedplayerships) do
			local commander = ConvertIDTo64Bit(GetCommander(ship))
			local subordinates = GetSubordinates(ship)
			if (not commander) and (#subordinates > 0) then
				table.insert(fleetcommanders, ship)
			end
		end
		if #fleetcommanders > 0 then
			return true, true, nil, fleetcommanders
		end
	end
end


-- widget scripts

function menu.buttonActivateDeployables(isactive)
	for _, deployable in ipairs(menu.selectedplayerdeployables) do
		if GetComponentData(deployable, "isactive") == isactive then
			C.ActivateObject(deployable, not isactive)
		end
	end
	menu.onCloseElement("close")
end

function menu.buttonSelfDestructDeployables(selecteddeployable)
	if selecteddeployable then
		C.SelfDestructComponent(selecteddeployable)
	else
		for _, deployable in ipairs(menu.selectedplayerdeployables) do
			C.SelfDestructComponent(deployable)
		end
	end
	menu.onCloseElement("close")
end

function menu.buttonArmTurrets(armed)
	if menu.data.isplayerownedtarget and C.IsComponentClass(menu.componentSlot.component, "ship") and (not GetComponentData(ConvertStringTo64Bit(tostring(menu.componentSlot.component)), "isdeployable")) then
		C.SetAllTurretsArmed(menu.componentSlot.component, armed)
	end
	for _, ship in ipairs(menu.selectedplayerships) do
		C.SetAllTurretsArmed(ship, armed)
	end

	menu.onCloseElement("close")
end

function menu.buttonAssignCommander(assignment, group)
	if menu.showPlayerInteractions or ((#menu.selectedplayerships == 0) and (not menu.shown)) then
		local convertedComponent = ConvertStringTo64Bit(tostring(menu.componentSlot.component))

		local playeroccupiedship = C.GetPlayerOccupiedShipID()
		local oldassignment = ffi.string(C.GetSubordinateGroupAssignment(playeroccupiedship, group))
		if assignment == "positiondefence" and oldassignment ~= "positiondefence" then
			Helper.setIntersectorDefence(ConvertStringTo64Bit(tostring(playeroccupiedship)), group)
		end

		C.ResetOrderLoop(menu.componentSlot.component)
		menu.orderAssignCommander(convertedComponent, playeroccupiedship, assignment, group)
	else
		if menu.fleetunit then
			C.SetFleetUnitSubordinateGroupAssignment(menu.fleetunit, group, assignment)

			local replacingcontrollable64
			if menu.replacingcontrollable then
				replacingcontrollable64 = ConvertStringTo64Bit(tostring(menu.replacingcontrollable))

				if assignment == "positiondefence" then
					Helper.setIntersectorDefence(replacingcontrollable64, group)
				end
			end

			for _, ship in ipairs(menu.selectedplayerships) do
				local skip = false
				if not GetComponentData(ship, "assignedpilot") then
					skip = true
				elseif GetComponentData(ship, "primarypurpose") == "mine" then
					if assignment == "tradeforbuildstorage" then
						skip = true
					end
				else
					if assignment == "mining" then
						skip = true
					end
				end
				if not skip then
					C.ResetOrderLoop(ship)
					C.AddFleetUnitSubordinate(menu.fleetunit, ship, 0, group)

					if menu.replacingcontrollable then
						if ship ~= replacingcontrollable64 then
							menu.orderAssignCommander(ship, replacingcontrollable64, assignment, group, false)
						end
					end
				end
			end
		elseif C.IsComponentClass(menu.componentSlot.component, "controllable") then
			local convertedComponent = ConvertStringTo64Bit(tostring(menu.componentSlot.component))

			local oldassignment = ffi.string(C.GetSubordinateGroupAssignment(menu.componentSlot.component, group))
			if assignment == "positiondefence" and oldassignment ~= "positiondefence" then
				Helper.setIntersectorDefence(convertedComponent, group)
			end

			for _, ship in ipairs(menu.selectedplayerships) do
				if (convertedComponent ~= ship) and menu.data.isplayerownedtarget then
					local skip = false
					if not GetComponentData(ship, "assignedpilot") then
						skip = true
					elseif GetComponentData(ship, "primarypurpose") == "mine" then
						if assignment == "tradeforbuildstorage" then
							skip = true
						end
					else
						if assignment == "mining" then
							skip = true
						end
					end
					if not skip then
						C.ResetOrderLoop(ship)
						menu.orderAssignCommander(ship, menu.componentSlot.component, assignment, group)
					end
				end
			end
		end
	end

	if menu.shown then
		menu.onCloseElement("close")
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "refresh")
		menu.cleanup()
	end
end

function menu.clearExtraSubordinates(selectedfleetunit, selectedreplacingcomponent)
	-- find all subordinates of the re-assigned fleetunit
	local subordinates = {}
	local n = C.GetNumAllFleetUnitSubordinates(selectedfleetunit)
	if n > 0 then
		local buf = ffi.new("UniverseID[?]", n)
		n = C.GetAllFleetUnitSubordinates(buf, n, selectedfleetunit)
		for i = 0, n - 1 do
			subordinates[ConvertStringTo64Bit(tostring(buf[i]))] = true
		end
	end

	local newreplacementcomponent
	local oldcommander = GetCommander(selectedreplacingcomponent)
	local oldgroup = GetComponentData(selectedreplacingcomponent, "subordinategroup")
	local oldassignment = ffi.string(C.GetSubordinateGroupAssignment(C.ConvertStringTo64Bit(tostring(oldcommander)), oldgroup))

	-- find all subordinates of selectedreplacingcontrollable that is not a subordinate of the fleet unit
	local commandersubordinates = GetSubordinates(selectedreplacingcomponent)
	for _, commandersubordinate in ipairs(commandersubordinates) do
		local commandersubordinate64 = ConvertStringTo64Bit(tostring(commandersubordinate))
		if not subordinates[commandersubordinate64] then
			if not newreplacementcomponent then
				-- promote the first such subordinate to be the new replacing subordinate
				menu.orderAssignCommander(commandersubordinate64, oldcommander, oldassignment, oldgroup, false)
				newreplacementcomponent = commandersubordinate
			else
				-- assign all other subordinates to the new replacing one
				local currentgroup = GetComponentData(commandersubordinate, "subordinategroup")
				local currentassignment = ffi.string(C.GetSubordinateGroupAssignment(selectedreplacingcomponent, currentgroup))
				menu.orderAssignCommander(commandersubordinate64, newreplacementcomponent, currentassignment, currentgroup)
			end
		end
	end
end

function menu.buttonAssignFleetUnitCommander(assignment, group)
	if menu.fleetunit then
		local unitinfo = C.GetFleetUnitInfo(menu.selectedfleetunit)
		local primarypurpose = GetMacroData(ffi.string(unitinfo.macro), "primarypurpose")

		local skip = false
		if primarypurpose == "mine" then
			if assignment == "tradeforbuildstorage" then
				skip = true
			end
		else
			if assignment == "mining" then
				skip = true
			end
		end
		if not skip then
			C.SetFleetUnitSubordinateGroupAssignment(menu.fleetunit, group, assignment)
			C.SetFleetUnitCommander(menu.selectedfleetunit, 0, menu.fleetunit, group)

			if menu.selectedreplacingcontrollable then
				local replacingComponent = ConvertStringTo64Bit(tostring(menu.selectedreplacingcontrollable))
				menu.clearExtraSubordinates(menu.selectedfleetunit, replacingComponent)

				-- re-assign the selectedreplacingcontrollable with the remaining subordinates to the replacingcomponent of the new commander fleet unit
				if menu.replacingcontrollable then
					local convertedComponent = ConvertStringTo64Bit(tostring(menu.replacingcontrollable))
					menu.orderAssignCommander(replacingComponent, convertedComponent, assignment, group, false)
				end
			end
		end
	else
		local convertedComponent = ConvertStringTo64Bit(tostring(menu.componentSlot.component))

		if C.IsComponentClass(menu.componentSlot.component, "controllable") then
			local oldassignment = ffi.string(C.GetSubordinateGroupAssignment(menu.componentSlot.component, group))
			if assignment == "positiondefence" and oldassignment ~= "positiondefence" then
				Helper.setIntersectorDefence(convertedComponent, group)
			end

			local unitinfo = C.GetFleetUnitInfo(menu.selectedfleetunit)
			local primarypurpose = GetMacroData(ffi.string(unitinfo.macro), "primarypurpose")

			local skip = false
			if primarypurpose == "mine" then
				if assignment == "tradeforbuildstorage" then
					skip = true
				end
			else
				if assignment == "mining" then
					skip = true
				end
			end
			if not skip then
				C.SetSubordinateGroupAssignment(menu.componentSlot.component, group, assignment)
				C.SetFleetUnitCommander(menu.selectedfleetunit, menu.componentSlot.component, 0, group)

				if menu.selectedreplacingcontrollable then
					local replacingComponent = ConvertStringTo64Bit(tostring(menu.selectedreplacingcontrollable))
					menu.clearExtraSubordinates(menu.selectedfleetunit, replacingComponent)

					-- re-assign the selectedreplacingcontrollable with the remaining subordinates to the new commander of the selected fleetunit
					menu.orderAssignCommander(replacingComponent, convertedComponent, assignment, group, false)
				end
			end
		end
	end

	if menu.shown then
		menu.onCloseElement("close")
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "refresh")
		menu.cleanup()
	end
end

function menu.buttonAttack(clear)
	for _, ship in ipairs(menu.selectedplayerships) do
		menu.orderAttack(ship, menu.componentSlot.component, clear, false)
	end

	menu.onCloseElement("close")
end

function menu.buttonAttackInRange()
	for _, ship in ipairs(menu.selectedplayerships) do
		menu.orderAttackInRange(ship, menu.offsetcomponent, menu.offset, clear)
	end

	menu.onCloseElement("close")
end

function menu.buttonAttackMultiple(clear)
	if not menu.shown then
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "attackmultiple", { ConvertStringTo64Bit(tostring(menu.componentSlot.component)), clear, menu.priorityOrderMode, menu.clearOtherOrders })
		menu.cleanup()
	end
end

function menu.buttonAttackSurfaceElements(target, targetclass, clear)
	local targetclasses = {}
	if targetclass == "all" then
		if C.IsComponentClass(menu.componentSlot.component, "station") then
			targetclasses = {"turret", "shieldgenerator"}
		else
			targetclasses = {"engine", "turret", "shieldgenerator"}
		end
	else
		targetclasses = {targetclass}
	end

	for _, ship in ipairs(menu.selectedplayerships) do
		menu.orderAttackSurfaceElements(ship, target, targetclasses, clear)
	end

	if menu.shown then
		menu.onCloseElement("close")
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "refresh")
		menu.cleanup()
	end
end

function menu.buttonBehaviourInspection()
	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		Helper.closeMenuAndOpenNewMenu(menu, "MapMenu", { 0, 0, true, nil, nil, 'behaviourinspection', { ConvertStringTo64Bit(tostring(menu.componentSlot.component)) } }, true)
		menu.cleanup()
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "behaviourinspection", { ConvertStringTo64Bit(tostring(menu.componentSlot.component)) } )
		menu.cleanup()
	end
end

function menu.buttonBoard()
	local selectedplayerships = {table.unpack(menu.selectedplayerships)}
	if menu.removedOccupiedPlayerShip then
		table.insert(selectedplayerships, menu.removedOccupiedPlayerShip)
	end

	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		Helper.closeMenuAndOpenNewMenu(menu, "MapMenu", { 0, 0, true, nil, nil, "boardingcontext", {ConvertStringTo64Bit(tostring(menu.componentSlot.component)), selectedplayerships} }, true)
		menu.cleanup()
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.interactMenuCallbacks.returnToMenu("boardingcontext", { ConvertStringTo64Bit(tostring(menu.componentSlot.component)), selectedplayerships } )
		Helper.resetInteractMenuCallbacks()
		menu.cleanup()
	end
end

function menu.buttonCancelConstruction()
	C.CancelConstruction(menu.componentSlot.component, menu.construction.id)
	if menu.shown then
		menu.onCloseElement("close")
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "refresh")
		menu.cleanup()
	end
end

function menu.buttonCancelAllConstruction()
	for _, id in ipairs(menu.construction.ids) do
		if C.CanCancelConstruction(menu.componentSlot.component, id) then
			C.CancelConstruction(menu.componentSlot.component, id)
		end
	end
	if menu.shown then
		menu.onCloseElement("close")
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "refresh")
		menu.cleanup()
	end
end

function menu.buttonChangeAssignment(assignment, group)
	if menu.fleetunit then
		C.SetFleetUnitSubordinateGroupAssignment(menu.fleetunit, group, assignment)

		local replacingcontrollable64
		if menu.replacingcontrollable then
			replacingcontrollable64 = ConvertStringTo64Bit(tostring(menu.replacingcontrollable))

			if assignment == "positiondefence" then
				Helper.setIntersectorDefence(replacingcontrollable64, group)
			end
		end
		if menu.groupShips and #menu.groupShips > 0 then
			for _, shipentry in ipairs(menu.groupShips) do
				if shipentry.component then
					local shipentry64 = ConvertIDTo64Bit(shipentry.component)
					C.ReassignControllableToFleetUnit(shipentry64, menu.fleetunit, group)

					if menu.replacingcontrollable then
						if shipentry64 ~= replacingcontrollable64 then
							menu.orderAssignCommander(shipentry64, replacingcontrollable64, assignment, group)
						end
					end
				else
					C.SetFleetUnitCommander(shipentry.fleetunit, 0, menu.fleetunit, group)
				end
			end
		end
	else
		if menu.shipswithcurrentcommander and #menu.shipswithcurrentcommander > 0 then
			if assignment == "positiondefence" then
				Helper.setIntersectorDefence(ConvertStringTo64Bit(tostring(menu.componentSlot.component)), group)
			end

			for _, ship in ipairs(menu.shipswithcurrentcommander) do
				menu.orderAssignCommander(ship, menu.componentSlot.component, assignment, group)
			end
		elseif menu.groupShips and #menu.groupShips > 0 then
			if assignment == "positiondefence" then
				Helper.setIntersectorDefence(ConvertStringTo64Bit(tostring(menu.componentSlot.component)), group)
			end

			for _, shipentry in ipairs(menu.groupShips) do
				if shipentry.component then
					menu.orderAssignCommander(ConvertIDTo64Bit(shipentry.component), menu.componentSlot.component, assignment, group)
				else
					C.SetSubordinateGroupAssignment(menu.componentSlot.component, group, assignment)
					C.SetFleetUnitCommander(shipentry.fleetunit, menu.componentSlot.component, 0, group)
				end
			end
		else
			local convertedComponent = ConvertStringTo64Bit(tostring(menu.componentSlot.component))
			local commander = C.GetCommander(menu.componentSlot.component, 0)

			if commander.fleetunitid ~= 0 then
				C.SetFleetUnitSubordinateGroupAssignment(commander.fleetunitid, group, assignment)
				C.ReassignControllableToFleetUnit(menu.componentSlot.component, commander.fleetunitid, group)

				menu.orderAssignCommander(convertedComponent, GetCommander(convertedComponent), assignment, group)
			else
				menu.orderAssignCommander(convertedComponent, commander.controllableid, assignment, group)
			end
		end
	end

	if menu.shown then
		menu.onCloseElement("close")
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "refresh")
		menu.cleanup()
	end
end

function menu.buttonChangeFleetUnitAssignment(assignment, group)
	local commander = C.GetCommander(0, menu.fleetunit)
	if commander.controllableid ~= 0 then
		C.SetSubordinateGroupAssignment(commander.controllableid, group, assignment)
	else
		C.SetFleetUnitSubordinateGroupAssignment(commander.fleetunitid, group, assignment)
	end
	C.SetFleetUnitCommander(menu.fleetunit, commander.controllableid, commander.fleetunitid, group)

	if menu.replacingcontrollable then
		-- check whether the fleet units commander is a component. If not the replacingcontrollable is filling in for another
		if commander.controllableid ~= 0 then
			local convertedComponent = ConvertStringTo64Bit(tostring(menu.replacingcontrollable))
			menu.orderAssignCommander(convertedComponent, GetCommander(convertedComponent), assignment, group)
		end
	end

	if menu.shown then
		menu.onCloseElement("close")
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "refresh")
		menu.cleanup()
	end
end

function menu.buttonChangeLogo()
	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		Helper.closeMenuAndOpenNewMenu(menu, "MapMenu", { 0, 0, true, nil, nil, 'changelogocontext', { ConvertStringTo64Bit(tostring(menu.componentSlot.component)) } }, true)
		menu.cleanup()
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "changelogocontext", { ConvertStringTo64Bit(tostring(menu.componentSlot.component)) } )
		menu.cleanup()
	end
end

function menu.buttonChangeOverrideOrder(idstring, attacker)
	local convertedComponent = ConvertStringTo64Bit(tostring(menu.componentSlot.component))

	-- remove all override orders
	local numorders = C.GetNumOrders(menu.componentSlot.component)
	local currentorders = ffi.new("Order2[?]", numorders)
	numorders = C.GetOrders2(currentorders, numorders, menu.componentSlot.component)
	for i = numorders, 1, -1 do
		if currentorders[i - 1].isoverride then
			C.RemoveOrder(menu.componentSlot.component, i, false, false)
		end
	end

	local orderidx
	if idstring == "Flee" then
		orderidx = C.CreateOrder3(menu.componentSlot.component, "Flee", false, true, true)
		if orderidx > 0 then
			SetOrderParam(convertedComponent, orderidx, 1, nil, 'boost')
			SetOrderParam(convertedComponent, orderidx, 3, nil, true)
			SetOrderParam(convertedComponent, orderidx, 4, nil, true)
			if attacker then
				SetOrderParam(convertedComponent, orderidx, 6, nil, ConvertStringToLuaID(tostring(attacker)))
			end
		end
	elseif idstring == "Attack" then
		orderidx = C.CreateOrder3(menu.componentSlot.component, "Attack", false, true, true)
		if orderidx > 0 then
			if attacker then
				SetOrderParam(convertedComponent, orderidx, 1, nil, ConvertStringToLuaID(tostring(attacker)))
			end
		end
	elseif idstring == "Wait" then
		orderidx = C.CreateOrder3(menu.componentSlot.component, "Wait", false, true, true)
		if orderidx > 0 then
			SetOrderParam(convertedComponent, orderidx, 4, nil, true)
			if attacker then
				SetOrderParam(convertedComponent, orderidx, 5, nil, ConvertStringToLuaID(tostring(attacker)))
			end
		end
	end

	if orderidx > 0 then
		C.EnableOrder(menu.componentSlot.component, orderidx)
		local newidx = 1
		if not C.AdjustOrder(menu.componentSlot.component, orderidx, newidx, true, false, true) then
			newidx = 2
		end
		C.AdjustOrder(menu.componentSlot.component, orderidx, newidx, true, false, false)
	end

	if menu.shown then
		menu.onCloseElement("close")
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "refresh")
		menu.cleanup()
	end
end

function menu.buttonClaim(selectedship)
	C.ClaimShip(selectedship, menu.componentSlot.component)
	if menu.shown then
		menu.onCloseElement("close")
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "refreshcrew")
		menu.cleanup()
	end
end

function menu.buttonCollect()
	for _, ship in ipairs(menu.selectedplayerships) do
		menu.orderCollect(ship, menu.componentSlot.component, menu.offsetcomponent, menu.offset, clear)
	end

	menu.onCloseElement("close")
end

function menu.buttonCollectDeployable(clear)
	for _, ship in ipairs(menu.selectedplayerships) do
		menu.orderCollectDeployable(ship, menu.componentSlot.component, menu.offsetcomponent, menu.offset, clear)
	end

	menu.onCloseElement("close")
end

function menu.buttonCollectDeployables(clear)
	if not menu.shown then
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "collectdeployables", { ConvertStringTo64Bit(tostring(menu.componentSlot.component)), clear })
		menu.cleanup()
	end
end

function menu.buttonCollectLockbox()
	for _, ship in ipairs(menu.selectedplayerships) do
		menu.orderCollectLockbox(ship, menu.componentSlot.component, clear)
	end

	menu.onCloseElement("close")
end

function menu.buttonCollectRadius()
	for _, ship in ipairs(menu.selectedplayerships) do
		menu.orderCollectRadius(ship, menu.offsetcomponent, menu.offset, clear)
	end

	menu.onCloseElement("close")
end

function menu.buttonComm()
	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		local convertedComponent = ConvertStringTo64Bit(tostring(menu.componentSlot.component))
		local entities = Helper.getSuitableControlEntities(convertedComponent, true)
		Helper.closeMenuForNewConversation(menu, "default", entities[1], convertedComponent, true)
		menu.cleanup()
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "comm", ConvertStringTo64Bit(tostring(menu.componentSlot.component)))
		menu.cleanup()
	end
end

function menu.buttonCrewTransfer(othership)
	local ship = ConvertStringTo64Bit(tostring(menu.componentSlot.component))

	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		Helper.closeMenuAndOpenNewMenu(menu, "MapMenu", { 0, 0, true, nil, nil, "crewtransfercontext", { othership, ship } }, true)
		menu.cleanup()
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "crewtransfercontext", { othership, ship } )
		menu.cleanup()
	end
end

function menu.buttonDeliverWares(missionid)
	SignalObject(ConvertStringTo64Bit(tostring(menu.componentSlot.component)), "ware_mission_delivery", ConvertStringToLuaID(tostring(missionid)))
	menu.onCloseElement("close")
end

function menu.buttonDeploy(type, macro, amount)
	if type == "mine" then
		for i = 1, amount do
			C.LaunchMine(menu.componentSlot.component, macro)
		end
	elseif type == "navbeacon" then
		for i = 1, amount do
			C.LaunchNavBeacon(menu.componentSlot.component, macro)
		end
	elseif type == "satellite" then
		for i = 1, amount do
			C.LaunchSatellite(menu.componentSlot.component, macro)
		end
	elseif type == "lasertower" then
		for i = 1, amount do
			C.LaunchLaserTower(menu.componentSlot.component, macro)
		end
	elseif type == "resourceprobe" then
		for i = 1, amount do
			C.LaunchResourceProbe(menu.componentSlot.component, macro)
		end
	end

	menu.onCloseElement("close")
end

function menu.buttonDeployAtPosition(type, macro, amount)
	for _, ship in ipairs(menu.selectedplayerships) do
		menu.orderDeployAtPosition(ship, menu.offsetcomponent, menu.offset, macro, amount)
	end

	menu.onCloseElement("close")
end

function menu.buttonDeployToStation(selectedbuilder, clear, target)
	if not C.IsBuilderBusy(selectedbuilder) then
		local convertedBuilder = ConvertStringTo64Bit(tostring(selectedbuilder))
		local isplayerowned = GetComponentData(convertedBuilder, "isplayerowned")
		if not isplayerowned then
			canbepriority = false
			local playermoney = GetPlayerMoney()
			local fee = tonumber(C.GetBuilderHiringFee())
			if playermoney >= fee then
				TransferPlayerMoneyTo(fee, convertedBuilder)
			else
				return
			end
		end

		local station = target or menu.componentSlot.component
		if C.IsComponentClass(menu.componentSlot.component, "buildstorage") then
			station = ConvertIDTo64Bit(GetComponentData(ConvertStringTo64Bit(tostring(menu.componentSlot.component)), "basestation")) or 0
		end
		menu.orderDeployToStation(convertedBuilder, station, clear, isplayerowned)
	end

	menu.onCloseElement("close")
end

function menu.buttonDepositInventoryAtHQ()
	local convertedComponent = ConvertStringToLuaID(tostring(menu.componentSlot.component))
	local isdeployable, pilot = GetComponentData(convertedComponent, "isdeployable", "pilot")
	if (not C.IsUnit(menu.componentSlot.component)) and (not isdeployable) then
		if pilot and (pilot ~= 0) then
			if next(GetInventory(pilot)) ~= nil then
				menu.orderDepositInventoryAtHQ(menu.componentSlot.component, clear)
			end
		end
	end

	for _, ship in ipairs(menu.selectedplayerships) do
		local isdeployable, pilot = GetComponentData(ship, "isdeployable", "pilot")
		if (not C.IsUnit(ship)) and (not isdeployable) then
			if pilot and (pilot ~= 0) then
				if next(GetInventory(pilot)) ~= nil then
					menu.orderDepositInventoryAtHQ(ship, clear)
				end
			end
		end
	end

	menu.onCloseElement("close")
end

function menu.buttonDock(clear, ventureplatform, showroom)
	local convertedComponent = ConvertStringTo64Bit(tostring(menu.componentSlot.component))
	local convertedVenturePlatform = ventureplatform and ConvertStringTo64Bit(tostring(ventureplatform))
	for _, ship in ipairs(menu.selectedplayerships) do
		if IsDockingPossible(ship, convertedComponent, convertedVenturePlatform, nil, showroom) then
			menu.orderDock(ship, menu.componentSlot.component, clear, ventureplatform, showroom)
		end
	end

	menu.onCloseElement("close")
end

function menu.buttonDockAtPlayer(clear)
	local playercontainer = C.GetPlayerContainerID()
	local convertedComponent = ConvertStringTo64Bit(tostring(playercontainer))
	for _, ship in ipairs(menu.selectedplayerships) do
		if IsDockingPossible(ship, convertedComponent) then
			if C.GetContextByClass(ship, "container", false) == playercontainer then
				if (not C.IsShipAtExternalDock(ship)) and (not C.IsShipBeingRetrieved(ship)) then
					C.RequestShipFromInternalStorage2(ship, false, C.GetPlayerID())
				end
			else
				menu.orderDock(ship, playercontainer, clear)
			end
		end
	end
	if C.GetContextByClass(menu.componentSlot.component, "container", false) == playercontainer then
		if (not C.IsShipAtExternalDock(menu.componentSlot.component)) and (not C.IsShipBeingRetrieved(menu.componentSlot.component)) then
			C.RequestShipFromInternalStorage2(menu.componentSlot.component, false, C.GetPlayerID())
		end
	else
		menu.orderDock(ConvertStringTo64Bit(tostring(menu.componentSlot.component)), playercontainer, clear)
	end

	menu.onCloseElement("close")
end

function menu.buttonDockRequest()
	local dockcontainer = menu.componentSlot.component
	if C.IsComponentClass(menu.componentSlot.component, "dockingbay") then
		dockcontainer = C.GetContextByClass(dockcontainer, "container", false)
	end

	C.RequestDockAt(dockcontainer, false)

	menu.onCloseElement("close")
end

function menu.buttonDropInventory(pilot)
	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		Helper.closeMenuAndOpenNewMenu(menu, "MapMenu", { 0, 0, true, nil, nil, "dropwarescontext", { "inventory", ConvertStringToLuaID(tostring(pilot)) } }, true)
		menu.cleanup()
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "dropwarescontext", { "inventory", pilot } )
		menu.cleanup()
	end
end

function menu.buttonEndGuidance()
	C.EndGuidance()
	if menu.shown then
		menu.onCloseElement("close")
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "refresh" )
		menu.cleanup()
	end
end

function menu.buttonExplore(clear)
	for _, ship in ipairs(menu.selectedplayerships) do
		menu.orderExplore(ship, menu.componentSlot.component, menu.offsetcomponent, menu.offset, clear)
	end

	menu.onCloseElement("close")
end

function menu.buttonExploreUpdate(clear)
	for _, ship in ipairs(menu.selectedplayerships) do
		menu.orderExploreUpdate(ship, menu.componentSlot.component, menu.offsetcomponent, menu.offset, clear)
	end

	menu.onCloseElement("close")
end

function menu.buttonTargetObject()
	local convertedComponent = ConvertStringTo64Bit(tostring(menu.componentSlot.component))
	local playersector = C.GetContextByClass(C.GetPlayerID(), "sector", false)
	local target = 0
	if C.IsComponentClass(menu.componentSlot.component, "highway") then
		local issuperhighway, entrygate = GetComponentData(convertedComponent, "issuperhighway", "entrygate")
		if issuperhighway then
			target = ConvertIDTo64Bit(entrygate)
		else
			target = menu.componentSlot.component
		end
	else
		target = menu.componentSlot.component
	end
	local targetsector = C.GetContextByClass(target, "sector", false)
	local allowfirstperson = C.IsExternalTargetMode() or C.IsExternalViewActive()
	if (target ~= C.GetPlayerControlledShipID()) and (allowfirstperson or (not IsFirstPerson())) and (playersector == targetsector) then
		local success = C.SetSofttarget(menu.componentSlot.component, "")
		if success then
			PlaySound("ui_target_set")
		else
			PlaySound("ui_target_set_fail")
		end
	else
		PlaySound("ui_target_set_fail")
	end

	menu.onCloseElement("close")
end

function menu.buttonExternal()
	local convertedComponent = ConvertStringTo64Bit(tostring(menu.componentSlot.component))
	local playersector = C.GetContextByClass(C.GetPlayerID(), "sector", false)
	local target = 0
	if C.IsComponentClass(menu.componentSlot.component, "highway") then
		local issuperhighway, entrygate = GetComponentData(convertedComponent, "issuperhighway", "entrygate")
		if issuperhighway then
			target = ConvertIDTo64Bit(entrygate)
		else
			target = menu.componentSlot.component
		end
	else
		target = menu.componentSlot.component
	end
	local targetsector = C.GetContextByClass(target, "sector", false)
	if (target ~= C.GetPlayerControlledShipID()) and (playersector == targetsector) then
		local success = C.SetSofttarget(menu.componentSlot.component, "")
		if success then
			PlaySound("ui_target_set")
			C.SetPlayerCameraTargetView(target, true)
		else
			PlaySound("ui_target_set_fail")
		end
	else
		PlaySound("ui_target_set_fail")
	end

	menu.onCloseElement("close")
end

function menu.buttonFlee(attacker, clear)
	menu.orderWithdrawFromCombat(menu.componentSlot.component, clear, true, attacker)
	for _, ship in ipairs(menu.selectedplayerships) do
		menu.orderWithdrawFromCombat(ship, clear, true, attacker)
	end

	menu.onCloseElement("close")
end

function menu.buttonFleetManagement(controllable, enable)
	C.SetFleetManagement(controllable, enable)

	menu.onCloseElement("close")
end

function menu.buttonFollow(clear)
	for _, ship in ipairs(menu.selectedplayerships) do
		menu.orderFollow(ship, menu.componentSlot.component, clear)
	end

	menu.onCloseElement("close")
end

function menu.buttonFormationShape(shape, subordinates)
	local info = C.SetFormationShape(menu.componentSlot.component, shape)
	shape = ffi.string(info.shape)

	if (shape ~= "") then
		for i = #subordinates, 1, -1 do
			local subordinate = ConvertIDTo64Bit(subordinates[i])

			local numorders = C.GetNumOrders(subordinate)
			local currentorders = ffi.new("Order[?]", numorders)
			numorders = C.GetOrders(currentorders, numorders, subordinate)
			local paramoffset = 0
			for j = 1, numorders do
				if (ffi.string(currentorders[0].orderdef) == "Escort") then
					paramoffset = 0
				elseif (ffi.string(currentorders[0].orderdef) == "SupplyFleet") then
					paramoffset = 1
				end
				if (ffi.string(currentorders[0].orderdef) == "Escort") or (ffi.string(currentorders[0].orderdef) == "SupplyFleet") then
					SetOrderParam(subordinate, j, paramoffset + 2, nil, shape) -- shape
					SetOrderParam(subordinate, j, paramoffset + 3, nil, info.radius) -- radius
					SetOrderParam(subordinate, j, paramoffset + 4, nil, info.rollMembers) -- rollmembers
					SetOrderParam(subordinate, j, paramoffset + 5, nil, info.rollFormation) -- rollformation
					SetOrderParam(subordinate, j, paramoffset + 6, nil, tonumber(info.maxShipsPerLine)) -- maxshipsperline
				end
			end

			local currentdefaultorder = ffi.new("Order")
			if C.GetDefaultOrder(currentdefaultorder, subordinate) then
				if (ffi.string(currentdefaultorder.orderdef) == "Escort") then
					paramoffset = 0
				elseif (ffi.string(currentdefaultorder.orderdef) == "SupplyFleet") then
					paramoffset = 1
				end
				if (ffi.string(currentdefaultorder.orderdef) == "Escort") or (ffi.string(currentdefaultorder.orderdef) == "SupplyFleet") then
					SetOrderParam(subordinate, "default", paramoffset + 2, nil, shape) -- shape
					SetOrderParam(subordinate, "default", paramoffset + 3, nil, info.radius) -- radius
					SetOrderParam(subordinate, "default", paramoffset + 4, nil, info.rollMembers) -- rollmembers
					SetOrderParam(subordinate, "default", paramoffset + 5, nil, info.rollFormation) -- rollformation
					SetOrderParam(subordinate, "default", paramoffset + 6, nil, tonumber(info.maxShipsPerLine)) -- maxshipsperline
				end
			end
		end
	end

	menu.onCloseElement("close")
end

function menu.buttonGetSupplies()
	menu.orderGetSupplies(menu.componentSlot.component, clear)

	menu.onCloseElement("close")
end

function menu.buttonGuidance(useoffset)
	if useoffset then
		menu.plotCourse(menu.offsetcomponent, menu.offset)
	else
		menu.plotCourse(menu.componentSlot.component, nil)
	end

	menu.onCloseElement("close")
end

function menu.buttonInfo()
	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		Helper.closeMenuAndOpenNewMenu(menu, "MapMenu", { 0, 0, true, nil, nil, "infomode", { "info", ConvertStringTo64Bit(tostring(menu.componentSlot.component)) } }, true)
		menu.cleanup()
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "info", { ConvertStringTo64Bit(tostring(menu.componentSlot.component)) })
		menu.cleanup()
	end
end

function menu.buttonLiveStream()
	C.SetPlayerCameraCinematicView(menu.componentSlot.component)
	if menu.shown then
		menu.onCloseElement("close")
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "close")
		menu.cleanup()
	end
end

function menu.buttonSetInterSectorDefence(groups, reset)
	local sectorid = GetComponentData(ConvertStringTo64Bit(tostring(menu.componentSlot.component)), "sectorid")
	local pos = C.GetObjectPositionInSector(menu.componentSlot.component)

	for i = 1, 10 do
		if reset or groups[i] then
			Helper.setIntersectorDefence(ConvertStringTo64Bit(tostring(menu.componentSlot.component)), i, reset, sectorid, pos)
		end
	end

	menu.onCloseElement("close")
end

function menu.buttonStopBehaviourInspection()
	if menu.shown then
		menu.onCloseElement("close")
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "stopbehaviourinspection" )
		menu.cleanup()
	end
end

function menu.buttonSubordinateGroupInterSectorDefence(group, reset)
	Helper.setIntersectorDefence(ConvertStringTo64Bit(tostring(menu.componentSlot.component)), group, reset)
	menu.onCloseElement("close")
end

function menu.buttonEncyclopedia()
	local convertedComponent = ConvertStringTo64Bit(tostring(menu.componentSlot.component))
	local macro, ismodule = GetComponentData(convertedComponent, "macro", "ismodule")

	local mode, library, id, object
	if C.IsComponentClass(menu.componentSlot.component, "sector") then
		mode = "Galaxy"
		library = ""
		object = ConvertStringToLuaID(tostring(menu.componentSlot.component))
	else
		mode = ismodule and "Stations" or "Ships"
		library = GetMacroData(macro, "infolibrary")
		id = macro
	end

	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		Helper.closeMenuAndOpenNewMenu(menu, "EncyclopediaMenu", { 0, 0, mode, library, id, object }, true)
		menu.cleanup()
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "newmenu", { "EncyclopediaMenu", { 0, 0, mode, library, id, object } })
		menu.cleanup()
	end
end

function menu.buttonMarkAsHostile()
	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		Helper.closeMenuAndOpenNewMenu(menu, "UserQuestionMenu", { 0, 0, "markashostile", { menu.componentSlot.component } }, true)
		menu.cleanup()
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "markashostile", { ConvertStringTo64Bit(tostring(menu.componentSlot.component)) })
		menu.cleanup()
	end
end

function menu.buttonMining(ware, clear)
	for _, ship in ipairs(menu.selectedplayerships) do
		menu.orderMining(ship, ware, menu.offsetcomponent, menu.offset, clear)
	end

	menu.onCloseElement("close")
end

function menu.buttonMissionSetInactive()
	C.SetActiveMission(0)

	if not menu.shown then
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "refresh")
		menu.cleanup()
	else
		menu.onCloseElement("close")
	end
end

function menu.buttonMissionSetActive(missionid)
	C.SetActiveMission(missionid)
	PlaySound("ui_mission_set_active")

	if not menu.shown then
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "refresh")
		menu.cleanup()
	else
		menu.onCloseElement("close")
	end
end

function menu.buttonMissionAbort(missionid)
	C.AbortMission(missionid)

	if not menu.shown then
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "refresh")
		menu.cleanup()
	else
		menu.onCloseElement("close")
	end
end

function menu.buttonMissionShow(missionid)
	local missiondetails = C.GetMissionIDDetails(missionid)
	local entry = {
		["missionGroup"] = {},
		["maintype"] = ffi.string(missiondetails.mainType),
	}
	if missiondetails.threadMissionID ~= 0 then
		local missionGroup = C.GetMissionGroupDetails2(missiondetails.threadMissionID)
		entry.missionGroup.id = ffi.string(missionGroup.id)
		entry.missionGroup.name = ffi.string(missionGroup.name)
		entry.missionGroup.isstory = missionGroup.isstory
	else
		local missionGroup = C.GetMissionGroupDetails2(missionid)
		entry.missionGroup.id = ffi.string(missionGroup.id)
		entry.missionGroup.name = ffi.string(missionGroup.name)
		entry.missionGroup.isstory = missionGroup.isstory
	end

	local mode
	if entry.maintype == "upkeep" then
		mode = "upkeep"
	else
		if entry.maintype == "guidance" then
			DebugError("menu.buttonMissionShow(): Trying to show guidance mission. [Florian]")
		else
			mode = "plot"
		end
	end

	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		Helper.closeMenuAndOpenNewMenu(menu, "MapMenu", { 0, 0, true, nil, nil, "infomode", { "mission", mode, ConvertStringTo64Bit(tostring(missionid)) } }, true)
		menu.cleanup()
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "mission", { mode, ConvertStringTo64Bit(tostring(missionid)) })
		menu.cleanup()
	end
end

function menu.buttonShowUpkeepMissions()
	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		Helper.closeMenuAndOpenNewMenu(menu, "MapMenu", { 0, 0, true, nil, nil, "infomode", { "mission", "upkeep", tostring(menu.componentSlot.component), true } }, true)
		menu.cleanup()
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "mission", { "upkeep", tostring(menu.componentSlot.component), true })
		menu.cleanup()
	end
end

function menu.buttonMissionBriefing(missionid, isoffer)
	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		Helper.closeMenuAndOpenNewMenu(menu, "MissionBriefingMenu", { 0, 0, ConvertStringToLuaID(tostring(missionid)), isoffer }, true)
		menu.cleanup()
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "newmenu", { "MissionBriefingMenu", { 0, 0, ConvertStringToLuaID(tostring(missionid)), isoffer } })
		menu.cleanup()
	end
end

function menu.buttonMissionAccept(offerid)
	local name, description, difficulty, threadtype, maintype, subtype, subtypename, faction, rewardmoney, rewardtext, briefingobjectives, activebriefingstep, briefingmissions, oppfaction, licence, missiontime, duration, abortable, guidancedisabled, associatedcomponent, alertLevel, offeractor, offercomponent = GetMissionOfferDetails(ConvertStringToLuaID(menu.missionoffer))

	SignalObject(offeractor, "accept", ConvertStringToLuaID(tostring(offerid)))

	if not menu.shown then
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "missionaccepted", { offerid })
		menu.cleanup()
	else
		menu.onCloseElement("close")
	end
end

function menu.buttonMoveWait(clear)
	local convertedComponent = ConvertStringTo64Bit(tostring(menu.componentSlot.component))
	local target = 0
	local playerprecise = (#menu.selectedplayerships == 1)
	if C.IsComponentClass(menu.componentSlot.component, "highway") then
		local issuperhighway, entrygate = GetComponentData(convertedComponent, "issuperhighway", "entrygate")
		if issuperhighway then
			target = ConvertIDTo64Bit(entrygate)
		else
			target = menu.componentSlot.component
		end
	else
		target = menu.componentSlot.component
	end
	for _, ship in ipairs(menu.selectedplayerships) do
		menu.orderMoveWait(ship, menu.offsetcomponent, menu.offset, target, playerprecise, clear)
	end

	menu.onCloseElement("close")
end

function menu.buttonPlayerSquadAttackPlayerTarget(clear)
	local playertarget = ConvertIDTo64Bit(GetPlayerTarget())
	if (playertarget ~= 0) then
		for ship in pairs(menu.playerSquad) do
			local hasloop = ffi.new("bool[1]", 0)
			C.GetOrderQueueFirstLoopIdx(ship, hasloop)
			if not hasloop[0] then
				menu.orderAttack(ship, playertarget, clear, true)
				--print("ordering " .. ffi.string(C.GetComponentName(ship)) .. " " .. tostring(ship) .. " to attack " .. ffi.string(C.GetComponentName(playertarget)) .. " " .. tostring(playertarget))
			end
		end
	end

	menu.onCloseElement("close")
end

function menu.buttonPlayerSquadStopAndHoldFire(clear)
	for ship in pairs(menu.playerSquad) do
		local hasloop = ffi.new("bool[1]", 0)
		C.GetOrderQueueFirstLoopIdx(ship, hasloop)
		if not hasloop[0] then
			menu.orderStopAndHoldFire(ship, clear, true)
			--print("ordering " .. ffi.string(C.GetComponentName(ship)) .. " " .. tostring(ship) .. " to halt and stop firing.")
		end
	end

	menu.onCloseElement("close")
end

function menu.buttonPlayerSquadWithdrawAndHold(clear)
	for ship in pairs(menu.playerSquad) do
		local hasloop = ffi.new("bool[1]", 0)
		C.GetOrderQueueFirstLoopIdx(ship, hasloop)
		if not hasloop[0] then
			menu.orderWithdrawAndHold(ship, clear, true)
			--print("ordering " .. ffi.string(C.GetComponentName(ship)) .. " " .. tostring(ship) .. " to withdraw from combat and hold position.")
		end
	end

	menu.onCloseElement("close")
end

function menu.buttonPlayerSquadWithdrawFromCombat(clear)
	for ship in pairs(menu.playerSquad) do
		local hasloop = ffi.new("bool[1]", 0)
		C.GetOrderQueueFirstLoopIdx(ship, hasloop)
		if not hasloop[0] then
			menu.orderWithdrawFromCombat(ship, clear, true)
			--print("ordering " .. ffi.string(C.GetComponentName(ship)) .. " " .. tostring(ship) .. " to withdraw from combat.")
		end
	end

	menu.onCloseElement("close")
end

function menu.buttonPerformPlayerAction(id, type)
	C.PerformCompSlotPlayerAction(menu.componentSlot, id)
	AddUITriggeredEvent(menu.name, "perform", type)
	menu.onCloseElement("close", nil, false)
end

function menu.buttonPlayerDockToTrade(clear)
	local convertedComponent = ConvertStringTo64Bit(tostring(menu.componentSlot.component))
	for _, ship in ipairs(menu.selectedplayerships) do
		if IsDockingPossible(ship, convertedComponent, nil, true) then
			menu.orderPlayerDockToTrade(ship, menu.componentSlot.component, clear)
		end
	end

	menu.onCloseElement("close")
end

function menu.buttonProceedWithOrders()
	SignalObject(ConvertStringTo64Bit(tostring(menu.componentSlot.component)), "playerownedship_proceed")
	for _, ship in ipairs(menu.selectedplayerships) do
		SignalObject(ship, "playerownedship_proceed")
	end
	menu.onCloseElement("close")
end

function menu.buttonProtect(clear)
	for _, ship in ipairs(menu.selectedplayerships) do
		menu.orderProtect(ship, menu.componentSlot.component, clear)
	end

	menu.onCloseElement("close")
end

function menu.buttonPutIntoStorage(container, ship)
	if C.IsShipAtExternalDock(ship) then
		C.PutShipIntoStorage(container, ship)
	else
		C.RequestShipFromInternalStorage2(ship, false, C.GetPlayerID())
	end

	menu.onCloseElement("close")
end

function menu.buttonRecallSubordinates(component, subordinates, level)
	if not level then
		level = 1
	end

	if not component then
		DebugError("menu.buttonRecallSubordinates(): " .. tostring(component) .. " is not a valid component.")
	elseif not subordinates or #subordinates < 1 then
		DebugError("menu.buttonRecallSubordinates(): tried to recall subordinates on " .. tostring(component) .. " that has no subordinates.")
	else
		C.SetAllDronesArmed(component, false)
		for i = #subordinates, 1, -1 do
			local subordinate = ConvertIDTo64Bit(subordinates[i])
			local numorders = C.GetNumOrders(subordinate)
			for j = numorders, 1, -1 do
				C.RemoveOrder(subordinate, j, false, false)
			end

			local subsubordinates = GetSubordinates(subordinates[i])
			if #subsubordinates > 0 then
				menu.buttonRecallSubordinates(subordinate, subsubordinates, level + 1)
			end
		end
	end

	if level == 1 then
		menu.onCloseElement("close")
	end
end

function menu.buttonRemoveAllOrders(removedefaultorder, removeassignment, removedockorder)
	menu.orderRemove(menu.componentSlot.component, removedefaultorder, removeassignment, removedockorder)
	for _, ship in ipairs(menu.selectedplayerships) do
		menu.orderRemove(ship, removedefaultorder, removeassignment, removedockorder)
	end
	if menu.shown then
		menu.onCloseElement("close")
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "refresh")
		menu.cleanup()
	end
end

function menu.buttonRemoveAssignment(removeall)
	C.RemoveCommander2(menu.componentSlot.component)
	C.CreateOrder(menu.componentSlot.component, "Wait", true)
	C.EnablePlannedDefaultOrder(menu.componentSlot.component, false)
	if removeall then
		for _, ship in ipairs(menu.selectedplayerships) do
			C.RemoveCommander2(ship)
			C.CreateOrder(ship, "Wait", true)
			C.EnablePlannedDefaultOrder(ship, false)
		end
	end
	if menu.shown then
		menu.onCloseElement("close")
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "refresh")
		menu.cleanup()
	end
end

function menu.buttonRemoveFleetUnit()
	C.RemoveFleetUnit(menu.fleetunit)
	menu.onCloseElement("close")
end

function menu.buttonEditFleetUnit()
	Helper.resetUpdateHandler()
	Helper.clearFrame(menu, config.layer)
	Helper.returnFromInteractMenu(menu.currentOverTable, "newmenu", { "ShipConfigurationMenu", { 0, 0, nil, "upgradefleetunit", { menu.fleetunit } } })
	menu.cleanup()
end

function menu.buttonRemoveOrder()
	if menu.componentOrder then
		C.RemoveOrder(menu.componentSlot.component, menu.componentOrder.queueidx, false, false)
	elseif menu.syncpointorder then
		C.RemoveOrder(menu.componentSlot.component, menu.syncpointorder.queueidx, false, false)
	end
	menu.onCloseElement("close")
end

-- kuertee start: multi-rename
menu.uix_multiRename_removedActionTarget = nil
function menu.uix_multiRename_getObjects()
	-- Helper.debugText_forced("")
	-- Helper.debugText_forced("")
	-- Helper.debugText_forced("")
	-- Helper.debugText_forced(menu.name .. "uix_multiRename_getObjects")
	-- Helper.debugText_forced("menu.componentSlot.component", tostring(ConvertStringTo64Bit(tostring(menu.componentSlot.component))))
	local actionTarget = ConvertStringTo64Bit(tostring(menu.componentSlot.component))
	-- local name = GetComponentData(actionTarget, "name")
	-- local idcode = ""
	-- if C.IsComponentClass(actionTarget, "object") then
	-- 	idcode = ffi.string(C.GetObjectIDCode(actionTarget))
	-- end
	-- Helper.debugText_forced("actionTarget " .. tostring(actionTarget), name .. " " .. tostring(idcode))
	local isActionTargetInList
	uix_multiRename_objects = {}
	if menu.selectedplayerships and #menu.selectedplayerships > 0 then
		for _, object in ipairs(menu.selectedplayerships) do
			if IsValidComponent(object) then
				-- local name = GetComponentData(object, "name")
				-- local idcode = ""
				-- if C.IsComponentClass(object, "object") then
				-- 	idcode = ffi.string(C.GetObjectIDCode(object))
				-- end
				-- Helper.debugText_forced("selectedplayerships " .. tostring(object), name .. " " .. tostring(idcode))
				table.insert(uix_multiRename_objects, object)
				isActionTargetInList = isActionTargetInList or IsSameComponent(object, actionTarget)
			end
		end
	end
	if menu.selectedotherobjects and #menu.selectedotherobjects > 0 then
		for _, object in ipairs(menu.selectedotherobjects) do
			if IsValidComponent(object) then
				local isplayerowned = GetComponentData(ConvertStringTo64Bit(tostring(object)), "isplayerowned")
				if isplayerowned then
					-- local name = GetComponentData(object, "name")
					-- local idcode = ""
					-- if C.IsComponentClass(object, "object") then
					-- 	idcode = ffi.string(C.GetObjectIDCode(object))
					-- end
					-- Helper.debugText_forced("selectedotherobjects " .. tostring(object), name .. " " .. tostring(idcode))
					-- Helper.debugText_forced("selectedotherobjects isplayerowned", isplayerowned)
					table.insert(uix_multiRename_objects, object)
					isActionTargetInList = isActionTargetInList or IsSameComponent(object, actionTarget)
				end
			end
		end
	end
	if menu.selectedplayerdeployables and #menu.selectedplayerdeployables > 0 then
		for _, object in ipairs(menu.selectedplayerdeployables) do
			if IsValidComponent(object) then
				-- local name = GetComponentData(object, "name")
				-- local idcode = ""
				-- if C.IsComponentClass(object, "object") then
				-- 	idcode = ffi.string(C.GetObjectIDCode(object))
				-- end
				-- Helper.debugText_forced("selectedplayerdeployables " .. tostring(object), name .. " " .. tostring(idcode))
				table.insert(uix_multiRename_objects, object)
				isActionTargetInList = isActionTargetInList or IsSameComponent(object, actionTarget)
			end
		end
	end
	if menu.removedOccupiedPlayerShip then
		-- local name = GetComponentData(menu.removedOccupiedPlayerShip, "name")
		-- local idcode = ""
		-- if C.IsComponentClass(menu.removedOccupiedPlayerShip, "object") then
		-- 	idcode = ffi.string(C.GetObjectIDCode(menu.removedOccupiedPlayerShip))
		-- end
		-- Helper.debugText_forced("menu.removedOccupiedPlayerShip " .. tostring(menu.removedOccupiedPlayerShip), name .. " " .. tostring(idcode))
		table.insert(uix_multiRename_objects, menu.removedOccupiedPlayerShip)
		isActionTargetInList = isActionTargetInList or IsSameComponent(menu.removedOccupiedPlayerShip, actionTarget)
	end
	if menu.uix_multiRename_removedActionTarget then
		-- local name = GetComponentData(menu.uix_multiRename_removedActionTarget, "name")
		-- local idcode = ""
		-- if C.IsComponentClass(menu.uix_multiRename_removedActionTarget, "object") then
		-- 	idcode = ffi.string(C.GetObjectIDCode(menu.uix_multiRename_removedActionTarget))
		-- end
		-- Helper.debugText_forced("menu.uix_multiRename_removedActionTarget " .. tostring(menu.uix_multiRename_removedActionTarget), name .. " " .. tostring(idcode))
		table.insert(uix_multiRename_objects, menu.uix_multiRename_removedActionTarget)
	end
	if menu.uix_multiRename_removedActionTarget or isActionTargetInList then
		-- if uix_multiRename_removedActionTarget, then right-click target was removed from one of the lists, and so multi-rename is valid.
		-- if isActionTargetinList, then right-click target was already in one of the lists, and so multi-rename is valid.
		-- i.e. right-clicking on a deployable will not remove it from one of the lists.
		-- for _, object in ipairs(uix_multiRename_objects) do
		-- 	local name = GetComponentData(object, "name")
		-- 	local idcode = ""
		-- 	if C.IsComponentClass(object, "object") then
		-- 		idcode = ffi.string(C.GetObjectIDCode(object))
		-- 	end
		-- 	Helper.debugText_forced(object, name .. " " .. tostring(idcode))
		-- end
		return uix_multiRename_objects
	else
		return {}
	end
end
-- kuertee end: multi-rename

function menu.buttonRemoveBuildStorage()
	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		Helper.closeMenuAndOpenNewMenu(menu, "UserQuestionMenu", { 0, 0, "removebuildstorage", { menu.componentSlot.component } }, true)
		menu.cleanup()
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "removebuildstorage", { ConvertStringTo64Bit(tostring(menu.componentSlot.component)) })
		menu.cleanup()
	end
end

-- kuertee start: multi-rename
-- function menu.buttonRename(isfleet)
-- kuertee end: multi-rename
function menu.buttonRename(isfleet, isMultiRename)
	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end

		-- kuertee start: multi-rename
		-- Helper.closeMenuAndOpenNewMenu(menu, "MapMenu", { 0, 0, true, nil, nil, 'renamecontext', { ConvertStringTo64Bit(tostring(menu.componentSlot.component)), isfleet } }, true)
		if isMultiRename and uix_multiRename_objects and #uix_multiRename_objects > 0 then
			Helper.closeMenuAndOpenNewMenu(menu, "MapMenu", { 0, 0, true, nil, nil, 'renamecontext', { ConvertStringTo64Bit(tostring(menu.componentSlot.component)), isfleet, uix_multiRename_objects } }, true)
			uix_multiRename_objects = nil
		else
			Helper.closeMenuAndOpenNewMenu(menu, "MapMenu", { 0, 0, true, nil, nil, 'renamecontext', { ConvertStringTo64Bit(tostring(menu.componentSlot.component)), isfleet } }, true)
		end
		-- kuertee end: multi-rename

		menu.cleanup()
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)

		-- kuertee start: multi-rename
		-- Helper.returnFromInteractMenu(menu.currentOverTable, "renamecontext", { ConvertStringTo64Bit(tostring(menu.componentSlot.component)), isfleet } )
		if isMultiRename and uix_multiRename_objects and #uix_multiRename_objects > 0 then
			Helper.returnFromInteractMenu(menu.currentOverTable, "renamecontext", { ConvertStringTo64Bit(tostring(menu.componentSlot.component)), isfleet, uix_multiRename_objects } )
			uix_multiRename_objects = nil
		else
			Helper.returnFromInteractMenu(menu.currentOverTable, "renamecontext", { ConvertStringTo64Bit(tostring(menu.componentSlot.component)), isfleet } )
		end
		-- kuertee end: multi-rename

		menu.cleanup()
	end
end

-- kuertee start: center on map
function menu.uix_centerOnMap(object)
	if not object then
		object = ConvertStringTo64Bit(tostring(menu.componentSlot.component))
	end
	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		if IsValidComponent(object) then
			Helper.closeMenuAndOpenNewMenu(menu, "MapMenu", { 0, 0, true, nil, nil, "uix_centeronmap", { object, true } })
		end
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "uix_centeronmap", { object, true })
	end
end
-- kuertee end: center on map

function menu.buttonRepeatLastOrder()
	menu.clearOtherOrders = false
	menu.priorityOrderMode = menu.lastorder.ispriority

	if menu.lastorder.orderdef == "MoveWait" then
		menu.buttonMoveWait()
	elseif menu.lastorder.orderdef == "Attack" then
		if menu.lastorder.params["disable"].value then
			if #menu.lastorder.params["behaviortargetclasses"].value > 1 then
				menu.buttonAttackSurfaceElements(menu.componentSlot.component, "all", false)
			else
				menu.buttonAttackSurfaceElements(menu.componentSlot.component, menu.lastorder.params["behaviortargetclasses"].value[1], false)
			end
		else
			menu.buttonAttack()
		end
	elseif menu.lastorder.orderdef == "AttackInRange" then
		menu.buttonAttackInRange()
	elseif menu.lastorder.orderdef == "Collect" then
		menu.buttonCollect()
	elseif menu.lastorder.orderdef == "CollectDeployables" then
		 menu.buttonCollectDeployable()
	elseif menu.lastorder.orderdef == "CollectLockbox" then
		menu.buttonCollectLockbox()
	elseif menu.lastorder.orderdef == "CollectDropsInRadius" then
		menu.buttonCollectRadius()
	elseif menu.lastorder.orderdef == "DeployObjectAtPosition" then
		menu.buttonDeployAtPosition(nil, menu.lastorder.params["objectstodeploy"].value, menu.lastorder.params["amountstodeploy"].value)
	elseif menu.lastorder.orderdef == "Explore" then
		menu.buttonExplore()
	elseif menu.lastorder.orderdef == "ExploreUpdate" then
		menu.buttonExploreUpdate()
	elseif menu.lastorder.orderdef == "RescueInRange" then
		menu.buttonRescueInRange()
	elseif menu.lastorder.orderdef == "RescueShip" then
		menu.buttonRescueShip()
	elseif menu.lastorder.orderdef == "SalvageCollect" then
		menu.buttonSalvageCollect()
	elseif menu.lastorder.orderdef == "SalvageCrush" then
		menu.buttonSalvageCrush()
	elseif menu.lastorder.orderdef == "SalvageInRadius" then
		menu.buttonSalvageInRadius()
	elseif menu.lastorder.orderdef == "TacticalOrder" then
		local _, _, _, fleetcommanders = menu.conditionTacticalAttack()
		menu.buttonTacticalAttack(fleetcommanders)
	else
		DebugError("menu.buttonRepeatLastOrder(): unsupported order of type " .. menu.lastorder.orderdef .. ".")
	end
end

function menu.buttonRequestShip()
	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		Helper.closeMenuAndOpenNewMenu(menu, "PlatformUndockMenu", { 0, 0, C.GetContextByClass(menu.componentSlot.component, "container", false), "requestship", { menu.isdockedship and C.GetContextByClass(menu.componentSlot.component, "dockingbay", false) or menu.componentSlot.component } }, true)
		menu.cleanup()
	end
end

function menu.buttonRequestShipToDock()
	if menu.shown then
		local dockingbay = menu.isdockedship and C.GetContextByClass(menu.componentSlot.component, "dockingbay", false) or menu.componentSlot.component

		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		Helper.closeMenuAndOpenNewMenu(menu, "MapMenu", { 0, 0, true, nil, nil, "selectComponent", { { "menu_dockat", dockingbay }, { "ship" }, nil, true, ReadText(1001, 11155) } }, true)
		menu.cleanup()
	end
end

function menu.buttonRescueInRange(clear)
	for _, ship in ipairs(menu.selectedplayerships) do
		menu.orderRescueInRange(ship, menu.offsetcomponent, menu.offset, clear)
	end

	menu.onCloseElement("close")
end

function menu.buttonRescueShip(clear)
	for _, ship in ipairs(menu.selectedplayerships) do
		menu.orderRescueShip(ship, menu.componentSlot.component, clear)
	end

	menu.onCloseElement("close")
end

function menu.buttonSalvageCollect(clear)
	for _, ship in ipairs(menu.selectedplayerships) do
		if GetComponentData(ship, "shiptype") == "tug" then
			menu.orderSalvageCollect(ship, menu.componentSlot.component, clear)
		end
	end

	menu.onCloseElement("close")
end

function menu.buttonSalvageCrush(clear)
	for _, ship in ipairs(menu.selectedplayerships) do
		if GetComponentData(ship, "shiptype") == "compactor" then
			menu.orderSalvageCrush(ship, menu.componentSlot.component, clear)
		end
	end

	menu.onCloseElement("close")
end

function menu.buttonSalvageDeliver(clear, ware, tradeoffer)
	for _, ship in ipairs(menu.selectedplayerships) do
		local towedobject = C.GetTowedObject(ship)
		if towedobject ~= 0 then
			local recyclingwares = GetComponentData(ConvertStringTo64Bit(tostring(towedobject)), "recyclingwares")
			if #recyclingwares > 0 then
				if ware == recyclingwares[1].ware then
					menu.orderSalvageDeliver(ship, menu.componentSlot.component, tradeoffer, recyclingwares[1].amount, clear)
				end
			end
		end
	end

	menu.onCloseElement("close")
end

function menu.buttonSalvageDeliver_NoTrade()
	for _, ship in ipairs(menu.selectedplayerships) do
		menu.orderSalvageDeliver_NoTrade(ship, menu.componentSlot.component, clear)
	end

	menu.onCloseElement("close")
end

function menu.buttonSalvageInRadius()
	for _, ship in ipairs(menu.selectedplayerships) do
		menu.orderSalvageInRadius(ship, menu.offsetcomponent, menu.offset, clear)
	end

	menu.onCloseElement("close")
end

function menu.buttonSyncPointAutoRelease()
	if menu.syncpointorder then
		C.SetSyncPointAutoReleaseFromOrder(menu.componentSlot.component, menu.syncpointorder.queueidx, not C.GetSyncPointAutoReleaseFromOrder(menu.componentSlot.component, menu.syncpointorder.queueidx, true), false)
	elseif menu.syncpoint then
		C.SetSyncPointAutoRelease(menu.syncpoint, not C.GetSyncPointAutoRelease(menu.syncpoint, true), false)
	end
end

function menu.buttonTacticalAttack(ships, clear)
	for _, ship in ipairs(ships) do
		menu.orderTacticalAttack(ship, menu.componentSlot.component, clear, false)
	end

	menu.onCloseElement("close")
end

function menu.buttonTriggerSyncPoint()
	if menu.syncpointorder then
		C.ReleaseOrderSyncPointFromOrder(menu.componentSlot.component, menu.syncpointorder.queueidx)
	elseif menu.syncpoint then
		C.ReleaseOrderSyncPoint(menu.syncpoint)
	end
	menu.onCloseElement("close")
end

function menu.buttonUpgrade(clear)
	local shiptrader = GetComponentData(ConvertStringTo64Bit(tostring(menu.componentSlot.component)), "shiptrader")
	if shiptrader then
		if menu.shown then
			if menu.interactMenuID then
				C.NotifyInteractMenuHidden(menu.interactMenuID, true)
			end
			Helper.closeMenuAndOpenNewMenu(menu, "ShipConfigurationMenu", { 0, 0, ConvertStringToLuaID(tostring(menu.componentSlot.component)), "upgrade", menu.selectedplayerships }, true)
			menu.cleanup()
		else
			Helper.resetUpdateHandler()
			Helper.clearFrame(menu, config.layer)
			Helper.returnFromInteractMenu(menu.currentOverTable, "newmenu", { "ShipConfigurationMenu", { 0, 0, ConvertStringToLuaID(tostring(menu.componentSlot.component)), "upgrade", menu.selectedplayerships } })
			menu.cleanup()
		end
	else
		DebugError("menu.buttonUpgrade(): unable to retrieve ship trader of " .. ffi.string(C.GetComponentName(menu.componentSlot.component)) .. ".")
	end
end

function menu.buttonPaintMod()
	local found = false
	local ships = {}
	if menu.shown then
		table.insert(ships, menu.componentSlot.component)
	else
		for _, ship in ipairs(menu.selectedplayerships) do
			table.insert(ships, ship)
			if ship == menu.componentSlot.component then
				found = true
			end
		end
		if not found then
			table.insert(ships, menu.componentSlot.component)
		end
	end

	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		Helper.closeMenuAndOpenNewMenu(menu, "ShipConfigurationMenu", { 0, 0, nil, "modify", { true, ships } }, true)
		menu.cleanup()
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "newmenu", { "ShipConfigurationMenu", { 0, 0, nil, "modify", { true, ships } } })
		menu.cleanup()
	end
end

function menu.buttonSelectSubordinateGroup()
	if not menu.shown then
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		if menu.componentSlot.component ~= 0 then
			Helper.returnFromInteractMenu(menu.currentOverTable, "selectsubordinates", { ConvertStringTo64Bit(tostring(menu.componentSlot.component)), menu.subordinategroup })
		else
			Helper.returnFromInteractMenu(menu.currentOverTable, "selectsubordinates", { 0, menu.subordinategroup, ConvertStringTo64Bit(tostring(menu.fleetunit)) })
		end
		menu.cleanup()
	else
		menu.onCloseElement("close")
	end
end

function menu.buttonSellShips()
	local isshipyard, iswharf = GetComponentData(ConvertStringTo64Bit(tostring(menu.componentSlot.component)), "isshipyard", "iswharf")
	local sellableships = {}
	for _, ship in ipairs(menu.selectedplayerships) do
		if C.CanContainerBuildShip(menu.componentSlot.component, ship) and GetComponentData(ship, "issellable") then
			table.insert(sellableships, ship)
		end
	end

	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		Helper.closeMenuAndOpenNewMenu(menu, "MapMenu", { 0, 0, true, nil, nil, "sellships", { ConvertStringToLuaID(tostring(menu.componentSlot.component)), sellableships, menu.frameX, menu.frameY } }, true)
		menu.cleanup()
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "sellships", { ConvertStringTo64Bit(tostring(menu.componentSlot.component)), sellableships, menu.frameX, menu.frameY })
		menu.cleanup()
	end
end

function menu.buttonShipConfig(mode)
	local shiptrader = GetComponentData(ConvertStringTo64Bit(tostring(menu.componentSlot.component)), "shiptrader")
	if shiptrader then
		if menu.shown then
			if menu.interactMenuID then
				C.NotifyInteractMenuHidden(menu.interactMenuID, true)
			end
			Helper.closeMenuAndOpenNewMenu(menu, "ShipConfigurationMenu", { 0, 0, menu.componentSlot.component, mode }, true)
			menu.cleanup()
		else
			Helper.resetUpdateHandler()
			Helper.clearFrame(menu, config.layer)
			Helper.returnFromInteractMenu(menu.currentOverTable, "newmenu", { "ShipConfigurationMenu", { 0, 0, menu.componentSlot.component, mode } })
			menu.cleanup()
		end
	else
		DebugError("menu.buttonShipConfig(): unable to retrieve ship trader of " .. ffi.string(C.GetComponentName(menu.componentSlot.component)) .. ".")
	end
end

function menu.buttonStationConfig()
	local station = menu.componentSlot.component
	if C.IsComponentClass(menu.componentSlot.component, "buildstorage") then
		station = ConvertIDTo64Bit(GetComponentData(ConvertStringTo64Bit(tostring(menu.componentSlot.component)), "basestation")) or 0
	end

	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		Helper.closeMenuAndOpenNewMenu(menu, "StationConfigurationMenu", { 0, 0, station }, true)
		menu.cleanup()
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "newmenu", { "StationConfigurationMenu", { 0, 0, station } })
		menu.cleanup()
	end
end

function menu.buttonStationOverview()
	local station = menu.componentSlot.component
	if C.IsComponentClass(menu.componentSlot.component, "buildstorage") then
		station = ConvertIDTo64Bit(GetComponentData(ConvertStringTo64Bit(tostring(menu.componentSlot.component)), "basestation")) or 0
	end

	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		Helper.closeMenuAndOpenNewMenu(menu, "StationOverviewMenu", { 0, 0, station }, true)
		menu.cleanup()
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "newmenu", { "StationOverviewMenu", { 0, 0, station } })
		menu.cleanup()
	end
end

function menu.buttonTeleport()
	C.TeleportPlayerTo(menu.componentSlot.component, false, menu.mode == "shipconsole", (menu.mode == "shipconsole") and menu.data.isplayerownedtarget)
	menu.onCloseElement("close")
end

function menu.buttonTrade(wareexchange, tradepartner, loop)
	tradepartner = tradepartner or ConvertStringTo64Bit(tostring(menu.componentSlot.component))
	trader = (#menu.selectedplayerships == 1) and ConvertStringTo64Bit(tostring(menu.selectedplayerships[1])) or nil

	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		Helper.closeMenuAndOpenNewMenu(menu, "MapMenu", { 0, 0, true, nil, nil, 'tradecontext', { tradepartner, nil, wareexchange, nil, loop, trader } }, true)
		menu.cleanup()
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "tradecontext", { tradepartner, nil, wareexchange, loop, trader } )
		menu.cleanup()
	end
end

function menu.buttonTravelMode(activate)
	if activate then
		C.StartPlayerActivity("travel")
	else
		local currentactivity = GetPlayerActivity()
		C.StopPlayerActivity(currentactivity)
	end
	menu.onCloseElement("close")
end

function menu.buttonVenturePatron()
	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		Helper.closeMenuAndOpenNewMenu(menu, "MapMenu", { 0, 0, true, nil, nil, 'venturepatroninfo', { ConvertStringTo64Bit(tostring(menu.componentSlot.component)) } }, true)
		menu.cleanup()
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "venturepatroninfo", { ConvertStringTo64Bit(tostring(menu.componentSlot.component)) } )
		menu.cleanup()
	end
end

function menu.buttonVentureReportShip()
	local convertedcomponent = ConvertStringTo64Bit(tostring(menu.componentSlot.component))
	local venturetransactionid = GetComponentData(convertedcomponent, "venturetransactionid")
	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		Helper.closeMenuAndOpenNewMenu(menu, "MapMenu", { 0, 0, true, nil, nil, 'venturereport', { "ship", "Offensive ship name", nil, nil, venturetransactionid } }, true) -- hardcoded text only visible in venture server moderator interface
		menu.cleanup()
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "venturereport", { "ship", "Offensive ship name", nil, nil, venturetransactionid } )
		menu.cleanup()
	end
end

function menu.buttonVentureReportUser()
	local convertedcomponent = ConvertStringTo64Bit(tostring(menu.componentSlot.component))
	local userid = GetComponentData(convertedcomponent, "ventureuserid")
	if menu.shown then
		if menu.interactMenuID then
			C.NotifyInteractMenuHidden(menu.interactMenuID, true)
		end
		Helper.closeMenuAndOpenNewMenu(menu, "MapMenu", { 0, 0, true, nil, nil, 'venturereport', { "user", "Offensive ship name", nil, nil, nil, userid } }, true) -- hardcoded text only visible in venture server moderator interface
		menu.cleanup()
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "venturereport", { "user", "Offensive ship name", nil, nil, nil, userid } )
		menu.cleanup()
	end
end

-- cheats

function menu.buttonOwnerCheat()
	C.MakePlayerOwnerOf(menu.componentSlot.component)
	if C.IsComponentClass(menu.componentSlot.component, "ship") and (not GetComponentData(ConvertStringTo64Bit(tostring(menu.componentSlot.component)), "isdeployable")) then
		C.CreateOrder(menu.componentSlot.component, "Wait", true)
		C.EnablePlannedDefaultOrder(menu.componentSlot.component, false)
	end

	if menu.shown then
		menu.onCloseElement("close")
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		Helper.returnFromInteractMenu(menu.currentOverTable, "refresh")
		menu.cleanup()
	end
end

function menu.buttonSatelliteCheat()
	local macro = GetWareData("satellite_mk2", "component")
	C.SpawnObjectAtPos(macro, menu.offsetcomponent, menu.offset)
	menu.onCloseElement("close")
end

function menu.buttonNavBeaconCheat()
	local macro = GetWareData("waypointmarker_01", "component")
	C.SpawnObjectAtPos(macro, menu.offsetcomponent, menu.offset)
	menu.onCloseElement("close")
end

function menu.buttonResourceProbeCheat()
	local macro = GetWareData("resourceprobe_01", "component")
	C.SpawnObjectAtPos(macro, menu.offsetcomponent, menu.offset)
	menu.onCloseElement("close")
end

function menu.buttonWarpCheat()
	C.MovePlayerToSectorPos(menu.offsetcomponent, menu.offset)
	menu.onCloseElement("close")
end

function menu.checkboxSubordinateGroupAttackOnSight(group, checked)
	C.SetSubordinateGroupAttackOnSight(menu.componentSlot.component, group, checked)
end

function menu.checkboxSubordinateGroupResupplyAtFleet(group, checked)
	C.SetSubordinateGroupResupplyAtFleet(menu.componentSlot.component, group, checked)
end

function menu.checkboxSubordinateGroupReinforceFleet(group, checked)
	C.SetSubordinateGroupReinforceFleet(menu.componentSlot.component, group, checked)
end

function menu.checkboxSubordinateGroupRespondToDistressCalls(group, checked)
	C.SetSubordinateGroupRespondToDistressCalls(menu.componentSlot.component, group, checked)
end

-- interact menu hooks

function menu.showInteractMenu(param)
	AddUITriggeredEvent(menu.name, "")
	menu.componentSlot = ffi.new("UIComponentSlot")
	menu.componentSlot.component = ConvertStringTo64Bit(tostring(param.component))
	AddUITriggeredEvent(menu.name, "id", ConvertStringTo64Bit(tostring(menu.componentSlot.component)))
	local connection = "connectionui"
	menu.connection = Helper.ffiNewString(connection)	-- store string here to keep it alive during lifetime of menu.componentSlot
	menu.componentSlot.connection = menu.connection
	menu.componentOrder = param.order
	menu.syncpoint = param.syncpoint
	menu.syncpointorder = param.syncpointorder
	menu.intersectordefencegroup = param.intersectordefencegroup
	menu.fleetunit = param.fleetunit
	menu.replacingcontrollable = param.replacingcontrollable
	menu.selectedfleetunit = param.selectedfleetunit
	menu.selectedreplacingcontrollable = param.selectedreplacingcontrollable
	menu.mission = param.mission
	menu.componentMissions = param.componentmissions
	menu.missionoffer = param.missionoffer
	menu.construction = param.construction
	menu.subordinategroup = param.subordinategroup
	menu.selectedplayerships = param.playerships
	menu.selectedotherobjects = param.otherobjects
	menu.selectedplayerdeployables = param.playerdeployables
	menu.playerSquad = menu.getPlayerSquad()
	menu.behaviourInspectionComponent = param.behaviourInspectionComponent
	menu.buildStationMode = param.buildStationMode
	menu.offsetcomponent = param.offsetcomponent
	menu.offset = param.offset
	menu.mouseX = param.mouseX
	menu.mouseY = param.mouseY

	menu.prepareData()
	menu.processSelectedPlayerShips()
	if menu.fleetunit == menu.selectedfleetunit then
		menu.selectedfleetunit = nil
		menu.selectedreplacingcontrollable = nil
	end
	menu.clearOrderQueueByDefault = ffi.string(C.GetOrderQueueOption()) == "clear"
	menu.clearOtherOrders = menu.clearOrderQueueByDefault

	Helper.setKeyBinding(menu, menu.hotkey)
	RegisterAddonBindings("ego_interactmenu")

	menu.display()
end

function menu.onShowMenu(_, _, serializedArg)
	C.SetTrackedMenuFullscreen(menu.name, false)
	if menu.param and (menu.param[3] == "shipconsole") then
		menu.mode = "shipconsole"
		menu.interactMenuID = nil
		menu.componentSlot = ffi.new("UIComponentSlot")
		menu.componentSlot.component = ConvertIDTo64Bit(menu.param[4])
		local connection = "connectionui"
		menu.connection = Helper.ffiNewString(connection)	-- store string here to keep it alive during lifetime of menu.componentSlot
		menu.componentSlot.connection = menu.connection
		menu.isdockedship = menu.param[5] == 1
	else
		menu.interactMenuID = tonumber(string.match(serializedArg, "%d+"))
		serializedArg = string.sub(serializedArg, string.find(serializedArg, ";") + 1)
		menu.componentSlot = ffi.new("UIComponentSlot")
		menu.componentSlot.component = ConvertStringTo64Bit(string.match(serializedArg, "%d+"))
		if C.IsSurfaceElement(menu.componentSlot.component) then
			menu.componentSlot.component = C.GetContextByClass(menu.componentSlot.component, "container", false)
		end
		local connection = string.sub(serializedArg, string.find(serializedArg, ";") + 1)
		menu.connection = Helper.ffiNewString(connection)	-- store string here to keep it alive during lifetime of menu.componentSlot
		menu.componentSlot.connection = menu.connection
		-- Handle mission offers
		local _, _, _, _, _, _, _, _, _, _, missionOfferID = GetMissionOfferAtConnection(ConvertStringTo64Bit(tostring(menu.componentSlot.component)), connection)
		if missionOfferID ~= nil then
			menu.missionoffer = tostring(missionOfferID)
		end
	end
	AddUITriggeredEvent(menu.name, "id", ConvertStringTo64Bit(tostring(menu.componentSlot.component)))

	local occupiedPlayerShip = C.GetPlayerOccupiedShipID()
	local toplevelcontainer = C.GetTopLevelContainer(C.GetPlayerID())
	if occupiedPlayerShip ~= 0 then
		menu.selectedplayerships = { ConvertStringTo64Bit(tostring(occupiedPlayerShip)) }
	elseif (menu.mode ~= "shipconsole") and (toplevelcontainer ~= 0) and C.IsComponentClass(toplevelcontainer, "ship") and GetComponentData(ConvertStringTo64Bit(tostring(toplevelcontainer)), "isplayerowned") then
		menu.selectedplayerships = { ConvertStringTo64Bit(tostring(toplevelcontainer)) }
	else
		menu.selectedplayerships = {}
	end
	menu.selectedotherobjects = {}
	menu.selectedplayerdeployables = {}
	menu.playerSquad = menu.getPlayerSquad()
	menu.prepareData()
	menu.processSelectedPlayerShips()

	if menu.interactMenuID then
		C.NotifyInteractMenuShown(menu.interactMenuID)
	end

	menu.display()
end

function menu.onShowMenuSound()
	-- no sound
end

function menu.hotkey(state, active)
	if state == "INPUT_STATE_ADDON_INTERACTMENU_KEEPQUEUE" then
		if menu.clearOrderQueueByDefault then
			menu.clearOtherOrders = not active
		else
			menu.clearOtherOrders = active
		end
	elseif state == "INPUT_STATE_ADDON_INTERACTMENU_MAKEPRIORITY" then
		menu.priorityOrderMode = active
	end
end

-- displaying the menu

function menu.display()
	menu.width = Helper.scaleX(config.width)

	local posX, posY = GetLocalMousePosition()
	if menu.mode == "shipconsole" then
		posX, posY = -menu.width / 2, 0
	end
	if posX == nil then
		-- gamepad case
		if menu.mouseX ~= nil then
			posX = menu.mouseX + Helper.viewWidth / 2
			posY = menu.mouseY + Helper.viewHeight / 2
		else
			local pos = C.GetCompSlotScreenPos(menu.componentSlot)
			posX = pos.x + Helper.viewWidth / 2
			posY = pos.y + Helper.viewHeight / 2
		end
	else
		posX = posX + Helper.viewWidth / 2
		posY = Helper.viewHeight / 2 - posY
	end
	menu.posX = posX
	menu.posY = posY

	menu.holomapcolor = Helper.getHoloMapColors()
	menu.prepareTexts()
	if not menu.prepareActions() then
		-- no actions found
		menu.onCloseElement("close")
		return
	end

	menu.draw()
end

function menu.draw()
	-- kuertee start: callback
	if menu.uix_callbacks["draw_on_start"] then
		for uix_id, uix_callback in pairs (menu.uix_callbacks["draw_on_start"]) do
			uix_callback(config)
		end
	end
	-- kuertee end: callback

	local width = menu.width
	if menu.subsection then
		width = 2 * width + Helper.borderSize
	end

	menu.frameX = menu.wasMonitorAdjusted and menu.wasMonitorAdjusted.x or math.max(0, menu.posX)
	menu.frameY = menu.wasMonitorAdjusted and menu.wasMonitorAdjusted.y or math.max(0, menu.posY)
	menu.frame = Helper.createFrameHandle(menu, {
		x = menu.frameX,
		y = 0,
		width = width + Helper.scrollbarWidth,
		height = menu.wasMonitorAdjusted and menu.wasMonitorAdjusted.height or nil,
		layer = config.layer,
		standardButtons = { close = true },
		standardButtonX = Helper.scrollbarWidth,
		autoFrameHeight = true,
		closeOnUnhandledClick = true,
		playerControls = true,
		startAnimation = false,
		blurBackground = false,
	})
	local frame = menu.frame

	local content_position = "left"
	local subsection_position = "right"
	if menu.subsection then
		if menu.forceSubSectionToLeft then
			-- content table is at the right border of a monitor -> subsection table goes to the left
			menu.frameX = menu.frameX - menu.width - Helper.borderSize
			content_position = "right"
			subsection_position = "left"
		elseif frame.properties.x + menu.width > Helper.viewWidth then
			-- content table is at the right border -> subsection table goes to the left
			menu.frameX = Helper.viewWidth - width - config.border
			content_position = "right"
			subsection_position = "left"
		elseif frame.properties.x + width > Helper.viewWidth then
			-- not enough space for the subsection table -> subsection table goes to the left
			menu.frameX = frame.properties.x - menu.width - Helper.borderSize
			content_position = "right"
			subsection_position = "left"
		else
			frame.properties.standardButtonX = frame.properties.standardButtonX + menu.width + Helper.borderSize
		end
	else
		if frame.properties.x + menu.width > Helper.viewWidth then
			menu.frameX = Helper.viewWidth - menu.width - config.border
		end
	end
	frame.properties.x = menu.frameX

	Helper.removeAllWidgetScripts(menu, config.layer)
	local contentTable = menu.createContentTable(frame, content_position)
	local subsectionTable
	if menu.subsection then
		subsectionTable = menu.createSubSectionTable(frame, subsection_position)
	end

	local height = contentTable:getFullHeight()
	if menu.frameY + height > Helper.viewHeight then
		menu.frameY = math.max(0, Helper.viewHeight - height - config.border)
	else
		if menu.mode == "shipconsole" then
			menu.frameY = Helper.viewHeight / 2 - height / 2
		end
	end
	frame.properties.y = menu.frameY
	if menu.subsection then
		local subsectionHeight = subsectionTable:getFullHeight()
		local toprowoffset = GetTopRow(menu.contentTable) - 1
		local scrolloffset = 0
		if toprowoffset > 1 then
			scrolloffset = Helper.scaleX(Helper.headerRow1Height) + Helper.borderSize
			toprowoffset = toprowoffset - 1
		end
		scrolloffset = scrolloffset + toprowoffset * (Helper.scaleY(config.rowHeight) + Helper.borderSize)
		subsectionTable.properties.y = menu.subsection.y - scrolloffset - subsectionHeight + Helper.scaleY(config.rowHeight)
		if subsectionTable.properties.y < 0 then
			local diff = -subsectionTable.properties.y
			menu.frameY = frame.properties.y - diff
			frame.properties.y = menu.frameY
			frame.properties.standardButtonY = diff
			contentTable.properties.y = diff
			subsectionTable.properties.y = 0
		end

		-- kuertee start: ensure overridden subsectionTable is not off screen
		if menu.uix_overrideSubSectionTableScript then
			local uix_y = frame.properties.y + subsectionTable.properties.y
			if uix_y < Helper.viewHeight * 0.5 then
				uix_y = Helper.viewHeight * 0.5 - subsectionHeight * 0.5
				subsectionTable.properties.y = uix_y - frame.properties.y
			end
		end
		-- kuertee end: ensure overridden subsectionTable is not off screen
	end

	local frameheight = frame:getUsedHeight()

	local mouseOutBoxExtension = {
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
	}

	-- in HUD prevent overlap with monitors (but do not update if we are showing a subsection, we do not want the interact menu to jump around)
	if menu.shown and (not menu.subsection) then
		--[[ comment this line to enable debug visualisation
		local visframe = Helper.createFrameHandle(menu, {
			x = 0,
			y = 0,
			width = Helper.viewWidth,
			height = Helper.viewHeight,
			layer = config.layer + 1,
			standardButtons = {  },
			playerControls = true,
			startAnimation = false,
			blurBackground = false,
		})--]]

		local monitors = {
			{ offsetid = "targetmonitor",	uianchorindex = 0 },
			{ offsetid = "radar",			uianchorindex = 2,		noright = true },
			{ offsetid = "messageticker",	uianchorindex = 3,		noright = true },
		}

		-- keep original frame position for comparision with new position to judge convenience
		local origFrameX, origFrameY = menu.frameX, menu.frameY
		local monitorexclusionzones = {}
		for _, monitor in ipairs(monitors) do
			-- get the monitor extents (in worldspace coordinates)
			local monitoroffset = C.GetMonitorExtents(monitor.offsetid)
			if (monitoroffset.width ~= 0) and (monitoroffset.height ~= 0) then
				-- get monitor extents in screen position coordinates
				local minX, maxX, minY, maxY = menu.getMonitorExtents(monitoroffset, monitor.uianchorindex, visframe)
				local monitorexclusionzone = {
					x = math.floor(minX),
					y = math.floor(minY),
					width = math.ceil(maxX - minX),
				}
				monitorexclusionzones[monitor.offsetid] = monitorexclusionzone

				if visframe then
					-- debug visualization
					local vistable = visframe:addTable(1, { tabOrder = 100, x = monitorexclusionzone.x, y = monitorexclusionzone.y, width = math.min(monitorexclusionzone.width, Helper.viewWidth - monitorexclusionzone.x), backgroundID = "solid", backgroundColor = Color["text_error"], highlightMode = "off" })
					local visrow = vistable:addRow(false, {})
					visrow[1]:createText(" ", { minRowHeight = Helper.viewHeight - monitorexclusionzone.y, scaling = false, x = 0 })
				end

				-- move interact menu out of exclusion zone
				menu.excludeMonitorZone(frame, monitorexclusionzone, width, frameheight, origFrameX, origFrameY, mouseOutBoxExtension, monitor.noright)
			end
		end

		-- check if we are still clipping into a monitor (due to Interact menu being too tall)
		for _, monitor in ipairs(monitors) do
			local monitorexclusionzone = monitorexclusionzones[monitor.offsetid]
			if monitorexclusionzone then
				-- are we overlapping this monitor horizontally?
				if ((menu.frameX > monitorexclusionzone.x) and (menu.frameX < (monitorexclusionzone.x + monitorexclusionzone.width))) or (((menu.frameX + width) > monitorexclusionzone.x) and ((menu.frameX + width) < (monitorexclusionzone.x + monitorexclusionzone.width))) then
					-- do we clip into it vertically?
					if menu.frameY + frameheight > monitorexclusionzone.y then
						frame.properties.height = monitorexclusionzone.y - menu.frameY
						frameheight = frame:getUsedHeight()
						menu.wasMonitorAdjusted.height = frame.properties.height
					end
				end
			end
		end

		if visframe then
			visframe:display()
		end
	end

	local xleft = frame.properties.x - Helper.viewWidth / 2
	local ytop = -frame.properties.y + Helper.viewHeight / 2
	local xright = xleft + width
	local ybottom = ytop - frameheight

	menu.mouseOutBox = {
		x1 = xleft   - config.mouseOutRange - mouseOutBoxExtension.left,
		x2 = xright  + config.mouseOutRange + mouseOutBoxExtension.right,
		y1 = ytop    + config.mouseOutRange + mouseOutBoxExtension.top,
		y2 = ybottom - config.mouseOutRange - mouseOutBoxExtension.bottom,
	}

	if GetControllerInfo() == "gamepad" and menu.mode ~= "shipconsole" then
		-- Prepare emulated mouse cursor when using gamepad:
		-- Find a good default cursor position, even if emulated mouse cursor is currently not visible.
		-- The menu auto-closes when the cursor is too far away from the menu, so make sure that it will be located within the menu frame.
		local posx, posy = GetLocalMousePosition()
		if posx and posy then
			-- Cursor is already on screen: Keep unchanged if possible, but move it inside the frame if it is outside
			if posx < xleft then
				posx = xleft
			elseif posx > xright then
				posx = xright
			end
			if posy > ytop then
				posy = ytop
			elseif posy < ybottom then
				posy = ybottom
			end
		else
			-- No mouse position available: Place default cursor position at the top of the frame (horizontally centered) for when the cursor becomes visible
			C.DeactivateMouseEmulation()		-- just to be safe (mouse emulation is most likely already disabled anyway)
			posx = (xleft + xright) / 2
			posy = ytop - Helper.headerRow1Height
		end
		C.SetMouseCursorPosition(posx, -posy)
	end

	-- kuertee start: callback
	if menu.uix_callbacks["draw_pre_frame_display"] then
		for uix_id, uix_callback in pairs (menu.uix_callbacks["draw_pre_frame_display"]) do
			uix_callback()
		end
	end
	-- kuertee end: callback

	frame:display()
end

function menu.getMonitorExtents(monitoroffset, uianchorindex, visframe)
	local minX, maxX, minY, maxY
	for i = 1, 4 do
		local offset = ffi.new("PosRot")
		if i == 1 then
			-- upper left corner
			offset.x = monitoroffset.x - monitoroffset.width / 2
			offset.y = monitoroffset.y + monitoroffset.height / 2
		elseif i == 2 then
			-- upper right corner
			offset.x = monitoroffset.x + monitoroffset.width / 2
			offset.y = monitoroffset.y + monitoroffset.height / 2
		elseif i == 3 then
			-- lower right corner
			offset.x = monitoroffset.x + monitoroffset.width / 2
			offset.y = monitoroffset.y - monitoroffset.height / 2
		elseif i == 4 then
			-- lower left corner
			offset.x = monitoroffset.x - monitoroffset.width / 2
			offset.y = monitoroffset.y - monitoroffset.height / 2
		end
		local anchoroffset = C.GetUIAnchorScreenPosition("monitors", uianchorindex, offset)
		minX = minX and math.min(anchoroffset.x, minX) or anchoroffset.x
		maxX = maxX and math.max(anchoroffset.x, maxX) or anchoroffset.x
		minY = minY and math.min(anchoroffset.y, minY) or anchoroffset.y
		maxY = maxY and math.max(anchoroffset.y, maxY) or anchoroffset.y

		if visframe then
			-- debug visualization
			local vistable = visframe:addTable(1, { tabOrder = 100 + i, x = anchoroffset.x, y = math.min(anchoroffset.y, Helper.viewHeight - 5), width = 5, backgroundID = "solid", backgroundColor = Color["text_warning"], highlightMode = "off", reserveScrollBar = false })
			local visrow = vistable:addRow(false, {})
			visrow[1]:createText(" ", { fontsize = 1, minRowHeight = 5, scaling = false, x = 0 })
		end
	end
	return minX, maxX, minY, maxY
end

function menu.excludeMonitorZone(frame, monitorexclusionzone, framewidth, frameheight, origFrameX, origFrameY, mouseOutBoxExtension, noright)
	local needschange = true
	-- check y coord first
	if menu.frameY + frameheight > monitorexclusionzone.y then
		if needschange and (menu.frameX < monitorexclusionzone.x) then
			-- clicked left of the monitor, check if overlapping
			if menu.frameX + framewidth > monitorexclusionzone.x + monitorexclusionzone.width then
				-- interact menu extends beyond the monitor on both sides, move it up
				local newY = monitorexclusionzone.y - frameheight
				mouseOutBoxExtension.bottom = origFrameY - newY
				menu.frameY = math.max(0, newY)
				needschange = false
			elseif menu.frameX + framewidth > monitorexclusionzone.x then
				-- overlapping with the monitor, flip to left from cursor
				if not menu.forceSubSectionToLeft then
					local newX = menu.frameX - framewidth
					-- make sure we have enough space left for a subsection on the left
					if newX > menu.width + Helper.borderSize then
						menu.frameX = newX
						needschange = false
						menu.forceSubSectionToLeft = true
					end
				else
					-- we already flipped to the left (from a previous monitor), move up now
					local newY = monitorexclusionzone.y - frameheight
					mouseOutBoxExtension.bottom = origFrameY - newY
					menu.frameY = math.max(0, newY)
					needschange = false
				end
			elseif menu.frameX + 2 * menu.width + Helper.borderSize > monitorexclusionzone.x then
				-- ok, but no space for subsection -> force to left
				needschange = false
				menu.forceSubSectionToLeft = true
			else
				needschange = false
			end
		end
		if needschange and (menu.frameX < monitorexclusionzone.x + monitorexclusionzone.width) then
			-- clicked inside the monitor or left to the monitor but no space on the left
			-- check whether to move left, up or right
			local newX1 = monitorexclusionzone.x - framewidth
			if newX1 < menu.width + Helper.borderSize then
				-- doesn't fit a potential subsection, make impossible
				newX1 = -1000000000
			end
			local newX2 = monitorexclusionzone.x + monitorexclusionzone.width
			if noright or (newX2 + framewidth > Helper.viewWidth) then
				-- doesn't fit, make impossible
				newX2 = 1000000000
			end
			local newY = monitorexclusionzone.y - frameheight

			local diffX1 = origFrameX - newX1
			local diffX2 = newX2 - origFrameX
			local diffY = origFrameY - newY

			if (diffX1 < diffX2) and (diffX1 < diffY) then
				-- moving left
				mouseOutBoxExtension.right = diffX1
				menu.frameX = newX1
				needschange = false
				menu.forceSubSectionToLeft = true
			elseif (not diffX1) or (diffX2 < diffX1) and (diffX2 < diffY) then
				-- moving right
				mouseOutBoxExtension.left = diffX2
				needschange = false
				menu.frameX = newX2
			elseif (diffY < diffX1) and (diffY < diffX2) then
				-- moving up
				mouseOutBoxExtension.bottom = diffY
				menu.frameY = math.max(0, newY)
				needschange = false
			end
		end
	end

	if not needschange then
		menu.wasMonitorAdjusted = { x = menu.frameX, y = menu.frameY }
		frame.properties.x = menu.frameX
		frame.properties.y = menu.frameY
	end
end

function menu.addSectionTitle(ftable, section, first)
	if first and (#menu.selectedplayerships > 0) then
		return 0
	end

	local convertedComponent = ConvertStringTo64Bit(tostring(menu.componentSlot.component))
	local commander
	if (convertedComponent ~= 0) and C.IsComponentClass(menu.componentSlot.component, "controllable") then
		commander = ConvertIDTo64Bit(GetCommander(convertedComponent))
	end

	local height = 0
	if section.text ~= "" then
		local addspacing = not first
		if section.id == "main_assignments_subsections" then
			addspacing = false
			if menu.subordinategroup then
				addspacing = true
			elseif menu.showPlayerInteractions or ((#menu.selectedplayerships == 0) and (not menu.shown)) then
				if (not commander) or (commander == 0) then
					addspacing = true
				end
			end
		end
		if addspacing then
			local row = ftable:addEmptyRow(config.rowHeight / 2)
			height = height + row:getHeight() + Helper.borderSize
		end
		local text = section.text
		if section.showloop and (menu.numorderloops > 0) then
			text = utf8.char(8734) .. " " .. text
		end

		local row = ftable:addRow(false, {  })
		if section.id == "main_assignments" then
			row[1]:createText(string.format(text, menu.texts.commanderShortName), { font = Helper.standardFontBold, mouseOverText = menu.texts.commanderName, titleColor = Color["row_title"] })
			row[4]:createText("[" .. GetComponentData(convertedComponent, "assignmentname") .. "]", { font = Helper.standardFontBold, halign = "right", height = Helper.subHeaderHeight, titleColor = Color["row_title"] })
		elseif section.id == "main_assignments_subsections" then
			if menu.subordinategroup then
				local selectiontext = menu.texts.selectedName
				local fullselectiontext = menu.texts.selectedFullNames
				if menu.groupShips and (#menu.groupShips > 0) then
					if menu.groupShips[1].component then
						selectiontext = GetComponentData(menu.groupShips[1].component, "name")
					else
						local unitinfo = C.GetFleetUnitInfo(menu.groupShips[1].fleetunit)
						selectiontext = ffi.string(unitinfo.name)
					end
					if #menu.groupShips > 1 then
						selectiontext = string.format(ReadText(1001, 7801), #menu.groupShips)
					end
					local color = menu.holomapcolor.playercolor
					local first = true
					fullselectiontext = ""
					for _, shipentry in ipairs(menu.groupShips) do
						fullselectiontext = fullselectiontext .. (first and "" or "\n") .. Helper.convertColorToText(color) .. shipentry.name .. " (" .. shipentry.objectid .. ")"
						first = false
					end
				end
				row[1]:createText(text, { font = Helper.standardFontBold, mouseOverText = fullselectiontext, titleColor = Color["row_title"] })
				row[4]:createText(selectiontext, { font = Helper.standardFontBold, halign = "right", color = menu.holomapcolor.playercolor, mouseOverText = fullselectiontext, height = Helper.subHeaderHeight, titleColor = Color["row_title"] })
			elseif menu.showPlayerInteractions or ((#menu.selectedplayerships == 0) and (not menu.shown)) then
				if (not commander) or (commander == 0) then
					row[1]:setColSpan(5):createText(ReadText(1010, 1), { font = Helper.standardFontBold, mouseOverText = fullselectiontext, titleColor = Color["row_title"] })
				end
			end
		elseif section.id == "player_interaction" then
			if not first then
				row[1]:createText(text, { font = Helper.standardFontBold, mouseOverText = text .. " " .. menu.texts.targetName, titleColor = Color["row_title"] })
				row[4]:createText(menu.texts.targetBaseName or menu.texts.targetShortName, { font = Helper.standardFontBold, halign = "right", color = menu.colors.target, mouseOverText = text .. " " .. menu.texts.targetName, height = Helper.subHeaderHeight, titleColor = Color["row_title"] })
			end
		elseif (section.id == "selected_orders_all") or (section.id == "selected_assignments_all") then
			row[1]:createText(text, { font = Helper.standardFontBold, mouseOverText = menu.texts.selectedFullNamesAll, titleColor = Color["row_title"] })
			row[4]:createText(menu.texts.selectedNameAll, { font = Helper.standardFontBold, halign = "right", color = menu.colors.selected, mouseOverText = menu.texts.selectedFullNamesAll, height = Helper.subHeaderHeight, titleColor = Color["row_title"] })
		elseif (section.id == "selected_orders") or (section.id == "trade_orders") then
			row[1]:createText(text, { font = Helper.standardFontBold, mouseOverText = menu.texts.selectedFullNames, titleColor = Color["row_title"] })
			row[4]:createText(menu.texts.selectedName, { font = Helper.standardFontBold, halign = "right", color = menu.colors.selected, mouseOverText = menu.texts.selectedFullNames, height = Helper.subHeaderHeight, titleColor = Color["row_title"] })
		elseif (section.id == "selected_assignments") or (section.id == "selected_change_assignments") then
			local selectiontext = menu.texts.selectedName
			local fullselectiontext = menu.texts.selectedFullNames

			if section.id == "selected_change_assignments" then
				if menu.shipswithcurrentcommander and (#menu.shipswithcurrentcommander > 0) then
					selectiontext = GetComponentData(menu.shipswithcurrentcommander[1], "name")
					if #menu.shipswithcurrentcommander > 1 then
						selectiontext = string.format(ReadText(1001, 7801), #menu.shipswithcurrentcommander)
					end
					local color = menu.holomapcolor.playercolor
					local first = true
					fullselectiontext = ""
					for _, ship in ipairs(menu.shipswithcurrentcommander) do
						fullselectiontext = fullselectiontext .. (first and "" or "\n") .. Helper.convertColorToText(color) .. GetComponentData(ship, "name") .. " (" .. ffi.string(C.GetObjectIDCode(ship)) .. ")"
						first = false
					end
				end
			end

			row[1]:createText(text, { font = Helper.standardFontBold, mouseOverText = fullselectiontext, titleColor = Color["row_title"] })
			row[4]:createText(selectiontext, { font = Helper.standardFontBold, halign = "right", color = menu.colors.selected, mouseOverText = fullselectiontext, height = Helper.subHeaderHeight, titleColor = Color["row_title"] })
		elseif section.id == "overrideorderoption" then
			row[1]:createText(ColorText["text_error"] .. text, { font = Helper.standardFontBold, mouseOverText = menu.texts.selectedFullNames, titleColor = Color["row_title"] })
			row[4]:createText(menu.texts.overrideordername, { font = Helper.standardFontBold, halign = "right", color = menu.colors.selected, mouseOverText = menu.texts.selectedFullNames, height = Helper.subHeaderHeight, titleColor = Color["row_title"] })
		else
			row[1]:setColSpan(5):createText(text, { font = Helper.standardFontBold, height = Helper.subHeaderHeight, titleColor = Color["row_title"] })
		end
		height = height + row:getHeight() + Helper.borderSize
	elseif section.id == "shipconsole" then
		if not first then
			local row = ftable:addEmptyRow(config.rowHeight / 2)
			height = height + row:getHeight() + Helper.borderSize
			local row = ftable:addRow(false, {  })
			row[1]:setColSpan(5):createText(ffi.string(C.GetComponentName(menu.isdockedship and C.GetContextByClass(menu.componentSlot.component, "dockingbay", false) or menu.componentSlot.component)), Helper.headerRowCenteredProperties)
			height = height + row:getHeight() + Helper.borderSize
		end
	end
	return height
end

function menu.createContentTable(frame, position)
	local x = 0
	if position == "right" then
		x = menu.width + Helper.borderSize
	end

	-- kuertee start: forceShowMenus: show main, interaction, custom_actions menu when no actions to show
	-- local uix_forceShowSections = {"main", "interaction", "custom_actions"}
	-- local uix_forceShowSections = {"interaction", "custom_actions"}
	local uix_forceShowSections = {"custom_actions"}
	-- Chem start: include converted root sections in force-show list
	if menu.uix_convertedRootSectionIds then
		for sectionId, _ in pairs(menu.uix_convertedRootSectionIds) do
			table.insert(uix_forceShowSections, sectionId)
		end
	end
	-- Chem end: include converted root sections in force-show list
	local uix_forceShowSections_isStationActions
	if #menu.selectedplayerships == 0 and #menu.selectedotherobjects > 0 then
		uix_forceShowSections_isStationActions = C.IsRealComponentClass(menu.selectedotherobjects[1], "station")
	end
	-- kuertee end: forceShowMenus: show main, interaction, custom_actions menu when no actions to show

	local ftable = frame:addTable(5, { tabOrder = menu.subsection and 2 or 1, x = x, width = menu.width, backgroundID = "solid", backgroundColor = Color["frame_background_semitransparent"], highlightMode = "offnormalscroll" })
	ftable:setDefaultCellProperties("text",   { minRowHeight = config.rowHeight, fontsize = config.entryFontSize, x = config.entryX })
	ftable:setDefaultCellProperties("button", { height = config.rowHeight })
	ftable:setDefaultCellProperties("checkbox", { height = config.rowHeight, width = config.rowHeight })
	ftable:setDefaultComplexCellProperties("button", "text", { fontsize = config.entryFontSize, x = config.entryX })
	ftable:setDefaultComplexCellProperties("button", "text2", { fontsize = config.entryFontSize, x = config.entryX })

	local text = menu.texts.targetShortName
	local color = menu.colors.target
	if menu.construction then
		text = menu.texts.constructionName
	end

	local modetext = ReadText(1001, 7804)
	if (not menu.syncpoint) and (not menu.syncpointorder) and (not menu.intersectordefencegroup) and (not menu.mission) and (not menu.missionoffer) and (not menu.fleetunit) and (not menu.selectedfleetunit) then
		if (not menu.showPlayerInteractions) and (#menu.selectedplayerships > 0) then
			if #menu.actions["selected_orders_all"] > 0 then
				modetext = ReadText(1001, 7804)
				text = menu.texts.selectedNameAll
			elseif #menu.actions["selected_orders"] > 0 then
				modetext = ReadText(1001, 7804)
				text = menu.texts.selectedName
			elseif #menu.actions["trade_orders"] > 0 then
				modetext = ReadText(1001, 7861)
				text = menu.texts.selectedName
			elseif #menu.actions["selected_assignments_all"] > 0 then
				modetext = ReadText(1001, 7886)
				text = menu.texts.selectedNameAll
			else
				-- fallback if no section is used (aka no interaction possible)
				text = menu.texts.selectedName
			end
			if menu.numorderloops > 0 then
				modetext = utf8.char(8734) .. " " .. modetext
			end
			color = menu.colors.selected
		elseif (#menu.selectedplayerships == 0) and (#menu.selectedotherobjects > 0) then
			modetext = ReadText(1001, 7804)

			-- kuertee start: forceShowMenus: show main, interaction, custom_actions menu when no actions to show
			if not uix_forceShowSections_isStationActions then
				text = menu.texts.otherName
			else
				text = GetComponentData(menu.selectedotherobjects[1], "name")
			end
			-- kuertee end: forceShowMenus: show main, interaction, custom_actions menu when no actions to show

			color = menu.colors.selected
		elseif (#menu.ventureships > 0) and (#menu.selectedplayerships == 0) then
			text = menu.texts.ventureName
			color = menu.colors.venture
		end
	end
	if text == nil then
		DebugError("Interact title text is nil [Florian]" ..
			"\n   targetShortName: " ..tostring(menu.texts.targetShortName) ..
			"\n   construction: " .. tostring(menu.construction) ..
			"\n   constructionName: " .. tostring(menu.texts.constructionName) ..
			"\n   selectedNameAll: " .. tostring(menu.texts.selectedNameAll) ..
			"\n   selectedName: " .. tostring(menu.texts.selectedName) ..
			"\n   otherName: " .. tostring(menu.texts.otherName) ..
			"\n   ventureName: " .. tostring(menu.texts.ventureName) ..
			"\n   #menu.selectedplayerships: " .. tostring(#menu.selectedplayerships) ..
			"\n   #menu.selectedotherobjects: " .. tostring(#menu.selectedotherobjects) ..
			"\n   #menu.ventureships: " .. tostring(#menu.ventureships) ..
			"\n   showPlayerInteractions: " .. tostring(menu.showPlayerInteractions) ..
			"\n   syncpoint: " .. tostring(menu.syncpoint) ..
			"\n   syncpointorder: " .. tostring(menu.syncpointorder) ..
			"\n   intersectordefencegroup: " .. tostring(menu.intersectordefencegroup) ..
			"\n   mission: " .. tostring(menu.mission) ..
			"\n   missionoffer: " .. tostring(menu.missionoffer) ..
			"\n   fleetunit: " .. tostring(menu.fleetunit) ..
			"\n   #menu.actions['selected_orders_all']: " .. tostring(#menu.actions["selected_orders_all"]) ..
			"\n   #menu.actions['selected_orders']: " .. tostring(#menu.actions["selected_orders"]) ..
			"\n   #menu.actions['trade_orders']: " .. tostring(#menu.actions["trade_orders"]) ..
			"\n   #menu.actions['selected_assignments_all']: " .. tostring(#menu.actions["selected_assignments_all"])
		)
		text = ""
	end

	-- need a min width here, otherwise column 3 gets a negative width if the mode text would fit into column 2
	local modetextwidth = math.ceil(math.max(0.2 * menu.width + 2 * Helper.borderSize, C.GetTextWidth(" " .. modetext .. " ", Helper.standardFontBold, Helper.scaleFont(Helper.standardFont, Helper.headerRow1FontSize, true))))
	local bordericonsize = Helper.scaleX(Helper.headerRow1Height)
	local borderwidth = math.ceil(math.max(bordericonsize, (menu.width - modetextwidth - 2 * Helper.borderSize) / 2))
	borderwidth = math.max(borderwidth, Helper.scaleX(config.rowHeight) + Helper.borderSize + 1)

	ftable:setColWidth(1, config.rowHeight)
	ftable:setColWidth(2, borderwidth - Helper.scaleX(config.rowHeight) - Helper.borderSize, false)
	ftable:setColWidth(4, math.ceil(0.4 * menu.width - borderwidth - Helper.borderSize), false)
	ftable:setColWidth(5, borderwidth, false)
	ftable:setDefaultBackgroundColSpan(1, 4)
	ftable:setDefaultColSpan(1, 3)
	ftable:setDefaultColSpan(4, 2)

	local height = 0
	if (((not menu.showPlayerInteractions) and (#menu.selectedplayerships > 0)) or ((#menu.selectedplayerships == 0) and (#menu.selectedotherobjects > 0))) and (not menu.syncpoint) and (not menu.syncpointorder) and (not menu.intersectordefencegroup) and (not menu.mission) and (not menu.missionoffer) and (not menu.fleetunit) and (not menu.selectedfleetunit) then
		-- modemarker
		local row = ftable:addRow(false, {  })
		row[1]:setBackgroundColSpan(5):setColSpan(2):createIcon("be_diagonal_01", { width = bordericonsize, height = bordericonsize, x = borderwidth - bordericonsize + Helper.borderSize, scaling = false, color = Color["row_background_blue_opaque"] })
		row[4]:setColSpan(1)
		row[3]:setColSpan(2)
		local width = row[3]:getColSpanWidth() + Helper.scrollbarWidth + Helper.borderSize
		row[3]:createIcon("solid", { height = bordericonsize, width = width, scaling = false, color = Color["row_background_blue_opaque"] }):setText(modetext, { font = Helper.headerRow1Font, fontsize = Helper.scaleFont(Helper.headerRow1Font, Helper.headerRow1FontSize, true), halign = "center", x = math.ceil((width - Helper.borderSize) / 2) })
		row[5]:setColSpan(1):createIcon("be_diagonal_02", { width = bordericonsize, height = bordericonsize, scaling = false, color = Color["row_background_blue_opaque"] })
		height = height + row:getHeight() + Helper.borderSize
	end
	-- title
	local row = ftable:addRow(false, {  })
	text = TruncateText(text, Helper.standardFontBold, Helper.scaleFont(Helper.standardFontBold, Helper.headerRow1FontSize), menu.width - Helper.scaleX(Helper.standardButtonWidth) - 2 * config.entryX)
	row[1]:setColSpan(5):createText(text, Helper.headerRowCenteredProperties)
	row[1].properties.color = color
	height = height + row:getHeight() + Helper.borderSize
	if (menu.subordinategroup or menu.intersectordefencegroup) and (#menu.selectedplayerships == 0) then
		row[1].properties.titleColor = nil
		local row = ftable:addRow(nil, {  })
		row[1]:setColSpan(5):createText(string.format(ReadText(1001, 8398), ReadText(20401, menu.subordinategroup or menu.intersectordefencegroup)), Helper.headerRowCenteredProperties)
		row[1].properties.color = color
	end

	-- kuertee start: distance tool
	if Helper.uix_distanceTool_distance or Helper.uix_distanceTool_jumps then
		local kuertee_dist, kuertee_text
		-- <t id="2957">Distance</t>
		if Helper.uix_distanceTool_distance then
			kuertee_dist = Helper.uix_distanceTool_distance / 1000.0
			kuertee_dist = math.floor (kuertee_dist * 100 + 0.5) / 100
			kuertee_text = ReadText(1001, 2957) .. ReadText(1001, 120) .. " " .. tostring(kuertee_dist) .. " " .. ReadText(1001, 108)
		elseif Helper.uix_distanceTool_jumps then
			-- <t id="101">Systems</t>
			-- <t id="103">Systems</t>
			kuertee_dist = Helper.uix_distanceTool_jumps
			if kuertee_dist == 1 then
				kuertee_text = ReadText(1001, 2957) .. ReadText(1001, 120) .. " " .. tostring(kuertee_dist) .. " " .. ReadText(20001, 101)
			else
				kuertee_text = ReadText(1001, 2957) .. ReadText(1001, 120) .. " " .. tostring(kuertee_dist) .. " " .. ReadText(20001, 103)
			end
		end
		row = ftable:addRow(false, {bgColor = Helper.color.transparent})
		row [1]:setColSpan(5):createText(kuertee_text, {halign = "center"})
	end
	-- kuertee end

	-- kuertee start: multi-rename
	local hasPlayerOwnedSelectedOtherObjects
	if menu.selectedotherobjects and #menu.selectedotherobjects > 0 then
		for _, object in ipairs(menu.selectedotherobjects) do
			if IsValidComponent(object) then
				local isplayerowned = GetComponentData(ConvertStringTo64Bit(tostring(object)), "isplayerowned")
				if isplayerowned then
					hasPlayerOwnedSelectedOtherObjects = true
					break
				end
			end
		end
	end
	if #menu.selectedplayerships > 0 or hasPlayerOwnedSelectedOtherObjects or #menu.selectedplayerdeployables > 0 then
		height = height + menu.uix_multiRename_addButton(ftable)
	end
	-- kuertee end: multi-rename

	-- entries
	local convertedComponent = ConvertStringTo64Bit(tostring(menu.componentSlot.component))
	local isonlinetarget
	if convertedComponent ~= 0 then
		isonlinetarget = GetComponentData(convertedComponent, "isonlineobject")
	end

	local skipped = false
	local skiporders = false
	if (not menu.syncpoint) and (not menu.syncpointorder) and (not menu.intersectordefencegroup) and (not menu.mission) and (not menu.missionoffer) and (not menu.fleetunit) and (not menu.selectedfleetunit) then
		if (#menu.selectedplayerships == 0) and (#menu.selectedotherobjects > 0) then
			-- show the player that they cannot do anything with their selection
			menu.noopreason = {}
			for _, selectedcomponent in ipairs(menu.selectedotherobjects) do
				if C.IsRealComponentClass(selectedcomponent, "ship") then
					local selected64 = ConvertStringTo64Bit(tostring(selectedcomponent))
					if GetComponentData(selected64, "isplayerowned") then
						if IsComponentConstruction(selected64) then
							-- player ship in construction
							menu.noopreason[1] = ReadText(1001, 11106)
						end
					else
						-- npc ship
						menu.noopreason[2] = ReadText(1001, 7852)
					end
				else
					-- station case
					menu.noopreason[3] = ReadText(1001, 11104)
				end
			end
			local reason = ""
			if menu.noopreason[1] then
				reason = menu.noopreason[1]
			end
			if menu.noopreason[2] then
				if reason ~= "" then
					reason = reason .. "\n"
				end
				reason = reason .. menu.noopreason[2]
			elseif menu.noopreason[3] then
				if reason ~= "" then
					reason = reason .. "\n"
				end
				reason = reason .. menu.noopreason[3]
			end

			local row = ftable:addRow(true, { bgColor = Color["row_background_unselectable"] })
			row[1]:setColSpan(5):createText(reason, { wordwrap = true, color = Color["text_inactive"] })
			skipped = true
		elseif isonlinetarget and menu.data.isplayerownedtarget then
			local row = ftable:addRow(true, { fixed = true, bgColor = Color["row_background_unselectable"] })
			row[1]:setColSpan(5):createText(ReadText(1001, 7868), { wordwrap = true, color = Color["text_inactive"] })
			skipped = true
		elseif (#menu.ventureships > 0) and (#menu.selectedplayerships == 0) then
			local row = ftable:addRow(true, { fixed = true, bgColor = Color["row_background_unselectable"] })
			row[1]:setColSpan(5):createText(ReadText(1001, 7868), { wordwrap = true, color = Color["text_inactive"] })
			skipped = true
		elseif (menu.numorderloops > 0) and (#menu.selectedplayerships ~= menu.numorderloops) then
			local row = ftable:addRow(true, { fixed = true, bgColor = Color["row_background_unselectable"] })
			row[1]:setColSpan(5):createText(ReadText(1001, 11108), { wordwrap = true, color = Color["text_inactive"] })
			skipped = true
		elseif (menu.numorderloops > 1) then
			skiporders = ReadText(1001, 11109)
		end
	end

	-- kuertee start: forceShowMenus: show main, interaction, custom_actions menu when no actions to show
	local uix_forceShowSections_skipped_orig = skipped
	skipped = false
	-- kuertee end: forceShowMenus: show main, interaction, custom_actions menu when no actions to show

	local first = not skipped
	for _, section in ipairs(config.sections) do
		if ((not skipped) or (section.skippable == false)) and ((not skiporders) or section.allowmultiloop) then
			-- kuertee start: callback
			local kUIX_isSectionValid = true
			if menu.uix_callbacks["createContentTable_getIsSectionValid"] then
				for uix_id, uix_callback in pairs (menu.uix_callbacks["createContentTable_getIsSectionValid"]) do
					kUIX_isSectionValid = uix_callback(section)
					if kUIX_isSectionValid ~= true then
						break
					end
				end
			end
			if kUIX_isSectionValid ~= true then
				goto createContentTable_skipSection
			end
			-- kuertee end: callback

			local pass = false
			if menu.showPlayerInteractions then
				if section.isplayerinteraction or (menu.shown and (not section.isorder)) then
					pass = true
				end
			elseif (section.isorder == nil) or (section.isorder == ((#menu.selectedplayerships > 0) or (menu.selectedfleetunit ~= nil))) then
				-- kuertee start: forceShowMenus: show main, interaction, custom_actions menu when no actions to show
				if not uix_forceShowSections_skipped_orig then
					pass = true
				end
				-- kuertee end: forceShowMenus: show main, interaction, custom_actions menu when no actions to show
			end

			-- kuertee start: forceShowMenus: show main, interaction, custom_actions menu when no actions to show
			if uix_forceShowSections_skipped_orig then
				if not pass then
					for _, uix_forceShowSection in ipairs(uix_forceShowSections) do
						if section.id == uix_forceShowSection then
							pass = true
							break
						end
					end
				end
			end
			-- kuertee end: forceShowMenus: show main, interaction, custom_actions menu when no actions to show

			-- kuertee start: always show interaction
			-- if (not pass) and section.id == "interaction" and (not menu.intersectordefencegroup) then
			--	pass = true
			-- end
			-- kuertee end: always show interaction

			-- kuertee start: don't show custom actions in position defense options
			if pass and section.id == "custom_actions" and menu.intersectordefencegroup then
				pass = false
			end
			-- kuertee end: don't show custom actions in position defense options

			if pass then
				-- chemodun start: allow a mix of actions and susections in groups
				local hastitle = false
				-- kuertee end: allow a mix of actions and susections in groups

				if section.subsections then
					-- chemodun start: allow a mix of actions and susections in groups
					-- local hastitle = false
					-- kuertee end: allow a mix of actions and susections in groups

					for _, subsection in ipairs(section.subsections) do
						-- kuertee start: callback
						local kUIX_isSubsectionValid = true
						if menu.uix_callbacks["createContentTable_getIsSubsectionValid"] then
							for uix_id, uix_callback in pairs (menu.uix_callbacks["createContentTable_getIsSubsectionValid"]) do
								kUIX_isSubsectionValid = uix_callback(subsection)
								if kUIX_isSubsectionValid ~= true then
									break
								end
							end
						end
						if kUIX_isSubsectionValid ~= true then
							goto createContentTable_skipSubsection
						end
						-- kuertee end: callback

						local hasactions = #menu.actions[subsection.id] > 0
						if (hasactions) or menu.forceSubSection[subsection.id] then
							if not hastitle then
								height = height + menu.addSectionTitle(ftable, section, first)
								first = false
								hastitle = true
							end

							-- chemodun start: menu subsection stack: text for path displaying
							-- local data = { id = subsection.id, y = height }
							local data = { id = subsection.id, y = height, text = subsection.text }
							-- chemodun end: menu subsection stack: text for path displaying

							local row = ftable:addRow(data, {  })
							local iconHeight = Helper.scaleY(config.rowHeight)
							local button = row[1]:setColSpan(5):createButton({
								bgColor = hasactions and Color["button_background_hidden"] or Color["button_background_inactive"],
								highlightColor = hasactions and Color["button_highlight_default"] or Color["button_highlight_inactive"],
								borderColor = Color["button_border_hidden"],
								mouseOverText = hasactions and "" or menu.forceSubSection[subsection.id],
								helpOverlayID = subsection.helpOverlayID,
								helpOverlayText = subsection.helpOverlayText,
								helpOverlayHighlightOnly = subsection.helpOverlayHighlightOnly,
							})
							button:setText((subsection.orderid and menu.orderIconText(subsection.orderid) or "") .. subsection.text):setText2(function () return menu.prioritytext2helper("\27[widget_arrow_right_01]", button.properties, menu.width, true) end, { halign = "right" })

							-- kuertee start: callback
							-- row[1].handlers.onClick = function () return menu.handleSubSectionOption(data, true) end
							row[1].handlers.onClick = function()
								if subsection.type == "uix_override_subsection_table" and (not menu.uix_overrideSubSectionTableScript) then
									menu.uix_overrideSubSectionTableScript = entry.script
									menu.refresh = true
								else
									local uix_isOverrideClickEvent
									if menu.uix_callbacks["interactMenu_clickSubsection"] then
										for uix_id, uix_callback in pairs (menu.uix_callbacks["interactMenu_clickSubsection"]) do
											uix_isOverrideClickEvent = uix_callback(menu.actions[subsection.id])
											if uix_isOverrideClickEvent then
												break
											end
										end
									end
									if not uix_isOverrideClickEvent then
										return menu.handleSubSectionOption(data, true)
									end
								end
							end
							-- kuertee end: callback

							height = height + row:getHeight() + Helper.borderSize
						end

						-- kuertee start: callback
						:: createContentTable_skipSubsection ::
						-- kuertee end: callback
					end

				-- chemodun start: allow a mix of actions and susections in groups
				-- elseif #menu.actions[section.id] > 0 then
				-- 	height = height + menu.addSectionTitle(ftable, section, first)
				end
				if #menu.actions[section.id] > 0 then
					if not hastitle then
						height = height + menu.addSectionTitle(ftable, section, first)
					end
				-- kuertee end: allow a mix of actions and susections in groups

					first = false
					local availabletextwidth
					if (section.id == "main") or (section.id == "selected_orders") or (section.id == "trade_orders") or (section.id == "selected_assignments") or (section.id == "player_interaction") or (section.id == "trade") then
						local maxtextwidth = 0
						for _, entry in ipairs(menu.actions[section.id]) do
							if not entry.hidetarget then
								maxtextwidth = math.max(maxtextwidth, C.GetTextWidth(entry.text .. " ", Helper.standardFont, Helper.scaleFont(Helper.standardFont, config.entryFontSize, true)))
							end
						end
						availabletextwidth = menu.width - maxtextwidth - 2 * Helper.scaleX(config.entryX) - Helper.borderSize
					end

					for _, entry in ipairs(menu.actions[section.id]) do
						-- kuertee start: callback
						local kUIX_isActionValid = true
						if menu.uix_callbacks["createContentTable_getIsActionValid"] then
							for uix_id, uix_callback in pairs (menu.uix_callbacks["createContentTable_getIsActionValid"]) do
								kUIX_isActionValid = uix_callback(entry)
								if kUIX_isActionValid ~= true then
									break
								end
							end
						end
						if kUIX_isActionValid ~= true then
							goto createContentTable_skipAction
						end
						-- kuertee end: callback

						if entry.active == nil then
							entry.active = true
						end
						local row = ftable:addRow(true, {  })
						if entry.checkbox ~= nil then
							row[1]:setColSpan(1):createCheckBox(entry.checkbox, { active = entry.active, mouseOverText = entry.mouseOverText })
							row[1].properties.uiTriggerID = entry.type
							row[2]:setColSpan(4):createText(entry.text, {
								color = entry.active and Color["text_normal"] or Color["text_inactive"],
								mouseOverText = entry.mouseOverText,
								helpOverlayID = entry.helpOverlayID,
								helpOverlayText = entry.helpOverlayText,
								helpOverlayHighlightOnly = entry.helpOverlayHighlightOnly,
							})
						else
							local button = row[1]:setColSpan(5):createButton({
								bgColor = entry.active and Color["button_background_hidden"] or Color["button_background_inactive"],
								highlightColor = entry.active and Color["button_highlight_default"] or Color["button_highlight_inactive"],
								borderColor = Color["button_border_hidden"],
								mouseOverText = entry.mouseOverText,
								helpOverlayID = entry.helpOverlayID,
								helpOverlayText = entry.helpOverlayText,
								helpOverlayHighlightOnly = entry.helpOverlayHighlightOnly,
							}):setText(entry.text, { color = entry.active and Color["text_normal"] or Color["text_inactive"] })
							button.properties.uiTriggerID = entry.type
							if (section.id == "selected_orders") or (section.id == "trade_orders") or (section.id == "selected_assignments") or (section.id == "player_interaction") or (section.id == "trade") then
								if (not entry.hidetarget) or entry.prioritysupported then
									local text2 = " "
									if entry.text2 then
										text2 = entry.text2
									elseif not entry.hidetarget then
										if ((section.id == "trade_orders") or (section.id == "trade") or (section.id == "player_interaction")) and entry.buildstorage then
											text2 = menu.texts.buildstorageName
										else
											text2 = menu.texts.targetBaseName or menu.texts.targetShortName
										end
									end
									if entry.prioritysupported then
										local loctext2 = text2
										text2 = function () return menu.prioritytext2helper(loctext2, button.properties, availabletextwidth) end
									else
										text2 = TruncateText(text2, button.properties.text.font, Helper.scaleFont(button.properties.text.font, button.properties.text.fontsize, button.properties.scaling), availabletextwidth)
									end
									button:setText2(text2, { halign = "right", color = menu.colors.target })
									if (entry.mouseOverText == nil) or (entry.mouseOverText == "") then
										button.properties.mouseOverText = entry.text .. " " .. (entry.buildstorage and menu.texts.buildstorageFullName or menu.texts.targetName)
									end
								end
							elseif (section.id == "main") then
								if entry.text2 then
									local text2 = entry.text2
									text2 = TruncateText(text2, button.properties.text.font, Helper.scaleFont(button.properties.text.font, button.properties.text.fontsize, button.properties.scaling), availabletextwidth)
									button:setText2(text2, { halign = "right", color = menu.colors.target })
								end
							end
						end
						if entry.active then
							-- kuertee start: callback
							-- row[1].handlers.onClick = entry.script
							row[1].handlers.onClick = function(...)
								if entry.type == "uix_override_subsection_table" and (not menu.uix_overrideSubSectionTableScript) then
									menu.uix_overrideSubSectionTableScript = entry.script
									menu.refresh = true
								else
									local uix_isOverrideClickEvent
									if menu.uix_callbacks["interactMenu_clickAction"] then
										for uix_id, uix_callback in pairs (menu.uix_callbacks["interactMenu_clickAction"]) do
											uix_isOverrideClickEvent = uix_callback(entry)
											if uix_isOverrideClickEvent then
												break
											end
										end
									end
									if not uix_isOverrideClickEvent then
										entry.script(...)
									end
								end
							end
							-- kuertee end: callback

						end
						height = height + row:getHeight() + Helper.borderSize

						-- kuertee start: callback
						:: createContentTable_skipAction ::
						-- kuertee end: callback
					end
				end
			end


			-- kuertee start: callback
			:: createContentTable_skipSection ::
			-- kuertee end: callback
		end
	end
	if skiporders then
		local row = ftable:addEmptyRow(config.rowHeight / 2)

		local row = ftable:addRow(true, { fixed = true })
		row[1]:setColSpan(5):createText(utf8.char(8734) .. " " .. ReadText(1001, 16), { font = Helper.standardFontBold, titleColor = Color["row_title"] })

		local row = ftable:addRow(true, { fixed = true, bgColor = Color["row_background_unselectable"] })
		row[1]:setColSpan(5):createText(skiporders, { wordwrap = true, color = Color["text_inactive"] })
	elseif first then
		local row = ftable:addRow(true, {  })
		local button = row[1]:setColSpan(5):createButton({ active = false, bgColor = Color["button_background_inactive"], borderColor = Color["button_border_hidden"] }):setText("---", { halign = "center", color = Color["text_error"] })
	end

	ftable:setSelectedRow(menu.selectedRows.contentTable)
	ftable:setTopRow(menu.topRows.contentTable)
	menu.selectedRows.contentTable = nil
	menu.topRows.contentTable = nil

	return ftable
end

-- kuertee start: multi-rename
local uix_multiRename_objects
function menu.uix_multiRename_addButton(ftable)
	uix_multiRename_objects = menu.uix_multiRename_getObjects()
	local height = 0
	if #uix_multiRename_objects > 1 then
		local iconHeight = Helper.scaleY(config.rowHeight)
		local row = ftable:addRow(true, {  })
		local button = row[1]:setColSpan(5):createButton({
			active = true,
			bgColor = Color["button_background_inactive"],
			highlightColor = Color["button_highlight_default"],
		}):setText(ReadText(101475, 104))
		local text2 = string.format(ReadText(1001, 11105), #uix_multiRename_objects)
		button:setText2(text2, { halign = "right", color = menu.colors.target })
		row[1].handlers.onClick = function () return menu.buttonRename(nil, true) end
		height = height + row:getHeight() + Helper.borderSize
	end
	return height
end
-- kuertee end: multi-rename

function menu.prioritytext2helper(text, buttonproperties, availabletextwidth, infront)
	local prioritytext = ColorText["interactmenu_queueorder"] .. "\27[order_queue]\27X"
	if menu.clearOtherOrders then
		if menu.priorityOrderMode then
			prioritytext = ColorText["holomap_order_priority_active"] .. "\27[warning]\27X"
		else
			prioritytext = ""
		end
	elseif menu.priorityOrderMode then
		prioritytext = ColorText["holomap_order_priority_active"] .. "\27[warning]\27[order_queue]\27X"
	end
	if prioritytext ~= "" then
		if infront then
			prioritytext = prioritytext .. " "
		else
			prioritytext = " " .. prioritytext
		end
	end
	local iconwidth = C.GetTextWidth(prioritytext, buttonproperties.text.font, Helper.scaleFont(buttonproperties.text.font, buttonproperties.text.fontsize, buttonproperties.scaling))
	local truncatedtext = TruncateText(text, buttonproperties.text.font, Helper.scaleFont(buttonproperties.text.font, buttonproperties.text.fontsize, buttonproperties.scaling), availabletextwidth - iconwidth)
	if infront then
		return prioritytext .. truncatedtext
	else
		return truncatedtext .. prioritytext
	end
end

function menu.createSubSectionTable(frame, position)
	-- kuertee start: override subsection table
	if menu.uix_overrideSubSectionTableScript then
		local ftable = menu.uix_overrideSubSectionTableScript(frame, position)
		if ftable then
			local row = ftable:addRow(nil, {})
			row[1]:setColSpan(ftable.numcolumns):createText("")
			menu.uix_addSubsectionStackNavigation(ftable)
			return ftable
		end
	end
	-- kuertee end: override subsection table

	local x = 0
	if position == "right" then
		x = menu.width + Helper.borderSize
	end

	local ftable = frame:addTable(2, { tabOrder = 1, x = x, width = menu.width, backgroundID = "solid", backgroundColor = Color["frame_background_semitransparent"], highlightMode = "offnormalscroll" })
	ftable:setDefaultCellProperties("text",   { minRowHeight = config.rowHeight, fontsize = config.entryFontSize, x = config.entryX })
	ftable:setDefaultCellProperties("button", { height = config.rowHeight })
	ftable:setDefaultComplexCellProperties("button", "text", { fontsize = config.entryFontSize, x = config.entryX })
	ftable:setDefaultComplexCellProperties("button", "text2", { fontsize = config.entryFontSize, x = config.entryX })
	ftable:setColWidthPercent(2, 40)
	ftable:setDefaultBackgroundColSpan(1, 2)

	-- kuertee start: extra content at top
	if menu.uix_callbacks["createSubSectionTable_add_content_at_top"] then
		for uix_id, uix_callback in pairs (menu.uix_callbacks["createSubSectionTable_add_content_at_top"]) do
			uix_callback(ftable)
		end
	end
	-- kuertee end: extra content at top

	menu.uix_addSubsectionStackNavigation(ftable)

	for _, entry in ipairs(menu.actions[menu.subsection.id]) do
		if entry.active == nil then
			entry.active = true
		end

		-- chemodun start: menu subsection stack: sub-subsection group navigation
		if entry.isgroup then
			local haschildren = menu.actions[entry.groupId] and #menu.actions[entry.groupId] > 0
			local data = { id = entry.groupId, y = menu.subsection.y, text = entry.text }
			local iconHeight = Helper.scaleY(config.rowHeight)
			row = ftable:addRow(data, {})
			local button = row[1]:setColSpan(2):createButton({
				active = entry.active and haschildren,
				bgColor = (entry.active and haschildren) and Color["button_background_hidden"] or Color["button_background_inactive"],
				highlightColor = (entry.active and haschildren) and Color["button_highlight_default"] or Color["button_highlight_inactive"],
				mouseOverText = entry.mouseOverText,
			}):setText(entry.text):setIcon("table_arrow_inv_right", { scaling = false, width = iconHeight, height = iconHeight, x = menu.width - iconHeight })
			if entry.active and haschildren then
				row[1].handlers.onClick = function()
					-- kuertee start: cap nesting depth at 10 stack frames
					if #menu.subsectionStack < 10 then
						table.insert(menu.subsectionStack, menu.subsection)
						menu.subsection = data
						menu.pendingSubSection = nil
						menu.refresh = true
					end
					-- kuertee end: cap nesting depth at 10 stack frames
				end
			end
		else
		-- chemodun end: menu subsection stack: sub-subsection group navigation

			row = ftable:addRow(true, {  })
			local maxtextwidth = 0
			if entry.text2 then
				local text2 = entry.text2
				if type(text2) == "function" then
					text2 = text2()
				end
				maxtextwidth = C.GetTextWidth(text2 .. " ", entry.text2font or Helper.standardFont, Helper.scaleFont(Helper.standardFont, config.entryFontSize, true))
			end
			local availabletextwidth = menu.width - maxtextwidth - 2 * Helper.scaleX(config.entryX) - Helper.borderSize

			local button = row[1]:setColSpan(2):createButton({
				active = entry.active,
				bgColor = entry.active and Color["button_background_hidden"] or Color["button_background_inactive"],
				borderColor = Color["button_border_hidden"],
				helpOverlayID = entry.helpOverlayID,
				helpOverlayText = entry.helpOverlayText,
				helpOverlayHighlightOnly = entry.helpOverlayHighlightOnly,
			})
			button.properties.uiTriggerID = entry.type
			local text = TruncateText(entry.text, button.properties.text.font, Helper.scaleFont(button.properties.text.font, button.properties.text.fontsize, button.properties.scaling), availabletextwidth)
			if entry.mouseOverText then
				button.properties.mouseOverText = entry.mouseOverText
			elseif text ~= entry.text then
				button.properties.mouseOverText = entry.text
			end
			button:setText(text, { color = entry.active and Color["text_normal"] or Color["text_inactive"] })

			-- kuertee start: callback
			-- row[1].handlers.onClick = entry.script
			row[1].handlers.onClick = function(...)
				if entry.type == "uix_override_subsection_table" and (not menu.uix_overrideSubSectionTableScript) then
					menu.uix_overrideSubSectionTableScript = entry.script
					menu.refresh = true
				else
					local uix_isOverrideClickEvent
					if menu.uix_callbacks["interactMenu_clickAction"] then
						for uix_id, uix_callback in pairs (menu.uix_callbacks["interactMenu_clickAction"]) do
							uix_isOverrideClickEvent = uix_callback(entry)
							if uix_isOverrideClickEvent then
								break
							end
						end
					end
					if not uix_isOverrideClickEvent then
						entry.script(...)
					end
				end
			end
			-- kuertee end: callback

			if entry.text2 then
				button:setText2(entry.text2, { halign = "right", color = entry.active and Color["text_normal"] or Color["text_inactive"], font = entry.text2font or Helper.standardFont })
			end

			-- kuertee start: extra content after entry
			if menu.uix_callbacks["createSubSectionTable_add_content_at_entry"] then
				for uix_id, uix_callback in pairs (menu.uix_callbacks["createSubSectionTable_add_content_at_entry"]) do
					uix_callback(ftable, entry)
				end
			end
			-- kuertee end: extra content after entry

		-- chemodun start: menu subsection stack: sub-subsection group navigation
		end
		-- chemodun end: menu subsection stack: sub-subsection group navigation

	end

	-- kuertee start: extra content at bottom
	if menu.uix_callbacks["createSubSectionTable_add_content_at_bottom"] then
		for uix_id, uix_callback in pairs (menu.uix_callbacks["createSubSectionTable_add_content_at_bottom"]) do
			uix_callback(ftable)
		end
	end
	-- kuertee end: extra content at bottom

	return ftable
end

-- helpers

function menu.getPlayerSquad()
	local playerSquad = {}

	local playerOccupiedShip = C.GetPlayerOccupiedShipID()
	if (playerOccupiedShip ~= 0) then
		local locplayersubordinates = GetSubordinates(ConvertStringTo64Bit(tostring(playerOccupiedShip)), nil, true)
		for _, subordinate in ipairs(locplayersubordinates) do
			playerSquad[ConvertIDTo64Bit(subordinate)] = true
			--print("inserting: " .. ConvertIDTo64Bit(subordinate))
		end
	end

	return playerSquad
end

function menu.getSubordinatesInGroups(commander, isstation, assignment, singlegroup)
	local groups = {}
	for group = 1, isstation and 5 or 10 do
		local locassignment = ffi.string(C.GetSubordinateGroupAssignment(commander, group))
		local process
		if assignment then
			process = assignment == locassignment
		else
			process = locassignment ~= ""
		end
		if process then
			local numsubordinates = C.GetNumSubordinatesOfGroup(commander, group)
			if numsubordinates > 0 then
				local subordinates = ffi.new("UniverseID[?]", numsubordinates)
				numsubordinates = C.GetSubordinatesOfGroup(subordinates, numsubordinates, commander, group)
				if numsubordinates > 0 then
					for i = 0, numsubordinates - 1 do
						local component = ConvertStringToLuaID(tostring(subordinates[i]))
						-- filter out subordinates that are actually subordinates of a fleetunit, we want to show the fleetunit instead
						local commander = C.GetCommander(subordinates[i], 0)
						if commander.controllableid ~= 0 then
							groups[group] = groups[group] or { assignment = locassignment, subordinates = {} }
							table.insert(groups[group].subordinates, { component = component, name = GetComponentData(component, "name"), objectid = ffi.string(C.GetObjectIDCode(subordinates[i])) })
						end
					end
				end
			end

			local n = C.GetNumControllableSubordinateFleetUnits(commander, group)
			if n > 0 then
				groups[group] = groups[group] or { assignment = locassignment, subordinates = {} }
				local buf = ffi.new("FleetUnitID[?]", n)
				n = C.GetControllableSubordinateFleetUnits(buf, n, commander, group)
				local fleetunits = {}
				for i = 0, n - 1 do
					table.insert(fleetunits, buf[i])
				end

				for _, fleetunit in ipairs(fleetunits) do
					local unitinfo = C.GetFleetUnitInfo(fleetunit)
					table.insert(groups[group].subordinates, { fleetunit = fleetunit, name = ffi.string(unitinfo.name), objectid = ffi.string(unitinfo.idcode) })
				end
			end

			if groups[group] then
				table.sort(groups[group].subordinates, Helper.sortNameAndObjectID)
				if singlegroup then
					break
				end
			end
		end
	end
	return groups
end

function menu.getSubordinatesInFleetUnitGroups(commanderfleetunit, assignment, singlegroup)
	local groups = {}
	for group = 1, 10 do
		local locassignment = ffi.string(C.GetFleetUnitSubordinateGroupAssignment(commanderfleetunit, group))
		local process
		if assignment then
			process = assignment == locassignment
		else
			process = locassignment ~= ""
		end
		if process then
			local numsubordinates = C.GetNumFleetUnitSubordinates(commanderfleetunit, group)
			if numsubordinates > 0 then
				local subordinates = ffi.new("UniverseID[?]", numsubordinates)
				numsubordinates = C.GetFleetUnitSubordinates(subordinates, numsubordinates, commanderfleetunit, group)
				if numsubordinates > 0 then
					groups[group] = { assignment = locassignment, subordinates = {} }
					for i = 0, numsubordinates - 1 do
						local component = ConvertStringToLuaID(tostring(subordinates[i]))
						table.insert(groups[group].subordinates, { component = component, name = GetComponentData(component, "name"), objectid = ffi.string(C.GetObjectIDCode(subordinates[i])) })
					end
					table.sort(groups[group].subordinates, Helper.sortNameAndObjectID)
					if singlegroup then
						break
					end
				end
			end

			local num_fleetunits = C.GetNumFleetUnitSubordinateFleetUnits(commanderfleetunit, group)
			if num_fleetunits > 0 then
				groups[group] = groups[group] or { assignment = locassignment, subordinates = {} }
				local buf_fleetunits = ffi.new("FleetUnitID[?]", num_fleetunits)
				num_fleetunits = C.GetFleetUnitSubordinateFleetUnits(buf_fleetunits, num_fleetunits, commanderfleetunit, group)
				local fleetunits = {}
				for i = 0, num_fleetunits - 1 do
					table.insert(fleetunits, buf_fleetunits[i])
				end

				for _, fleetunitsubordinate in ipairs(fleetunits) do
					local unitinfo = C.GetFleetUnitInfo(fleetunitsubordinate)
					table.insert(groups[group].subordinates, { fleetunit = fleetunitsubordinate, name = ffi.string(unitinfo.name), objectid = ffi.string(unitinfo.idcode) })
				end
			end

			if groups[group] then
				table.sort(groups[group].subordinates, Helper.sortNameAndObjectID)
				if singlegroup then
					break
				end
			end
		end
	end
	return groups
end

function menu.setOrderImmediate(component, orderidx)
	local newidx = 1
	if not C.AdjustOrder(component, orderidx, newidx, true, false, true) then
		newidx = 2
	end
	C.AdjustOrder(component, orderidx, newidx, true, false, false)
end

function menu.handleSubSectionOption(data, skipdelay)
	-- chemodun start: menu subsection stack: clear subsection stack on any root-panel navigation
	menu.subsectionStack = {}
	-- chemodun end: menu subsection stack: clear subsection stack on any root-panel navigation

	if type(data) == "table" then
		if ((not menu.pendingSubSection) and ((not menu.subsection) or (menu.subsection.id ~= data.id))) or (menu.pendingSubSection and ((type(menu.pendingSubSection) ~= "table") or (menu.pendingSubSection.id ~= data.id))) then
			if #menu.actions[data.id] > 0 then
				if skipdelay then
					menu.subsection = data
				else
					if (not menu.subsection) or (menu.subsection.id ~= data.id) then
						menu.pendingSubSection = data
					else
						menu.pendingSubSection = nil
					end
				end
			else
				if skipdelay then
					menu.subsection = nil
				else
					menu.pendingSubSection = -1
				end
			end
			if skipdelay then
				menu.pendingSubSection = nil
				menu.refresh = true
			else
				menu.lastSubSectionTime = getElapsedTime()
			end
		end
	else
		if type(menu.subsection) == "table" then
			if skipdelay then
				menu.subsection = nil
				menu.pendingSubSection = nil
				menu.refresh = true
			else
				menu.pendingSubSection = -1
				menu.lastSubSectionTime = getElapsedTime()
			end
		end
	end
end

function menu.processSelectedPlayerShips()
	local convertedComponent = ConvertStringTo64Bit(tostring(menu.componentSlot.component))
	local istargetatdockrelation, istargetdockingenabled = false, false, false
	if convertedComponent ~= 0 then
		istargetatdockrelation, istargetdockingenabled = GetComponentData(convertedComponent, "isplayerowned", "isdock", "isdockingenabled")
		iscontrollable = C.IsComponentClass(menu.componentSlot.component, "controllable")
	end
	local playercontainer = C.GetPlayerContainerID()
	local convertedPlayerContainer
	if playercontainer ~= 0 then
		convertedPlayerContainer = ConvertStringTo64Bit(tostring(playercontainer))
	end
	local occupiedPlayerShip = ConvertStringTo64Bit(tostring(C.GetPlayerOccupiedShipID()))

	menu.possibleorders = {
		["Attack"] = false,
		["AttackInRange"] = false,
		["Board"] = false,
		["Collect"] = false,
		["CollectDeployables"] = false,
		["CollectDropsInRadius"] = false,
		["CollectLockbox"] = false,
		["DeployObjectAtPosition"] = false,
		["DockAndWait"] = false,
		["Explore"] = false,
		["ExploreUpdate"] = false,
		["Flee"] = false,
		["Follow"] = false,
		["MiningPlayer"] = false,
		["MoveWait"] = false,
		["Player_DockToTrade"] = false,
		["ProtectStation"] = false,
		["Repair"] = false,
		["RescueInRange"] = false,
		["RescueShip"] = false,
		["SalvageCrush"] = false,
		["SalvageCollect"] = false,
		["SalvageDeliver"] = false,
		["SalvageDeliver_NoTrade"] = false,
		["SalvageInRadius"] = false,
		["TacticalOrder"] = false,
	}
	menu.orderdefs = {}
	menu.loopableorders = {}
	local n = C.GetNumOrderDefinitions()
	local buf = ffi.new("OrderDefinition[?]", n)
	n = C.GetOrderDefinitions(buf, n)
	for i = 0, n - 1 do
		local id = ffi.string(buf[i].id)
		menu.orderdefs[id] = { name = ffi.string(buf[i].name), icon = ffi.string(buf[i].icon), description = ffi.string(buf[i].description) }
		menu.loopableorders[id] = C.IsOrderLoopable(id)
	end

	menu.numdockingpossible = 0
	menu.numshowroomdockingpossible = 0
	menu.numassignableships = 0
	menu.numassignableminingships = 0
	menu.numassignableresupplyships = 0
	menu.numassignabletugs = 0
	menu.numremovableorders = 0
	menu.numremovabledefaultorders = 0
	menu.numwaitingforsignal = 0
	menu.numdockingatplayerpossible = 0
	menu.numshipswithcommander = 0
	menu.numhaveturret = 0
	menu.numshipsexcludingspacesuits = 0
	menu.ventureships = {}
	menu.numorderloops = 0
	menu.dockingerrors = {}
	menu.shipswithcurrentcommander = {}

	for i = #menu.selectedplayerships, 1, -1 do
		local ship = menu.selectedplayerships[i]

		local isdocked, isdocking, hasturret, isonlineobject, classid = GetComponentData(ship, "isdocked", "isdocking", "hasturret", "isonlineobject", "classid")
		if (not C.IsUnit(ship)) and (not isonlineobject) then
			local commander = Helper.isComponentClass(classid, "controllable") and ConvertIDTo64Bit(GetCommander(ship)) or nil
			-- check commander
			if commander then
				menu.numshipswithcommander = menu.numshipswithcommander + 1
				if commander == convertedComponent then
					table.insert(menu.shipswithcurrentcommander, ship)
				end
			end
			-- check turrets
			if hasturret then
				menu.numhaveturret = menu.numhaveturret + 1
			end
			-- check order removal
			local numorders = C.GetNumOrders(ship)
			local currentorders = ffi.new("Order[?]", numorders)
			numorders = C.GetOrders(currentorders, numorders, ship)
			for i = numorders, 1, -1 do
				if (i == 1) and ((ffi.string(currentorders[0].orderdef) == "DockAndWait") and (isdocked or isdocking)) then
					-- do nothing - removing the dock order would create an undock order ... rather have the ship stay put [Nick]
				else
					if C.RemoveOrder(ship, i, false, true) then
						menu.numremovableorders = menu.numremovableorders + 1
						break
					end
					local currentdefaultorder = ffi.new("Order")
					if C.GetDefaultOrder(currentdefaultorder, ship) then
						if (ffi.string(currentdefaultorder.orderdef) ~= "Wait") and (ffi.string(currentdefaultorder.orderdef) ~= "DockAndWait") then
							menu.numremovabledefaultorders = menu.numremovabledefaultorders + 1
							break
						end
					end
					if commander and (commander ~= 0) and (commander ~= occupiedPlayerShip) then
						menu.numremovabledefaultorders = menu.numremovabledefaultorders + 1
						break
					end
				end
			end
		end

		if ship == menu.componentSlot.component then
			table.remove(menu.selectedplayerships, i)

			-- kuertee start: multi-rename
			menu.uix_multiRename_removedActionTarget = ship
			-- kuertee end: multi-rename

		elseif C.GetFleetUnit(ship) == menu.fleetunit then
			table.remove(menu.selectedplayerships, i)
		elseif C.IsUnit(ship) then
			table.remove(menu.selectedplayerships, i)
		elseif isonlineobject then
			table.insert(menu.ventureships, ship)
			table.remove(menu.selectedplayerships, i)
		else
			-- Check orders
			for orderid, value in pairs(menu.possibleorders) do
				if not value then
					if C.IsOrderSelectableFor(orderid, ship) then
						menu.possibleorders[orderid] = true
					end
				end
			end

			local hasloop = ffi.new("bool[1]", 0)
			C.GetOrderQueueFirstLoopIdx(ship, hasloop)
			if hasloop[0] then
				menu.numorderloops = menu.numorderloops + 1
			end

			-- Check space suit
			local isspacesuit = C.IsComponentClass(ship, "spacesuit")
			if not isspacesuit then
				menu.numshipsexcludingspacesuits = menu.numshipsexcludingspacesuits + 1
			end

			-- Check assignments
			if (not isspacesuit) and GetComponentData(ship, "assignedpilot") then
				if menu.fleetunit or (menu.data.isplayerownedtarget and iscontrollable and (commander ~= convertedComponent) and C.CanAcceptSubordinate(menu.componentSlot.component, ship)) then
					menu.numassignableships = menu.numassignableships + 1
					if GetComponentData(ship, "primarypurpose") == "mine" then
						menu.numassignableminingships = menu.numassignableminingships + 1
					elseif GetComponentData(ship, "shiptype") == "resupplier" then
						menu.numassignableresupplyships = menu.numassignableresupplyships + 1
					elseif GetComponentData(ship, "shiptype") == "tug" then
						menu.numassignabletugs = menu.numassignabletugs + 1
					end
				end
			end

			-- Check docking
			if Helper.isComponentClass(classid, "ship") then
				if (convertedComponent ~= 0) and C.IsComponentClass(menu.componentSlot.component, "container") then
					if IsDockingPossible(ship, convertedComponent) then
						menu.numdockingpossible = menu.numdockingpossible + 1
					elseif not istargetatdockrelation then
						menu.dockingerrors[1] = ReadText(1026, 7825)
					elseif not istargetdockingenabled then
						menu.dockingerrors[2] = ReadText(1026, 7843)
					else
						menu.dockingerrors[3] = ReadText(1026, 7824)
					end

					if IsDockingPossible(ship, convertedComponent, nil, nil, true) then
						menu.numshowroomdockingpossible = menu.numshowroomdockingpossible + 1
					end
				end
				if (playercontainer ~= 0) and IsDockingPossible(ship, convertedPlayerContainer) and (GetComponentData(ship, "assignedpilot") ~= nil) then
					menu.numdockingatplayerpossible = menu.numdockingatplayerpossible + 1
				end
			end

			-- check for waiting for signal
			local numorders = C.GetNumOrders(ship)
			if numorders > 0 then
				local orderparams = GetOrderParams(ship, 1)
				local iswaitingforsignal = false
				for i, param in ipairs(orderparams) do
					if param.name == "releasesignal" and type(param.value) == "table" and param.value[1] == "playerownedship_proceed" then
						menu.numwaitingforsignal = menu.numwaitingforsignal + 1
						break
					end
				end
			end
		end
	end
	menu.hasPlayerShipPilot = false
	if (#menu.selectedplayerships == 1) and (menu.selectedplayerships[1] == occupiedPlayerShip) then
		menu.showPlayerInteractions = true
	else
		for i, ship in ipairs(menu.selectedplayerships) do
			if ship == occupiedPlayerShip then
				menu.removedOccupiedPlayerShip = occupiedPlayerShip
				table.remove(menu.selectedplayerships, i)
			end
			if GetComponentData(ship, "assignedpilot") then
				menu.hasPlayerShipPilot = true
			end
		end
	end

	if menu.data.isplayerownedtarget and C.IsComponentClass(menu.componentSlot.component, "ship") then
		if (playercontainer ~= 0) and (convertedComponent ~= 0) and IsDockingPossible(convertedComponent, convertedPlayerContainer) and (GetComponentData(convertedComponent, "assignedpilot") ~= nil) then
			menu.numdockingatplayerpossible = menu.numdockingatplayerpossible + 1
		end
	end

	for i = #menu.selectedotherobjects, 1, -1 do
		local ship = menu.selectedotherobjects[i]
		if ship == menu.componentSlot.component then
			table.remove(menu.selectedotherobjects, i)

			-- kuertee start: multi-rename
			menu.uix_multiRename_removedActionTarget = ship
			-- kuertee end: multi-rename

			break
		end
	end
end

-- chemodun start: menu subsection stack: sub-group MD API state (must be declared before prepareSections)
local registeredSubGroups = {}
local newCustomSubGroupIds   -- "parentId;subGroupId"
local newCustomSubGroupText
-- chemodun end: menu subsection stack: sub-group MD API state

function menu.prepareSections()
	menu.actions = {}

	-- start uix_callback
	if menu.uix_callbacks["prepareSections_on_start"] then
		for uix_id, uix_callback in pairs (menu.uix_callbacks["prepareSections_on_start"]) do
			uix_callback(config.sections)
		end
	end
	-- end uix_callback

	for _, section in ipairs(config.sections) do
		if section.subsections then

			-- kuertee start: add section initializer
			if not menu.actions[section.id] then
				menu.actions[section.id] = {}
			end
			-- kuertee end: add section initializer

			for _, subsection in ipairs(section.subsections) do
				menu.actions[subsection.id] = {}
			end
		else
			menu.actions[section.id] = {}
		end
	end

	-- chemodun start: menu subsection stack: initialize registered sub-groups (multi-pass to handle any registration order)
	local remaining = {}
	for _, subGroup in ipairs(registeredSubGroups) do
		table.insert(remaining, subGroup)
	end
	local changed = true
	while changed and #remaining > 0 do
		changed = false
		local nextRemaining = {}
		for _, subGroup in ipairs(remaining) do
			if menu.actions[subGroup.parentId] then
				menu.insertInteractionGroup(subGroup.parentId, subGroup.subGroupId, subGroup.text)
				changed = true
			else
				table.insert(nextRemaining, subGroup)
			end
		end
		remaining = nextRemaining
	end
	for _, subGroup in ipairs(remaining) do
		DebugError("insertInteractionGroup: parent not found for sub-group '" .. tostring(subGroup.subGroupId) .. "', parent: '" .. tostring(subGroup.parentId) .. "'")
	end
	-- chemodun end: menu subsection stack: initialize registered sub-groups

	-- chemodun start: menu subsection stack: callback
	if menu.uix_callbacks["prepareSections_on_end"] then
		for uix_id, uix_callback in pairs (menu.uix_callbacks["prepareSections_on_end"]) do
			uix_callback(config.sections)
		end
	end
	-- chemodun end: menu subsection stack: callback
end

function menu.insertInteractionContent(section, entry)
    -- start uix_callback
    if menu.uix_callbacks["insertInteractionContent_on_start"] then
        for uix_id, uix_callback in pairs (menu.uix_callbacks["insertInteractionContent_on_start"]) do
            entry = uix_callback(entry)
            if entry == nil then
                return
            end
        end
    end
    -- end uix_callback

	if menu.actions[section] then

		if entry.orderid then
			if menu.numorderloops > 0 then
				if not menu.loopableorders[entry.orderid] then
					entry.active = false
					entry.mouseOverText = ReadText(1026, 7851)
				end
			end
			if entry.active ~= false then
				if not menu.hasPlayerShipPilot then
					entry.active = false
					entry.mouseOverText = ReadText(1026, 7830)
				end
			end

			entry.mouseOverText = menu.orderdefs[entry.orderid].description .. (((entry.mouseOverText ~= nil) and (entry.mouseOverText ~= "")) and ("\n\n" .. entry.mouseOverText) or "")
		end

		table.insert(menu.actions[section], entry)
	else
		DebugError("The requested context section is not defined: '" .. section .. "' [Florian]")
	end
end

-- chemodun start: menu subsection stack: sub-subsection group API
-- Register a navigable group entry inside an existing section or group.
-- parentSectionId : section or group ID to insert the group button into
-- groupId         : unique ID for this group's action list (key into menu.actions)
-- groupText       : display label for the group button
-- options         : optional table { active = bool, mouseOverText = string }
-- Call insertInteractionContent(groupId, entry) afterwards to populate children.
function menu.insertInteractionGroup(parentSectionId, groupId, groupText, options)
	if not menu.actions[parentSectionId] then
		DebugError("insertInteractionGroup: parent section not defined: '" .. tostring(parentSectionId) .. "'")
		return
	end
	options = options or {}
	if not menu.actions[groupId] then
		menu.actions[groupId] = {}
	end
	table.insert(menu.actions[parentSectionId], {
		isgroup       = true,
		groupId       = groupId,
		text          = groupText,
		active        = options.active ~= false,
		mouseOverText = options.mouseOverText,
	})
end
-- chemodun end: menu subsection stack: sub-subsection group API

config.consumables = {
	{ id = "satellite",		type = "civilian",	getnum = C.GetNumAllSatellites,		getdata = C.GetAllSatellites },
	{ id = "navbeacon",		type = "civilian",	getnum = C.GetNumAllNavBeacons,		getdata = C.GetAllNavBeacons },
	{ id = "resourceprobe",	type = "civilian",	getnum = C.GetNumAllResourceProbes,	getdata = C.GetAllResourceProbes },
	{ id = "lasertower",	type = "military",	getnum = C.GetNumAllLaserTowers,	getdata = C.GetAllLaserTowers },
	{ id = "mine",			type = "military",	getnum = C.GetNumAllMines,			getdata = C.GetAllMines },
}

function menu.addConsumableEntry(basesection, consumabledata, object, callback, virtualuseddeployables)
	local numconsumable = consumabledata.getnum(object)
	if numconsumable > 0 then
		local consumables = ffi.new("AmmoData[?]", numconsumable)
		numconsumable = consumabledata.getdata(consumables, numconsumable, object)
		for j = 0, numconsumable - 1 do
			if consumables[j].amount > 0 then
				local macro = ffi.string(consumables[j].macro)
				menu.insertInteractionContent(basesection .. "_" .. consumabledata.type, { active = function () return menu.checkConsumableEntryActive(macro, consumables[j].amount, virtualuseddeployables) end, type = consumabledata.type, text = GetMacroData(macro, "name"), text2 = function () return menu.getConsumableEntryText2(macro, consumables[j].amount, virtualuseddeployables) end, script = function () return callback(consumabledata.id, macro, 1) end })
			end
		end
	end
end

function menu.checkConsumableEntryActive(macro, cargoamount, virtualuseddeployables)
	if menu.clearOtherOrders then
		return cargoamount > 0
	else
		local orderqueueamount = 0
		if virtualuseddeployables and virtualuseddeployables[macro] then
			if menu.priorityOrderMode then
				orderqueueamount = virtualuseddeployables[macro].priority or 0
			else
				orderqueueamount = virtualuseddeployables[macro].all
			end
		end
		return (cargoamount - orderqueueamount) > 0
	end
end

function menu.getConsumableEntryText2(macro, cargoamount, virtualuseddeployables)
	if menu.clearOtherOrders then
		return "(" .. cargoamount .. ")"
	else
		local orderqueueamount = 0
		if virtualuseddeployables and virtualuseddeployables[macro] then
			if menu.priorityOrderMode then
				orderqueueamount = virtualuseddeployables[macro].priority or 0
			else
				orderqueueamount = virtualuseddeployables[macro].all
			end
		end
		return "(" .. (cargoamount - orderqueueamount) .. ")"
	end
end

function menu.getDeployAtOrderQueueAmounts(object)
	local amounts = {}

	local n = C.GetNumOrders(object)
	local buf = ffi.new("Order3[?]", n)
	n = C.GetOrders3(buf, n, object)
	for i = 0, n - 1 do
		if ffi.string(buf[i].orderdef) == "DeployObjectAtPosition" then
			local params = GetOrderParams(ConvertStringToLuaID(tostring(object)), i + 1)
			for j, ordermacro in ipairs(params[2].value) do
				amounts[ordermacro] = amounts[ordermacro] or {}
				amounts[ordermacro].all = (amounts[ordermacro].all or 0) + params[3].value[j]
				if buf[i].ispriority then
					amounts[ordermacro].priority = (amounts[ordermacro].priority or 0) + params[3].value[j]
				end
			end
		end
	end

	return amounts
end

function menu.insertAssignSubActions(section, assignment, callback, groups, isstation, unique, currentgroup, mouseovertextadd)
	local groupexists = false
	if unique then
		for i = 1, isstation and 5 or 10 do
			if groups[i] and (groups[i].assignment == assignment) then
				-- found a matching group
				groupexists = true
				break
			end
		end
	end
	for i = 1, isstation and 5 or 10 do
		if groups[i] then
			local active = (groups[i].assignment == assignment) or ((i == menu.subordinategroup) and ((not unique) or (not groupexists)))
			local mouseovertext = ""
			if active then
				for i, subordinateentry in ipairs(groups[i].subordinates) do
					mouseovertext = mouseovertext .. ((i > 1) and "\n" or "") .. (subordinateentry.fleetunit and ColorText["text_player_lowlight"] or Helper.convertColorToText(menu.holomapcolor.playercolor)) .. subordinateentry.name .. " (" .. subordinateentry.objectid .. ")"
				end
				if mouseovertextadd and (mouseovertextadd ~= "") then
					mouseovertext = mouseovertextadd .. ((mouseovertext ~= "") and "\n\n" or "") .. mouseovertext
				end
			else
				mouseovertext = ReadText(1026, 7839) .. "\n" .. (config.assignments[groups[i].assignment] and config.assignments[groups[i].assignment].name or "")
			end

			local currenttext = ""
			if i == currentgroup then
				currenttext = " [" .. ReadText(1001, 7899) .. "]"
			end

			menu.insertInteractionContent(section, { type = "assign", text = ReadText(20401, i) .. currenttext, text2 = ((#groups[i].subordinates > 0) and Helper.convertColorToText(menu.holomapcolor.playercolor) or "") .. ((#groups[i].subordinates > 1) and string.format(ReadText(1001, 7898), #groups[i].subordinates) or (#groups[i].subordinates == 1) and ReadText(1001, 7897) or ReadText(1001, 7896)), script = function () callback(assignment, i) end, active = active, mouseOverText = mouseovertext })
		else
			local active = ((not unique) or (not groupexists)) and (assignment ~= "positiondefence")
			local mouseovertext = ""
			if not active then
				if assignment == "positiondefence" then
					mouseovertext = ReadText(1026, 7863)
				else
					mouseovertext = ReadText(1026, 7840)
				end
			end
			if active then
				if mouseovertextadd and (mouseovertextadd ~= "") then
					mouseovertext = mouseovertextadd .. ((mouseovertext ~= "") and "\n\n" or "") .. mouseovertext
				end
			end
			menu.insertInteractionContent(section, { type = "assign", text = ReadText(20401, i), text2 = ReadText(1001, 7896), script = function () callback(assignment, i) end, active = active, mouseOverText = mouseovertext })
		end
	end
end

function menu.insertLuaAction(actiontype, istobedisplayed)
	local convertedComponent = menu.data.convertedComponent
	local isplayerownedtarget = menu.data.isplayerownedtarget
	local istargetinplayersquad = menu.data.istargetinplayersquad
	local istargetplayeroccupiedship = menu.data.istargetplayeroccupiedship
	local hastargetpilot = menu.data.hastargetpilot

	if actiontype == "armturrets" then
		if istobedisplayed and (menu.numhaveturret > 0) then
			local allarmed = true
			local hasturret = GetComponentData(convertedComponent, "hasturret")
			if hasturret then
				allarmed = menu.areTurretsArmed(menu.componentSlot.component)
			end
			if allarmed then
				for _, ship in ipairs(menu.selectedplayerships) do
					local hasturret = GetComponentData(ship, "hasturret")
					if hasturret and (not menu.areTurretsArmed(ship)) then
						allarmed = false
						break
					end
				end
			end

			menu.insertInteractionContent(((not menu.showPlayerInteractions) and (#menu.selectedplayerships > 0)) and "selected_orders_all" or "interaction", { type = actiontype, text = allarmed and ReadText(1001, 11102) or ReadText(1001, 11101), script = function () return menu.buttonArmTurrets(not allarmed) end })
		end
	elseif actiontype == "assign" then
		if (menu.showPlayerInteractions or ((#menu.selectedplayerships == 0) and (not menu.shown))) and C.IsComponentClass(menu.componentSlot.component, "controllable") then
			local isplayerowned = GetComponentData(convertedComponent, "isplayerowned")
			local commander = ConvertIDTo64Bit(GetCommander(convertedComponent))
			if isplayerowned and (not commander) or (commander == 0) then
				local occupiedplayership = ConvertStringTo64Bit(tostring(C.GetPlayerOccupiedShipID()))
				if occupiedplayership and (occupiedplayership ~= 0) and (occupiedplayership ~= menu.componentSlot.component) and C.CanAcceptSubordinate(occupiedplayership, menu.componentSlot.component) then
					local subordinates = GetSubordinates(occupiedplayership)
					local groups = menu.getSubordinatesInGroups(occupiedplayership, false)

					-- defence
					menu.insertAssignSubActions("main_assignments_defence", "defence", menu.buttonAssignCommander, groups, false, false)
					-- position defence
					local commandershiptype = GetComponentData(occupiedplayership, "shiptype")
					local parentcommander = ConvertIDTo64Bit(GetCommander(occupiedplayership))
					local isfleetcommander = (not parentcommander) and (#subordinates > 0)
					if (commandershiptype == "carrier") and isfleetcommander then
						menu.insertAssignSubActions("main_assignments_positiondefence", "positiondefence", menu.buttonAssignCommander, groups, false, false)
					end
					-- supplyfleet
					if GetComponentData(convertedComponent, "shiptype") == "resupplier" then
						menu.insertAssignSubActions("main_assignments_supplyfleet", "supplyfleet", menu.buttonAssignCommander, groups, false, true)
					end
					menu.insertAssignSubActions("main_assignments_attack", "attack", menu.buttonAssignCommander, groups, false)
					menu.insertAssignSubActions("main_assignments_interception", "interception", menu.buttonAssignCommander, groups, false)
					menu.insertAssignSubActions("main_assignments_bombardment", "bombardment", menu.buttonAssignCommander, groups, false)
					menu.insertAssignSubActions("main_assignments_follow", "follow", menu.buttonAssignCommander, groups, false, true)
					local buf = ffi.new("Order")
					if C.GetDefaultOrder(buf, occupiedplayership) then
						menu.insertAssignSubActions("main_assignments_assist", "assist", menu.buttonAssignCommander, groups, false, true)
					end
					if (commandershiptype == "miningrig") then
						menu.insertAssignSubActions("main_assignments_prospect", "prospect", menu.buttonAssignCommander, groups, false, false)
						if (GetComponentData(convertedComponent, "primarypurpose") == "mine") then
							menu.insertAssignSubActions("main_assignments_mining", "mining", menu.buttonAssignCommander, groups, false, false)
						end
					end
				end
			end
		elseif menu.numassignableships > 0 then
			local subordinates = GetSubordinates(convertedComponent)

			local isstation = C.IsComponentClass(menu.componentSlot.component, "station")
			local isship = C.IsComponentClass(menu.componentSlot.component, "ship")
			local groups = menu.getSubordinatesInGroups(menu.componentSlot.component, isstation)
			if isstation and C.CanClaimOwnership(menu.componentSlot.component) then
				menu.insertAssignSubActions("selected_assignments_positiondefence", "positiondefence", menu.buttonAssignCommander, groups, isstation, isstation)
			end
			-- defence
			menu.insertAssignSubActions("selected_assignments_defence", "defence", menu.buttonAssignCommander, groups, isstation, isstation)
			-- supplyfleet
			if menu.numassignableresupplyships > 0 then
				menu.insertAssignSubActions("selected_assignments_supplyfleet", "supplyfleet", menu.buttonAssignCommander, groups, isstation, true)
			end
			if isstation then
				-- trading
				menu.insertAssignSubActions("selected_assignments_trade", "trade", menu.buttonAssignCommander, groups, isstation, true, nil, (menu.numassignableminingships > 0) and (ColorText["text_warning"] .. ReadText(1026, 8609)) or "")
				menu.insertAssignSubActions("selected_assignments_prospect", "prospect", menu.buttonAssignCommander, groups, isstation, true)
				-- mining
				if menu.numassignableminingships > 0 then
					menu.insertAssignSubActions("selected_assignments_mining", "mining", menu.buttonAssignCommander, groups, isstation, true)
				end
				-- trading for buildstorage
				local numnonminingships = menu.numassignableships - menu.numassignableminingships
				if numnonminingships > 0 then
					menu.insertAssignSubActions("selected_assignments_tradeforbuildstorage", "tradeforbuildstorage", menu.buttonAssignCommander, groups, isstation, true)
				end
				if menu.numassignabletugs > 0 then
					menu.insertAssignSubActions("selected_assignments_salvage", "salvage", menu.buttonAssignCommander, groups, isstation, true)
				end
			elseif isship then
				-- position defence
				local shiptype = GetComponentData(convertedComponent, "shiptype")
				local commander = ConvertIDTo64Bit(GetCommander(convertedComponent))
				local isfleetcommander = (not commander) and (#subordinates > 0)
				if (shiptype == "carrier") and isfleetcommander then
					menu.insertAssignSubActions("selected_assignments_positiondefence", "positiondefence", menu.buttonAssignCommander, groups, isstation)
				end
				menu.insertAssignSubActions("selected_assignments_attack", "attack", menu.buttonAssignCommander, groups, isstation)
				menu.insertAssignSubActions("selected_assignments_interception", "interception", menu.buttonAssignCommander, groups, isstation)
				menu.insertAssignSubActions("selected_assignments_bombardment", "bombardment", menu.buttonAssignCommander, groups, isstation)
				menu.insertAssignSubActions("selected_assignments_follow", "follow", menu.buttonAssignCommander, groups, isstation, true)
				local buf = ffi.new("Order")
				if C.GetDefaultOrder(buf, menu.componentSlot.component) then
					menu.insertAssignSubActions("selected_assignments_assist", "assist", menu.buttonAssignCommander, groups, isstation, true)
				end

				-- IALuir start: aegs call-back
				if menu.uix_callbacks["aegs_map_rightMenu_shipassignments_insert_01"] then
					local state,main_o,assignment_o
					for uix_id, uix_callback in pairs (menu.uix_callbacks["aegs_map_rightMenu_shipassignments_insert_01"]) do
						state,main_o,assignment_o = uix_callback(GetComponentData(convertedComponent, "macro"),menu.numassignableminingships,menu.numassignabletugs)
						if state then
							menu.insertAssignSubActions(main_o, assignment_o, menu.buttonAssignCommander, groups, isstation, true)
						end
					end
				end
				-- IALuir end: aegs call-back

				if shiptype == "resupplier" then
					menu.insertAssignSubActions("selected_assignments_trade", "trade", menu.buttonAssignCommander, groups, isstation, true)
				end
				if (shiptype == "miningrig") then
					menu.insertAssignSubActions("selected_assignments_prospect", "prospect", menu.buttonAssignCommander, groups, isstation)
					if menu.numassignableminingships > 0 then
						menu.insertAssignSubActions("selected_assignments_mining", "mining", menu.buttonAssignCommander, groups, isstation)
					end
				end
			end
		end
	elseif actiontype == "attack" then
		local display, active = menu.conditionAttack()
		if display then
			menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("Attack") .. ReadText(1001, 7815), helpOverlayID = "interactmenu_attack", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonAttack(false) end, orderid = "Attack", prioritysupported = true })
		end

		-- start: cpsdo call-back (shipOverview)
		if menu.uix_callbacks["cpsdo_map_rightMenu_shipLogistic_insert"] then
			local macro = GetComponentData(convertedComponent, "macro")
			for _, cb in next, menu.uix_callbacks["cpsdo_map_rightMenu_shipLogistic_insert"] do
				local ok, show, text = pcall(cb, macro)
				if ok and show then
					menu.insertInteractionContent("main", {
						type = "logicalstationoverview",
						text = text,
						helpOverlayID = "interactmenu_logicalstationoverview",
						helpOverlayText = " ",
						helpOverlayHighlightOnly = true,
						script = menu.buttonStationOverview,
					})
					return
				end
			end
		end
		-- end: cpsdo call-back

	elseif actiontype == "attackinrange" then
		local display, active = menu.conditionAttackInRange()
		if display then
			menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("AttackInRange") .. ReadText(1041, 631), helpOverlayID = "interactmenu_attackinrange", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonAttackInRange(false) end, hidetarget = true, orderid = "AttackInRange", prioritysupported = true } )
		end
	elseif actiontype == "attackmultiple" then
		if (#menu.selectedplayerships > 0) and menu.possibleorders["Attack"] and (not isplayerownedtarget) and C.IsComponentClass(menu.componentSlot.component, "destructible") then
			menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("Attack") .. ReadText(1001, 7816), helpOverlayID = "interactmenu_attackmultiple", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonAttackMultiple(false) end, hidetarget = true, orderid = "Attack", prioritysupported = true })
		end
	elseif actiontype == "attackplayertarget" then
		if (istargetinplayersquad or istargetplayeroccupiedship) and GetPlayerTarget() then
			--print("player target: " .. tostring(GetPlayerTarget()))
			menu.insertInteractionContent("playersquad_orders", { type = actiontype, text = ReadText(1001, 7869), helpOverlayID = "interactmenu_attackplayertarget", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonPlayerSquadAttackPlayerTarget(false) end, hidetarget = true })	-- Fleet: Attack my target
		end
	elseif actiontype == "behaviourinspection" then
		-- IALuir start: aegs call-back
		if menu.uix_callbacks["aegs_map_rightMenu_shipOverview_insert"] then
			local category_o,text_o
			for uix_id, uix_callback in pairs (menu.uix_callbacks["aegs_map_rightMenu_shipOverview_insert"]) do
				category_o,text_o = uix_callback(GetComponentData(convertedComponent, "macro"))
				if category_o then
					menu.insertInteractionContent("main", { type = "logicalstationoverview", text = text_o, helpOverlayID = "interactmenu_logicalstationoverview", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = menu.buttonStationOverview })
				end
			end
		end
		-- IALuir end: aegs call-back
		
		if menu.data.ismapunlocked and (not menu.shown) and istobedisplayed and (menu.componentSlot.component ~= C.GetPlayerControlledShipID()) and C.IsComponentOperational(menu.componentSlot.component) then
			local active = true
			local mouseovertext = ""
			if menu.componentSlot.component == menu.behaviourInspectionComponent then
				active = false
				mouseovertext = ReadText(1026, 7870)
			end
			menu.insertInteractionContent("main", { type = actiontype, text = "\27[menu_behaviourinspection] " .. ReadText(1001, 11144), helpOverlayID = "interactmenu_behaviourinspection", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = menu.buttonBehaviourInspection, active = active, mouseOverText = mouseovertext })
			if menu.behaviourInspectionComponent and (not menu.shown) then
				menu.insertInteractionContent((#menu.selectedplayerships > 0) and "behaviourinspection" or "main", { type = "stopbehaviourinspection", text = ColorText["behaviour_inspection_text"] .. "\27[menu_behaviourinspection_exit]\27X " .. ReadText(1001, 11145), helpOverlayID = "interactmenu_stopbehaviourinspection", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = menu.buttonStopBehaviourInspection })
			end
		end
	elseif actiontype == "disable" then
		local display, active = menu.conditionAttackSurfaceElements()
		if display then
			menu.insertInteractionContent("selected_disable_attack", { type = "disable", text = ReadText(1001, 11129), script = function() menu.buttonAttackSurfaceElements(menu.componentSlot.component, "all", false) end, orderid = "Attack" })
			menu.insertInteractionContent("selected_disable_attack", { type = "disable", text = ReadText(1001, 11132), script = function() menu.buttonAttackSurfaceElements(menu.componentSlot.component, "turret", false) end, orderid = "Attack" })
			menu.insertInteractionContent("selected_disable_attack", { type = "disable", text = ReadText(1001, 11131), script = function() menu.buttonAttackSurfaceElements(menu.componentSlot.component, "shieldgenerator", false) end, orderid = "Attack" })
		end
		local display, active = menu.conditionAttackSurfaceElements("engine")
		if display then
			menu.insertInteractionContent("selected_disable_attack", { type = "disable", text = ReadText(1001, 11130), script = function() menu.buttonAttackSurfaceElements(menu.componentSlot.component, "engine", false) end, orderid = "Attack" })
		end
	elseif actiontype == "board" then
		if menu.data.ismapunlocked and (#menu.selectedplayerships > 0) and menu.possibleorders["Board"] and (not isplayerownedtarget) and (C.IsComponentClass(menu.componentSlot.component, "ship_l") or C.IsComponentClass(menu.componentSlot.component, "ship_xl")) and (GetComponentData(convertedComponent, "owner") ~= "ownerless") then
			menu.insertInteractionContent(menu.showPlayerInteractions and "player_interaction" or "selected_orders", { type = actiontype, text = menu.orderIconText("Board") .. ReadText(1001, 7842), helpOverlayID = "interactmenu_board", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function() return menu.buttonBoard() end, orderid = (not menu.showPlayerInteractions) and "Board" or nil })
		end
	elseif actiontype == "build" then
		if (#menu.selectedplayerships == 1) and isplayerownedtarget and (GetComponentData(menu.selectedplayerships[1], "primarypurpose") == "build") and (menu.numorderloops == 0) then
			local buildstorage
			if C.IsRealComponentClass(menu.componentSlot.component, "station") then
				buildstorage = ConvertIDTo64Bit(GetComponentData(convertedComponent, "buildstorage")) or 0
			else
				buildstorage = convertedComponent
			end
			local constructionvessels = {}
			Helper.ffiVLA(constructionvessels, "UniverseID", C.GetNumAssignedConstructionVessels, C.GetAssignedConstructionVessels, buildstorage)
			local mouseovertext
			if #constructionvessels > 0 then
				mouseovertext = ReadText(1026, 7821)
			elseif C.IsBuilderBusy(menu.selectedplayerships[1]) then
				mouseovertext = ReadText(1026, 7820)
			elseif not menu.hasPlayerShipPilot then
				mouseovertext = ReadText(1026, 7830)
			end
			menu.insertInteractionContent("selected_orders", { type = actiontype, text = ReadText(1001, 7833), helpOverlayID = "interactmenu_build", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonDeployToStation(menu.selectedplayerships[1], true) end, active = (#constructionvessels == 0) and (not C.IsBuilderBusy(menu.selectedplayerships[1])) and menu.hasPlayerShipPilot, mouseOverText = mouseovertext, prioritysupported = true })
		end
	elseif actiontype == "buildships" then
		local canbuildships, shiptrader, isdock, owner = GetComponentData(convertedComponent, "canbuildships", "shiptrader", "isdock", "owner")
		local doessellshipstoplayer = GetFactionData(owner, "doessellshipstoplayer")
		if canbuildships then
			-- don't show option for npcs if they are missing the shiptrader, but do for player objects
			if shiptrader or isplayerownedtarget then
				local active = true
				local mouseovertext = ""
				if not doessellshipstoplayer then
					active = false
					mouseovertext = ReadText(1026, 7865)
				elseif not isdock then
					active = false
					mouseovertext = ReadText(1026, 8014)
				elseif shiptrader == nil then
					active = false
					mouseovertext = ReadText(1026, 7827)
				end
				menu.insertInteractionContent("main", { type = actiontype, text = isplayerownedtarget and ReadText(1001, 7875) or ReadText(1001, 7838), helpOverlayID = "interactmenu_buildship", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonShipConfig("purchase") end, active = active, mouseOverText = mouseovertext })
			end
		end
	elseif actiontype == "changeformation" then
		if istobedisplayed and IsComponentOperational(convertedComponent) then
			local subordinates = GetSubordinates(convertedComponent)
			if #subordinates > 0 then
				local n = C.GetNumFormationShapes()
				local buf = ffi.new("UIFormationInfo[?]", n)
				n = C.GetFormationShapes(buf, n)
				local formationshapes = {}
				for i = 0, n - 1 do
					table.insert(formationshapes, { name = ffi.string(buf[i].name), shape = ffi.string(buf[i].shape), requiredSkill = buf[i].requiredSkill * 3 })
				end
				table.sort(formationshapes, Helper.sortName)
				local pilot = ConvertIDTo64Bit(GetComponentData(convertedComponent, "assignedpilot"))
				local isplayer = pilot == C.GetPlayerID()
				local adjustedskill = (pilot and (pilot ~= 0)) and math.floor(C.GetEntityCombinedSkill(pilot, nil, isplayer and "playerpilot" or "aipilot") * 15 / 100) or 0
				for _, data in ipairs(formationshapes) do
					menu.insertInteractionContent("formationshape", { type = actiontype, text = data.name, text2 = ((data.requiredSkill <= adjustedskill) and ColorText["text_skills"] or ColorText["text_inactive"]) .. Helper.displaySkill(data.requiredSkill), helpOverlayID = "interactmenu_changeformation", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonFormationShape(data.shape, subordinates) end, active = data.requiredSkill <= adjustedskill })
				end
			end
		end
	elseif (actiontype == "claim") then
		if istobedisplayed and (#menu.selectedplayerships == 1) and C.IsComponentClass(menu.componentSlot.component, "ship") then
			local canbeclaimed, isdefendingfromboardingoperation = GetComponentData(convertedComponent, "canbeclaimed", "isdefendingfromboardingoperation")
			if canbeclaimed and (not isdefendingfromboardingoperation) then
				local isdocked, hasavailablemarines, maxradarrange = GetComponentData(menu.selectedplayerships[1], "isdocked", "hasavailablemarines", "maxradarrange")
				local active, mouseovertext = true, ""
				if not hasavailablemarines then
					active = false
					mouseovertext = ReadText(1026, 7822)
				elseif C.GetDistanceBetween(menu.componentSlot.component, menu.selectedplayerships[1]) > maxradarrange then
					active = false
					mouseovertext = ReadText(1026, 7802)
				elseif isdocked then
					active = false
					mouseovertext = ReadText(1026, 7817)
				end
				menu.insertInteractionContent((not menu.showPlayerInteractions) and "selected_orders" or "interaction", { type = actiontype, text = ReadText(1010, 5), helpOverlayID = "interactmenu_claim", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonClaim(menu.selectedplayerships[1]) end, active = active, mouseOverText = mouseovertext })
			end
		end
	elseif actiontype == "configurestation" then
		if istobedisplayed then
			menu.insertInteractionContent("main", { type = actiontype, text = ReadText(1001, 7809), helpOverlayID = "interactmenu_configurestation", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = menu.buttonStationConfig })
		end
	elseif actiontype == "collect" then
		local display, active, mouseovertext = menu.conditionCollect()
		if display then
			menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("Collect") .. ReadText(1001, 7867), helpOverlayID = "interactmenu_collect", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonCollect(false) end, hidetarget = true, active = active, mouseOverText = mouseovertext, orderid = "Collect", prioritysupported = true } )
		end
	elseif actiontype == "collectdeployable" then
		local display, active, mouseovertext = menu.conditionCollectDeployable()
		if display then
			menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("CollectDeployables") .. ReadText(1001, 11103), helpOverlayID = "interactmenu_collect_deployable", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonCollectDeployable(false) end, hidetarget = true, active = active, mouseOverText = mouseovertext, orderid = "CollectDeployables", prioritysupported = true } )
		end
	elseif actiontype == "collectdeployables" then
		if istobedisplayed and isplayerownedtarget and (not istargetplayeroccupiedship) and IsComponentOperational(convertedComponent) and (not GetComponentData(convertedComponent, "isdeployable")) and (not C.IsUnit(convertedComponent)) then
			if (not menu.shown) and (menu.mode ~= "shipconsole") then
				local active, mouseovertext = menu.canCollectCrates(hastargetpilot)
				if menu.data.hastargetorderloop and (not menu.loopableorders["CollectDeployables"]) then
					active = false
					mouseovertext = ReadText(1026, 7851)
				end
				mouseovertext = ReadText(1041, 692) .. (((mouseOverText ~= nil) and (mouseOverText ~= "")) and ("\n\n" .. mouseOverText) or "")
				menu.insertInteractionContent("main_orders", { type = actiontype, text = menu.orderIconText("CollectDeployables") .. ReadText(1001, 7885), helpOverlayID = "interactmenu_collectdeployables", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonCollectDeployables(false) end, hidetarget = true, active = active, mouseOverText = mouseovertext } )
			end
		end
	elseif actiontype == "collectlockbox" then
		local display, active, mouseovertext = menu.conditionCollectLockbox()
		if display then
			menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("CollectLockbox") .. ReadText(1041, 661), helpOverlayID = "interactmenu_collectlockbox", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonCollectLockbox(false) end, active = active, hidetarget = true, mouseOverText = mouseovertext, orderid = "CollectLockbox", prioritysupported = true } )
		end
	elseif actiontype == "collectspace" then
		local display, active, mouseovertext = menu.conditionCollectRadius()
		if display then
			menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("CollectDropsInRadius") .. ReadText(1001, 7866), helpOverlayID = "interactmenu_collectspace", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonCollectRadius(false) end, hidetarget = true, active = active, mouseOverText = mouseovertext, orderid = "CollectDropsInRadius", prioritysupported = true } )
		end
	elseif actiontype == "salvagespace" then
		local display, active, mouseovertext = menu.conditionSalvageInRadius()
		if display then
			menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("SalvageInRadius") .. ReadText(1041, 871), helpOverlayID = "interactmenu_salvagespace", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonSalvageInRadius(false) end, hidetarget = true, active = active, mouseOverText = mouseovertext, orderid = "SalvageInRadius", prioritysupported = true } )
		end
	elseif actiontype == "crewtransfer" then
		if menu.data.ismapunlocked and (#menu.selectedplayerships == 1) and GetComponentData(convertedComponent, "isdock") and (not GetComponentData(convertedComponent, "isdeployable")) and (not C.IsUnit(convertedComponent)) and (not C.IsComponentClass(convertedComponent, "ship_xs")) and (C.GetPeopleCapacity(convertedComponent, "", true) > 0) then
			if (not GetComponentData(menu.selectedplayerships[1], "isdeployable")) and (not C.IsComponentClass(menu.selectedplayerships[1], "spacesuit")) then
				if C.IsComponentClass(menu.componentSlot.component, "container") then
					if C.IsComponentClass(menu.componentSlot.component, "station") or isplayerownedtarget then
						local active = true
						local mouseovertext = ""
						if C.IsComponentClass(menu.componentSlot.component, "station") then
							if isplayerownedtarget then
								local tradenpc, shiptrader, isshipyard, iswharf, isequipmentdock = GetComponentData(convertedComponent, "tradenpc", "shiptrader", "isshipyard", "iswharf", "isequipmentdock")
								local canhavetrainees = C.CanControllableHaveAnyTrainees(menu.componentSlot.component)
								if (tradenpc ~= nil) and ((not (isshipyard or iswharf or isequipmentdock)) or (shiptrader ~= nil)) and (not canhavetrainees) then
									active = false
									mouseovertext = ReadText(1026, 3249)
								end
							else
								local nummissionnpcrequests = C.GetNumRequestedMissionNPCs(menu.componentSlot.component)
								active = nummissionnpcrequests > 0
								mouseovertext = active and "" or ReadText(1026, 3248)
							end
						end
						menu.insertInteractionContent(menu.showPlayerInteractions and "player_interaction" or "selected_orders", { type = actiontype, text = menu.orderIconText("CrewExchange") .. ReadText(1001, 7880), helpOverlayID = "interactmenu_crewtransfer", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonCrewTransfer(menu.selectedplayerships[1]) end, active = active, mouseOverText = mouseovertext })
					end
				end
			end
		end
	elseif actiontype == "deliverwares" then
		if istobedisplayed and IsComponentOperational(convertedComponent) then
			local nummissionwarerequests = C.GetNumRequestedMissionWares(menu.componentSlot.component)
			local requestbuf = ffi.new("MissionWareDeliveryCounts[?]", nummissionwarerequests)
			nummissionwarerequests = C.GetRequestedMissionWares(requestbuf, nummissionwarerequests, menu.componentSlot.component)
			if nummissionwarerequests == 1 then
				local request = requestbuf[0]

				local buf = ffi.new("MissionWareDeliveryInfo[1]")
				buf[0].numwares = request.numwares
				buf[0].wares = Helper.ffiNewHelper("UIWareAmount[?]", request.numwares)
				C.GetMissionDeliveryWares(buf, request.missionid)

				local wares = {}
				for i = 0, buf[0].numwares - 1 do
					table.insert(wares, { ware = ffi.string(buf[0].wares[i].wareid), amount = buf[0].wares[i].amount })
				end

				local missiondetails = C.GetMissionIDDetails(request.missionid)

				local active = true
				local mouseovertext = ffi.string(missiondetails.missionName)
				local cargo = GetComponentData(convertedComponent, "cargo") or {}
				for _, entry in ipairs(wares) do
					if (cargo[entry.ware] or 0) == 0 then
						active = false
						mouseovertext = mouseovertext .. "\n" .. ColorText["text_error"] .. ReadText(1026, 3406)
						break
					end
				end
				local missionid = request.missionid
				menu.insertInteractionContent((menu.showPlayerInteractions and (not menu.shown)) and "player_interaction" or "interaction", { type = actiontype, text = ReadText(1001, 3423), helpOverlayID = "interactmenu_deliverwares", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonDeliverWares(missionid) end, active = active, mouseOverText = mouseovertext })
			end
		end
	elseif actiontype == "deployhere" then
		if istobedisplayed and (not GetComponentData(convertedComponent, "isdeployable")) and (not C.IsUnit(convertedComponent)) and (not menu.data.hastargetorderloop) then
			if menu.mode ~= "shipconsole" then
				-- force sub section and assume we have no deployables
				menu.forceSubSection["consumables_civilian"] = ReadText(1026, 7818)
				menu.forceSubSection["consumables_military"] = ReadText(1026, 7819)
				-- check if we have deploables
				for _, entry in ipairs(config.consumables) do
					local numconsumable = entry.getnum(menu.componentSlot.component)
					if numconsumable > 0 then
						local consumables = ffi.new("AmmoData[?]", numconsumable)
						numconsumable = entry.getdata(consumables, numconsumable, menu.componentSlot.component)
						for j = 0, numconsumable - 1 do
							if consumables[j].amount > 0 then
								-- clear force if we do have deployables, enabling the isdocked check to set it's own force reason
								menu.forceSubSection["consumables_" .. entry.type] = nil
								break
							end
						end
					end
				end

				local isdocked = GetComponentData(convertedComponent, "isdocked")
				local isinhighway = C.GetContextByClass(menu.componentSlot.component, "highway", false) ~= 0
				if (not isdocked) and (not isinhighway) and (hastargetpilot or istargetplayeroccupiedship) then
					for _, entry in ipairs(config.consumables) do
						menu.addConsumableEntry("consumables", entry, menu.componentSlot.component, menu.buttonDeploy)
					end
				else
					-- only force if not previously forced (i.e. no deployables is a more important reason than being docked)
					if not menu.forceSubSection["consumables_civilian"] then
						if (not hastargetpilot) and (not istargetplayeroccupiedship) then
							menu.forceSubSection["consumables_civilian"] = ReadText(1026, 7801)
						elseif isinhighway then
							menu.forceSubSection["consumables_civilian"] = ReadText(1026, 7845)
						else
							menu.forceSubSection["consumables_civilian"] = ReadText(1026, 7817)
						end
					end
					if not menu.forceSubSection["consumables_military"] then
						if (not hastargetpilot) and (not istargetplayeroccupiedship) then
							menu.forceSubSection["consumables_military"] = ReadText(1026, 7801)
						elseif isinhighway then
							menu.forceSubSection["consumables_military"] = ReadText(1026, 7845)
						else
							menu.forceSubSection["consumables_military"] = ReadText(1026, 7817)
						end
					end
				end
			end
		end
	elseif actiontype == "deployat" then
		local display, active = menu.conditionDeployAtPosition()
		if display then
			-- force sub section and assume we have no deployables
			menu.forceSubSection["selected_consumables_civilian"] = ReadText(1026, 7818)
			menu.forceSubSection["selected_consumables_military"] = ReadText(1026, 7819)

			-- check if we have deploables
			for _, entry in ipairs(config.consumables) do
				local numconsumable = entry.getnum(menu.selectedplayerships[1])
				if numconsumable > 0 then
					local consumables = ffi.new("AmmoData[?]", numconsumable)
					numconsumable = entry.getdata(consumables, numconsumable, menu.selectedplayerships[1])
					for j = 0, numconsumable - 1 do
						if consumables[j].amount > 0 then
							-- clear force if we do have deployables, enabling the isdocked check to set it's own force reason
							menu.forceSubSection["selected_consumables_" .. entry.type] = nil
							break
						end
					end
				end
			end
			if menu.hasPlayerShipPilot then
				local virtualuseddeployables = menu.getDeployAtOrderQueueAmounts(menu.selectedplayerships[1])
				for _, entry in ipairs(config.consumables) do
					menu.addConsumableEntry("selected_consumables", entry, menu.selectedplayerships[1], menu.buttonDeployAtPosition, virtualuseddeployables)
				end
			else
				-- only force if not previously forced (i.e. no deployables is a more important reason than no pilot)
				if not menu.forceSubSection["selected_consumables_civilian"] then
					menu.forceSubSection["selected_consumables_civilian"] = ReadText(1026, 7830)
				end
				if not menu.forceSubSection["selected_consumables_military"] then
					menu.forceSubSection["selected_consumables_military"] = ReadText(1026, 7830)
				end
			end
		end
	elseif actiontype == "depositinventory" then
		local stationhqlist = {}
		Helper.ffiVLA(stationhqlist, "UniverseID", C.GetNumHQs, C.GetHQs, "player")
		-- show the button once the player gets the HQ since that's a bigger state change.
		-- NB: button requires that ship have a pilot, that that pilot have stuff in his or her pockets, and that the player has an HQ. Otherwise, show the button but keep it inactive.
		if #stationhqlist > 0 then
			if istobedisplayed then
				local hasinventory, haspilot = false, false

				local isdeployable, pilot = GetComponentData(convertedComponent, "isdeployable", "pilot")
				if (not C.IsUnit(menu.componentSlot.component)) and (not isdeployable) then
					if pilot and (pilot ~= 0) then
						haspilot = true
						if next(GetInventory(pilot)) ~= nil then
							hasinventory = true
						end
					end
				end

				if not hasinventory then
					for _, ship in ipairs(menu.selectedplayerships) do
						local isdeployable, pilot = GetComponentData(ship, "isdeployable", "pilot")
						if (not C.IsUnit(ship)) and (not isdeployable) then
							if pilot and (pilot ~= 0) then
								haspilot = true
								if next(GetInventory(pilot)) ~= nil then
									hasinventory = true
									break
								end
							end
						end
					end
				end

				menu.insertInteractionContent(((not menu.showPlayerInteractions) and (#menu.selectedplayerships > 0)) and "selected_orders_all" or "main_orders", { type = actiontype, text = menu.orderIconText("DepositInventory") .. ReadText(1041, 651), helpOverlayID = "interactmenu_depositinventory", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonDepositInventoryAtHQ() end, active = hasinventory, mouseOverText = (not haspilot) and ReadText(1026, 7801) or ReadText(1026, 7829), prioritysupported = true })
			end
		end
	elseif actiontype == "dockat" then
		if menu.possibleorders["DockAndWait"] then
			local isalreadydocked = true
			for _, ship in ipairs(menu.selectedplayerships) do
				local parentcontainer = C.GetContextByClass(ship, "container", false)
				if parentcontainer ~= 0 then
					if parentcontainer == menu.componentSlot.component then
						local parentwalkablemodule = C.GetContextByClass(ship, "walkablemodule", false)
						-- check if the ship is at a showroom dock
						local isatshowroom = GetComponentData(ConvertStringToLuaID(tostring(parentwalkablemodule)), "isshowroommodule")
						if isatshowroom then
							isalreadydocked = false
							break
						else
							-- check if the ship is at a venture dock
							local ventureplatforms = {}
							Helper.ffiVLA(ventureplatforms, "UniverseID", C.GetNumVenturePlatforms, C.GetVenturePlatforms, menu.componentSlot.component)
							for _, platform in ipairs(ventureplatforms) do
								local docks = {}
								Helper.ffiVLA(docks, "UniverseID", C.GetNumVenturePlatformDocks, C.GetVenturePlatformDocks, platform)
								for _, dock in ipairs(docks) do
									if dock == parentwalkablemodule then
										isalreadydocked = false
										break
									end
								end
								if not isalreadydocked then
									break
								end
							end
						end
						if isalreadydocked then
							-- if there is another order on the queue allow adding the new dock order
							local numorders = C.GetNumOrders(ship)
							if numorders > 0 then
								local currentorders = ffi.new("Order[?]", numorders)
								numorders = C.GetOrders(currentorders, numorders, ship)
								for i = 0, numorders - 1 do
									local orderdef = ffi.string(currentorders[i].orderdef)
									local params = GetOrderParams(ConvertStringTo64Bit(tostring(ship)), i + 1)
									if ((orderdef ~= "DockAndWait") and (orderdef ~= "DockAt")) or (ConvertIDTo64Bit(params[1].value) ~= convertedComponent) then
										isalreadydocked = false
										break
									end
								end
							end
						end
					else
						isalreadydocked = false
						break
					end
				else
					isalreadydocked = false
					break
				end
			end
			local active = (not isalreadydocked) and (menu.numdockingpossible > 0)
			local mouseovertext = ""
			if menu.numdockingpossible == 0 then
				local orderedKeys = Helper.orderedKeys(menu.dockingerrors)
				if orderedKeys[1] then
					mouseovertext = menu.dockingerrors[orderedKeys[1]]
				end
			elseif isalreadydocked then
				mouseovertext = ReadText(1026, 7846)
			end

			menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("DockAndWait") .. ReadText(1041, 451), helpOverlayID = "interactmenu_dockat", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonDock(false) end, active = active, mouseOverText = mouseovertext, orderid = "DockAndWait", prioritysupported = true })
		end
	elseif actiontype == "dockatplayer" then
		if istobedisplayed and (not istargetplayeroccupiedship) and IsComponentOperational(convertedComponent) and (not GetComponentData(convertedComponent, "isdeployable")) and (not C.IsUnit(convertedComponent)) and (menu.numorderloops == 0) and (not menu.data.hastargetorderloop) then
			if menu.mode ~= "shipconsole" then
				local playercontainer = C.GetPlayerContainerID()
				if playercontainer ~= 0 then
					local convertedPlayerContainer = ConvertStringTo64Bit(tostring(playercontainer))
					if isplayerownedtarget then
						local allinstorage = true
						local allexternallydocked = true
						if C.GetContextByClass(menu.componentSlot.component, "container", false) ~= playercontainer then
							allexternallydocked = false
							allinstorage = false
						elseif (not C.IsShipAtExternalDock(menu.componentSlot.component)) and (not C.IsShipBeingRetrieved(menu.componentSlot.component)) then
							allexternallydocked = false
						end
						if allinstorage or allexternallydocked then
							for _, ship in ipairs(menu.selectedplayerships) do
								if C.GetContextByClass(ship, "container", false) ~= playercontainer then
									allexternallydocked = false
									allinstorage = false
									break
								elseif (not C.IsShipAtExternalDock(ship)) and (not C.IsShipBeingRetrieved(ship)) then
									allexternallydocked = false
								end
							end
						end

						local active = true
						local mouseovertext = ReadText(1026, 20043)
						local isdock, hasshipdockingbays = GetComponentData(convertedPlayerContainer, "isdock", "hasshipdockingbays")
						if allexternallydocked then
							active = false
							mouseovertext = mouseovertext .. "\n\n" .. ReadText(1026, 7838)
						elseif not hasshipdockingbays then
							active = false
							mouseovertext = mouseovertext .. "\n\n" .. ReadText(1026, 7837)
						elseif not hastargetpilot then
							active = false
							mouseovertext = mouseovertext .. "\n\n" .. ReadText(1026, 7801)
						elseif menu.numdockingatplayerpossible == 0 then
							active = false
							mouseovertext = mouseovertext .. "\n\n" .. ReadText(1026, 7836)
						elseif not isdock then
							active = false
							mouseovertext = mouseovertext .. "\n\n" .. ReadText(1026, 7825)
						end

						menu.insertInteractionContent(((not menu.showPlayerInteractions) and (#menu.selectedplayerships > 0)) and "selected_orders_all" or "main_orders", { type = actiontype, text = menu.orderIconText("DockAndWait") .. (allinstorage and ReadText(1001, 7890) or ReadText(1001, 7837)), helpOverlayID = "interactmenu_dockatplayer", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonDockAtPlayer(false) end, hidetarget = true, active = active, mouseOverText = mouseovertext })
					end
				end
			end
		end
	elseif actiontype == "dockrequest" then
		local isshiporstation = C.IsComponentClass(menu.componentSlot.component, "ship") or C.IsComponentClass(menu.componentSlot.component, "station")
		local isdockingbay = C.IsComponentClass(menu.componentSlot.component, "dockingbay")
		if menu.showPlayerInteractions and (isshiporstation or isdockingbay) and (not GetComponentData(convertedComponent, "isdeployable")) and (isdockingbay or (not C.IsUnit(convertedComponent))) then
			local dockcontainer = convertedComponent
			if isdockingbay then
				dockcontainer = ConvertStringTo64Bit(tostring(C.GetContextByClass(dockcontainer, "container", false)))
			end
			local mouseovertext = Helper.getInputMouseOverText("INPUT_ACTION_DOCK_ACTION")
			if IsDockingPossible(ConvertStringTo64Bit(tostring(C.GetPlayerOccupiedShipID())), dockcontainer) then
				local dockrequestreason = ffi.string(C.RequestDockAtReason(dockcontainer, true))
				-- "granted" -> OK
				-- "queued" -> OK
				-- "impossible" -> Should be handled by IsDockingPossible() or the container is wrong or the player does not exist or the playercontrolled object does not exist
				if dockrequestreason == "denied" then -- DOCKINGREQUEST_DENIED
					local isdockingenabled = GetComponentData(dockcontainer, "isdockingenabled")
					if isdockingenabled then
						mouseovertext = ReadText(1026, 7825)
					else
						mouseovertext = ReadText(1026, 7843)
					end
				elseif dockrequestreason == "toofar" then -- DOCKINGREQUEST_TOOFAR
					mouseovertext = ReadText(1026, 7809)
				elseif dockrequestreason == "alreadydocked" then
					mouseovertext = ReadText(1026, 7857)
				end
			else
				mouseovertext = ReadText(1026, 7824)
			end
			menu.insertInteractionContent((menu.showPlayerInteractions and (not menu.shown)) and "player_interaction" or "interaction", { type = actiontype, text = (menu.showPlayerInteractions and (not menu.shown)) and ReadText(1001, 7845) or ReadText(1001, 7888), helpOverlayID = "interactmenu_dockrequest", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = menu.buttonDockRequest, active = C.RequestDockAt(dockcontainer, true), mouseOverText = mouseovertext })
		end
	elseif actiontype == "dropinventory" then
		if istobedisplayed and menu.data.ismapunlocked then
			local pilot = ConvertIDTo64Bit(GetComponentData(convertedComponent, "pilot"))
			if pilot and (pilot ~= 0) then
				local inventory = GetInventory(pilot)
				if next(inventory) then
					local onlineitems = OnlineGetUserItems()

					local sortedWares = {}
					for ware, entry in pairs(inventory) do
						local ispersonalupgrade = GetWareData(ware, "ispersonalupgrade")
						if (not ispersonalupgrade) and (not onlineitems[ware]) then
							table.insert(sortedWares, { ware = ware, name = entry.name, amount = entry.amount })
						end
					end
					if #sortedWares > 0 then
						menu.insertInteractionContent("main_orders", { type = actiontype, text = ReadText(1001, 7878), helpOverlayID = "interactmenu_dropinventory", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonDropInventory(pilot) end })
					end
				end
			end
		end
	elseif actiontype == "encyclopedia" then
		if C.IsStoryFeatureUnlocked("x4ep1_encyclopedia") then
			menu.insertInteractionContent("main", { type = actiontype, text = ReadText(1001, 2416), helpOverlayID = "interactmenu_encyclopedia", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = menu.buttonEncyclopedia })
		end
	elseif actiontype == "explore" then
		local display, active = menu.conditionExplore()
		if display then
			menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("Explore") .. ReadText(1001, 7828), helpOverlayID = "interactmenu_explore", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonExplore(false) end, orderid = "Explore", prioritysupported = true })
		end
	elseif actiontype == "exploreupdate" then
		local display, active = menu.conditionExploreUpdate()
		if display then
			menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("ExploreUpdate") .. ReadText(1001, 7829), helpOverlayID = "interactmenu_exploreupdate", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonExploreUpdate(false) end, orderid = "ExploreUpdate", prioritysupported = true })
		end
	elseif actiontype == "flee" then
		if istobedisplayed and (not istargetplayeroccupiedship) and IsComponentOperational(convertedComponent) and (not GetComponentData(convertedComponent, "isdeployable")) and (not C.IsUnit(convertedComponent)) and C.IsComponentClass(menu.componentSlot.component, "destructible") then
			local firstorder
			local n = C.GetNumOrders(menu.componentSlot.component)
			local buf = ffi.new("Order2[?]", n)
			n = C.GetOrders2(buf, n, menu.componentSlot.component)
			if n > 0 then
				firstorder = {}
				firstorder.state = ffi.string(buf[0].state)
				firstorder.statename = ffi.string(buf[0].statename)
				firstorder.orderdef = ffi.string(buf[0].orderdef)
				firstorder.actualparams = tonumber(buf[0].actualparams)
				firstorder.enabled = buf[0].enabled
				firstorder.isinfinite = buf[0].isinfinite
				firstorder.issyncpointreached = buf[0].issyncpointreached
				firstorder.istemporder = buf[0].istemporder
				firstorder.isoverride = buf[0].isoverride

				local orderdefinition = ffi.new("OrderDefinition")
				if firstorder.orderdef ~= nil and C.GetOrderDefinition(orderdefinition, firstorder.orderdef) then
					firstorder.orderdef = {}
					firstorder.orderdef.id = ffi.string(orderdefinition.id)
					firstorder.orderdef.icon = ffi.string(orderdefinition.icon)
					firstorder.orderdef.name = ffi.string(orderdefinition.name)
				else
					firstorder.orderdef = { id = "", icon = "", name = "" }
				end
			end

			if (menu.showPlayerInteractions or (#menu.selectedplayerships == 0)) and firstorder and firstorder.isoverride then
				firstorder.params = GetOrderParams(convertedComponent, 1)

				menu.texts.overrideordername = firstorder.orderdef.name
				local attacker
				if firstorder.orderdef.id == "Flee" then
					if firstorder.params[6] and firstorder.params[6].value then
						local value = ConvertIDTo64Bit(firstorder.params[6].value)
						if value ~= 0 then
							attacker = value
						end
					end
				elseif firstorder.orderdef.id == "Attack" then
					if firstorder.params[1] and firstorder.params[1].value and (firstorder.params[1].type == "object") and (firstorder.params[1].value ~= 0) then
						attacker = firstorder.params[1].value
					end
				elseif firstorder.orderdef.id == "Wait" then
					if firstorder.params[5] and firstorder.params[5].value then
						local value = ConvertIDTo64Bit(firstorder.params[5].value)
						if value ~= 0 then
							attacker = value
						end
					end
				end

				local overrideOrderOptions = {}
					menu.insertInteractionContent("overrideorder", { type = "overrideorder", text = (firstorder.orderdef.id == "Attack") and firstorder.orderdef.name or ReadText(1001, 11228), script = function () return menu.buttonChangeOverrideOrder("Attack", attacker) end, active = (attacker ~= nil) and (firstorder.orderdef.id ~= "Attack"), mouseOverText = ReadText(1026, 3234) })
					menu.insertInteractionContent("overrideorder", { type = "overrideorder", text = (firstorder.orderdef.id == "Flee")   and firstorder.orderdef.name or ReadText(1001, 11220), script = function () return menu.buttonChangeOverrideOrder("Flee", attacker) end,   active = (attacker ~= nil) and (firstorder.orderdef.id ~= "Flee"),   mouseOverText = ReadText(1026, 3232) })
					menu.insertInteractionContent("overrideorder", { type = "overrideorder", text = (firstorder.orderdef.id == "Wait")   and firstorder.orderdef.name or ReadText(1001, 11247), script = function () return menu.buttonChangeOverrideOrder("Wait", attacker) end,   active = (attacker ~= nil) and (firstorder.orderdef.id ~= "Wait"),   mouseOverText = ReadText(1026, 3245) })
			else
				local curtime = GetCurTime()

				local hasbeenattacked = false
				local attacker

				local attackinfo = C.GetLastAttackInfo(menu.componentSlot.component)
				if attackinfo.time + 120 >= curtime then
					hasbeenattacked = true
					attacker = attackinfo.attacker
				end
				for _, ship in ipairs(menu.selectedplayerships) do
					local attackinfo = C.GetLastAttackInfo(ship)
					if attackinfo.time + 120 >= curtime then
						hasbeenattacked = true
						if not attacker then
							attacker = attackinfo.attacker
						end
					end
				end

				local active = true
				local mouseovertext = ""
				if (not hastargetpilot) and (not menu.hasPlayerShipPilot) then
					active = false
					mouseovertext = ReadText(1026, 7830)
				elseif not hasbeenattacked then
					active = false
					mouseovertext = ReadText(1026, 7842)
				end
				menu.insertInteractionContent(((not menu.showPlayerInteractions) and (#menu.selectedplayerships > 0)) and "selected_orders_all" or "main_orders", { type = actiontype, text = menu.orderIconText("Flee") .. ReadText(1041, 551), helpOverlayID = "interactmenu_flee", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonFlee(attacker, false) end, active = active, mouseOverText = mouseovertext })
			end
		end
	elseif actiontype == "fleetlogo" then
		if istobedisplayed and menu.data.ismapunlocked then
			menu.insertInteractionContent("interaction", { type = actiontype, text = ReadText(1001, 11133), script = menu.buttonChangeLogo })
		end
	elseif actiontype == "fleetmanagement" then
		if istobedisplayed and C.IsComponentClass(menu.componentSlot.component, "controllable") and C.IsFleetManagerPlayerEnabled() then
			local isfleetlead = GetComponentData(convertedComponent, "isfleetlead")
			menu.insertInteractionContent("main_orders", { type = actiontype, text = isfleetlead and ReadText(1001, 11147) or ReadText(1001, 11146), helpOverlayID = "interactmenu_fleetmanagement", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonFleetManagement(menu.componentSlot.component, not isfleetlead) end, active = active, mouseOverText = mouseovertext })
		end
	elseif actiontype == "fleetrename" then
		if istobedisplayed and menu.data.ismapunlocked then
			menu.insertInteractionContent("interaction", { type = actiontype, text = ReadText(1001, 7895), script = function () return menu.buttonRename(true) end })
		end
	elseif actiontype == "flyto" then
		local display, active = menu.conditionMoveWait()
		if display then
			menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("MoveWait") .. ReadText(1041, 251), helpOverlayID = "interactmenu_flyto", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonMoveWait(false) end, orderid = "MoveWait", prioritysupported = true })
		end
	elseif actiontype == "follow" then
		if #menu.selectedplayerships > 0 and menu.possibleorders["Follow"] then
			menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("Follow") .. ReadText(1001, 7988), helpOverlayID = "interactmenu_follow", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonFollow(false) end, orderid = "Follow", prioritysupported = true })
		end
	elseif actiontype == "getsupplies" then
		if istobedisplayed and isplayerownedtarget and GetComponentData(convertedComponent, "issupplyship") then
			local active = true
			local mouseovertext = ReadText(1041, 622)
			if menu.hastargetorderloop and (not menu.loopableorders["GetSupplies"]) then
				active = false
				mouseovertext = mouseovertext .. "\n\n" .. ReadText(1026, 7851)
			elseif not hastargetpilot then
				active = false
				mouseovertext = mouseovertext .. "\n\n" .. ReadText(1026, 7801)
			end
			menu.insertInteractionContent("main_orders", { type = actiontype, text = menu.orderIconText("GetSupplies") .. ReadText(1041, 621), script = function () return menu.buttonGetSupplies() end, active = active, mouseOverText = mouseovertext, helpOverlayID = "interact_getsupplies", helpOverlayText = " ", helpOverlayHighlightOnly = true, prioritysupported = true })
		end
	elseif actiontype == "guidance" then
		if (not istargetplayeroccupiedship) and (menu.mode ~= "shipconsole") and C.IsStoryFeatureUnlocked("x4ep1_guidance") then
			local text = ReadText(1001, 3256)
			local useoffset = false
			if C.IsComponentClass(menu.componentSlot.component, "sector") then
				text = ReadText(1001, 3242)
				useoffset = true
			end
			menu.insertInteractionContent((menu.showPlayerInteractions and (not menu.shown)) and "player_interaction" or "interaction", { type = actiontype, text = IsSameComponent(GetActiveGuidanceMissionComponent(), convertedComponent) and ReadText(1001, 3243) or text, helpOverlayID = "interactmenu_guidance", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonGuidance(useoffset) end, mouseOverText = Helper.getInputMouseOverText("INPUT_ACTION_TOGGLE_GUIDANCE") })
		end

		-- kuertee start: center on map
		if menu.mode ~= "shipconsole" and (not menu.shown) then
			menu.insertInteractionContent(
				"interaction",
				{
					type = actiontype,
					text = ReadText(101475, 102),
					helpOverlayID = "",
					helpOverlayText = "",
					helpOverlayHighlightOnly = true,
					script = function () return menu.uix_centerOnMap(convertedComponent) end,
					mouseOverText = "",
				})
			local uix_exitGate
			if C.IsComponentClass(convertedComponent, "gate") then
				local uix_isGateActive = GetComponentData(convertedComponent, "isactive")
				if uix_isGateActive then
					uix_exitGate = ConvertStringTo64Bit(tostring(GetComponentData(convertedComponent, "destination")))
				end
			elseif C.IsComponentClass(convertedComponent, "highway") then
				uix_exitGate = ConvertStringTo64Bit(tostring(GetComponentData(convertedComponent, "exitgate")))
			end
			if IsValidComponent(uix_exitGate) then
				menu.insertInteractionContent(
					"interaction",
					{
						type = actiontype .. "_destination",
						text = ReadText(101475, 103),
						helpOverlayID = "",
						helpOverlayText = "",
						helpOverlayHighlightOnly = true,
						script = function () return menu.uix_centerOnMap(uix_exitGate) end,
						mouseOverText = "",
					})
			end
		end
		-- kuertee end: center on map

	elseif actiontype == "hire" then
		if GetComponentData(convertedComponent, "primarypurpose") == "build" then
			local stations = GetContainedStationsByOwner("player", nil, true)
			for i = #stations, 1, -1 do
				local buildstorage = GetComponentData(stations[i], "buildstorage")
				if not C.DoesConstructionSequenceRequireBuilder(ConvertIDTo64Bit(stations[i])) then
					table.remove(stations, i)
				elseif C.GetNumAssignedConstructionVessels(ConvertIDTo64Bit(buildstorage)) > 0 then
					table.remove(stations, i)
				end
			end
			if #stations > 0 then
				local section = isplayerownedtarget and "assigningbuilder" or "hiringbuilder"
				local playermoney = GetPlayerMoney()
				local fee = tonumber(C.GetBuilderHiringFee())
				if (not isplayerownedtarget) and (playermoney < fee) then
					menu.forceSubSection[section] = ReadText(1001, 2966)
				elseif GetComponentData(convertedComponent, "isreallyenemy") then
					menu.forceSubSection[section] = ReadText(1026, 8014)
				elseif C.IsBuilderBusy(menu.componentSlot.component) then
					menu.forceSubSection[section] = ReadText(1026, 7820)
				else
					local mouseover = (not isplayerownedtarget) and (((fee > playermoney) and ColorText["text_error"] or ColorText["text_success"]) .. ReadText(1001, 7940) .. ReadText(1001, 120) .. " " .. ConvertMoneyString(fee, false, true, nil, true) .. " " .. ReadText(1001, 101) .. "\027X") or ""
					for i, station in ipairs(stations) do
						local station64 = ConvertIDTo64Bit(station)
						menu.insertInteractionContent(section, { type = actiontype, text = Helper.convertColorToText(menu.holomapcolor.playercolor) .. ffi.string(C.GetComponentName(station64)) .. " (" .. ffi.string(C.GetObjectIDCode(station64)) .. ")", helpOverlayID = "interactmenu_hire", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonDeployToStation(menu.componentSlot.component, false, station64) end, mouseOverText = mouseover })
					end
				end
			end
		end
	elseif actiontype == "intersectordefence" then
		if C.IsComponentClass(convertedComponent, "controllable") then
			local isstation = C.IsComponentClass(convertedComponent, "station")
			local commander = ConvertIDTo64Bit(GetCommander(convertedComponent))
			local subordinates = GetSubordinates(convertedComponent)
			local isfleetcommander = (not commander) and (#subordinates > 0)
			local hasintersectorgroup = C.HasSubordinateAssignment(convertedComponent, "positiondefence")
			--print(tostring(#menu.selectedplayerships == 0) .. tostring(istobedisplayed) .. " " .. tostring(GetComponentData(convertedComponent, "shiptype") == "carrier") .. tostring(isstation and C.CanClaimOwnership(convertedComponent)) .. " " .. tostring(isfleetcommander) .. tostring(hasintersectorgroup))
			if (#menu.selectedplayerships == 0) and istobedisplayed and ((GetComponentData(convertedComponent, "shiptype") == "carrier") or isstation) and (isfleetcommander or hasintersectorgroup) then
				local groups = menu.getSubordinatesInGroups(convertedComponent, isstation, isstation and "defence" or nil, isstation)
				local active = true
				local mouseovertext = nil
				if isstation and (not C.CanClaimOwnership(convertedComponent) or (not hasintersectorgroup and not C.HasSubordinateAssignment(convertedComponent, "defence"))) then
					active = false
					mouseovertext = ReadText(1026, 7869) -- Requires a station with an administration module and subordinates assigned to defend the station.
				end

				menu.insertInteractionContent("interaction", { type = actiontype, text = hasintersectorgroup and ReadText(1001, 11135) or ReadText(1001, 11134), active = active, mouseOverText = mouseovertext, script = function () return menu.buttonSetInterSectorDefence(groups, hasintersectorgroup) end })
			end
		end
	elseif actiontype == "livestream" then
		if (menu.mode ~= "shipconsole") then
			local active = true
			local mouseovertext = Helper.getInputMouseOverText("INPUT_ACTION_CINEMATIC_CAMERA")
			local isinternallystored, isinnormalspace, isinliveview, isfriend, isally = GetComponentData(convertedComponent, "isinternallystored", "isinnormalspace", "isinliveview", "isfriend", "isally")
			if isinternallystored then
				active = false
				mouseovertext = ReadText(1026, 7811)
			elseif not isinnormalspace then
				active = false
				mouseovertext = ReadText(1026, 7809)
			elseif not isinliveview then
				local ismilitary = false
				if C.IsComponentClass(convertedComponent, "station") then
					local iswharf, isshipyard, isdefencestation, istradestation = GetComponentData(convertedComponent, "iswharf", "isshipyard", "isdefencestation", "istradestation")
					--print("iswharf: " .. tostring(iswharf) .. ", isshipyard: " .. tostring(isshipyard) .. ", isdefencestation: " .. tostring(isdefencestation))
					ismilitary = (iswharf or isshipyard or isdefencestation) and not istradestation
				elseif C.IsComponentClass(convertedComponent, "ship") then
					local purpose = GetComponentData(convertedComponent, "primarypurpose")
					ismilitary = (purpose == "fight" or purpose == "auxiliary")
				end
				if not isally and ismilitary then
					active = false
					mouseovertext = ReadText(20218, 17)
				elseif not isfriend then
					active = false
					mouseovertext = ReadText(20218, 15)
				end
			elseif not (C.CanSetPlayerCameraCinematicView() and IsComponentOperational(convertedComponent)) then
				active = false
				mouseovertext = ReadText(1001, 9408)
			end
			menu.insertInteractionContent("interaction", { type = actiontype, text = ReadText(1001, 12217), script = menu.buttonLiveStream, active = active, mouseOverText = mouseovertext })
		end
	elseif actiontype == "logicalstationoverview" then
		menu.insertInteractionContent("main", { type = actiontype, text = ReadText(1001,8401), helpOverlayID = "interactmenu_logicalstationoverview", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = menu.buttonStationOverview })
	elseif actiontype == "manageassignments" then
		if istobedisplayed and IsComponentOperational(convertedComponent) and not C.IsUnit(convertedComponent) then
			local commander = C.GetCommander(convertedComponent, 0)
			if (commander.controllableid ~= 0) or (commander.fleetunitid ~= 0) then
				menu.insertInteractionContent("main_assignments", { type = actiontype, text = ReadText(1001, 7810), script = function () menu.buttonRemoveAssignment() end })
				local currentgroup, purpose, shiptype = GetComponentData(convertedComponent, "subordinategroup", "primarypurpose", "shiptype")

				local groups = {}
				local isstation = false
				local isship = false
				if commander.controllableid ~= 0 then
					groups = menu.getSubordinatesInGroups(commander.controllableid, isstation)
					isstation = C.IsComponentClass(commander.controllableid, "station")
					isship = C.IsComponentClass(commander.controllableid, "ship")
				else
					groups = menu.getSubordinatesInFleetUnitGroups(commander.fleetunitid, isstation)
					isship = true
				end

				if isstation and C.CanClaimOwnership(menu.componentSlot.component) then
					menu.insertAssignSubActions("main_assignments_positiondefence", "positiondefence", menu.buttonChangeAssignment, groups, isstation, isstation, currentgroup)
				end
				-- defence
				menu.insertAssignSubActions("main_assignments_defence", "defence", menu.buttonChangeAssignment, groups, isstation, isstation, currentgroup)
				-- supplyfleet
				if shiptype == "resupplier" then
					menu.insertAssignSubActions("main_assignments_supplyfleet", "supplyfleet", menu.buttonChangeAssignment, groups, isstation, true, currentgroup)
				end
				if isstation then
					-- trading
					menu.insertAssignSubActions("main_assignments_trade", "trade", menu.buttonChangeAssignment, groups, isstation, true, currentgroup, (purpose == "mine") and (ColorText["text_warning"] .. ReadText(1026, 8608)) or "")
					menu.insertAssignSubActions("main_assignments_prospect", "prospect", menu.buttonChangeAssignment, groups, isstation, true, currentgroup)
					if purpose == "mine" then
						-- mining
						menu.insertAssignSubActions("main_assignments_mining", "mining", menu.buttonChangeAssignment, groups, isstation, true, currentgroup)
					else
						-- trading for buildstorage
						menu.insertAssignSubActions("main_assignments_tradeforbuildstorage", "tradeforbuildstorage", menu.buttonChangeAssignment, groups, isstation, true, currentgroup)
					end
					if purpose == "salvage" then
						menu.insertAssignSubActions("main_assignments_salvage", "salvage", menu.buttonChangeAssignment, groups, isstation, true, currentgroup)
					end
				elseif isship then
					-- position defence
					local commandershiptype
					if commander.controllableid ~= 0 then
						commandershiptype = GetComponentData(ConvertStringToLuaID(tostring(commander.controllableid)), "shiptype")
					else
						local unitinfo = C.GetFleetUnitInfo(commander.fleetunitid)
						commandershiptype = GetMacroData(ffi.string(unitinfo.macro), "shiptype")
					end
					local parentcommander = C.GetCommander(commander.controllableid, commander.fleetunitid)
					local isfleetcommander = (parentcommander.controllableid == 0) and (commander.fleetunitid == 0)
					if (commandershiptype == "carrier") and isfleetcommander then
						menu.insertAssignSubActions("main_assignments_positiondefence", "positiondefence", menu.buttonChangeAssignment, groups, isstation, nil, currentgroup)
					end
					menu.insertAssignSubActions("main_assignments_attack", "attack", menu.buttonChangeAssignment, groups, isstation, nil, currentgroup)
					menu.insertAssignSubActions("main_assignments_interception", "interception", menu.buttonChangeAssignment, groups, isstation, nil, currentgroup)
					menu.insertAssignSubActions("main_assignments_bombardment", "bombardment", menu.buttonChangeAssignment, groups, isstation, nil, currentgroup)
					menu.insertAssignSubActions("main_assignments_follow", "follow", menu.buttonChangeAssignment, groups, isstation, true, currentgroup)
					if commander.controllableid ~= 0 then
						local buf = ffi.new("Order")
						if C.GetDefaultOrder(buf, commander.controllableid) then
							menu.insertAssignSubActions("main_assignments_assist", "assist", menu.buttonChangeAssignment, groups, isstation, true, currentgroup)
						end
					end

					-- IALuir start: aegs call-back
					if menu.uix_callbacks["aegs_map_rightMenu_shipassignments_insert_02"] then
						local state,main_o,assignment_o,purpose_o
						for uix_id, uix_callback in pairs (menu.uix_callbacks["aegs_map_rightMenu_shipassignments_insert_02"]) do
							state,main_o,assignment_o,purpose_o = uix_callback(GetComponentData(commander, "macro"))
							if state and purpose == purpose_o then
								menu.insertAssignSubActions(main_o, assignment_o, menu.buttonChangeAssignment, groups, isstation, true, currentgroup)
							end
						end
					end
					-- IALuir end: aegs call-back

					if commandershiptype == "resupplier" then
						menu.insertAssignSubActions("main_assignments_trade", "trade", menu.buttonChangeAssignment, groups, isstation, true, currentgroup)
					end
					if (commandershiptype == "miningrig") then
						menu.insertAssignSubActions("main_assignments_prospect", "prospect", menu.buttonChangeAssignment, groups, isstation, nil, currentgroup)
						if (purpose == "mine") then
							menu.insertAssignSubActions("main_assignments_mining", "mining", menu.buttonChangeAssignment, groups, isstation, nil, currentgroup)
						end
					end
				end
			end
			if menu.numshipswithcommander > 1 then
				menu.insertInteractionContent("selected_assignments_all", { type = actiontype, text = ReadText(1001, 7887), script = function () menu.buttonRemoveAssignment(true) end })
			end
			-- manage multiple selected ships with the interacted object as commander
			if (menu.numassignableships == 0) and (#menu.shipswithcurrentcommander > 0) then
				local subordinates = GetSubordinates(convertedComponent)

				local allresupplier = true
				local allmining = true
				local allnomining = true
				local alltugs = true
				for _, ship in ipairs(menu.shipswithcurrentcommander) do
					local purpose, shiptype = GetComponentData(ship, "primarypurpose", "shiptype")
					if shiptype ~= "resupplier" then
						allresupplier = false
					end
					if purpose == "mine" then
						allnomining = false
					end
					if purpose ~= "mine" then
						allmining = false
					end
					if shiptype ~= "tug" then
						alltugs = false
					end
				end

				local isstation = C.IsComponentClass(menu.componentSlot.component, "station")
				local isship = C.IsComponentClass(menu.componentSlot.component, "ship")
				local groups = menu.getSubordinatesInGroups(menu.componentSlot.component, isstation)
				-- defence
				menu.insertAssignSubActions("selected_change_assignments_defence", "defence", menu.buttonChangeAssignment, groups, isstation, isstation)
				-- supplyfleet
				if allresupplier then
					menu.insertAssignSubActions("selected_change_assignments_supplyfleet", "supplyfleet", menu.buttonChangeAssignment, groups, isstation, true)
				end
				if isstation then
					if C.CanClaimOwnership(menu.componentSlot.component) then
						menu.insertAssignSubActions("selected_change_assignments_positiondefence", "positiondefence", menu.buttonChangeAssignment, groups, isstation, isstation)
					end
					-- trading
					menu.insertAssignSubActions("selected_change_assignments_trade", "trade", menu.buttonChangeAssignment, groups, isstation, true, nil, (not allnomining) and (ColorText["text_warning"] .. ReadText(1026, 8609)) or "")
					menu.insertAssignSubActions("selected_change_assignments_prospect", "prospect", menu.buttonChangeAssignment, groups, isstation, true)
					if allmining then
						-- mining
						menu.insertAssignSubActions("selected_change_assignments_mining", "mining", menu.buttonChangeAssignment, groups, isstation, true)
					elseif allnomining then
						-- trading for buildstorage
						menu.insertAssignSubActions("selected_change_assignments_tradeforbuildstorage", "tradeforbuildstorage", menu.buttonChangeAssignment, groups, isstation, true)
					end
					if alltugs then
						menu.insertAssignSubActions("selected_change_assignments_salvage", "salvage", menu.buttonChangeAssignment, groups, isstation, true)
					end
				elseif isship then
					-- position defence
					local shiptype = GetComponentData(convertedComponent, "shiptype")
					local parentcommander = ConvertIDTo64Bit(GetCommander(convertedComponent))
					local isfleetcommander = (not parentcommander) and (#subordinates > 0)
					if (shiptype == "carrier") and isfleetcommander then
						menu.insertAssignSubActions("selected_change_assignments_positiondefence", "positiondefence", menu.buttonChangeAssignment, groups, isstation, nil)
					end
					menu.insertAssignSubActions("selected_change_assignments_attack", "attack", menu.buttonChangeAssignment, groups, isstation, nil)
					menu.insertAssignSubActions("selected_change_assignments_interception", "interception", menu.buttonChangeAssignment, groups, isstation, nil)
					menu.insertAssignSubActions("selected_change_assignments_bombardment", "bombardment", menu.buttonChangeAssignment, groups, isstation, nil)
					menu.insertAssignSubActions("selected_change_assignments_follow", "follow", menu.buttonChangeAssignment, groups, isstation, true)
					local buf = ffi.new("Order")
					if C.GetDefaultOrder(buf, menu.componentSlot.component) then
						menu.insertAssignSubActions("selected_change_assignments_assist", "assist", menu.buttonChangeAssignment, groups, isstation, true)
					end

					-- IALuir start: aegs call-back
					if menu.uix_callbacks["aegs_map_rightMenu_shipassignments_insert_03"] then
						local state,main_o,assignment_o
						for uix_id, uix_callback in pairs (menu.uix_callbacks["aegs_map_rightMenu_shipassignments_insert_03"]) do
							state,main_o,assignment_o = uix_callback(GetComponentData(convertedComponent, "macro"),allmining,alltugs)
							if state then
								menu.insertAssignSubActions(main_o, assignment_o, menu.buttonChangeAssignment, groups, isstation, true)
							end
						end
					end
					-- IALuir end: aegs call-back

					if shiptype == "resupplier" then
						menu.insertAssignSubActions("selected_change_assignments_trade", "trade", menu.buttonChangeAssignment, groups, isstation, true)
					end
					if (shiptype == "miningrig") then
						menu.insertAssignSubActions("selected_change_assignments_prospect", "prospect", menu.buttonChangeAssignment, groups, isstation, nil)
						if allmining then
							menu.insertAssignSubActions("selected_change_assignments_mining", "mining", menu.buttonChangeAssignment, groups, isstation, nil)
						end
					end
				end
			end
		end
	elseif actiontype == "markashostile" then
		if (menu.mode ~= "shipconsole") and (not GetComponentData(convertedComponent, "isreallyplayerowned")) then
			local active = true
			local mouseovertext = ""
			if GetComponentData(convertedComponent, "ishostile") then
				active = false
				mouseovertext = ReadText(1026, 7853)
			end
			menu.insertInteractionContent((menu.showPlayerInteractions and (not menu.shown)) and "player_interaction" or "interaction", { type = actiontype, text = ReadText(1001, 11114), helpOverlayID = "interactmenu_markashostile", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = menu.buttonMarkAsHostile, active = active, mouseOverText = mouseovertext })
		end
	elseif actiontype == "mining" then
		if #menu.selectedplayerships > 0 and menu.possibleorders["MiningPlayer"] then
			if menu.offsetcomponent and (menu.offsetcomponent ~= 0) and C.IsComponentClass(menu.offsetcomponent, "sector") then
				local pos = ffi.new("Coord3D", { x = menu.offset.x, y = menu.offset.y, z = menu.offset.z })
				local nummineables = C.GetNumMineablesAtSectorPos(menu.offsetcomponent, pos)
				local mineables = ffi.new("YieldInfo[?]", nummineables)
				nummineables = C.GetMineablesAtSectorPos(mineables, nummineables, menu.offsetcomponent, pos)
				local miningwares = {}
				for i = 0, nummineables - 1 do
					if mineables[i].amount > 10 then
						local ware = ffi.string(mineables[i].wareid)
						table.insert(miningwares, { ware = ware, name = GetWareData(ware, "name"), amount = 0 })
						local entry = miningwares[#miningwares]
						for _, ship in ipairs(menu.selectedplayerships) do
							if GetWareCapacity(ship, ware, true) > 0 then
								entry.amount = entry.amount + 1
							end
						end
					end
				end
				table.sort(miningwares, Helper.sortName)
				local found = false
				for _, entry in ipairs(miningwares) do
					if entry.amount > 0 then
						found = true
						menu.insertInteractionContent("mining", { type = actiontype, text = entry.name, text2 = Helper.convertColorToText(menu.holomapcolor.playercolor) .. ((entry.amount == 1) and ReadText(1001, 7851) or string.format(ReadText(1001, 7801), entry.amount)), script = function () return menu.buttonMining(entry.ware, false) end, orderid = "MiningPlayer", prioritysupported = true })
					end
				end
				if not found then
					menu.forceSubSection["mining"] = ReadText(1026, 7823)
				end
			end
		end
	elseif actiontype == "paintmod" then
		if istobedisplayed then
			menu.insertInteractionContent(((not menu.showPlayerInteractions) and (#menu.selectedplayerships > 0)) and "selected_orders_all" or "interaction", { type = actiontype, text = ReadText(1001, 7859), helpOverlayID = "interactmenu_paintmod", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = menu.buttonPaintMod })
		end
	elseif actiontype == "player_docktotrade" then
		local tradeoffers = GetTradeList(convertedComponent)
		if not isplayerownedtarget and menu.possibleorders["Player_DockToTrade"] and (#tradeoffers == 0) and GetComponentData(convertedComponent, "isdock") and (menu.numdockingpossible > 0) then
			menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("Player_DockToTrade") .. ReadText(1001, 7858), helpOverlayID = "interactmenu_docktotrade", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonPlayerDockToTrade(false) end, orderid = "Player_DockToTrade", prioritysupported = true })	-- Dock to trade
		end
	elseif actiontype == "proceedwithorders" then
		if istobedisplayed and isplayerownedtarget then
			local iswaitingforsignal = false
			local numorders = C.GetNumOrders(menu.componentSlot.component)
			if numorders > 0 then
				local orderparams = GetOrderParams(ConvertStringTo64Bit(tostring(menu.componentSlot.component)), 1)
				for i, param in ipairs(orderparams) do
					if param.name == "releasesignal" and type(param.value) == "table" and param.value[1] == "playerownedship_proceed" then
						iswaitingforsignal = true
						break
					end
				end
			end

			local infotext = ""
			if iswaitingforsignal then
				if menu.numwaitingforsignal == 0 then
					-- only the currently targeted ship is affected, show nothing
					infotext = ""
				else
					-- target ship and selected ships
					infotext = " " .. ColorText["text_negative"] .. "(" .. menu.texts.targetShortName .. " + " .. ((menu.numwaitingforsignal == 1) and ReadText(1001, 7851) or string.format(ReadText(1001, 7801), menu.numwaitingforsignal)) .. ")"
				end
			elseif menu.numwaitingforsignal > 0 then
				infotext = " " .. ColorText["text_positive"] .. "(" .. ((menu.numwaitingforsignal == 1) and ReadText(1001, 7851) or string.format(ReadText(1001, 7801), menu.numwaitingforsignal)) .. ")"
			end
			if iswaitingforsignal or (menu.numwaitingforsignal > 0) then
				menu.insertInteractionContent(((not menu.showPlayerInteractions) and (#menu.selectedplayerships > 0) and (menu.numremovableorders > 0)) and "selected_orders" or "main_orders", { type = actiontype, text = ReadText(1002, 2033) .. infotext, helpOverlayID = "interactmenu_proceedwithorders", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = menu.buttonProceedWithOrders, hidetarget = true })
			end
		end
	elseif actiontype == "protectstation" then
		if #menu.selectedplayerships > 0 and isplayerownedtarget and menu.possibleorders["ProtectStation"] then
			menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("ProtectStation") .. ReadText(1001, 7989), helpOverlayID = "interactmenu_protectstation", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonProtect(false) end, orderid = "ProtectStation", prioritysupported = true })
		end
	elseif actiontype == "putintostorage" then
		local isdocked = GetComponentData(convertedComponent, "isdocked")
		if istobedisplayed and isdocked then
			local container = C.GetContextByClass(menu.componentSlot.component, "container", false)
			if container ~= 0 then
				local parentwalkablemodule = C.GetContextByClass(menu.componentSlot.component, "walkablemodule", false)
				-- check if the ship is at a showroom dock
				local isatshowroom = GetComponentData(ConvertStringToLuaID(tostring(parentwalkablemodule)), "isshowroommodule")
				local isatventuredock = false
				if not isatshowroom then
					-- check if the ship is at a venture dock
					local ventureplatforms = {}
					Helper.ffiVLA(ventureplatforms, "UniverseID", C.GetNumVenturePlatforms, C.GetVenturePlatforms, container)
					for _, platform in ipairs(ventureplatforms) do
						local docks = {}
						Helper.ffiVLA(docks, "UniverseID", C.GetNumVenturePlatformDocks, C.GetVenturePlatformDocks, platform)
						for _, dock in ipairs(docks) do
							if dock == parentwalkablemodule then
								isatventuredock = true
								break
							end
						end
						if isatventuredock then
							break
						end
					end
				end
				if (not isatshowroom) and (not isatventuredock) then
					local text = ReadText(1001, 11107)
					local active = true
					local mouseovertext = ""
					if not C.IsShipAtExternalDock(menu.componentSlot.component) then
						text = ReadText(1001, 7890)
						if C.IsShipBeingRetrieved(menu.componentSlot.component) then
							active = false
							mouseovertext = ReadText(1026, 7858)
						end
					elseif not C.HasContainerFreeInternalShipStorage(container, menu.componentSlot.component) then
						active = false
						mouseovertext = ReadText(1026, 7849)
					elseif not C.CanPutShipIntoStorage(container, menu.componentSlot.component) then
						active = false
						mouseovertext = ReadText(1026, 7850)
					end

					menu.insertInteractionContent("interaction", { type = actiontype, text = text, script = function () return menu.buttonPutIntoStorage(container, menu.componentSlot.component) end, active = active, mouseOverText = mouseovertext })
				end
			end
		end
	elseif actiontype == "recallsubs" then
		if istobedisplayed and C.IsComponentClass(menu.componentSlot.component, "controllable") then
			local subordinates = GetSubordinates(convertedComponent)
			if #subordinates > 0 then
				menu.insertInteractionContent("main_orders", { type = actiontype, text = ReadText(1001, 7830), helpOverlayID = "interactmenu_recallsubs", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonRecallSubordinates(menu.componentSlot.component, subordinates) end })
			end
		end
	elseif actiontype == "removeallorders" then
		if istobedisplayed and (not GetComponentData(convertedComponent, "isdeployable")) and not C.IsUnit(convertedComponent) then
			local hasremoveableorders = false
			local hasdockandwaitorder = false
			local numorders = C.GetNumOrders(menu.componentSlot.component)
			local currentorders = ffi.new("Order[?]", numorders)
			numorders = C.GetOrders(currentorders, numorders, menu.componentSlot.component)
			for i = numorders, 1, -1 do
				local isdocked, isdocking = GetComponentData(convertedComponent, "isdocked", "isdocking")
				if (i == 1) and ((ffi.string(currentorders[0].orderdef) == "DockAndWait") and (isdocked or isdocking)) then
					-- do nothing - removing the dock order would create an undock order ... rather have the ship stay put [Nick]
					hasdockandwaitorder = true
				else
					if C.RemoveOrder(menu.componentSlot.component, i, false, true) then
						hasremoveableorders = true
						break
					end
				end
			end

			local buf = ffi.new("Order")
			if C.GetDefaultOrder(buf, menu.componentSlot.component) and (numorders == 1) and hasdockandwaitorder then
				local mouseovertext = ReadText(1026, 7841)
				menu.insertInteractionContent(((not menu.showPlayerInteractions) and (#menu.selectedplayerships > 0)) and "selected_orders_all" or "main_orders", { type = actiontype, text = ReadText(1001, 11117), helpOverlayID = "interactmenu_resumeduties", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonRemoveAllOrders(false, false, true) end, active = active, mouseOverText = mouseovertext, hidetarget = true })
			else
				local active = hasremoveableorders or (menu.numremovableorders > 0)
				local mouseovertext = active and ReadText(1026, 7841) or ReadText(1026, 7833)
				menu.insertInteractionContent(((not menu.showPlayerInteractions) and (#menu.selectedplayerships > 0)) and "selected_orders_all" or "main_orders", { type = actiontype, text = ReadText(1001, 7832), helpOverlayID = "interactmenu_removeallorders", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonRemoveAllOrders(false, false) end, active = active, mouseOverText = mouseovertext, hidetarget = true })
			end
		end
	elseif actiontype == "removeallordersandwait" then
		if istobedisplayed and IsComponentOperational(convertedComponent) and (not GetComponentData(convertedComponent, "isdeployable")) and not C.IsUnit(convertedComponent) then
			local hasremoveableorders = false
			local numorders = C.GetNumOrders(menu.componentSlot.component)
			local currentorders = ffi.new("Order[?]", numorders)
			numorders = C.GetOrders(currentorders, numorders, menu.componentSlot.component)
			for i = numorders, 1, -1 do
				local isdocked, isdocking = GetComponentData(convertedComponent, "isdocked", "isdocking")
				if (i == 1) and ((ffi.string(currentorders[0].orderdef) == "DockAndWait") and (isdocked or isdocking)) then
					-- do nothing - removing the dock order would create an undock order ... rather have the ship stay put [Nick]
				else
					if C.RemoveOrder(menu.componentSlot.component, i, false, true) then
						hasremoveableorders = true
						break
					end
				end
			end
			local currentdefaultorder = ffi.new("Order")
			if C.GetDefaultOrder(currentdefaultorder, menu.componentSlot.component) then
				if (ffi.string(currentdefaultorder.orderdef) ~= "Wait") and (ffi.string(currentdefaultorder.orderdef) ~= "DockAndWait") then
					hasremoveableorders = true
				end
			end
			local hasloop = ffi.new("bool[1]", 0)
			C.GetOrderQueueFirstLoopIdx(menu.componentSlot.component, hasloop)
			if hasloop[0] then
				hasremoveableorders = true
			end

			local commander = ConvertIDTo64Bit(GetCommander(convertedComponent))
			if commander and (commander ~= 0) and (commander ~= ConvertStringTo64Bit(tostring(C.GetPlayerOccupiedShipID()))) then
				hasremoveableorders = true
			end

			local numremovableorders = math.max(menu.numremovableorders, menu.numremovabledefaultorders)
			local active = hasremoveableorders or (numremovableorders > 0)
			local mouseovertext = active and ReadText(1026, 7834) or ReadText(1026, 7835)
			menu.insertInteractionContent(((not menu.showPlayerInteractions) and (#menu.selectedplayerships > 0)) and "selected_orders_all" or "main_orders", { type = actiontype, text = ReadText(1001, 7889), helpOverlayID = "interactmenu_removeallordersandwait", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonRemoveAllOrders(true, true) end, active = active, hidetarget = true, mouseOverText = mouseovertext })
		end
	elseif actiontype == "removebuildstorage" then
		if istobedisplayed then
			menu.insertInteractionContent("interaction", { type = actiontype, text = ReadText(1001, 11149), script = function () return menu.buttonRemoveBuildStorage(false) end })
		end
	elseif actiontype == "rename" then
		if istobedisplayed and menu.data.ismapunlocked then
			menu.insertInteractionContent("interaction", { type = actiontype, text = ReadText(1001, 1114), script = function () return menu.buttonRename(false) end })
		end
	elseif actiontype == "rescueinrange" then
		local display, active, mouseovertext = menu.conditionRescueInRange()
		if display then
			menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("RescueInRange") .. ReadText(1041, 901), helpOverlayID = "interactmenu_rescueinrange", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonRescueInRange(false) end, hidetarget = true, orderid = "RescueInRange", active = active, mouseOverText = mouseovertext, prioritysupported = true } )
		end
	elseif actiontype == "rescueship" then
		local display, active, mouseovertext = menu.conditionRescueShip()
		if display then
			menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("RescueShip") .. ReadText(1041, 891), helpOverlayID = "interactmenu_rescueship", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonRescueShip(false) end, orderid = "RescueShip", active = active, mouseOverText = mouseovertext, prioritysupported = true })
		end
	elseif actiontype == "salvagecollect" then
		local display, active = menu.conditionSalvageCollect()
		if display then
			menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("SalvageCollect") .. ReadText(1041, 801), helpOverlayID = "interactmenu_salvagecollect", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonSalvageCollect(false) end, orderid = "SalvageCollect", prioritysupported = true })
		end
	elseif actiontype == "salvagecrush" then
		local display, active = menu.conditionSalvageCrush()
		if display then
			menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("SalvageCrush") .. ReadText(1041, 831), helpOverlayID = "interactmenu_salvagecrush", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonSalvageCrush(false) end, orderid = "SalvageCrush", prioritysupported = true })
		end
	elseif actiontype == "salvagedeliver" then
		if (menu.possibleorders["SalvageDeliver"] or menu.possibleorders["SalvageDeliver_NoTrade"]) and C.HasContainerProcessingModule(menu.componentSlot.component) and (not GetComponentData(convertedComponent, "isenemy")) then
			local hastowingship = false
			local ware
			local hasloop = ffi.new("bool[1]", 0)
			for _, ship in ipairs(menu.selectedplayerships) do
				if (GetComponentData(ship, "shiptype") == "tug") then
					C.GetOrderQueueFirstLoopIdx(ship, hasloop)
					if hasloop[0] then
						break
					end
				end
				local towedobject = C.GetTowedObject(ship)
				if towedobject ~= 0 then
					local recyclingwares = GetComponentData(ConvertStringTo64Bit(tostring(towedobject)), "recyclingwares")
					if #recyclingwares > 0 then
						hastowingship = true
						ware = recyclingwares[1].ware
						break
					end
				end
			end

			if hastowingship or hasloop[0] then
				local active = true
				if hasloop[0] then
					menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("SalvageDeliver_NoTrade") .. ReadText(1041, 811), helpOverlayID = "interactmenu_salvagedeliver", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonSalvageDeliver_NoTrade(false) end, active = active, orderid = "SalvageDeliver_NoTrade" })
				else
					local tradeoffers = GetTradesForWare(convertedComponent, ware, true)
					if #tradeoffers == 0 then
						active = false
						mouseovertext = ReadText(1001, 2973)
					end
					menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("SalvageDeliver") .. ReadText(1041, 811), helpOverlayID = "interactmenu_salvagedeliver", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonSalvageDeliver(false, ware, tradeoffers[1]) end, orderid = "SalvageDeliver", active = active, mouseOverText = mouseovertext })
				end
			end
		end
	elseif (actiontype == "selfdestruct") then
		if GetComponentData(convertedComponent, "isdeployable") then
			local selecteddeployable = convertedComponent
			if #menu.selectedplayerdeployables > 0 then
				selecteddeployable = nil
			end
			menu.insertInteractionContent("main", { type = actiontype, text = ReadText(1001, 11127), script = function () return menu.buttonSelfDestructDeployables(selecteddeployable) end })
		end
	elseif actiontype == "sellships" then
		if #menu.selectedplayerships > 0 and menu.data.ismapunlocked then
			if not isplayerownedtarget then
				local shiptrader, isdock, iswharf, isshipyard, owner = GetComponentData(convertedComponent, "shiptrader", "isdock", "iswharf", "isshipyard", "owner")
				local doesbuyshipsfromplayer = GetFactionData(owner, "doesbuyshipsfromplayer")
				if shiptrader and isdock and (iswharf or isshipyard) and doesbuyshipsfromplayer then
					local cansell = false
					for _, ship in ipairs(menu.selectedplayerships) do
						if C.CanContainerBuildShip(menu.componentSlot.component, ship) and GetComponentData(ship, "issellable") then
							cansell = true
							break
						end
					end
					if cansell then
						menu.insertInteractionContent("selected_orders", { type = actiontype, text = (#menu.selectedplayerships == 1) and ReadText(1001, 7855) or ReadText(1001, 7856), helpOverlayID = "interactmenu_sellships", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = menu.buttonSellShips })
					end
				end
			end
		end
	elseif actiontype == "showupkeep" then
		if istobedisplayed and menu.data.ismapunlocked then
			local found = false
			local numMissions = GetNumMissions()
			for i = 1, numMissions do
				local missionID, name, description, difficulty, threadtype, maintype, subtype, subtypename, faction, reward, rewardtext, _, _, _, _, _, missiontime, _, abortable, disableguidance, associatedcomponent, alertLevel = GetMissionDetails(i)

				if maintype == "upkeep" then
					if associatedcomponent then
						local rawcontainer = C.GetContextByRealClass(ConvertIDTo64Bit(associatedcomponent), "container", true)
						if rawcontainer ~= 0 then
							local container = ConvertStringTo64Bit(tostring(rawcontainer))
							if container == menu.componentSlot.component then
								found = true
								break
							end
						end
					end
				end
			end

			if found then
				menu.insertInteractionContent("main", { type = actiontype, text = ReadText(1001, 11123), script = menu.buttonShowUpkeepMissions })
			end
		end
	elseif actiontype == "singletrade" then
		if (#menu.selectedplayerships > 0) and (menu.numorderloops > 0) and menu.data.ismapunlocked then
			local owner = GetComponentData(convertedComponent, "owner")
			local hastradeoffers = GetFactionData(owner, "hastradeoffers")

			local active = true
			local mouseOverText = ""
			if not hastradeoffers then
				active = false
				mouseOverText = ReadText(1026, 7866)
			elseif not menu.hasPlayerShipPilot then
				active = false
				mouseOverText = ReadText(1026, 7830)
			end

			local hasbuy, hassell
			local tradeoffers = GetTradeList(convertedComponent, menu.selectedplayerships[1], false)
			for _, tradedata in pairs(tradeoffers) do
				if tradedata.isselloffer then
					hassell = true
				end
				if tradedata.isbuyoffer then
					hasbuy = true
				end
				if hassell and hasbuy then
					break
				end
			end
			if hassell then
				menu.insertInteractionContent("trade_orders", { text = menu.orderIconText("SingleBuy")  .. ReadText(1001, 11112), script = function () return menu.buttonTrade(false, nil, "SingleBuy") end,  active = active, mouseOverText = mouseovertext })
			end
			if hasbuy then
				menu.insertInteractionContent("trade_orders", { text = menu.orderIconText("SingleSell") .. ReadText(1001, 11113), script = function () return menu.buttonTrade(false, nil, "SingleSell") end, active = active, mouseOverText = mouseovertext })
			end
		end
	elseif actiontype == "stopandholdfire" then
		if istargetinplayersquad or istargetplayeroccupiedship then
			menu.insertInteractionContent("playersquad_orders", { type = actiontype, text = ReadText(1001, 7870), helpOverlayID = "interactmenu_stopandholdfire", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonPlayerSquadStopAndHoldFire(true) end, hidetarget = true })	-- Fleet: Stop and hold fire
		end
	elseif actiontype == "tacticalattack" then
		local display, active, mouseovertext, fleetcommanders = menu.conditionTacticalAttack()
		if display then
			menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("TacticalOrder") .. ReadText(1041, 731), helpOverlayID = "interactmenu_tacticalattack", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonTacticalAttack(fleetcommanders, false) end, orderid = "TacticalOrder", prioritysupported = true })
		end
	elseif actiontype == "targetobject" then
		local convertedComponent = ConvertStringTo64Bit(tostring(menu.componentSlot.component))
		local playersector = C.GetContextByClass(C.GetPlayerID(), "sector", false)
		local target = 0
		if C.IsComponentClass(menu.componentSlot.component, "highway") then
			local issuperhighway, entrygate = GetComponentData(convertedComponent, "issuperhighway", "entrygate")
			if issuperhighway then
				target = ConvertIDTo64Bit(entrygate)
			else
				target = menu.componentSlot.component
			end
		else
			target = menu.componentSlot.component
		end
		local targetsector = C.GetContextByClass(target, "sector", false)
		local allowfirstperson = C.IsExternalTargetMode() or C.IsExternalViewActive()
		if (target ~= C.GetPlayerControlledShipID()) and (allowfirstperson or (not IsFirstPerson())) and (playersector == targetsector) then
			menu.insertInteractionContent("interaction", { type = actiontype, text = ReadText(1005, 168), script = menu.buttonTargetObject, mouseOverText = Helper.getInputMouseOverText("INPUT_ACTION_ADDON_DETAILMONITOR_T") })
		end
	elseif actiontype == "targetview" then
		if menu.mode ~= "shipconsole" then
			local playersector = C.GetContextByClass(C.GetPlayerID(), "sector", false)
			local target = 0
			if C.IsComponentClass(menu.componentSlot.component, "highway") then
				local issuperhighway, entrygate = GetComponentData(convertedComponent, "issuperhighway", "entrygate")
				if issuperhighway then
					target = ConvertIDTo64Bit(entrygate)
				else
					target = menu.componentSlot.component
				end
			else
				target = menu.componentSlot.component
			end
			local targetsector = C.GetContextByClass(target, "sector", false)
			local active = true
			local mouseovertext = Helper.getInputMouseOverText("INPUT_ACTION_TARGET_VIEW")
			if GetComponentData(convertedComponent, "isdockedinternally") then
				active = false
				mouseovertext = ReadText(1026, 7811)
			elseif C.IsExternalViewDisabled() then
				active = false
				mouseovertext = ReadText(1026, 7812)
			elseif (not C.IsPlayerCameraTargetViewPossible(target, true)) or (playersector ~= targetsector) then
				active = false
				mouseovertext = ReadText(1026, 7809)
			elseif target == C.GetPlayerControlledShipID() then
				active = false
				mouseovertext = ReadText(1026, 7810)
			end
			menu.insertInteractionContent("interaction", { type = actiontype, text = ReadText(1001, 7807), script = menu.buttonExternal, active = active, mouseOverText = mouseovertext })
		end
	elseif actiontype == "teleport" then
		local isally, isdeployable = GetComponentData(convertedComponent, "isally", "isdeployable")
		if (isplayerownedtarget or (C.IsComponentClass(menu.componentSlot.component, "station") and isally)) and (not isdeployable) and (not C.IsUnit(menu.componentSlot.component)) then
			if menu.componentSlot.component ~= ConvertStringTo64Bit(tostring(C.GetPlayerOccupiedShipID())) then
				local active = false
				local mouseovertext = Helper.getInputMouseOverText("INPUT_ACTION_TELEPORT_ACTION")
				local teleportrequest = ffi.string(C.CanTeleportPlayerTo(menu.componentSlot.component, false, (menu.mode == "shipconsole") and isplayerownedtarget))
				if teleportrequest == "granted" then
					active = true
				elseif teleportrequest == "instorage" then
					mouseovertext = ReadText(1026, 7811)
				elseif teleportrequest == "malfunction" then
					mouseovertext = ReadText(1026, 7812)
				elseif teleportrequest == "research" then
					mouseovertext = ReadText(1026, 7813)
				elseif teleportrequest == "range" then
					mouseovertext = ReadText(1026, 7814)
				elseif teleportrequest == "size" then
					mouseovertext = ReadText(1026, 7815)
				elseif teleportrequest == "slot" then
					mouseovertext = ReadText(1026, 7816)
				end
				menu.insertInteractionContent("interaction", { type = actiontype, text = (menu.mode == "shipconsole") and ReadText(1001, 7854) or ReadText(1001, 7808), helpOverlayID = "interactmenu_teleport", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = menu.buttonTeleport, active = active, mouseOverText = mouseovertext })
			end
		end
	elseif actiontype == "travelmode" then
		if istobedisplayed then
			local active = true
			local mouseovertext = ""
			if not C.CanStartTravelMode(menu.componentSlot.component) then
				active = false
				mouseovertext = ReadText(1026, 7855)
			end
			local currentactivity = GetPlayerActivity()

			menu.insertInteractionContent("interaction", { type = actiontype, text = (currentactivity == "travel") and ReadText(1001, 11116) or ReadText(1001, 11115), script = function () return menu.buttonTravelMode(currentactivity ~= "travel") end })
		end
	elseif actiontype == "upgrade" then
		local shiptrader, isdock, issupplyship, owner = GetComponentData(convertedComponent, "shiptrader", "isdock", "issupplyship", "owner")
		local doessellshipstoplayer = GetFactionData(owner, "doessellshipstoplayer")
		if (#menu.selectedplayerships > 0) and menu.possibleorders["Repair"] and isdock and (C.IsComponentClass(menu.componentSlot.component, "station") or issupplyship) and (menu.numorderloops == 0) then
			local active = false
			local haspilot = false
			for _, ship in ipairs(menu.selectedplayerships) do
				local pilot = GetComponentData(ship, "assignedpilot")
				if pilot then
					haspilot = true
					if C.CanContainerEquipShip(menu.componentSlot.component, ship) or (isplayerownedtarget and C.CanContainerSupplyShip(menu.componentSlot.component, ship)) then
						active = true
						break
					end
				end
			end
			-- don't show option for npcs if they are missing the shiptrader, but do for player objects
			if (C.IsComponentClass(menu.componentSlot.component, "station") and shiptrader) or isplayerownedtarget then
				local mouseovertext
				if not doessellshipstoplayer then
					active = false
					mouseovertext = ReadText(1026, 7865)
				elseif not shiptrader then
					active = false
					mouseovertext = ReadText(1026, 7827)
				elseif not haspilot then
					-- no one has a pilot, show that
					mouseovertext = ReadText(1026, 7830)
				elseif (not active) and (#menu.selectedplayerships > 0) then
					-- if the option is inactive, all ships are either capships or not, so only check the first one
					if C.IsComponentClass(menu.selectedplayerships[1], "ship_l") or C.IsComponentClass(menu.selectedplayerships[1], "ship_xl") then
						mouseovertext = issupplyship and ReadText(1026, 7828) or ReadText(1026, 7805)
					else
						mouseovertext = ReadText(1026, 7804)
					end
				end
				menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("Repair") .. (issupplyship and ReadText(1001, 7876) or ReadText(1001, 7826)), helpOverlayID = "interactmenu_upgrade", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonUpgrade(true) end, active = active, mouseOverText = mouseovertext, orderid = "Repair" })
			end
		end
	elseif actiontype == "upgradeships" then
		local shiptrader, isdock, issupplyship, owner = GetComponentData(convertedComponent, "shiptrader", "isdock", "issupplyship", "owner")
		local doessellshipstoplayer = GetFactionData(owner, "doessellshipstoplayer")
		local dockedships = {}
		if C.IsComponentClass(menu.componentSlot.component, "container") then
			Helper.ffiVLA(dockedships, "UniverseID", C.GetNumDockedShips, C.GetDockedShips, menu.componentSlot.component, "player")
		end

		-- start: cpsdo call-back (rightMenu shipBuilding insert)
		local inserted = false
		if menu.uix_callbacks["cpsdo_map_rightMenu_shipBuildShip_insert"] then
			for uix_id, uix_callback in pairs(menu.uix_callbacks["cpsdo_map_rightMenu_shipBuildShip_insert"]) do
				local ok, state, entry = pcall(
					uix_callback,
					shiptrader,
					isdock,
					GetComponentData(convertedComponent, "macro"),
					doessellshipstoplayer,
					isplayerownedtarget,
					actiontype,
					menu
				)

				if ok and state and type(entry) == "table" then
					local category = entry.category or "main"

					menu.insertInteractionContent(category, {
						type              = entry.type or actiontype, -- 默认沿用 buildships
						text              = entry.text or ReadText(1001, 7875),
						helpOverlayID     = entry.helpOverlayID or "interactmenu_buildship",
						helpOverlayText   = entry.helpOverlayText or " ",
						helpOverlayHighlightOnly = (entry.helpOverlayHighlightOnly ~= false),
						script            = entry.script or (function () return menu.buttonShipConfig("purchase") end),
						active            = (entry.active ~= false),
						mouseOverText     = entry.mouseOverText or "",
					})

					inserted = true
				end
			end
		end
		-- end: cpsdo call-back

		-- IALuir start: aegs call-back
		if menu.uix_callbacks["aegs_map_rightMenu_shipBuilding_insert"] then
			for uix_id, uix_callback in pairs(menu.uix_callbacks["aegs_map_rightMenu_shipBuilding_insert"]) do
				local state, entry = uix_callback(
					shiptrader,
					isdock,
					GetComponentData(convertedComponent, "macro"),
					doessellshipstoplayer,
					isplayerownedtarget,
					"purchase",
					issupplyship,
					menu.componentSlot.component,
					dockedships
				)
				if state and type(entry) == "table" then
					menu.insertInteractionContent(entry.category or "main", {
						type = entry.type or "buildships",
						text = entry.text or ReadText(1001, 7875),
						helpOverlayID = entry.helpOverlayID or "interactmenu_buildship",
						helpOverlayText = entry.helpOverlayText or " ",
						helpOverlayHighlightOnly = (entry.helpOverlayHighlightOnly ~= false),
						script = entry.script or function () return menu.buttonShipConfig("purchase") end,
						active = (entry.active ~= false),
						mouseOverText = entry.mouseOverText or ""
					})
				end

				state, entry = uix_callback(
					shiptrader,
					isdock,
					GetComponentData(convertedComponent, "macro"),
					doessellshipstoplayer,
					isplayerownedtarget,
					"upgrade",
					issupplyship,
					menu.componentSlot.component,
					dockedships
				)
				if state and type(entry) == "table" then
					menu.insertInteractionContent(entry.category or "main", {
						type = entry.type or actiontype,
						text = entry.text or (issupplyship and ReadText(1001, 7877) or ReadText(1001, 7841)),
						helpOverlayID = entry.helpOverlayID or "interactmenu_upgradeships",
						helpOverlayText = entry.helpOverlayText or " ",
						helpOverlayHighlightOnly = (entry.helpOverlayHighlightOnly ~= false),
						script = entry.script or function () return menu.buttonShipConfig("upgrade") end,
						active = (entry.active ~= false),
						mouseOverText = entry.mouseOverText or ""
					})
				end
			end
		end
		-- IALuir end: aegs call-back

		if isdock and (C.IsComponentClass(menu.componentSlot.component, "station") or issupplyship) then
			local active = false
			for _, ship in ipairs(dockedships) do
				if C.CanContainerEquipShip(menu.componentSlot.component, ship) or (isplayerownedtarget and C.CanContainerSupplyShip(menu.componentSlot.component, ship)) then
					active = true
					break
				end
			end
			-- don't show option for npcs if they are missing the shiptrader, but do for player objects
			if (C.IsComponentClass(menu.componentSlot.component, "station") and shiptrader) or isplayerownedtarget then
				local mouseovertext
				if not doessellshipstoplayer then
					active = false
					mouseovertext = ReadText(1026, 7865)
				elseif not shiptrader then
					active = false
					mouseovertext = ReadText(1026, 7827)
				elseif not active then
					if #dockedships > 0 then
						-- if the option is inactive, all ships are either capships or not, so only check the first one
						if C.IsComponentClass(dockedships[1], "ship_l") or C.IsComponentClass(dockedships[1], "ship_xl") then
							mouseovertext = ReadText(1026, 7807)
						else
							mouseovertext = ReadText(1026, 7806)
						end
					else
						mouseovertext = ReadText(1026, 7808)
					end
				end
				menu.insertInteractionContent("main", { type = actiontype, text = issupplyship and ReadText(1001, 7877) or ReadText(1001, 7841), helpOverlayID = "interactmenu_upgradeships", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonShipConfig("upgrade") end, active = active, mouseOverText = mouseovertext })
			end
		end
	elseif actiontype == "showroomdockat" then
		if menu.possibleorders["DockAndWait"] and isplayerownedtarget then
			if C.GetNumShowRoomModules(menu.componentSlot.component) > 0 then
				local isalreadydocked = true
				for _, ship in ipairs(menu.selectedplayerships) do
					local parentcontainer = C.GetContextByClass(ship, "container", false)
					if parentcontainer ~= 0 then
						if parentcontainer == menu.componentSlot.component then
							local parentwalkablemodule = C.GetContextByClass(ship, "walkablemodule", false)
							-- check if the ship is at a showroom dock
							local isatshowroom = GetComponentData(ConvertStringToLuaID(tostring(parentwalkablemodule)), "isshowroommodule")
							if not isatshowroom then
								isalreadydocked = false
								break
							end
						else
							isalreadydocked = false
						end
					else
						isalreadydocked = false
						break
					end
				end
				local active = (not isalreadydocked) and (menu.numshowroomdockingpossible > 0)
				local mouseovertext = ReadText(1026, 7874)
				if isalreadydocked then
					mouseovertext = mouseovertext .. "\n\n" .. ReadText(1026, 7846)
				elseif not active then
					mouseovertext = mouseovertext .. "\n\n" .. ColorText["text_error"] .. ReadText(1026, 7824)
				end
				menu.insertInteractionContent("selected_orders", { type = actiontype, text = menu.orderIconText("DockAndWait") .. ReadText(1001, 11154), helpOverlayID = "interactmenu_showroomdock", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonDock(false, nil, true) end, active = active, mouseOverText = mouseovertext })
			end
		end
	elseif actiontype == "venturedockat" then
		if menu.possibleorders["DockAndWait"] and GetComponentData(convertedComponent, "isdock") then
			local ventureplatforms = {}
			Helper.ffiVLA(ventureplatforms, "UniverseID", C.GetNumVenturePlatforms, C.GetVenturePlatforms, menu.componentSlot.component)
			for _, platform in ipairs(ventureplatforms) do
				local currentdockareas = {}
				local hasdock = false
				local notdocked = false
				for i = #menu.selectedplayerships, 1, -1 do
					local ship = menu.selectedplayerships[i]
					if C.IsComponentClass(menu.componentSlot.component, "container") then
						local parentdockingbay = C.GetContextByClass(ship, "dockarea", false)
						if parentdockingbay ~= 0 then
							table.insert(currentdockareas, parentdockingbay)
						else
							notdocked = true
						end
						if C.HasVenturerDock(menu.componentSlot.component, ship, platform) then
							hasdock = true
						end
					end
				end
				if hasdock then
					local docks = {}
					local dockindex = {}
					Helper.ffiVLA(docks, "UniverseID", C.GetNumVenturePlatformDocks, C.GetVenturePlatformDocks, platform)
					local counts = {
						["XL_L"] = 0,
						["M_S"] = 0,
					}
					for _, dock in ipairs(docks) do
						dockindex[tostring(dock)] = true
						local docksizes = GetComponentData(ConvertStringTo64Bit(tostring(dock)), "docksizes")
						-- docksizes always return the biggest possible size of a dockingbay contained in the dockarea
						counts["XL_L"] = counts["XL_L"] + (docksizes.docks_xl or 0) + (docksizes.docks_l or 0)
						counts["M_S"]  = counts["M_S"]  + (docksizes.docks_m or 0)  + (docksizes.docks_s or 0)
					end
					local dockstring = ""
					if counts["XL_L"] > 0 then
						if dockstring ~= "" then
							dockstring = dockstring .. " "
						end
						dockstring = dockstring .. "[" .. counts["XL_L"] .. ReadText(1001, 42) .. " " .. ReadText(1001, 7863) .. "]"
					end
					if counts["M_S"] > 0 then
						if dockstring ~= "" then
							dockstring = dockstring .. " "
						end
						dockstring = dockstring .. "[" .. counts["M_S"] .. ReadText(1001, 42) .. " " .. ReadText(1001, 7864) .. "]"
					end

					local isalreadydocked = true
					if notdocked then
						-- some ship is not docked at all
						isalreadydocked = false
					else
						for _, dockarea in ipairs(currentdockareas) do
							if not dockindex[tostring(dockarea)] then
								-- some ship is not docked at this platform
								isalreadydocked = false
								break
							end
						end
					end
					local active = not isalreadydocked
					local mouseovertext = ""
					if isalreadydocked then
						mouseovertext = ReadText(1026, 7846)
					end

					menu.insertInteractionContent("venturedock", { type = actiontype, text = ffi.string(C.GetComponentName(platform)), text2 = dockstring, helpOverlayID = "interactmenu_ventureatdock", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonDock(false, platform) end, active = active, mouseOverText = mouseovertext, orderid = "DockAndWait" })
				end
			end
		end
	elseif actiontype == "venturepatron" then
		if menu.data.ismapunlocked then
			menu.insertInteractionContent("main", { type = actiontype, text = ReadText(1001, 11802), script = menu.buttonVenturePatron })
		end
	elseif actiontype == "venturereportname" then
		if menu.data.ismapunlocked then
			menu.insertInteractionContent("venturereport", { type = actiontype, text = ReadText(1001, 12114), script = menu.buttonVentureReportShip })
		end
	elseif actiontype == "venturereportusername" then
		if menu.data.ismapunlocked then
			menu.insertInteractionContent("venturereport", { type = actiontype, text = ReadText(1001, 12111), script = menu.buttonVentureReportUser })
		end
	elseif actiontype == "wareexchange" then
		if (#menu.selectedplayerships > 0) and isplayerownedtarget and (not GetComponentData(convertedComponent, "isdeployable")) and (not C.IsUnit(convertedComponent)) and (menu.numorderloops == 0) then
			local hasrealship = false
			for _, ship in ipairs(menu.selectedplayerships) do
				if (not GetComponentData(ship, "isdeployable")) and (not C.IsComponentClass(ship, "spacesuit")) then
					hasrealship = true
					break
				end
			end
			if hasrealship then
				local active = menu.showPlayerInteractions or menu.hasPlayerShipPilot
				local mouseovertext = (not active) and ReadText(1026, 7830) or ""
				if menu.showPlayerInteractions then
					local occupiedship = C.GetPlayerOccupiedShipID()

					local isbuilderbusy = false
					local numorders = C.GetNumOrders(menu.componentSlot.component)
					local currentorders = ffi.new("Order[?]", numorders)
					numorders = C.GetOrders(currentorders, numorders, menu.componentSlot.component)
					for i = 1, numorders do
						if ffi.string(currentorders[i - 1].orderdef) == "DeployToStation" then
							if ffi.string(currentorders[i - 1].state) == "critical" then
								isbuilderbusy = true
								break
							end
						end
					end

					if C.GetCommonContext(occupiedship, menu.componentSlot.component, true, true, C.GetContextByClass(occupiedship, "zone", false), false) == 0 then
						active = false
						mouseovertext = ReadText(1026, 7856)
					elseif not GetComponentData(convertedComponent, "assignedaipilot") then
						active = false
						mouseovertext = ReadText(1026, 7830)
					elseif isbuilderbusy then
						active = false
						mouseovertext = ReadText(1001, 7939)
					end
				else
					if C.IsComponentClass(menu.componentSlot.component, "ship") and C.IsBuilderBusy(menu.componentSlot.component) then
						active = false
						mouseovertext = ReadText(1026, 7820)
					end
				end

				if C.IsComponentClass(menu.componentSlot.component, "container") then
					menu.insertInteractionContent(menu.showPlayerInteractions and "player_interaction" or "trade_orders", { type = actiontype, text = menu.orderIconText("TradeExchange") .. ReadText(1001, 7820), script = function () return menu.buttonTrade(true) end, active = active, mouseOverText = mouseovertext })
				end
				if menu.buildstorage then
					menu.insertInteractionContent(menu.showPlayerInteractions and "player_interaction" or "trade_orders", { type = actiontype, text = menu.orderIconText("TradeExchange") .. ReadText(1001, 7820), script = function () return menu.buttonTrade(true, menu.buildstorage) end, buildstorage = true, active = active, mouseOverText = mouseovertext })
				end
			end
		end
	elseif actiontype == "withdrawandhold" then
		if istargetinplayersquad or istargetplayeroccupiedship then
			menu.insertInteractionContent("playersquad_orders", { type = actiontype, text = ReadText(1001, 7871), script = function () return menu.buttonPlayerSquadWithdrawAndHold(true) end, hidetarget = true })	-- Fleet: Withdraw and hold
		end
	elseif actiontype == "withdrawfromcombat" then
		if istargetinplayersquad or istargetplayeroccupiedship then
			menu.insertInteractionContent("playersquad_orders", { type = actiontype, text = ReadText(1001, 7872), script = function () return menu.buttonPlayerSquadWithdrawFromCombat(true) end, hidetarget = true })	-- Fleet: Withdraw from combat
		end
	elseif actiontype == "cheat_satellite" then
		if menu.offsetcomponent and (menu.offsetcomponent ~= 0) then
			menu.insertInteractionContent("cheats", { type = actiontype, text = "Place satellite", script = menu.buttonSatelliteCheat }) -- (cheat only)
		end
	elseif actiontype == "cheat_navbeacon" then
		if menu.offsetcomponent and (menu.offsetcomponent ~= 0) then
			menu.insertInteractionContent("cheats", { type = actiontype, text = "Place nav beacon", script = menu.buttonNavBeaconCheat }) -- (cheat only)
		end
	elseif actiontype == "cheat_resourceprobe" then
		if menu.offsetcomponent and (menu.offsetcomponent ~= 0) then
			menu.insertInteractionContent("cheats", { type = actiontype, text = "Place resource probe", script = menu.buttonResourceProbeCheat }) -- (cheat only)
		end
	elseif actiontype == "cheat_takeownership" then
		if not isplayerownedtarget then
			menu.insertInteractionContent("cheats", { type = actiontype, text = "Take ownership", script = menu.buttonOwnerCheat }) -- (cheat only)
		end
	elseif actiontype == "cheat_warp" then
		if menu.offsetcomponent and (menu.offsetcomponent ~= 0) then
			menu.insertInteractionContent("cheats", { type = actiontype, text = "Warp here", script = menu.buttonWarpCheat }) -- (cheat only)
		end
	-- start uix_callback
	elseif menu.uix_callbacks["insertLuaAction_insert_custom_action"] then
		for uix_id, uix_callback in pairs (menu.uix_callbacks["insertLuaAction_insert_custom_action"]) do
			uix_callback(actiontype, istobedisplayed)
		end
	-- end uix_callback
	else
		DebugError("Unknown LuaAction type '" .. actiontype .. "'! [Florian]")
	end

	-- kuertee start: multi-rename
	-- note: disabled because "interaction" section is not always listed. multi-rename added with uix_multiRename_addButton() instead.
	-- Helper.debugText_forced("actiontype", actiontype)
	-- if actiontype == "rename" then
	-- 	local hasPlayerOwnedSelectedOtherObjects
	-- 	if menu.selectedotherobjects and #menu.selectedotherobjects > 0 then
	-- 		for _, object in ipairs(menu.selectedotherobjects) do
	-- 			if IsValidComponent(object) then
	-- 				local isplayerowned = GetComponentData(ConvertStringTo64Bit(tostring(object)), "isplayerowned")
	-- 				if isplayerowned then
	-- 					hasPlayerOwnedSelectedOtherObjects = true
	-- 					break
	-- 				end
	-- 			end
	-- 		end
	-- 	end
	-- 	Helper.debugText_forced("#menu.selectedplayerships", #menu.selectedplayerships)
	-- 	Helper.debugText_forced("hasPlayerOwnedSelectedOtherObjects", hasPlayerOwnedSelectedOtherObjects)
	-- 	Helper.debugText_forced("#menu.selectedplayerdeployables", #menu.selectedplayerdeployables)
	-- 	if #menu.selectedplayerships > 0 or hasPlayerOwnedSelectedOtherObjects or #menu.selectedplayerdeployables > 0 then
	-- 		uix_multiRename_objects = menu.uix_multiRename_getObjects()
	-- 		Helper.debugText_forced("uix_multiRename_objects", uix_multiRename_objects)
	-- 		menu.insertInteractionContent(
	-- 			"interaction",
	-- 			{
	-- 				type = actiontype,
	-- 				text = ReadText(1001, 1114),
	-- 				text2 = string.format(ReadText(1001, 11105), #uix_multiRename_objects),
	-- 				helpOverlayID = "",
	-- 				helpOverlayText = "",
	-- 				helpOverlayHighlightOnly = true,
	-- 				script = function () return menu.buttonRename(nil, true) end,
	-- 				mouseOverText = "",
	-- 			})
	-- 	end
	-- end
	-- kuertee end: multi-rename
end

function menu.prepareData()
	menu.data = {}
	menu.data.convertedComponent = ConvertStringTo64Bit(tostring(menu.componentSlot.component))
	menu.data.istargetinplayersquad = false
	menu.data.istargetplayeroccupiedship = false
	menu.data.hastargetpilot = false
	if (menu.data.convertedComponent ~= 0) then
		menu.data.isplayerownedtarget = GetComponentData(menu.data.convertedComponent, "isplayerowned")
		menu.data.istargetinplayersquad = menu.playerSquad[menu.data.convertedComponent]
		--print("istargetinplayersquad: " .. tostring(menu.data.istargetinplayersquad) .. ", commander: " .. tostring(GetCommander(menu.data.convertedComponent)) .. ", occupiedship: " .. ConvertStringTo64Bit(tostring(C.GetPlayerOccupiedShipID())))

		menu.data.istargetplayeroccupiedship = (ConvertStringTo64Bit(tostring(C.GetPlayerOccupiedShipID())) == menu.data.convertedComponent)
		--print("istargetplayeroccupiedship: " .. tostring(menu.data.istargetplayeroccupiedship) .. ", occupiedship: " .. ConvertStringTo64Bit(tostring(C.GetPlayerOccupiedShipID())) .. ", convertedComponent: " .. tostring(menu.data.convertedComponent))

		menu.data.hastargetpilot = GetComponentData(menu.data.convertedComponent, "assignedpilot") ~= nil

		if C.IsComponentClass(menu.componentSlot.component, "controllable") then
			local hasloop = ffi.new("bool[1]", 0)
			C.GetOrderQueueFirstLoopIdx(menu.componentSlot.component, hasloop)
			menu.data.hastargetorderloop = hasloop[0]
		end
	end
	menu.data.ismapunlocked = C.IsStoryFeatureUnlocked("x4ep1_map")
	menu.data.ismissionmanagementunlocked = C.IsStoryFeatureUnlocked("x4ep1_missionmanagement")
end

function menu.prepareActions()
	menu.checkPlayerActivity = nil
	menu.forceSubSection = {}
	menu.prepareSections()

	local convertedComponent = menu.data.convertedComponent

	local hasanydisplayed = false
	-- player actions
	if (not menu.fleetunit) and (not menu.selectedfleetunit) and (not menu.componentOrder) and (not menu.syncpoint) and (not menu.syncpointorder) and (not menu.intersectordefencegroup) and (not menu.construction) and (not menu.mission) and (not menu.missionoffer) and (not menu.subordinategroup) and (menu.mode ~= "shipconsole" or (menu.isdockedship)) then
		local isknown = C.IsObjectKnown(menu.componentSlot.component)
		local n = C.GetNumCompSlotPlayerActions(menu.componentSlot)
		if n == 0 then
			return false
		end
		local buf = ffi.new("UIAction[?]", n)
		n = C.GetCompSlotPlayerActions(buf, n, menu.componentSlot)

		local definedactions = {}
		local actions = {}
		for i = 0, n - 1 do
			local actiontype = ffi.string(buf[i].type)
			table.insert(actions, {
				id = buf[i].id,
				text = ffi.string(buf[i].text),
				active = buf[i].ispossible,
				actiontype = actiontype,
				istobedisplayed = buf[i].istobedisplayed,
			})
			definedactions[actiontype] = #actions
		end

		if (not definedactions["lua;behaviourinspection"]) or (not actions[definedactions["lua;behaviourinspection"]].istobedisplayed) or (menu.componentSlot.component == C.GetPlayerControlledShipID()) then
			if menu.behaviourInspectionComponent and (not menu.shown) then
				menu.insertInteractionContent("behaviourinspection", { type = "stopbehaviourinspection", text = ColorText["behaviour_inspection_text"] .. "\27[menu_behaviourinspection_exit]\27X " .. ReadText(1001, 11145), helpOverlayID = "interactmenu_stopbehaviourinspection", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = menu.buttonStopBehaviourInspection })
			end
		end

		if #menu.selectedplayerships == 1 then
			local lastorder = C.GetMostRecentOrderFromInteractMenu(menu.selectedplayerships[1])
			menu.lastorder = {
				state = ffi.string(lastorder.state),
				statename = ffi.string(lastorder.statename),
				orderdef = ffi.string(lastorder.orderdef),
				actualparams = lastorder.actualparams,
				enabled = lastorder.enabled,
				isinfinite = lastorder.isinfinite,
				issyncpointreached = lastorder.issyncpointreached,
				istemporder = lastorder.istemporder,
				isoverride = lastorder.isoverride,
				ispriority = lastorder.ispriority,
				params = {}
			}

			if menu.lastorder.state ~= "" then
				local params = GetOrderParams(menu.selectedplayerships[1], "lastinteractmenu")
				for _, param in ipairs(params) do
					menu.lastorder.params[param.name] = param
				end

				local text = "\27[menu_repeat] " .. ReadText(1001, 11161)
				local text2 = menu.orderdefs[menu.lastorder.orderdef].name
				local display, active

				if menu.lastorder.orderdef == "MoveWait" then
					display, active = menu.conditionMoveWait()
				elseif menu.lastorder.orderdef == "Attack" then
					if menu.lastorder.params["disable"].value then
						local targetclasses = menu.lastorder.params["behaviortargetclasses"].value
						display, active = menu.conditionAttackSurfaceElements((#targetclasses == 1) and targetclasses[1] or nil)
						if #targetclasses > 1 then
							text2 = text2 .. ReadText(1001, 120) .. " " .. ReadText(1001, 11129)
						elseif targetclasses[1] == "turret" then
							text2 = text2 .. ReadText(1001, 120) .. " " .. ReadText(1001, 11132)
						elseif targetclasses[1] == "shieldgenerator" then
							text2 = text2 .. ReadText(1001, 120) .. " " .. ReadText(1001, 11131)
						elseif targetclasses[1] == "engine" then
							text2 = text2 .. ReadText(1001, 120) .. " " .. ReadText(1001, 11130)
						end
					else
						display, active = menu.conditionAttack()
					end
				elseif menu.lastorder.orderdef == "AttackInRange" then
					display, active = menu.conditionAttackInRange()
				elseif menu.lastorder.orderdef == "Collect" then
					display, active = menu.conditionCollect()
				elseif menu.lastorder.orderdef == "CollectDeployables" then
					display, active = menu.conditionCollectDeployable()
				elseif menu.lastorder.orderdef == "CollectLockbox" then
					display, active = menu.conditionCollectLockbox()
				elseif menu.lastorder.orderdef == "CollectDropsInRadius" then
					display, active = menu.conditionCollectRadius()
				elseif menu.lastorder.orderdef == "DeployObjectAtPosition" then
					display, active = menu.conditionDeployAtPosition(menu.lastorder.params["objectstodeploy"].value[1])
					text2 = text2 .. ReadText(1001, 120) .. " " .. GetMacroData(menu.lastorder.params["objectstodeploy"].value[1], "name")
				elseif menu.lastorder.orderdef == "Explore" then
					display, active = menu.conditionExplore()
				elseif menu.lastorder.orderdef == "ExploreUpdate" then
					display, active = menu.conditionExploreUpdate()
				elseif menu.lastorder.orderdef == "RescueInRange" then
					display, active = menu.conditionRescueInRange()
				elseif menu.lastorder.orderdef == "RescueShip" then
					display, active = menu.conditionRescueShip()
				elseif menu.lastorder.orderdef == "SalvageCollect" then
					display, active = menu.conditionSalvageCollect()
				elseif menu.lastorder.orderdef == "SalvageCrush" then
					display, active = menu.conditionSalvageCrush()
				elseif menu.lastorder.orderdef == "SalvageInRadius" then
					display, active = menu.conditionSalvageInRadius()
				elseif menu.lastorder.orderdef == "TacticalOrder" then
					display, active = menu.conditionTacticalAttack()
				end

				if display and active then
					local mouseovertext = text .. " " .. text2
					if menu.lastorder.ispriority then
						text2 = text2 .. " " .. ColorText["holomap_order_priority_active"] .. "\27[warning]" .. "\27[order_queue]"
					else
						text2 = text2 .. " " .. ColorText["interactmenu_queueorder"] .. "\27[order_queue]"
					end

					menu.insertInteractionContent("selected_orders", { type = "repeatlastorder", text = text, text2 = text2, mouseOverText = mouseovertext, helpOverlayID = "interactmenu_repeatlastorder", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = menu.buttonRepeatLastOrder })
				end
			end
		end

		-- start uix_callback
		if menu.uix_callbacks["prepareActions_prepare_custom_action"] then
			for uix_id, uix_callback in pairs (menu.uix_callbacks["prepareActions_prepare_custom_action"]) do
				uix_callback(actions, definedactions)
			end
		end
		-- end uix_callback

		for i, action in ipairs(actions) do
			local entry = {}
			entry.id = action.id
			entry.text = action.text
			entry.active = action.active
			local actiontype = action.actiontype
			if (not menu.shown) and (actiontype == "containertrade") then
				entry.script = function () return menu.buttonTrade(false) end
			elseif (not menu.shown) and (actiontype == "info") then
				entry.script = menu.buttonInfo
				entry.active = menu.data.ismapunlocked
				entry.helpOverlayID = "interactmenu_info"
				entry.helpOverlayText = " "
				entry.helpOverlayHighlightOnly = true
			elseif (not menu.shown) and (actiontype == "comm") then
				entry.script = menu.buttonComm
			else
				entry.script = function () return menu.buttonPerformPlayerAction(entry.id, actiontype) end
			end

			local basetype, luatype = string.match(actiontype, "(.+);(.+)")
			if (not menu.buildStationMode) or config.buildStationModeAllowedActions[luatype] then
				local istobedisplayed = action.istobedisplayed
				hasanydisplayed = hasanydisplayed or istobedisplayed

				if isknown or (actiontype == "info") or (luatype == "guidance") then
					if basetype == "lua" then
						menu.insertLuaAction(luatype, istobedisplayed)
					elseif istobedisplayed then
						if actiontype == "containertrade" then
							local owner = GetComponentData(convertedComponent, "owner")
							local hastradeoffers = GetFactionData(owner, "hastradeoffers")
							if not hastradeoffers then
								entry.active = false
								entry.mouseOverText = ReadText(1026, 7866)
							end
							if (not menu.showPlayerInteractions) and (#menu.selectedplayerships > 0) then
								if menu.numshipsexcludingspacesuits > 0 then
									if C.IsComponentClass(menu.componentSlot.component, "container") then
										entry.active = entry.active and menu.hasPlayerShipPilot
										entry.mouseOverText = (not menu.hasPlayerShipPilot) and ReadText(1026, 7830) or ""
										if menu.numorderloops == 0 then
											entry.text = menu.orderIconText("TradePerform") .. entry.text
											entry.helpOverlayID = "interactmenu_trade"
											entry.helpOverlayText = " "
											entry.helpOverlayHighlightOnly = true
											menu.insertInteractionContent("trade_orders", entry)
										else
											local hasbuy, hassell
											local tradeoffers = GetTradeList(convertedComponent, menu.selectedplayerships[1], false)
											for _, tradedata in pairs(tradeoffers) do
												if tradedata.isselloffer then
													hassell = true
												end
												if tradedata.isbuyoffer then
													hasbuy = true
												end
												if hassell and hasbuy then
													break
												end
											end
											if hassell then
												menu.insertInteractionContent("trade_orders", { text = menu.orderIconText("SingleBuy")  .. ReadText(1001, 11110), script = function () return menu.buttonTrade(false, nil, "SingleBuy") end,  active = entry.active, mouseOverText = entry.mouseOverText })
											end
											if hasbuy then
												menu.insertInteractionContent("trade_orders", { text = menu.orderIconText("SingleSell") .. ReadText(1001, 11111), script = function () return menu.buttonTrade(false, nil, "SingleSell") end, active = entry.active, mouseOverText = entry.mouseOverText })
											end
										end
									end
									if menu.buildstorage then
										if menu.numorderloops == 0 then
											menu.insertInteractionContent("trade_orders", { text = menu.orderIconText("TradePerform") .. ReadText(1001, 7819), script = function () return menu.buttonTrade(false, menu.buildstorage) end, buildstorage = true, active = entry.active and menu.hasPlayerShipPilot, mouseOverText = (entry.mouseOverText ~= "") and entry.mouseOverText or ((not menu.hasPlayerShipPilot) and ReadText(1026, 7830) or "") })
										else
											menu.insertInteractionContent("trade_orders", { text = menu.orderIconText("SingleSell") .. ReadText(1001, 11111), script = function () return menu.buttonTrade(false, menu.buildstorage, "SingleSell") end, buildstorage = true, active = entry.active, mouseOverText = entry.mouseOverText })
										end
									end
								end
							else
								entry.text = ReadText(1001, 1113)
								if C.IsComponentClass(menu.componentSlot.component, "container") then
									entry.text = menu.orderIconText("TradePerform") .. entry.text
									menu.insertInteractionContent("trade", entry)
								end
								if menu.buildstorage then
									menu.insertInteractionContent("trade", { text = menu.orderIconText("TradePerform") .. ReadText(1001, 1113), script = function () return menu.buttonTrade(false, menu.buildstorage) end, buildstorage = true, active = entry.active, mouseOverText = entry.mouseOverText })
								end
							end
						elseif actiontype == "hack" then
							if menu.showPlayerInteractions then
								menu.insertInteractionContent("player_interaction", entry)
							end
						elseif actiontype == "scan" then
							if menu.showPlayerInteractions then
								if not entry.active then
									if GetPlayerActivity() ~= "scan" then
										entry.mouseOverText = ReadText(1026, 7803)
									else
										entry.mouseOverText = ReadText(1026, 7809)
									end
								else
									entry.mouseOverText = Helper.getInputMouseOverText("INPUT_ACTION_SCAN_ACTION")
								end
								entry.helpOverlayID = "interactmenu_scan"
								entry.helpOverlayText = " "
								entry.helpOverlayHighlightOnly = true
								menu.checkPlayerActivity = true
								menu.insertInteractionContent("player_interaction", entry)
							end
						elseif (actiontype == "comm") then
							if not entry.active then
								if C.IsComponentClass(menu.componentSlot.component, "controllable") and GetControlEntity(convertedComponent) then
									entry.mouseOverText = ReadText(1026, 7802)
								else
									entry.mouseOverText = ReadText(1026, 7801)
								end
							else
								entry.mouseOverText = Helper.getInputMouseOverText("INPUT_ACTION_COMM_ACTION")
							end
							menu.insertInteractionContent("interaction", entry)
						elseif (actiontype == "detach") then
							if GetComponentData(convertedComponent, "isdeployable") and (#menu.selectedplayerdeployables > 1) then
								local isactive = GetComponentData(convertedComponent, "isactive")
								menu.insertInteractionContent("main", { text = isactive and ReadText(1001, 7883) or ReadText(1001, 7882), text2 = string.format(ReadText(1001, 7884), #menu.selectedplayerdeployables), helpOverlayID = "interactmenu_detach", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonActivateDeployables(isactive) end,  })
							else
								entry.helpOverlayID = "interactmenu_deactivatesatellite"
								entry.helpOverlayText = " "
								entry.helpOverlayHighlightOnly = true
								menu.checkPlayerActivity = true
								menu.insertInteractionContent("main", entry)
							end
						elseif (actiontype == "info") then
							entry.mouseOverText = Helper.getInputMouseOverText("INPUT_ACTION_INFO_ACTION")
							menu.insertInteractionContent("main", entry)
						elseif (actiontype == "matchspeed") then
							if not entry.active then
								entry.mouseOverText = ReadText(1026, 7802)
							else
								entry.mouseOverText = Helper.getInputMouseOverText("INPUT_STATE_MATCH_SPEED")
							end
							menu.insertInteractionContent("main", entry)
						elseif actiontype == "tow" then
							if not entry.active then
								if not C.CanBeTowed(menu.componentSlot.component) then
									entry.mouseOverText = ReadText(1026, 7859)
								else
									entry.mouseOverText = ReadText(1026, 7814)
								end
							end
							menu.insertInteractionContent("main", entry)
						elseif (actiontype == "ejectrecyclable") then
							local scrapbuffer = GetComponentData(convertedComponent, "scrapbuffer")
							table.sort(scrapbuffer, Helper.sortWareName)
							for ware, amount in pairs(scrapbuffer) do
								if (entry.mouseOverText ~= nil) and (entry.mouseOverText ~= "") then
									entry.mouseOverText = entry.mouseOverText .. "\n"
								end
								entry.mouseOverText = GetWareData(ware, "name") .. ReadText(1001, 120) .. " " .. ConvertIntegerString(amount, true, 0, true)
							end
							menu.insertInteractionContent("main_orders", entry)
						elseif (actiontype == "imgui") then
							menu.insertInteractionContent("cheats", entry)
						else
							menu.insertInteractionContent("main", entry)
						end
					end
				end
			end
		end

		for _, entries in pairs(menu.actions) do
			if #entries > 0 then
				hasanydisplayed = true
			end
		end

		if (not hasanydisplayed) and menu.buildStationMode then
			return false
		end

		if menu.componentMissions and (type(menu.componentMissions) == "table") and menu.data.ismapunlocked and menu.data.ismissionmanagementunlocked then
			for _, missionid in ipairs(menu.componentMissions) do
				local missiondetails = C.GetMissionIDDetails(missionid)
				if ffi.string(missiondetails.mainType) ~= "guidance" then
					menu.insertInteractionContent("main", { text = ReadText(1001, 7850) .. " (" .. ffi.string(missiondetails.missionName) .. ")", script = function () return menu.buttonMissionShow(missionid) end, active = true })
				end
			end
		end
	end

	if menu.componentOrder then
		hasanydisplayed = true
		-- orders (not action based at all)
		menu.insertInteractionContent("order", { type = "removethisorder", text = ReadText(1001, 7831), helpOverlayID = "interactmenu_removethisorder", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = menu.buttonRemoveOrder, active = (menu.componentOrder.queueidx > 0) and C.RemoveOrder(menu.componentSlot.component, menu.componentOrder.queueidx, false, true), mouseOverText = (menu.componentOrder.queueidx == 0) and ReadText(1026, 7844) or "" })
		-- Remove all orders
		local hasremoveableorders = false
		local numorders = C.GetNumOrders(menu.componentSlot.component)
		local currentorders = ffi.new("Order[?]", numorders)
		numorders = C.GetOrders(currentorders, numorders, menu.componentSlot.component)
		for i = numorders, 1, -1 do
			local isdocked, isdocking = GetComponentData(convertedComponent, "isdocked", "isdocking")
			if (i == 1) and ((ffi.string(currentorders[0].orderdef) == "DockAndWait") and (isdocked or isdocking)) then
				-- do nothing - removing the dock order would create an undock order ... rather have the ship stay put [Nick]
			else
				if C.RemoveOrder(menu.componentSlot.component, i, false, true) then
					hasremoveableorders = true
					break
				end
			end
		end
		local mouseovertext = hasremoveableorders and ReadText(1026, 7841) or ReadText(1026, 7833)
		menu.insertInteractionContent("order", { type = "removeallorders", text = ReadText(1001, 7832), helpOverlayID = "interactmenu_removeallorders", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = function () return menu.buttonRemoveAllOrders(false, false) end, active = hasremoveableorders, mouseOverText = mouseovertext })

		local currentdefaultorder = ffi.new("Order")
		if C.GetDefaultOrder(currentdefaultorder, menu.componentSlot.component) then
			if (ffi.string(currentdefaultorder.orderdef) ~= "Wait") and (ffi.string(currentdefaultorder.orderdef) ~= "DockAndWait") then
				hasremoveableorders = true
			end
		end
		local hasloop = ffi.new("bool[1]", 0)
		C.GetOrderQueueFirstLoopIdx(menu.componentSlot.component, hasloop)
		if hasloop[0] then
			hasremoveableorders = true
		end

		local commander = ConvertIDTo64Bit(GetCommander(convertedComponent))
		if commander and (commander ~= 0) and (commander ~= ConvertStringTo64Bit(tostring(C.GetPlayerOccupiedShipID()))) then
			hasremoveableorders = true
		end
		mouseovertext = hasremoveableorders and ReadText(1026, 7834) or ReadText(1026, 7835)
		menu.insertInteractionContent("order", { type = "removeallordersandwait", text = ReadText(1001, 7874), script = function () return menu.buttonRemoveAllOrders(true, true) end, active = hasremoveableorders, mouseOverText = mouseovertext })
	elseif menu.syncpoint then
		hasanydisplayed = true
		menu.insertInteractionContent("syncpoint", { type = "triggersyncpoint", text = ReadText(1001, 3232), script = function () return menu.buttonTriggerSyncPoint() end, active = C.GetNumObjectsWithSyncPoint(menu.syncpoint, true) > 0 })
		menu.insertInteractionContent("syncpoint", { type = "syncpointrelease", text = function () return ReadText(1001, 11297) .. ReadText(1001, 120) .. " " .. (C.GetSyncPointAutoRelease(menu.syncpoint, true) and ReadText(1001, 2617) or ReadText(1001, 2618)) end, script = function () return menu.buttonSyncPointAutoRelease() end })
	elseif menu.syncpointorder then
		hasanydisplayed = true
		menu.insertInteractionContent("order", { type = "removethisorder", text = ReadText(1001, 7831), helpOverlayID = "interactmenu_removethisorder", helpOverlayText = " ", helpOverlayHighlightOnly = true, script = menu.buttonRemoveOrder, active = (menu.syncpointorder.queueidx > 0) and C.RemoveOrder(menu.componentSlot.component, menu.syncpointorder.queueidx, false, true), mouseOverText = (menu.syncpointorder.queueidx == 0) and ReadText(1026, 7844) or "" })
		menu.insertInteractionContent("syncpoint", { type = "triggersyncpoint", text = ReadText(1001, 3232), script = function () return menu.buttonTriggerSyncPoint() end, active = C.GetNumObjectsWithSyncPointFromOrder(menu.componentSlot.component, menu.syncpointorder.queueidx, true) > 0 })
		menu.insertInteractionContent("syncpoint", { type = "syncpointrelease", text = function () return ReadText(1001, 11297) .. ReadText(1001, 120) .. " " .. (C.GetSyncPointAutoReleaseFromOrder(menu.componentSlot.component, menu.syncpointorder.queueidx, true) and ReadText(1001, 2617) or ReadText(1001, 2618)) end, script = function () return menu.buttonSyncPointAutoRelease() end })
	elseif menu.intersectordefencegroup then
		hasanydisplayed = true
		menu.insertInteractionContent("intersectordefencegroup", { text = ReadText(1001, 11137), script = function () return menu.buttonSubordinateGroupInterSectorDefence(menu.intersectordefencegroup, true) end })
		menu.insertInteractionContent("intersectordefencegroup", { text = ReadText(1001, 11138), checkbox = C.ShouldSubordinateGroupAttackOnSight(menu.componentSlot.component, menu.intersectordefencegroup), script = function (_, checked) return menu.checkboxSubordinateGroupAttackOnSight(menu.intersectordefencegroup, checked) end, mouseOverText = ReadText(1026, 7860) })
		if C.IsComponentClass(menu.componentSlot.component, "ship") then
			menu.insertInteractionContent("intersectordefencegroup", { text = ReadText(1001, 11139), checkbox = C.ShouldSubordinateGroupResupplyAtFleet(menu.componentSlot.component, menu.intersectordefencegroup), script = function (_, checked) return menu.checkboxSubordinateGroupResupplyAtFleet(menu.intersectordefencegroup, checked) end, mouseOverText = ReadText(1026, 7861) })
			menu.insertInteractionContent("intersectordefencegroup", { text = ReadText(1001, 11140), checkbox = C.ShouldSubordinateGroupReinforceFleet(menu.componentSlot.component, menu.intersectordefencegroup), script = function (_, checked) return menu.checkboxSubordinateGroupReinforceFleet(menu.intersectordefencegroup, checked) end, mouseOverText = ReadText(1026, 7862) })
		end
		menu.insertInteractionContent("intersectordefencegroup", { text = ReadText(1001, 11142), checkbox = C.ShouldSubordinateGroupRespondToDistressCalls(menu.componentSlot.component, menu.intersectordefencegroup), script = function (_, checked) return menu.checkboxSubordinateGroupRespondToDistressCalls(menu.intersectordefencegroup, checked) end, mouseOverText = ReadText(1026, 7867) })
	elseif menu.mission then
		hasanydisplayed = true
		local missiondetails = C.GetMissionIDDetails(menu.mission)
		if ffi.string(missiondetails.mainType) == "guidance" then
			menu.insertInteractionContent("guidance", { text = ReadText(1001, 3243), script = menu.buttonEndGuidance, active = true })
		else
			local active = menu.mission == C.GetActiveMissionID()
			local buf = {}
			Helper.ffiVLA(buf, "MissionID", C.GetNumMissionThreadSubMissions, C.GetMissionThreadSubMissions, menu.mission)
			for _, submission in ipairs(buf) do
				if submission == C.GetActiveMissionID() then
					active = true
				end
			end

			menu.insertInteractionContent("guidance", { text = active and ReadText(1001, 3413) or ReadText(1001, 3406), script = active and menu.buttonMissionSetInactive or (function () return menu.buttonMissionSetActive(menu.mission) end), active = true })

			local active = missiondetails.abortable
			if missiondetails.threadMissionID ~= 0 then
				local details = C.GetMissionIDDetails(missiondetails.threadMissionID)
				active = active and (ffi.string(details.threadType) ~= "sequential")
			end

			menu.insertInteractionContent("guidance", { text = ReadText(1001, 3407), script = function () return menu.buttonMissionAbort(menu.mission) end, active = active })
			--menu.insertInteractionContent("guidance", { text = ReadText(1001, 7850), script = function () return menu.buttonMissionShow(menu.mission) end, active = true })
			local missionid = menu.mission
			if missiondetails.threadMissionID ~= 0 then
				missionid = ConvertStringTo64Bit(tostring(missiondetails.threadMissionID))
			end
			menu.insertInteractionContent("guidance", { text = ReadText(1001, 3326), script = function () return menu.buttonMissionBriefing(missionid, false) end, active = true })
		end
	elseif menu.missionoffer then
		hasanydisplayed = true
		local active = true
		local mouseovertext
		if C.IsMissionLimitReached(false, false, false) then
			active = false
			mouseovertext = ReadText(1026, 3242)
		end
		menu.insertInteractionContent("guidance", { text = ReadText(1001, 57), script = function () return menu.buttonMissionAccept(menu.missionoffer) end, active = active, mouseOverText = mouseovertext })
		menu.insertInteractionContent("guidance", { text = ReadText(1001, 3326), script = function () return menu.buttonMissionBriefing(menu.missionoffer, true) end, active = true })
	elseif menu.construction then
		hasanydisplayed = true
		-- construction (not action based at all)
		menu.insertInteractionContent("main", { text = ReadText(1001, 7853), script = menu.buttonCancelConstruction, active = C.CanCancelConstruction(menu.componentSlot.component, menu.construction.id) and ((menu.construction.factionid == "player") or GetComponentData(convertedComponent, "isplayerowned")) })
		if menu.construction.amount and (menu.construction.amount > 1) then
			local cancelcount = menu.getCanCancelConstructionCount()
			menu.insertInteractionContent("main", { text = ReadText(1041, 10022), text2 = (cancelcount > 0) and (cancelcount .. ReadText(1001, 42) .. " " .. GetMacroData(menu.construction.macro, "name")) or "", script = menu.buttonCancelAllConstruction, active = (cancelcount > 1) and ((menu.construction.factionid == "player") or GetComponentData(convertedComponent, "isplayerowned")) })
		end
	elseif menu.subordinategroup then
		hasanydisplayed = true
		-- subordinate group (not action based at all)
		local isplayerowned
		local groups
		if menu.componentSlot.component ~= 0 then
			isplayerowned = GetComponentData(convertedComponent, "isplayerowned")
			groups = menu.getSubordinatesInGroups(menu.componentSlot.component, C.IsComponentClass(menu.componentSlot.component, "station"))
		else
			isplayerowned = true
			groups = menu.getSubordinatesInFleetUnitGroups(menu.fleetunit, false)
		end
		menu.groupShips = {}
		if groups[menu.subordinategroup] and #groups[menu.subordinategroup].subordinates then
			menu.groupShips = groups[menu.subordinategroup].subordinates
		end

		local allresupplier = true
		local allmining = true
		local allnomining = true
		local alltugs = true
		for _, shipentry in ipairs(menu.groupShips) do
			if shipentry.component then
				local purpose, shiptype = GetComponentData(shipentry.component, "primarypurpose", "shiptype")
				if shiptype ~= "resupplier" then
					allresupplier = false
				end
				if purpose == "mine" then
					allnomining = false
				end
				if purpose ~= "mine" then
					allmining = false
				end
				if shiptype ~= "tug" then
					alltugs = false
				end
			end
		end

		if isplayerowned then
			-- select
			menu.insertInteractionContent("main", { text = ReadText(1001, 11100), script = menu.buttonSelectSubordinateGroup })
			-- manage assignments
			local isstation, isship
			if menu.fleetunit then
				isstation = false
				isship = true
			else
				isstation = C.IsComponentClass(menu.componentSlot.component, "station")
				isship = C.IsComponentClass(menu.componentSlot.component, "ship")
			end
			-- inter-sector defense
			local commandershiptype
			if menu.componentSlot.component ~= 0 then
				commandershiptype = GetComponentData(convertedComponent, "shiptype")
			else
				local unitinfo = C.GetFleetUnitInfo(menu.fleetunit)
				commandershiptype = GetMacroData(ffi.string(unitinfo.macro), "shiptype")
			end
			local parentcommander = C.GetCommander(menu.componentSlot.component, menu.fleetunit or 0)
			local isfleetcommander = (parentcommander.controllableid == 0) and (parentcommander.fleetunitid == 0)

			if menu.componentSlot.component ~= 0 then
				local hasintersectorgroup = C.HasSubordinateAssignment(convertedComponent, "positiondefence")
				if (#menu.selectedplayerships == 0) and ((commandershiptype == "carrier") or (isstation and not hasintersectorgroup and C.CanClaimOwnership(convertedComponent))) and isfleetcommander then
					local isintersectorgroup = ffi.string(C.GetSubordinateGroupAssignment(menu.componentSlot.component, menu.subordinategroup)) == "positiondefence"
					menu.insertInteractionContent("main", { text = isintersectorgroup and ReadText(1001, 11137) or ReadText(1001, 11136), script = function () return menu.buttonSubordinateGroupInterSectorDefence(menu.subordinategroup, isintersectorgroup) end })
				end
			end
			-- defence
			menu.insertAssignSubActions("main_assignments_defence", "defence", menu.buttonChangeAssignment, groups, isstation, isstation)
			-- supplyfleet
			if allresupplier then
				menu.insertAssignSubActions("main_assignments_supplyfleet", "supplyfleet", menu.buttonChangeAssignment, groups, isstation, true)
			end
			if isstation then
				-- trading
				menu.insertAssignSubActions("main_assignments_trade", "trade", menu.buttonChangeAssignment, groups, isstation, true, nil, (not allnomining) and (ColorText["text_warning"] .. ReadText(1026, 8607)) or "")
				menu.insertAssignSubActions("main_assignments_prospect", "prospect", menu.buttonChangeAssignment, groups, isstation, true)
				if allmining then
					-- mining
					menu.insertAssignSubActions("main_assignments_mining", "mining", menu.buttonChangeAssignment, groups, isstation, true)
				elseif allnomining then
					-- trading for buildstorage
					menu.insertAssignSubActions("main_assignments_tradeforbuildstorage", "tradeforbuildstorage", menu.buttonChangeAssignment, groups, isstation, true)
				end
				if alltugs then
					menu.insertAssignSubActions("main_assignments_salvage", "salvage", menu.buttonChangeAssignment, groups, isstation, true)
				end
			elseif isship then
				menu.insertAssignSubActions("main_assignments_attack", "attack", menu.buttonChangeAssignment, groups, isstation, nil)
				menu.insertAssignSubActions("main_assignments_interception", "interception", menu.buttonChangeAssignment, groups, isstation, nil)
				menu.insertAssignSubActions("main_assignments_bombardment", "bombardment", menu.buttonChangeAssignment, groups, isstation, nil)
				menu.insertAssignSubActions("main_assignments_follow", "follow", menu.buttonChangeAssignment, groups, isstation, true)
				if menu.componentSlot.component ~= 0 then
					local buf = ffi.new("Order")
					if C.GetDefaultOrder(buf, menu.componentSlot.component) then
						menu.insertAssignSubActions("main_assignments_assist", "assist", menu.buttonChangeAssignment, groups, isstation, true)
					end
				end
				if commandershiptype == "resupplier" then
					menu.insertAssignSubActions("main_assignments_trade", "trade", menu.buttonChangeAssignment, groups, isstation, true)
				end
				if (commandershiptype == "miningrig") then
					menu.insertAssignSubActions("main_assignments_prospect", "prospect", menu.buttonChangeAssignment, groups, isstation, true)
					if allmining then
						menu.insertAssignSubActions("main_assignments_mining", "mining", menu.buttonChangeAssignment, groups, isstation, true)
					end
				end
			end

			local assignment
			if menu.componentSlot.component ~= 0 then
				assignment = ffi.string(C.GetSubordinateGroupAssignment(menu.componentSlot.component, menu.subordinategroup))
			else
				assignment = ffi.string(C.GetFleetUnitSubordinateGroupAssignment(menu.fleetunit, menu.subordinategroup))
			end
			menu.insertInteractionContent("selected_orders", { text = ReadText(1001, 11122), text2 = string.format(ReadText(1001, 8398), ReadText(20401, menu.subordinategroup)), script = function () return menu.buttonAssignCommander(assignment, menu.subordinategroup) end })
		else
			menu.insertInteractionContent("main", { text = ReadText(1001, 7852), active = false })
		end
	elseif menu.fleetunit then
		hasanydisplayed = true

		-- remove fleetunit
		menu.insertInteractionContent("main", { text = ReadText(1001, 11148), script = menu.buttonRemoveFleetUnit, active = true })

		-- edit fleetunit loadout
		local issues = ffi.string(C.GetFleetUnitBuildIssues(menu.fleetunit))
		for issue in string.gmatch(issues, "[^;]+") do
			if issue == "equipment" then
				menu.insertInteractionContent("main", { text = ReadText(1001, 7938), script = menu.buttonEditFleetUnit, active = true })
				break
			end
		end

		-- Change assignment
		local shiptype = GetMacroData(menu.fleetunitinfo.macro, "shiptype")
		local commander = C.GetCommander(0, menu.fleetunit)
		local currentgroup = C.GetFleetUnitSubordinateGroup(menu.fleetunit)
		local groups = {}
		if commander.controllableid ~= 0 then
			groups = menu.getSubordinatesInGroups(commander.controllableid, isstation)
		else
			groups = menu.getSubordinatesInFleetUnitGroups(commander.fleetunitid, isstation)
		end
		-- defence
		menu.insertAssignSubActions("main_assignments_defence", "defence", menu.buttonChangeFleetUnitAssignment, groups, false, false, currentgroup)
		-- supplyfleet
		if shiptype == "resupplier" then
			menu.insertAssignSubActions("main_assignments_supplyfleet", "supplyfleet", menu.buttonChangeFleetUnitAssignment, groups, false, true, currentgroup)
		end
		-- position defence
		local commandershiptype
		if commander.controllableid ~= 0 then
			commandershiptype = GetComponentData(ConvertStringToLuaID(tostring(commander.controllableid)), "shiptype")
		else
			local unitinfo = C.GetFleetUnitInfo(commander.fleetunitid)
			commandershiptype = GetMacroData(ffi.string(unitinfo.macro), "shiptype")
		end
		local parentcommander = C.GetCommander(commander.controllableid, commander.fleetunitid)
		local isfleetcommander = (parentcommander.controllableid == 0) and (commander.fleetunitid == 0)
		if (commandershiptype == "carrier") and isfleetcommander then
			menu.insertAssignSubActions("main_assignments_positiondefence", "positiondefence", menu.buttonChangeFleetUnitAssignment, groups, false, nil, currentgroup)
		end
		menu.insertAssignSubActions("main_assignments_attack", "attack", menu.buttonChangeFleetUnitAssignment, groups, false, nil, currentgroup)
		menu.insertAssignSubActions("main_assignments_interception", "interception", menu.buttonChangeFleetUnitAssignment, groups, false, nil, currentgroup)
		menu.insertAssignSubActions("main_assignments_bombardment", "bombardment", menu.buttonChangeFleetUnitAssignment, groups, false, nil, currentgroup)
		menu.insertAssignSubActions("main_assignments_follow", "follow", menu.buttonChangeFleetUnitAssignment, groups, false, true, currentgroup)
		if commander.controllableid ~= 0 then
			local buf = ffi.new("Order")
			if C.GetDefaultOrder(buf, commander.controllableid) then
				menu.insertAssignSubActions("main_assignments_assist", "assist", menu.buttonChangeFleetUnitAssignment, groups, false, true, currentgroup)
			end
		end
		if commandershiptype == "resupplier" then
			menu.insertAssignSubActions("main_assignments_trade", "trade", menu.buttonChangeFleetUnitAssignment, groups, false, true, currentgroup)
		end
		if (commandershiptype == "miningrig") then
			menu.insertAssignSubActions("main_assignments_prospect", "prospect", menu.buttonChangeFleetUnitAssignment, groups, false, nil, currentgroup)
			menu.insertAssignSubActions("main_assignments_mining", "mining", menu.buttonChangeFleetUnitAssignment, groups, false, nil, currentgroup)
		end

		if menu.selectedfleetunit then
			-- reassign
			local fleetlead = C.GetFleetLead(0, menu.fleetunit)
			local selectedfleetlead = C.GetFleetLead(0, menu.selectedfleetunit)

			if fleetlead == selectedfleetlead then
				local unitinfo = C.GetFleetUnitInfo(menu.selectedfleetunit)
				local shiptype, primarypurpose = GetMacroData(ffi.string(unitinfo.macro), "shiptype", "primarypurpose")

				local groups = menu.getSubordinatesInFleetUnitGroups(menu.fleetunit, false)
				-- defence
				menu.insertAssignSubActions("selected_assignments_defence", "defence", menu.buttonAssignFleetUnitCommander, groups, false, false)
				-- supplyfleet
				if shiptype == "resupplier" then
					menu.insertAssignSubActions("selected_assignments_supplyfleet", "supplyfleet", menu.buttonAssignFleetUnitCommander, groups, false, true)
				end
				-- position defence
				local unitinfo = C.GetFleetUnitInfo(menu.fleetunit)
				local commandershiptype = GetMacroData(ffi.string(unitinfo.macro), "shiptype")
				menu.insertAssignSubActions("selected_assignments_attack", "attack", menu.buttonAssignFleetUnitCommander, groups, false)
				menu.insertAssignSubActions("selected_assignments_interception", "interception", menu.buttonAssignFleetUnitCommander, groups, false)
				menu.insertAssignSubActions("selected_assignments_bombardment", "bombardment", menu.buttonAssignFleetUnitCommander, groups, false)
				menu.insertAssignSubActions("selected_assignments_follow", "follow", menu.buttonAssignFleetUnitCommander, groups, false, true)
				if commandershiptype == "resupplier" then
					menu.insertAssignSubActions("selected_assignments_trade", "trade", menu.buttonAssignFleetUnitCommander, groups, false, true)
				end
			end
		elseif menu.numassignableships > 0 then
			local groups = menu.getSubordinatesInFleetUnitGroups(menu.fleetunit, false)
			-- defence
			menu.insertAssignSubActions("selected_assignments_defence", "defence", menu.buttonAssignFleetUnitCommander, groups, false, false)
			-- supplyfleet
			if menu.numassignableresupplyships > 0 then
				menu.insertAssignSubActions("selected_assignments_supplyfleet", "supplyfleet", menu.buttonAssignCommander, groups, isstation, true)
			end
			-- position defence
			local unitinfo = C.GetFleetUnitInfo(menu.fleetunit)
			local commandershiptype = GetMacroData(ffi.string(unitinfo.macro), "shiptype")
			menu.insertAssignSubActions("selected_assignments_attack", "attack", menu.buttonAssignCommander, groups, isstation)
			menu.insertAssignSubActions("selected_assignments_interception", "interception", menu.buttonAssignCommander, groups, isstation)
			menu.insertAssignSubActions("selected_assignments_bombardment", "bombardment", menu.buttonAssignCommander, groups, isstation)
			menu.insertAssignSubActions("selected_assignments_follow", "follow", menu.buttonAssignCommander, groups, isstation, true)
			if commandershiptype == "resupplier" then
				menu.insertAssignSubActions("selected_assignments_trade", "trade", menu.buttonAssignCommander, groups, isstation, true)
			end
		end
	elseif menu.selectedfleetunit then
		hasanydisplayed = true

		-- reassign
		local fleetlead = C.GetFleetLead(menu.componentSlot.component, 0)
		local selectedfleetlead = C.GetFleetLead(0, menu.selectedfleetunit)

		if fleetlead == selectedfleetlead then
			local unitinfo = C.GetFleetUnitInfo(menu.selectedfleetunit)
			local shiptype, primarypurpose = GetMacroData(ffi.string(unitinfo.macro), "shiptype", "primarypurpose")

			local subordinates = GetSubordinates(convertedComponent)

			local isstation = C.IsComponentClass(menu.componentSlot.component, "station")
			local isship = C.IsComponentClass(menu.componentSlot.component, "ship")
			local groups = menu.getSubordinatesInGroups(menu.componentSlot.component, isstation)
			if isstation and C.CanClaimOwnership(menu.componentSlot.component) then
				menu.insertAssignSubActions("selected_assignments_positiondefence", "positiondefence", menu.buttonAssignFleetUnitCommander, groups, isstation, isstation)
			end
			-- defence
			menu.insertAssignSubActions("selected_assignments_defence", "defence", menu.buttonAssignFleetUnitCommander, groups, isstation, isstation)
			-- supplyfleet
			if shiptype == "resupplier" then
				menu.insertAssignSubActions("selected_assignments_supplyfleet", "supplyfleet", menu.buttonAssignFleetUnitCommander, groups, isstation, true)
			end
			if isstation then
				local isminingfleetunit = primarypurpose == "mine"
				-- trading
				menu.insertAssignSubActions("selected_assignments_trade", "trade", menu.buttonAssignFleetUnitCommander, groups, isstation, true, nil, isminingfleetunit and (ColorText["text_warning"] .. ReadText(1026, 8609)) or "")
				menu.insertAssignSubActions("selected_assignments_prospect", "prospect", menu.buttonAssignFleetUnitCommander, groups, isstation, true)
				-- mining
				if isminingfleetunit then
					menu.insertAssignSubActions("selected_assignments_mining", "mining", menu.buttonAssignFleetUnitCommander, groups, isstation, true)
				end
				-- trading for buildstorage
				if not isminingfleetunit then
					menu.insertAssignSubActions("selected_assignments_tradeforbuildstorage", "tradeforbuildstorage", menu.buttonAssignFleetUnitCommander, groups, isstation, true)
				end
				if shiptype == "tug" then
					menu.insertAssignSubActions("selected_assignments_salvage", "salvage", menu.buttonAssignFleetUnitCommander, groups, isstation, true)
				end
			elseif isship then
				-- position defence
				local commandershiptype = GetComponentData(convertedComponent, "shiptype")
				local parentcommander = ConvertIDTo64Bit(GetCommander(convertedComponent))
				local isfleetcommander = (not parentcommander) and (#subordinates > 0)
				if (commandershiptype == "carrier") and isfleetcommander then
					menu.insertAssignSubActions("selected_assignments_positiondefence", "positiondefence", menu.buttonAssignFleetUnitCommander, groups, isstation)
				end
				menu.insertAssignSubActions("selected_assignments_attack", "attack", menu.buttonAssignFleetUnitCommander, groups, isstation)
				menu.insertAssignSubActions("selected_assignments_interception", "interception", menu.buttonAssignFleetUnitCommander, groups, isstation)
				menu.insertAssignSubActions("selected_assignments_bombardment", "bombardment", menu.buttonAssignFleetUnitCommander, groups, isstation)
				menu.insertAssignSubActions("selected_assignments_follow", "follow", menu.buttonAssignFleetUnitCommander, groups, isstation, true)
				local buf = ffi.new("Order")
				if C.GetDefaultOrder(buf, menu.componentSlot.component) then
					menu.insertAssignSubActions("selected_assignments_assist", "assist", menu.buttonAssignFleetUnitCommander, groups, isstation, true)
				end
				if commandershiptype == "resupplier" then
					menu.insertAssignSubActions("selected_assignments_trade", "trade", menu.buttonAssignFleetUnitCommander, groups, isstation, true)
				end
				if (commandershiptype == "miningrig") then
					menu.insertAssignSubActions("selected_assignments_prospect", "prospect", menu.buttonAssignFleetUnitCommander, groups, isstation)
					if (primarypurpose == "mine") then
						menu.insertAssignSubActions("selected_assignments_mining", "mining", menu.buttonAssignFleetUnitCommander, groups, isstation)
					end
				end
			end
		end
	end
	if menu.mode == "shipconsole" then
		-- ship console at dockingbay (not action based at all)
		local shipconsoleparent = menu.isdockedship and C.GetContextByClass(menu.componentSlot.component, "dockingbay", false) or menu.componentSlot.component
		local hasdockingbayref = C.IsComponentClass(shipconsoleparent, "dockingbay")
		local isshowroom = false
		if hasdockingbayref then
			local macro = GetComponentData(ConvertStringToLuaID(tostring(shipconsoleparent)), "macro")
			isshowroom = GetMacroData(macro, "isshowroomdock")
		end
		if isshowroom then
			if not menu.isdockedship then
				hasanydisplayed = true
				menu.insertInteractionContent("shipconsole", { text = ReadText(1001, 11155), script = menu.buttonRequestShipToDock })
			end
		else
			hasanydisplayed = true
			local iscontainer = C.IsComponentClass(shipconsoleparent, "container")
			local container = iscontainer and shipconsoleparent or C.GetContextByClass(shipconsoleparent, "container", false)
			local dockedships = {}
			Helper.ffiVLA(dockedships, "UniverseID", C.GetNumDockedShips, C.GetDockedShips, container, "player")
			local hasinternalstorage = false
			for _, dockedship in ipairs(dockedships) do
				if not C.IsShipAtExternalDock(dockedship) then
					if hasdockingbayref then
						hasinternalstorage = C.CanDockAtDockingBay(dockedship, shipconsoleparent)
					else
						hasinternalstorage = C.TakeShipFromInternalStorage(dockedship, false, true)
					end
					if hasinternalstorage then
						break
					end
				end
			end
			menu.insertInteractionContent("shipconsole", { text = ReadText(1001, 7879), script = menu.buttonRequestShip, active = hasinternalstorage and (not iscontainer), mouseOverText = (not hasinternalstorage) and ReadText(1026, 7831) or (iscontainer and ReadText(1026, 7832) or "") })
		end
	end
	return hasanydisplayed
end

function menu.prepareTexts()
	menu.texts = {}
	menu.colors = {}

	if menu.componentSlot.component ~= 0 then
		local convertedComponent = ConvertStringTo64Bit(tostring(menu.componentSlot.component))
		menu.buildstorage = ConvertIDTo64Bit(GetComponentData(convertedComponent, "buildstorage"))
		local playerObject = C.GetPlayerObjectID()

		local idcode = ""
		if C.IsComponentClass(menu.componentSlot.component, "object") then
			idcode = " (" .. ffi.string(C.GetObjectIDCode(menu.componentSlot.component)) .. ")"
		end
		local sectorprefix = ""
		if C.IsComponentClass(menu.componentSlot.component, "sector") then
			sectorprefix = ReadText(20001, 201) .. ReadText(1001, 120) .. " "
		end
		local gatedestination = ""
		if C.IsComponentClass(menu.componentSlot.component, "gate") then
			local gatedestinationid = GetComponentData(convertedComponent, "destination")
			if gatedestinationid then
				gatedestinationid = ConvertStringTo64Bit(tostring(GetComponentData(gatedestinationid, "sectorid")))
				gatedestination = ReadText(1001, 120) .. " " .. Helper.unlockInfo(GetComponentData(convertedComponent, "isactive") and C.IsInfoUnlockedForPlayer(gatedestinationid, "name"), ffi.string(C.GetComponentName(gatedestinationid)))
			end
			idcode = ""
		end
		local iswreck = C.IsComponentWrecked(menu.componentSlot.component)
		local name_unlocked = IsInfoUnlockedForPlayer(convertedComponent, "name")
		menu.texts.targetShortName = iswreck and ReadText(1001, 27) or Helper.unlockInfo(name_unlocked, ffi.string(C.GetComponentName(menu.componentSlot.component)))
		menu.texts.targetName = sectorprefix .. Helper.unlockInfo(name_unlocked, ffi.string(C.GetComponentName(menu.componentSlot.component)) .. gatedestination .. idcode)
		local isplayerowned, isenemy, ishostile = GetComponentData(convertedComponent, "isplayerowned", "isenemy", "ishostile")
		menu.colors.target = Color["text_normal"]
		if iswreck then
			menu.colors.target = Color["text_inactive"]
		elseif isplayerowned then
			menu.colors.target = (menu.componentSlot.component == playerObject) and menu.holomapcolor.currentplayershipcolor or menu.holomapcolor.playercolor
		elseif ishostile then
			menu.colors.target = menu.holomapcolor.hostilecolor
		elseif isenemy then
			menu.colors.target = menu.holomapcolor.enemycolor
		end
		menu.texts.targetName = Helper.convertColorToText(menu.colors.target) .. menu.texts.targetName
		if C.IsComponentClass(menu.componentSlot.component, "ship") then
			menu.texts.targetBaseName = Helper.unlockInfo(name_unlocked, GetComponentData(convertedComponent, "basename"))
		end

		if menu.construction then
			if menu.construction.component ~= 0 then
				menu.texts.constructionName = ffi.string(C.GetComponentName(menu.construction.component))
			elseif menu.construction.macro ~= "" then
				menu.texts.constructionName = GetMacroData(menu.construction.macro, "name")
			end
		end

		if C.IsComponentClass(menu.componentSlot.component, "controllable") then
			local commander = C.GetCommander(convertedComponent, 0)
			if (commander.controllableid ~= 0) or (commander.fleetunitid ~= 0) then
				if commander.controllableid ~= 0 then
					local commander64 = ConvertIDTo64Bit(GetCommander(convertedComponent))
					menu.texts.commanderShortName = Helper.unlockInfo(IsInfoUnlockedForPlayer(commander64, "name"), ffi.string(C.GetComponentName(commander.controllableid)))
					local idcode = ""
					if C.IsComponentClass(commander.controllableid, "object") then
						idcode = " (" .. ffi.string(C.GetObjectIDCode(commander.controllableid)) .. ")"
					end
					menu.texts.commanderName = sectorprefix .. Helper.unlockInfo(IsInfoUnlockedForPlayer(commander64, "name"), ffi.string(C.GetComponentName(commander.controllableid)) .. idcode)
					menu.colors.commander = GetComponentData(commander64, "isplayerowned") and ((commander64 == playerObject) and menu.holomapcolor.currentplayershipcolor or menu.holomapcolor.playercolor) or Color["text_normal"]
				else
					local info = C.GetFleetUnitInfo(commander.fleetunitid)
					menu.texts.commanderShortName = ffi.string(info.name)
					menu.texts.commanderName = sectorprefix .. menu.texts.commanderShortName .. " (" .. ffi.string(info.idcode) .. ")"
					menu.colors.commander = Color["text_player_inactive"]
				end
				menu.texts.commanderShortName = Helper.convertColorToText(menu.colors.commander) .. menu.texts.commanderShortName
				menu.texts.commanderName = Helper.convertColorToText(menu.colors.commander) .. menu.texts.commanderName
			end
		end

		menu.texts.selectedFullNames = ""
		if #menu.selectedplayerships > 0 then
			menu.texts.selectedName = GetComponentData(menu.selectedplayerships[1], "name")
			if #menu.selectedplayerships > 1 then
				menu.texts.selectedName = string.format(ReadText(1001, 7801), #menu.selectedplayerships)
			end
			menu.colors.selected = (menu.selectedplayerships[1] == playerObject) and menu.holomapcolor.currentplayershipcolor or menu.holomapcolor.playercolor
			local first = true
			for _, selectedcomponent in ipairs(menu.selectedplayerships) do
				local isCurrentPlayerObject = (selectedcomponent == playerObject)
				local color = isCurrentPlayerObject and menu.holomapcolor.currentplayershipcolor or menu.holomapcolor.playercolor
				menu.texts.selectedFullNames = menu.texts.selectedFullNames .. (first and "" or "\n") .. Helper.convertColorToText(color) .. GetComponentData(selectedcomponent, "name") .. " (" .. ffi.string(C.GetObjectIDCode(selectedcomponent)) .. ")" .. (isCurrentPlayerObject and (" (" .. ReadText(1001, 7836) .. ")") or "")
				first = false
			end
		elseif menu.selectedfleetunit then
			local info = C.GetFleetUnitInfo(menu.selectedfleetunit)
			menu.texts.selectedName = ffi.string(info.name)
			menu.colors.selected = Color["text_player_inactive"]
			menu.texts.selectedFullNames = menu.texts.selectedName .. " (" .. ffi.string(info.idcode) .. ")"
		end
		-- count the interacted object here too
		if isplayerowned and C.IsRealComponentClass(menu.componentSlot.component, "ship") then
			menu.texts.selectedNameAll = string.format(ReadText(1001, 7801), #menu.selectedplayerships + 1)
			local isCurrentPlayerObject = (convertedComponent == playerObject)
			local color = isCurrentPlayerObject and menu.holomapcolor.currentplayershipcolor or menu.holomapcolor.playercolor
			menu.texts.selectedFullNamesAll = menu.texts.selectedFullNames .. "\n" .. Helper.convertColorToText(color) .. GetComponentData(convertedComponent, "name") .. " (" .. ffi.string(C.GetObjectIDCode(convertedComponent)) .. ")" .. ((isCurrentPlayerObject) and (" (" .. ReadText(1001, 7836) .. ")") or "")
		end

		if #menu.selectedotherobjects > 0 then
			menu.texts.otherName = GetComponentData(menu.selectedotherobjects[1], "name")
			if #menu.selectedotherobjects > 1 then
				menu.texts.otherName = string.format(ReadText(1001, 11105), #menu.selectedotherobjects)
			end
			menu.texts.otherFullNames = ""
			local first = true
			for _, selectedcomponent in ipairs(menu.selectedotherobjects) do
				local color = Color["text_normal"]
				menu.texts.otherFullNames = menu.texts.otherFullNames .. (first and "" or "\n") .. Helper.convertColorToText(color) .. GetComponentData(selectedcomponent, "name") .. " (" .. ffi.string(C.GetObjectIDCode(selectedcomponent)) .. ")"
				first = false
			end
		end

		if menu.buildstorage then
			local name_unlocked = IsInfoUnlockedForPlayer(menu.buildstorage, "name")
			menu.texts.buildstorageName = Helper.unlockInfo(name_unlocked, ffi.string(C.GetComponentName(menu.buildstorage)))
			menu.texts.buildstorageFullName = Helper.convertColorToText(menu.colors.target) .. menu.texts.buildstorageName .. " (" .. ffi.string(C.GetObjectIDCode(menu.buildstorage)) .. ")"
		end

		menu.texts.ventureName = ""
		menu.colors.venture = Color["text_player"]
		if #menu.ventureships > 0 then
			menu.texts.ventureName = GetComponentData(menu.ventureships[1], "name")
			if #menu.ventureships > 1 then
				menu.texts.ventureName = string.format(ReadText(1001, 7801), #menu.ventureships)
			end
		end
	elseif menu.syncpoint then
		menu.texts.targetShortName = ReadText(1001, 3237) .. ReadText(1001, 120) .. " " .. Helper.getSyncPointName(menu.syncpoint)
	elseif menu.fleetunit then
		local info = C.GetFleetUnitInfo(menu.fleetunit)
		menu.fleetunitinfo = {
			name = ffi.string(info.name),
			idcode = ffi.string(info.idcode),
			macro = ffi.string(info.macro),
			buildtaskid = info.buildtaskid,
			replacementid = inforeplacementid,
		}

		menu.texts.targetShortName = menu.fleetunitinfo.name
		menu.texts.targetName = menu.fleetunitinfo.name .. " (" .. ffi.string(info.idcode) .. ")"
		menu.colors.target = Color["text_inactive"]
		if (menu.fleetunitinfo.replacementid ~= 0) or (menu.fleetunitinfo.buildtaskid ~= 0) then
			menu.colors.target = Color["text_player_inactive"]
		end

		if menu.selectedfleetunit then
			local info = C.GetFleetUnitInfo(menu.selectedfleetunit)
			menu.texts.selectedName = ffi.string(info.name)
			menu.colors.selected = Color["text_player_inactive"]
			menu.texts.selectedFullNames = menu.texts.selectedName .. " (" .. ffi.string(info.idcode) .. ")"
		end
	elseif menu.mission then
		local missiondetails = C.GetMissionIDDetails(menu.mission)
		menu.texts.targetShortName = ffi.string(missiondetails.missionName)
	elseif menu.missionoffer then
		menu.texts.targetShortName = GetMissionOfferDetails(ConvertStringToLuaID(menu.missionoffer))
	end
end

function menu.areTurretsArmed(defensible)
	local turrets = {}
	local numslots = tonumber(C.GetNumUpgradeSlots(defensible, "", "turret"))
	for j = 1, numslots do
		local groupinfo = C.GetUpgradeSlotGroup(defensible, "", "turret", j)
		if (ffi.string(groupinfo.path) == "..") and (ffi.string(groupinfo.group) == "") then
			local current = C.GetUpgradeSlotCurrentComponent(defensible, "turret", j)
			if current ~= 0 then
				table.insert(turrets, current)
			end
		end
	end

	local turretgroups = {}
	local n = C.GetNumUpgradeGroups(defensible, "")
	local buf = ffi.new("UpgradeGroup2[?]", n)
	n = C.GetUpgradeGroups2(buf, n, defensible, "")
	for i = 0, n - 1 do
		if (ffi.string(buf[i].path) ~= "..") or (ffi.string(buf[i].group) ~= "") then
			local group = { context = buf[i].contextid, path = ffi.string(buf[i].path), group = ffi.string(buf[i].group) }
			local groupinfo = C.GetUpgradeGroupInfo2(defensible, "", group.context, group.path, group.group, "turret")
			if (groupinfo.count > 0) then
				group.operational = groupinfo.operational
				group.currentmacro = ffi.string(groupinfo.currentmacro)
				group.slotsize = ffi.string(groupinfo.slotsize)
				table.insert(turretgroups, group)
			end
		end
	end

	local alldisarmed = true
	for i, turret in ipairs(turrets) do
		if C.IsWeaponArmed(turret) then
			alldisarmed = false
			break
		end
	end
	for i, group in ipairs(turretgroups) do
		if group.operational > 0 then
			if C.IsTurretGroupArmed(defensible, group.context, group.path, group.group) then
				alldisarmed = false
				break
			end
		end
	end
	return not alldisarmed
end

function menu.orderIconText(orderid)
	if menu.orderdefs[orderid] and (menu.orderdefs[orderid].icon ~= "") then
		return "\27[" .. menu.orderdefs[orderid].icon .. "] "
	end
	return ""
end

-- update
menu.updateInterval = 0.1

function menu.onUpdate()
	local curTime = getElapsedTime()
	local controllermode = GetControllerInfo()

	if menu.mode ~= "shipconsole" then
		if (controllermode ~= "gamepad") or C.IsMouseEmulationActive() then
			local curpos = table.pack(GetLocalMousePosition())
			if curpos[1] and ((curpos[1] < menu.mouseOutBox.x1) or (curpos[1] > menu.mouseOutBox.x2)) then
				menu.onCloseElement("close")
				return
			elseif curpos[2] and ((curpos[2] > menu.mouseOutBox.y1) or (curpos[2] < menu.mouseOutBox.y2)) then
				menu.onCloseElement("close")
				return
			end
		end
	elseif C.IsComponentClass(menu.componentSlot.component, "dockingbay") then
		if GetComponentData(ConvertStringToLuaID(tostring(menu.componentSlot.component)), "isstorageallowed") then
			if (not menu.dockingbayReserveTime) or (menu.dockingbayReserveTime < curTime) then
				C.SetDockingBayReservation(menu.componentSlot.component, 5.0)
				menu.dockingbayReserveTime = curTime + 4.0
			end
		end
	end

	if menu.checkPlayerActivity then
		local playerActivity = GetPlayerActivity()
		if playerActivity ~= menu.currentActivity then
			if (playerActivity == "scan") or (menu.currentActivity == "scan") then
				if not menu.prepareActions() then
					-- no actions found
					menu.onCloseElement("close")
					return
				end
				menu.refresh = true
			end
			menu.currentActivity = playerActivity
		end
	end

	if controllermode ~= "gamepad" then
		if Helper.useShiftToQueueOrders then
			menu.priorityOrderMode = C.IsControlPressed()
			if menu.clearOrderQueueByDefault then
				menu.clearOtherOrders = not C.IsShiftPressed()
			else
				menu.clearOtherOrders = C.IsShiftPressed()
			end
		else
			menu.priorityOrderMode = C.IsShiftPressed()
			if menu.clearOrderQueueByDefault then
				menu.clearOtherOrders = not C.IsControlPressed()
			else
				menu.clearOtherOrders = C.IsControlPressed()
			end
		end
	end

	if menu.pendingSubSection and (menu.lastSubSectionTime + config.subsectionDelay < curTime) then
		if menu.pendingSubSection == -1 then
			menu.subsection = nil
		else
			menu.subsection = menu.pendingSubSection
		end
		menu.pendingSubSection = nil
		menu.refresh = true
	end

	if menu.refresh then
		menu.refresh = nil
		menu.lock = curTime
		menu.selectedRows.contentTable = Helper.currentTableRow[menu.contentTable]
		menu.topRows.contentTable = GetTopRow(menu.contentTable)
		menu.draw()
		return
	end
	if menu.lock and (menu.lock + 0.1 < curTime) then
		menu.lock = nil
	end

	menu.frame:update()
end


-- helper hooks

function menu.onButtonOver(uitable, row, col, button)
	if uitable == menu.contentTable then
		local data = menu.rowDataMap[uitable][row]
		if (not menu.lock) or (menu.subsection and (type(data) == "table") and (menu.subsection.id ~= data.id)) then

			-- kuertee start: override subsection table
			menu.uix_overrideSubSectionTableScript = nil
			-- kuertee end: override subsection table

			menu.handleSubSectionOption(data, false)
		else
			menu.lock = nil
		end
	end
end

function menu.onCloseElement(dueToClose, layer, allowAutoMenu)
	if dueToClose == "back" then
		if menu.subsection then
			-- chemodun start: menu subsection stack: pop subsection stack for nested navigation
			if menu.subsectionStack and #menu.subsectionStack > 0 then
				menu.subsection = table.remove(menu.subsectionStack)
			else
				menu.subsection = nil
			end
			-- chemodun end: menu subsection stack: pop subsection stack for nested navigation

			menu.subsection = nil
			menu.refresh = true
			return
		end
	end

	if menu.interactMenuID then
		C.NotifyInteractMenuHidden(menu.interactMenuID, true)
	end
	if menu.shown then
		Helper.closeMenu(menu, dueToClose, allowAutoMenu, false)
	else
		Helper.resetUpdateHandler()
		Helper.clearFrame(menu, config.layer)
		if Helper.interactMenuCallbacks.onTableMouseOut then
			Helper.interactMenuCallbacks.onTableMouseOut(menu.currentOverTable)
		end
		if Helper.interactMenuCallbacks.closeInteractMenu then
			Helper.interactMenuCallbacks.closeInteractMenu()
		end
		Helper.resetInteractMenuCallbacks()
	end
	menu.cleanup()
end

function menu.onRowChanged()
	menu.lock = getElapsedTime()
end

function menu.onTableMouseOut(uitable, row)
	menu.pendingSubSection = nil
	if not menu.shown then
		if Helper.interactMenuCallbacks.onTableMouseOut then
			Helper.interactMenuCallbacks.onTableMouseOut(uitable, row)
		end
	end
end

function menu.onTableMouseOver(uitable, row)
	if not menu.shown then
		menu.currentOverTable = uitable
		if Helper.interactMenuCallbacks.onTableMouseOver then
			Helper.interactMenuCallbacks.onTableMouseOver(uitable, row)
		end
	end
end

function menu.viewCreated(layer, ...)
	menu.contentTable = ...
end

-- kuetee start:
function menu.Existence_Query()
	AddUITriggeredEvent("UIX_Interact_Menu_Present", "")
end

local newCustomGroupId
local newCustomGroupText
function menu.Add_Custom_Actions_Group_Id(_, id)
	newCustomGroupId = id
	if newCustomGroupId and newCustomGroupText then
		menu.Add_Custom_Actions_Group(newCustomGroupId, newCustomGroupText)
		newCustomGroupId = nil
		newCustomGroupText = nil
	end
end

function menu.Add_Custom_Actions_Group_Text(_, text)
	newCustomGroupText = text
	if newCustomGroupId and newCustomGroupText then
		menu.Add_Custom_Actions_Group(newCustomGroupId, newCustomGroupText)
		newCustomGroupId = nil
		newCustomGroupText = nil
	end
end

function menu.Add_Custom_Actions_Group(id, text)
	-- chemodun start: skip re-adding a group that was already promoted to a root section
	if menu.uix_convertedRootSectionIds[id] then
		Helper.debugText("Add_Custom_Actions_Group: id already promoted to root, skipping: " .. tostring(id))
		return
	end
	-- chemodun end: skip re-adding a group that was already promoted to a root section
	local customActionsSection
	local customActionsSection_isFound = false
	local customActionsSection_isAddTo = string.find(id, "actions_")
	local customOrdersSection
	local customOrdersSection_isFound = false
	local customOrdersSection_isAddTo = string.find(id, "orders_")
	if (not customActionsSection_isAddTo) and (not customOrdersSection_isAddTo) then
		customActionsSection_isAddTo = true
		customOrdersSection_isAddTo = true
	end
	Helper.debugText("Add_Custom_Actions_Group id: " .. tostring(id) .. " text: " .. tostring(text))
	for _, section in ipairs(config.sections) do
		if section.id == "custom_actions" or section.id == "custom_orders" then
			Helper.debugText("Add_Custom_Actions_Group    section.id: ", section.id)
			if section.id == "custom_actions" then
				customActionsSection = section
			else
				customOrdersSection = section
			end
			for _, subsection in ipairs(section.subsections) do
				Helper.debugText("Add_Custom_Actions_Group        subsection.id: ", subsection.id)
				if subsection.id == id then
					if section.id == "custom_actions" then
						customActionsSection_isFound = true
					else
						customOrdersSection_isFound = true
					end
					Helper.debugText("Add_Custom_Actions_Group customActionsSection.subsections", customActionsSection.subsections)
				end
			end
		end
	end
	Helper.debugText("Add_Custom_Actions_GroupcustomActionsSection_isFound: ", customActionsSection_isFound)
	Helper.debugText("Add_Custom_Actions_GroupcustomOrdersSection_isFound: ", customOrdersSection_isFound)
	if customActionsSection and customActionsSection_isAddTo and (not customActionsSection_isFound) then
		table.insert(customActionsSection.subsections, {id = id, text = text})
		Helper.debugText("Add_Custom_Actions_Group customActionsSection.subsections", customActionsSection.subsections)
	end
	if customOrdersSection and customOrdersSection_isAddTo and (not customOrdersSection_isFound) then
		table.insert(customOrdersSection.subsections, {id = id, text = text})
		Helper.debugText("Add_Custom_Actions_Group customOrdersSection.subsections", customOrdersSection.subsections)
	end
end

-- chemodun start: menu subsection stack: sub-group MD API handlers
function menu.Add_Custom_Actions_SubGroup_Id_to_Group_Id(_, ids)
	newCustomSubGroupIds = ids
	if newCustomSubGroupIds and newCustomSubGroupText then
		local parentId, subGroupId = string.match(newCustomSubGroupIds, "^([^;]+);(.+)$")
		if parentId and subGroupId then
			menu.Add_Custom_Actions_SubGroup(parentId, subGroupId, newCustomSubGroupText)
		else
			Helper.debugText("Add_Custom_Actions_SubGroup_Id_to_Group_Id: invalid param format (expected 'parentId;subGroupId'): " .. tostring(ids))
		end
		newCustomSubGroupIds = nil
		newCustomSubGroupText = nil
	end
end

function menu.Add_Custom_Actions_SubGroup_Text(_, text)
	newCustomSubGroupText = text
	if newCustomSubGroupIds and newCustomSubGroupText then
		local parentId, subGroupId = string.match(newCustomSubGroupIds, "^([^;]+);(.+)$")
		if parentId and subGroupId then
			menu.Add_Custom_Actions_SubGroup(parentId, subGroupId, newCustomSubGroupText)
		else
			Helper.debugText("Add_Custom_Actions_SubGroup_Text: invalid Id param format (expected 'parentId;subGroupId'): " .. tostring(newCustomSubGroupIds))
		end
		newCustomSubGroupIds = nil
		newCustomSubGroupText = nil
	end
end

function menu.Add_Custom_Actions_SubGroup(parentId, subGroupId, text)
	Helper.debugText("Add_Custom_Actions_SubGroup parentId: " .. tostring(parentId) .. " subGroupId: " .. tostring(subGroupId) .. " text: " .. tostring(text))
	for _, entry in ipairs(registeredSubGroups) do
		if entry.subGroupId == subGroupId then
			Helper.debugText("Add_Custom_Actions_SubGroup: subGroupId already registered: " .. tostring(subGroupId))
			return
		end
	end
	if menu.uix_convertedRootSectionIds[parentId] then
		for _, section in ipairs(config.sections) do
			if section.id == parentId then
				if not section.subsections then
					section.subsections = {}
				end
				for _, subsection in ipairs(section.subsections) do
					if subsection.id == subGroupId then
						Helper.debugText("Add_Custom_Actions_SubGroup: subGroupId already present in root section: " .. tostring(subGroupId))
						return
					end
				end
				table.insert(section.subsections, { id = subGroupId, text = text })
				return
			end
		end
	else
		table.insert(registeredSubGroups, { parentId = parentId, subGroupId = subGroupId, text = text })
	end
end
-- chemodun end: menu subsection stack: sub-group MD API handlers

-- chemodun start: menu subsection stack: back navigation header row
function menu.uix_addSubsectionStackNavigation(ftable)
	if menu.subsection.text and menu.subsectionStack and #menu.subsectionStack > 0 or menu.uix_overrideSubSectionTableScript then
		local iconHeight = Helper.scaleY(config.rowHeight)
		-- Build full breadcrumb path from stack + current level for mouseOverText
		local breadcrumb = ""
		for _, stackEntry in ipairs(menu.subsectionStack) do
			if stackEntry.text then
				breadcrumb = breadcrumb == "" and stackEntry.text or (breadcrumb .. " > " .. stackEntry.text)
			end
		end
		breadcrumb = breadcrumb == "" and menu.subsection.text or (breadcrumb .. " > " .. menu.subsection.text)
		local backRow = ftable:addRow(true, {})
		backRow[1]:setColSpan(ftable.numcolumns):createButton({
			bgColor = Color["button_background_hidden"],
			highlightColor = Color["button_highlight_default"],
			mouseOverText = breadcrumb,})
		:setText(menu.uix_overrideSubSectionTableScript == nil and menu.subsection.text or ReadText(1001, 2669), { x = iconHeight })

		backRow[1]:setIcon("table_arrow_inv_left", { scaling = true, width = iconHeight, height = iconHeight, x = 0, y = backRow[1].properties.height * 0.5 - iconHeight * 0.5 })

		backRow[1].handlers.onClick = function()
			if menu.uix_overrideSubSectionTableScript then
				menu.uix_overrideSubSectionTableScript = nil
			elseif menu.subsectionStack and #menu.subsectionStack > 0 then
				menu.subsection = table.remove(menu.subsectionStack)
			else
				menu.subsection = nil
			end
			menu.refresh = true
		end
	end
end
-- chemodun end: menu subsection stack: back navigation header row

-- Chem start: convert-to-root MD API handler
function menu.Convert_Custom_Actions_Group_Id_To_Root(_, id)
	-- Guard: already a root section?
	for _, section in ipairs(config.sections) do
		if section.id == id then
			Helper.debugText("Convert_Custom_Actions_Group_Id_To_Root: id already a root section: " .. tostring(id))
			return
		end
	end
	-- Find the group text and remove it from custom_actions / custom_orders subsections
	local groupText = nil
	local insertAfterIdx = nil
	for idx, section in ipairs(config.sections) do
		if (section.id == "custom_actions" or section.id == "custom_orders") and section.subsections then
			for subsecIdx, subsection in ipairs(section.subsections) do
				if subsection.id == id then
					if groupText == nil then
						groupText = subsection.text
					end
					table.remove(section.subsections, subsecIdx)
					break
				end
			end
			insertAfterIdx = idx
		end
	end
	if groupText == nil then
		Helper.debugText("Convert_Custom_Actions_Group_Id_To_Root: group not found in subsections: " .. tostring(id))
		return
	end
	-- Insert as a new root section right after the last of custom_actions/custom_orders
	table.insert(config.sections, insertAfterIdx + 1, { id = id, text = groupText, isorder = false })
	-- Track so it appears even in noopreason (non-player-target) scenarios
	menu.uix_convertedRootSectionIds[id] = true
	Helper.debugText("Convert_Custom_Actions_Group_Id_To_Root: promoted to root: id=" .. tostring(id) .. " text=" .. tostring(groupText))
end
-- Chem end: convert-to-root MD API handler

menu.uix_callbackCount = 0
function menu.registerCallback(callbackName, callbackFunction, id)
    -- note 1: format is generally [function name]_[action]. e.g.: in kuertee_menu_transporter, "display_on_set_room_active" overrides the room's active property with the return of the callback.
    -- note 2: events have the word "_on_" followed by a PRESENT TENSE verb. e.g.: in kuertee_menu_transporter, "display_on_set_buttontable" is called after all of the rows of buttontable are set.
    -- note 3: new callbacks can be added or existing callbacks can be edited. but commit your additions/changes to the mod's GIT repository.
    -- note 4: search for the callback names to see where they are executed.
    -- note 5: if a callback requires a return value, return it in an object var. e.g. "display_on_set_room_active" requires a return of {active = true | false}.
    -- Chem begin: supported callbacks
    if not menu.uix_isCallbackSupported(callbackName) then
        Helper.debugText_forced(menu.name .. " uix registerCallback: callback " .. tostring(callbackName) .. " is not supported")
    end
    -- Chem end: supported callbacks
    if menu.uix_callbacks[callbackName] == nil then
        menu.uix_callbacks[callbackName] = {}
    end
    if not menu.uix_callbacks[callbackName][id] then
        if not id then
            menu.uix_callbackCount = menu.uix_callbackCount + 1
            id = "_" .. tostring(menu.uix_callbackCount)
        end
        menu.uix_callbacks[callbackName][id] = callbackFunction
        if Helper.isDebugCallbacks then
            Helper.debugText_forced(menu.name .. " uix registerCallback: menu.uix_callbacks[" .. tostring(callbackName) .. "][" .. tostring(id) .. "]: " .. tostring(menu.uix_callbacks[callbackName][id]))
        end
    else
        Helper.debugText_forced(menu.name .. " uix registerCallback: callback at " .. callbackName .. " with id " .. tostring(id) .. " was already previously registered")
    end
end

menu.uix_isDeregisterQueued = nil
menu.uix_callbacks_toDeregister = {}
function menu.deregisterCallback(callbackName, callbackFunction, id)
	if not menu.uix_callbacks_toDeregister[callbackName] then
		menu.uix_callbacks_toDeregister[callbackName] = {}
	end
	if id then
		table.insert(menu.uix_callbacks_toDeregister[callbackName], id)
	else
		if menu.uix_callbacks[callbackName] then
			for id, func in pairs(menu.uix_callbacks[callbackName]) do
				if func == callbackFunction then
					table.insert(menu.uix_callbacks_toDeregister[callbackName], id)
				end
			end
		end
	end
	if not menu.uix_isDeregisterQueued then
		menu.uix_isDeregisterQueued = true
		Helper.addDelayedOneTimeCallbackOnUpdate(menu.deregisterCallbacksNow, true, getElapsedTime() + 1)
	end
end

function menu.deregisterCallbacksNow()
	menu.uix_isDeregisterQueued = nil
	for callbackName, ids in pairs(menu.uix_callbacks_toDeregister) do
		if menu.uix_callbacks[callbackName] then
			for _, id in ipairs(ids) do
				if menu.uix_callbacks[callbackName][id] then
					if Helper.isDebugCallbacks then
						Helper.debugText_forced(menu.name .. " uix registerCallback (pre): menu.uix_callbacks[" .. tostring(callbackName) .. "][" .. tostring(id) .. "]: " .. tostring(menu.uix_callbacks[callbackName][id]))
					end
					menu.uix_callbacks[callbackName][id] = nil
					if Helper.isDebugCallbacks then
						Helper.debugText_forced(menu.name .. " uix registerCallback (post): menu.uix_callbacks[" .. tostring(callbackName) .. "][" .. tostring(id) .. "]: " .. tostring(menu.uix_callbacks[callbackName][id]))
					end
				else
					Helper.debugText_forced(menu.name .. " uix deregisterCallbacksNow: callback at " .. callbackName .. " with id " .. tostring(id) .. " doesn't exist")
				end
			end
		end
	end
	menu.uix_callbacks_toDeregister = {}
end

menu.uix_isUpdateQueued = nil
menu.uix_callbacks_toUpdate = {}
-- Chem start: track converted root sections 
menu.uix_convertedRootSectionIds = {}
-- Chem end: track converted root sections
function menu.updateCallback(callbackName, id, callbackFunction)
	if not menu.uix_callbacks_toUpdate[callbackName] then
		menu.uix_callbacks_toUpdate[callbackName] = {}
	end
	if id then
		table.insert(menu.uix_callbacks_toUpdate[callbackName], {id = id, callbackFunction = callbackFunction})
	end
	if not menu.uix_isUpdateQueued then
		menu.uix_isUpdateQueued = true
		Helper.addDelayedOneTimeCallbackOnUpdate(menu.updateCallbacksNow, true, getElapsedTime() + 1)
	end
end

function menu.updateCallbacksNow()
	menu.uix_isUpdateQueued = nil
	for callbackName, updateDatas in pairs(menu.uix_callbacks_toUpdate) do
		if menu.uix_callbacks[callbackName] then
			for _, updateData in ipairs(updateDatas) do
				if menu.uix_callbacks[callbackName][updateData.id] then
					if Helper.isDebugCallbacks then
						Helper.debugText_forced(menu.name .. " uix updateCallbacksNow (pre): menu.uix_callbacks[" .. tostring(callbackName) .. "][" .. tostring(updateData.id) .. "]: " .. tostring(menu.uix_callbacks[callbackName][updateData.id]))
					end
					menu.uix_callbacks[callbackName][updateData.id] = updateData.callbackFunction
					if Helper.isDebugCallbacks then
						Helper.debugText_forced(menu.name .. " uix updateCallbacksNow (post): menu.uix_callbacks[" .. tostring(callbackName) .. "][" .. tostring(updateData.id) .. "]: " .. tostring(menu.uix_callbacks[callbackName][updateData.id]))
					end
				else
					Helper.debugText_forced(menu.name .. " uix updateCallbacksNow: callback at " .. callbackName .. " with id " .. tostring(id) .. " doesn't exist")
				end
			end
		end
	end
end
-- kuertee end

-- Chem begin: supported callbacks
menu.uix_supportedCallbacks = {
    ["cleanup"] = true,
    ["aegs_map_rightMenu_shipassignments_insert_01"] = true,
    ["aegs_map_rightMenu_shipassignments_insert_02"] = true,
    ["aegs_map_rightMenu_shipassignments_insert_03"] = true,
    ["aegs_map_rightMenu_shipBuilding_insert"] = true,
    ["aegs_map_rightMenu_shipOverview_insert"] = true,
    ["cpsdo_map_rightMenu_shipBuildShip_insert"] = true,
    ["cpsdo_map_rightMenu_shipLogistic_insert"] = true,
    ["createContentTable_getIsActionValid"] = true,
    ["createContentTable_getIsSectionValid"] = true,
    ["createContentTable_getIsSubsectionValid"] = true,
    ["draw_on_start"] = true,
    ["draw_pre_frame_display"] = true,
    ["insertInteractionContent_on_start"] = true,
    ["insertLuaAction_insert_custom_action"] = true,
    ["interactMenu_clickAction"] = true,
    ["interactMenu_clickSubsection"] = true,
    ["prepareActions_prepare_custom_action"] = true,
    ["prepareSections_on_end"] = true,
    ["prepareSections_on_start"] = true,
}
function menu.uix_isCallbackSupported(callbackName)
    return menu.uix_supportedCallbacks[callbackName] == true
end
function menu.uix_getSupportedCallbacks()
    local result = {}
    for callbackName in pairs(menu.uix_supportedCallbacks) do
        table.insert(result, callbackName)
    end
    table.sort(result)
    return result
end
-- Chem end: supported callbacks

init()
