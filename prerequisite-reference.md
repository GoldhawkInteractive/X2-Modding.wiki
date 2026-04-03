# Prerequisites Reference

This reference documents all prerequisite types (`IPrerequisite`) available in Xenonauts 2. Prerequisites define conditions that must be met -- either to unlock content (Variant: "Unlocks") or as costs to be consumed (Variant: "Cost").

**How to use:** Prerequisites appear in `PrerequisitesComponent` arrays in project and other templates. Each prerequisite uses a `$t` type key and a `Variant` field indicating whether it gates availability or represents a cost.

**Total:** 84 prerequisite types.

> For practical examples, see [[Research & Engineering Projects|content-adding_projects]].

| Key (`$t`) | Full Type | Fields | Description |
|-------------|-----------|--------|-------------|
| `ADelegatePq` | `Xenonauts.Strategy.Data.Prerequisites.ADelegatePrerequisite` | `selector`, `prerequisites`, `Operator`, `Number`, `Variant` | Selects an entity and evaluates multiple prerequisites on it with logic operators. |
| `AggregateItemsPq` | `Xenonauts.Strategy.Data.Prerequisites.AggregateItemsPrerequisite` | `Selector`, `Quantity`, `Item`, `Consumes`, `SlotType`, `Variant` | Checks item quantity aggregated across multiple entities (e.g. all bases). |
| `AlienBaseMissionPq` | `Xenonauts.Strategy.Data.Prerequisites.AlienBaseMissionPrerequisite` | `CanTargetSuppliedBase`, `Variant` | Checks if an alien base mission can target a base, optionally including supplied bases. |
| `AManyDelegatePq` | `Xenonauts.Strategy.Data.Prerequisites.AManyDelegatePrerequisite` | `selector`, `prerequisite`, `Operator`, `Number`, `Variant` | Selects multiple entities and evaluates a single prerequisite on each with logic operators. |
| `BinaryArgsDelegatePq` | `Strategy.Data.Prerequisites.BinaryArgs.BinaryArgsDelegatePrerequisite` | `Arg0Selector`, `Arg1Selector`, `Prerequisite`, `Variant` | Selects two entities via selectors and evaluates a two-argument prerequisite on them. |
| `BlockPq` | `Xenonauts.Strategy.Data.Prerequisites.BlockPrerequisite` | `Variant` | Always fails; used to unconditionally block an action. |
| `BodyIDPq` | `Xenonauts.Strategy.Data.Prerequisites.BodyIdentifierPrerequisite` | `Species`, `Group`, `Ethnicity`, `Gender`, `Variant` | Checks if an entity matches specific species, group, ethnicity, or gender. |
| `BuildingFSMPq` | `Xenonauts.Strategy.Data.Prerequisites.BuildingStateMachinePrerequisite` | `State`, `Variant` | Checks if a building is in a specific state (e.g. Constructed, Constructing). |
| `BuildingGridAdjacencyPq` | `Xenonauts.Strategy.Data.Prerequisites.BuildingGridAdjacencyPrerequisite` | `Variant` | Requires the building to be placed adjacent to an existing structure. |
| `BuildingGridInBoundsPq` | `Xenonauts.Strategy.Data.Prerequisites.BuildingGridInBoundsPrerequisite` | `Variant` | Checks that the building footprint fits within the base grid bounds. |
| `BuildingGridMutualExclusivityPq` | `Xenonauts.Strategy.Data.Prerequisites.BuildingGridMutualExclusivityPrerequisite` | `Variant` | Checks that the building placement does not overlap another building. |
| `CampaignSettingsPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.CampaignSettingsPrerequisite` | `Key`, `Value`, `Variant` | Checks if a campaign setting matches a specified value. |
| `CapacityPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.CapacityPrerequisite` | `Value`, `Variant` | Checks if the base has enough storage capacity for a given value. |
| `CashPq` | `Xenonauts.Strategy.Data.Prerequisites.CashPrerequisite` | `Value`, `Variant` | Checks if the player has sufficient cash. |
| `ChancePq` | `Xenonauts.Strategy.Data.Prerequisites.ChancePrerequisite` | `Chance`, `Variant` | Succeeds randomly based on a probability value. |
| `ClockStepPq` | `Xenonauts.Strategy.Data.Prerequisites.ClockStepPrerequisite` | `ClockStep`, `Variant` | Checks if the current clock step matches a specified step type. |
| `ComponentPq` | `Xenonauts.Strategy.Data.Prerequisites.ComponentPrerequisite` | `Target`, `Variant` | Checks if the entity has a component matching the target value. |
| `CustomMessageBinaryArgsPq` | `Strategy.Data.Prerequisites.BinaryArgs.CustomMessageBinaryArgsPrerequisite` | `Prerequisite`, `FailMessage`, `DisplayMessage`, `Variant` | Wraps a two-argument prerequisite with custom fail and display messages. |
| `CustomMessagePq` | `Xenonauts.Strategy.Data.Prerequisites.CustomMessagePrerequisite` | `Prerequisite`, `FailMessage`, `DisplayMessage`, `Variant` | Wraps a prerequisite with custom fail and display messages. |
| `DemolishHangarPq` | `Xenonauts.Strategy.Data.Prerequisites.DemolishHangarPrerequisite` | `Variant` | Checks if a hangar can be safely demolished (no aircraft hangared). |
| `DetectionStatePrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.DetectionStatePrerequisite` | `DetectionLayer`, `IsDetected`, `IsPermanent`, `IsSticky`, `IsQuantum`, `Variant` | Checks an entity's detection state on a given detection layer. |
| `DifficultyConfigPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.DifficultyConfigPrerequisite` | `DifficultyConfig`, `Quantifier`, `Variant` | Checks if the active difficulty config matches a specified template. |
| `DiffSettingPq` | `Xenonauts.Strategy.Data.Prerequisites.DifficultySettingPrerequisite` | `DifficultySetting`, `Quantifier`, `Variant` | Checks if a specific difficulty setting meets a quantifier condition. |
| `DLEPq` | `Xenonauts.Strategy.Data.Prerequisites.DLEPrerequisite` | `Target`, `Compare`, `Value`, `UseInventoryType`, `Variant` | Compares a data-loaded enum value on the entity against a target value. |
| `DurationPq` | `Xenonauts.Strategy.Data.Prerequisites.DurationPrerequisite` | `Target`, `Variant` | Checks if a duration is in a given state (e.g. active, paused, completed). |
| `EntityInteractedPq` | `Xenonauts.GroundCombat.Data.Prerequisites.EntityInteractedPrerequisite` | `EntityName`, `Variant` | True when a named entity has been interacted with during ground combat. |
| `EntityProximityPq` | `Xenonauts.GroundCombat.Data.Prerequisites.EntityProximityPrerequisite` | `EntityName`, `AllyOperatorForSuccess`, `NumberOfAllies`, `EnemyOperatorForSuccess`, `NumberOfEnemies`, `Variant` | Checks ally/enemy count near a named entity in ground combat. |
| `FixedPersonnelSpacePrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.FixedPersonnelSpacePrerequisite` | `DeltaSpaceUsed`, `DeltaTotalSpace`, `Variant` | Checks if the base has enough personnel living space after a delta change. |
| `FixedPowerPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.FixedPowerPrerequisite` | `DeltaPowerGeneration`, `DeltaPowerUsage`, `IncludeConstructingBuildings`, `Variant` | Checks if the base has enough power after applying generation/usage deltas. |
| `FloatComparisonOperatorPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.FloatComparisonOperatorPrerequisite` | `ComponentType`, `Value`, `ComparisonOperatorType`, `Variant` | Compares a float component value against a target using a comparison operator. |
| `ForwardBinaryArgsPq` | `Strategy.Data.Prerequisites.BinaryArgs.ForwardBinaryArgsPrerequisite` | `Forward`, `Delegate`, `Variant` | Forwards one argument of a two-argument context to a single-argument delegate. |
| `ForwardBuildingPersonnelSlotPq` | `Strategy.Data.Prerequisites.BinaryArgs.ForwardBuildingPersonnelSlotPrerequisite` | `Forward`, `Delegate`, `Variant` | Forwards the personnel slot or actor to a delegate prerequisite. |
| `ForwardInventorySlotPq` | `Strategy.Data.Prerequisites.BinaryArgs.ForwardInventorySlotPrerequisite` | `Forward`, `Delegate`, `Variant` | Forwards the slot or slotable to a delegate prerequisite. |
| `ForwardStrikeTeamPq` | `Strategy.Data.Prerequisites.BinaryArgs.ForwardStrikeTeamPrerequisite` | `Forward`, `Delegate`, `Variant` | Forwards the strike team or actor to a delegate prerequisite. |
| `FuncPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.FuncPrerequisite` | `Variant` | Evaluates a static function as the prerequisite check (code-only). |
| `GCMissionHistoryPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.GCMissionHistoryPrerequisite` | `MissionName`, `MissionType`, `MissionOutcome`, `TimeSince`, `Count`, `Variant` | Checks past ground combat missions by name, type, outcome, or count. |
| `GeoBasePq` | `Xenonauts.Strategy.Data.Prerequisites.GeoBasePrerequisite` | `GeoBaseToCount`, `Min`, `Max`, `InclusiveMin`, `InclusiveMax`, `Variant` | Checks if the number of player bases (alive/destroyed) falls within a range. |
| `GeoRegionPq` | `Xenonauts.Strategy.Data.Prerequisites.GeoRegionPrerequisite` | `Check`, `Variant` | Checks if a geo region is political or neutral. |
| `GeoscapeDateTimeIntervalPq` | `Xenonauts.Strategy.Data.Prerequisites.GeoscapeDateTimeIntervalPrerequisite` | `Modifiers`, `Base`, `Offset`, `Interval`, `TriggerAtStart`, `Variant` | Triggers at recurring time intervals on the geoscape clock. |
| `GeoscapeDateTimeRangePq` | `Xenonauts.Strategy.Data.Prerequisites.GeoscapeDateTimeRangePrerequisite` | `Modifiers`, `Min`, `Max`, `InclusiveMin`, `InclusiveMax`, `Randomize`, `Variant` | Checks if the geoscape date/time falls within a min/max range. |
| `HasComponentPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.HasComponentPrerequisite` | `ComponentType`, `Variant` | Checks if the entity has a component of the specified type. |
| `HasEmptyHangarPq` | `Xenonauts.Strategy.Data.Prerequisites.HasEmptyHangarPrerequisite` | `Variant` | Checks if a building has an empty, enabled hangar slot available. |
| `IgnoreInTestWrapperPq` | `Xenonauts.Strategy.Data.Prerequisites.BinaryArgs.IgnoreInTestWrapperPrerequisite` | `Prerequisite`, `Variant` | Wraps a prerequisite that auto-succeeds during automated testing (binary args variant). |
| `IgnoreInTestWrapperPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.IgnoreInTestWrapperPrerequisite` | `Prerequisite`, `Variant` | Wraps a prerequisite that auto-succeeds during automated testing. |
| `IntComparisonOperatorPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.IntComparisonOperatorPrerequisite` | `ComponentType`, `Value`, `ComparisonOperatorType`, `Variant` | Compares an integer component value against a target using a comparison operator. |
| `InventoryResourcePq` | `Xenonauts.Strategy.Data.Prerequisites.InventoryResourcePrerequisite` | `State`, `UsageType`, `CapacityType`, `Variant` | Checks if an inventory has capacity for adding or removing a resource. |
| `InventoryTaxonomyIsAPq` | `Xenonauts.Strategy.Data.Prerequisites.InventoryTaxonomyIsAPrerequisite` | `Target`, `Variant` | Checks if an item's inventory taxonomy matches the target taxonomy. |
| `IsInAircraftStatePq` | `Xenonauts.Strategy.Data.Prerequisites.IsInAircraftStatePrerequisite` | `State`, `Variant` | Checks if an aircraft is in a specific state (e.g. hangared, flying). |
| `IsUniqueOnSlotPq` | `Strategy.Data.Prerequisites.BinaryArgs.IsUniqueOnSlotPrerequisite` | `Variant` | Checks that no duplicate of the item already exists in the slot. |
| `ItemsPq` | `Xenonauts.Strategy.Data.Prerequisites.ItemsPrerequisite` | `Quantity`, `Item`, `Consumes`, `SlotType`, `Variant` | Checks if an inventory contains a required quantity of a specific item. |
| `KeyedPq` | `Xenonauts.Strategy.Data.Prerequisites.KeyedPrerequisite` | `Prerequisite`, `Key`, `Variant` | Wraps a prerequisite with a string key for lookup or identification. |
| `LogicPq` | `Xenonauts.Strategy.Data.Prerequisites.LogicPrerequisite` | `Operator`, `Number`, `Children`, `Variant` | Combines child prerequisites with AND/OR logic operators. |
| `MatcherPq` | `Xenonauts.Strategy.Data.Prerequisites.MatcherPrerequisite` | `Matcher`, `Variant` | Checks if an entity matches a component-based archetype matcher. |
| `MissionEveryXRoundPq` | `Xenonauts.GroundCombat.Data.Prerequisites.MissionEveryXRoundPrerequisite` | `Rounds`, `StartingRound`, `IsModifiedByMissionTimersCampaignSetting`, `Variant` | Activates every X rounds in ground combat, starting from a given round. |
| `MissionExistsPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.MissionExistsPrerequisite` | `MissionType`, `MissionName`, `Variant` | Checks if a mission of a given type or name currently exists. |
| `MissionMetaPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.MissionMetaPrerequisite` | `MissionType`, `Georegion`, `Biome`, `SubBiome`, `Variant` | Checks mission metadata such as type, region, biome, or sub-biome. |
| `MissionRoundPq` | `Xenonauts.GroundCombat.Data.Prerequisites.MissionRoundPrerequisite` | `Rounds`, `IsModifiedByMissionTimersCampaignSetting`, `Variant` | Activates after a specified number of ground combat rounds have passed. |
| `OperationPointsPq` | `Xenonauts.Strategy.Data.Prerequisites.OperationPointsPrerequisite` | `Value`, `Rounding`, `CanGoNegative`, `Variant` | Checks if the player has enough operation points. |
| `OwnerPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.OwnerPrerequisite` | `Player`, `Variant` | Checks if the entity is owned by a specific player. |
| `OwnsAircraftOfTypePrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.OwnsAircraftOfTypePrerequisite` | `AircraftType`, `Variant` | Checks if the player owns an aircraft of a specified type. |
| `PairedSlotAircraftEquipmentWidthPq` | `Xenonauts.Strategy.Data.Prerequisites.PairedSlotAircraftEquipmentWidthPrerequisite` | `Width`, `Variant` | Checks if aircraft equipment fits the paired slot's tile width. |
| `ParameterizedPq` | `Xenonauts.Strategy.Data.Prerequisites.ParameterizedPrerequisite` | `Icon`, `Description`, `IsVisible`, `Tags`, `Target`, `Overridables`, `Variant` | Wraps a prerequisite with UI display metadata (icon, description, visibility). |
| `PowerConsumerPq` | `Xenonauts.Strategy.Data.Prerequisites.PowerConsumerPrerequisite` | `IncludeConstructingBuildings`, `Variant` | Checks if the base can support an additional power-consuming building. |
| `PowerProducerPq` | `Xenonauts.Strategy.Data.Prerequisites.PowerProducerPrerequisite` | `Variant` | Checks if a power-producing building can be safely removed from the base. |
| `PreferredRatingPq` | `Xenonauts.Strategy.Data.Prerequisites.PreferredRatingPrerequisite` | `PreferredRating`, `Variant` | Checks if an entity's preferred rating meets the specified value. |
| `PreventOrphanedBuildingsPq` | `Xenonauts.Strategy.Data.Prerequisites.PreventOrphanedBuildingsPrerequisite` | `Variant` | Prevents removing a building if it would disconnect other buildings on the grid. |
| `ProgressPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.ProgressPrerequisite` | `Progress`, `Variant` | Checks if an entity's progress points meet or exceed a threshold. |
| `ProjectFinishedDateTimeGreaterPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.ProjectFinishedDateTimeGreaterPrerequisite` | `NowDelta`, `TargetDelta`, `Inclusive`, `Variant` | Compares the current time against a project's finish time with delta offsets. |
| `ProjectPq` | `Xenonauts.Strategy.Data.Prerequisites.ProjectPrerequisite` | `Project`, `Status`, `Variant` | Checks if a specific project has reached a given status. |
| `RangeComparisonOperatorPq` | `Xenonauts.Strategy.Data.Prerequisites.RangeComparisonOperatorPrerequisite` | `ComponentType`, `RangeFieldType`, `Value`, `ComparisonOperatorType`, `Variant` | Compares a range component field (value/min/max) using a comparison operator. |
| `RangeResourcePrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.RangeResourcePrerequisite` | `ComponentType`, `Value`, `Variant` | Checks if a range-based resource has sufficient value available. |
| `ReferencePq` | `Xenonauts.Strategy.Data.Prerequisites.ReferencePrerequisite` | `Guid`, `Target`, `IconOverride`, `DescriptionOverride`, `IsVisibleOverride`, `TagsOverride`, `Overrides`, `Variant` | Delegates to a shared prerequisite asset by reference, with optional overrides. |
| `RegisteredFloatModifierComparisonOperatorPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.RegisteredFloatModifierComparisonOperatorPrerequisite` | `Target`, `OverridePath`, `TargetGuid`, `BaseValue`, `CompareValue`, `ComparisonOperatorType`, `Variant` | Compares a modified float value from a registered modifier against a target. |
| `RetaliationMissionPq` | `Xenonauts.Strategy.Data.Prerequisites.RetaliationMissionPrerequisite` | `Count`, `Variant` | Checks if enough un-targeted player bases exist for retaliation missions. |
| `ScribanPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.ScribanPrerequisite` | `Value`, `Variant` | Evaluates a Scriban template expression as the prerequisite check. |
| `StateComponentPq` | `Xenonauts.Strategy.Data.Prerequisites.StateComponentPrerequisite` | `Target`, `Value`, `Variant` | Checks if a state component on the entity matches a specified state value. |
| `StrategyInventorySlotTypeComponentPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.StrategyInventorySlotTypeComponentPrerequisite` | `Target`, `Variant` | Checks if an item's inventory slot type matches the target slot type. |
| `StrikeTeamHasEmptySlotPq` | `Xenonauts.Strategy.Data.Prerequisites.StrikeTeamHasEmptySlotPrerequisite` | `Variant` | Checks if the strike team has at least one empty member slot. |
| `StrikeTeamIsEmptyPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.StrikeTeamIsEmptyPrerequisite` | `Variant` | Checks if the strike team has no members assigned. |
| `StrikeTeamMechanicalMembersLimitPq` | `Strategy.Data.Prerequisites.BinaryArgs.StrikeTeamMechanicalMembersLimitPrerequisite` | `Limit`, `Variant` | Checks if adding a mechanical member stays within the team's limit. |
| `SuccessPq` | `Xenonauts.Strategy.Data.Prerequisites.SuccessPrerequisite` | `Variant` | Always succeeds; used as a no-op or placeholder prerequisite. |
| `SupporterFSMPq` | `Xenonauts.Strategy.Data.Prerequisites.SupporterStateMachinePrerequisite` | `State`, `Variant` | Checks if a region's supporter state machine is in a specific state. |
| `VariablePersonnelCapacityPq` | `Xenonauts.Strategy.Data.Prerequisites.VariablePersonnelCapacityPrerequisite` | `Variant` | Checks if a living quarters building can be removed without exceeding capacity. |
| `WithinRangeOfGoalPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.WithinRangeOfGoalPrerequisite` | `DistanceThreshold`, `Variant` | Checks if an entity is within a distance threshold of its goal. |
