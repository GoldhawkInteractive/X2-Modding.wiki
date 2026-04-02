# Technical Design

This page provides a technical deep-dive into the internal architecture of Xenonauts 2, aimed at modders who need to understand how the game's systems fit together under the hood. For a higher-level overview of the game lifecycle, see **[[High Level Lifecycle|high-level-lifecycle]]**.

## Screen Architecture

_TODO_ -- Document how the game is structured around screens (Strategy, Ground Combat, Air Combat) and the transitions between them.

## ECS Integration

Xenonauts 2 uses the **[[Artitas ECS|Introduction]]** framework as its core runtime. For foundational ECS concepts (World, Entity, Component, System, Family), see **[[Concepts]]** and **[[Design-Patterns]]**.

_TODO_ -- Document how the game maps screen-level logic onto the ECS: how Systems are registered per screen, how events flow, and how the World lifecycle ties into the screen lifecycle.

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

_TODO_ -- Document the end-to-end path from raw asset files to runtime entities, including manifest resolution, asset loading order, and caching.

## Component Reference

_TODO_ -- This section will document individual ECS components and their purposes, enabling modders to compose new Archetypes from existing building blocks. This is a known community request.

For a high-level overview of how components and archetypes are structured, see **[[ECS Components & Archetypes|x2-101-ecs-components-archetypes]]**.

## Prototype Components and Blueprints

_TODO_ -- This section will document the `.prefab` prototype component system and the blueprint mechanism used to define entity templates. Understanding these is essential for modders who want to create new entity types or modify existing ones.
