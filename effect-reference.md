# Effects Reference

This reference documents all entity effect types (`IEntityEffect`) available in Xenonauts 2. Effects define what happens when a project completes, an event triggers, or an action resolves.

**How to use:** Effects appear in template `_components` arrays, typically inside an `EffectsComponent` or as part of a project's completion effects. Each effect uses a `$t` type key.

**Total:** 80 effect types.

> For practical examples of effects in project templates, see [[Research & Engineering Projects|content-adding_projects]].

| Key (`$t`) | Full Type | Fields |
|-------------|-----------|--------|
| `ActionEffect` | `Xenonauts.Strategy.Data.EntityEffects.ActionEffect` | — |
| `AddComponentEf` | `Xenonauts.Strategy.Data.EntityEffects.AddComponentEntityEffect` | `Value` |
| `AddItemToGeoBaseRequisitionEffect` | `Xenonauts.Strategy.Data.AddItemToGeoBaseRequisitionEffect` | `Quantity`, `Item`, `SlotType` |
| `ADelegateEffect` | `Xenonauts.Strategy.Data.ADelegateEffect` | `selector`, `effects` |
| `AManyDelegateEffect` | `Xenonauts.Strategy.Data.AManyDelegateEffect` | `selector`, `effects` |
| `ApplyInventoryTemplateEffect` | `Xenonauts.Strategy.Data.EntityEffects.ApplyInventoryTemplateEffect` | — |
| `ApplyTemplateEffect` | `Xenonauts.Strategy.Data.EntityEffects.ApplyTemplateEffect` | `Template` |
| `ArgsDelegateEffect` | `Xenonauts.Strategy.Data.EntityEffects.ArgsDelegateEffect` | `ArgIdx`, `Effects` |
| `BinaryArgsDelegateEffect` | `Strategy.Data.EntityEffects.BinaryArgsDelegateEffect` | `Arg0Selector`, `Arg1Selector`, `Effect` |
| `CancelBuildAircraftEffect` | `Xenonauts.Strategy.Data.EntityEffects.CancelBuildAircraftEffect` | — |
| `CreateActivityEffect` | `Xenonauts.Strategy.Data.EntityEffects.CreateActivityEffect` | `Key`, `TemplateRef`, `Resources` |
| `CreateMissionEffect` | `Xenonauts.Strategy.Data.EntityEffects.CreateMissionEffect` | `DefinitionRef`, `SpawnRuleOverride` |
| `CreatePersonnelSlotEffect` | `Xenonauts.Strategy.Data.EntityEffects.CreatePersonnelSlotEffect` | `PersonnelSlotTemplate`, `Quantity` |
| `CreateTemplateEffect` | `Xenonauts.Strategy.Data.EntityEffects.CreateTemplateEffect` | `CopyComponentTypes`, `Link`, `TemplateRef` |
| `CustomMessageEffect` | `Xenonauts.Strategy.Data.CustomMessageEffect` | `Icon`, `Description`, `IsVisible`, `Tags`, `Effect` |
| `DebitPrerequisitesEffect` | `Xenonauts.Strategy.Data.EntityEffects.DebitPrerequisitesEffect` | — |
| `DeleteEffect` | `Xenonauts.Strategy.Data.EntityEffects.DeleteEffect` | `DeleteInFrames` |
| `DeltaBoolValueEffect` | `Xenonauts.Strategy.Data.EntityEffects.DeltaBoolValueEffect` | `ComponentType`, `Value` |
| `DeltaCashMissionEffect` | `Strategy.Data.DeltaCashMissionEffect` | `_value`, `Value`, `IsVisible`, `Tags` |
| `DeltaDLEEffect` | `Xenonauts.Strategy.Data.EntityEffects.DeltaDLEEffect` | `Operation`, `Value` |
| `DeltaDoomsdayCounterMissionEffect` | `Strategy.Data.DeltaDoomsdayCounterMissionEffect` | `_value`, `Value`, `IsVisible`, `Tags` |
| `DeltaEnumEffect` | `Xenonauts.Strategy.Data.EntityEffects.DeltaEnumEffect` | `ComponentType`, `Value`, `OperationType` |
| `DeltaFloatValueEffect` | `Xenonauts.Strategy.Data.EntityEffects.DeltaFloatValueEffect` | `ComponentType`, `OperationType`, `Value`, `Rounding` |
| `DeltaGlobalRegionalRelationsMissionEffect` | `Strategy.Data.DeltaGlobalRegionalRelationsMissionEffect` | `_value`, `Value`, `IsVisible`, `Tags` |
| `DeltaIntValueEffect` | `Xenonauts.Strategy.Data.EntityEffects.DeltaIntValueEffect` | `ComponentType`, `OperationType`, `Value` |
| `DeltaItemEffect` | `Xenonauts.Strategy.Data.DeltaItemEffect` | `Quantity`, `Rounding`, `Item`, `SlotType` |
| `DeltaLocalRegionalInfiltrationMissionEffect` | `Strategy.Data.DeltaLocalRegionalInfiltrationMissionEffect` | `_value`, `Value`, `IsVisible`, `Tags` |
| `DeltaLocalRegionalRelationsMissionEffect` | `Strategy.Data.DeltaLocalRegionalRelationsMissionEffect` | `_value`, `Value`, `IsVisible`, `Tags` |
| `DeltaOffsetScheduledTask` | `Xenonauts.Strategy.Data.EntityEffects.DeltaOffsetScheduledTask` | `Taxonomy`, `Operation`, `Delta` |
| `DeltaProgressInActorRequisitionEffect` | `Xenonauts.Strategy.Data.EntityEffects.DeltaProgressInActorRequisitionEffect` | `Attribute`, `Value` |
| `DeltaRangeEffect` | `Xenonauts.Strategy.Data.EntityEffects.DeltaRangeEffect` | `ComponentType`, `OperationType`, `Minimum`, `MinimumRounding`, `Value`, `ValueRounding`, `Maximum`, `MaximumRounding` |
| `DeltaSpeciesDamageModifiersEffect` | `Xenonauts.Strategy.Data.EntityEffects.MainBase.DeltaSpeciesDamageModifiersEffect` | `Species`, `Minimum`, `Maximum`, `Value` |
| `DeltaTimelineCounterEffect` | `Xenonauts.Strategy.Data.EntityEffects.DeltaTimelineCounterEffect` | `Identifier`, `Minimum`, `Maximum`, `Value` |
| `EffectModifierEffect` | `Xenonauts.Strategy.Data.EffectModifierEffect` | `SourceSelector`, `TargetSelector`, `UniqueKeyOverride`, `Modifier` |
| `EntityModifierEffect` | `Xenonauts.Strategy.Data.EntityModifierEffect` | `SourceSelector`, `TargetSelector`, `UniqueKeyOverride`, `Modifier` |
| `EventEffect` | `Xenonauts.Strategy.Data.EntityEffects.EventEffect` | `Event`, `IsHandle` |
| `FinishBuildAircraftEffect` | `Xenonauts.Strategy.Data.EntityEffects.FinishBuildAircraftEffect` | — |
| `ForwardBinaryArgsEffect` | `Xenonauts.Strategy.Data.EntityEffects.ForwardBinaryArgsEffect` | `Forward`, `Effects` |
| `GenerateActorEffect` | `Xenonauts.Strategy.Data.EntityEffects.GenerateActorEffect` | `Quantity`, `TemplateRef`, `Randomize` |
| `GenerateAndRecruitActorEffect` | `Xenonauts.Strategy.Data.EntityEffects.GenerateAndRecruitActorEffect` | `Quantity`, `TemplateRef`, `IgnoreCost`, `Delayed`, `Randomize` |
| `LogEffect` | `Xenonauts.Strategy.Data.EntityEffects.LogEffect` | `Level`, `Message` |
| `ModifierEffect` | `Xenonauts.Strategy.Data.ModifierEffect` | `SourceSelector`, `Target`, `UniqueKeyOverride`, `Modifier` |
| `NullOperatorEffect` | `Xenonauts.Strategy.Data.EntityEffects.NullOperatorEffect` | — |
| `OddmentTableEf` | `Xenonauts.Strategy.Data.EntityEffects.OddmentTableEntityEffect` | `Value` |
| `ParameterizedEffect` | `Xenonauts.Strategy.Data.EntityEffects.ParameterizedEffect` | `Icon`, `Description`, `IsVisible`, `Tags`, `Target`, `Overridables` |
| `PlayAudioClipEffect` | `Xenonauts.Strategy.Data.EntityEffects.PlayAudioClipEffect` | `AudioClip`, `AudioMaterial`, `Position`, `FadeIn`, `FadeOut` |
| `PqClockStepEffect` | `Strategy.Data.EntityEffects.PrerequisiteClockStepEffect` | `Key`, `Active`, `Repeatable`, `ClockStep`, `Prerequisite`, `SuccessEffects`, `FailureEffects` |
| `PqEffect` | `Xenonauts.Strategy.Data.EntityEffects.PrerequisiteEffect` | `Active`, `Prerequisite`, `SuccessEffects`, `FailureEffects` |
| `PrerequisiteModifierEffect` | `Xenonauts.Strategy.Data.PrerequisiteModifierEffect` | `SourceSelector`, `TargetSelector`, `UniqueKeyOverride`, `Modifier` |
| `ReferenceEffect` | `Xenonauts.Strategy.Data.EntityEffects.ReferenceEffect` | `Guid`, `Target`, `ActiveOverride`, `IconOverride`, `DescriptionOverride`, `IsVisibleOverride`, `TagsOverride`, `Overrides` |
| `RegisterKnownAliensEffect` | `Xenonauts.Strategy.Data.RegisterKnownAliensEffect` | `Species`, `Rank` |
| `RemoveComponentEntityEffect` | `Xenonauts.Strategy.Data.EntityEffects.RemoveComponentEntityEffect` | — |
| `RemoveKeyedSpriteEffect` | `Common.Components.RemoveKeyedSpriteEffect` | `Key` |
| `RemoveKeyedTextEffect` | `Common.Components.RemoveKeyedTextEffect` | `Key` |
| `RemovePersonnelSlotsEffect` | `Xenonauts.Strategy.Data.RemovePersonnelSlotsEffect` | — |
| `RevertEffect` | `Xenonauts.Strategy.Data.EntityEffects.RevertEffect` | `Effect` |
| `ScheduleTaskEffect` | `Xenonauts.Strategy.Data.EntityEffects.ScheduleTaskEffect` | `Taxonomy`, `Task` |
| `ScribanEffect` | `Xenonauts.Strategy.Data.EntityEffects.ScribanEffect` | `Value` |
| `SetDetectableEf` | `Strategy.Data.EntityEffects.SetDetectableEntityEffect` | `DetectionLayer`, `IsDetected`, `IsPermanent`, `IsSticky`, `IsQuantum` |
| `SetKeyedSpriteEffect` | `Common.Components.SetKeyedSpriteEffect` | `Key`, `Value` |
| `SetKeyedTextEffect` | `Common.Components.SetKeyedTextEffect` | `Key`, `Value` |
| `ShowDetailedGeoscapeModalEffect` | `Xenonauts.Strategy.Data.EntityEffects.ShowDetailedGeoscapeModalEffect` | `Portrait`, `Title`, `Heading`, `SubHeading`, `Description`, `InterruptTime` |
| `ShowDialogEffect` | `Xenonauts.Strategy.Data.EntityEffects.ShowDialogEffect` | `Title`, `Description`, `Buttons`, `DialogTimeout` |
| `ShowGenericGeoscapeModalEffect` | `Xenonauts.Strategy.Data.EntityEffects.ShowGenericGeoscapeModalEffect` | `Title`, `Description`, `InterruptTime` |
| `ShowSIntroEffect` | `Xenonauts.Strategy.Data.EntityEffects.ShowStrategyIntroEffect` | — |
| `ShowUFODelegationEffect` | `Xenonauts.Strategy.Data.EntityEffects.ShowUFODelegationEffect` | `UFO` |
| `SpawnAnomalyEffect` | `Xenonauts.Strategy.Data.EntityEffects.SpawnAnomalyEffect` | `AnomalySeverity`, `AnomalyType`, `MaxSpawns`, `SpawnRule`, `Group`, `Tag` |
| `SpawnAnomalyMissionEffect` | `Strategy.Data.SpawnAnomalyMissionEffect` | `SpawnChance`, `AnomalyType`, `AnomalySeverity`, `CapSpawns`, `SpawnRule`, `IsVisible`, `Tags` |
| `StartBuildAircraftEffect` | `Xenonauts.Strategy.Data.EntityEffects.StartBuildAircraftEffect` | `AircraftType` |
| `TriggerActivityStateMachineEffect` | `Xenonauts.Strategy.Data.EntityEffects.TriggerActivityStateMachineEffect` | `Trigger`, `Args` |
| `TriggerAircraftFSMEffect` | `Xenonauts.Strategy.Data.EntityEffects.TriggerAircraftStateMachineEffect` | `Trigger`, `Args` |
| `TriggerBuildingStateMachineEffect` | `Xenonauts.Strategy.Data.EntityEffects.TriggerBuildingStateMachineEffect` | `Trigger`, `Args` |
| `TriggerHumanActorAssignmentStateMachineEffect` | `Xenonauts.Strategy.Data.EntityEffects.TriggerHumanActorAssignmentStateMachineEffect` | `Trigger`, `Args` |
| `TriggerMechanicalActorAssignmentStateMachineEffect` | `Xenonauts.Strategy.Data.EntityEffects.TriggerMechanicalActorAssignmentStateMachineEffect` | `Trigger`, `Args` |
| `TriggerProjectStateMachineEffect` | `Xenonauts.Strategy.Data.EntityEffects.TriggerProjectStateMachineEffect` | `Trigger`, `Args` |
| `TriggerStateMissionEffect` | `Xenonauts.Strategy.Data.EntityEffects.TriggerStateMissionEffect` | `Trigger` |
| `TriggerSupporterFSMEffect` | `Xenonauts.Strategy.Data.EntityEffects.TriggerSupporterStateMachineEffect` | `Trigger`, `Args` |
| `UnScheduleTaskEffect` | `Xenonauts.Strategy.Data.EntityEffects.UnScheduleTaskEffect` | `Taxonomy` |
| `UpgradeBuildingEffect` | `Xenonauts.Strategy.Data.UpgradeBuildingEffect` | `From`, `To` |
| `UpgradeItemsEffect` | `Xenonauts.Strategy.Data.UpgradeItemsEffect` | `From`, `To` |
