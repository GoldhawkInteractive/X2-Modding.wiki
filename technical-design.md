# Technical Design

This page provides a technical deep-dive into the internal architecture of Xenonauts 2, aimed at modders who need to understand how the game's systems fit together under the hood. For a higher-level overview of the game lifecycle, see **[[High Level Lifecycle|high-level-lifecycle]]**.

## Screen Architecture

The game is structured around distinct screens (Strategy, Ground Combat, Air Combat, Main Menu) managed by a `ScreenManager`. Each screen owns an ECS World containing its entities and systems. The ScreenManager handles transitions between screens, including data transfer (e.g., copying soldier entities from Strategy to Ground Combat and back).

For a full walkthrough of the screen lifecycle, transitions, and data flow, see **[[High Level Lifecycle|high-level-lifecycle]]**.

## ECS Integration

Xenonauts 2 uses the **[[Artitas ECS|Introduction]]** framework as its core runtime. For foundational ECS concepts (World, Entity, Component, System, Family), see **[[Concepts]]** and **[[Design-Patterns]]**.

Each screen creates its own ECS World and registers the systems relevant to that screen. When a screen transitions (e.g., Strategy to Ground Combat), the current World's relevant entities are serialized and transferred to the new screen's World via parameter objects (e.g., `StrategyToGCMissionStartParameters`). On mission completion, results flow back via `GCToStrategyMissionReturnParameters`, using archetype-based filtering to transfer only persistent components.

For how to register mod systems into a screen's World, see **[[Working with Events|code-modding-events]]** and the **[[Code Mod Tutorial|xenonauts-2-tutorial-code]]**. For the ECS component and archetype overview, see **[[ECS Components & Archetypes|x2-101-ecs-components-archetypes]]**.

## Type Serialization and the `$t` / `$type` System

Xenonauts 2 uses a customized version of **FullSerializer** for JSON serialization. A key feature for modders to understand is the **type key index** — an auto-generated registry that maps C# types to short string keys used in JSON data files.

### `$t` vs `$type`

JSON data files contain a type discriminator field that tells the deserializer which C# class to instantiate:

- **`$t`** (modern format) — Uses abbreviated keys: `"$t": "CashPq"`
- **`$type`** (legacy format) — Uses full qualified names: `"$type": "Xenonauts.Strategy.Data.Prerequisites.CashPrerequisite"`

During deserialization, the engine tries `$t` first, then falls back to `$type` if not found. **Both formats are accepted**, so modders can use either. The `$t` format is what the game's own data files use; `$type` is more readable and explicit.

### How Type Keys Are Generated

The type key index is **auto-generated at editor time** by scanning the project for types implementing specific interfaces:

- `IComponent` (Artitas ECS components)
- `IPrerequisite` (project/action prerequisites)
- `IEntityEffect` (entity effects)
- `ISelector` (entity selectors)
- `AssetReference<T>` (asset references)

Each type's name is tokenized using PascalCase parsing, then **suffix abbreviation rules** and **token abbreviation rules** are applied to produce a short key.

### Suffix Abbreviation Rules

| Suffix in Class Name | Abbreviated To | Example |
|---------------------|---------------|---------|
| `Prerequisite` | `Pq` | `CashPrerequisite` → `CashPq` |
| `Selector` | `Se` | `PlayerSelector` → `PlayerSe` |
| `EntityEffect` | `Ef` | `AddComponentEntityEffect` → `AddComponentEf` |
| `Component` | _(stripped)_ | `ActivityComponent` → `Activity` |
| `Group` | `G` | `ActorGroup` → `ActorG` |
| `Identifier` | `ID` | `AmmoIdentifier` → `AmmoID` |
| `Tag` | `T` | `CampaignTag` → `CampaignT` |
| `Strategy` | `S` | — |
| `Difficulty` | `Diff` | `DifficultyLevel` → `DiffLevel` |

### Multi-Token Abbreviation Rules

| Token Sequence | Abbreviated To | Example |
|---------------|---------------|---------|
| `Air` + `Combat` | `AC` | `AirCombatSpeed` → `ACSpeed` |
| `Ground` + `Combat` | `GC` | — |
| `State` + `Machine` | `FSM` | `AircraftStateMachine` → `AircraftFSM` |

### Asset Reference Prefix

Generic `AssetReference<T>` types are prefixed with `ar_` followed by the inner type's key:

