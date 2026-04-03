# Selectors Reference

This reference documents all entity selector types (`ISelector`) available in Xenonauts 2. Selectors identify which entities a prerequisite or effect should target.

**How to use:** Selectors appear inside prerequisite and effect definitions, typically in a `selector` field. Each selector uses a `$t` type key.

**Total:** 43 selector types.

| Key (`$t`) | Full Type | Fields | Description |
|-------------|-----------|--------|-------------|
| `ActiveProjectTaskSelector` | `Xenonauts.Strategy.Data.EntitySelectors.ActiveProjectTaskSelector` | `QueueType` | Selects the active task from a project queue of the given type. |
| `BagSe` | `Xenonauts.Strategy.Data.EntitySelectors.BagSelector` | `Source`, `Picks`, `ReplacePicked`, `WhenBagEmpty` | Randomly picks N entities from a source, with or without replacement. |
| `ComponentEqualitySelector` | `Xenonauts.Strategy.Data.EntitySelectors.ComponentEqualitySelector` | `Target` | Filters entities whose specified component equals the target value. |
| `DiffConfigSe` | `Xenonauts.Strategy.Data.EntitySelectors.DifficultyConfigSelector` | — | Selects the current difficulty configuration entity. |
| `DynamicGEntitySe` | `Xenonauts.Strategy.Data.EntitySelectors.DynamicGroupEntitySelector` | `Group` | Selects all entities in a group identified by name (string). |
| `DynamicTaggedEntitySelector` | `Xenonauts.Strategy.Data.EntitySelectors.DynamicTaggedEntitySelector` | `Tag` | Selects the entity with a tag identified by name (string). |
| `EmptySe` | `Xenonauts.Strategy.Data.EntitySelectors.EmptySelector` | — | Returns no entities (empty selection). |
| `FirstSe` | `Xenonauts.Strategy.Data.EntitySelectors.FirstSelector` | — | Selects the first entity from the input collection. |
| `GEntitySe` | `Xenonauts.Strategy.Data.EntitySelectors.GroupEntitySelector` | `Group` | Selects all entities in a group identified by type. |
| `GlobalVariableEntitySe` | `Xenonauts.Strategy.Data.EntitySelectors.GlobalVariableEntitySelector` | `Target` | Selects the entity stored in the specified global variable. |
| `GlobalVariableReferenceSe` | `Xenonauts.Strategy.Data.EntitySelectors.GlobalVariableReferenceSelector` | `Component` | Follows a global-variable reference component to its target entity. |
| `IdentityManySelector` | `Xenonauts.Strategy.Data.EntitySelectors.IdentityManySelector` | — | Selects the current entity as a collection of one. |
| `IdentitySe` | `Xenonauts.Strategy.Data.EntitySelectors.IdentitySelector` | — | Selects the current entity itself (self-reference). |
| `InventorySlotSelector` | `Xenonauts.Strategy.Data.EntitySelectors.InventorySlotSelector` | `Slot` | Selects the item in the specified inventory slot of the entity. |
| `LastSelector` | `Xenonauts.Strategy.Data.EntitySelectors.LastSelector` | — | Selects the last entity from the input collection. |
| `ManyEntitySe` | `Xenonauts.Strategy.Data.EntitySelectors.ManyEntitySelector` | `ManyComponent` | Selects all entities linked via a many-link component. |
| `ManyPipelineSelector` | `Xenonauts.Strategy.Data.EntitySelectors.ManyPipelineSelector` | `Selectors` | Chains many-selectors sequentially, expanding results at each step. |
| `MaxEntitySelector` | `Xenonauts.Strategy.Data.EntitySelectors.MaxEntitySelector` | `ManySelector`, `ComponentType` | Selects the entity with the highest value of a component. |
| `MinEntitySelector` | `Xenonauts.Strategy.Data.EntitySelectors.MinEntitySelector` | `ManySelector`, `ComponentType` | Selects the entity with the lowest value of a component. |
| `MissionActivitySe` | `Xenonauts.Strategy.Data.EntitySelectors.MissionActivitySelector` | `ActivityKey` | Selects a specific activity entity from a mission by key. |
| `MyGeoBaseSe` | `Xenonauts.Strategy.Data.EntitySelectors.MyGeoBaseSelector` | `Target` | Selects the contextual geo-base entity (set before evaluation). |
| `MyGeoRegionSelector` | `Xenonauts.Strategy.Data.EntitySelectors.MyGeoRegionSelector` | `Target` | Selects the contextual geo-region entity (set before evaluation). |
| `MyMissionSelector` | `Xenonauts.Strategy.Data.EntitySelectors.MyMissionSelector` | `Target` | Selects the contextual mission entity (set before evaluation). |
| `MyOnGeoscapeEntitySelector` | `Xenonauts.Strategy.Data.EntitySelectors.MyOnGeoscapeEntitySelector` | — | Selects the geoscape icon activity from the current mission. |
| `MyRegionSe` | `Xenonauts.Strategy.Data.EntitySelectors.MyRegionSelector` | — | Selects the geo-region entity matching the current entity's region. |
| `MySlotInventorySe` | `Xenonauts.Strategy.Data.EntitySelectors.MySlotInventorySelector` | `Target`, `SlotType` | Selects items in a child or adjacent inventory slot. |
| `MySquadronSe` | `Xenonauts.Strategy.Data.EntitySelectors.MySquadronSelector` | — | Selects the squadron entity associated with the current mission. |
| `OldestSe` | `Xenonauts.Strategy.Data.EntitySelectors.OldestSelector` | — | Selects the entity with the earliest creation time. |
| `OneEntitySe` | `Xenonauts.Strategy.Data.EntitySelectors.OneEntitySelector` | `OneComponent` | Selects the single entity linked via a one-link component. |
| `PickedGeoBaseSelector` | `Xenonauts.Strategy.Data.EntitySelectors.PickedGeoBaseSelector` | `Target` | Selects the geo-base picked by the player in a UI prompt. |
| `PickedGeoRegionSelector` | `Xenonauts.Strategy.Data.EntitySelectors.PickedGeoRegionSelector` | `Target` | Selects the geo-region picked by the player in a UI prompt. |
| `PipelineSe` | `Xenonauts.Strategy.Data.EntitySelectors.PipelineSelector` | `Selectors` | Chains multiple selectors sequentially, piping each result to the next. |
| `PlayerSe` | `Xenonauts.Strategy.Data.EntitySelectors.PlayerSelector` | `Player` | Selects the specified player entity. |
| `PqSe` | `Xenonauts.Strategy.Data.EntitySelectors.PrerequisiteSelector` | `Prerequisites`, `Mode` | Evaluates prerequisite-selector pairs; returns matching selectors' results. |
| `ProjectsSelector` | `Xenonauts.Strategy.Data.EntitySelectors.ProjectsSelector` | `Project` | Selects the project entity matching the specified project reference. |
| `QuerySe` | `Xenonauts.Strategy.Data.EntitySelectors.QuerySelector` | `Select`, `Where`, `Result` | SQL-like query: selects entities, filters with Where, reduces with Result. |
| `RandomEntitySe` | `Xenonauts.Strategy.Data.EntitySelectors.RandomEntitySelector` | `ManySelector` | Selects a random entity from the results of another selector. |
| `RandomlyPickSe` | `Xenonauts.Strategy.Data.EntitySelectors.RandomlyPickSelector` | — | Randomly picks one entity from the input collection. |
| `RegionsSe` | `Xenonauts.Strategy.Data.EntitySelectors.RegionsSelector` | `Targets`, `IncludeLostRegions` | Selects geo-region entities matching the specified region types. |
| `TaggedEntitySe` | `Xenonauts.Strategy.Data.EntitySelectors.TaggedEntitySelector` | `Tag` | Selects the entity with a tag identified by type. |
| `UnionManySelector` | `Xenonauts.Strategy.Data.EntitySelectors.UnionManySelector` | `Selectors` | Merges results of multiple selectors into one collection. |
| `WhereSelector` | `Xenonauts.Strategy.Data.EntitySelectors.WhereSelector` | `Prerequisite` | Filters input entities, keeping only those passing a prerequisite. |
| `YoungestSelector` | `Xenonauts.Strategy.Data.EntitySelectors.YoungestSelector` | — | Selects the entity with the most recent creation time. |
