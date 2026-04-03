# Selectors Reference

This reference documents all entity selector types (`ISelector`) available in Xenonauts 2. Selectors identify which entities a prerequisite or effect should target.

**How to use:** Selectors appear inside prerequisite and effect definitions, typically in a `selector` field. Each selector uses a `$t` type key.

**Total:** 43 selector types.

| Key (`$t`) | Full Type | Fields |
|-------------|-----------|--------|
| `ActiveProjectTaskSelector` | `Xenonauts.Strategy.Data.EntitySelectors.ActiveProjectTaskSelector` | `QueueType` |
| `BagSe` | `Xenonauts.Strategy.Data.EntitySelectors.BagSelector` | `Source`, `Picks`, `ReplacePicked`, `WhenBagEmpty` |
| `ComponentEqualitySelector` | `Xenonauts.Strategy.Data.EntitySelectors.ComponentEqualitySelector` | `Target` |
| `DiffConfigSe` | `Xenonauts.Strategy.Data.EntitySelectors.DifficultyConfigSelector` | — |
| `DynamicGEntitySe` | `Xenonauts.Strategy.Data.EntitySelectors.DynamicGroupEntitySelector` | `Group` |
| `DynamicTaggedEntitySelector` | `Xenonauts.Strategy.Data.EntitySelectors.DynamicTaggedEntitySelector` | `Tag` |
| `EmptySe` | `Xenonauts.Strategy.Data.EntitySelectors.EmptySelector` | — |
| `FirstSe` | `Xenonauts.Strategy.Data.EntitySelectors.FirstSelector` | — |
| `GEntitySe` | `Xenonauts.Strategy.Data.EntitySelectors.GroupEntitySelector` | `Group` |
| `GlobalVariableEntitySe` | `Xenonauts.Strategy.Data.EntitySelectors.GlobalVariableEntitySelector` | `Target` |
| `GlobalVariableReferenceSe` | `Xenonauts.Strategy.Data.EntitySelectors.GlobalVariableReferenceSelector` | `Component` |
| `IdentityManySelector` | `Xenonauts.Strategy.Data.EntitySelectors.IdentityManySelector` | — |
| `IdentitySe` | `Xenonauts.Strategy.Data.EntitySelectors.IdentitySelector` | — |
| `InventorySlotSelector` | `Xenonauts.Strategy.Data.EntitySelectors.InventorySlotSelector` | `Slot` |
| `LastSelector` | `Xenonauts.Strategy.Data.EntitySelectors.LastSelector` | — |
| `ManyEntitySe` | `Xenonauts.Strategy.Data.EntitySelectors.ManyEntitySelector` | `ManyComponent` |
| `ManyPipelineSelector` | `Xenonauts.Strategy.Data.EntitySelectors.ManyPipelineSelector` | `Selectors` |
| `MaxEntitySelector` | `Xenonauts.Strategy.Data.EntitySelectors.MaxEntitySelector` | `ManySelector`, `ComponentType` |
| `MinEntitySelector` | `Xenonauts.Strategy.Data.EntitySelectors.MinEntitySelector` | `ManySelector`, `ComponentType` |
| `MissionActivitySe` | `Xenonauts.Strategy.Data.EntitySelectors.MissionActivitySelector` | `ActivityKey` |
| `MyGeoBaseSe` | `Xenonauts.Strategy.Data.EntitySelectors.MyGeoBaseSelector` | `Target` |
| `MyGeoRegionSelector` | `Xenonauts.Strategy.Data.EntitySelectors.MyGeoRegionSelector` | `Target` |
| `MyMissionSelector` | `Xenonauts.Strategy.Data.EntitySelectors.MyMissionSelector` | `Target` |
| `MyOnGeoscapeEntitySelector` | `Xenonauts.Strategy.Data.EntitySelectors.MyOnGeoscapeEntitySelector` | — |
| `MyRegionSe` | `Xenonauts.Strategy.Data.EntitySelectors.MyRegionSelector` | — |
| `MySlotInventorySe` | `Xenonauts.Strategy.Data.EntitySelectors.MySlotInventorySelector` | `Target`, `SlotType` |
| `MySquadronSe` | `Xenonauts.Strategy.Data.EntitySelectors.MySquadronSelector` | — |
| `OldestSe` | `Xenonauts.Strategy.Data.EntitySelectors.OldestSelector` | — |
| `OneEntitySe` | `Xenonauts.Strategy.Data.EntitySelectors.OneEntitySelector` | `OneComponent` |
| `PickedGeoBaseSelector` | `Xenonauts.Strategy.Data.EntitySelectors.PickedGeoBaseSelector` | `Target` |
| `PickedGeoRegionSelector` | `Xenonauts.Strategy.Data.EntitySelectors.PickedGeoRegionSelector` | `Target` |
| `PipelineSe` | `Xenonauts.Strategy.Data.EntitySelectors.PipelineSelector` | `Selectors` |
| `PlayerSe` | `Xenonauts.Strategy.Data.EntitySelectors.PlayerSelector` | `Player` |
| `PqSe` | `Xenonauts.Strategy.Data.EntitySelectors.PrerequisiteSelector` | `Prerequisites`, `Mode` |
| `ProjectsSelector` | `Xenonauts.Strategy.Data.EntitySelectors.ProjectsSelector` | `Project` |
| `QuerySe` | `Xenonauts.Strategy.Data.EntitySelectors.QuerySelector` | `Select`, `Where`, `Result` |
| `RandomEntitySe` | `Xenonauts.Strategy.Data.EntitySelectors.RandomEntitySelector` | `ManySelector` |
| `RandomlyPickSe` | `Xenonauts.Strategy.Data.EntitySelectors.RandomlyPickSelector` | — |
| `RegionsSe` | `Xenonauts.Strategy.Data.EntitySelectors.RegionsSelector` | `Targets`, `IncludeLostRegions` |
| `TaggedEntitySe` | `Xenonauts.Strategy.Data.EntitySelectors.TaggedEntitySelector` | `Tag` |
| `UnionManySelector` | `Xenonauts.Strategy.Data.EntitySelectors.UnionManySelector` | `Selectors` |
| `WhereSelector` | `Xenonauts.Strategy.Data.EntitySelectors.WhereSelector` | `Prerequisite` |
| `YoungestSelector` | `Xenonauts.Strategy.Data.EntitySelectors.YoungestSelector` | — |