| Full Type | Key |
|-----------|-----|
| `AssetReference<Template>` | `ar_Template` |
| `AssetReference<GameObject>` | `ar_GameObject` |
| `AssetReference<IEntityEffect>` | `ar_IEf` |
| `AssetReference<IPrerequisite>` | `ar_IPq` |
| `AssetReference<Sprite>` | `ar_Sprite` |
| `AssetReference<MissionDefinition>` | `ar_MissionDefinition` |

### Common Type Keys Reference

**Prerequisites (`Pq`):**

| Key | Full Type |
|-----|-----------|
| `CashPq` | `CashPrerequisite` |
| `ItemsPq` | `ItemsPrerequisite` |
| `AggregateItemsPq` | `AggregateItemsPrerequisite` |
| `ProjectPq` | `ProjectPrerequisite` |
| `LogicPq` | `LogicPrerequisite` |
| `ADelegatePq` | `ADelegatePrerequisite` |
| `OperationPointsPq` | `OperationPointsPrerequisite` |
| `ComponentPq` | `ComponentPrerequisite` |
| `MatcherPq` | `MatcherPrerequisite` |
| `DurationPq` | `DurationPrerequisite` |
| `ChancePq` | `ChancePrerequisite` |
| `SuccessPq` | `SuccessPrerequisite` |
| `GeoBasePq` | `GeoBasePrerequisite` |
| `PowerConsumerPq` | `PowerConsumerPrerequisite` |
| `PowerProducerPq` | `PowerProducerPrerequisite` |

**Selectors (`Se`):**

| Key | Full Type |
|-----|-----------|
| `PlayerSe` | `PlayerSelector` |
| `MyGeoBaseSe` | `MyGeoBaseSelector` |
| `GEntitySe` | `GroupEntitySelector` |
| `IdentitySe` | `IdentitySelector` |
| `EmptySe` | `EmptySelector` |
| `BagSe` | `BagSelector` |
| `QuerySe` | `QuerySelector` |
| `FirstSe` | `FirstSelector` |
| `RandomEntitySe` | `RandomEntitySelector` |
| `PipelineSe` | `PipelineSelector` |

**Effects (`Ef`):**

| Key | Full Type |
|-----|-----------|
| `AddComponentEf` | `AddComponentEntityEffect` |
| `OddmentTableEf` | `OddmentTableEntityEffect` |
| `PqEffect` | `PrerequisiteEffect` |
| `SetDetectableEf` | `SetDetectableEntityEffect` |

> **Note:** Many effect types (e.g., `DeltaItemEffect`, `UpgradeItemsEffect`, `GenerateAndRecruitActorEffect`) retain their full class name as the key because they don't match the `EntityEffect` suffix pattern. Always check the generated registry if unsure about a specific type's key.

### Key Files

| Role | Path |
|------|------|
| Type Key Interface | `Assets/Plugins/Xenonauts/FullInspector/FullSerializer/Assets/FullSerializer/Source/fsConfig.cs` |
| Generated Runtime Registry | `Assets/Code/Screens/Common/Generated/Serialization/TypeKeyIndexRuntime_generated.cs` |
| Code Generator | `Assets/Plugins/Xenonauts/FullInspector/FullSerializer/Assets/FullSerializer/Source/TypeCache/TypeKeyIndex/Editor/TypeKeyIndexEditorUtilities.cs` |
| Serializer Core | `Assets/Plugins/Xenonauts/FullInspector/FullSerializer/Assets/FullSerializer/Source/fsSerializer.cs` |

The full generated registry (`TypeKeyIndexRuntime_generated.cs`, ~2700 lines) contains every known type mapping and can be consulted as the authoritative reference.

## Content Pipeline

Assets and data flow through the Content Manager before reaching the ECS. For usage details see **[[Content Manager & Asset Loading|content-manager-usage]]**, and for extending it with custom content types see **[[Extending the Content Manager|content-manager-extending]]**.

For the end-to-end asset loading workflow, see **[[Content Manager & Asset Loading|content-manager-usage]]**. For the template override and inheritance system, see **[[How Templates Work|templates-overview]]**.

## Component Reference

A complete auto-generated reference of all ECS component types is available at **[[Component Reference|component-reference]]**. Additional type references:

- **[[Effects Reference|effect-reference]]** -- All `IEntityEffect` types
- **[[Prerequisites Reference|prerequisite-reference]]** -- All `IPrerequisite` types
- **[[Selectors Reference|selector-reference]]** -- All `ISelector` types

For a high-level overview of how components and archetypes are structured, see **[[ECS Components & Archetypes|x2-101-ecs-components-archetypes]]**.

