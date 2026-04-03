# Effects Reference

This reference documents all entity effect types (`IEntityEffect`) available in Xenonauts 2. Effects define what happens when a project completes, an event triggers, or an action resolves.

**How to use:** Effects appear in template `_components` arrays, typically inside an `EffectsComponent` or as part of a project's completion effects. Each effect uses a `$t` type key.

**Total:** 80 effect types.

> For practical examples of effects in project templates, see [[Research & Engineering Projects|content-adding_projects]].

| Key (`$t`) | Full Type | Fields | Description |
|-------------|-----------|--------|-------------|
| `ActionEffect` | `Xenonauts.Strategy.Data.EntityEffects.ActionEffect` | — | Invokes a static code action on the target entity. |
| `AddComponentEf` | `Xenonauts.Strategy.Data.EntityEffects.AddComponentEntityEffect` | `Value` | Adds a component to the target entity. |
| `AddItemToGeoBaseRequisitionEffect` | `Xenonauts.Strategy.Data.AddItemToGeoBaseRequisitionEffect` | `Quantity`, `Item`, `SlotType` | Adds items to a future base's requisition stores. |
| `ADelegateEffect` | `Xenonauts.Strategy.Data.ADelegateEffect` | `selector`, `effects` | Redirects effects to a single entity chosen by the selector. |
| `AManyDelegateEffect` | `Xenonauts.Strategy.Data.AManyDelegateEffect` | `selector`, `effects` | Redirects effects to all entities matched by the selector. |
| `ApplyInventoryTemplateEffect` | `Xenonauts.Strategy.Data.EntityEffects.ApplyInventoryTemplateEffect` | — | Populates an inventory from its inventory template. |
| `ApplyTemplateEffect` | `Xenonauts.Strategy.Data.EntityEffects.ApplyTemplateEffect` | `Template` | Merges a template's components onto the target entity. |
| `ArgsDelegateEffect` | `Xenonauts.Strategy.Data.EntityEffects.ArgsDelegateEffect` | `ArgIdx`, `Effects` | Delegates child effects to a specific positional argument. |
| `BinaryArgsDelegateEffect` | `Strategy.Data.EntityEffects.BinaryArgsDelegateEffect` | `Arg0Selector`, `Arg1Selector`, `Effect` | Selects two entities via selectors and applies a binary effect. |
| `CancelBuildAircraftEffect` | `Xenonauts.Strategy.Data.EntityEffects.CancelBuildAircraftEffect` | — | Cancels an in-progress aircraft build and disbands it. |
| `CreateActivityEffect` | `Xenonauts.Strategy.Data.EntityEffects.CreateActivityEffect` | `Key`, `TemplateRef`, `Resources` | Creates a new activity from a template on a mission. |
| `CreateMissionEffect` | `Xenonauts.Strategy.Data.EntityEffects.CreateMissionEffect` | `DefinitionRef`, `SpawnRuleOverride` | Creates a new mission from the specified definition. |
| `CreatePersonnelSlotEffect` | `Xenonauts.Strategy.Data.EntityEffects.CreatePersonnelSlotEffect` | `PersonnelSlotTemplate`, `Quantity` | Adds personnel slots to a building. |
| `CreateTemplateEffect` | `Xenonauts.Strategy.Data.EntityEffects.CreateTemplateEffect` | `CopyComponentTypes`, `Link`, `TemplateRef` | Instantiates a new entity from a template in the world. |
| `CustomMessageEffect` | `Xenonauts.Strategy.Data.CustomMessageEffect` | `Icon`, `Description`, `IsVisible`, `Tags`, `Effect` | Wraps an effect with a custom display message for the UI. |
| `DebitPrerequisitesEffect` | `Xenonauts.Strategy.Data.EntityEffects.DebitPrerequisitesEffect` | — | Deducts the target entity's prerequisite costs. |
| `DeleteEffect` | `Xenonauts.Strategy.Data.EntityEffects.DeleteEffect` | `DeleteInFrames` | Deletes the target entity, optionally after a delay in frames. |
| `DeltaBoolValueEffect` | `Xenonauts.Strategy.Data.EntityEffects.DeltaBoolValueEffect` | `ComponentType`, `Value` | Sets a boolean component value on the target entity. |
| `DeltaCashMissionEffect` | `Strategy.Data.DeltaCashMissionEffect` | `_value`, `Value`, `IsVisible`, `Tags` | Modifies the player's cash by the specified amount. |
| `DeltaDLEEffect` | `Xenonauts.Strategy.Data.EntityEffects.DeltaDLEEffect` | `Operation`, `Value` | Adds, removes, or sets a data-loaded enum component value. |
| `DeltaDoomsdayCounterMissionEffect` | `Strategy.Data.DeltaDoomsdayCounterMissionEffect` | `_value`, `Value`, `IsVisible`, `Tags` | Modifies the global doomsday counter by the specified amount. |
| `DeltaEnumEffect` | `Xenonauts.Strategy.Data.EntityEffects.DeltaEnumEffect` | `ComponentType`, `Value`, `OperationType` | Modifies an enum component value using the specified operation. |
| `DeltaFloatValueEffect` | `Xenonauts.Strategy.Data.EntityEffects.DeltaFloatValueEffect` | `ComponentType`, `OperationType`, `Value`, `Rounding` | Modifies a float component value using the specified operation. |
| `DeltaGlobalRegionalRelationsMissionEffect` | `Strategy.Data.DeltaGlobalRegionalRelationsMissionEffect` | `_value`, `Value`, `IsVisible`, `Tags` | Modifies relations in all regions by the specified amount. |
| `DeltaIntValueEffect` | `Xenonauts.Strategy.Data.EntityEffects.DeltaIntValueEffect` | `ComponentType`, `OperationType`, `Value` | Modifies an integer component value using the specified operation. |
| `DeltaItemEffect` | `Xenonauts.Strategy.Data.DeltaItemEffect` | `Quantity`, `Rounding`, `Item`, `SlotType` | Adds or removes a quantity of an item in an inventory. |
| `DeltaLocalRegionalInfiltrationMissionEffect` | `Strategy.Data.DeltaLocalRegionalInfiltrationMissionEffect` | `_value`, `Value`, `IsVisible`, `Tags` | Modifies the local region's infiltration level. |
| `DeltaLocalRegionalRelationsMissionEffect` | `Strategy.Data.DeltaLocalRegionalRelationsMissionEffect` | `_value`, `Value`, `IsVisible`, `Tags` | Modifies the local region's relations by the specified amount. |
| `DeltaOffsetScheduledTask` | `Xenonauts.Strategy.Data.EntityEffects.DeltaOffsetScheduledTask` | `Taxonomy`, `Operation`, `Delta` | Adds or subtracts time from a scheduled task's duration. |
| `DeltaProgressInActorRequisitionEffect` | `Xenonauts.Strategy.Data.EntityEffects.DeltaProgressInActorRequisitionEffect` | `Attribute`, `Value` | Modifies progress on an attribute for actors in a hiring pool. |
| `DeltaRangeEffect` | `Xenonauts.Strategy.Data.EntityEffects.DeltaRangeEffect` | `ComponentType`, `OperationType`, `Minimum`, `MinimumRounding`, `Value`, `ValueRounding`, `Maximum`, `MaximumRounding` | Modifies a range component's min, value, and max fields. |
| `DeltaSpeciesDamageModifiersEffect` | `Xenonauts.Strategy.Data.EntityEffects.MainBase.DeltaSpeciesDamageModifiersEffect` | `Species`, `Minimum`, `Maximum`, `Value` | Adjusts damage modifier range values for a given species. |
| `DeltaTimelineCounterEffect` | `Xenonauts.Strategy.Data.EntityEffects.DeltaTimelineCounterEffect` | `Identifier`, `Minimum`, `Maximum`, `Value` | Adjusts a named timeline counter's range values. |
| `EffectModifierEffect` | `Xenonauts.Strategy.Data.EffectModifierEffect` | `SourceSelector`, `TargetSelector`, `UniqueKeyOverride`, `Modifier` | Registers a modifier on another effect. |
| `EntityModifierEffect` | `Xenonauts.Strategy.Data.EntityModifierEffect` | `SourceSelector`, `TargetSelector`, `UniqueKeyOverride`, `Modifier` | Registers a modifier on a target entity. |
| `EventEffect` | `Xenonauts.Strategy.Data.EntityEffects.EventEffect` | `Event`, `IsHandle` | Fires a named game event, optionally as a handled event. |
| `FinishBuildAircraftEffect` | `Xenonauts.Strategy.Data.EntityEffects.FinishBuildAircraftEffect` | — | Completes an aircraft build and marks it as done. |
| `ForwardBinaryArgsEffect` | `Xenonauts.Strategy.Data.EntityEffects.ForwardBinaryArgsEffect` | `Forward`, `Effects` | Forwards one of two binary arguments to child effects. |
| `GenerateActorEffect` | `Xenonauts.Strategy.Data.EntityEffects.GenerateActorEffect` | `Quantity`, `TemplateRef`, `Randomize` | Generates new actors and adds them to the hiring pool. |
| `GenerateAndRecruitActorEffect` | `Xenonauts.Strategy.Data.EntityEffects.GenerateAndRecruitActorEffect` | `Quantity`, `TemplateRef`, `IgnoreCost`, `Delayed`, `Randomize` | Generates new actors and immediately recruits them to a base. |
| `LogEffect` | `Xenonauts.Strategy.Data.EntityEffects.LogEffect` | `Level`, `Message` | Writes a message to the game log at the specified level. |
| `ModifierEffect` | `Xenonauts.Strategy.Data.ModifierEffect` | `SourceSelector`, `Target`, `UniqueKeyOverride`, `Modifier` | Registers a modifier on a target identified by GUID. |
| `NullOperatorEffect` | `Xenonauts.Strategy.Data.EntityEffects.NullOperatorEffect` | — | Does nothing; used as a placeholder or default effect. |
| `OddmentTableEf` | `Xenonauts.Strategy.Data.EntityEffects.OddmentTableEntityEffect` | `Value` | Randomly picks and applies one effect from a weighted table. |
| `ParameterizedEffect` | `Xenonauts.Strategy.Data.EntityEffects.ParameterizedEffect` | `Icon`, `Description`, `IsVisible`, `Tags`, `Target`, `Overridables` | Wraps an effect with overridable parameters and UI metadata. |
| `PlayAudioClipEffect` | `Xenonauts.Strategy.Data.EntityEffects.PlayAudioClipEffect` | `AudioClip`, `AudioMaterial`, `Position`, `FadeIn`, `FadeOut` | Plays a one-shot audio clip with optional fade curves. |
| `PqClockStepEffect` | `Strategy.Data.EntityEffects.PrerequisiteClockStepEffect` | `Key`, `Active`, `Repeatable`, `ClockStep`, `Prerequisite`, `SuccessEffects`, `FailureEffects` | Checks a prerequisite on a clock step and branches effects. |
| `PqEffect` | `Xenonauts.Strategy.Data.EntityEffects.PrerequisiteEffect` | `Active`, `Prerequisite`, `SuccessEffects`, `FailureEffects` | Checks a prerequisite and runs success or failure effects. |
| `PrerequisiteModifierEffect` | `Xenonauts.Strategy.Data.PrerequisiteModifierEffect` | `SourceSelector`, `TargetSelector`, `UniqueKeyOverride`, `Modifier` | Registers a modifier on a target prerequisite. |
| `ReferenceEffect` | `Xenonauts.Strategy.Data.EntityEffects.ReferenceEffect` | `Guid`, `Target`, `ActiveOverride`, `IconOverride`, `DescriptionOverride`, `IsVisibleOverride`, `TagsOverride`, `Overrides` | References and applies a shared effect asset with overrides. |
| `RegisterKnownAliensEffect` | `Xenonauts.Strategy.Data.RegisterKnownAliensEffect` | `Species`, `Rank` | Registers an alien species and rank as known to the player. |
| `RemoveComponentEntityEffect` | `Xenonauts.Strategy.Data.EntityEffects.RemoveComponentEntityEffect` | — | Removes a component type from the target entity. |
| `RemoveKeyedSpriteEffect` | `Common.Components.RemoveKeyedSpriteEffect` | `Key` | Removes a keyed sprite entry from the entity. |
| `RemoveKeyedTextEffect` | `Common.Components.RemoveKeyedTextEffect` | `Key` | Removes a keyed text entry from the entity. |
| `RemovePersonnelSlotsEffect` | `Xenonauts.Strategy.Data.RemovePersonnelSlotsEffect` | — | Removes and destroys all personnel slots from a building. |
| `RevertEffect` | `Xenonauts.Strategy.Data.EntityEffects.RevertEffect` | `Effect` | Reverts the wrapped effect instead of applying it. |
| `ScheduleTaskEffect` | `Xenonauts.Strategy.Data.EntityEffects.ScheduleTaskEffect` | `Taxonomy`, `Task` | Schedules a task on the geoscape scheduler. |
| `ScribanEffect` | `Xenonauts.Strategy.Data.EntityEffects.ScribanEffect` | `Value` | Evaluates a Scriban template script as an effect. |
| `SetDetectableEf` | `Strategy.Data.EntityEffects.SetDetectableEntityEffect` | `DetectionLayer`, `IsDetected`, `IsPermanent`, `IsSticky`, `IsQuantum` | Sets detection state properties on a detectable entity. |
| `SetKeyedSpriteEffect` | `Common.Components.SetKeyedSpriteEffect` | `Key`, `Value` | Sets a keyed sprite entry on the entity. |
| `SetKeyedTextEffect` | `Common.Components.SetKeyedTextEffect` | `Key`, `Value` | Sets a keyed text entry on the entity. |
| `ShowDetailedGeoscapeModalEffect` | `Xenonauts.Strategy.Data.EntityEffects.ShowDetailedGeoscapeModalEffect` | `Portrait`, `Title`, `Heading`, `SubHeading`, `Description`, `InterruptTime` | Shows a detailed geoscape modal with portrait and text. |
| `ShowDialogEffect` | `Xenonauts.Strategy.Data.EntityEffects.ShowDialogEffect` | `Title`, `Description`, `Buttons`, `DialogTimeout` | Shows a dialog box with buttons the player can choose from. |
| `ShowGenericGeoscapeModalEffect` | `Xenonauts.Strategy.Data.EntityEffects.ShowGenericGeoscapeModalEffect` | `Title`, `Description`, `InterruptTime` | Shows a simple geoscape modal with title and description. |
| `ShowSIntroEffect` | `Xenonauts.Strategy.Data.EntityEffects.ShowStrategyIntroEffect` | — | Shows the strategy intro cinematic/conversation modal. |
| `ShowUFODelegationEffect` | `Xenonauts.Strategy.Data.EntityEffects.ShowUFODelegationEffect` | `UFO` | Shows the UFO delegation modal for a specified UFO type. |
| `SpawnAnomalyEffect` | `Xenonauts.Strategy.Data.EntityEffects.SpawnAnomalyEffect` | `AnomalySeverity`, `AnomalyType`, `MaxSpawns`, `SpawnRule`, `Group`, `Tag` | Spawns an anomaly mission with the given type and severity. |
| `SpawnAnomalyMissionEffect` | `Strategy.Data.SpawnAnomalyMissionEffect` | `SpawnChance`, `AnomalyType`, `AnomalySeverity`, `CapSpawns`, `SpawnRule`, `IsVisible`, `Tags` | Rolls a spawn chance and creates an anomaly mission on success. |
| `StartBuildAircraftEffect` | `Xenonauts.Strategy.Data.EntityEffects.StartBuildAircraftEffect` | `AircraftType` | Starts building an aircraft of the specified type in a hangar. |
| `TriggerActivityStateMachineEffect` | `Xenonauts.Strategy.Data.EntityEffects.TriggerActivityStateMachineEffect` | `Trigger`, `Args` | Sends a trigger to the target's activity state machine. |
| `TriggerAircraftFSMEffect` | `Xenonauts.Strategy.Data.EntityEffects.TriggerAircraftStateMachineEffect` | `Trigger`, `Args` | Sends a trigger to the target's aircraft state machine. |
| `TriggerBuildingStateMachineEffect` | `Xenonauts.Strategy.Data.EntityEffects.TriggerBuildingStateMachineEffect` | `Trigger`, `Args` | Sends a trigger to the target's building state machine. |
| `TriggerHumanActorAssignmentStateMachineEffect` | `Xenonauts.Strategy.Data.EntityEffects.TriggerHumanActorAssignmentStateMachineEffect` | `Trigger`, `Args` | Sends a trigger to a human actor's assignment state machine. |
| `TriggerMechanicalActorAssignmentStateMachineEffect` | `Xenonauts.Strategy.Data.EntityEffects.TriggerMechanicalActorAssignmentStateMachineEffect` | `Trigger`, `Args` | Sends a trigger to a mechanical actor's assignment state machine. |
| `TriggerProjectStateMachineEffect` | `Xenonauts.Strategy.Data.EntityEffects.TriggerProjectStateMachineEffect` | `Trigger`, `Args` | Sends a trigger to the target's project state machine. |
| `TriggerStateMissionEffect` | `Xenonauts.Strategy.Data.EntityEffects.TriggerStateMissionEffect` | `Trigger` | Sends a trigger to the state activity of a mission. |
| `TriggerSupporterFSMEffect` | `Xenonauts.Strategy.Data.EntityEffects.TriggerSupporterStateMachineEffect` | `Trigger`, `Args` | Sends a trigger to the target's supporter state machine. |
| `UnScheduleTaskEffect` | `Xenonauts.Strategy.Data.EntityEffects.UnScheduleTaskEffect` | `Taxonomy` | Removes a scheduled task by its taxonomy key. |
| `UpgradeBuildingEffect` | `Xenonauts.Strategy.Data.UpgradeBuildingEffect` | `From`, `To` | Upgrades a building's template from one version to another. |
| `UpgradeItemsEffect` | `Xenonauts.Strategy.Data.UpgradeItemsEffect` | `From`, `To` | Upgrades all instances of an item template to a new version. |
