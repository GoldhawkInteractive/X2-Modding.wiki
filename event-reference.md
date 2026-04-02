# Event Reference

This reference documents the event classes in the Xenonauts 2 codebase. Events are the primary mechanism for communication between systems in the Artitas ECS framework. They include Reports (notifications that something happened), Commands (requests for something to happen), and general Events.

**How this was generated:** Automated grep for `: Event`, `*Report`, and `*Command` classes across `Assets/Code/`. For the most up-to-date list, run:
```
grep -rn "class.*: Event" Assets/Code/ --include="*.cs"
grep -rn "class.*Report\b" Assets/Code/ --include="*.cs"
grep -rn "class.*Command\b" Assets/Code/ --include="*.cs"
```

**Key concept:** In the Artitas ECS, events are fired via `World.HandleEvent(new SomeEvent())` and received by systems that register handlers for that event type. Mods can both listen for events and fire new ones.

---

## Table of Contents

- [Save/Load Events](#saveload-events)
- [Lifecycle and Initialization Events](#lifecycle-and-initialization-events)
- [Strategy Events](#strategy-events)
  - [Time and Clock Events](#time-and-clock-events)
  - [Base Construction Events](#base-construction-events)
  - [Personnel Events](#personnel-events)
  - [Aircraft and Air Combat Events](#aircraft-and-air-combat-events)
  - [Geoscape Events](#geoscape-events)
  - [Mission and Objective Events](#mission-and-objective-events)
  - [Strategy Commands](#strategy-commands)
- [Ground Combat Events](#ground-combat-events)
  - [Turn and Round Events](#turn-and-round-events)
  - [Act Events (Movement, Actions)](#act-events-movement-actions)
  - [Combat Events (Damage, Projectiles)](#combat-events-damage-projectiles)
  - [Overwatch Events](#overwatch-events)
  - [Camera Events](#camera-events)
  - [Combatant Lifecycle Events](#combatant-lifecycle-events)
  - [UI Events](#ui-events)
  - [Objective Events](#objective-events)
  - [Animation Events](#animation-events)
  - [Ground Combat Commands](#ground-combat-commands)
- [Air Combat Events](#air-combat-events)
- [Common Events](#common-events)

---

## Save/Load Events

**Namespace:** `Xenonauts.Common.Events`
**File:** `Assets/Code/Screens/Common/Events/SaveGameEvents.cs`

These events control the save/load lifecycle. They are fired before and after save/load operations, allowing systems to prepare state or perform cleanup.

| Event | Base Class | Properties | Fired When |
|-------|-----------|------------|------------|
| `LoadSaveReport` | `Event` | _(abstract base)_ | Base class for all save/load reports |
| `PreSaveGameReport` | `LoadSaveReport` | _(none)_ | Just before the game state is serialized |
| `PostSaveGameReport` | `LoadSaveReport` | _(none)_ | After the game state has been serialized |
| `PreLoadGameReport` | `LoadSaveReport` | _(none)_ | Just before a saved game is deserialized |
| `PostLoadGameReport` | `LoadSaveReport` | _(none)_ | After a saved game has been deserialized |
| `LoadGameCommand` | `Event` | `bool ReinitializeRNGSeed`, `FileDescriptor SaveGameDescriptor` | When the player requests to load a game |
| `DeserializeSaveGameCommand` | `Event` | `bool reinitializeRNGSeed`, `FileDescriptor descriptor` | When the engine should deserialize a save into the current World |
| `ProcessSaveGameRequestsCommand` | `Event` | _(none)_ | Forces processing of all queued save requests (e.g., before quitting) |
| `SaveGameRequest` | `Event` | `Optional<string> name`, `SaveGameGroup group`, `Optional<DateTime> creationDateTime`, `Optional<WorldState> state` | When a save game is requested |
| `ReInitializedRNGReport` | `Event` | _(none)_ | After the RNG seed has been reinitialized |

---

## Lifecycle and Initialization Events

| Event | Base Class | Properties | Fired When |
|-------|-----------|------------|------------|
| `GameStartReport` | `Event` | `NewGameParameters parameters` | At the start of the first turn of a new game (fires once per campaign) |
| `DifficultyInitializationReport` | `Event` | _(difficulty settings)_ | When difficulty settings are initialized |
| `FootprintChangedReport` | `Event` | _(entity/footprint data)_ | When an entity's footprint changes on the board |
| `InvalidOperationEvent` | `Event` | _(error info)_ | When an invalid operation is attempted |
| `RegisterCampaignUpliftOperationCommand` | `Event` | _(operation data)_ | When registering a campaign uplift operation |

---

## Strategy Events

### Time and Clock Events

**Namespace:** `Xenonauts.Strategy.Events` / `Xenonauts.Strategy.Systems`

| Event | Base Class | Properties | Fired When |
|-------|-----------|------------|------------|
| `ClockStepReport` | `Event` | `ClockStep clockStep`, `DateTime now`, `TimeSpan interval` | Every clock step (the core strategy time tick) |
| `TimeControlCommand` | `Event` | _(time control state)_ | When time speed is changed (pause, 1x, 2x, etc.) |
| `TimeControlReport` | `Event` | _(time control state)_ | After time speed has changed |
| `GeoscapeTickReport` | `Event` | _(abstract base)_ | Base for geoscape tick reports |
| `PreGeoscapeTickReport` | `GeoscapeTickReport` | _(none)_ | Before a geoscape tick is processed |
| `PostGeoscapeTickReport` | `GeoscapeTickReport` | _(none)_ | After a geoscape tick is processed |

---

### Base Construction Events

**File:** `Assets/Code/Screens/Strategy/Events/BaseConstructionReport.cs`

| Event | Base Class | Properties | Fired When |
|-------|-----------|------------|------------|
| `BaseConstructionReport` | `Event` | _(construction data)_ | When a building construction state changes |
| `BaseStoresCapacityReport` | `Event` | _(capacity data)_ | When base stores capacity changes |
| `ProjectCompletedReport` | `Event` | _(project data)_ | When a research or engineering project completes |
| `GeoBaseDestroyedReport` | `Event` | _(base data)_ | When a geobase is destroyed |

---

### Personnel Events

| Event | Base Class | Properties | Fired When |
|-------|-----------|------------|------------|
| `PersonnelCommand` | `Event` | _(abstract base)_ | Base for personnel commands |
| `HirePersonnelCommand` | `PersonnelCommand` | _(hiring data)_ | When personnel are hired |
| `FirePersonnelCommand` | `PersonnelCommand` | _(firing data)_ | When personnel are fired |
| `XenonautRecruitedReport` | `Event` | _(actor data)_ | When a new xenonaut is recruited |
| `XenonautPromotedReport` | `Event` | _(promotion data)_ | When a xenonaut is promoted |
| `HiringPoolCommand` | `Event` | _(abstract base)_ | Base for hiring pool commands |
| `RefreshHiringPoolCommand` | `HiringPoolCommand` | _(pool data)_ | When the hiring pool should be refreshed |

---

### Aircraft and Air Combat Events

**File:** `Assets/Code/Screens/Strategy/Events/ACEvents.cs`

| Event | Base Class | Properties | Fired When |
|-------|-----------|------------|------------|
| `AirCombatReport` | `Event` | _(abstract base)_ | Base class for all air combat reports |
| `AirCombatProjectileCreatedReport` | `AirCombatReport` | `Entity Projectile` | When an air combat projectile is created |
| `AirCombatProjectileDestroyedReport` | `AirCombatReport` | `Entity Projectile`, `bool Explode`, `Vector3 ImpactPosition` | When a projectile is destroyed/impacts |
| `AirCombatActorStateReport` | `AirCombatReport` | `Entity Actor` | Abstract base for aircraft state changes |
| `AirCombatActorRetreatedReport` | `AirCombatActorStateReport` | `Entity Actor` | When an aircraft retreats from combat |
| `AirCombatActorDestroyedReport` | `AirCombatActorStateReport` | `Entity Actor` | When an aircraft is destroyed in combat |
| `AirCombatCommand` | `Event` | _(abstract base)_ | Base class for air combat commands |
| `StartAirCombatCommand` | `Event` | _(combat setup data)_ | When an air combat encounter starts |
| `EndAirCombatCommand` | `Event` | _(combat result data)_ | When an air combat encounter ends |
| `AircraftCreatedReport` | `Event` | _(aircraft data)_ | When a new aircraft entity is created |
| `AircraftSelectionReport` | `Event` | `Entity Player`, `Entity Target`, `bool Added` | When an aircraft is selected/deselected |
| `FuelReservesReport` | `Event` | _(abstract base)_ | Base for fuel status reports |
| `BingoFuelReservesReport` | `FuelReservesReport` | _(fuel data)_ | When an aircraft hits bingo fuel |
| `EmptyFuelReservesReport` | `FuelReservesReport` | _(fuel data)_ | When an aircraft runs out of fuel |

---

### Geoscape Events

| Event | Base Class | Properties | Fired When |
|-------|-----------|------------|------------|
| `GeoscapeZoomReport` | `Event` | _(zoom data)_ | When the geoscape zoom level changes |
| `GeoscapeMovementReport` | `Event` | _(none)_ | When geoscape movement occurs |
| `DetectionReport` | `Event` | _(detection data)_ | When something is detected on the geoscape |
| `GeoscapePickingReport` | `Picking2DReport` | _(picking data)_ | When the player picks something on the geoscape |
| `HighlightCommand` | `Event` | _(highlight data)_ | When a geoscape entity should be highlighted |
| `HighlightGeoRegionCommand` | `Event` | _(region data)_ | When a geo region should be highlighted |

---

### Mission and Objective Events

| Event | Base Class | Properties | Fired When |
|-------|-----------|------------|------------|
| `MissionStateReport` | `Event` | _(mission state)_ | When a mission state changes |
| `ProcessCombatResultsCommand` | `PromiseEvent` | _(combat results)_ | When combat results should be processed |
| `ShowTutorialBriefingDialogCommand` | `Event` | _(dialog data)_ | When a tutorial briefing dialog should be shown |
| `ShowTutorialNotificationCommand` | `Event` | _(notification data)_ | When a tutorial notification should appear |
| `StartGameOverCommand` | `Event` | _(game over data)_ | When the game over sequence should start |

---

### Strategy Commands

| Command | Base Class | Properties | Description |
|---------|-----------|------------|-------------|
| `CommandEvent` | `Event` | `string Description` | Abstract base for strategy action commands |
| `EndlessWarWaveCommand` | `Event` | _(abstract base)_ | Base for endless war wave commands |
| `TriggerEndlessWarWaveCommand` | `EndlessWarWaveCommand` | _(none)_ | Triggers an endless war wave |
| `CancelEndlessWarWaveCommand` | `EndlessWarWaveCommand` | _(none)_ | Cancels an endless war wave |
| `TriggerOrbitalBombardmentCommand` | `Event` | _(none)_ | Triggers an orbital bombardment |
| `ShowItemInArmoryCommand` | `Event` | _(item data)_ | Navigates to show an item in the armory |
| `ProcessAchievementsCommand` | `Event` | _(none)_ | Triggers achievement processing |
| `UnlockAchievementCommand` | `Event` | _(achievement data)_ | Unlocks an achievement |
| `IncSumAchievementStatCommand` | `Event` | _(stat data)_ | Increments an achievement stat |
| `SetMaxAchievementStatCommand` | `Event` | _(stat data)_ | Sets an achievement stat to a maximum value |

---

## Ground Combat Events

### Turn and Round Events

**File:** `Assets/Code/Screens/GroundCombat/Events/EntityActCommand.cs` and `AlienTurnEvents.cs`

| Event | Base Class | Properties | Fired When |
|-------|-----------|------------|------------|
| `RoundCommand` | `Event` | _(round data)_ | At the start of each round |
| `EntityActCommand` | `ActEvent` | _(act data, entity, conflict)_ | When an entity is commanded to perform an act |
| `AITurnEvent` | `Event` | _(abstract base)_ | Base for AI turn events |
| `AITurnStartEvent` | `AITurnEvent` | `Entity Player` | When the AI turn begins |
| `AITurnEndEvent` | `AITurnEvent` | _(none)_ | When the AI turn ends |
| `AICharacterTurnEvent` | `AITurnEvent` | `Entity Target` | Abstract base for individual AI character turns |
| `AICharacterStartedTurnEvent` | `AICharacterTurnEvent` | `Entity Target` | When an AI character begins its turn |
| `AICharacterEndedTurnEvent` | `AICharacterTurnEvent` | `Entity Target` | When an AI character ends its turn |
| `CommandLifecycleReport` | `Event` | _(lifecycle data)_ | Reports command lifecycle state changes |

---

### Act Events (Movement, Actions)

**File:** `Assets/Code/Screens/GroundCombat/Events/ActEvents.cs`

The act event hierarchy is the backbone of ground combat action reporting.

| Event | Base Class | Properties | Fired When |
|-------|-----------|------------|------------|
| `ActEvent` | `Event` | _(abstract base with entity/act data)_ | Base for all act events |
| `ActReportEvent` | `ActEvent` | _(reporting data)_ | Base for act report events |
| `InterruptibleActReportEvent` | `ActReportEvent` | `bool Interrupted` | Base for acts that can be interrupted |
| `MovingToReport` | `ActReportEvent` | _(movement data, source/target address)_ | While a unit is moving |
| `MovedToReport` | `InterruptibleActReportEvent` | _(movement data, source/target address)_ | When a unit has moved to a tile |
| `MovementStartedReport` | `ActReportEvent` | _(movement data)_ | When movement begins |
| `MovementFinishedReport` | `ActReportEvent` | _(movement data)_ | When movement completes |
| `FallFinishedReport` | `ActReportEvent` | _(fall data)_ | When a unit finishes falling |
| `FallImpactReport` | `ActReportEvent` | _(impact data)_ | When a falling unit hits the ground |
| `AbilityFinishedReport` | `ActReportEvent` | _(ability data)_ | When an ability finishes executing |
| `PositionTacticReport` | `ActReportEvent` | _(tactic data)_ | When a position tactic is applied |
| `PositionTacticGroupReport` | `ActReportEvent` | _(group tactic data)_ | When a group position tactic is applied |
| `TurnedToReport` | `InterruptibleActReportEvent` | _(direction data)_ | When a unit has turned to face a direction |
| `DoorOpenedReport` | `InterruptibleActReportEvent` | _(door data)_ | When a door is opened |
| `DoorClosedReport` | `InterruptibleActReportEvent` | _(door data)_ | When a door is closed |
| `CrouchedReport` | `InterruptibleActReportEvent` | _(stance data)_ | When a unit crouches |
| `UnCrouchedReport` | `InterruptibleActReportEvent` | _(stance data)_ | When a unit stands up |
| `CombatantDeathReport` | `ActReportEvent` | _(death data)_ | When a combatant dies |
| `PostCombatantDeathReport` | `ActReportEvent` | _(post-death data)_ | After death processing completes |
| `PostCombatantStunReport` | `ActReportEvent` | _(stun data)_ | After stun processing completes |
| `BleedingWoundsDamageReport` | `ActReportEvent` | _(bleed damage data)_ | When bleeding wounds deal damage |
| `SuppressedReport` | `ActReportEvent` | _(suppression data)_ | When a unit is suppressed |
| `BleedingWoundsReport` | `ActReportEvent` | _(bleed data)_ | When bleeding wounds are applied |
| `WeaponReloadStartedReport` | `ActReportEvent` | _(reload data)_ | When a weapon reload starts |
| `WeaponReloadFinishedReport` | `ActReportEvent` | _(reload data)_ | When a weapon reload completes |
| `SwitchedItemReport` | `ActReportEvent` | _(item data)_ | When an item is switched |
| `CombatantExtractedReport` | `ActReportEvent` | _(extraction data)_ | When a combatant is extracted |
| `FadeToWhiteEvent` | `Event` | _(fade data)_ | When the screen fades to white |
| `SpawnFXEvent` | `IEvent` | _(FX data)_ | When a visual effect should be spawned |

---

### Combat Events (Damage, Projectiles)

**Files:** `Assets/Code/Screens/GroundCombat/Events/ItemEvents/`

#### Projectile Events

| Event | Base Class | Properties | Fired When |
|-------|-----------|------------|------------|
| `ProjectileEvent` | `Event` | _(abstract, projectile data)_ | Base for projectile events |
| `ShotSequenceReport` | `Event` | _(abstract, sequence data)_ | Base for shot sequence events |
| `ShotSequenceStartReport` | `ShotSequenceReport` | _(none)_ | When a shot sequence begins |
| `ShotSequenceFinishedReport` | `ShotSequenceReport` | _(none)_ | When a shot sequence finishes |
| `ProjectileShotEvent` | `ProjectileEvent` | _(shot data)_ | When a projectile is fired |
| `ProjectileFinishedEvent` | `ProjectileEvent` | _(finish data)_ | When a projectile finishes its trajectory |
| `ProjectileImpactReport` | `ProjectileFinishedEvent` | _(impact data, implements IImpactReport)_ | When a projectile hits a target |
| `ProjectileMissEvent` | `ProjectileFinishedEvent` | _(miss data)_ | When a projectile misses |

#### Melee Events

| Event | Base Class | Properties | Fired When |
|-------|-----------|------------|------------|
| `MeleeEvent` | `Event` | _(abstract, melee data)_ | Base for melee events |
| `MeleeStartedEvent` | `MeleeEvent` | _(start data)_ | When a melee attack starts |
| `MeleeFinishedEvent` | `MeleeEvent` | _(finish data)_ | When a melee attack finishes |
| `MeleeImpactReport` | `MeleeFinishedEvent` | _(impact data, implements IImpactReport)_ | When a melee attack hits |
| `MeleeMissEvent` | `MeleeFinishedEvent` | _(miss data)_ | When a melee attack misses |

#### Explosion and Shockwave Events

| Event | Base Class | Properties | Fired When |
|-------|-----------|------------|------------|
| `EffectImpactReport` | `Event` | _(impact data, implements IImpactReport)_ | When a general effect impacts |
| `ExplosionReport` | `Event` | _(explosion data)_ | When an explosion occurs |
| `ShockwaveReport` | `Event` | _(shockwave data)_ | Base for shockwave events |
| `ShockwaveImpactReport` | `ShockwaveReport` | _(impact data, implements IImpactReport)_ | When a shockwave hits a target |
| `ShockwaveStartReport` | `ShockwaveReport` | _(start data)_ | When a shockwave starts expanding |
| `ShockwaveFinishReport` | `ShockwaveReport` | _(finish data)_ | When a shockwave finishes |
| `MindControlReport` | `Event` | _(mind control data)_ | When mind control is applied |

#### Stat and Damage Reports

| Event | Base Class | Properties | Fired When |
|-------|-----------|------------|------------|
| `StatChangeReport` | `Event` | _(stat change data)_ | When a combatant stat changes |
| `CheckResourcesUsedReport` | `ResourceUsed` | _(resource data)_ | When checking resource usage |
| `CheckResourcesUsedByAnotherActorReport` | `ResourceUsed` | _(resource data)_ | When checking resource usage by another actor |
| `MoraleEventReport` | `Event` | _(morale data)_ | When a morale change occurs |
| `InstantMoraleBreakReport` | `Event` | _(break data)_ | When an instant morale break happens |
| `StressEventReport` | `Event` | _(stress data)_ | When a stress event occurs |

---

### Overwatch Events

**File:** `Assets/Code/Screens/GroundCombat/Events/OverwatchEvent.cs`

| Event | Base Class | Properties | Fired When |
|-------|-----------|------------|------------|
| `OverwatchEvent` | `Event` | _(abstract base)_ | Base for all overwatch events |
| `OverwatchStartReport` | `OverwatchEvent` | _(overwatch data)_ | When overwatch mode activates |
| `OverwatchEndReport` | `OverwatchEvent` | _(overwatch data)_ | When overwatch mode deactivates |
| `OverwatchReactionsStartReport` | `OverwatchEvent` | _(reaction data)_ | When overwatch reactions begin processing |
| `OverwatchReactionsEndedReport` | `OverwatchEvent` | _(reaction data)_ | When overwatch reactions finish processing |
| `OverwatchReactionPerformedReport` | `OverwatchEvent` | _(reaction data)_ | When an overwatch reaction fires |
| `OverwatchReactionSelectedReport` | `OverwatchEvent` | _(reaction data, implements ITrackableCommand)_ | When an overwatch reaction is selected |
| `OverwatchReactionRequestCommand` | `OverwatchEvent` | _(request data)_ | When an overwatch reaction is requested |

---

### Camera Events

**File:** `Assets/Code/Screens/GroundCombat/Events/CameraEvents.cs`

| Event | Base Class | Properties | Fired When |
|-------|-----------|------------|------------|
| `CameraEvent` | `Event` | _(abstract base)_ | Base for all camera events |
| `CameraReport` | `CameraEvent` | _(abstract, camera data)_ | Base for camera reports |
| `CameraRegisteredReport` | `CameraReport` | _(camera data)_ | When a camera is registered |
| `CameraStateChangeReport` | `CameraReport` | _(state data)_ | When the camera state changes |
| `CameraCommand` | `CameraEvent` | _(abstract base)_ | Base for camera commands |
| `MoveByCameraCommand` | `CameraCommand` | _(move delta)_ | Move camera by an offset |
| `MoveToCameraCommand` | `CameraCommand` | _(target position)_ | Move camera to a position |
| `RotateByCameraCommand` | `CameraCommand` | _(rotation delta)_ | Rotate camera by an angle |
| `RotateToCameraCommand` | `CameraCommand` | _(target rotation)_ | Rotate camera to an angle |
| `ChangeCameraZoomLevelCommand` | `CameraCommand` | _(zoom level)_ | Change the camera zoom level |
| `ChangeFovCameraCommand` | `CameraCommand` | _(FOV value)_ | Change the camera field of view |
| `ShakeCameraCommand` | `CameraCommand` | _(shake parameters)_ | Shake the camera |
| `CameraTrackingEvent` | `Event` | _(abstract, tracking data)_ | Base for camera tracking events |
| `CameraTrackingActivationEvent` | `CameraTrackingEvent` | _(activation data)_ | When camera tracking activates |
| `CameraTrackingDeactivationEvent` | `CameraTrackingEvent` | _(deactivation data)_ | When camera tracking deactivates |
| `TweenCameraTrackingCommand` | `Event` | _(tween data)_ | When camera should tween to track something |

---

### Combatant Lifecycle Events

| Event | Base Class | Properties | Fired When |
|-------|-----------|------------|------------|
| `CombatantLifecycleEvent` | `Event` | `Entity Target`, `LifeStatusComponent.Status Status` | When a combatant's life status changes (alive, unconscious, dead) |
| `RecorderStatusEvent` | `Event` | _(recorder state)_ | When the action recorder status changes |
| `DecisionLayerReport` | `Event` | _(AI decision data)_ | When the AI makes a decision layer report |
| `TrackingHiddenActionEvent` | `Event` | _(tracking data)_ | When a hidden action is tracked |

---

### UI Events

**Files:** `Assets/Code/Screens/GroundCombat/Events/UIEvents/`

| Event | Base Class | Properties | Fired When |
|-------|-----------|------------|------------|
| `ShowCrosshairReport` | `Event` | _(crosshair data, implements IHasTimeUnitCost)_ | When a targeting crosshair should be shown |
| `DestroyCrosshairReport` | `Event` | _(crosshair data)_ | When a targeting crosshair should be destroyed |
| `ShowCostPreviewCommand` | `Event` | _(cost data, implements IHasTimeUnitCost)_ | When a TU cost preview should be shown |
| `HideCostPreviewCommand` | `Event` | _(none)_ | When the TU cost preview should be hidden |
| `RecalculateTUPenaltyCommand` | `Event` | _(penalty data)_ | When TU penalty should be recalculated |
| `UndoInventoryMovesCommand` | `Event` | _(undo data)_ | When inventory moves should be undone |
| `GCPlayerElementUITooltipCommand` | `Event` | _(tooltip data)_ | When a player element tooltip should show |
| `ObjectiveUIUpdateCommand` | `Event` | _(objective data)_ | When the objectives UI should update |
| `ActionInfoModeCommand` | `Event` | _(mode data)_ | When action info mode changes |
| `StartOrUpdateForcedFireModeCommand` | `Event` | _(fire mode data)_ | When forced fire mode starts or updates |
| `StopForcedFireModeCommand` | `Event` | _(none)_ | When forced fire mode stops |
| `ToggleCheatPanelCommand` | `Event` | _(toggle state)_ | When the debug cheat panel is toggled |
| `DisplayInventoryOperationRequest` | `Event` | _(request data)_ | When an inventory operation should be displayed |

---

### Objective Events

**Files:** `Assets/Code/Screens/GroundCombat/Events/ObjectiveEvent.cs` and `Systems/Objectives/`

| Event | Base Class | Properties | Fired When |
|-------|-----------|------------|------------|
| `ObjectiveEvent` | `Event` | _(objective data, implements IUIParameters)_ | When an objective state changes |
| `KingOfHillTurnsEvent` | `Event` | _(turns data)_ | When king-of-the-hill turn counter updates |
| `ItemInteractedReport` | `Event` | _(interaction data)_ | When an item is interacted with |
| `MissionEndReport` | `Event` | `IMissionOutcome Outcome`, `RecoveryRule RecoveryRule` | When a mission ends (victory, defeat, abort) |
| `VictoryReport` | `Event` | _(none)_ | When the player wins a ground combat |
| `PrereqObjectiveChangeReport` | `Event` | _(prerequisite data)_ | When a prerequisite objective changes |
| `ItemObjectiveCarrierChangeReport` | `Event` | _(carrier data)_ | When an item objective carrier changes |
| `ActManagerStatusChangeReport` | `Event` | _(status data)_ | When the act manager status changes |

#### Objective Report Classes

These use a generic base `ObjectiveReport<TRegister>` pattern:

| Event | Base Class | Description |
|-------|-----------|-------------|
| `EliminatePlayerObjectiveReport` | `ObjectiveReport<ObjectiveReportRegister>` | Elimination objective progress |
| `AbortCollectionMissionObjectiveReport` | `ObjectiveReport<ItemObjectiveReportRegister>` | Abort/collection mission objective progress |
| `ObjectInteractionReport` | `AbortCollectionMissionObjectiveReport` | Object interaction objective progress |
| `InsideRegionObjectiveReport` | `ObjectiveReport<InsideRegionObjectiveReportRegister>` | Inside-region objective progress |
| `EntityStatusObjectiveReport` | `ObjectiveReport<EntityStatusObjectiveReportRegister>` | Entity status objective progress |
| `CaptureEntityObjectiveReport` | `ObjectiveReport<ObjectiveReportRegister>` | Capture entity objective progress |
| `AbortMissionObjectiveReport` | `ObjectiveReport<AbortObjectiveReportRegister>` | Abort mission objective progress |
| `KingOfTheHillObjectiveReport` | `ObjectiveReport<KingOfTheHillObjectiveReportRegister>` | King-of-the-hill objective progress |

---

### Animation Events

**File:** `Assets/Code/Screens/GroundCombat/Events/AnimatorEvents.cs`

| Event | Base Class | Properties | Fired When |
|-------|-----------|------------|------------|
| `AnimatorTriggerCommand` | `Event` | _(trigger data, implements IAnimatorCommand)_ | When an animator trigger should fire |
| `AnimatorEvent` | `Event` | _(abstract, animator data)_ | Base for animator events |
| `AnimatorEvent<TPayload>` | `AnimatorEvent` | `TPayload Payload` | Generic base with typed payload |
| `AnimatorMachineEvent<TPayload>` | `AnimatorEvent<TPayload>` | _(machine data)_ | When a state machine event fires |
| `AnimatorStateEvent<TPayload>` | `AnimatorEvent<TPayload>` | _(state data)_ | When an animation state event fires |
| `AnimationEvent` | `Event` | _(animation data)_ | Generic animation event |
| `MakeStepSoundCommand` | `AnimationEvent` | _(sound data)_ | When a footstep sound should play |
| `IKStartedEvent` | `Event` | _(IK data)_ | When inverse kinematics starts |
| `IKFinishedEvent` | `Event` | _(IK data)_ | When inverse kinematics finishes |

---

### Ground Combat Commands

| Command | Base Class | Properties | Description |
|---------|-----------|------------|-------------|
| `StartGroundCombatCommand` | `PromiseEvent` | _(combat setup)_ | Starts a ground combat encounter |
| `ConflictTargetSelectionCommand` | `ConflictResolutionCommand` | _(target selection data)_ | Selects a target for a conflict |
| `ReadyConflictCommand` | `ConflictResolutionCommand` | _(conflict data)_ | Readies a conflict for execution |
| `ActivateDetonatorOperationCommand` | `Event` | _(detonator data)_ | Activates a detonator |
| `DeployToCommand` | `Event` | _(deployment data)_ | Commands deployment to a location |
| `AttemptAbortAllActsOfActorCommand` | `Event` | _(actor data)_ | Attempts to abort all acts of an actor |
| `SwitchToItemAndPanelCommand` | `Event` | _(item/panel data)_ | Switches to an item and its panel |
| `InputLockCommand` | `Event` | _(lock state)_ | Locks/unlocks player input |
| `HaltActCommand` | `Event` | _(halt data)_ | Halts a running act |
| `MessageTickerCommand` | `Event` | _(message data)_ | Adds a message to the ticker |
| `AbortMissionObjectiveCommand` | `Event` | _(abort data)_ | Commands a mission abort |
| `EntityProximityCommand` | `Event` | _(proximity data)_ | Triggers proximity interaction |
| `EntityInteractedCommand` | `Event` | _(interaction data)_ | Triggers entity interaction |
| `SpawnCombatantCommand` | `Event` | _(spawn data)_ | Spawns a new combatant (reinforcements) |
| `UpperVisibleFloorDeltaCommand` | `Event` | _(floor delta)_ | Changes the upper visible floor by delta |
| `UpperVisibleFloorSetCommand` | `Event` | _(floor value)_ | Sets the upper visible floor |
| `CreateWorldSpaceUICommand` | `Event` | _(abstract, UI creation data)_ | Base for world-space UI creation |
| `CreateHaloCommand` | `CreateWorldSpaceUICommand` | _(halo data)_ | Creates a halo around an entity |
| `CreateSelectionFrameCommand` | `CreateWorldSpaceUICommand` | _(frame data)_ | Creates a selection frame |
| `CreateAbilityPathCommand` | `CreateWorldSpaceUICommand` | _(path data)_ | Creates an ability path visualization |
| `CreateMovePathUiCommand` | `CreateWorldSpaceUICommand` | _(path data)_ | Creates a movement path visualization |

---

## Air Combat Events

**Files:** `Assets/Code/Screens/AirCombat/Core/ACLogicSystem.cs`

| Event | Base Class | Properties | Fired When |
|-------|-----------|------------|------------|
| `StartACCommand` | `AirCombatCommand` | _(setup data)_ | When the air combat scene starts |
| `TerminateACDeployCommand` | `AirCombatCommand` | _(none)_ | When air combat deployment phase terminates |
| `TerminateACCombatCommand` | `AirCombatCommand` | _(termination data)_ | When air combat terminates |
| `ACChangeSpeedCommand` | `AirCombatCommand` | _(speed data)_ | When air combat speed changes |
| `ACCombatUpdateReport` | `Event` | _(update data)_ | Every air combat update frame |
| `ACCombatFixedUpdateReport` | `Event` | _(fixed update data)_ | Every air combat fixed update frame |
| `ACSpeedChangedReport` | `AirCombatReport` | _(speed data)_ | When air combat speed has changed |
| `SuspendObjectiveChecksCommand` | `Event` | _(none)_ | Suspends air combat objective checking |
| `ResumeObjectiveChecksCommand` | `Event` | _(none)_ | Resumes air combat objective checking |
| `ResetCameraCommand` | `CameraCommand` | _(none)_ | Resets the air combat camera |

---

## Common Events

Events used across multiple screens.

| Event | Base Class | Properties | Fired When |
|-------|-----------|------------|------------|
| `CleanupFailedItemRequestsCommand` | `Event` | _(none)_ | When failed item requests should be cleaned up |
| `CleanupSuccessfullyProcessedItemRequestsCommand` | `Event` | _(none)_ | When successful item requests should be cleaned up |
| `ProcessItemRequestsCommand` | `Event` | _(request data)_ | When item requests should be processed |
| `LevelHideChangeReport` | `IEvent` | _(level hide data)_ | When the visible floor level changes |
| `MaterialTweeningrHasFinishedReport` | `Event` | _(none)_ | When a material tween animation finishes |
| `ObjectTweeningrHasFinishedReport` | `Event` | _(none)_ | When an object tween animation finishes |

### Dialogue Commands

**File:** `Assets/Code/Screens/Common/UI/Systems/CharacterDialogueSystem.cs`

| Command | Base Class | Properties | Description |
|---------|-----------|------------|-------------|
| `BeginCharacterDialogueCommand` | `InkCommand` | _(dialogue data)_ | Begins a character dialogue sequence |
| `UpdateCharacterDialogueCommand` | `InkCommand` | _(update data)_ | Updates a running character dialogue |
| `SetCharacterDialogueBackgroundCommand` | `InkCommand` | _(background data)_ | Sets the dialogue background |
| `EndCharacterDialogueCommand` | `InkCommand` | _(none)_ | Ends a character dialogue sequence |
| `ClearCharacterDialogueCommand` | `InkCommand` | _(clear data)_ | Clears the dialogue display |

---

## Inheritance Hierarchy Summary

```
Artitas.Event
├── LoadSaveReport (abstract)
│   ├── PreSaveGameReport
│   ├── PostSaveGameReport
│   ├── PreLoadGameReport
│   └── PostLoadGameReport
├── LoadGameCommand
├── DeserializeSaveGameCommand
├── SaveGameRequest
├── GameStartReport
├── ClockStepReport
├── DifficultyInitializationReport
├── CombatantLifecycleEvent
├── FootprintChangedReport
├── CommandEvent (abstract) [Strategy]
├── AirCombatReport (abstract)
│   ├── AirCombatProjectileCreatedReport
│   ├── AirCombatProjectileDestroyedReport
│   ├── AirCombatActorStateReport (abstract)
│   │   ├── AirCombatActorRetreatedReport
│   │   └── AirCombatActorDestroyedReport
│   └── ACSpeedChangedReport
├── AirCombatCommand (abstract)
│   ├── StartACCommand
│   ├── TerminateACDeployCommand
│   ├── TerminateACCombatCommand
│   └── ACChangeSpeedCommand
├── AITurnEvent (abstract)
│   ├── AITurnStartEvent
│   ├── AITurnEndEvent
│   └── AICharacterTurnEvent (abstract)
│       ├── AICharacterStartedTurnEvent
│       └── AICharacterEndedTurnEvent
├── ActEvent (abstract)
│   ├── ActReportEvent (abstract)
│   │   ├── MovingToReport
│   │   ├── MovementStartedReport
│   │   ├── MovementFinishedReport
│   │   ├── FallFinishedReport
│   │   ├── FallImpactReport
│   │   ├── AbilityFinishedReport
│   │   ├── CombatantDeathReport
│   │   ├── PostCombatantDeathReport
│   │   ├── PostCombatantStunReport
│   │   ├── BleedingWoundsDamageReport
│   │   ├── SuppressedReport
│   │   ├── BleedingWoundsReport
│   │   ├── WeaponReloadStartedReport
│   │   ├── WeaponReloadFinishedReport
│   │   ├── SwitchedItemReport
│   │   ├── CombatantExtractedReport
│   │   └── InterruptibleActReportEvent (abstract)
│   │       ├── MovedToReport
│   │       ├── TurnedToReport
│   │       ├── DoorOpenedReport
│   │       ├── DoorClosedReport
│   │       ├── CrouchedReport
│   │       └── UnCrouchedReport
│   └── EntityActCommand
├── OverwatchEvent (abstract)
│   ├── OverwatchStartReport
│   ├── OverwatchEndReport
│   ├── OverwatchReactionsStartReport
│   ├── OverwatchReactionsEndedReport
│   ├── OverwatchReactionPerformedReport
│   ├── OverwatchReactionSelectedReport
│   └── OverwatchReactionRequestCommand
├── CameraEvent (abstract)
│   ├── CameraReport (abstract)
│   │   ├── CameraRegisteredReport
│   │   └── CameraStateChangeReport
│   └── CameraCommand (abstract)
│       ├── MoveByCameraCommand
│       ├── MoveToCameraCommand
│       ├── RotateByCameraCommand
│       ├── RotateToCameraCommand
│       ├── ChangeCameraZoomLevelCommand
│       ├── ChangeFovCameraCommand
│       ├── ShakeCameraCommand
│       └── ResetCameraCommand
├── ProjectileEvent (abstract)
│   ├── ProjectileShotEvent
│   ├── ProjectileFinishedEvent
│   │   ├── ProjectileImpactReport
│   │   └── ProjectileMissEvent
├── ShotSequenceReport (abstract)
│   ├── ShotSequenceStartReport
│   └── ShotSequenceFinishedReport
├── MeleeEvent (abstract)
│   ├── MeleeStartedEvent
│   ├── MeleeFinishedEvent
│   │   ├── MeleeImpactReport
│   │   └── MeleeMissEvent
├── ShockwaveReport
│   ├── ShockwaveImpactReport
│   ├── ShockwaveStartReport
│   └── ShockwaveFinishReport
├── GeoscapeTickReport (abstract)
│   ├── PreGeoscapeTickReport
│   └── PostGeoscapeTickReport
├── FuelReservesReport (abstract)
│   ├── BingoFuelReservesReport
│   └── EmptyFuelReservesReport
├── PersonnelCommand (abstract)
│   ├── HirePersonnelCommand
│   └── FirePersonnelCommand
├── EndlessWarWaveCommand (abstract)
│   ├── TriggerEndlessWarWaveCommand
│   └── CancelEndlessWarWaveCommand
├── CreateWorldSpaceUICommand (abstract)
│   ├── CreateHaloCommand
│   ├── CreateSelectionFrameCommand
│   ├── CreateAbilityPathCommand
│   └── CreateMovePathUiCommand
└── ... (many more leaf events)
```