## Difficulty System

The difficulty system allows individual game values to scale based on the player's chosen difficulty preset. It uses a data-driven approach: difficulty _settings_ are standalone template assets that define a single tunable value (e.g. "Enemy Accuracy"), while difficulty _configs_ (Recruit, Soldier, Veteran, Commander, Custom) bundle those settings together with concrete values for each preset.

### Core Concepts

**Difficulty Config entity** -- At runtime the active difficulty preset is an entity tagged with `ActiveDifficultyConfigTag`. It carries:

| Component | Purpose |
|-----------|---------|
| `DifficultyLevelComponent` | Numeric difficulty level (lower = easier, higher = harder) |
| `DifficultySettingsComponent` | The list of `Record` key/value pairs for every setting |
| `NameComponent` | Display name (e.g. "Soldier") |

The config is instantiated during the Loading screen by `LoadDifficultyConfigSystem` from the template chosen in the new-game menu, and persists across saves.

**Difficulty Setting templates** -- Each setting lives at `difficulty/setting/<name>.json` and declares:

- A `DifficultySettingType` (a `DataLoadedEnum<DifficultySettingType>` class with static factory methods: `Boolean()`, `Single()`, `Integer()`, or `DLE()`)
- A `DifficultySettingConfigComponent` containing the config type with allowed range/values, default, format string, and `lessIsHarder`/`trueIsHarder` polarity flags

For example, `enemy_accuracy.json` uses a `DifficultySettingSingleListConfig` with allowed values `[0.5, 0.8, 1.0, 1.1, 1.3, 1.5]`, where `lessIsHarder = false` (higher multiplier = harder).

**Difficulty Config templates** -- Presets live at `difficulty/config/<name>.json` (recruit, soldier, veteran, commander, custom, tutorial). Each bundles a `DifficultySettingsComponent` mapping every setting key to a concrete value. For example, the Soldier config sets `enemy_accuracy` to `1.0` and `starting_funds` to `1.25`.

### How Difficulty Scaling Is Applied

The abstract `DifficultyConfigSystem` handles the lifecycle:

1. A `DifficultyInitializationReport` event fires during screen initialization (post-load or game-begin)
2. The system registers a Family watching all entities that match the `DifficultyModifiable` archetype (i.e., entities with `DifficultyModifiableComponent`)
3. When such an entity is added to the world, `ApplyDifficultySettingsToTarget` is called automatically
4. The system reads the active config's `DifficultySettingsComponent`, checks which settings the target entity has opted into (via its `DifficultyModifiableComponent` list), and applies modifiers
5. A `DifficultyModifiedComponent` is attached to the target to record what was applied (preventing double-application)

Each screen extends `DifficultyConfigSystem` with its own modifiers:

- **`StrategyDifficultyConfigSystem`** -- Applies: AC enemy weapon damage, regional relations funding, starting regional relations, project duration, operation points modifier, doomsday counter modifier, starting doomsday counter
- **`GCDifficultyConfigSystem`** -- Applies: enemy accuracy (for alien-owned actors), combat shield effectiveness, mission timers (adjusting round limits, reinforcement schedules, and environment effect countdowns)

### Available Difficulty Settings

All settings are defined in `XenonautsConstants.DifficultySettings` and map to templates in `difficulty/setting/`:

