# Prerequisites Reference

This reference documents all prerequisite types (`IPrerequisite`) available in Xenonauts 2. Prerequisites define conditions that must be met -- either to unlock content (Variant: "Unlocks") or as costs to be consumed (Variant: "Cost").

**How to use:** Prerequisites appear in `PrerequisitesComponent` arrays in project and other templates. Each prerequisite uses a `$t` type key and a `Variant` field indicating whether it gates availability or represents a cost.

**Total:** 84 prerequisite types.

> For practical examples, see [[Research & Engineering Projects|content-adding_projects]].

| Key (`$t`) | Full Type | Fields |
|-------------|-----------|--------|
| `ADelegatePq` | `Xenonauts.Strategy.Data.Prerequisites.ADelegatePrerequisite` | `selector`, `prerequisites`, `Operator`, `Number`, `Variant` |
| `AggregateItemsPq` | `Xenonauts.Strategy.Data.Prerequisites.AggregateItemsPrerequisite` | `Selector`, `Quantity`, `Item`, `Consumes`, `SlotType`, `Variant` |
| `AlienBaseMissionPq` | `Xenonauts.Strategy.Data.Prerequisites.AlienBaseMissionPrerequisite` | `CanTargetSuppliedBase`, `Variant` |
| `AManyDelegatePq` | `Xenonauts.Strategy.Data.Prerequisites.AManyDelegatePrerequisite` | `selector`, `prerequisite`, `Operator`, `Number`, `Variant` |
| `BinaryArgsDelegatePq` | `Strategy.Data.Prerequisites.BinaryArgs.BinaryArgsDelegatePrerequisite` | `Arg0Selector`, `Arg1Selector`, `Prerequisite`, `Variant` |
| `BlockPq` | `Xenonauts.Strategy.Data.Prerequisites.BlockPrerequisite` | `Variant` |
| `BodyIDPq` | `Xenonauts.Strategy.Data.Prerequisites.BodyIdentifierPrerequisite` | `Species`, `Group`, `Ethnicity`, `Gender`, `Variant` |
| `BuildingFSMPq` | `Xenonauts.Strategy.Data.Prerequisites.BuildingStateMachinePrerequisite` | `State`, `Variant` |
| `BuildingGridAdjacencyPq` | `Xenonauts.Strategy.Data.Prerequisites.BuildingGridAdjacencyPrerequisite` | `Variant` |
| `BuildingGridInBoundsPq` | `Xenonauts.Strategy.Data.Prerequisites.BuildingGridInBoundsPrerequisite` | `Variant` |
| `BuildingGridMutualExclusivityPq` | `Xenonauts.Strategy.Data.Prerequisites.BuildingGridMutualExclusivityPrerequisite` | `Variant` |
| `CampaignSettingsPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.CampaignSettingsPrerequisite` | `Key`, `Value`, `Variant` |
| `CapacityPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.CapacityPrerequisite` | `Value`, `Variant` |
| `CashPq` | `Xenonauts.Strategy.Data.Prerequisites.CashPrerequisite` | `Value`, `Variant` |
| `ChancePq` | `Xenonauts.Strategy.Data.Prerequisites.ChancePrerequisite` | `Chance`, `Variant` |
| `ClockStepPq` | `Xenonauts.Strategy.Data.Prerequisites.ClockStepPrerequisite` | `ClockStep`, `Variant` |
| `ComponentPq` | `Xenonauts.Strategy.Data.Prerequisites.ComponentPrerequisite` | `Target`, `Variant` |
| `CustomMessageBinaryArgsPq` | `Strategy.Data.Prerequisites.BinaryArgs.CustomMessageBinaryArgsPrerequisite` | `Prerequisite`, `FailMessage`, `DisplayMessage`, `Variant` |
| `CustomMessagePq` | `Xenonauts.Strategy.Data.Prerequisites.CustomMessagePrerequisite` | `Prerequisite`, `FailMessage`, `DisplayMessage`, `Variant` |
| `DemolishHangarPq` | `Xenonauts.Strategy.Data.Prerequisites.DemolishHangarPrerequisite` | `Variant` |
| `DetectionStatePrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.DetectionStatePrerequisite` | `DetectionLayer`, `IsDetected`, `IsPermanent`, `IsSticky`, `IsQuantum`, `Variant` |
| `DifficultyConfigPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.DifficultyConfigPrerequisite` | `DifficultyConfig`, `Quantifier`, `Variant` |
| `DiffSettingPq` | `Xenonauts.Strategy.Data.Prerequisites.DifficultySettingPrerequisite` | `DifficultySetting`, `Quantifier`, `Variant` |
| `DLEPq` | `Xenonauts.Strategy.Data.Prerequisites.DLEPrerequisite` | `Target`, `Compare`, `Value`, `UseInventoryType`, `Variant` |
| `DurationPq` | `Xenonauts.Strategy.Data.Prerequisites.DurationPrerequisite` | `Target`, `Variant` |
| `EntityInteractedPq` | `Xenonauts.GroundCombat.Data.Prerequisites.EntityInteractedPrerequisite` | `EntityName`, `Variant` |
| `EntityProximityPq` | `Xenonauts.GroundCombat.Data.Prerequisites.EntityProximityPrerequisite` | `EntityName`, `AllyOperatorForSuccess`, `NumberOfAllies`, `EnemyOperatorForSuccess`, `NumberOfEnemies`, `Variant` |
| `FixedPersonnelSpacePrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.FixedPersonnelSpacePrerequisite` | `DeltaSpaceUsed`, `DeltaTotalSpace`, `Variant` |
| `FixedPowerPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.FixedPowerPrerequisite` | `DeltaPowerGeneration`, `DeltaPowerUsage`, `IncludeConstructingBuildings`, `Variant` |
| `FloatComparisonOperatorPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.FloatComparisonOperatorPrerequisite` | `ComponentType`, `Value`, `ComparisonOperatorType`, `Variant` |
| `ForwardBinaryArgsPq` | `Strategy.Data.Prerequisites.BinaryArgs.ForwardBinaryArgsPrerequisite` | `Forward`, `Delegate`, `Variant` |
| `ForwardBuildingPersonnelSlotPq` | `Strategy.Data.Prerequisites.BinaryArgs.ForwardBuildingPersonnelSlotPrerequisite` | `Forward`, `Delegate`, `Variant` |
| `ForwardInventorySlotPq` | `Strategy.Data.Prerequisites.BinaryArgs.ForwardInventorySlotPrerequisite` | `Forward`, `Delegate`, `Variant` |
| `ForwardStrikeTeamPq` | `Strategy.Data.Prerequisites.BinaryArgs.ForwardStrikeTeamPrerequisite` | `Forward`, `Delegate`, `Variant` |
| `FuncPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.FuncPrerequisite` | `Variant` |
| `GCMissionHistoryPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.GCMissionHistoryPrerequisite` | `MissionName`, `MissionType`, `MissionOutcome`, `TimeSince`, `Count`, `Variant` |
| `GeoBasePq` | `Xenonauts.Strategy.Data.Prerequisites.GeoBasePrerequisite` | `GeoBaseToCount`, `Min`, `Max`, `InclusiveMin`, `InclusiveMax`, `Variant` |
| `GeoRegionPq` | `Xenonauts.Strategy.Data.Prerequisites.GeoRegionPrerequisite` | `Check`, `Variant` |
| `GeoscapeDateTimeIntervalPq` | `Xenonauts.Strategy.Data.Prerequisites.GeoscapeDateTimeIntervalPrerequisite` | `Modifiers`, `Base`, `Offset`, `Interval`, `TriggerAtStart`, `Variant` |
| `GeoscapeDateTimeRangePq` | `Xenonauts.Strategy.Data.Prerequisites.GeoscapeDateTimeRangePrerequisite` | `Modifiers`, `Min`, `Max`, `InclusiveMin`, `InclusiveMax`, `Randomize`, `Variant` |
| `HasComponentPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.HasComponentPrerequisite` | `ComponentType`, `Variant` |
| `HasEmptyHangarPq` | `Xenonauts.Strategy.Data.Prerequisites.HasEmptyHangarPrerequisite` | `Variant` |
| `IgnoreInTestWrapperPq` | `Xenonauts.Strategy.Data.Prerequisites.BinaryArgs.IgnoreInTestWrapperPrerequisite` | `Prerequisite`, `Variant` |
| `IgnoreInTestWrapperPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.IgnoreInTestWrapperPrerequisite` | `Prerequisite`, `Variant` |
| `IntComparisonOperatorPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.IntComparisonOperatorPrerequisite` | `ComponentType`, `Value`, `ComparisonOperatorType`, `Variant` |
| `InventoryResourcePq` | `Xenonauts.Strategy.Data.Prerequisites.InventoryResourcePrerequisite` | `State`, `UsageType`, `CapacityType`, `Variant` |
| `InventoryTaxonomyIsAPq` | `Xenonauts.Strategy.Data.Prerequisites.InventoryTaxonomyIsAPrerequisite` | `Target`, `Variant` |
| `IsInAircraftStatePq` | `Xenonauts.Strategy.Data.Prerequisites.IsInAircraftStatePrerequisite` | `State`, `Variant` |
| `IsUniqueOnSlotPq` | `Strategy.Data.Prerequisites.BinaryArgs.IsUniqueOnSlotPrerequisite` | `Variant` |
| `ItemsPq` | `Xenonauts.Strategy.Data.Prerequisites.ItemsPrerequisite` | `Quantity`, `Item`, `Consumes`, `SlotType`, `Variant` |
| `KeyedPq` | `Xenonauts.Strategy.Data.Prerequisites.KeyedPrerequisite` | `Prerequisite`, `Key`, `Variant` |
| `LogicPq` | `Xenonauts.Strategy.Data.Prerequisites.LogicPrerequisite` | `Operator`, `Number`, `Children`, `Variant` |
| `MatcherPq` | `Xenonauts.Strategy.Data.Prerequisites.MatcherPrerequisite` | `Matcher`, `Variant` |
| `MissionEveryXRoundPq` | `Xenonauts.GroundCombat.Data.Prerequisites.MissionEveryXRoundPrerequisite` | `Rounds`, `StartingRound`, `IsModifiedByMissionTimersCampaignSetting`, `Variant` |
| `MissionExistsPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.MissionExistsPrerequisite` | `MissionType`, `MissionName`, `Variant` |
| `MissionMetaPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.MissionMetaPrerequisite` | `MissionType`, `Georegion`, `Biome`, `SubBiome`, `Variant` |
| `MissionRoundPq` | `Xenonauts.GroundCombat.Data.Prerequisites.MissionRoundPrerequisite` | `Rounds`, `IsModifiedByMissionTimersCampaignSetting`, `Variant` |
| `OperationPointsPq` | `Xenonauts.Strategy.Data.Prerequisites.OperationPointsPrerequisite` | `Value`, `Rounding`, `CanGoNegative`, `Variant` |
| `OwnerPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.OwnerPrerequisite` | `Player`, `Variant` |
| `OwnsAircraftOfTypePrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.OwnsAircraftOfTypePrerequisite` | `AircraftType`, `Variant` |
| `PairedSlotAircraftEquipmentWidthPq` | `Xenonauts.Strategy.Data.Prerequisites.PairedSlotAircraftEquipmentWidthPrerequisite` | `Width`, `Variant` |
| `ParameterizedPq` | `Xenonauts.Strategy.Data.Prerequisites.ParameterizedPrerequisite` | `Icon`, `Description`, `IsVisible`, `Tags`, `Target`, `Overridables`, `Variant` |
| `PowerConsumerPq` | `Xenonauts.Strategy.Data.Prerequisites.PowerConsumerPrerequisite` | `IncludeConstructingBuildings`, `Variant` |
| `PowerProducerPq` | `Xenonauts.Strategy.Data.Prerequisites.PowerProducerPrerequisite` | `Variant` |
| `PreferredRatingPq` | `Xenonauts.Strategy.Data.Prerequisites.PreferredRatingPrerequisite` | `PreferredRating`, `Variant` |
| `PreventOrphanedBuildingsPq` | `Xenonauts.Strategy.Data.Prerequisites.PreventOrphanedBuildingsPrerequisite` | `Variant` |
| `ProgressPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.ProgressPrerequisite` | `Progress`, `Variant` |
| `ProjectFinishedDateTimeGreaterPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.ProjectFinishedDateTimeGreaterPrerequisite` | `NowDelta`, `TargetDelta`, `Inclusive`, `Variant` |
| `ProjectPq` | `Xenonauts.Strategy.Data.Prerequisites.ProjectPrerequisite` | `Project`, `Status`, `Variant` |
| `RangeComparisonOperatorPq` | `Xenonauts.Strategy.Data.Prerequisites.RangeComparisonOperatorPrerequisite` | `ComponentType`, `RangeFieldType`, `Value`, `ComparisonOperatorType`, `Variant` |
| `RangeResourcePrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.RangeResourcePrerequisite` | `ComponentType`, `Value`, `Variant` |
| `ReferencePq` | `Xenonauts.Strategy.Data.Prerequisites.ReferencePrerequisite` | `Guid`, `Target`, `IconOverride`, `DescriptionOverride`, `IsVisibleOverride`, `TagsOverride`, `Overrides`, `Variant` |
| `RegisteredFloatModifierComparisonOperatorPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.RegisteredFloatModifierComparisonOperatorPrerequisite` | `Target`, `OverridePath`, `TargetGuid`, `BaseValue`, `CompareValue`, `ComparisonOperatorType`, `Variant` |
| `RetaliationMissionPq` | `Xenonauts.Strategy.Data.Prerequisites.RetaliationMissionPrerequisite` | `Count`, `Variant` |
| `ScribanPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.ScribanPrerequisite` | `Value`, `Variant` |
| `StateComponentPq` | `Xenonauts.Strategy.Data.Prerequisites.StateComponentPrerequisite` | `Target`, `Value`, `Variant` |
| `StrategyInventorySlotTypeComponentPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.StrategyInventorySlotTypeComponentPrerequisite` | `Target`, `Variant` |
| `StrikeTeamHasEmptySlotPq` | `Xenonauts.Strategy.Data.Prerequisites.StrikeTeamHasEmptySlotPrerequisite` | `Variant` |
| `StrikeTeamIsEmptyPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.StrikeTeamIsEmptyPrerequisite` | `Variant` |
| `StrikeTeamMechanicalMembersLimitPq` | `Strategy.Data.Prerequisites.BinaryArgs.StrikeTeamMechanicalMembersLimitPrerequisite` | `Limit`, `Variant` |
| `SuccessPq` | `Xenonauts.Strategy.Data.Prerequisites.SuccessPrerequisite` | `Variant` |
| `SupporterFSMPq` | `Xenonauts.Strategy.Data.Prerequisites.SupporterStateMachinePrerequisite` | `State`, `Variant` |
| `VariablePersonnelCapacityPq` | `Xenonauts.Strategy.Data.Prerequisites.VariablePersonnelCapacityPrerequisite` | `Variant` |
| `WithinRangeOfGoalPrerequisite` | `Xenonauts.Strategy.Data.Prerequisites.WithinRangeOfGoalPrerequisite` | `DistanceThreshold`, `Variant` |
