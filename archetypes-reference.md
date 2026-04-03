# Archetypes Reference

This reference documents all Archetype definitions across the Xenonauts 2 codebase. Archetypes define the required component composition for an entity — they specify which components an entity must have to be considered a specific "type" of game object.

**How to use:** Archetypes are the blueprints for entities. When modifying templates, understanding archetypes helps you know which components are required (and what defaults are set). Archetypes compose via `BaseOn` (inherit all requirements from a parent) and `ConformingTo` (add additional requirements).

> For an introduction to the ECS and archetype concepts, see [[ECS Components and Archetypes|x2-101-ecs-components-archetypes]].

**Source files:** 7 files, organized by game layer.

**Total:** 533 archetypes across 7 files.

---

## Table of Contents

- [CommonArchetypes](#commonarchetypes)
  - [Sorting](#sorting)
  - [Logic](#logic)
  - [Ink](#ink)
  - [FilterLayer](#filterlayer)
  - [Board](#board)
  - [GenericBoard](#genericboard)
  - [Factions](#factions)
  - [Players](#players)
  - [Region and Parcel Visualization](#region--parcel-visualization)
  - [Regions](#regions)
  - [CommandHistory](#commandhistory)
  - [UID](#uid)
  - [Parcels](#parcels)
  - [MapLayers](#maplayers)
  - [Object Label](#object-label)
  - [Map Settings](#map-settings)
  - [Decorative](#decorative)
- [XenonautsArchetypes](#xenonautsarchetypes)
  - [Singleton](#singleton)
  - [Versioned](#versioned)
  - [Campaign Settings](#campaign-settings)
  - [Tutorials](#tutorials)
  - [Timing](#timing)
  - [Campaign](#campaign)
  - [Player](#player)
  - [Night Missions](#night-missions)
  - [Experience](#experience)
  - [Combatants](#combatants)
  - [Mission](#mission)
  - [Buildings](#buildings)
  - [Map Settings](#map-settings-1)
  - [Packs and Parcels](#packs-and-parcels)
  - [Portraits](#portraits)
  - [Inventory and Items](#inventory--items)
  - [Objectives](#objectives)
  - [Concepts](#concepts)
  - [Xenopedia](#xenopedia)
  - [Achievements](#achievements)
  - [Difficulty](#difficulty)
  - [Global Variables](#global-variables)
  - [GameOver](#gameover)
- [StrategyArchetypes](#strategyarchetypes)
  - [ScopedGuids](#scopedguids)
  - [Abilities](#abilities)
  - [ProjectQueues](#projectqueues)
  - [Requisitions](#requisitions)
  - [Alien Threat](#alien-threat)
  - [Injury Recovery](#injury-recovery)
  - [TrainingEffectiveness](#trainingeffectiveness)
  - [Portraits and Nationality](#portraits--nationality)
  - [KeyedCounters](#keyedcounters)
  - [Name Formatter](#name-formatter)
  - [Funding](#funding)
  - [Signposts](#signposts)
  - [Navigation](#navigation)
  - [Detection](#detection)
  - [Geoscape](#geoscape)
  - [GeoRegions](#georegions)
  - [GeoBases](#geobases)
  - [Cities](#cities)
  - [Mission](#mission-1)
  - [Activity](#activity)
  - [Timing](#timing-1)
  - [Notifications](#notifications)
  - [Power](#power)
  - [Equipment](#equipment)
  - [Buildings](#buildings-1)
  - [BuildingPowerSlot](#buildingpowerslot)
  - [BuildingPersonnelSlot](#buildingpersonnelslot)
  - [Sort Category](#sort-category)
  - [Projects](#projects)
  - [Trading](#trading)
  - [Items](#items)
  - [Loadouts](#loadouts)
  - [Loadout Profiles](#loadout-profiles)
  - [Strike Teams](#strike-teams)
  - [Requisitionable](#requisitionable)
  - [Actors](#actors)
  - [Actor Pools](#actor-pools)
  - [Fuel](#fuel)
  - [Repairable](#repairable)
  - [Replaceable](#replaceable)
  - [ReArm](#rearm)
  - [ReArmor](#rearmor)
  - [Squadron](#squadron)
  - [Players](#players-1)
  - [Campaign](#campaign-1)
  - [Serialization Tasks](#serialization-tasks)
  - [Timeline](#timeline)
  - [Regional Supporter](#regional-supporter)
  - [Global Variables](#global-variables-1)
  - [Doomsday Counter](#doomsday-counter)
  - [Construction](#construction)
- [StrategyAircraftArchetypes](#strategyaircraftarchetypes)
  - [Loadouts](#loadouts-1)
- [GroundCombatArchetypes](#groundcombatarchetypes)
  - [Logic](#logic-1)
  - [MapEntities](#mapentities)
  - [Floors](#floors)
  - [Corners and Pillars](#corners--pillars)
  - [Dividers](#dividers)
  - [FreeWalls](#freewalls)
  - [Cliffs](#cliffs)
  - [Players](#players-2)
  - [Destruction](#destruction)
  - [Suppression](#suppression)
  - [Morale](#morale)
  - [Stress](#stress)
  - [InventoryDescription](#inventorydescription)
  - [Actors](#actors-1)
  - [ItemContainers](#itemcontainers)
  - [Items](#items-1)
  - [Tilesets](#tilesets)
  - [Debug](#debug)
  - [Regions](#regions-1)
  - [Mission](#mission-2)
  - [Campaign](#campaign-2)
- [AirCombatArchetypes](#aircombatarchetypes)
  - [Traits](#traits)
  - [Actors](#actors-2)
  - [Hardpoints and Equipment](#hardpoints-and-equipment)
  - [Aircraft Destination](#aircraft-destination)
  - [Spawning](#spawning)
  - [From Strategy To AirCombat Archetypes](#from-strategy-to-aircombat-archetypes)
  - [From AirCombat to Strategy Archetypes](#from-aircombat-to-strategy-archetypes)
  - [Campaign](#campaign-3)
  - [UI](#ui)
- [EAGLEEditorArchetypes](#eagleeditorarchetypes)

---

## CommonArchetypes

**File:** `Code/Libraries/Common/Code/CommonArchetypes.cs`

### Sorting

**`Sortable`** — Entity with a sort order for UI ordering.
- ConformingTo: `Matcher.All<SortOrderComponent>`

### (Ungrouped)

**`Unique`** — Entity that is unique and identifiable across serialization.
- ConformingTo: `Matcher.All<GuidComponent>`

**`UniqueReference`** — Entity holding a reference to a unique entity across serialization.
- All: `GUIDReferenceComponent`

**`Named`** — Entity with a name.
- All: `NameComponent`

**`Selected`** — Whether the entity is currently selected.
- ConformingTo: `Matcher.All<SelectedComponent>`
- Filter: `SelectedComponent` -> value is true

**`Localizable`** — Whether the entity has specific localizable targets on it.
- All: `LocalizableGUIDComponent`

### Logic

**`Animatable`** — Whether the entity can respond to animator commands.
- All: `GameObjectComponent`

**`Modifying`** — Entity that will modify another entity via modifiers.
- ConformingTo: `Matcher.All<ModifiersComponent>`

### Ink

**`InkStoryPlaybackStorage`** — Storage for Ink narrative story playback tracking.
- All: `InkStoryPlaybackTrackerComponent`

### FilterLayer

**`Layered`** — Entity that exists on a filter layer.
- All: `FilterLayerComponent`

**`FilterLayerState`** — Holds the state of a filter layer (excluded from serialization).
- ConformingTo: `Matcher.All<FilterLayerStateComponent, FilterLayerStateTag, ExcludeFromSerializationComponent>`

### Board

**`ManageAddress`** — Ensures an address is calculated using the board upon changes.
- All: `Transformation`, `OnBoardGroup`

**`ManageDirection`** — Ensures a direction is calculated using the board upon changes.
- All: `Transformation`, `OnBoardGroup`

**`ManageFootprintProfile`** — Ensures a footprint profile is calculated on size/board changes.
- All: `SizeComponent`, `OnBoardGroup`

**`ManageFootprint`** — Ensures a footprint is calculated and placed on the board.
- All: `AddressComponent`, `DirectionComponent`, `FootprintProfileComponent`

**`IsOnBoard`** — Indicates that an entity exists on the board.
- All: `AddressComponent`, `DirectionComponent`, `FootprintComponent`, `OnBoardGroup`

### GenericBoard

**`ManageBoardPresence`** — Entity steps on/off the board based on valid footprint.
- All: `FootprintComponent`

**`ManageBoardAddress`** — Manages board address from position and board reference.
- All: `PositionComponent`, `BoardComponent`

**`ManageBoardDirection`** — Manages board direction from rotation and board reference.
- All: `RotationComponent`, `BoardComponent`

**`ManageBoardFootprintProfile`** — Manages board footprint profile from size and board.
- All: `SizeComponent`, `BoardComponent`

**`ManageBoardFootprint`** — Manages board footprint from address, direction, profile, and board.
- All: `AddressComponent`, `DirectionComponent`, `FootprintProfileComponent`, `BoardComponent`

**`ManageOnBoard`** — Manages on-board state from footprint and board reference.
- All: `FootprintComponent`, `BoardComponent`

**`MapBoard`** — Global entity holding the active board state in a world.
- ConformingTo: `Matcher.All<BoardTag, BoardParamsComponent>.All<UpperVisibleFloorComponent, CurrentFloorComponent>`

### Factions

**`IsFaction`** — Entity is a faction describing relationships to other factions.
- All: `MembersLink`, `AlignmentComponent`

**`IsFactionMember`** — Entity is part of a faction used in faction gameplay logic.
- All: `TeamLink`
- Filter: entity -> `IsFaction` accepts the entity's `TeamLink` target

**`IsControlledByFactionMember`** — Entity is controlled by a faction member via controller link.
- All: `ControllerLink`
- Filter: entity -> `IsFactionMember` accepts the entity's `ControllerLink` target

**`Controlled`** — Entity that is controlled by another entity.
- All: `ControllerLink`

**`Controls`** — Entity that controls another entity.
- All: `ControllingLink`

**`Owned`** — Entity that is owned by another entity.
- All: `OwnerLink`

**`Owns`** — Entity that owns other entities.
- All: `OwnsLink`

### Players

**`Team`** — Groups players for determining hostility/alliance.
- ConformingTo: `Matcher.All<TeamsGroup, NameComponent, AlignmentComponent, ComposableFormatterComponent>.Any<TeamsGroup, MembersLink>`

**`PlayerBase`** — Base representation of a player in a game.
- ConformingTo: `Matcher.All<PlayersGroup, TeamLink, NameComponent, ComposableFormatterComponent>.Any<PlayersGroup, OwnsLink>`

### Region & Parcel Visualization

**`Visualizable`** — Entity that needs to be visualized on the board.
- ConformingTo: `Matcher.All<VisualizableGroup, Transformation, FootprintProfileComponent>.Any<VisualizableGroup, NameComponent, VisualChildLink>.Any<VisualizableGroup, PreviewPrototypeComponent>.Any<VisualizableGroup, VisualizationTypeComponent, ColorComponent>`

**`Visualization`** — Links a visualization entity to its visual parent.
- ConformingTo: `Matcher.All<VisualParentLink, NameComponent>`

**`GeometryVisualization`** — Visualizes an entity via a colored box matching its footprint.
- Inherits: `Visualization`
- ConformingTo: `Matcher.All<GeometryRegionComponent, ColorComponent>.Any<GeometryRegionComponent, GameObjectComponent>`

**`PrototypeVisualization`** — Visualizes an entity via the preview prototype of the visual parent.
- Inherits: `Visualization`
- ConformingTo: `Matcher.All<PrototypeComponent, Transformation>.Any<PrototypeComponent, GameObjectComponent>`

### Regions

**`Region`** — A board region with taxonomy, visualization, and snap settings.
- Inherits: `Layered`
- ConformingTo: `Matcher.All<RegionGroup, VisualizableGroup, VisualizationTypeComponent, TaxonomyComponent, SlotSnapComponent>.Any<RegionGroup, Transformation, OnBoardGroup, FootprintProfileComponent, FootprintComponent>.Any<RegionGroup, VisualChildLink>`

**`NatureRegion`** — A region that defines nature properties with a color.
- Inherits: `Region`
- ConformingTo: `Matcher.All<ColorComponent>`

**`PathingNatureRegion`** — Nature region defining pathing properties.
- Inherits: `NatureRegion`
- ConformingTo: `Matcher.All<PathingComponent>`

**`SightNatureRegion`** — Nature region defining sight/visibility properties.
- Inherits: `NatureRegion`
- ConformingTo: `Matcher.All<SightComponent>`

**`CoverNatureRegion`** — Nature region defining cover properties.
- Inherits: `NatureRegion`
- ConformingTo: `Matcher.All<CoverComponent>`

**`GameLogicNatureRegion`** — Nature region defining game logic properties.
- Inherits: `NatureRegion`
- ConformingTo: `Matcher.All<GameLogicComponent>`

### CommandHistory

**`BasicCommandHistory`** — Tracks a stack of undo/redo commands.
- ConformingTo: `Matcher.All<CommandHistoryTag, ExcludeFromSerializationComponent, CommandStackComponent>`

**`UnityCommandHistory`** — Command history with a Unity GameObject reference.
- Inherits: `BasicCommandHistory`
- ConformingTo: `Matcher.All<GameObjectComponent>`

**`NeedsUID`** — Entity with a transformation or region that lacks a UID.
- Any: `Transformation`, `RegionGroup`
- None: `UIDComponent`

### UID

**`UIDPool`** — Pool that manages unique integer ID allocation.
- ConformingTo: `Matcher.All<UIDPoolTagComponent, UIDPoolComponent, UIDHeadPointerComponent>`

### Parcels

**`Parcel`** — A parcel placed on the board with source targets and visualization.
- Inherits: `Layered`
- ConformingTo: `Matcher.All<Transformation, OnBoardGroup, FootprintProfileComponent, SlotSnapComponent, ParcelSourceComponent, TaxonomyComponent, LayerComponent, VisualizableGroup, VisualizationTypeComponent, NameComponent, ColorComponent>.Any<VisualizableGroup, VisualChildLink>`

**`VariantParcel`** — A parcel with variant selection (random or otherwise).
- Inherits: `Parcel`
- ConformingTo: `Matcher.All<VariantPathComponent, VariantStrategyComponent>`

**`Pack`** — A collection of serialized entities.
- Inherits: `Layered`
- ConformingTo: `Matcher.All<TaxonomyComponent, PackContentsComponent>`

**`VariantPack`** — A pack with variant path selection.
- Inherits: `Pack`
- ConformingTo: `Matcher.All<VariantPathComponent>`

### MapLayers

**`MapLayerGlobalState`** — Global state entity containing an ordered list of all map layers.
- ConformingTo: `Matcher.All<MapLayerGlobalStateTag, MapLayerListComponent>`

**`MapLayer`** — A named, colored layer in the map.
- ConformingTo: `Matcher.All<MapLayerGroup, NameComponent, ColorComponent, MapLayerGUIDComponent, MapLayerResolveStrategyComponent>.Any<ColorComponent, Texture2DComponent>`

**`OnMapLayer`** — Entity that exists on a specific map layer.
- All: `Transformation`, `MapLayerGUIDComponent`
- None: `MapLayerGlobalStateTag`, `MapLayerGroup`

### Object Label

**`ObjectLabel`** — An object label attached to a parent entity by name.
- ConformingTo: `Matcher.All<LabelledEntityLink, ObjectLabelComponent, NameComponent>`

### Map Settings

**`MapMeta`** — Serializable template of ground combat map properties.
- ConformingTo: `Matcher.All<MapSettingsTag, TaxonomyComponent, EditorMapTypeComponent, BoardParamsComponent, BaseLayerTemplateReferenceComponent, DefaultMasterPackComponent>`

### Decorative

**`Decorative`** — A visual-only decorative entity placed on the map.
- Inherits: `Layered`
- ConformingTo: `Matcher.All<Transformation, PrototypeComponent, TaxonomyComponent, MaterialIdentifierComponent>`

**`Decal`** — A decal decorative placed on a surface.
- Inherits: `Decorative`

---

## XenonautsArchetypes

**File:** `Code/Screens/XenonautsArchetypes.cs`

### Singleton

**`Singleton`** — A unique game element that should only exist once per world.
- ConformingTo: `Matcher.All<SingletonGroup, NameComponent, ComposableFormatterComponent>`

**`PlayerProfile`** — Global player profile tracking information across campaigns.
- Inherits: `Singleton`
- ConformingTo: `Matcher.All<GCMapCounterComponent>`

**`GlobalRNG`** — Global entity for serializing the MersenneTwister RNG.
- Inherits: `Singleton`
- ConformingTo: `Matcher.All<SeedComponent>`

### Versioned

**`Versioned`** — Entity that carries a version component.
- ConformingTo: `Matcher.All<VersionComponent>`

### Campaign Settings

**`CampaignSettings`** — Holds configuration settings for a campaign.
- ConformingTo: `Matcher.All<CampaignSettingsComponent>`

### Tutorials

**`TutorialNotificationStateStorage`** — Contains meta information about a player's tutorial progress.
- ConformingTo: `Matcher.All<TutorialsComponent>`

**`TutorialNotification`** — A tutorial notification with description and UI reference.
- ConformingTo: `Matcher.All<TutorialNotificationGroup, NameComponent, DescriptionComponent, ScribanContextComponent, UIControllerReferenceComponent>`

### Timing

**`Clock`** — The global clock for the geoscape, tracking game time.
- Inherits: `Singleton`
- ConformingTo: `Matcher.All<GeoscapeClockTag, GeoscapeDateTimeComponent>`

### Campaign

**`Campaign`** — The campaign definition shared between strategy and ground combat.
- Inherits: `Singleton`
- ConformingTo: `Matcher.All<CampaignTag, NameComponent, CampaignPlayTimeComponent, CampaignStateComponent, MissionHistoryComponent>`
- ConformingTo: `CampaignSettings` (optional), `InkStoryPlaybackStorage` (optional), `TutorialNotificationStateStorage` (optional)

**`CampaignCopiedToGroundCombat`** — Components on a campaign copied from strategy to GC.
- ConformingTo: `Matcher.All<NameComponent, VersionComponent, MissionHistoryComponent, ItemRequisitionComponent, CampaignPlayTimeComponent, CampaignStateComponent>`
- ConformingTo: `CampaignSettings`, `InkStoryPlaybackStorage`, `TutorialNotificationStateStorage`

**`CampaignCopiedToAirCombat`** — Components on a campaign copied from strategy to air combat.
- ConformingTo: `Matcher.All<NameComponent, VersionComponent, CampaignPlayTimeComponent, CampaignStateComponent>`
- ConformingTo: `CampaignSettings`, `InkStoryPlaybackStorage`, `TutorialNotificationStateStorage`

**`CampaignCopiedToStrategy`** — Components on a campaign copied back to strategy.
- ConformingTo: `Matcher.All<NameComponent, CampaignPlayTimeComponent, CampaignStateComponent>`
- ConformingTo: `CampaignSettings`, `InkStoryPlaybackStorage`, `TutorialNotificationStateStorage`

### Player

**`PlayerXenoBase`** — Base player with stress/morale delta and species damage.
- Inherits: `CommonArchetypes.PlayerBase`
- ConformingTo: `Matcher.All<StressDeltaTargetComponent, MoraleDeltaTargetComponent, StressDeltaCauseComponent, MoraleDeltaCauseComponent, SpeciesDamageModifierComponent>`

**`PlayerFromStrategyToGroundCombat`** — Components copied from the strategy player to GC.
- ConformingTo: `Matcher.All<NameComponent, PlayersGroup, TutorialsComponent, StressDeltaTargetComponent, MoraleDeltaTargetComponent, StressDeltaCauseComponent, MoraleDeltaCauseComponent, SpeciesDamageModifierComponent>`

### Night Missions

**`HasNightVision`** — Unit with a night vision score for seeing into darkness.
- All: `AddressComponent`, `DirectionComponent`, `OnBoardGroup`, `FieldOfNightVisionComponent`, `FieldOfViewComponent`, `NightVisionRange`, `NightVisionIntensity`

**`NightVisionFunctionality`** — Components required to participate in night vision logic.
- All: `NightVisionRange`, `NightVisionIntensity`

**`RequiresNightVisionSetup`** — Unit needing night vision field-of-view setup.
- All: `AddressComponent`, `DirectionComponent`, `OnBoardGroup`, `FieldOfViewComponent`, `NightVisionRange`, `NightVisionIntensity`
- None: `FieldOfNightVisionComponent`

**`LightSource`** — A light source projecting a circular radius of light.
- All: `AddressComponent`, `DirectionComponent`, `OnBoardGroup`, `FieldOfLightComponent`, `LightRange`, `LightIntensity`, `LightAngle`

**`RequiresLightSetup`** — Entity needing light field setup.
- All: `AddressComponent`, `DirectionComponent`, `OnBoardGroup`, `LightRange`, `LightIntensity`, `LightAngle`
- None: `FieldOfLightComponent`

### Experience

**`CanTrackExperience`** — Components required to track experience gain in GC.
- All: `ExperienceComponent`, `ProgressComponent`, `HistoryComponent`, `ProgressHistoryComponent`

**`CanGainExperience`** — Combatant that can gain experience and levels.
- ConformingTo: `Matcher.All<Rank, HitPoints, OwnerLink>`
- ConformingTo: `CanTrackExperience`
- Filter: `HitPoints` -> not at minimum; `OwnerLink` -> owner name equals "Xenonaut"

### Combatants

**`IsMemberOfSquad`** — Whether the combatant is a member of a squad.
- All: `SquadGuidComponent`

**`RequiresSightSetup`** — Components required to participate in vision/sight.
- All: `VisionRange`, `VisionAngle`

**`HasHearing`** — Entity with a hearing range for detecting sounds.
- All: `HearingRange`

**`CombatantTypeDescription`** — Identifies a set of combatants (body + rank).
- All: `BodyIdentifierComponent`, `Rank`

**`CombatantUniqueDescription`** — Identifies a specific combatant (body + rank + name).
- Inherits: `CombatantTypeDescription`
- ConformingTo: `Matcher.All<NameComponent>`

**`CombatantDescription`** — Description components including body size and default armour.
- Inherits: `CombatantUniqueDescription`
- ConformingTo: `Matcher.All<BodySize, DefaultArmourComponent>`

**`CombatantBaseStats`** — Core statistics (HP, TU, accuracy, bravery, etc.) for a combatant.
- All: `HitPoints`, `UnmodifiedHitPoints`, `TimeUnits`, `Accuracy`, `Bravery`, `Defence`, `Reflexes`, `Morale`, `ResistancesComponent`, `PsionicStrength`, `Stun`, `Stress`, `Strength`, `Capacity`, `MedalsComponent`, `InjuriesComponent`, `InjuriesDurationComponent`, `CombatantMetaComponent`

**`CombatantRuntime`** — Runtime components added based on other combatant parts.
- Inherits: `Matcher.BaseOn(CanTrackExperience)`
- All: `ProgressComponent`, `Stress`, `UnmodifiedHitPoints`

**`SharedCombatantDefinition`** — Full combatant definition shared between GC and strategy.
- Inherits: `Matcher.BaseOn(CombatantDescription).Add(CombatantBaseStats).Add(RequiresSightSetup).Add(NightVisionFunctionality).Add(CanTrackExperience)`
- ConformingTo: `HasHearing` (optional)

**`CombatantGCModifications`** — Components likely changed by GC (life status, spawn status).
- All: `LifeStatusComponent`, `SpawnStatusComponent`

**`CombatantCopiedToStrategy`** — Components copied from GC to strategy for combatants.
- Inherits: `CombatantBaseStats`
- ConformingTo: `CanTrackExperience`, `CombatantGCModifications`, `CommonArchetypes.UniqueReference`
- None: `TimeUnits`, `ProgressComponent`, `ProgressHistoryComponent`

**`CombatantCopiedToGroundCombat`** — Components copied from strategy to GC for combatants.
- Inherits: `Matcher.BaseOn(SharedCombatantDefinition)`
- All: `ProgressComponent`, `Rank`, `StrategyCombatantMetaComponent`

**`StrikeTeamSlotCopiedToGroundCombat`** — Components copied from strike team slot to GC combatant.
- All: `PositionComponent`, `RotationComponent`, `StrikeTeamHotKeyComponent`

**`RecoverableStrikeTeamSlotCopiedToGroundCombat`** — Components copied for recoverable strike team slots to GC.
- All: `StrikeTeamHotKeyComponent`

### Mission

**`MissionBriefing`** — Designer-defined briefing information about a mission.
- All: `NameComponent`, `DescriptionComponent`, `VictoryConditionsComponent`, `LossConditionsComponent`, `FurtherInformationComponent`

**`MissionCopiedToGroundCombat`** — Components copied from strategy mission to GC.
- All: `NameComponent`, `SerializedWorldComponent`, `GuidComponent`, `GeoscapeDateTimeComponent`, `LoadProgress`, `CanAbortMissionComponent`, `MissionBriefingReferenceComponent`

### Buildings

**`BuildingCopiedToGroundCombat`** — Building components copied from strategy to GC.
- All: `BuildingLocationCategory`

### Map Settings

**`MapMetaProperties`** — Global meta properties of a map (biome, time of day, weather, etc.).
- ConformingTo: `Matcher.All<Biome, SubBiome, TimeOfDay, Weather, UFOType, DropshipIdentifier, MapMetaTag>`

**`ParcelMetaProperties`** — Local meta properties unique to each parcel.
- ConformingTo: `Matcher.All<ParcelMetaTag>`

**`ResolvedMapMetaProperties`** — Resolved map meta properties with a seed value.
- Inherits: `MapMetaProperties`
- ConformingTo: `Matcher.All<SeedComponent>`

**`MapMeta`** — Extended map meta with category, preferred time/weather.
- Inherits: `CommonArchetypes.MapMeta`
- ConformingTo: `MapMetaProperties`
- ConformingTo: `Matcher.All<MapCategory, PreferredTimeOfDay, PreferredWeather>`

**`VariantMapMeta`** — Variant map using the variant authoring/baking pipeline.
- Inherits: `MapMeta`
- ConformingTo: `Matcher.All<VariantMapTag>`

**`BakedVariantMapMeta`** — Baked variant map with resolved meta properties.
- Inherits: `VariantMapMeta`
- ConformingTo: `Matcher.All<ResolvedMapMetaPropertiesComponent>`

**`VariantStrategyArguments`** — Components passed to a variant strategy for selection.
- Inherits: `MapMetaProperties`
- ConformingTo: `ParcelMetaProperties`

### Packs and Parcels

**`MapLayerToPack`** — Mapping from a map layer to a pack via meta properties.
- ConformingTo: `MapMetaProperties`, `ParcelMetaProperties`

**`MapLayerToParcel`** — Mapping from a map layer to a parcel via variant strategy.
- ConformingTo: `Matcher.All<VariantStrategyComponent>`

### Portraits

**`ManagePortraitLayers`** — Entity whose portrait layers update when body identifier changes.
- ConformingTo: `Matcher.All<BodyIdentifierComponent, PortraitLayersComponent>`
- None: `IgnoreForPortraitManagementComponent`

### Inventory & Items

**`ItemIgnoredForRecovery`** — GC item without a recovery loot table, ignored for recovery.
- All: `ItemsGroup`
- None: `RecoveredItemsComponent`

**`Carried`** — Entity carried by a carrier, in an inventory slot or directly.
- All: `CarrierLink`

**`ItemRequestBase`** — Base archetype for requesting an item to be placed.
- ConformingTo: `Matcher.All<ItemIDComponent, ItemRequestComponent>.Any<ItemIDComponent, Quantity>.Any<ItemIDComponent, PositionComponent, RotationComponent, SizeComponent>`

**`ItemRequest`** — A request entity to add an item to an inventory slot.
- Inherits: `ItemRequestBase`
- ConformingTo: `Matcher.All<ItemRequestStatusComponent>`

**`PendingItemRequest`** — Item request that can be processed by the item request system.
- Inherits: `ItemRequest`
- ConformingTo: `Carried`
- Filter: `ItemRequestStatusComponent` -> has Pending status; `CarrierLink` -> carrier accepts as InventorySlot

**`SuccessfullyProcessedItemRequest`** — Item request that has been successfully processed.
- Inherits: `ItemRequest`
- ConformingTo: `Carried`
- Filter: `ItemRequestStatusComponent` -> has ProcessedSuccess status; `CarrierLink` -> carrier accepts as InventorySlot

**`PreviewedItemRequest`** — Item request that has been previewed.
- Inherits: `ItemRequest`
- ConformingTo: `Carried`
- Filter: `ItemRequestStatusComponent` -> has Previewed status; `CarrierLink` -> carrier accepts as InventorySlot

**`FailedItemRequest`** — Item request that has failed to be processed.
- Inherits: `ItemRequest`
- ConformingTo: `Carried`, `Matcher.All<ItemRequestResultComponent>`
- Filter: `ItemRequestStatusComponent` -> has Failure status; `CarrierLink` -> carrier accepts as InventorySlot

**`Inventory`** — Entity with a slot-based inventory.
- ConformingTo: `Matcher.All<InventoryTaxonomyComponent, InventorySlotsLink>`

**`Loadout`** — Serialized slot-based inventory (template relationships).
- ConformingTo: `Matcher.All<TemplateRelationshipsComponent>.Any<TemplateRelationshipsComponent, InventorySlotsLink>`

**`InventorySlot`** — A slot in a slot-based inventory model.
- ConformingTo: `Matcher.All<InventorySlotTypeComponent, InventorySlotMetaComponent>.Any<InventorySlotTypeComponent, InventorySlotAddPrerequisitesComponent>.Any<InventorySlotTypeComponent, InventorySlotRemovePrerequisitesComponent>.Any<InventorySlotTypeComponent, InventorySlotAddEffectsComponent>.Any<InventorySlotTypeComponent, InventorySlotRemoveEffectsComponent>.Any<InventorySlotTypeComponent, InventorySlotOwnerLink>.Any<InventorySlotTypeComponent, InventoryLink>`

**`PairedInventorySlot`** — An inventory slot paired with another slot.
- Inherits: `InventorySlot`
- ConformingTo: `Matcher.All<InventorySlotPairLink>`

**`InventorySlotLookupCacheRequest`** — Inventory slot requesting a lookup cache over its contents.
- Inherits: `InventorySlot`
- ConformingTo: `Matcher.All<InventoryLookupCacheStrategyComponent>`

**`InventorySlotLookupCache`** — Inventory slot with an active cached lookup.
- Inherits: `InventorySlotLookupCacheRequest`
- ConformingTo: `Matcher.All<InventoryTemplateReferenceLookupCacheComponent>`

**`InventorySlotWithBoard`** — Inventory slot limited by a board grid (e.g. backpack).
- Inherits: `InventorySlot`
- ConformingTo: `Matcher.All<BoardParamsComponent>.Any<BoardParamsComponent, BoardComponent>`

**`InventorySlotWithBoardAndSize`** — Board-limited slot with additional size constraints.
- Inherits: `InventorySlotWithBoard`
- ConformingTo: `Matcher.All<InventorySlotSize>`

**`InventorySlotWithBoardAndCapacity`** — Board-limited slot with max item capacity (e.g. cargo).
- Inherits: `InventorySlotWithBoard`
- ConformingTo: `Matcher.All<Capacity>`

**`InventorySlotWithSize`** — Inventory slot limited by a numerical size.
- Inherits: `InventorySlot`
- ConformingTo: `Matcher.All<InventorySlotSize>`

**`Slotable`** — Entity that can be equipped to an inventory slot.
- ConformingTo: `Matcher.All<InventorySlotTypeComponent>.Any<InventorySlotTypeComponent, InventorySlotAddEffectsComponent>.Any<InventorySlotTypeComponent, InventorySlotRemoveEffectsComponent>.Any<InventorySlotTypeComponent, InventorySlotAddPrerequisitesComponent>.Any<InventorySlotTypeComponent, InventorySlotRemovePrerequisitesComponent>`

### Objectives

**`Objectives`** — Entity holding a set of mission objectives.
- ConformingTo: `Matcher.All<ObjectivesComponent>`

### Concepts

**`Concept`** — A named concept with description and tooltip.
- ConformingTo: `Matcher.All<ConceptGroup, NameComponent, DescriptionComponent, TooltipReferenceComponent>`

### Xenopedia

**`XenopediaEntry`** — An entry in the Xenopedia knowledge base.
- ConformingTo: `Matcher.All<XenopediaEntryGroup, XenopediaParentComponent, NameComponent, DescriptionComponent, ReadComponent, PrerequisitesComponent, PortraitComponent, UnlockedStateMachineComponent, PriorityComponent, XenopediaMetaComponent, ScribanContextComponent, UIControllerReferenceComponent>`
- ConformingTo: `CommonArchetypes.Sortable` (optional)

**`UnlockedParentlessXenopediaEntry`** — Unlocked top-level Xenopedia entry (no parent).
- Inherits: `XenopediaEntry`
- Filter: `XenopediaParentComponent` -> value is null; `UnlockedStateMachineComponent` -> is in Unlocked state

**`XenopediaEntryCopiedToGroundCombat`** — Xenopedia entry with template reference copied to GC.
- Inherits: `XenopediaEntry`
- ConformingTo: `Matcher.All<TemplateReferenceComponent>`

### Achievements

**`Achievement`** — A named achievement with unlock state and visibility.
- ConformingTo: `Matcher.All<AchievementGroup, NameComponent, DescriptionComponent, UnlockedStateMachineComponent, VisibleComponent>`

**`AchievementWithProgressStat`** — Achievement tracking progress via a stat reference.
- Inherits: `Achievement`
- ConformingTo: `Matcher.All<ProgressAchievementStatReferenceComponent, ProgressPoints>`

**`AchievementStat`** — A named stat used by achievements to track progress.
- ConformingTo: `Matcher.All<AchievementStatGroup, NameComponent, ProgressPoints>`

### Difficulty

**`DifficultyConfig`** — A difficulty configuration with level, settings, and UI.
- Inherits: `CommonArchetypes.Sortable`
- ConformingTo: `Matcher.All<NameComponent, ActiveComponent, DescriptionComponent, PortraitComponent, DifficultyConfigGroup, DifficultyLevelComponent, DifficultySettingsComponent, TooltipReferenceComponent, UIControllerReferenceComponent>.Any<DifficultyConfigGroup, DifficultyConfigReferenceComponent>`

**`ActiveDifficultyConfig`** — The currently active difficulty configuration singleton.
- Inherits: `Singleton`
- ConformingTo: `DifficultyConfig` (optional), `Matcher.All<ActiveDifficultyConfigTag>`

**`DifficultySetting`** — An individual difficulty setting with type and config.
- Inherits: `CommonArchetypes.Sortable`
- ConformingTo: `Matcher.All<NameComponent, ActiveComponent, DescriptionComponent, DifficultySettingGroup, DifficultySettingType, DifficultySettingConfigComponent, TooltipReferenceComponent, UIControllerReferenceComponent>`

**`DifficultyModifiable`** — Entity that can be modified by difficulty settings.
- ConformingTo: `Matcher.All<DifficultyModifiableComponent>`

**`DifficultyModified`** — Entity that has been modified by difficulty settings.
- ConformingTo: `Matcher.All<DifficultyModifiedComponent>`

### Global Variables

**`GlobalVariable`** — A global variable entity (int, float, bool, timespan, etc.).
- Inherits: `Singleton`
- ConformingTo: `Matcher.All<GlobalVariableGroup>`

**`GlobalVariableCopiedToGroundCombat`** — Global variable with template reference copied to GC.
- Inherits: `GlobalVariable`
- ConformingTo: `Matcher.All<TemplateReferenceComponent, IntComponent, FloatComponent, BoolComponent, VersionComponent, TimeSpanComponent, DoomsdayCounter>`

### GameOver

**`GameOver`** — A game over condition with type, priority, and selection strategy.
- ConformingTo: `Matcher.All<GameOverGroup, GameOverType, GameOverSelectionStrategyComponent, PriorityComponent, NameComponent, DescriptionComponent, PortraitComponent>`

**`GameOverCopiedToGroundCombat`** — Game over condition with template reference copied to GC.
- Inherits: `GameOver`
- ConformingTo: `Matcher.All<TemplateReferenceComponent>`

---

## StrategyArchetypes

**File:** `Code/Screens/Strategy/Factories/StrategyArchetypes.cs`

### ScopedGuids

**`HasScopedGuidDefinitions`** — Entity with scoped GUID definitions.
- ConformingTo: `Matcher.All<ScopedGuidDefinitionsComponent>`

**`HasScopedGuids`** — Entity with instantiated scoped GUIDs.
- Inherits: `HasScopedGuidDefinitions`
- ConformingTo: `Matcher.All<ScopedGuidsComponent>`

### Abilities

**`HasAbilityDefinitions`** — Entity with strategy ability definitions that need instantiating.
- All: `StrategyAbilityDefinitionsComponent`

**`HasAbilities`** — Entity with instantiated abilities.
- All: `AbilitiesComponent`

### ProjectQueues

**`HasProjectQueues`** — Entity linked to project queues.
- ConformingTo: `Matcher.All<ProjectQueuesLink>`

**`ProjectQueue`** — A project queue with capacity, type, and state machine.
- Inherits: `CommonArchetypes.Unique`
- ConformingTo: `Matcher.All<NameComponent, ProjectQueueStateMachineComponent, ProjectQueueComponent, ProjectQueueOwnerLink, ProjectQueueCapacityComponent, ActionCurveComponent, ProjectType>`

**`ResearchProjectQueue`** — Project queue for research projects.
- Inherits: `ProjectQueue`
- Filter: `ProjectType` -> is Research

**`EngineeringProjectQueue`** — Project queue for engineering projects.
- Inherits: `ProjectQueue`
- Filter: `ProjectType` -> is Engineering

**`EspionageProjectQueue`** — (Obsolete) Project queue for espionage projects.
- Inherits: `ProjectQueue`

### Requisitions

**`GeoBaseRequisition`** — GeoBase requisition tracking component.
- ConformingTo: `Matcher.All<GeoBaseRequisitionComponent>`

**`ActorRequisition`** — Actor requisition tracking component.
- ConformingTo: `Matcher.All<ActorRequisitionComponent>`

**`ItemRequisition`** — Item requisition tracking component.
- ConformingTo: `Matcher.All<ItemRequisitionComponent>`

**`AircraftRequisition`** — Aircraft requisition tracking component.
- ConformingTo: `Matcher.All<AircraftRequisitionComponent>`

**`RequisitionToInternalize`** — Default components to internalize at startup for a requisition template.
- ConformingTo: `Matcher.All<TemplateRelationshipsComponent, InventoryTemplateComponent>`

### Alien Threat

**`AlienThreatAccumulator`** — Entity that can accumulate alien threat.
- ConformingTo: `Matcher.All<AlienThreat>`

### Injury Recovery

**`BlockInjuryRecovery`** — Blocks injury recovery for the entity.
- ConformingTo: `Matcher.All<BlockInjuryRecoveryComponent>`
- Filter: `BlockInjuryRecoveryComponent` -> is true

### TrainingEffectiveness

**`GlobalTrainingProductionRate`** — Global modifier applied to training effectiveness.
- All: `TrainingPointProduction`

### Portraits & Nationality

**`PortraitBookkeeper`** — Singleton that tracks portrait allocation bookkeeping.
- Inherits: `XenonautsArchetypes.Singleton`
- ConformingTo: `Matcher.All<PortraitBookkeepingComponent>`

### KeyedCounters

**`KeyedCounterStorage`** — Central repository of keyed counters and their next values.
- Inherits: `XenonautsArchetypes.Singleton`
- ConformingTo: `Matcher.All<KeyedCounterComponent>`
- Filter: `NameComponent` -> equals "Keyed Counter Storage"

**`KeyedCounterInstance`** — Entity that uses keyed counters (not a singleton).
- ConformingTo: `Matcher.All<KeyedCounterComponent>`
- None: `SingletonGroup`

**`ToBeProcessedKeyedCounterInstance`** — Keyed counter instance awaiting next-value assignment.
- Inherits: `KeyedCounterInstance`
- Filter: `KeyedCounterComponent` -> any counter value equals NOT_SET

**`ProcessedKeyedCounterInstance`** — Keyed counter instance with all values assigned.
- Inherits: `KeyedCounterInstance`
- Filter: `KeyedCounterComponent` -> all counter values not equal to NOT_SET

### Name Formatter

**`KeyedCounterFormattedName`** — Name controlled by the NameFormatterSystem, linked to a keyed counter.
- Inherits: `KeyedCounterInstance`
- ConformingTo: `Matcher.All<NameFormatterComponent>`

**`FormattedName`** — Name controlled by the NameFormatterSystem (no keyed counter).
- All: `NameFormatterComponent`
- None: `KeyedCounterComponent`

### Funding

**`FundingReportStorage`** — Stores funding report history.
- ConformingTo: `Matcher.All<FundingReportsComponent>`

**`Funding`** — Entity with a funding category and active flag.
- ConformingTo: `Matcher.All<FundingCategory, FundingActiveComponent, FundingGroupingStrategyComponent>`

**`Expense`** — Entity that incurs a monetary expense.
- Inherits: `Funding`
- ConformingTo: `Matcher.All<ExpenseComponent, ExpenseModelComponent>`

**`Income`** — Entity that generates income.
- Inherits: `Funding`
- ConformingTo: `Matcher.All<IncomeModelComponent>`

### Signposts

**`Signpost`** — Unlockable UI element guiding the player through the campaign.
- ConformingTo: `Matcher.All<SignpostGroup, NameComponent, DescriptionComponent, PrerequisitesComponent, UnlockedStateMachineComponent, UIControllerReferenceComponent, TooltipReferenceComponent, TaxonomyComponent>`
- ConformingTo: `CommonArchetypes.Sortable` (optional)

**`StaticSignpost`** — Signpost without time indication.
- Inherits: `Signpost`

**`TimerSignpost`** — Geoscape timer signpost with duration and schedule target.
- Inherits: `Signpost`
- ConformingTo: `Matcher.All<DurationComponent, GeoscapeScheduleTargetComponent>`

**`UnlockedSignpost`** — Signpost that is currently unlocked.
- Inherits: `Signpost`
- Filter: `UnlockedStateMachineComponent` -> is in Unlocked state

### Navigation

**`Targeted`** — Entity that is the navigation target of another entity.
- ConformingTo: `Matcher.All<TargetedByLink>`

**`HasTarget`** — Entity that has a navigation target.
- ConformingTo: `Matcher.All<GoalLink>`

**`CanMove`** — Entity that can move on the geoscape (position, velocity, speed).
- ConformingTo: `Matcher.All<PositionComponent, VelocityComponent, AccelerationComponent, Speed>`

**`CanNavigate`** — Entity that can navigate on the geoscape with nav control.
- ConformingTo: `CanMove`, `Matcher.All<NavigationControlComponent>`

**`ShouldNavigate`** — Entity with a target that it should move towards.
- ConformingTo: `CanNavigate`, `HasTarget`, `Matcher.All<OnGeoscapeGroup>`

### Detection

**`Detectable`** — Entity that can be detected by a detector.
- ConformingTo: `Matcher.All<DetectionStateComponent, DetectionLayer, PositionComponent>`

**`Detector`** — Entity that can detect other detectable entities.
- ConformingTo: `Matcher.All<DetectionStrategyComponent, PositionComponent>`

### Geoscape

**`OnGeoscape`** — Entity with a logical presence on the geoscape.
- ConformingTo: `Matcher.All<PositionComponent, RotationComponent, SizeComponent>.Any<PositionComponent, Biome, GeoRegionComponent>`

**`OnGeoscapeVisually`** — Entity with a visual and logical presence on the geoscape.
- Inherits: `OnGeoscape`
- ConformingTo: `Matcher.All<VisibleComponent, InteractiveComponent, ActivityIconComponent, GeoscapeInteractStateMachineComponent>`

**`HasManagedIcons`** — Entity with managed geoscape activity icons.
- ConformingTo: `Matcher.All<GeoscapeIconsLink>`

**`IsManagedIcon`** — Visualization of an activity icon managed by the UI system.
- ConformingTo: `Matcher.All<GeoscapeIconParentLink, GeoscapePositionAnchor, UIControllersComponent>`

**`GeoscapeCamera`** — The geoscape camera for panning, zooming, and coordinate translation.
- ConformingTo: `Matcher.All<GeoscapeCameraTag, ActiveCameraTag, ExcludeFromSerializationComponent, PrototypeComponent, GeoscapeZoomLevelComponent>`

**`InitializedGeoscapeCamera`** — Geoscape camera with an initialized GameObject.
- Inherits: `GeoscapeCamera`
- ConformingTo: `Matcher.All<GameObjectComponent>`

**`Geoscape`** — The geoscape entity with prototype (excluded from serialization).
- ConformingTo: `Matcher.All<ExcludeFromSerializationComponent, PrototypeComponent>`

**`InitializedGeoscape`** — Geoscape with an initialized GameObject.
- Inherits: `Geoscape`
- ConformingTo: `Matcher.All<GameObjectComponent>`

### GeoRegions

**`GeoRegion`** — A geographic region on the geoscape with biome odds.
- ConformingTo: `Matcher.All<NameComponent, GeoRegionGroup, GeoRegionComponent, KeyedSpriteComponent, BiomeOddmentTableComponent>`
- ConformingTo: `CommonArchetypes.Sortable` (optional)

**`PoliticalGeoRegion`** — A political geo region with income, relations, and infiltration.
- Inherits: `GeoRegion`
- ConformingTo: `Income` (optional)
- ConformingTo: `Matcher.All<FlatRelationsFunding, VariableRelationsFunding, IncomeModelComponent, RegionalSupportersLink, RelationshipStatusComponent, RegionalRelations, RegionalInfiltration>`

### GeoBases

**`GeoBase`** — A Xenonaut base on the geoscape with buildings and aircraft.
- Inherits: `OnGeoscapeVisually`
- ConformingTo: `CommonArchetypes.Unique` (optional), `Detector`, `XenonautsArchetypes.Inventory`, `AlienThreatAccumulator`, `BlockInjuryRecovery` (optional)
- ConformingTo: `Matcher.All<GeoBaseGroup, NameComponent, GeoBaseStateMachineComponent, BuildingGridParametersComponent>.Any<GeoBaseGroup, AssignedAircraftLink>.Any<GeoBaseGroup, ProjectQueuesLink>.Any<GeoBaseGroup, AssignedPersonnelLink>`

**`AliveGeoBase`** — A GeoBase that is in the alive state.
- Inherits: `GeoBase`
- Filter: `GeoBaseStateMachineComponent` -> is in Alive state

**`DestroyedGeoBase`** — A GeoBase that is in the destroyed state.
- Inherits: `GeoBase`
- Filter: `GeoBaseStateMachineComponent` -> is in Destroyed state

### Cities

**`City`** — A city on the geoscape with name and state machine.
- Inherits: `OnGeoscapeVisually`
- ConformingTo: `Matcher.All<CityGroup, NameComponent, CityStateMachineComponent, GeoscapeCityMetaComponent>`

### Mission

**`Mission`** — A persistent mission entity with definition, state, and history.
- Inherits: `CommonArchetypes.Unique`
- ConformingTo: `Matcher.All<NameComponent, MissionComponent, MissionDefinitionReferenceComponent, MissionState, HistoryComponent, PrerequisitesComponent>.Any<MissionComponent, OwnerLink>.Any<MissionComponent, ActivitiesLink>.Any<MissionComponent, ResourcesLink>.Any<MissionComponent, MissionParticipantsLink>.Any<MissionComponent, MissionContextComponent>.Any<MissionComponent, MissionCreatorLink>.Any<MissionComponent, NextMissionLink>.Any<MissionComponent, PreviousMissionLink>`

**`CombatMission`** — A mission with combatants and simulation capability.
- Inherits: `Mission`
- ConformingTo: `Matcher.All<SimulateMissionComponent, MissionCombatantsLink>`

**`ResolvedCombatMission`** — A combat mission with resolved results.
- Inherits: `CombatMission`
- ConformingTo: `Matcher.All<MissionResultComponent>`

**`CompleteRequest`** — Trait: the entity has requested that it be deleted.
- ConformingTo: `Matcher.All<CompleteRequestComponent>`
- Filter: `CompleteRequestComponent` -> value is true

### Activity

**`Activity`** — An activity that can be undertaken, governed by an FSM.
- Inherits: `CommonArchetypes.Unique`
- ConformingTo: `Matcher.All<NameComponent, ActivityStateMachineComponent>.Any<NameComponent, ActivityTargetLink>`

**`InitializedActivity`** — Activity initialized and linked to its controlling mission.
- Inherits: `Activity`
- ConformingTo: `Matcher.All<ActivityControllerLink>`

**`TargetedByActivity`** — Entity participating in (targeted by) an activity.
- ConformingTo: `Matcher.All<TargetingActivityLink>`

**`GeoscapeIconActivity`** — Activity with a geoscape icon and detection state.
- Inherits: `Activity`
- ConformingTo: `OnGeoscapeVisually` (optional), `Detectable` (optional)

**`UIIconActivity`** — Activity displayed as a UI element.
- Inherits: `Activity`
- ConformingTo: `Matcher.All<UIControllerReferenceComponent, VisibleComponent, InteractiveComponent, GeoscapeInteractStateMachineComponent>`

**`TimerActivity`** — Activity with a duration/timer component.
- Inherits: `Activity`
- ConformingTo: `Matcher.All<DurationComponent>`

### Timing

**`GeoscapeScheduler`** — Entity managing scheduled geoscape events.
- ConformingTo: `Matcher.All<GeoscapeSchedulerComponent>`

**`GeoscapeClock`** — The strategy layer geoscape clock with clock steps.
- Inherits: `XenonautsArchetypes.Clock`
- ConformingTo: `GeoscapeScheduler` (optional), `Matcher.All<GeoscapeClockStepsComponent>`

**`Timer`** — Entity with a duration component counting down.
- ConformingTo: `Matcher.All<DurationComponent>`

**`CreationTime`** — Entity whose creation time is tracked.
- ConformingTo: `Matcher.All<CreationTimeComponent>`

### Notifications

**`Notification`** — Data representation of a notification (building built, etc.).
- Inherits: `CommonArchetypes.Unique`
- ConformingTo: `Matcher.All<NotificationGroup, NotificationID, DescriptionComponent, ColorComponent, DurationComponent, NotificationStateMachineComponent, ComposableFormatterComponent>`

**`NotificationWithAuthor`** — Notification with an author link.
- Inherits: `Notification`
- ConformingTo: `Matcher.All<AuthorLink>`

**`UnarchivedNotification`** — Notification that is initialized and not yet archived.
- Inherits: `Notification`
- ConformingTo: `Matcher.All<CreationTimeComponent>`
- Filter: `NotificationStateMachineComponent` -> not in Archived state

**`UnarchivedNotificationWithAuthor`** — Unarchived notification with an author.
- Inherits: `NotificationWithAuthor`
- ConformingTo: `Matcher.All<CreationTimeComponent>`
- Filter: `NotificationStateMachineComponent` -> not in Archived state

### Power

**`PowerProducer`** — Entity that produces power.
- ConformingTo: `Matcher.All<PowerGeneration>`

**`PowerConsumer`** — Entity that consumes power.
- ConformingTo: `Matcher.All<PowerUsage>`

### Equipment

**`EquipmentUsage`** — Entity tracking equipment usage.
- ConformingTo: `Matcher.All<EquipmentUsage>`

**`EquipmentCapacity`** — Entity tracking equipment capacity.
- ConformingTo: `Matcher.All<EquipmentCapacity>`

### Buildings

**`IsBuildingOnGrid`** — Building placed on a building grid.
- ConformingTo: `Matcher.All<BuildingGridComponent>`

**`IsBuildingOnSite`** — Building linked to a build site.
- ConformingTo: `Matcher.All<BuildSiteLink>`

**`HasAdjacencyEffects`** — Grid building with effects applied to adjacent buildings.
- ConformingTo: `Matcher.All<AdjacencyEffectsComponent>.Any<AdjacencyEffectsComponent, AdjacencyEffectsBookkeepingComponent>`

**`NeedsBuildingGrid`** — Entity needing a building grid to be created.
- ConformingTo: `Matcher.All<BuildingGridParametersComponent>`
- None: `BuildingGridComponent`

**`BuildingGrid`** — Entity with an initialized building grid.
- ConformingTo: `Matcher.All<BuildingGridParametersComponent, BuildingGridComponent>`

**`HasBuildings`** — Entity that has buildings built in/on it.
- ConformingTo: `Matcher.All<BuildingsLink>`

**`Building`** — A generic building (e.g. in a geobase).
- ConformingTo: `CommonArchetypes.Unique`, `CommonArchetypes.Sortable` (optional), `Expense` (optional)
- ConformingTo: `Matcher.All<BuildingGroup, BuildingStateMachineComponent, BuildingLocationCategory, NameComponent, DescriptionComponent, EnableBuildingAudioComponent, DisableBuildingAudioComponent, DemolishBuildingAudioComponent, ConstructBuildingAudioComponent, CancelBuildingAudioComponent>.Any<BuildingGroup, PersonnelSlotsLink, PowerSlotsLink>`

**`BuildingOnSite`** — Building linked to a site (e.g. main base).
- Inherits: `Building`
- ConformingTo: `IsBuildingOnSite`

**`GridBuilding`** — Building on a grid with size, position, and orientation.
- Inherits: `Building`
- ConformingTo: `Matcher.All<SizeComponent, PositionComponent, RotationComponent, OrientationComponent, BuildingParcelComponent>.Any<BuildingGroup, BuildingSpriteComponent>`

**`GridBuildingOnSite`** — Grid building linked to a site.
- Inherits: `GridBuilding`
- ConformingTo: `IsBuildingOnSite`, `IsBuildingOnGrid`

**`BuildingState`** — The state of a building (prerequisites, progress, points).
- ConformingTo: `Matcher.All<PrerequisitesComponent, ProgressPoints, BuildingPoints, ActionCurveComponent>`

**`GridBuildingState`** — The state of a grid building with sprite.
- Inherits: `BuildingState`
- ConformingTo: `Matcher.All<BuildingSpriteComponent>`

**`IsBuildingEnabled`** — Building in the enabled state, providing benefits.
- ConformingTo: `Matcher.All<BuildingStateMachineComponent>`
- Filter: `BuildingStateMachineComponent` -> is in Enabled state

**`IsBuildingConstructing`** — Building currently under construction.
- ConformingTo: `Matcher.All<BuildingStateMachineComponent>`
- Filter: `BuildingStateMachineComponent` -> is in Constructing state

**`IsBuildingDemolishing`** — Building currently being demolished.
- ConformingTo: `Matcher.All<BuildingStateMachineComponent>`
- Filter: `BuildingStateMachineComponent` -> is in Demolishing state

#### Defence Battery

**`DefenceBattery`** — Building that can shoot down UFOs attacking the base.
- Inherits: `Building`
- ConformingTo: `Matcher.All<Shots, Accuracy, AirCombatWeaponDamageComponent, ArmourDestruction, ArmourPenetration>`

**`EnabledDefenceBattery`** — Enabled defence battery.
- Inherits: `DefenceBattery`
- ConformingTo: `IsBuildingEnabled`

**`EnabledDefenceBatteryOnSite`** — Enabled defence battery linked to a site.
- Inherits: `EnabledDefenceBattery`
- ConformingTo: `IsBuildingOnSite`

#### Training Centre

**`TrainingCentre`** — Building providing training capacity and programs.
- Inherits: `Building`
- ConformingTo: `Matcher.All<TrainingCapacity, TrainingProgramComponent>`

**`EnabledTrainingCentre`** — Enabled training centre.
- Inherits: `TrainingCentre`
- ConformingTo: `IsBuildingEnabled`

**`EnabledTrainingCentreOnSite`** — Enabled training centre linked to a site.
- Inherits: `EnabledTrainingCentre`
- ConformingTo: `IsBuildingOnSite`

#### Med Bay

**`MedBaySurvival`** — Building providing survival chance for wounded soldiers.
- Inherits: `Building`
- ConformingTo: `Matcher.All<SurvivalChanceComponent>`

**`EnabledMedBaySurvival`** — Enabled med bay (survival).
- Inherits: `MedBaySurvival`
- ConformingTo: `IsBuildingEnabled`

**`EnabledMedBaySurvivalOnSite`** — Enabled med bay (survival) linked to a site.
- Inherits: `EnabledMedBaySurvival`
- ConformingTo: `IsBuildingOnSite`

**`MedBayHitPointsHealing`** — Building providing hit points healing rate.
- Inherits: `Building`
- ConformingTo: `Matcher.All<HitPointsHealingRateComponent>`

**`EnabledMedBayHitPointsHealing`** — Enabled med bay (HP healing).
- Inherits: `MedBayHitPointsHealing`
- ConformingTo: `IsBuildingEnabled`

**`EnabledMedBayHitPointsHealingOnSite`** — Enabled med bay (HP healing) linked to a site.
- Inherits: `EnabledMedBayHitPointsHealing`
- ConformingTo: `IsBuildingOnSite`

**`MedBayStressHealing`** — Building providing stress healing rate.
- Inherits: `Building`
- ConformingTo: `Matcher.All<StressHealingRateComponent>`

**`EnabledMedBayStressHealing`** — Enabled med bay (stress healing).
- Inherits: `MedBayStressHealing`
- ConformingTo: `IsBuildingEnabled`

**`EnabledMedBayStressHealingOnSite`** — Enabled med bay (stress healing) linked to a site.
- Inherits: `EnabledMedBayStressHealing`
- ConformingTo: `IsBuildingOnSite`

#### Laboratory

**`Laboratory`** — Building that provides research points.
- Inherits: `Building`
- ConformingTo: `Matcher.All<ResearchPoints>`

**`EnabledLaboratory`** — Enabled laboratory.
- Inherits: `Laboratory`
- ConformingTo: `IsBuildingEnabled`

**`EnabledLaboratoryOnSite`** — Enabled laboratory linked to a site.
- Inherits: `EnabledLaboratory`
- ConformingTo: `IsBuildingOnSite`

#### Workshop

**`Workshop`** — Building that provides engineering points.
- Inherits: `Building`
- ConformingTo: `Matcher.All<EngineeringPoints>`

**`EnabledWorkshop`** — Enabled workshop.
- Inherits: `Workshop`
- ConformingTo: `IsBuildingEnabled`

**`EnabledWorkshopOnSite`** — Enabled workshop linked to a site.
- Inherits: `EnabledWorkshop`
- ConformingTo: `IsBuildingOnSite`

#### Storeroom

**`Storeroom`** — Building that provides storage capacity.
- Inherits: `Building`
- ConformingTo: `Matcher.All<Capacity>`

**`EnabledStoreroom`** — Enabled storeroom.
- Inherits: `Storeroom`
- ConformingTo: `IsBuildingEnabled`

**`EnabledStoreroomOnSite`** — Enabled storeroom linked to a site.
- Inherits: `EnabledStoreroom`
- ConformingTo: `IsBuildingOnSite`

#### Power

**`PowerProducerBuilding`** — Building that produces power.
- Inherits: `Building`
- ConformingTo: `PowerProducer`

**`EnabledPowerProducer`** — Enabled power-producing building.
- Inherits: `PowerProducerBuilding`
- ConformingTo: `IsBuildingEnabled`

**`EnabledPowerProducerOnSite`** — Enabled power producer linked to a site.
- Inherits: `EnabledPowerProducer`
- ConformingTo: `IsBuildingOnSite`

**`ConstructingPowerProducer`** — Power producer currently under construction.
- Inherits: `PowerProducerBuilding`
- ConformingTo: `IsBuildingConstructing`

**`ConstructingPowerProducerOnSite`** — Constructing power producer linked to a site.
- Inherits: `ConstructingPowerProducer`
- ConformingTo: `IsBuildingOnSite`

**`PowerConsumerBuilding`** — Building that consumes power.
- Inherits: `Building`
- ConformingTo: `PowerConsumer`

**`EnabledPowerConsumer`** — Enabled power-consuming building.
- Inherits: `PowerConsumerBuilding`
- ConformingTo: `IsBuildingEnabled`

**`EnabledPowerConsumerOnSite`** — Enabled power consumer linked to a site.
- Inherits: `EnabledPowerConsumer`
- ConformingTo: `IsBuildingOnSite`

**`ConstructingPowerConsumer`** — Power consumer currently under construction.
- Inherits: `PowerConsumerBuilding`
- ConformingTo: `IsBuildingConstructing`

**`ConstructingPowerConsumerOnSite`** — Constructing power consumer linked to a site.
- Inherits: `ConstructingPowerConsumer`
- ConformingTo: `IsBuildingOnSite`

#### Radar

**`Radar`** — Building providing radar radius and level.
- Inherits: `Building`
- ConformingTo: `Matcher.All<RadarRadiusComponent, RadarLevel>`

**`EnabledRadar`** — Enabled radar building.
- Inherits: `Radar`
- ConformingTo: `IsBuildingEnabled`

**`EnabledRadarOnSite`** — Enabled radar linked to a site.
- Inherits: `EnabledRadar`
- ConformingTo: `IsBuildingOnSite`

#### Living Quarters

**`LivingQuarters`** — Building providing personnel capacity.
- Inherits: `Building`
- ConformingTo: `Matcher.All<PersonnelCapacity>`

**`EnabledLivingQuarters`** — Enabled living quarters.
- Inherits: `LivingQuarters`
- ConformingTo: `IsBuildingEnabled`

**`EnabledLivingQuartersOnSite`** — Enabled living quarters linked to a site.
- Inherits: `EnabledLivingQuarters`
- ConformingTo: `IsBuildingOnSite`

#### Hangar

**`Hangar`** — Building with aircraft capacity.
- Inherits: `Building`
- ConformingTo: `Matcher.All<AircraftCapacityComponent>`

**`OccupiedHangar`** — Hangar with hangared aircraft.
- Inherits: `Hangar`
- ConformingTo: `Matcher.All<HangaredAircraftLink>`

**`EnabledHangar`** — Enabled hangar building.
- Inherits: `Hangar`
- ConformingTo: `IsBuildingEnabled`

**`EnabledHangarOnSite`** — Enabled hangar linked to a site.
- Inherits: `EnabledHangar`
- ConformingTo: `IsBuildingOnSite`

**`OccupiedEnabledHangar`** — Enabled hangar with linked aircraft.
- Inherits: `EnabledHangar`
- ConformingTo: `Matcher.All<HangaredAircraftLink>`

**`OccupiedEnabledHangarOnSite`** — Enabled, occupied hangar linked to a site.
- Inherits: `OccupiedEnabledHangar`
- ConformingTo: `IsBuildingOnSite`

**`EmptyEnabledHangar`** — Enabled hangar with no linked aircraft.
- Inherits: `EnabledHangar`
- None: `HangaredAircraftLink`

**`EmptyEnabledHangarOnSite`** — Enabled, empty hangar linked to a site.
- Inherits: `EmptyEnabledHangar`
- ConformingTo: `IsBuildingOnSite`

### BuildingPowerSlot

**`BuildingPowerSlotOwner`** — Entity with power slots, usually a building.
- ConformingTo: `Matcher.All<BuildingStateMachineComponent, PowerSlotsLink>`

**`BuildingPowerSlot`** — Slot on a building allowing increased power consumption for effects.
- ConformingTo: `Matcher.All<PowerSlotStateMachineComponent, NameComponent, DescriptionComponent, ModifiersComponent>.Any<PowerSlotStateMachineComponent, PowerSlotOwnerLink>.Any<PowerSlotStateMachineComponent, PrerequisitesComponent>`
- ConformingTo: `PowerConsumer` (optional), `CommonArchetypes.Modifying` (optional)

**`BuildingPowerSlotState`** — State of a power slot (prerequisites).
- ConformingTo: `Matcher.All<PrerequisitesComponent>`

**`IsBuildingPowerSlotEnabled`** — Power slot in the enabled state.
- ConformingTo: `Matcher.All<PowerSlotStateMachineComponent>`
- Filter: `PowerSlotStateMachineComponent` -> is in Enabled state

**`OwnedBuildingPowerSlot`** — Power slot linked to its owning building.
- Inherits: `BuildingPowerSlot`
- ConformingTo: `Matcher.All<PowerSlotOwnerLink>`

**`EnabledBuildingPowerSlot`** — Enabled power slot.
- Inherits: `BuildingPowerSlot`
- ConformingTo: `IsBuildingPowerSlotEnabled` (optional)

**`EnabledOwnedBuildingPowerSlot`** — Enabled power slot linked to owner.
- Inherits: `OwnedBuildingPowerSlot`
- ConformingTo: `IsBuildingPowerSlotEnabled` (optional)

**`EnabledBuildingPowerSlotOwner`** — Enabled building with power slots.
- Inherits: `BuildingPowerSlotOwner`
- ConformingTo: `IsBuildingEnabled` (optional)

### BuildingPersonnelSlot

**`WorkSite`** — Building with personnel slots.
- ConformingTo: `Matcher.All<BuildingStateMachineComponent, PersonnelSlotsLink>`

**`BuildingPersonnelSlot`** — Slot on a building allowing a personnel to be assigned.
- ConformingTo: `Matcher.All<PersonnelSlotStateMachineComponent, AssignmentEffectsComponent, NameComponent, DescriptionComponent>.Any<AssignmentEffectsComponent, WorkSiteLink>.Any<AssignmentEffectsComponent, StaffMemberLink>.Any<AssignmentEffectsComponent, BuildingPersonnelSlotPrerequisitesComponent, ColorComponent>`

**`BuildingPersonnelSlotState`** — State of a personnel slot (prerequisites, color).
- ConformingTo: `Matcher.All<BuildingPersonnelSlotPrerequisitesComponent, ColorComponent>`

**`AutoAssignable`** — Entity that can be auto-assigned to a personnel slot.
- ConformingTo: `Matcher.All<AutoAssignmentPriorityComponent>`

### Sort Category

**`SortCategory`** — A sort category used for organizing items/entities in the UI.
- ConformingTo: `Matcher.All<SortCategoryGroup, SortCategoryMetaComponent, NameComponent, PortraitComponent, TooltipReferenceComponent>`
- ConformingTo: `CommonArchetypes.Sortable` (optional)

**`CategorySortable`** — Entity sortable by sort categories.
- Inherits: `CommonArchetypes.Sortable`
- ConformingTo: `Matcher.All<SortCategoriesReferenceComponent>`

### Projects

**`Project`** — A research or engineering project with progress and prerequisites.
- ConformingTo: `Matcher.All<ProjectGroup, ProjectType, NameComponent, DescriptionComponent, ReadComponent, PortraitComponent, PrerequisitesComponent, ProjectStateMachineComponent, MaxStackSizeComponent, UnlockedStateMachineComponent, ProjectFinishedDateTimeComponent, ProgressPoints, ProjectMetaComponent>.Any<ProjectGroup, ProjectTasksLink>`
- ConformingTo: `CategorySortable` (optional)

**`ResearchProject`** — Project requiring research points.
- Inherits: `Project`
- Filter: `ProjectType` -> is Research

**`EngineeringProject`** — Project requiring engineering points.
- Inherits: `Project`
- Filter: `ProjectType` -> is Engineering

**`RegionalProject`** — Regional bonus project for recruiting/eliminating supporters.
- Inherits: `Project`
- ConformingTo: `Matcher.All<GeoRegionComponent>`
- Filter: `ProjectType` -> is Regional

**`ProjectTask`** — A task to research or construct a project (queued).
- ConformingTo: `Matcher.All<ProjectTaskGroup, ProjectStateMachineComponent, ProgressPoints, Quantity, ProjectLink, MaxStackSizeComponent>.Any<ProjectTaskGroup, ContainingProjectQueueComponent>`

**`ResearchProjectTask`** — Task linked to a research project.
- Inherits: `ProjectTask`
- Filter: `ProjectLink` -> linked project's type is Research

**`EngineeringProjectTask`** — Task linked to an engineering project.
- Inherits: `ProjectTask`
- Filter: `ProjectLink` -> linked project's type is Engineering

**`ProjectTaskInQueue`** — Project task currently in-progress in a queue.
- Inherits: `ProjectTask`
- ConformingTo: `Matcher.All<ContainingProjectQueueComponent>`
- Filter: `ProjectStateMachineComponent` -> is in InProgress state

**`ProjectCopiedToProjectTask`** — Components copied from project to task on queue addition.
- ConformingTo: `Matcher.All<ProgressPoints, ProjectStateMachineComponent, MaxStackSizeComponent, ProjectType>`

### Trading

**`Shop`** — Basic shop where the player can buy and sell items.
- ConformingTo: `XenonautsArchetypes.Inventory`, `Matcher.All<ShopGroup>`

**`Market`** — Shop with supply/demand buy and sell price tracking.
- Inherits: `Shop`
- ConformingTo: `Matcher.All<MarketGroup, MarketBuyPriceComponent, MarketSellPriceComponent>`

**`MainShop`** — The main shop singleton in the game.
- Inherits: `XenonautsArchetypes.Singleton`
- ConformingTo: `Market` (optional), `Matcher.All<MainShopTag>`

### Items

**`CheckBaseStoresCapacityRequest`** — Request to check base stores capacity.
- Inherits: `XenonautsArchetypes.Inventory`
- ConformingTo: `Matcher.All<CheckBaseStoresCapacityRequestComponent>`

**`Sellable`** — Entity with a sell price and quantity for selling.
- ConformingTo: `Matcher.All<NameComponent, Quantity, SellPriceComponent, SellPriceMinComponent, SellPriceMaxComponent, SellPriceTransactionDeltaComponent, SellPriceMarketUpdateDeltaComponent>`

**`Buyable`** — Entity with a buy price and quantity for purchasing.
- ConformingTo: `Matcher.All<NameComponent, Quantity, BuyPriceComponent, BuyPriceMinComponent, BuyPriceMaxComponent, BuyPriceTransactionDeltaComponent, BuyPriceMarketUpdateDeltaComponent>`

**`OccupiesStorageCapacity`** — Entity occupying storage capacity (weight + quantity).
- ConformingTo: `Matcher.All<Weight, Quantity>`

**`StrategyItemMeta`** — Entity with strategy item metadata.
- ConformingTo: `Matcher.All<StrategyItemMetaComponent>`

**`Items`** — A stack of items in strategy with pricing and storage.
- Inherits: `CommonArchetypes.Unique`
- ConformingTo: `Sellable` (optional), `Buyable` (optional), `CategorySortable` (optional), `StrategyItemMeta` (optional), `OccupiesStorageCapacity`
- ConformingTo: `Matcher.All<ItemsGroup, NameComponent>.Any<ItemsGroup, ItemsRecoveredEffectsComponent>.Any<ItemsGroup, InventorySlotAddEffectsComponent>.Any<ItemsGroup, InventorySlotRemoveEffectsComponent>.Any<ItemsGroup, InventorySlotAddPrerequisitesComponent>.Any<ItemsGroup, InventorySlotRemovePrerequisitesComponent>`

**`Firearm`** — Strategy item representing a weapon with default ammo.
- Inherits: `Items`
- ConformingTo: `Matcher.All<DefaultAmmoComponent>`

**`AircraftEquipment`** — Strategy item representing aircraft equipment.
- Inherits: `Items`
- ConformingTo: `Matcher.All<HardpointType, AircraftEquipmentMetaComponent, AircraftEquipmentIdentifierComponent>`

**`ItemsContainer`** — Item that contains other items (nested inventory).
- Inherits: `Items`
- ConformingTo: `XenonautsArchetypes.Inventory`

### Loadouts

**`ArmourLoadout`** — Loadout for armour with module slots.
- Inherits: `XenonautsArchetypes.Loadout`

**`FirearmLoadout`** — Loadout for firearms with ammo slots.
- Inherits: `XenonautsArchetypes.Loadout`

**`HumanoidCombatantLoadout`** — Slot inventory structure for humanoid combatants.
- Inherits: `XenonautsArchetypes.Loadout`

**`MechanicalCombatantLoadout`** — Slot inventory structure for mechanical combatants.
- Inherits: `XenonautsArchetypes.Loadout`

### Loadout Profiles

**`LoadoutProfile`** — Runtime representation of a saved loadout configuration.
- ConformingTo: `Matcher.All<LoadoutProfileGroup, NameComponent, PortraitComponent, ActiveComponent, PrerequisitesComponent, InventoryTemplateComponent>.Any<InventoryTemplateComponent, AssignedActorsLink>`

**`WithAssignedLoadoutProfile`** — Entity with a loadout profile assigned to it.
- ConformingTo: `Matcher.All<AssignedLoadoutProfileLink>`

**`LoadoutInventorySnapshot`** — Snapshot of an entity's loadout inventory template.
- ConformingTo: `Matcher.All<InventoryTemplateComponent>`

**`InventorySnapshotRequest`** — Request to snapshot an inventory to a template.
- Inherits: `XenonautsArchetypes.Inventory`
- ConformingTo: `Matcher.All<InventorySnapshotRequestComponent>`

**`DefaultLoadoutProfile`** — Entity defining the default loadout profile to use.
- ConformingTo: `Matcher.All<DefaultLoadoutProfileComponent>`

### Strike Teams

**`StrikeTeam`** — Strike team of equipment loadouts owned by combatants.
- Inherits: `XenonautsArchetypes.Inventory`
- ConformingTo: `Matcher.All<NameComponent, StrikeTeamIconComponent, StrikeTeamMetaComponent, StrikeTeamUIPrototypeComponent, StrikeTeamPrerequisitesComponent, ArmoryBackgroundSpriteComponent>`

**`StrikeTeamSlot`** — A slot within a strike team (name, index, hotkey).
- ConformingTo: `Matcher.All<NameComponent, IndexComponent, StrikeTeamHotKeyComponent>.Any<StrikeTeamHotKeyComponent, AssignedStrikeTeamMemberLink>`

**`StrikeTeamMember`** — Entity assigned to a strike team slot.
- ConformingTo: `Matcher.All<AssignedStrikeTeamSlotLink>`

**`HasPreferredStrikeTeamSlot`** — Entity with a preferred strike team slot assignment.
- ConformingTo: `Matcher.All<PreferredStrikeTeamSlotComponent>`

**`StrikeTeamCrewSlot`** — Custom crew slot for strike teams.
- Inherits: `XenonautsArchetypes.InventorySlotWithBoardAndSize`
- ConformingTo: `Matcher.All<StrikeTeamSlotPreferredPositionsComponent, StrikeTeamSlotExclusionPositionsComponent>`
- Filter: `InventorySlotTypeComponent` -> is Crew slot

### Requisitionable

**`Requisitionable`** — Entity that can be requisitioned (name, cost, unlock state).
- ConformingTo: `Matcher.All<NameComponent, Cash, UnlockedStateMachineComponent>`

### Actors

**`StrategyStats`** — Primary driving statistics for strategy characters.
- ConformingTo: `Matcher.All<CombatRating, ScientificRating, TechnicalRating>`

**`RequiresBirthday`** — Entity requiring a date of birth.
- ConformingTo: `Matcher.All<AgeComponent>`

**`SoldierBiography`** — Static biographical data about a soldier.
- ConformingTo: `Matcher.All<NameComponent, PortraitLayersComponent, CombatantMissionHistoryComponent, DateOfBirthComponent, Rank, NationalityComponent, FlagComponent, RegimentComponent>`

**`OccupiesPersonnelCapacity`** — Entity that occupies personnel capacity.
- ConformingTo: `Matcher.All<PersonnelCapacity>`

**`StrategyActor`** — Base archetype for combatants in the strategy screen.
- Inherits: `XenonautsArchetypes.SharedCombatantDefinition`
- ConformingTo: `CommonArchetypes.Unique` (optional), `XenonautsArchetypes.Inventory` (optional), `LoadoutInventorySnapshot` (optional), `DefaultLoadoutProfile` (optional), `BlockInjuryRecovery` (optional), `HasPreferredStrikeTeamSlot` (optional), `SoldierBiography` (optional), `StrategyStats` (optional), `Expense` (optional), `Requisitionable` (optional), `OccupiesPersonnelCapacity` (optional)
- ConformingTo: `Matcher.All<StrategyCombatantMetaComponent, DivisionTypeComponent, TrainingProgramComponent, EssentialComponent>.Any<NameComponent, AssignedPersonnelOwnerLink>`

**`StrategyHumanoidActor`** — Humanoid actor with assignment FSM and humanoid loadout.
- Inherits: `StrategyActor`
- ConformingTo: `Matcher.All<HumanActorAssignmentStateMachineComponent>`

**`StrategyTemporaryActor`** — Temporary combatant created for a GC mission, deleted after.
- Inherits: `Matcher.BaseOn(StrategyActor)`
- All: `TemporaryComponent`

**`StrategyMechanicalActor`** — Mechanical actor (vehicle) with sellable traits.
- Inherits: `StrategyActor`
- ConformingTo: `Sellable` (optional), `StrategyItemMeta` (optional), `OccupiesStorageCapacity`
- ConformingTo: `Matcher.All<MechanicalActorAssignmentStateMachineComponent>`

**`StrategyActorData`** — The actor as serialized in JSON (without runtime components).
- Inherits: `Matcher.BaseOn(StrategyActor).Without(CombatantRuntime).Without(Matcher.All<InventorySlotsLink>).Without(Matcher.All<InventoryTemplateComponent>)`

### Actor Pools

**`HiringPool`** — Pool of actors available for hiring.
- Inherits: `CommonArchetypes.Unique`
- ConformingTo: `ActorRequisition` (optional)
- ConformingTo: `Matcher.All<HiringPoolGroup, DivisionTypeComponent, NameComponent, ActiveComponent, HiringPoolCapacityComponent, HiringPoolMetaComponent, BackerListReferenceComponent>`

### Fuel

**`ManageFuel`** — Entity with a fuel reserve for geoscape movement.
- ConformingTo: `Matcher.All<FuelModeComponent, Fuel, FuelConsumptionRateComponent, FuelRefillRateComponent>`

**`CheckFuelReserves`** — Entity whose fuel should be checked for bingo/empty events.
- Inherits: `ManageFuel`
- ConformingTo: `OnGeoscape`, `Matcher.All<HomeBaseLink>`

### Repairable

**`Repairable`** — Entity that can be repaired (regenerates HP when grounded).
- ConformingTo: `Matcher.All<RepairableComponent, HitPoints, HitPointRegenerateComponent>`
- Filter: `RepairableComponent` -> is true; `HitPoints` -> not at maximum and not at minimum

### Replaceable

**`Replaceable`** — Entity that can be replaced when destroyed (with duration).
- ConformingTo: `Matcher.All<ReplaceableComponent, HitPoints, RushReplaceCostComponent, DurationComponent>`
- Filter: `ReplaceableComponent` -> is true; `HitPoints` -> is at minimum

### ReArm

**`Rearmament`** — Entity with inventory requiring rearmament.
- Inherits: `XenonautsArchetypes.Inventory`
- ConformingTo: `Matcher.All<RearmamentComponent>`
- Filter: `RearmamentComponent` -> is true

**`WeaponRearm`** — Weapon undergoing rearm with duration.
- ConformingTo: `Matcher.All<AirCombatAmmoComponent, WeaponRearmComponent, DurationComponent>`

### ReArmor

**`ReArmor`** — Entity with inventory requiring re-armoring.
- Inherits: `XenonautsArchetypes.Inventory`
- ConformingTo: `Matcher.All<ReArmorComponent, AirCombatArmorComponent>`
- Filter: `ReArmorComponent` -> is true

**`ArmorRepair`** — Armor undergoing repair with duration.
- ConformingTo: `Matcher.All<ArmorRepairComponent, DurationComponent>`

### Squadron

**`Squadron`** — A squadron of aircraft.
- ConformingTo: `Matcher.All<SquadronMembersLink>`

**`SquadronDefinition`** — Serialized squadron definition (members in TRC).
- Inherits: `Matcher.BaseOn(Squadron).Without(Matcher.All<SquadronMembersLink>)`
- All: `TemplateRelationshipsComponent`

**`SquadronMember`** — A member of an aircraft squadron.
- ConformingTo: `Matcher.All<SquadronLink>`

**`SquadronLeader`** — The leader of an aircraft squadron.
- Inherits: `SquadronMember`
- ConformingTo: `Matcher.All<SquadronLeaderComponent>`

### Players

**`MainPlayerProperties`** — Properties of the main player (survival chance).
- ConformingTo: `Matcher.All<SurvivalChanceComponent>`

**`MainPlayerResources`** — Main player's resource counters (cash, operation points).
- ConformingTo: `Matcher.All<Cash, OperationPoints>`

**`MainPlayerKnowledge`** — Information the main player knows (alien crews).
- ConformingTo: `Matcher.All<KnownAlienCrewComponent>`

**`UsedCallSignTracking`** — Tracks callsigns that have been used.
- ConformingTo: `Matcher.All<UsedCallsignsComponent>`

**`StrategyPlayer`** — A player in the strategy layer.
- Inherits: `XenonautsArchetypes.Singleton`
- ConformingTo: `XenonautsArchetypes.PlayerXenoBase` (optional)

**`MainPlayer`** — The main player controlled by the user.
- Inherits: `StrategyPlayer`
- ConformingTo: `XenonautsArchetypes.Objectives` (optional), `BlockInjuryRecovery` (optional), `MainPlayerProperties` (optional), `MainPlayerResources` (optional), `AlienThreatAccumulator` (optional), `MainPlayerKnowledge` (optional), `FundingReportStorage` (optional), `GlobalTrainingProductionRate` (optional), `UsedCallSignTracking` (optional), `HasAbilityDefinitions` (optional)
- ConformingTo: `Matcher.All<MainPlayerTag>.Any<MainPlayerTag, ProjectQueuesLink>.Any<StrategyAbilityDefinitionsComponent, AbilitiesComponent>`

### Campaign

**`StrategyCampaign`** — Strategy layer campaign with requisitions.
- Inherits: `XenonautsArchetypes.Campaign`
- ConformingTo: `GeoBaseRequisition` (optional), `ItemRequisition` (optional), `AircraftRequisition` (optional)
- ConformingTo: `Matcher.All<NoActiveResearchWarningComponent>`

### Serialization Tasks

**`PostDeSerializationTask`** — Task to execute after deserialization completes.
- ConformingTo: `Matcher.All<PostDeSerializationTasksComponent>`

### Timeline

**`Timeline`** — Timeline of effects guarded by prerequisites, evaluated each clock step.
- Inherits: `CommonArchetypes.Unique`
- ConformingTo: `Matcher.All<NameComponent, ActiveComponent, TimelineComponent, TimelineMetaComponent, TimelineCounterComponent>`

### Regional Supporter

**`RegionalSupporter`** — Regional supporter with state, type, and scheduling.
- Inherits: `Timeline`
- ConformingTo: `GeoscapeScheduler` (optional)
- ConformingTo: `Matcher.All<NameComponent, DescriptionComponent, KeyedSpriteComponent, KeyedTextComponent, SupporterRegionLink, SupporterMetaComponent, SupporterStateMachineComponent, SupporterType>`

**`FundingRegionalSupporter`** — Regional supporter that provides funding income.
- Inherits: `RegionalSupporter`
- ConformingTo: `Income` (optional)

### Global Variables

**`AlienInvasion`** — Entity managing the overall alien invasion state.
- Inherits: `XenonautsArchetypes.Singleton`
- ConformingTo: `Matcher.All<AlienInvasionTag, MissionSpawnCategoryBookkeepingComponent>`

### Doomsday Counter

**`DoomsdayCounter`** — Global variable tracking the doomsday counter.
- Inherits: `XenonautsArchetypes.GlobalVariable`
- ConformingTo: `Matcher.All<DoomsdayCounter>`

### Construction

**`UnderConstruction`** — Entity currently under construction (linked to constructor).
- ConformingTo: `Matcher.All<ConstructorLink>`

**`Constructor`** — Entity that is constructing something.
- ConformingTo: `Matcher.All<ConstructingLink>`

---

## StrategyAircraftArchetypes

**File:** `Code/Screens/Strategy/Factories/StrategyAircraftArchetypes.cs`

### (Ungrouped)

**`AircraftCrashContext`** — Context data for crash site mission generation.
- ConformingTo: `Matcher.All<CrashSiteMissionDefinitionComponent>`

**`AircraftWreckageContext`** — Context data for wreckage site mission generation.
- ConformingTo: `Matcher.All<WreckageSiteMissionDefinitionComponent>`

**`AircraftLandContext`** — Context data for land site mission generation.
- ConformingTo: `Matcher.All<LandSiteMissionDefinitionComponent>`

**`StrategyLogicalAircraft`** — Logical aircraft entity on the geoscape (name, state, stance).
- ConformingTo: `Matcher.All<AircraftGroup, NameComponent, PositionComponent, AircraftStateMachineComponent, AirCombatStanceComponent, RulesOfEngagementComponent, AircraftMeta>`

**`AircraftSquadron`** — A squadron of aircraft on the geoscape.
- Inherits: `CommonArchetypes.Unique`
- ConformingTo: `StrategyLogicalAircraft`, `StrategyArchetypes.OnGeoscapeVisually`, `Matcher.All<OnGeoscapeGroup>`, `StrategyArchetypes.CanNavigate`, `StrategyArchetypes.Squadron`
- Any: `OnGeoscapeGroup`, `AllowedFormationsComponent`

**`XenonautSquadron`** — Xenonaut player squadron with detection capabilities.
- Inherits: `AircraftSquadron`
- ConformingTo: `Matcher.All<KeyedCounterComponent>`, `StrategyArchetypes.Detector`

**`XenonautSquadronDefinition`** — Serialized definition of a Xenonaut squadron.
- ConformingTo: `Matcher.BaseOn(XenonautSquadron).Without(Matcher.All<SquadronMembersLink>).All<TemplateRelationshipsComponent>`

**`AlienSquadron`** — Alien squadron with radar callsign and detection state.
- Inherits: `AircraftSquadron`
- ConformingTo: `StrategyArchetypes.KeyedCounterFormattedName`, `StrategyArchetypes.Detectable`

**`AlienSquadronDefinition`** — Serialized definition of an alien squadron.
- ConformingTo: `Matcher.BaseOn(AlienSquadron).Without(Matcher.All<SquadronMembersLink>).All<TemplateRelationshipsComponent>`

**`StrategyAircraft`** — An aircraft in the strategy layer with inventory and navigation.
- Inherits: `CommonArchetypes.Unique`
- ConformingTo: `StrategyArchetypes.KeyedCounterFormattedName`, `XenonautsArchetypes.Inventory`, `StrategyLogicalAircraft`, `StrategyArchetypes.OnGeoscape`, `StrategyArchetypes.CanNavigate`, `StrategyArchetypes.Repairable` (optional), `StrategyArchetypes.ReArmor` (optional), `AircraftCrashContext` (optional), `AircraftWreckageContext` (optional), `AircraftLandContext` (optional)
- ConformingTo: `Matcher.All<PortraitComponent, CombatantMissionHistoryComponent, HistoryComponent, DisbandAircraftAudioComponent, LaunchAircraftAudioComponent, BuildingSpriteComponent>`

**`XenonautAircraft`** — Xenonaut aircraft (e.g. MiG in a hangar) with fuel and expenses.
- Inherits: `StrategyAircraft`
- ConformingTo: `StrategyArchetypes.StrikeTeam` (optional), `StrategyArchetypes.Detector` (optional), `StrategyArchetypes.Expense` (optional), `StrategyArchetypes.ManageFuel` (optional), `StrategyArchetypes.Replaceable` (optional), `StrategyArchetypes.Rearmament` (optional), `StrategyArchetypes.Requisitionable` (optional), `StrategyArchetypes.Buyable` (optional), `StrategyArchetypes.Sellable` (optional)
- ConformingTo: `Matcher.All<XenonautAircraftType, DropshipIdentifier, AircraftCapacityComponent, ArmoryBackgroundSpriteComponent>`
- Any: `AircraftGroup`, `HomeBaseLink`, `HangarLink`

**`HangaredXenonautAircraft`** — Xenonaut interceptor based at a hangar.
- Inherits: `XenonautAircraft`
- ConformingTo: `Matcher.All<HangarLink>`

**`AlienAircraft`** — Alien aircraft (UFO) with type and behaviour FSM.
- Inherits: `StrategyAircraft`
- ConformingTo: `Matcher.All<GeoscapeIconIdentifier, ACMapReferenceComponent>`, `Matcher.All<UFOType, UFOBehaviourStateMachineComponent>`

**`Waypoint`** — A navigable waypoint position on the geoscape.
- Inherits: `CommonArchetypes.Unique`
- ConformingTo: `StrategyArchetypes.OnGeoscapeVisually`, `Matcher.All<WaypointGroup, NameComponent>`

**`GenerateAircraftPilot`** — Trigger to generate a pilot for a Xenonaut aircraft.
- All: `XenonautAircraftType`
- None: `CallsignComponent`

### Loadouts

**`XenonautAircraftLoadout`** — Documentational: all possible slots on a Xenonaut aircraft.
- Inherits: `XenonautsArchetypes.Loadout`

**`AlienAircraftLoadout`** — Documentational: all possible slots on an alien aircraft.
- Inherits: `XenonautsArchetypes.Loadout`

---

## GroundCombatArchetypes

**File:** `Code/Screens/GroundCombat/Factories/GroundCombatArchetypes.cs`

### (Ungrouped)

**`Render`** — Entity with a transformation and prototype for rendering.
- All: `Transformation`, `PrototypeComponent`

**`IsAnimated`** — Entity with an animation component.
- All: `AnimatedComponent`

**`Camera`** — GC camera with angle, distance, and field of view defaults.
- All: `Transformation`, `PrototypeComponent`, `CameraGroup`, `CameraComponent`

**`NotAdHocCamera`** — Camera that is not dynamically created (no DynamicGroup).
- Inherits: `Camera`
- None: `DynamicGroupComponent`

**`ActiveCamera`** — The currently active camera in ground combat.
- Inherits: `Camera`
- ConformingTo: `Matcher.All<ActiveCameraTag>`

**`GlobalFieldOfLight`** — Global entity holding light values for the entire map.
- Inherits: `XenonautsArchetypes.Singleton`
- ConformingTo: `Matcher.All<FieldOfLightComponent, GlobalFieldOfLightTag>`

### Logic

**`HasSpawned`** — Unit that has been spawned through GC initialization.
- All: `OriginalSpawnPointComponent`, `PatrolHistoryComponent`

**`CanSpawnReinforcements`** — Entity responsible for spawning extra combatants.
- All: `ReinforcementsComponent`

**`OverwatchWeapon`** — Weapon participating in overwatch reaction fire.
- ConformingTo: `Matcher.All<WeaponsGroup, OverwatchReactionComponent, AbilitiesComponent>`

**`CanParticipateInSight`** — Entity that can participate in LOS/FOV logic.
- All: `VisionAngle`, `VisionRange`, `AddressComponent`, `DirectionComponent`, `FootprintComponent`
- Any: `VisionAngle`, `VisibleCombatantsComponent`, `VisibleCombatantsAccumulatorComponent`, `FieldOfViewComponent`

**`ParticipatesInInverseHide`** — Entity participating in inverse hide (e.g. UFO silhouette).
- All: `InverseHideComponent`

**`IsTargetable`** — Anything objectively targetable for a shot.
- ConformingTo: `Matcher.All<AddressComponent, HitPoints>`

**`IsSelected`** — The currently selected combatant by the local player.
- All: `SelectedCombatant`

**`RequiresAmmo`** — Entity that uses ammo (reload cost and compatible ammo).
- All: `ReloadCostComponent`, `CompatibleAmmoComponent`
- Any: `CompatibleAmmoComponent`, `LoadedAmmoLink`

#### Recoverable

**`HasRecoveryLootTable`** — Entity providing loot at the end of a mission.
- All: `RecoveredItemsComponent`

**`IsEmptyForRecovery`** — Entity with an empty recovery loot table.
- ConformingTo: `HasRecoveryLootTable`
- Filter: entity -> `RecoveredItemsComponent` count equals 0

#### Damage

**`DamageableModel`** — Components for taking damage (HP, resistances, damage state).
- All: `HitPoints`, `ResistancesComponent`, `DamageStateComponent`

**`DamageableSpeciesModel`** — Damageable model with species-specific damage modifiers.
- Inherits: `DamageableModel`
- ConformingTo: `Matcher.All<SpeciesDamageModifierComponent>`

**`DamagingModel`** — Components for dealing damage (type, suppression, penetration).
- All: `DamageTypeComponent`, `Damage`, `DamageModifier`, `Suppression`, `SuppressionModifierComponent`, `StunDamage`, `StunDamageModifier`, `ArmourPenetration`, `ArmourDestruction`

**`AccuracyModel`** — Components affecting hit accuracy (melee defence, stopping).
- All: `MeleeDefence`, `StoppingChanceComponent`, `AccuracyReductionComponent`

**`IsDestroyed`** — State: entity is marked as destroyed.
- All: `DamageStateComponent`
- Filter: `DamageStateComponent` -> is in DESTROYED state

**`IsDamaged`** — State: entity is marked as damaged.
- All: `DamageStateComponent`
- Filter: `DamageStateComponent` -> is in DAMAGED state

**`IsUndamaged`** — State: entity is marked as undamaged.
- All: `DamageStateComponent`
- Filter: `DamageStateComponent` -> is in UNDAMAGED state

### MapEntities

**`BoardPresenceIsolated`** — Board presence without material/resistance (temporary archetype).
- Inherits: `CommonArchetypes.Layered`
- ConformingTo: `Matcher.All<FootprintProfileComponent, OnBoardGroup, SlotSnapComponent>`

**`BoardPresence`** — Full board presence with material and resistances.
- Inherits: `BoardPresenceIsolated`
- ConformingTo: `CommonArchetypes.IsOnBoard`, `Matcher.All<MaterialIdentifierComponent, ResistancesComponent>`

**`MissionTargetInteractible`** — Interactive mission target entity (e.g. abduction mission).
- Inherits: `BoardPresence`
- ConformingTo: `Matcher.All<InteractivesGroup, MissionTargetGroup, InteractiveStateComponent, SwitcherComponent>`

**`EnvironmentEffect`** — Entity with triggers and effects responding to those triggers.
- All: `GameLogicComponent`, `EnvironmentEffectComponent`, `EnvironmentEffectStateComponent`
- Filter: `GameLogicComponent` -> IsEnvironmentEffect is true

**`PrioritizedEnvironmentEffect`** — Environment effect with priority for slot exclusivity.
- Inherits: `EnvironmentEffect`
- ConformingTo: `Matcher.All<PriorityComponent>`

**`Teleporter`** — Object that teleports actors to connected teleporters.
- Inherits: `BoardPresence`
- ConformingTo: `Matcher.All<TeleporterCodeComponent, PathingComponent>.Any<TeleporterCodeComponent, DynamicGroupComponent>`

**`CoverProp`** — A prop providing cover (half or full).
- Inherits: `BoardPresence`
- ConformingTo: `Matcher.BaseOn(Render).All<SightComponent, CoverComponent, StoppingChanceComponent, LayerComponent, PathingComponent, TaxonomyComponent, HitPoints>`
- Filter: `TaxonomyComponent` -> is a COVER

**`HalfCoverProp`** — Prop providing half cover.
- Inherits: `CoverProp`
- Filter: `TaxonomyComponent` -> is a HALF_COVER

**`FullCoverProp`** — Prop providing full cover.
- Inherits: `CoverProp`
- Filter: `TaxonomyComponent` -> is a FULL_COVER

**`VerticalHalfCoverProp`** — Edge-snapped vertical half cover prop.
- Inherits: `HalfCoverProp`
- Filter: `TaxonomyComponent` -> is a VERTICAL_HALF_COVER

**`GlobalLight`** — Global lighting entity with skybox and color settings.
- Inherits: `BoardPresenceIsolated`
- ConformingTo: `Matcher.BaseOn(Render).All<GlobalLightTag, LayerComponent, TaxonomyComponent, ReflectionSourceCubeMapComponent, GroundColorComponent, EquatorColorComponent, SkyColorComponent, SkyboxComponent>`

**`NotAdHocGlobalLight`** — Non-dynamic global light (not created at runtime).
- Inherits: `GlobalLight`
- None: `DynamicGroupComponent`

### Floors

**`Floor`** — A walkable floor tile.
- Inherits: `BoardPresence`
- ConformingTo: `Matcher.BaseOn(Render).All<LayerComponent, PathingComponent, TaxonomyComponent, HitPoints>`
- Filter: `TaxonomyComponent` -> is a FLOOR

### Corners & Pillars

**`Corner`** — An impassable corner piece.
- Inherits: `BoardPresence`
- ConformingTo: `Matcher.BaseOn(Render).All<PathingComponent, TaxonomyComponent, HitPoints>`
- Filter: `TaxonomyComponent` -> is a CORNER

**`Pillar`** — An impassable structural pillar.
- Inherits: `BoardPresence`
- ConformingTo: `Matcher.BaseOn(Render).All<PathingComponent, TaxonomyComponent, HitPoints>`
- Filter: `TaxonomyComponent` -> is a PILLAR

### Dividers

**`Divider`** — Base divider (wall-type) with full cover and opaque sight.
- Inherits: `BoardPresence`
- ConformingTo: `Matcher.BaseOn(Render).All<SightComponent, CoverComponent, StoppingChanceComponent, LayerComponent, PathingComponent, TaxonomyComponent, HitPoints>`
- Filter: `TaxonomyComponent` -> is a BUILDING

**`Window`** — Vaultable window divider with half cover.
- Inherits: `Divider`
- Filter: `TaxonomyComponent` -> is a WINDOW

**`Wall`** — A standard wall divider.
- Inherits: `Divider`
- Filter: `TaxonomyComponent` -> is a WALL

**`DiagonalWall`** — Diagonal wall snapped to centre.
- Inherits: `Wall`
- Filter: `TaxonomyComponent` -> is a DIAGONAL_WALL

**`DoorFrame`** — Door frame with no cover, no pathing, and no sight blocking.
- Inherits: `Divider`
- Filter: `TaxonomyComponent` -> is a DOOR_FRAME

**`LeftDoorFrame`** — Left side of a door frame.
- Inherits: `DoorFrame`
- Filter: `TaxonomyComponent` -> is a LEFT_DOOR_FRAME

**`RightDoorFrame`** — Right side of a door frame.
- Inherits: `DoorFrame`
- Filter: `TaxonomyComponent` -> is a RIGHT_DOOR_FRAME

**`MidDoorFrame`** — Middle section of a door frame.
- Inherits: `DoorFrame`
- Filter: `TaxonomyComponent` -> is a MID_DOOR_FRAME

**`Door`** — An interactable door (open/closed switcher).
- Inherits: `Divider`
- ConformingTo: `Matcher.All<SwitcherComponent>`
- Filter: `TaxonomyComponent` -> is a DOOR

### FreeWalls

**`HalfFreeWall`** — Vaultable free-standing half wall with half cover.
- Inherits: `Divider`
- Filter: `TaxonomyComponent` -> is a HALF_FREE_WALL

**`FullFreeWall`** — Full free-standing wall with full stopping chance.
- Inherits: `Divider`
- Filter: `TaxonomyComponent` -> is a FULL_FREE_WALL

### Cliffs

**`Cliff`** — Base cliff terrain divider.
- Inherits: `Divider`
- Filter: `TaxonomyComponent` -> is a CLIFF

**`CliffShort`** — Short vaultable cliff with half cover.
- Inherits: `Cliff`

**`CliffMedium`** — Medium cliff with full cover.
- Inherits: `Cliff`

**`CliffTall`** — Tall cliff (full default divider properties).
- Inherits: `Cliff`

### Players

**`Player`** — A ground combat player with fog of war and AI support.
- Inherits: `XenonautsArchetypes.PlayerXenoBase`
- ConformingTo: `Matcher.All<FogOfWarVisibleComponent, EnemyToBeSkippedComponent>.Any<LocalPlayersGroup, AIComponent>.Any<PlayersGroup, ControllingLink, TurnOwnerPlayerTag>.Any<PlayersGroup, VisibleCombatantsAccumulatorComponent, VisibleCombatantsComponent, FieldOfViewComponent, FieldOfViewAccumulatorComponent, FogOfWarComponent>`

**`IsAIControlledPlayer`** — Player controlled by AI.
- All: `AIComponent`

### Destruction

**`PropShouldDestroyOnImpact`** — Non-combatant prop with chance to destroy on projectile impact.
- All: `ChanceToDestroyOnImpactComponent`, `HitPoints`
- None: `CombatantsGroup`

**`CombatantShouldDestroyOnImpact`** — Combatant with chance to destroy on projectile impact.
- All: `ChanceToDestroyOnImpactComponent`, `HitPoints`, `CombatantsGroup`

**`WillSetupDamageSync`** — Entity needing damage sync setup (strategy component).
- All: `DamageSyncStrategyComponent`, `DamageSyncCreationStrategyComponent`
- None: `DamageSyncParentLink`

### Suppression

**`NeedsSuppression`** — Combatant needing suppression component setup.
- All: `Bravery`, `GCCombatantMetaComponent`
- None: `Suppression`

**`SuppressibleAssetTrait`** — Entity with suppression and bravery (asset definition).
- ConformingTo: `Matcher.All<Suppression, Bravery>`

**`SuppressibleTrait`** — Entity with suppression, bravery, and life status.
- ConformingTo: `Matcher.All<Suppression, Bravery, LifeStatusComponent>`

**`IsSuppressedTrait`** — Entity currently in the suppressed state.
- ConformingTo: `Matcher.All<SuppressedGroup>`

### Morale

**`NeedsMorale`** — Combatant needing morale component setup.
- ConformingTo: `Matcher.All<Bravery>`

**`MoraleTrait`** — Entity with morale, morale delta target, and cause.
- ConformingTo: `Matcher.All<Morale, MoraleDeltaTargetComponent, MoraleDeltaCauseComponent>`

### Stress

**`StressTrait`** — Entity with stress, stress delta target, and cause.
- ConformingTo: `Matcher.All<Stress, StressDeltaTargetComponent, StressDeltaCauseComponent>`

### InventoryDescription

**`RoleLoadoutTrait`** — Describes a combatant's role as used in strategy loadouts.
- ConformingTo: `Matcher.All<BodyIdentifierComponent>`
- Any: `BodyIdentifierComponent`, `RoleNameComponent`

### Actors

**`Actor`** — Animatable entity on the board (not necessarily in combat).
- Inherits: `BoardPresence`
- ConformingTo: `Matcher.All<AnimatorComponent, HitPoints, LayerComponent, PathingComponent>`

**`Combatant`** — Team-based combat participant with full stats and equipment.
- Inherits: `Actor`
- ConformingTo: `XenonautsArchetypes.SharedCombatantDefinition`, `HasSpawned` (optional), `MoraleTrait` (optional), `StressTrait` (optional), `SuppressibleAssetTrait` (optional), `RoleLoadoutTrait`
- ConformingTo: `Matcher.All<GCCombatantMetaComponent, PortraitComponent, CombatantsGroup, EnemyToBeSkippedComponent>.Any<CombatantsGroup, VisibleCombatantsComponent, VisibleCombatantsAccumulatorComponent>.Any<CombatantsGroup, ControllerLink, OwnerLink, ReservedActionComponent>.Any<CombatantsGroup, LifeStatusComponent>.Any<CombatantsGroup, StoppingChanceComponent, MeleeDefence>`

**`CombantantConscious`** — State: combatant is conscious.
- Inherits: `Combatant`
- Filter: entity -> `LifeStatusComponent` is conscious

**`CombatantData`** — Serialized format of a combatant (without runtime components).
- Inherits: `Matcher.BaseOn(Combatant).Without(CombatantRuntime)`

**`IsAICombatant`** — Combatant controlled by an AI player.
- Inherits: `Combatant`
- Filter: entity -> `IsAIControlledPlayer` accepts the entity's `ControllerLink` target

**`Alien`** — Alien combatant.
- Inherits: `Combatant`

**`Human`** — Human combatant with human species default.
- Inherits: `Combatant`

**`Civilian`** — Human civilian combatant.
- Inherits: `Human`

**`Xenonaut`** — Human Xenonaut soldier combatant.
- Inherits: `Human`

### ItemContainers

**`ItemContainerSlot`** — Slot added to ground item containers.
- Inherits: `XenonautsArchetypes.InventorySlotWithBoard`
- ConformingTo: `Matcher.All<NameComponent>`

**`ItemContainer`** — Container for items dropped on the floor.
- Inherits: `XenonautsArchetypes.Inventory`
- ConformingTo: `Matcher.All<NameComponent, Transformation, LayerComponent>.Any<NameComponent, OnBoardGroup>`
- Filter: `LayerComponent` -> has Container layer

**`PlacedItemContainer`** — Item container placed on the board.
- Inherits: `ItemContainer`
- ConformingTo: `Matcher.All<OnBoardGroup>`

### Items

**`Item`** — Base item in ground combat with abilities, inventory, and audio.
- ConformingTo: `Matcher.All<NameComponent, PickupItemAudioComponent, DropItemAudioComponent, HandsComponent, GCAbilityDefinitionsComponent, PortraitComponent, InventorySlotTypeComponent, ItemSetSlotsComponent, Weight, SizeComponent, GCItemMetaComponent, OverwatchReactionComponent, InventoryMovementStrategyComponent, ItemsGroup, TaxonomyComponent>.Any<AbilitiesComponent, GCAbilityDefinitionsComponent, SelectedAbilityComponent>.Any<InventorySlotTypeComponent, MainHolderLink, OffHandLink, CarrierLink>`

**`VisualItem`** — Item that requires animation when used.
- Inherits: `Item`
- ConformingTo: `Matcher.All<ItemAnimationSetIdentifierComponent>`

**`Armour`** — Wearable armour item with HP, armor ID, and module slots.
- Inherits: `Item`
- ConformingTo: `XenonautsArchetypes.Inventory`, `Matcher.All<HitPoints, ArmourGroup, ArmorIdentifierComponent, MaterialIdentifierComponent>`

**`Attachment`** — Item providing modifiers when slotted on another item.
- Inherits: `Item`
- ConformingTo: `Matcher.All<AttachmentGroup, ModifiersComponent>`

**`Module`** — Armour-specific attachment module.
- Inherits: `Attachment`
- ConformingTo: `Matcher.All<GCModuleMetaComponent, ModuleIdentifierComponent>`

**`ModuleProvidesPortraitLayers`** — Module that provides portrait layers to the combatant.
- Inherits: `Module`
- ConformingTo: `Matcher.All<PortraitLayersComponent>`

**`ModuleAltersArmorVisual`** — Module that alters the armor's paperdoll and prefab.
- Inherits: `Module`

**`Ammo`** — Ammunition with damage, penetration, and velocity stats.
- Inherits: `Item`
- ConformingTo: `Matcher.All<ArmourPenetration, DamageModifier, DamageTypeComponent, DamageVectorComponent, StunDamageModifier, SuppressionModifierComponent, ArmourDestructionModifier, Accuracy, Shots, AmmoStandard, AmmoVelocityComponent, AmmoGroup, AmmoIdentifierComponent>`

**`Weapon`** — Base weapon with damage, accuracy, and range stats.
- Inherits: `Item`
- ConformingTo: `Matcher.All<NameComponent, WeaponTypeComponent, Damage, SuppressionDamage, Accuracy, Reflexes, ReloadCostComponent, WeaponsGroup, DisableReactionFireComponent, ShortRange, ShortRangeBonus, LongRange, LongRangeBonus, ReactionModifier, ArmourPenetration, ArmourDestruction, WeaponIdentifierComponent, ItemAnimationSetIdentifierComponent>`

**`Firearm`** — Firearm with projectile, reload, and ammo compatibility.
- Inherits: `Weapon`
- ConformingTo: `Matcher.All<FirearmProfileComponent, Pellets, ReloadCostComponent, ProjectileSpeedComponent, FireSoundsComponent, PrototypeComponent, CompatibleAmmoComponent>.Any<PortraitComponent, SilhouetteComponent>.Any<WeaponsGroup, MainHolderLink, LoadedAmmoLink, QueuedShotsComponent>`

**`Grenade`** — Grenade weapon with explosion damage vector.
- Inherits: `Weapon`
- ConformingTo: `Matcher.All<DamageVectorComponent>`

**`Projectile`** — A fired projectile entity with source and definition.
- Inherits: `Render`
- ConformingTo: `Matcher.All<ProjectileAuthorLink, ProjectilesGroup, SourceAbilityComponent, FirearmDefinitionComponent>`

### Tilesets

**`FreeWallTileset`** — Tileset defining walls and pillars for free wall placement.
- ConformingTo: `Matcher.All<TilesetWallsComponent, TilesetPillarsComponent, PillarRepeatFrequencyComponent, PlacePillarsOnCornersComponent, TaxonomyComponent>`
- Filter: `TaxonomyComponent` -> is a FREE_WALL_TILESET

### Debug

**`VisualizationTile`** — Debug visualization tile for the board.
- Inherits: `Render`
- ConformingTo: `Matcher.All<VisualizationTilesGroup>`

### Regions

**`Spawn`** — Everything required to spawn something in GC.
- ConformingTo: `CommonArchetypes.ManageAddress`
- ConformingTo: `Matcher.All<SpawnPointsGroup, SpawnPointComponent, FootprintProfileComponent>.Any<SpawnPointsGroup, PriorityComponent>`

**`PatrolNode`** — AI patrol path node with move chance and restrictions.
- Inherits: `Spawn`
- ConformingTo: `Matcher.All<AddressComponent, MoveNodeComponent, PatrolMoveChanceComponent, PatrolRouteRestrictionComponent>`

**`SpawnRegion`** — Spawn section in the form of a region.
- Inherits: `CommonArchetypes.Region`
- ConformingTo: `Spawn`, `Matcher.All<NameComponent, ColorComponent>`
- Filter: `TaxonomyComponent` -> is a REGION_SPAWN

**`AlienSpawnPoint`** — Spawn point compatible with the alien player.
- ConformingTo: `Matcher.All<SpawnPointComponent>`
- Filter: `SpawnPointComponent` -> is compatible with "Alien"

**`XenonautSpawnPoint`** — Spawn point compatible with the Xenonaut player.
- ConformingTo: `Matcher.All<SpawnPointComponent>`
- Filter: `SpawnPointComponent` -> is compatible with "Xenonaut"

### Mission

**`MissionTargetDestructible`** — Destructible mission target (e.g. wave defense).
- Inherits: `DamageableSpeciesModel`
- ConformingTo: `Matcher.All<MissionTargetGroup>`

**`MissionTargetCaptureable`** — Capturable mission target.
- Inherits: `DamageableSpeciesModel`
- ConformingTo: `Matcher.All<MissionTargetGroup>`

**`MissionObjectives`** — Master objectives deciding if ground combat is finished.
- All: `MissionTag`, `MissionReportsComponent`, `ObjectivesComponent`, `ReinforcementsComponent`

**`GCTurnBookkeeping`** — Components tracking rounds and turns.
- All: `Rounds`, `PlayersQueueComponent`

**`GCMapBookkeeping`** — Information about the current map, biome, and rules.
- All: `Biome`, `CurrentMapComponent`, `GCStateConfigurationComponent`

**`GCMissionToStrategy`** — Information needed to return from GC to strategy.
- All: `SerializedWorldComponent`, `GuidComponent`

**`GCGlobalInventoryRecover`** — Inventory hosting interactive items for global storage recovery.
- All: `InventorySlotsLink`, `MissionTag`

**`GCMission`** — The current active ground combat mission singleton.
- Inherits: `XenonautsArchetypes.Singleton`
- ConformingTo: `MissionObjectives`, `GCTurnBookkeeping`, `GCMapBookkeeping`, `XenonautsArchetypes.MissionCopiedToGroundCombat`, `GCMissionToStrategy`, `GCGlobalInventoryRecover`
- Any: `MissionTag`, `GameLockTag`

### Campaign

**`GroundCombatCampaign`** — Ground combat campaign instance.
- Inherits: `XenonautsArchetypes.Campaign`

---

## AirCombatArchetypes

**File:** `Code/Screens/AirCombat/Factories/AirCombatArchetypes.cs`

### Traits

**`GenerateAbilities`** — Entity with ability definitions needing ability generation.
- All: `ACAbilityDefinitionsComponent`
- None: `AbilitiesComponent`

**`AIControlled`** — Entity controlled by AI in air combat.
- ConformingTo: `Matcher.All<AirCombatAIStrategyComponent>`

**`Collidable`** — Entity with collision flags and matrix for air combat.
- All: `AirCombatCollisionFlags`, `AirCombatCollisionMatrixComponent`

**`CollidableRuntime`** — Collidable entity with an initialized GameObject.
- Inherits: `Collidable`
- ConformingTo: `Matcher.All<GameObjectComponent>`

**`CanDamage`** — Entity that can apply damage in air combat.
- ConformingTo: `Matcher.All<AirCombatWeaponDamageComponent, ArmourPenetration, ArmourDestruction>`

**`Damageable`** — Entity that can take damage in air combat (HP, armor, shields).
- ConformingTo: `Matcher.All<AirCombatDamageableLifecycleStateComponent, AirCombatDamageHistoryComponent, HitPoints, AirCombatArmorComponent, AirCombatArmorReductionComponent, ArmourPenetrationReduction, AirCombatShieldsComponent, AirCombatShieldsRegenerationComponent>`

**`Retreatable`** — Entity that can retreat from air combat.
- ConformingTo: `Matcher.All<AirCombatRetreatableLifecycleStateComponent>`

**`BalanceableHitPoints`** — Entity with HP balanced based on enemy count.
- ConformingTo: `Matcher.All<HitPoints, AirCombatBalancingHitPointsComponent>`

**`BalanceableArmor`** — Entity with armor balanced based on enemy count.
- ConformingTo: `Matcher.All<AirCombatArmorComponent, AirCombatBalancingArmorComponent>`

**`ConsumesFuel`** — Entity that consumes fuel during air combat.
- ConformingTo: `Matcher.All<AirCombatFuel, AirCombatFuelLifecycleStateComponent, AirCombatFuelConsumptionRateComponent>`

**`CanPerformEvasiveRolls`** — Entity that can perform evasive roll maneuvers.
- ConformingTo: `Matcher.All<AirCombatManeuverPermittedComponent, AirCombatEvasiveRollAutoActivateComponent, AirCombatAutoEvasiveRollStrategyComponent>`

**`Renderable`** — Entity rendered visually in air combat.
- ConformingTo: `Matcher.All<Transformation, PrototypeComponent>`

**`Moveable`** — Entity that moves within air combat (speed, acceleration, turning).
- ConformingTo: `Matcher.All<Transformation, VelocityComponent, AccelerationComponent, AirCombatSpeedComponent, AirCombatAccelerationComponent, AirCombatTurnAccelerationComponent, AirCombatTurnSpeedComponent>`

**`Flyable`** — Entity that can fly: renderable, collidable, and moveable.
- ConformingTo: `Renderable`, `Collidable`, `Moveable`

### Actors

**`Aircraft`** — Aircraft that can logically participate in air combat.
- Inherits: `Flyable`
- ConformingTo: `CommonArchetypes.Named` (optional), `Damageable` (optional), `Retreatable` (optional), `ConsumesFuel` (optional), `BalanceableHitPoints` (optional), `BalanceableArmor` (optional), `CanPerformEvasiveRolls` (optional), `AIControlled` (optional)
- ConformingTo: `Matcher.All<AirCombatUIPortraitComponent, Fuel, HistoryComponent>.Any<NameComponent, UFOType>.Any<NameComponent, XenonautAircraftType>.Any<NameComponent, DestructionPrefabComponent>.Any<NameComponent, InventorySlotsLink>`

**`Projectile`** — A projectile in air combat with damage and fuel.
- Inherits: `Flyable`
- ConformingTo: `CommonArchetypes.Named` (optional), `CanDamage` (optional), `Damageable` (optional), `ConsumesFuel` (optional)
- ConformingTo: `Matcher.All<AirCombatProjectileGroup, AirCombatIntendedSpeedComponent, DestructionPrefabComponent>.Any<AirCombatProjectileGroup, DestructionAudioComponent>`

**`ShieldBubble`** — A shield bubble protecting an aircraft.
- Inherits: `Renderable`
- ConformingTo: `Damageable` (optional), `CommonArchetypes.Named` (optional), `CommonArchetypes.Controlled` (optional)
- ConformingTo: `Matcher.All<AirCombatShieldGroup, SizeComponent>`

### Hardpoints and Equipment

**`Hardpoint`** — Mount point on an aircraft for equipment.
- Inherits: `XenonautsArchetypes.InventorySlotWithSize`
- ConformingTo: `Matcher.All<HardpointType, AirCombatTurnSpeedComponent, AirCombatWeaponArcComponent, RotationComponent>`

**`Equipment`** — Equipment that can be equipped to a hardpoint.
- ConformingTo: `CommonArchetypes.Named`
- ConformingTo: `Matcher.All<HardpointType, PickupItemAudioComponent, DropItemAudioComponent, ACAbilityDefinitionsComponent, ModifiersComponent>`

**`Weapon`** — Weapon attached to a hardpoint with targeting and ammo.
- Inherits: `Equipment`
- ConformingTo: `CanDamage`, `AIControlled`
- ConformingTo: `Matcher.All<FireSoundsComponent, ProjectileReferenceComponent, AirCombatTargetModeStrategyComponent, AirCombatAmmoComponent, AirCombatUIPortraitComponent, AirCombatWeaponDamageMultiplierComponent, AirCombatWeaponVisualizationModeComponent, AirCombatArmorPenetrationComponent, AirCombatWeaponReloadTimeComponent, AirCombatWeaponReloadCountdownComponent, AirCombatFirePermissionComponent, AirCombatWeaponRangeComponent, AirCombatMinWeaponRangeComponent, AirCombatWeaponArcComponent, AirCombatWeaponMetaComponent, AirCombatAttackMode, AirCombatEquipmentTileWidthComponent>`

**`VisualisedWeapon`** — Weapon with a visualized fire arc.
- Inherits: `Weapon`
- ConformingTo: `Matcher.All<AirCombatVisualizeFireWeaponArcComponent>`

### Aircraft Destination

**`AircraftDestination`** — Point in space where an air unit can move to.
- ConformingTo: `CommonArchetypes.Named`
- ConformingTo: `Matcher.All<Transformation, AirCombatDestinationPointGroup, AirCombatDestinationTypeComponent>.Any<AirCombatDestinationPointGroup, AirCombatMovePathsLink>.Any<AirCombatDestinationPointGroup, TargetedByLink>`

**`InitializedAircraftDestination`** — Aircraft destination with an initialized GameObject.
- Inherits: `AircraftDestination`
- ConformingTo: `Matcher.All<GameObjectComponent>`

**`MovePath`** — Path between two move points for aircraft navigation.
- ConformingTo: `Matcher.All<AirCombatMovePathGroup, PrototypeComponent, AirCombatMovePathStartLink, AirCombatMovePathEndLink, AirCombatDestinationLink>`

**`InitializedMovePath`** — Move path with an initialized GameObject.
- Inherits: `MovePath`
- ConformingTo: `Matcher.All<GameObjectComponent>`

### Spawning

**`Formation`** — Named formation used by a player when spawning in AC.
- ConformingTo: `CommonArchetypes.Named`
- ConformingTo: `Matcher.All<FormationGroup, VisibleComponent, DescriptionComponent, PortraitComponent, ParityComponent, SortOrderComponent, TooltipReferenceComponent>.Any<FormationGroup, SelectedComponent>`

**`SpawnPoint`** — A spawn point for an aircraft in air combat.
- ConformingTo: `Matcher.All<Transformation, ACSpawnPointComponent>`

**`PatrolPoint`** — A patrol point for an aircraft in air combat.
- ConformingTo: `Matcher.All<Transformation, ACPatrolPointComponent>`

**`DeployRegion`** — A deploy region for aircraft placement.
- ConformingTo: `Matcher.All<Transformation, GameObjectComponent, ACDeployRegionComponent>`

### From Strategy To AirCombat Archetypes

**`SquadronFromStrategyToAirCombat`** — Squadron components copied from strategy to air combat.
- ConformingTo: `CommonArchetypes.Unique`, `CommonArchetypes.Named`
- ConformingTo: `Matcher.All<AllowedFormationsComponent, AirCombatStanceComponent>`

**`AircraftFromStrategyToAirCombat`** — Aircraft components copied from strategy to air combat.
- ConformingTo: `CommonArchetypes.Unique`, `CommonArchetypes.Named`, `Damageable`, `Retreatable`, `Collidable`, `BalanceableHitPoints`, `BalanceableArmor`, `CanPerformEvasiveRolls`, `AIControlled`
- ConformingTo: `Matcher.All<AirCombatUIPortraitComponent, ComposableFormatterComponent, TemplateReferenceComponent, PrototypeComponent, AirCombatSpeedComponent, DestructionAudioComponent, AirCombatFuelConsumptionRateComponent, Fuel, AirCombatStanceComponent, HistoryComponent, AirCombatAccelerationComponent, AirCombatTurnAccelerationComponent, AirCombatTurnSpeedComponent, AircraftMeta, AirCombatBattlefieldSizeComponent>.Any<GuidComponent, CallsignComponent>.Any<GuidComponent, UFOType>.Any<GuidComponent, XenonautAircraftType>.Any<GuidComponent, SquadronLeaderComponent>.Any<GuidComponent, DynamicTagComponent>.Any<GuidComponent, DynamicGroupComponent>`

**`PlayerFromStrategyToAirCombat`** — Player components copied from strategy to air combat.
- ConformingTo: `CommonArchetypes.Named`
- ConformingTo: `Matcher.All<ComposableFormatterComponent, TemplateReferenceComponent>`

**`WeaponFromStrategyToAirCombat`** — Weapon components copied from strategy to air combat.
- Inherits: `Weapon`
- ConformingTo: `CommonArchetypes.Unique`, `CommonArchetypes.Named`
- ConformingTo: `Matcher.All<ComposableFormatterComponent, TemplateReferenceComponent>`

**`EquipmentFromStrategyToAirCombat`** — Equipment components copied from strategy to air combat.
- Inherits: `Equipment`
- ConformingTo: `CommonArchetypes.Unique`, `CommonArchetypes.Named`
- ConformingTo: `Matcher.All<ComposableFormatterComponent, TemplateReferenceComponent>`

**`HardpointFromStrategyToAirCombat`** — Hardpoint components copied from strategy to air combat.
- Inherits: `Hardpoint`
- ConformingTo: `CommonArchetypes.Named`
- ConformingTo: `Matcher.All<ComposableFormatterComponent>`
- None: `InventoryLink`, `InventorySlotOwnerLink`

### From AirCombat to Strategy Archetypes

**`AircraftFromAirCombatToStrategy`** — Aircraft components copied from air combat back to strategy.
- ConformingTo: `Damageable`
- ConformingTo: `Matcher.All<Fuel, HistoryComponent>`

**`WeaponFromAirCombatToStrategy`** — Weapon components copied from air combat back to strategy.
- ConformingTo: `Matcher.All<AirCombatAmmoComponent>`

### Campaign

**`AirCombatCampaign`** — Air combat campaign instance.
- Inherits: `XenonautsArchetypes.Campaign`

### UI

**`UILabel`** — UI label element in air combat.
- ConformingTo: `Matcher.All<GameObjectComponent, AirCombatUILabelGroup, AirCombatUILabelTargetLink>`

**`InitializedUILabel`** — UI label with an initialized GameObject.
- Inherits: `UILabel`
- ConformingTo: `Matcher.All<GameObjectComponent>`

**`HasUILabels`** — Entity with linked air combat UI labels.
- ConformingTo: `Matcher.All<AirCombatUILabelsLink>`

---

## EAGLEEditorArchetypes

**File:** `Code/Libraries/HawkWorks/EAGLEEditorArchetypes.cs`

**`MapEditor`** — The map editor entity (excluded from serialization).
- ConformingTo: `Matcher.All<MapEditorTag, ExcludeFromSerializationComponent>.Any<MapEditorTag, ActiveSceneComponent>`

**`TemplatePalette`** — Template palette with filters, floor controls, and preview mode.
- ConformingTo: `Matcher.All<TemplatePaletteTag, PlacementHistoryComponent, ExcludeFromSerializationComponent, PreviewModeActiveComponent, TemplatePaletteFiltersComponent, SearchBoxTemplateFilterComponent, CurrentFloorComponent, FloorOffsetComponent>.Any<TemplatePaletteTag, SelectedTemplateComponent, MapLayerGUIDComponent, TemplateClipboardComponent>`

**`FootprintEditable`** — Entity editable by the FootprintEditorTool.
- ConformingTo: `Matcher.All<OnBoardGroup, Transformation, AddressComponent, FootprintComponent, FootprintProfileComponent, SlotSnapComponent, TemplateReferenceComponent>`