| Constant | Template Path | Type | Effect |
|----------|---------------|------|--------|
| `ENEMY_ACCURACY` | `enemy_accuracy` | Single | Multiplier on alien shooting accuracy in GC |
| `COMBAT_SHIELD_EFFECTIVENESS` | `combat_shield_effectiveness` | Single | Multiplier on shield stopping chance in GC |
| `ENEMY_QUANTITY` | `enemy_quantity` | DLE (EnemyQuantity) | Few / Normal / Many / Loads |
| `MISSION_TIMERS` | `mission_timers` | Integer | Offset added to mission round limits and reinforcement timers |
| `AC_ENEMY_WEAPON_DAMAGE` | `ac_enemy_weapon_damage` | Single | Multiplier on enemy weapon damage in air combat |
| `PROJECT_DURATION` | `project_duration` | Single | Multiplier on research/engineering progress points |
| `REGIONAL_RELATIONS_FUNDING` | `regional_relations_funding` | Single | Multiplier on flat regional relations funding |
| `STARTING_REGIONAL_RELATIONS` | `starting_regional_relations` | Single | Additive offset to starting regional relations |
| `STARTING_FUNDS` | `starting_funds` | Single | Multiplier on starting cash |
| `STARTING_DOOMSDAY_COUNTER` | `starting_doomsday_counter` | Single | Replaces starting doomsday counter value |
| `DOOMSDAY_COUNTER_MODIFIER` | `doomsday_counter_modifier` | Single | Replaces doomsday counter modifier rate |
| `OPERATION_POINTS_MODIFIER` | `operation_points_modifier` | Single | Replaces operation points modifier value |
| `STARTING_OPERATION_POINTS` | `starting_operation_points` | Single | Starting operation points |
| `SOLDIER_SURVIVAL_CHANCE` | `soldier_survival_chance` | Single | Multiplier on soldier survival |
| `SHOW_ENEMY_DAMAGE` | `show_enemy_damage` | Boolean | Whether enemy damage numbers are visible |
| `SHOW_ENEMY_HEALTH` | `show_enemy_health` | Boolean | Whether enemy health bars are visible |
| `ALLOW_AIR_COMBAT_AUTO_RESOLVE` | `allow_air_combat_auto_resolve` | Boolean | Allow auto-resolve in air combat |
| `ALLOW_NIGHT_MISSIONS` | `allow_night_missions` | Boolean | Whether night missions can occur |
| `ALLOW_UFO_DELEGATION` | `allow_ufo_delegation` | Boolean | Whether UFO delegation is enabled |
| `FREE_SHOOTING_ROTATION` | `free_shooting_rotation` | Boolean | Allow free rotation when shooting |
| `DESTROY_INTEGRATED_ITEMS_ON_DEATH` | `destroy_integrated_items_on_death` | Boolean | Destroy integrated items when a unit dies |
| `ENABLE_AC_BALANCING` | `enable_ac_balancing` | Boolean | Enable air combat balancing adjustments |

### Making Custom Content Respond to Difficulty

To make a modded entity respond to an existing difficulty setting:

1. Add a `DifficultyModifiableComponent` to your entity template with a list entry referencing the desired `difficulty/setting/<name>.json`
2. The matching `DifficultyConfigSystem` subclass will automatically apply scaling when the entity enters the world

If you need _custom_ difficulty behavior beyond the built-in settings, you would need to create a new difficulty setting template in `difficulty/setting/` and ensure the active difficulty configs include a value for it. However, the actual _application logic_ lives in compiled C# code (`GCDifficultyConfigSystem` / `StrategyDifficultyConfigSystem`), so purely data-driven mods cannot add new scaling behaviors -- only reuse existing ones.

### Difficulty Prerequisites

The difficulty system integrates with the prerequisite system through:

- **`DifficultyConfigPrerequisite`** -- Tests whether the active difficulty config matches a target config (Only / OrEasier / OrHarder). This allows gating content by difficulty preset.
- **`DifficultySettingPrerequisite`** -- Tests whether a specific difficulty setting value matches a target value (Only / OrEasier / OrHarder). This allows finer-grained gating by individual setting values.
- **`DifficultyConfigSelector`** -- An entity selector that returns the active difficulty config entity, useful in effect/prerequisite chains.

### GameAPI Methods

| Method | System | Description |
|--------|--------|-------------|
| `ExportActiveDifficultyConfig()` | `DifficultyConfigSystem` | Returns an `IReference<Template>` snapshot of the active difficulty config |
| `ApplyDifficultySettingsToTarget(Entity)` | `DifficultyConfigSystem` | Applies all matching difficulty settings to a target entity |
| `RevertDifficultySettingsToTarget(Entity)` | `DifficultyConfigSystem` | Reverts previously applied difficulty settings from a target entity |

### Key Files

| Role | Path |
|------|------|
| Base system | `Assets/Code/Screens/Common/Systems/DifficultyConfigSystem.cs` |
| Strategy system | `Assets/Code/Screens/Strategy/Systems/StrategyDifficultyConfigSystem.cs` |
| Ground Combat system | `Assets/Code/Screens/GroundCombat/Mechanics/GCDifficultyConfigSystem.cs` |
| Loading system | `Assets/Code/Screens/Loading/Systems/LoadDifficultyConfigSystem.cs` |
| Components | `Assets/Code/Screens/Common/Components/GameDifficulty/` |
| Constants | `Assets/Code/Screens/XenonautsConstants.cs` (class `DifficultySettings`) |
| Setting templates | `Assets/Assets/xenonauts/template/common/difficulty/setting/` |
| Config templates | `Assets/Assets/xenonauts/template/common/difficulty/config/` |
| Archetypes | `Assets/Code/Screens/XenonautsArchetypes.cs` (region: Difficulty) |

## Save/Load System and Mod Compatibility

The save/load system serializes the entire ECS World into JSON (`fsData`), compresses it, and writes it to disk. Understanding how this works is critical for modders because changes to entity structure or component types can break save compatibility.

### Save/Load Event Lifecycle

Saving and loading follow a strict event-driven lifecycle. The events are split into game-level events (handled by `SaveGameSystem`) and ECS-level events (handled by `ArtitasSerializationSystem`):

**Save sequence:**

1. `PreSaveGameReport` -- Fired before any serialization. Systems can prepare state (e.g., the RNG seed is persisted into a singleton entity at this point).
2. `PreSerializationEvent` -- Fired by `ArtitasSerializationSystem`. If consumed, serialization is cancelled.
3. **Serialization** -- The `WorldState` is captured from the World, then serialized to `fsData` via FullSerializer.
4. `PostSerializationEvent` -- Fired after serialization completes. Contains the resulting `fsData` and `fsResult`.
5. `PostSaveGameReport` -- Fired after the save file is written to disk.

**Load sequence:**

1. `PreLoadGameReport` -- Fired before deserialization begins.
2. `PreDeSerializationEvent` -- Fired by `ArtitasSerializationSystem`. If consumed, deserialization is cancelled.
3. **Entity Deletion** -- All existing entities in the World are deleted to make room for the deserialized state.
4. **Data Deserialization** -- The compressed `fsData` payload (the `worldData` field of `SaveGame`) is deserialized into a `WorldState` using FullSerializer. During this phase, `CommonSerializationSystem` hooks in template asset reference tracking and caching.
5. **Template Expansion** -- The deserialized `WorldState` is expanded: for each entity that had a `TemplateReferenceComponent`, the system reconstructs its full component set by combining serialized overrides with the current template definition (see "Template Stripping" below).
6. `PostDeSerializationEvent` -- Fired with the `WorldState` and `fsResult`. Systems react here to re-initialize runtime state (e.g., `StrategyDifficultyConfigSystem` re-fires `DifficultyInitializationReport` on load).
7. `PostLoadGameReport` -- Fired after all deserialization is complete.

### How Entity State Is Serialized

The `ArtitasSerializationSystem` serializes the World by iterating over all components:

1. **Component type filtering** -- Components decorated with `[ExcludeFromSerializationAttribute]` are skipped entirely. Components implementing `IOptionalSerialization` are checked individually via their `IsSerializable` property.
2. **Entity-level exclusion** -- Entities that have an `ExcludeFromSerializationComponent` are excluded from the save.
3. **Template stripping** -- For entities created from a Template (those with `TemplateReferenceComponent`), the system compares each component to the template's default value. If a component's value matches the template exactly, it is _stripped_ from serialization (only the template reference is saved). On load, the template is re-expanded to reconstruct these stripped components. This dramatically reduces save file size.

The serialized data is stored in `SaveGame.worldData` as compressed, base64-encoded binary (Odin serialization of `fsData`).

### Serialization Exclusion Mechanisms

There are three ways to prevent data from being serialized:

| Mechanism | Scope | Usage |
|-----------|-------|-------|
| `[ExcludeFromSerializationAttribute]` on a component class | All instances of that component type are excluded | Decorate your component class. **Not inherited** -- must be on the concrete class. |
| `ExcludeFromSerializationComponent` on an entity | The entire entity is excluded | Add this component to any entity that should not be saved (e.g., UI state entities, editor entities) |
| `IOptionalSerialization` interface | Per-instance control | Implement `IsSerializable` to dynamically decide at save time |

Examples from the codebase: `AbilitiesComponent`, `BehaviorComponent`, `TweenComponent`, `ObjectLabelComponent`, and various UI components use `[ExcludeFromSerialization]` because they are runtime-only state reconstructed on load.

### What Breaks Save Compatibility

The following mod changes will break existing saves:

1. **Renaming or removing a component type** -- The deserializer cannot find the type to instantiate. The `$t` / `$type` key in the save file will no longer match any registered type.
2. **Changing a component's field types** -- If a field was `float` and becomes `int`, or a field is renamed, FullSerializer will fail to deserialize that field.
3. **Removing entities that were serialized** -- If the save references a template that no longer exists, loading will fail when it cannot resolve the `TemplateReferenceComponent`.
4. **Changing the archetype of a template** -- The template expansion step compares saved component state against the current template. If the template's component set has changed substantially, the reconciliation logic may produce unexpected results (components appearing/disappearing).

The following changes are generally **safe** for existing saves:

1. **Adding new component types** -- Unknown types in the code but absent in the save are simply not instantiated. New templates will instantiate normally on new entities.
2. **Adding new fields with defaults** -- FullSerializer leaves missing fields at their C# default value.
3. **Modifying template values** -- The template stripping optimization means that for templated entities, _only overridden values_ are saved. If a save relied on the template default and you change the template, the entity will pick up the new default on load. If the save had an override, the override is preserved.
4. **Adding new templates** -- New templates do not affect existing saves since no entity references them yet.

### Version Compatibility

The `SaveGame` class stores version metadata:

- `version` -- The game version (`SemVersion`) when the save was created
- `created` -- The game version when the _campaign_ was first started
- Commit hashes for Artitas, Assets, Common, and X2 Core repositories

`SaveGame.CanLoad()` checks against `XenonautsConstants.Versioning.MIN_SAVE_VERSION`. If a save was made on a version older than `MIN_SAVE_VERSION`, it is rejected. In editor mode, all saves are loadable regardless of version.

### GameAPI Methods (Save/Load)

| Method | Description |
|--------|-------------|
| `ProcessSaveGameRequest(SaveGameRequest)` | Immediately processes a save request |
| `RequestAutoSave(SaveGameGroup, bool, bool)` | Queues or immediately processes an auto-save |
| `GenerateAutoSaveRequest(SaveGameGroup, bool)` | Creates a save request, optionally capturing WorldState immediately |
| `GenerateIronManSaveRequest(Optional<WorldState>)` | Creates an Iron Man save request (single slot) |
| `CanAutoSave(SaveGameGroup)` | Returns false during tutorials |
| `GetSaveGameDescriptors()` | Returns all save file descriptors sorted by most recent |
| `GetSaveGameDescriptorsForCurrentCampaign()` | Filters descriptors to the current campaign |
| `GetLastQuickSaveForCurrentCampaign()` | Returns the most recent quick-save descriptor |
| `CanLoadSaveGame(FileDescriptor)` | Checks if a save file exists and passes version check |
| `GetNextSaveIndexForSaveGameGroup(SaveGameGroup)` | Returns the next available save index for a group |

### Key Files

| Role | Path |
|------|------|
| Save/Load system | `Assets/Code/Screens/Common/Saving/SaveGameSystem.cs` |
| SaveGame data class | `Assets/Code/Screens/Common/Saving/SaveGame.cs` |
| Save/Load events | `Assets/Code/Screens/Common/Events/SaveGameEvents.cs` |
| Serialization events | `Assets/Code/Libraries/Artitas/Artitas.Core/Code/Events/SerializationEvents.cs` |
| Artitas serialization | `Assets/Code/Libraries/Artitas/Artitas.Core/Code/Systems/ArtitasSerializationSystem.cs` |
| Common serialization | `Assets/Code/Libraries/Common/Code/Serialization/CommonSerializationSystem.cs` |
| Exclusion component | `Assets/Code/Libraries/Artitas/Artitas.Core/Code/Components/ExcludeFromSerializationComponent.cs` |
| Version constants | `Assets/Code/Screens/XenonautsConstants.cs` (class `Versioning`) |
| SaveGameGroup | `Assets/Code/Screens/Common/Saving/SaveGameGroup.cs` |

## Prototype Components and Blueprints

The `Prototype` component on a template references a Unity `.prefab` file that provides the entity's visual representation (3D model, colliders, animations). When an entity is spawned from a template that includes a `Prototype` component, the game instantiates the referenced prefab and links it to the ECS entity.

**Blueprints** are a related concept used primarily in Ground Combat for environmental objects (cover, doors, props, destructibles). Blueprint templates live under `template/groundcombat/blueprints/` and define both the ECS components and the prefab for a map object. Maps reference blueprints to place objects in the tactical scene.

For modders:
- **Reusing existing prefabs:** When creating new weapons or items, you can reference an existing prefab in the `Prototype` component (e.g., reuse the ballistic rifle model for a new weapon). This is the simplest approach and requires no Unity asset work.
- **Custom prefabs:** Creating new 3D models requires building a Unity AssetBundle containing your prefab and placing it in your mod's `assetbundle/` directory. See [[Asset Structure|asset-structure]] for the directory layout.
