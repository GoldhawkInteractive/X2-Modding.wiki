# Component Reference

This reference documents all ECS component types available in Xenonauts 2 templates. Components are the building blocks of entities -- each one holds a specific piece of data (health, damage, name, position, etc.).

**How to use:** When editing template JSON files, components appear in the `_components` array. Each component uses a `$t` type key (or `$type` with the full class name). Use this reference to find which components exist and what data they hold.

**Total:** 945 component types.

> This reference is auto-generated from the game's type registry. For the type key abbreviation rules, see [[Technical Design|technical-design#type-serialization-and-the-t--type-system]].

## Air Combat Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `ACAutoEvasiveRollS` | `AirCombat.Components.AirCombatAutoEvasiveRollStrategyComponent` | `ReferenceComponent` | Reference (IAirCombatAutoEvasiveRollStrategy) |
| `ACCollisionFlags` | `AirCombat.Components.AirCombatCollisionFlags` | `DataLoadedEnum` | Enum (aircombat_collision_flags) |
| `ACCollisionMatrix` | `AirCombat.Components.AirCombatCollisionMatrixComponent` | `ListComponent` | List (AirCombatCollisionFlags) |
| `ACMapReference` | `AirCombat.Components.ACMapReferenceComponent` | `ReferenceComponent` | Reference (IReference<GameObject>) |
| `ACTargetModeS` | `AirCombat.Components.AirCombatTargetModeStrategyComponent` | `ReferenceComponent` | Reference (IAirCombatTargetModeStrategy) |
| `AllowedFormations` | `AirCombat.Components.AllowedFormationsComponent` | `IComponent` | Object (value) |
| `FormationG` | `AirCombat.Components.FormationGroup` | `IComponent` | Object |
| `FormationLink` | `AirCombat.Components.FormationLink` | `IComponent` | Object (_value) |
| `SpawnPointsLink` | `AirCombat.Components.SpawnPointsLink` | `IComponent` | Object (_values) |

## Artitas (Core ECS) Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `Bool` | `Artitas.Components.BoolComponent` | `ValueComponent` | bool |
| `CascadeAuthor` | `Artitas.Components.CascadeAuthorComponent` | `IComponent` | Object (_value) |
| `CascadeSubscribers` | `Artitas.Components.CascadeSubscribersComponent` | `IComponent` | Object |
| `ComposableFormatter` | `Artitas.Components.ComposableFormatterComponent` | `IComponent` | Object (value) |
| `DateTime` | `Artitas.Components.DateTimeComponent` | `ValueComponent` | DateTime |
| `Debugger` | `Artitas.Components.Unity.Debugger.Debugger` | `ShallowCopyReferenceComponent` | Reference (EntityViewScript) |
| `DeleteInFrames` | `Artitas.Components.DeleteInFramesComponent` | `IComponent` | Object (FramesLeft) |
| `DeleteInSeconds` | `Artitas.Components.DeleteInSecondsComponent` | `IComponent` | Object (TimeLeft) |
| `Dirty` | `Artitas.Components.Dirty` | `IComponent` | Object |
| `Double` | `Artitas.Components.DoubleComponent` | `ValueComponent` | double |
| `DynamicG` | `Artitas.Components.DynamicGroupComponent` | `IComponent` | Object (_groups, Groups) |
| `DynamicTag` | `Artitas.Components.DynamicTagComponent` | `IComponent` | Object (_tags, Tags) |
| `EntityLifecycleListener` | `Artitas.Components.EntityLifecycleListenerComponent` | `ListComponent` | List (LifecycleListener) |
| `EntityListener` | `Artitas.Components.EntityListenerComponent` | `ListComponent` | List (AComponentListener) |
| `ExcludeFromSerialization` | `Artitas.Components.ExcludeFromSerializationComponent` | `IComponent` | Object |
| `Float` | `Artitas.Components.FloatComponent` | `ValueComponent` | float |
| `GroupManager` | `Artitas.Components.GroupManagerComponent` | `IComponent` | Object (_dynamicGroups, _staticGroups) |
| `Int` | `Artitas.Components.IntComponent` | `ValueComponent` | int |
| `SerializedLinkID` | `Artitas.Components.SerializedLinkIdentifierComponent` | `ValueComponent` | Guid |
| `SerializedLinkTargeting` | `Artitas.Components.SerializedLinkTargetingComponent` | `ListComponent` | List (SerializedLinkTarget) |
| `SerializedWorld` | `Artitas.Components.SerializedWorldComponent` | `IComponent` | Object (value) |
| `TagManager` | `Artitas.Components.TagManagerComponent` | `IComponent` | Object (_dynamicTags, _staticTags) |
| `Task` | `Artitas.Components.TaskComponent` | `ReferenceComponent` | Reference (IActionable<Entity>) |
| `TemplateReference` | `Artitas.Components.TemplateReferenceComponent` | `ReferenceComponent` | Reference (IReference<Template>) |
| `TemplateRelationships` | `Artitas.Components.TemplateRelationshipsComponent` | `IComponent` | Object |
| `TimeSpan` | `Artitas.Components.TimeSpanComponent` | `ValueComponent` | TimeSpan |

## Artitas Systems Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `MarkedForDeletionGroup` | `Artitas.Systems.MarkedForDeletionGroup` | `IComponent` | Object |

## Artitas Unity Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `EditorFavorites` | `Artitas.Unity.Editors.EditorFavoritesComponent` | `ListComponent` | List (Type) |
| `EditorReadme` | `Artitas.Unity.Editors.EditorReadmeComponent` | `IComponent` | Object (value) |
| `EditorViews` | `Artitas.Unity.Editors.EditorViewsComponent` | `ListComponent` | List (IComponentsFilter) |
| `TemplateDelta` | `Artitas.Unity.Editors.TemplateDeltaComponent` | `IComponent` | Object (AddedOrChanged, Removed) |
| `TemplateEditorDecorators` | `Artitas.Unity.Editors.TemplateEditorDecoratorsComponent` | `ListComponent` | List (IEditorTab) |

## Common AI Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `Behavior` | `Common.AI.BehaviorComponent` | `ShallowCopyReferenceComponent` | Reference (IBehavior) |

## Common Animations Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `Animator` | `Common.Animations.AnimatorComponent` | `ValueComponent` | Category |
| `KeyedTween` | `Common.Animations.KeyedTweenComponent` | `IComponent` | Object (value, key) |
| `KeyedTweens` | `Common.Animations.KeyedTweensComponent` | `IComponent` | Object (value) |

## Common Assets Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `AssetComments` | `Common.Assets.AssetCommentsComponent` | `ListComponent` | List (AssetComment) |
| `AssetStatus` | `Common.Assets.AssetStatus` | `DataLoadedEnum` | Enum (asset_statuses.json) |

## Common Audio Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `AudioMaterial` | `Common.Audio.AudioMaterial` | `IComponent` | Object |

## Common Boards Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `Address` | `Common.Boards.AddressComponent` | `ValueComponent` | Address |
| `Board` | `Common.Boards.BoardComponent` | `ShallowCopyReferenceComponent` | Reference (Board) |
| `BoardParams` | `Common.Boards.BoardParamsComponent` | `ShallowCopyReferenceComponent` | Reference (BoardParam) |
| `BoardTag` | `Common.Boards.BoardTag` | `IComponent` | Object |
| `CurrentFloor` | `Common.Boards.CurrentFloorComponent` | `ValueComponent` | int |
| `Direction` | `Common.Boards.DirectionComponent` | `ValueComponent` | Direction |
| `FootprintProfile` | `Common.Boards.FootprintProfileComponent` | `IComponent` | Object (value) |
| `OnBoardG` | `Common.Boards.OnBoardGroup` | `IComponent` | Object |
| `SlotSnap` | `Common.Boards.SlotSnapComponent` | `ValueComponent` | AddressType |
| `UpperVisibleFloor` | `Common.Boards.UpperVisibleFloorComponent` | `ValueComponent` | int |

## Common Cameras Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `ActiveCameraTag` | `Common.Cameras.ActiveCameraTag` | `IComponent` | Object |
| `ParallaxMultiplier` | `Common.Cameras.ParallaxMultiplierComponent` | `ValueComponent` | Vector3 |

## Common ColorPalette Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `ColorPalette` | `Common.ColorPalette.ColorPaletteComponent` | `IComponent` | Object (value) |

## Common Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `Active` | `Common.Components.Generic.ActiveComponent` | `ValueComponent` | bool |
| `ActorVisualVariations` | `Common.Components.ActorVisualVariationsComponent` | `ListComponent` | List (AssetReference<Template>) |
| `Camera` | `Common.Components.CameraComponent` | `IComponent` | Object |
| `CameraG` | `Common.Components.CameraGroup` | `IComponent` | Object |
| `Color` | `Common.Components.ColorComponent` | `ValueComponent` | Color |
| `CommandHistoryTag` | `Common.Components.MapEditor.CommandHistory.CommandHistoryTag` | `IComponent` | Object |
| `CommandStack` | `Common.Components.MapEditor.CommandHistory.CommandStackComponent` | `ShallowCopyReferenceComponent` | Reference (CommandStack) |
| `CommandStackTracker` | `Common.Components.MapEditor.CommandHistory.CommandStackTrackerComponent` | `ShallowCopyReferenceComponent` | Reference (CommandStackTracker) |
| `CustomLevelHideBehaviour` | `Common.Components.CustomLevelHideBehaviourComponent` | `ValueComponent` | bool |
| `DecorativeChildren` | `Common.Components.DecorativeChildren` | `IComponent` | Object (_values) |
| `DecorativeParent` | `Common.Components.DecorativeParent` | `IComponent` | Object (_value) |
| `Description` | `Common.Components.DescriptionComponent` | `IComponent` | Object (value) |
| `DisableReactionFire` | `Common.Components.DisableReactionFireComponent` | `ValueComponent` | bool |
| `EquatorColor` | `Common.Components.EquatorColorComponent` | `ValueComponent` | Color |
| `FieldOfLight` | `Common.Components.FieldOfLightComponent` | `IComponent` | Object |
| `FieldOfNightVision` | `Common.Components.FieldOfNightVisionComponent` | `IComponent` | Object |
| `FieldOfView` | `Common.Components.FieldOfViewComponent` | `IComponent` | Object |
| `FieldOfViewAccumulator` | `Common.Components.FieldOfViewAccumulatorComponent` | `IComponent` | Object |
| `FirearmProfile` | `Common.Components.FirearmProfileComponent` | `EnumComponent` | Enum |
| `FloorOffsetCompatibility` | `Common.Components.FloorOffsetCompatibilityComponent` | `IComponent` | Object (value, offsets) |
| `FogOfWar` | `Common.Components.FogOfWarComponent` | `IComponent` | Object |
| `FogOfWarVisible` | `Common.Components.FogOfWarVisibleComponent` | `ValueComponent` | bool |
| `Footprint` | `Common.Components.FootprintComponent` | `IComponent` | Object |
| `GameObject` | `Common.Components.GameObjectComponent` | `IComponent` | Object (destroyOnRemove, IsSerializable) |
| `GCStateConfiguration` | `Common.Components.GCStateConfigurationComponent` | `ShallowCopyReferenceComponent` | Reference (GCStateConfiguration) |
| `GlobalFieldOfLightTag` | `Common.Components.GlobalFieldOfLightTag` | `IComponent` | Object |
| `GlobalLightT` | `Common.Components.GlobalLightTag` | `IComponent` | Object |
| `GoalLink` | `Common.Components.GoalLink` | `IComponent` | Object (_value) |
| `GroundColor` | `Common.Components.GroundColorComponent` | `ValueComponent` | Color |
| `Guid` | `Common.Components.GuidComponent` | `ValueComponent` | Guid |
| `GUIDReference` | `Common.Components.GUIDReferenceComponent` | `ValueComponent` | Guid |
| `Hands` | `Common.Components.HandsComponent` | `ValueComponent` | Hands |
| `HearingRange` | `Common.Components.HearingRange` | `RangeComponent` | RangedFloat |
| `Hideable` | `Common.Components.HideableComponent` | `ValueComponent` | bool |
| `IkLeftHandHandler` | `Common.Components.IkLeftHandHandlerComponent` | `ShallowCopyReferenceComponent` | Reference (GameObject) |
| `IkShootTarget` | `Common.Components.IkShootTargetComponent` | `IComponent` | Object |
| `Index` | `Common.Components.IndexComponent` | `ValueComponent` | int |
| `Interactive` | `Common.Components.InteractiveComponent` | `ValueComponent` | bool |
| `KeyedSortOrder` | `Common.Components.KeyedSortOrderComponent` | `IComponent` | Object (value) |
| `KeyedSprite` | `Common.Components.KeyedSpriteComponent` | `IComponent` | Object (value) |
| `KeyedText` | `Common.Components.KeyedTextComponent` | `IComponent` | Object (value) |
| `KickstarterBackerGroup` | `Common.Components.KickstarterBackerGroup` | `IComponent` | Object |
| `KnowledgeWeight` | `Common.Components.KnowledgeWeightComponent` | `ReferenceComponent` | Reference (Single[]) |
| `LightAngle` | `Common.Components.LightAngle` | `RangeComponent` | RangedFloat |
| `LightIntensity` | `Common.Components.LightIntensity` | `RangeComponent` | RangedFloat |
| `LightRange` | `Common.Components.LightRange` | `RangeComponent` | RangedFloat |
| `LocalizableGUID` | `Common.Components.LocalizableGUIDComponent` | `ListComponent` | List (LocalizableTarget) |
| `MapLayerGlobalStateTag` | `Common.Components.MapLayerGlobalStateTag` | `IComponent` | Object |
| `MapLayerGroup` | `Common.Components.MapLayerGroup` | `IComponent` | Object |
| `MapLayerGUID` | `Common.Components.MapLayerGUIDComponent` | `ValueComponent` | Guid |
| `MapLayerList` | `Common.Components.MapLayerListComponent` | `ListComponent` | List (Entity) |
| `MapLayerResolveStrategy` | `Common.Components.MapLayerResolveStrategyComponent` | `IComponent` | Object (value) |
| `Modifiers` | `Common.Components.ModifiersComponent` | `ListComponent` | List (IModifier) |
| `Name` | `Common.Components.NameComponent` | `IComponent` | Object (value) |
| `NightVisionIntensity` | `Common.Components.NightVisionIntensity` | `RangeComponent` | RangedFloat |
| `NightVisionRange` | `Common.Components.NightVisionRange` | `RangeComponent` | RangedFloat |
| `Parity` | `Common.Components.ParityComponent` | `ValueComponent` | Parity |
| `Portrait` | `Common.Components.PortraitComponent` | `ShallowCopyReferenceComponent` | Reference (AssetReference<Sprite>) |
| `Position` | `Common.Components.PositionComponent` | `ValueComponent` | Vector3 |
| `PreviewPrototype` | `Common.Components.PreviewPrototypeComponent` | `ReferenceComponent` | Reference (IReference<GameObject>) |
| `PreviewTexture` | `Common.Components.PreviewTextureComponent` | `ReferenceComponent` | Reference (IReference<Texture2D>) |
| `ProjectileSpeed` | `Common.Components.ProjectileSpeedComponent` | `RangeComponent` | RangedFloat |
| `Prototype` | `Common.Components.PrototypeComponent` | `IComponent` | Object |
| `Range` | `Common.Components.RangeComponent` | `IComponent` | Object (_min, _val, _max) |
| `Read` | `Common.Components.Generic.ReadComponent` | `ValueComponent` | bool |
| `Recoverable` | `Common.Components.Combatant.RecoverableComponent` | `IComponent` | Object |
| `ReflectionSourceCubeMap` | `Common.Components.ReflectionSourceCubeMapComponent` | `ReferenceComponent` | Reference (IReference<Cubemap>) |
| `ReloadCost` | `Common.Components.ReloadCostComponent` | `RangeComponent` | RangedFloat |
| `ReservedAction` | `Common.Components.ReservedActionComponent` | `IComponent` | Object (tuCost, actionID) |
| `Resistances` | `Common.Components.ResistancesComponent` | `IComponent` | Object (value) |
| `RootGameObjectTag` | `Common.Components.RootGameObjectTag` | `IComponent` | Object |
| `Rotation` | `Common.Components.RotationComponent` | `ValueComponent` | Quaternion |
| `Rounds` | `Common.Components.Rounds` | `RangeComponent` | RangedFloat |
| `Selected` | `Common.Components.SelectedComponent` | `ValueComponent` | bool |
| `SelectedAbility` | `Common.Components.SelectedAbilityComponent` | `IComponent` | Object (value) |
| `Silhouette` | `Common.Components.SilhouetteComponent` | `ShallowCopyReferenceComponent` | Reference (AssetReference<Sprite>) |
| `Size` | `Common.Components.SizeComponent` | `ValueComponent` | Vector3 |
| `Skybox` | `Common.Components.SkyboxComponent` | `ReferenceComponent` | Reference (IReference<Material>) |
| `SkyColor` | `Common.Components.SkyColorComponent` | `ValueComponent` | Color |
| `SortOrder` | `Common.Components.SortOrderComponent` | `ValueComponent` | float |
| `Speed` | `Common.Components.Speed` | `RangeComponent` | RangedFloat |
| `SpriteLabel` | `Common.Components.SpriteLabel` | `DataLoadedEnum` | Enum (sprite_labels) |
| `StoppingChance` | `Common.Components.StoppingChanceComponent` | `ValueComponent` | float |
| `SuppressionModifier` | `Common.Components.SuppressionModifierComponent` | `RangeComponent` | RangedFloat |
| `TargetedByLink` | `Common.Components.TargetedByLink` | `IComponent` | Object (_values) |
| `TextLabel` | `Common.Components.TextLabel` | `DataLoadedEnum` | Enum (text_labels) |
| `Texture2D` | `Common.Components.Texture2DComponent` | `ShallowCopyReferenceComponent` | Reference (Texture2D) |
| `Transformation` | `Common.Components.Transformation` | `IComponent` | Object (position, rotation, localScale) |
| `Tween` | `Common.Components.TweenComponent` | `IComponent` | Object (value, killPrevious, isDone) |
| `UIControllers` | `Common.Components.UIControllersComponent` | `ListComponent` | List (IUIController) |
| `UnlockedFSM` | `Common.Components.UnlockedStateMachineComponent` | `IComponent` | Object |
| `UnmodifiedHitPoints` | `Common.Components.UnmodifiedHitPoints` | `RangeComponent` | RangedFloat |
| `UnmodifiedTimeUnits` | `Common.Components.UnmodifiedTimeUnits` | `RangeComponent` | RangedFloat |
| `ValidationReport` | `Common.Components.ValidationReportComponent` | `ListComponent` | List (Result) |
| `Velocity` | `Common.Components.VelocityComponent` | `ValueComponent` | Vector3 |
| `Version` | `Common.Components.VersionComponent` | `IComponent` | Object (value) |
| `Visible` | `Common.Components.VisibleComponent` | `ValueComponent` | bool |
| `VisionAngle` | `Common.Components.VisionAngle` | `RangeComponent` | RangedFloat |
| `VisionRange` | `Common.Components.VisionRange` | `RangeComponent` | RangedFloat |
| `VisualChildLink` | `Common.Components.VisualChildLink` | `IComponent` | Object (_value) |
| `VisualizableG` | `Common.Components.VisualizableGroup` | `IComponent` | Object |
| `VisualizationType` | `Common.Components.VisualizationTypeComponent` | `ValueComponent` | Visualization |
| `VisualParentLink` | `Common.Components.VisualParentLink` | `IComponent` | Object (_value) |
| `VolumeCenterTop` | `Common.Components.VolumeCenterTopComponent` | `ValueComponent` | Vector3 |

## Common FSM Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `OtherTestStringFsmState` | `Common.FSM.Test.OtherTestStringFsmStateComponent` | `IComponent` | Object (state) |
| `PhasedFSMState` | `Common.FSM.Components.PhasedFSMStateComponent` | `IComponent` | Object (state) |
| `TestFsmState` | `Common.FSM.Test.TestFsmStateComponent` | `IComponent` | Object (state) |
| `TestStringFsmState` | `Common.FSM.Test.TestStringFsmStateComponent` | `IComponent` | Object (state) |

## Common Gameplay Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `AttributeGameLogicFunction` | `Common.Gameplay.RPG.AttributeGameLogicFunctionComponent` | `IComponent` | Object (AccuracyAttack, RecoilAttack, DefenceAttack) |

## Common Ink Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `InkStoryPlaybackTracker` | `Common.Ink.InkStoryPlaybackTrackerComponent` | `IComponent` | Object (value) |

## Common Layers Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `FilterLayer` | `Common.Layers.Components.FilterLayerComponent` | `IComponent` | Object (value) |
| `FilterLayerState` | `Common.Layers.Components.FilterLayerStateComponent` | `ShallowCopyReferenceComponent` | Reference (Trie<FilterLayer, FilterLayer, AggregateFilterState>) |
| `FilterLayerStateTag` | `Common.Layers.Components.FilterLayerStateTag` | `IComponent` | Object |

## Common MapLayers Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `ExcludeFromMapLayerResolvement` | `Common.MapLayers.ExcludeFromMapLayerResolvementComponent` | `IComponent` | Object |

## Common Mechanics Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `Alignment` | `Common.Mechanics.Factions.AlignmentComponent` | `IComponent` | Object (value) |
| `ControllerLink` | `Common.Mechanics.Factions.ControllerLink` | `IComponent` | Object (_value) |
| `ControllingLink` | `Common.Mechanics.Factions.ControllingLink` | `IComponent` | Object (_values) |
| `MembersLink` | `Common.Mechanics.Factions.MembersLink` | `IComponent` | Object (_values) |
| `OwnerLink` | `Common.Mechanics.Factions.OwnerLink` | `IComponent` | Object (_value) |
| `OwnsLink` | `Common.Mechanics.Factions.OwnsLink` | `IComponent` | Object (_values) |
| `PlayersG` | `Common.Mechanics.Factions.PlayersGroup` | `IComponent` | Object |
| `TeamLink` | `Common.Mechanics.Factions.TeamLink` | `IComponent` | Object (_value) |
| `TeamsGroup` | `Common.Mechanics.Factions.TeamsGroup` | `IComponent` | Object |

## Common ObjectLabels Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `AttachedObjectLabelsLink` | `Common.ObjectLabels.Components.AttachedObjectLabelsLink` | `IComponent` | Object (_values) |
| `LabelledEntityLink` | `Common.ObjectLabels.Components.LabelledEntityLink` | `IComponent` | Object (_value) |
| `ObjectLabel` | `Common.ObjectLabels.Components.ObjectLabelComponent` | `IComponent` | Object |

## Common Parcels Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `LocalResolvedMapMetaStore` | `Common.Parcels.Components.LocalResolvedMapMetaStoreComponent` | `IComponent` | Object (value) |
| `PackContents` | `Common.Parcels.Components.PackContentsComponent` | `ListComponent` | List (Template) |
| `ParcelSource` | `Common.Parcels.Components.ParcelSourceComponent` | `IComponent` | Object (value) |
| `ResolvedMapMetaProperties` | `Common.Parcels.Components.ResolvedMapMetaPropertiesComponent` | `ReferenceComponent` | Reference (IReference<Template>) |
| `UniqueInMap` | `Common.Parcels.Components.UniqueInMap` | `IComponent` | Object (value) |
| `VariantMapTag` | `Common.Parcels.Components.VariantMapTag` | `IComponent` | Object |
| `VariantPath` | `Common.Parcels.Components.VariantPathComponent` | `IComponent` | Object (value) |
| `VariantS` | `Common.Parcels.Components.VariantStrategyComponent` | `ReferenceComponent` | Reference (IVariantStrategy) |

## Common Physics3D Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `Acceleration` | `Common.Physics3D.AccelerationComponent` | `ValueComponent` | Vector3 |

## Common Picking Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `PickingMeta` | `Common.Picking.PickingMetaComponent` | `EnumComponent` | value |

## Common Regions Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `GeometryRegion` | `Common.Regions.Components.GeometryRegionComponent` | `ShallowCopyReferenceComponent` | Reference (Region) |
| `RegionChildren` | `Common.Regions.Components.RegionChildren` | `IComponent` | Object (_values) |
| `RegionG` | `Common.Regions.Components.RegionGroup` | `IComponent` | Object |
| `RegionParent` | `Common.Regions.Components.RegionParent` | `IComponent` | Object (_value) |
| `SelectedRegionTag` | `Common.Regions.Components.SelectedRegionTag` | `IComponent` | Object |

## Common RPG Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `Abilities` | `Common.RPG.AbilitiesComponent` | `IComponent` | Object (value) |
| `AbilityHistory` | `Common.RPG.AbilityHistoryComponent` | `ListComponent` | List (AbilityEvent) |
| `ActiveAbilityStorage` | `Common.RPG.ActiveAbilityStorageComponent` | `IComponent` | Object (Serialized) |
| `BoolModifierStorage` | `Common.RPG.BoolModifierStorageComponent` | `IComponent` | Object (Storage) |
| `EnumModifierStorage` | `Common.RPG.EnumModifierStorageComponent` | `IComponent` | Object (Storage) |
| `FloatModifierStorage` | `Common.RPG.FloatModifierStorageComponent` | `IComponent` | Object (Storage) |
| `IntModifierStorage` | `Common.RPG.IntModifierStorageComponent` | `IComponent` | Object (Storage) |
| `ListModifierStorage` | `Common.RPG.ListModifierStorageComponent` | `IComponent` | Object (Storage) |
| `ModifierManager` | `Common.RPG.ModifierManagerComponent` | `IComponent` | Object (value) |
| `RangeDictionaryModifierStorage` | `Common.RPG.RangeDictionaryModifierStorageComponent` | `IComponent` | Object (Storage) |
| `RangeModifierStorage` | `Common.RPG.RangeModifierStorageComponent` | `IComponent` | Object (Storage) |
| `RetargetedModifierStorage` | `Common.RPG.RetargetedModifierStorageComponent` | `IComponent` | Object (value) |
| `TimeSpanModifierStorage` | `Common.RPG.TimeSpanModifierStorageComponent` | `IComponent` | Object (Storage) |

## Common Systems Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `PortraitLayerOrder` | `Common.Systems.PortraitLayerOrder` | `DataLoadedEnum` | Enum (portrait_layer_order) |
| `TooltipReference` | `Common.Systems.TooltipReferenceComponent` | `ReferenceComponent` | Reference (IReference<GameObject>) |

## Common Taxonomies Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `Taxonomy` | `Common.Taxonomies.TaxonomyComponent` | `ValueComponent` | Taxonomy |

## Common UI Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `ScribanContext` | `Common.UI.DataStructures.ScribanContextComponent` | `IComponent` | Object (value) |
| `TestUiState` | `Common.UI.Test.TestUiStateComponent` | `IComponent` | Object (state) |
| `UIControllerReference` | `Common.UI.DataStructures.UIControllerReferenceComponent` | `ReferenceComponent` | Reference (IReference<UIElementAsset>) |
| `UIFragment` | `Common.UI.DataStructures.UIFragmentComponent` | `ShallowCopyReferenceComponent` | Reference (Type) |

## Common UID Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `UID` | `Common.UID.Components.UIDComponent` | `ValueComponent` | int |
| `UIDHeadPointer` | `Common.UID.Components.UIDHeadPointerComponent` | `ValueComponent` | int |
| `UIDPool` | `Common.UID.Components.UIDPoolComponent` | `ListComponent` | List (int) |
| `UIDPoolTag` | `Common.UID.Components.UIDPoolTagComponent` | `IComponent` | Object |

## Common Utilities Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `Sprite` | `Common.Utilities.Components.Generic.SpriteComponent` | `ShallowCopyReferenceComponent` | Reference (IReference<Sprite>) |
| `Temporary` | `Common.Utilities.Components.Generic.TemporaryComponent` | `IComponent` | Object |

## Common Validation Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `IgnoredValidators` | `Common.Validation.IgnoredValidatorsComponent` | `ListComponent` | List (Type) |

## Ground Combat (Legacy) Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `ArmourPenetrationReduction` | `GroundCombat.Components.Damage.ArmourPenetrationReduction` | `RangeComponent` | RangedFloat |
| `DamageAnimatorUpdate` | `GroundCombat.Components.Damage.DamageAnimatorUpdate` | `IComponent` | Object |
| `DamageLocation` | `GroundCombat.Components.Damage.DamageLocation` | `DataLoadedEnum` | Enum (damage_locations) |
| `DebugArcTrajectoryTest` | `GroundCombat.Components.DebugArcTrajectoryTestComponent` | `IComponent` | Object (Identifier, Angle, Resolution) |
| `DebugLineOfSightHoleTest` | `GroundCombat.Components.DebugLineOfSightHoleTestComponent` | `ValueComponent` | float |
| `DebugMovementTest` | `GroundCombat.Components.DebugMovementTestComponent` | `IComponent` | Object (UpdateEveryXSeconds, UpdateOneStep, Movement) |
| `InverseHide` | `GroundCombat.Components.Sight.InverseHideComponent` | `IComponent` | Object (Code, Author) |
| `ItemPack` | `GroundCombat.Components.Data.ItemPackComponent` | `IComponent` | Object (value) |
| `MaterialPack` | `GroundCombat.Components.Data.MaterialPackComponent` | `IComponent` | Object (value) |
| `SpeciesDamageModifier` | `GroundCombat.Components.Damage.SpeciesDamageModifierComponent` | `IComponent` | Object (value) |

## Ground Combat Systems (Legacy) Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `MoraleDeltaCause` | `GroundCombat.Systems.MoraleDeltaCauseComponent` | `IComponent` | Object (value) |
| `MoraleDeltaTarget` | `GroundCombat.Systems.MoraleDeltaTargetComponent` | `IComponent` | Object (value) |

## HawkWorks Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `ActiveScene` | `HawkWorks.Components.ActiveSceneComponent` | `ReferenceComponent` | Reference (IReference<ArtitasScene>) |
| `ExportedWorkspace` | `HawkWorks.Components.ExportedWorkspaceComponent` | `EnumComponent` | Enum |
| `ExportedWorkspaceSource` | `HawkWorks.Components.ExportedWorkspaceSourceComponent` | `ReferenceComponent` | Reference (IReference<ArtitasScene>) |
| `MapEditorTag` | `HawkWorks.Components.MapEditorTag` | `IComponent` | Object |
| `PillarRepeatFrequency` | `HawkWorks.Components.Tileset.PillarRepeatFrequencyComponent` | `ValueComponent` | int |
| `PlacementHistory` | `HawkWorks.Components.PlacementHistoryComponent` | `ListComponent` | List (IReference<Template>) |
| `PlacePillarsOnCorners` | `HawkWorks.Components.Tileset.PlacePillarsOnCornersComponent` | `ValueComponent` | bool |
| `PreviewModeActive` | `HawkWorks.Components.PreviewModeActiveComponent` | `EnumComponent` | Enum |
| `SearchBoxTemplateFilter` | `HawkWorks.Components.SearchBoxTemplateFilterComponent` | `ShallowCopyReferenceComponent` | Reference (ITemplateFilter) |
| `SelectedTemplate` | `HawkWorks.Components.SelectedTemplateComponent` | `ReferenceComponent` | Reference (IReference<Template>) |
| `TemplateClipboard` | `HawkWorks.Components.TemplateClipboardComponent` | `ReferenceComponent` | Reference (IReference<Template>) |
| `TemplatePaletteFilters` | `HawkWorks.Components.TemplatePaletteFiltersComponent` | `ListComponent` | List (ITemplateFilter) |
| `TemplatePaletteTag` | `HawkWorks.Components.TemplatePaletteTag` | `IComponent` | Object |
| `TilesetPillars` | `HawkWorks.Components.Tileset.TilesetPillarsComponent` | `IComponent` | Object (value) |
| `TilesetWalls` | `HawkWorks.Components.Tileset.TilesetWallsComponent` | `IComponent` | Object (value) |

## HawkWorks EAGLE Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `ChildrenLink` | `HawkWorks.EAGLE.Editor.Systems.ChildrenLink` | `IComponent` | Object (_values) |
| `ExportableLayer` | `HawkWorks.EAGLE.Editor.Systems.ExportableLayerComponent` | `IComponent` | Object |
| `ParentLink` | `HawkWorks.EAGLE.Editor.Systems.ParentLink` | `IComponent` | Object (_value) |

## HawkWorks Map Settings Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `BaseLayerTemplateReference` | `HawkWorks.MapSettings.BaseLayerTemplateReferenceComponent` | `ReferenceComponent` | Reference (IReference<Template>) |
| `DefaultMasterPack` | `HawkWorks.MapSettings.DefaultMasterPackComponent` | `ReferenceComponent` | Reference (IReference<Template>) |
| `EditorMapType` | `HawkWorks.MapSettings.EditorMapTypeComponent` | `EnumComponent` | Enum |
| `EnvironmentLightingTemplateReference` | `HawkWorks.MapSettings.EnvironmentLightingTemplateReferenceComponent` | `ReferenceComponent` | Reference (IReference<Template>) |
| `MapSettingsTag` | `HawkWorks.MapSettings.MapSettingsTag` | `IComponent` | Object |

## Strategy (Legacy) Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `AssignedActorsLink` | `Strategy.Components.Item.AssignedActorsLink` | `IComponent` | Object (_values) |
| `AssignedLoadoutProfileLink` | `Strategy.Components.Item.AssignedLoadoutProfileLink` | `IComponent` | Object (_value) |
| `CheckBaseStoresCapacityRequest` | `Strategy.Components.Item.CheckBaseStoresCapacityRequestComponent` | `ValueComponent` | bool |
| `CityFSM` | `Strategy.Components.Geoscape.CityStateMachineComponent` | `IComponent` | Object |
| `CrashSiteMissionDefinition` | `Strategy.Components.Aircraft.CrashSiteMissionDefinitionComponent` | `ReferenceComponent` | Reference (IReference<MissionDefinition>) |
| `GeoBaseRequisition` | `Strategy.Components.MainBase.GeoBaseRequisitionComponent` | `ListComponent` | List (Reference<Template>) |
| `GeoBaseStateMachine` | `Strategy.Components.MainBase.GeoBaseStateMachineComponent` | `IComponent` | Object |
| `GlobalVariableG` | `Strategy.Components.Globals.GlobalVariableGroup` | `IComponent` | Object |
| `HiringPoolCapacity` | `Strategy.Components.ActorPools.HiringPoolCapacityComponent` | `ValueComponent` | float |
| `HiringPoolMeta` | `Strategy.Components.ActorPools.HiringPoolMetaComponent` | `EnumComponent` | value |
| `InventorySnapshotRequest` | `Strategy.Components.Item.InventorySnapshotRequestComponent` | `ValueComponent` | bool |
| `InventoryTemplate` | `Strategy.Components.Item.InventoryTemplateComponent` | `ReferenceComponent` | Reference (IReference<Template>) |
| `KeyedCounter` | `Strategy.Components.KeyedCounterComponent` | `IComponent` | Object (value) |
| `LandSiteMissionDefinition` | `Strategy.Components.Aircraft.LandSiteMissionDefinitionComponent` | `ReferenceComponent` | Reference (IReference<MissionDefinition>) |
| `LoadoutProfileG` | `Strategy.Components.Item.LoadoutProfileGroup` | `IComponent` | Object |
| `MaxStackSize` | `Strategy.Components.MaxStackSizeComponent` | `ValueComponent` | float |
| `NameFormatter` | `Strategy.Components.NameFormatterComponent` | `IComponent` | Object (value) |
| `NoActiveResearchWarning` | `Strategy.Components.NoActiveResearchWarningComponent` | `ValueComponent` | bool |
| `OperationPoints` | `Strategy.Components.Ranges.OperationPoints` | `RangeComponent` | RangedFloat |
| `PreferredStrikeTeamSlot` | `Strategy.Components.Aircraft.PreferredStrikeTeamSlotComponent` | `ValueComponent` | int |
| `SCombatantMeta` | `Strategy.Components.Xenonaut.StrategyCombatantMetaComponent` | `EnumComponent` | value |
| `SignalUplinkCapacity` | `Strategy.Components.Ranges.SignalUplinkCapacity` | `RangeComponent` | RangedFloat |
| `SortCategoriesReference` | `Strategy.Components.SortCategoriesReferenceComponent` | `IComponent` | Object (value) |
| `SortCategoryMeta` | `Strategy.Components.SortCategoryMetaComponent` | `EnumComponent` | value |
| `SquadronLeader` | `Strategy.Components.Aircraft.SquadronLeaderComponent` | `IComponent` | Object |
| `StrikeTeamIcon` | `Strategy.Components.Aircraft.StrikeTeamIconComponent` | `ShallowCopyReferenceComponent` | Reference (AssetReference<Sprite>) |
| `StrikeTeamMeta` | `Strategy.Components.Aircraft.StrikeTeamMetaComponent` | `EnumComponent` | value |
| `StrikeTeamSlotExclusionPositions` | `Strategy.Components.Aircraft.StrikeTeamSlotExclusionPositionsComponent` | `ListComponent` | List (Vector3) |
| `StrikeTeamSlotPreferredPositions` | `Strategy.Components.Aircraft.StrikeTeamSlotPreferredPositionsComponent` | `ListComponent` | List (Vector3) |
| `WreckageSiteMissionDefinition` | `Strategy.Components.Aircraft.WreckageSiteMissionDefinitionComponent` | `ReferenceComponent` | Reference (IReference<MissionDefinition>) |

## Strategy UI (Legacy) Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `GeoscapeCityMeta` | `Strategy.UI.Components.UI.GeoscapeCityMetaComponent` | `IComponent` | Object |
| `GeoscapeIconParentLink` | `Strategy.UI.Components.UI.GeoscapeIconParentLink` | `IComponent` | Object (_value) |
| `GeoscapeIconsLink` | `Strategy.UI.Components.UI.GeoscapeIconsLink` | `IComponent` | Object (_values) |
| `GeoscapeScreen` | `Strategy.UI.Components.UI.GeoscapeScreenComponent` | `ValueComponent` | Target |

## Air Combat (Xenonauts) Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `ACAbilityDefinitions` | `Xenonauts.AirCombat.Abilities.ACAbilityDefinitionsComponent` | `ListComponent` | List (ACAbilityDefinition) |
| `ACState` | `Xenonauts.AirCombat.Core.ACStateComponent` | `IComponent` | Object (state) |
| `AirCombatDamageableLifecycleState` | `Xenonauts.AirCombat.Mechanics.AirCombatDamageableLifecycleStateComponent` | `EnumComponent` | Enum |
| `AirCombatDamageHistory` | `Xenonauts.AirCombat.Mechanics.AirCombatDamageHistoryComponent` | `ListComponent` | List (Row) |
| `AirCombatFuelLifecycleState` | `Xenonauts.AirCombat.Mechanics.AirCombatFuelLifecycleStateComponent` | `EnumComponent` | Enum |
| `AirCombatRetreatableLifecycleState` | `Xenonauts.AirCombat.Mechanics.AirCombatRetreatableLifecycleStateComponent` | `EnumComponent` | Enum |
| `AirCombatUIState` | `Xenonauts.AirCombat.UI.AirCombatUIStateComponent` | `IComponent` | Object (state) |

## Common (Xenonauts) Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `Accuracy` | `Xenonauts.Common.Stats.Accuracy` | `RangeComponent` | RangedFloat |
| `AchievementG` | `Xenonauts.Common.Achievements.AchievementGroup` | `IComponent` | Object |
| `AchievementStatG` | `Xenonauts.Common.Achievements.AchievementStatGroup` | `IComponent` | Object |
| `ActiveDifficultyConfigTag` | `Xenonauts.Common.GameDifficulty.ActiveDifficultyConfigTag` | `IComponent` | Object |
| `AircraftSlots` | `Xenonauts.Common.Components.Item.AircraftSlots` | `DataLoadedEnum` | Enum (inventory/aircraft_slots) |
| `AmmoStandard` | `Xenonauts.Common.Mechanics.Weapons.AmmoStandard` | `DataLoadedEnum` | Enum (ammo_standards) |
| `ArmourSlots` | `Xenonauts.Common.Components.Item.ArmourSlots` | `DataLoadedEnum` | Enum (inventory/armour_slots) |
| `BackerChance` | `Xenonauts.Common.Components.BackerChance` | `ValueComponent` | int |
| `BackerListReference` | `Xenonauts.Common.Components.BackerListReferenceComponent` | `ReferenceComponent` | Reference (IReference<BackerList>) |
| `Biome` | `Xenonauts.Common.Components.Biome` | `DataLoadedEnum` | Enum (biomes) |
| `Blackboard` | `Xenonauts.Common.Components.BlackboardComponent` | `IComponent` | Object (value) |
| `BlockInjuryRecovery` | `Xenonauts.Common.Components.Combatant.BlockInjuryRecoveryComponent` | `ValueComponent` | bool |
| `BlueprintT` | `Xenonauts.Common.Components.BlueprintTag` | `DataLoadedEnum` | Enum (blueprint_tags) |
| `BodyID` | `Xenonauts.Common.Assets.Identifiers.BodyIdentifierComponent` | `IComponent` | Object |
| `BodySize` | `Xenonauts.Common.Components.BodySize` | `DataLoadedEnum` | Enum (body_sizes) |
| `Bravery` | `Xenonauts.Common.Stats.Bravery` | `RangeComponent` | RangedFloat |
| `BuildingLocationCategory` | `Xenonauts.Common.Components.Building.BuildingLocationCategory` | `DataLoadedEnum` | Enum (building_location_categories) |
| `Callsign` | `Xenonauts.Common.Components.CallsignComponent` | `IComponent` | Object (value) |
| `CampaignPlayTime` | `Xenonauts.Common.Components.CampaignPlayTimeComponent` | `ValueComponent` | TimeSpan |
| `CampaignSetting` | `Xenonauts.Common.Campaign.CampaignSetting` | `DataLoadedEnum` | Enum (campaign_settings) |
| `CampaignSettings` | `Xenonauts.Common.Campaign.CampaignSettingsComponent` | `IComponent` | Object (value) |
| `CampaignState` | `Xenonauts.Common.Components.CampaignStateComponent` | `EnumComponent` | value |
| `CampaignT` | `Xenonauts.Common.CampaignTag` | `IComponent` | Object |
| `CanAbortMission` | `Xenonauts.Common.Components.CanAbortMissionComponent` | `ValueComponent` | bool |
| `CancelBuildingAudio` | `Xenonauts.Common.Components.Building.CancelBuildingAudioComponent` | `ListComponent` | List (AssetReference<AudioClip>) |
| `Capacity` | `Xenonauts.Common.Stats.Capacity` | `RangeComponent` | RangedFloat |
| `CarrierLink` | `Xenonauts.Common.Components.Item.CarrierLink` | `IComponent` | Object (_value) |
| `ChanceToDestroyOnImpact` | `Xenonauts.Common.Components.ChanceToDestroyOnImpactComponent` | `RangeComponent` | RangedFloat |
| `CharacterDialogueUIState` | `Xenonauts.Common.UI.Systems.CharacterDialogueUIStateComponent` | `IComponent` | Object (state) |
| `CombatantMeta` | `Xenonauts.Common.Components.Combatant.CombatantMetaComponent` | `EnumComponent` | value |
| `CombatantMissionHistory` | `Xenonauts.Common.Components.Combatant.CombatantMissionHistoryComponent` | `ListComponent` | List (Guid) |
| `CombatantSlots` | `Xenonauts.Common.Components.Item.CombatantSlots` | `DataLoadedEnum` | Enum (inventory/combatant_slots) |
| `CompatibleAmmo` | `Xenonauts.Common.Mechanics.Weapons.CompatibleAmmoComponent` | `IComponent` | Object (value) |
| `ConceptG` | `Xenonauts.Common.Concepts.ConceptGroup` | `IComponent` | Object |
| `ConstructBuildingAudio` | `Xenonauts.Common.Components.Building.ConstructBuildingAudioComponent` | `ListComponent` | List (AssetReference<AudioClip>) |
| `ContainerSlots` | `Xenonauts.Common.Components.Item.ContainerSlots` | `DataLoadedEnum` | Enum (inventory/container_slots) |
| `DefaultAmmo` | `Xenonauts.Common.Components.Item.DefaultAmmoComponent` | `ReferenceComponent` | Reference (IReference<Template>) |
| `DefaultArmour` | `Xenonauts.Common.Components.Item.DefaultArmourComponent` | `ReferenceComponent` | Reference (IReference<Template>) |
| `Defence` | `Xenonauts.Common.Stats.Defence` | `RangeComponent` | RangedFloat |
| `DemolishBuildingAudio` | `Xenonauts.Common.Components.Building.DemolishBuildingAudioComponent` | `ListComponent` | List (AssetReference<AudioClip>) |
| `DiffConfigG` | `Xenonauts.Common.GameDifficulty.DifficultyConfigGroup` | `IComponent` | Object |
| `DifficultyConfigReference` | `Xenonauts.Common.GameDifficulty.DifficultyConfigReferenceComponent` | `ReferenceComponent` | Reference (IReference<Template>) |
| `DifficultyModified` | `Xenonauts.Common.GameDifficulty.DifficultyModifiedComponent` | `ListComponent` | List (Record) |
| `DiffLevel` | `Xenonauts.Common.GameDifficulty.DifficultyLevelComponent` | `ValueComponent` | float |
| `DiffModifiable` | `Xenonauts.Common.GameDifficulty.DifficultyModifiableComponent` | `ListComponent` | List (DifficultyModifiableTarget) |
| `DiffSettingConfig` | `Xenonauts.Common.GameDifficulty.DifficultySettingConfigComponent` | `ReferenceComponent` | Reference (IDifficultySettingConfig) |
| `DiffSettingG` | `Xenonauts.Common.GameDifficulty.DifficultySettingGroup` | `IComponent` | Object |
| `DiffSettings` | `Xenonauts.Common.GameDifficulty.DifficultySettingsComponent` | `ListComponent` | List (Record) |
| `DiffSettingType` | `Xenonauts.Common.GameDifficulty.DifficultySettingType` | `DataLoadedEnum` | Enum (difficulty_setting_types) |
| `DisableBuildingAudio` | `Xenonauts.Common.Components.Building.DisableBuildingAudioComponent` | `ListComponent` | List (AssetReference<AudioClip>) |
| `DisbandAircraftAudio` | `Xenonauts.Common.Components.Aircraft.DisbandAircraftAudioComponent` | `ListComponent` | List (AssetReference<AudioClip>) |
| `DropItemAudio` | `Xenonauts.Common.Components.Item.DropItemAudioComponent` | `ListComponent` | List (AssetReference<AudioClip>) |
| `DropshipID` | `Xenonauts.Common.Components.DropshipIdentifier` | `DataLoadedEnum` | Enum (dropships) |
| `EnableBuildingAudio` | `Xenonauts.Common.Components.Building.EnableBuildingAudioComponent` | `ListComponent` | List (AssetReference<AudioClip>) |
| `EnemyQuantity` | `Xenonauts.Common.GameDifficulty.EnemyQuantity` | `DataLoadedEnum` | Enum (enemy_quantities) |
| `Ethnicity` | `Xenonauts.Common.Components.Ethnicity` | `DataLoadedEnum` | Enum (ethnicities) |
| `Experience` | `Xenonauts.Common.Components.Combatant.ExperienceComponent` | `IComponent` | Object (value) |
| `FirearmSlots` | `Xenonauts.Common.Components.Item.FirearmSlots` | `DataLoadedEnum` | Enum (inventory/firearm_slots) |
| `FireSounds` | `Xenonauts.Common.Components.Item.FireSoundsComponent` | `IComponent` | Object |
| `FurtherInformation` | `Xenonauts.Common.Components.MissionBriefings.FurtherInformationComponent` | `ListComponent` | List (string) |
| `GameOverG` | `Xenonauts.Common.GameOvers.GameOverGroup` | `IComponent` | Object |
| `GameOverSelectionS` | `Xenonauts.Common.GameOvers.GameOverSelectionStrategyComponent` | `ListComponent` | List (IGameOverSelectionStrategy) |
| `GameOverType` | `Xenonauts.Common.GameOvers.GameOverType` | `DataLoadedEnum` | Enum (game_over_types) |
| `GameOverUIState` | `Xenonauts.Common.GameOvers.GameOverUIStateComponent` | `IComponent` | Object (state) |
| `Gender` | `Xenonauts.Common.Components.Gender` | `DataLoadedEnum` | Enum (genders) |
| `History` | `Xenonauts.Common.Components.Combatant.HistoryComponent` | `IComponent` | Object (value) |
| `HitPoints` | `Xenonauts.Common.Stats.HitPoints` | `RangeComponent` | RangedFloat |
| `Injuries` | `Xenonauts.Common.Components.Combatant.InjuriesComponent` | `ListComponent` | List (InjuryDefinition) |
| `InjuriesDuration` | `Xenonauts.Common.Components.Combatant.InjuriesDurationComponent` | `IComponent` | Object (value) |
| `InventoryLink` | `Xenonauts.Common.Components.Item.InventoryLink` | `IComponent` | Object (_values) |
| `InventoryLookupCacheStrategy` | `Xenonauts.Common.Components.Item.InventoryLookupCacheStrategyComponent` | `ShallowCopyReferenceComponent` | Reference (Type) |
| `InventoryRevision` | `Xenonauts.Common.Components.Item.InventoryRevisionComponent` | `ValueComponent` | uint |
| `InventorySlotAddEffects` | `Xenonauts.Common.Components.Item.InventorySlotAddEffectsComponent` | `ListComponent` | List (IEntityEffect) |
| `InventorySlotMeta` | `Xenonauts.Common.Components.Item.InventorySlotMetaComponent` | `EnumComponent` | value |
| `InventorySlotOwnerLink` | `Xenonauts.Common.Components.Item.InventorySlotOwnerLink` | `IComponent` | Object (_value) |
| `InventorySlotPairLink` | `Xenonauts.Common.Components.Item.InventorySlotPairLink` | `IComponent` | Object (_value) |
| `InventorySlotRemoveEffects` | `Xenonauts.Common.Components.Item.InventorySlotRemoveEffectsComponent` | `ListComponent` | List (IEntityEffect) |
| `InventorySlotSize` | `Xenonauts.Common.Components.Item.InventorySlotSize` | `RangeComponent` | RangedFloat |
| `InventorySlotsLink` | `Xenonauts.Common.Components.Item.InventorySlotsLink` | `IComponent` | Object (_values) |
| `InventorySlotType` | `Xenonauts.Common.Components.Item.InventorySlotTypeComponent` | `ListComponent` | List (IInventorySlotType) |
| `InventorySlotWithSizeDefaultOrientation` | `Xenonauts.Common.Components.Item.InventorySlotWithSizeDefaultOrientationComponent` | `ValueComponent` | Orientation |
| `InventoryTaxonomy` | `Xenonauts.Common.Components.InventoryTaxonomyComponent` | `ValueComponent` | Taxonomy |
| `InventoryTemplateReferenceLookupCache` | `Xenonauts.Common.Components.Item.InventoryTemplateReferenceLookupCacheComponent` | `IComponent` | Object (value) |
| `ItemID` | `Xenonauts.Common.Components.Item.ItemIDComponent` | `ReferenceComponent` | Reference (IReference<Template>) |
| `ItemRequest` | `Xenonauts.Common.Components.Item.ItemRequestComponent` | `ReferenceComponent` | Reference (IItemRequestStrategy) |
| `ItemRequestResult` | `Xenonauts.Common.Components.Item.ItemRequestResultComponent` | `ValueComponent` | Result |
| `ItemRequestStatus` | `Xenonauts.Common.Components.Item.ItemRequestStatusComponent` | `EnumComponent` | value |
| `LaunchAircraftAudio` | `Xenonauts.Common.Components.Aircraft.LaunchAircraftAudioComponent` | `ListComponent` | List (AssetReference<AudioClip>) |
| `LoadProgress` | `Xenonauts.Common.Components.LoadProgress` | `RangeComponent` | RangedFloat |
| `LossConditions` | `Xenonauts.Common.Components.MissionBriefings.LossConditionsComponent` | `ListComponent` | List (string) |
| `MainBaseSlots` | `Xenonauts.Common.Components.Item.MainBaseSlots` | `DataLoadedEnum` | Enum (inventory/main_base_slots) |
| `MapCategory` | `Xenonauts.Common.Components.MapCategory` | `DataLoadedEnum` | Enum (map_categories) |
| `MapMetaT` | `Xenonauts.Common.Components.MapMetaTag` | `DataLoadedEnum` | Enum (map_meta_tags) |
| `MarkedForCleanupGroup` | `Xenonauts.Common.Cleanup.MarkedForCleanupGroup` | `IComponent` | Object |
| `Medals` | `Xenonauts.Common.Components.Combatant.MedalsComponent` | `ListComponent` | List (IMedalDefinition) |
| `MeshInstance` | `Xenonauts.Common.Components.MeshInstanceComponent` | `ValueComponent` | int |
| `MissionBriefingReference` | `Xenonauts.Common.Components.MissionBriefings.MissionBriefingReferenceComponent` | `ReferenceComponent` | Reference (IReference<Template>) |
| `MissionHistory` | `Xenonauts.Common.Components.Combatant.MissionHistoryComponent` | `ListComponent` | List (MissionInfo) |
| `MissionReports` | `Xenonauts.Common.Components.MissionReportsComponent` | `ListComponent` | List (IObjectiveReport) |
| `MissionRules` | `Xenonauts.Common.Components.MissionRules` | `DataLoadedEnum` | Enum (mission_rules) |
| `MissionSlots` | `Xenonauts.Common.Components.Item.MissionSlots` | `DataLoadedEnum` | Enum (inventory/mission_slots) |
| `MissionState` | `Xenonauts.Common.Components.MissionState` | `DataLoadedEnum` | Enum (mission_states) |
| `ParcelMetaT` | `Xenonauts.Common.Components.ParcelMetaTag` | `DataLoadedEnum` | Enum (parcel_meta_tags) |
| `PickupItemAudio` | `Xenonauts.Common.Components.Item.PickupItemAudioComponent` | `ListComponent` | List (AssetReference<AudioClip>) |
| `PreferredTimeOfDay` | `Xenonauts.Common.Components.PreferredTimeOfDay` | `DataLoadedEnum` | Enum (times_of_day) |
| `PreferredWeather` | `Xenonauts.Common.Components.PreferredWeather` | `DataLoadedEnum` | Enum (weather_types) |
| `Priority` | `Xenonauts.Common.Components.PriorityComponent` | `ValueComponent` | float |
| `Progress` | `Xenonauts.Common.Components.Combatant.ProgressComponent` | `IComponent` | Object (value) |
| `ProgressAchievementStatReference` | `Xenonauts.Common.Achievements.ProgressAchievementStatReferenceComponent` | `ReferenceComponent` | Reference (AssetReference<Template>) |
| `ProgressHistory` | `Xenonauts.Common.Components.Combatant.ProgressHistoryComponent` | `IComponent` | Object (value) |
| `PsionicStrength` | `Xenonauts.Common.Stats.PsionicStrength` | `RangeComponent` | RangedFloat |
| `Rank` | `Xenonauts.Common.Components.Combatant.Rank` | `DataLoadedEnum` | Enum (ranks) |
| `RecoveredBody` | `Xenonauts.Common.Components.Combatant.RecoveredBodyComponent` | `IComponent` | Object (value) |
| `RecoveredItems` | `Xenonauts.Common.Components.Combatant.RecoveredItemsComponent` | `ListComponent` | List (OddmentTable<IReference<Template>>) |
| `Reflexes` | `Xenonauts.Common.Stats.Reflexes` | `RangeComponent` | RangedFloat |
| `RegionAudio` | `Xenonauts.Common.Components.RegionAudioComponent` | `IComponent` | Object (Material, Clip) |
| `RoleGroup` | `Xenonauts.Common.Components.RoleGroup` | `DataLoadedEnum` | Enum (rolegroups) |
| `Seed` | `Xenonauts.Common.Components.SeedComponent` | `ShallowCopyReferenceComponent` | Reference (UInt32[]) |
| `SingletonG` | `Xenonauts.Common.Components.SingletonGroup` | `IComponent` | Object |
| `SpawnStatus` | `Xenonauts.Common.Components.Combatant.SpawnStatusComponent` | `ValueComponent` | Status |
| `Species` | `Xenonauts.Common.Components.Species` | `DataLoadedEnum` | Enum (species) |
| `SquadAssignment` | `Xenonauts.Common.Components.Combatant.SquadAssignment` | `DataLoadedEnum` | Enum (squad_assignments) |
| `SquadCombatRole` | `Xenonauts.Common.Components.Combatant.SquadCombatRole` | `DataLoadedEnum` | Enum (squad_combat_roles) |
| `SquadGuid` | `Xenonauts.Common.Components.Combatant.SquadGuidComponent` | `IComponent` | Object (value) |
| `SquadSpawnStrategy` | `Xenonauts.Common.Components.Combatant.SquadSpawnStrategy` | `DataLoadedEnum` | Enum (squad_spawn_strategies) |
| `Strength` | `Xenonauts.Common.Stats.Strength` | `RangeComponent` | RangedFloat |
| `Stress` | `Xenonauts.Common.Components.Combatant.Stress` | `RangeComponent` | RangedFloat |
| `Stun` | `Xenonauts.Common.Stats.Stun` | `RangeComponent` | RangedFloat |
| `SubBiome` | `Xenonauts.Common.Components.SubBiome` | `DataLoadedEnum` | Enum (sub_biomes) |
| `TimeOfDay` | `Xenonauts.Common.Components.TimeOfDay` | `DataLoadedEnum` | Enum (times_of_day) |
| `TimeUnits` | `Xenonauts.Common.Stats.TimeUnits` | `RangeComponent` | RangedFloat |
| `Turns` | `Xenonauts.Common.Components.Turns` | `RangeComponent` | RangedFloat |
| `TutorialNotificationG` | `Xenonauts.Common.Tutorials.TutorialNotificationGroup` | `IComponent` | Object |
| `TutorialNotificationUIState` | `Xenonauts.Common.Tutorials.TutorialNotificationUIStateComponent` | `IComponent` | Object (state) |
| `Tutorials` | `Xenonauts.Common.Tutorials.TutorialsComponent` | `IComponent` | Object (value) |
| `UFOType` | `Xenonauts.Common.Components.UFOType` | `DataLoadedEnum` | Enum (ufos) |
| `VictoryConditions` | `Xenonauts.Common.Components.MissionBriefings.VictoryConditionsComponent` | `ListComponent` | List (string) |
| `Weather` | `Xenonauts.Common.Components.Weather` | `DataLoadedEnum` | Enum (weather_types) |
| `Weight` | `Xenonauts.Common.Stats.Weight` | `RangeComponent` | RangedFloat |
| `XenopediaEntryG` | `Xenonauts.Common.Xenopedia.XenopediaEntryGroup` | `IComponent` | Object |
| `XenopediaMeta` | `Xenonauts.Common.Xenopedia.XenopediaMetaComponent` | `EnumComponent` | value |
| `XenopediaParent` | `Xenonauts.Common.Xenopedia.XenopediaParentComponent` | `ReferenceComponent` | Reference (IReference<Template>) |

## Ground Combat Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `AccuracyReduction` | `Xenonauts.GroundCombat.Props.AccuracyReductionComponent` | `ValueComponent` | float |
| `ActiveItemLink` | `Xenonauts.GroundCombat.ActiveItemLink` | `IComponent` | Object (_value) |
| `ActivePlayerTag` | `Xenonauts.GroundCombat.ActivePlayerTag` | `IComponent` | Object |
| `ActorG` | `Xenonauts.GroundCombat.Components.Groups.ActorGroup` | `IComponent` | Object |
| `Affliction` | `Xenonauts.GroundCombat.Components.Affliction` | `DataLoadedEnum` | Enum (affliction_types) |
| `AI` | `Xenonauts.GroundCombat.Components.AIComponent` | `ValueComponent` | Strength |
| `AIArchetype` | `Xenonauts.GroundCombat.Components.AIArchetypeComponent` | `DataLoadedEnum` | Enum (ai_archetype) |
| `AIDecision` | `Xenonauts.GroundCombat.Components.AIDecisionComponent` | `IComponent` | Object (MoveChanceModifier, RecklessnessPercent, KillBonusScale) |
| `AILayerFunctions` | `Xenonauts.GroundCombat.Components.AILayerFunctionsComponent` | `IComponent` | Object (value) |
| `AIObjectives` | `Xenonauts.GroundCombat.Components.AIObjectivesComponent` | `ListComponent` | List (string) |
| `AIStatus` | `Xenonauts.GroundCombat.Components.AIStatusComponent` | `ValueComponent` | Status |
| `AITactics` | `Xenonauts.GroundCombat.Components.AITacticsComponent` | `DataLoadedEnum` | Enum (ai_tactics) |
| `AIWeightDefinition` | `Xenonauts.GroundCombat.Components.AIWeightDefinitionComponent` | `IComponent` | Object (value) |
| `AIWeights` | `Xenonauts.GroundCombat.Components.AIWeightsComponent` | `IComponent` | Object (value) |
| `AmmoG` | `Xenonauts.GroundCombat.Components.Groups.AmmoGroup` | `IComponent` | Object |
| `AmmoID` | `Xenonauts.GroundCombat.Assets.Identifiers.AmmoIdentifierComponent` | `DataLoadedEnum` | Enum (ammo_identifiers) |
| `AmmoVelocity` | `Xenonauts.GroundCombat.Components.AmmoVelocityComponent` | `ValueComponent` | float |
| `Animated` | `Xenonauts.GroundCombat.Components.AnimatedComponent` | `ValueComponent` | bool |
| `ArmorID` | `Xenonauts.GroundCombat.Assets.Identifiers.ArmorIdentifierComponent` | `DataLoadedEnum` | Enum (armor_identifiers) |
| `ArmourDestruction` | `Xenonauts.GroundCombat.ArmourDestruction` | `RangeComponent` | RangedFloat |
| `ArmourDestructionModifier` | `Xenonauts.GroundCombat.ArmourDestructionModifier` | `RangeComponent` | RangedFloat |
| `ArmourG` | `Xenonauts.GroundCombat.Components.Groups.ArmourGroup` | `IComponent` | Object |
| `ArmourPenetration` | `Xenonauts.GroundCombat.ArmourPenetration` | `RangeComponent` | RangedFloat |
| `AttachmentG` | `Xenonauts.GroundCombat.Components.Groups.AttachmentGroup` | `IComponent` | Object |
| `BleedChance` | `Xenonauts.GroundCombat.Mechanics.Afflictions.Bleeding.BleedChance` | `RangeComponent` | RangedFloat |
| `BleedDamage` | `Xenonauts.GroundCombat.Mechanics.Afflictions.Bleeding.BleedDamage` | `RangeComponent` | RangedFloat |
| `BleedWoundHealChance` | `Xenonauts.GroundCombat.Mechanics.Afflictions.Bleeding.BleedWoundHealChance` | `RangeComponent` | RangedFloat |
| `BleedWounds` | `Xenonauts.GroundCombat.Mechanics.Afflictions.Bleeding.BleedWounds` | `RangeComponent` | RangedFloat |
| `BleedWoundsInAttack` | `Xenonauts.GroundCombat.Mechanics.Afflictions.Bleeding.BleedWoundsInAttack` | `RangeComponent` | RangedFloat |
| `BodyActorLink` | `Xenonauts.GroundCombat.BodyActorLink` | `IComponent` | Object (_value) |
| `BodyItemLink` | `Xenonauts.GroundCombat.BodyItemLink` | `IComponent` | Object (_value) |
| `CombatantAnimation` | `Xenonauts.GroundCombat.Components.CombatantAnimationComponent` | `IComponent` | Object (value) |
| `CombatantsG` | `Xenonauts.GroundCombat.Components.Groups.CombatantsGroup` | `IComponent` | Object |
| `Cover` | `Xenonauts.GroundCombat.Boards.Natures.CoverComponent` | `EnumComponent` | value |
| `CoverModelGroup` | `Xenonauts.GroundCombat.Components.Groups.CoverModelGroup` | `IComponent` | Object |
| `CurrentMap` | `Xenonauts.GroundCombat.Components.CurrentMapComponent` | `ShallowCopyReferenceComponent` | Reference (AssetReference<ArtitasScene>) |
| `Damage` | `Xenonauts.GroundCombat.Damage` | `RangeComponent` | RangedFloat |
| `DamageHistory` | `Xenonauts.GroundCombat.Components.DamageHistoryComponent` | `ListComponent` | List (StatChangeReport) |
| `DamageModifier` | `Xenonauts.GroundCombat.DamageModifier` | `RangeComponent` | RangedFloat |
| `DamageState` | `Xenonauts.GroundCombat.Components.DamageStateComponent` | `IComponent` | Object (CurrentState, value) |
| `DamageSyncChildrenLink` | `Xenonauts.GroundCombat.Components.DamageSyncChildrenLink` | `IComponent` | Object (isCyclic, handledInPhase, _values) |
| `DamageSyncCreationS` | `Xenonauts.GroundCombat.Components.DamageSyncCreationStrategyComponent` | `ReferenceComponent` | Reference (IDamageSyncCreationStrategy) |
| `DamageSyncParentLink` | `Xenonauts.GroundCombat.Components.DamageSyncParentLink` | `IComponent` | Object (_value) |
| `DamageSyncS` | `Xenonauts.GroundCombat.Components.DamageSyncStrategyComponent` | `EnumComponent` | Enum |
| `DamageType` | `Xenonauts.GroundCombat.Components.DamageTypeComponent` | `DataLoadedEnum` | Enum (damage_types) |
| `DamageVector` | `Xenonauts.GroundCombat.Components.DamageVectorComponent` | `IComponent` | Object (value) |
| `DoorState` | `Xenonauts.GroundCombat.Components.DoorStateComponent` | `IComponent` | Object (CurrentState, value) |
| `EMPDamage` | `Xenonauts.GroundCombat.EMPDamage` | `RangeComponent` | RangedFloat |
| `EnemyToBeSkipped` | `Xenonauts.GroundCombat.EnemyToBeSkippedComponent` | `IComponent` | Object (value) |
| `EnvironmentEffect` | `Xenonauts.GroundCombat.Components.EnvironmentEffectComponent` | `ListComponent` | List (IEnvironmentEffect) |
| `EnvironmentEffectState` | `Xenonauts.GroundCombat.Components.EnvironmentEffectStateComponent` | `IComponent` | Object (CurrentState, value) |
| `ExecutingOverwatchTag` | `Xenonauts.GroundCombat.ExecutingOverwatchTag` | `IComponent` | Object |
| `FirearmDefinition` | `Xenonauts.GroundCombat.Components.FirearmDefinitionComponent` | `ShallowCopyReferenceComponent` | Reference (Projectile) |
| `FireModes` | `Xenonauts.GroundCombat.Components.FireModes` | `DataLoadedEnum` | Enum (fire_modes) |
| `FloorOffset` | `Xenonauts.GroundCombat.Boards.Natures.FloorOffsetComponent` | `EnumComponent` | value |
| `FloorSubOffset` | `Xenonauts.GroundCombat.Boards.Natures.FloorSubOffsetComponent` | `EnumComponent` | value |
| `ForceFireOverride` | `Xenonauts.GroundCombat.Components.ForceFireOverrideComponent` | `ValueComponent` | bool |
| `FrillsDefinition` | `Xenonauts.GroundCombat.FrillsDefinitionComponent` | `ShallowCopyReferenceComponent` | Reference (IReference<DestructionFrillsPrefabScript>) |
| `FrillsGO` | `Xenonauts.GroundCombat.FrillsGOComponent` | `ShallowCopyReferenceComponent` | Reference (DestructionFrillsPrefabScript) |
| `GameLockTag` | `Xenonauts.GroundCombat.GameLockTag` | `IComponent` | Object |
| `GameLogic` | `Xenonauts.GroundCombat.Boards.Natures.GameLogicComponent` | `EnumComponent` | value |
| `GCAbilityDefinitions` | `Xenonauts.GroundCombat.Components.GCAbilityDefinitionsComponent` | `ListComponent` | List (GCAbilityDefinition) |
| `GCCombatantMeta` | `Xenonauts.GroundCombat.Components.GCCombatantMetaComponent` | `EnumComponent` | value |
| `GCItemMeta` | `Xenonauts.GroundCombat.Components.GCItemMetaComponent` | `EnumComponent` | value |
| `GCLogicPhaseState` | `Xenonauts.GroundCombat.GCLogicPhaseStateComponent` | `IComponent` | Object (state) |
| `GCModuleMeta` | `Xenonauts.GroundCombat.Components.GCModuleMetaComponent` | `EnumComponent` | value |
| `Highlight` | `Xenonauts.GroundCombat.UI.Components.HighlightComponent` | `IComponent` | Object (parts, color) |
| `HighlightPreference` | `Xenonauts.GroundCombat.UI.Components.HighlightPreferenceComponent` | `ValueComponent` | Method |
| `Hooks` | `Xenonauts.GroundCombat.Scripts.Hooks` | `DataLoadedEnum` | Enum (hooks) |
| `IgnorableCorner` | `Xenonauts.GroundCombat.Boards.Natures.IgnorableCornerComponent` | `EnumComponent` | value |
| `InteractivesG` | `Xenonauts.GroundCombat.Components.Groups.InteractivesGroup` | `IComponent` | Object |
| `InteractiveState` | `Xenonauts.GroundCombat.Components.InteractiveStateComponent` | `IComponent` | Object (CurrentState, value) |
| `InventoryMovementS` | `Xenonauts.GroundCombat.Components.InventoryMovementStrategyComponent` | `ListComponent` | List (ItemTransferCost) |
| `InventoryMovementTracking` | `Xenonauts.GroundCombat.Components.InventoryMovementTrackingComponent` | `IComponent` | Object (value) |
| `ItemActivatorLink` | `Xenonauts.GroundCombat.ItemActivatorLink` | `IComponent` | Object (_value) |
| `ItemAnimationSetID` | `Xenonauts.GroundCombat.Components.ItemAnimationSetIdentifierComponent` | `DataLoadedEnum` | Enum (item_animation_sets) |
| `ItemSets` | `Xenonauts.GroundCombat.Components.ItemSetsComponent` | `ListComponent` | List (List<Entity>) |
| `ItemSetSlots` | `Xenonauts.GroundCombat.Components.ItemSetSlotsComponent` | `ValueComponent` | int |
| `ItemsG` | `Xenonauts.GroundCombat.Components.Groups.ItemsGroup` | `IComponent` | Object |
| `LastLocalPlayerTag` | `Xenonauts.GroundCombat.LastLocalPlayerTag` | `IComponent` | Object |
| `Layer` | `Xenonauts.GroundCombat.Boards.Natures.LayerComponent` | `EnumComponent` | value |
| `LifeStatus` | `Xenonauts.GroundCombat.Components.LifeStatusComponent` | `EnumComponent` | value |
| `LoadedAmmoLink` | `Xenonauts.GroundCombat.LoadedAmmoLink` | `IComponent` | Object (_value) |
| `LoadedWeaponLink` | `Xenonauts.GroundCombat.LoadedWeaponLink` | `IComponent` | Object (_value) |
| `LocalPlayersGroup` | `Xenonauts.GroundCombat.Components.Groups.LocalPlayersGroup` | `IComponent` | Object |
| `LongRange` | `Xenonauts.GroundCombat.LongRange` | `RangeComponent` | RangedFloat |
| `LongRangeBonus` | `Xenonauts.GroundCombat.LongRangeBonus` | `RangeComponent` | RangedFloat |
| `MainHandLink` | `Xenonauts.GroundCombat.MainHandLink` | `IComponent` | Object (_value) |
| `MainHolderLink` | `Xenonauts.GroundCombat.MainHolderLink` | `IComponent` | Object (_value) |
| `MaterialID` | `Xenonauts.GroundCombat.Assets.Identifiers.MaterialIdentifierComponent` | `DataLoadedEnum` | Enum (material_identifiers) |
| `MeleeDefence` | `Xenonauts.GroundCombat.MeleeDefence` | `RangeComponent` | RangedFloat |
| `Meta` | `Xenonauts.GroundCombat.Boards.Natures.MetaComponent` | `EnumComponent` | value |
| `MindWarAttackerLink` | `Xenonauts.GroundCombat.MindWarAttackerLink` | `IComponent` | Object (_value) |
| `MindWarTargetsLink` | `Xenonauts.GroundCombat.MindWarTargetsLink` | `IComponent` | Object (_values) |
| `MissionTag` | `Xenonauts.GroundCombat.Components.MissionTag` | `IComponent` | Object |
| `MissionTargetG` | `Xenonauts.GroundCombat.Components.Groups.MissionTargetGroup` | `IComponent` | Object |
| `ModuleCategory` | `Xenonauts.GroundCombat.Components.ModuleCategory` | `DataLoadedEnum` | Enum (module_category) |
| `ModuleID` | `Xenonauts.GroundCombat.Assets.Identifiers.ModuleIdentifierComponent` | `DataLoadedEnum` | Enum (module_identifiers) |
| `Morale` | `Xenonauts.GroundCombat.Mechanics.Morales.Morale` | `RangeComponent` | RangedFloat |
| `MoveNode` | `Xenonauts.GroundCombat.Components.MoveNodeComponent` | `ValueComponent` | int |
| `Objectives` | `Xenonauts.GroundCombat.Components.ObjectivesComponent` | `ListComponent` | List (Objective) |
| `OffHandLink` | `Xenonauts.GroundCombat.OffHandLink` | `IComponent` | Object (_value) |
| `OffHolderLink` | `Xenonauts.GroundCombat.OffHolderLink` | `IComponent` | Object (_value) |
| `OriginalSpawnPoint` | `Xenonauts.GroundCombat.Components.OriginalSpawnPointComponent` | `IComponent` | Object (SpawnRegion, Restrictions) |
| `OuterBorderGroup` | `Xenonauts.GroundCombat.Components.OuterBorderGroup` | `IComponent` | Object |
| `OverwatchExecutionQueueGroup` | `Xenonauts.GroundCombat.Components.Groups.OverwatchExecutionQueueGroup` | `IComponent` | Object |
| `OverwatchGroup` | `Xenonauts.GroundCombat.Components.Groups.OverwatchGroup` | `IComponent` | Object |
| `OverwatchingPlayerTag` | `Xenonauts.GroundCombat.OverwatchingPlayerTag` | `IComponent` | Object |
| `OverwatchReaction` | `Xenonauts.GroundCombat.OverwatchReactionComponent` | `ValueComponent` | bool |
| `OverwatchTargetTag` | `Xenonauts.GroundCombat.OverwatchTargetTag` | `IComponent` | Object |
| `PathChildren` | `Xenonauts.GroundCombat.UI.Components.PathChildren` | `IComponent` | Object (_values) |
| `PathHighlightedEntities` | `Xenonauts.GroundCombat.UI.Components.PathHighlightedEntitiesComponent` | `ListComponent` | List (Entity) |
| `Pathing` | `Xenonauts.GroundCombat.Boards.Natures.PathingComponent` | `EnumComponent` | value |
| `PathingCost` | `Xenonauts.GroundCombat.Boards.Natures.PathingCostComponent` | `EnumComponent` | value |
| `PathParent` | `Xenonauts.GroundCombat.UI.Components.PathParent` | `IComponent` | Object (_value) |
| `PatrolDestinationLink` | `Xenonauts.GroundCombat.Components.PatrolDestinationLink` | `IComponent` | Object (_value) |
| `PatrolHistory` | `Xenonauts.GroundCombat.Components.PatrolHistoryComponent` | `ListComponent` | List (TTuple<Entity, int>) |
| `PatrolleeLink` | `Xenonauts.GroundCombat.Components.PatrolleeLink` | `IComponent` | Object (_value) |
| `PatrolMoveChance` | `Xenonauts.GroundCombat.Components.PatrolMoveChanceComponent` | `ValueComponent` | float |
| `PatrolRouteRestriction` | `Xenonauts.GroundCombat.Components.PatrolRouteRestrictionComponent` | `IComponent` | Object |
| `Pellets` | `Xenonauts.GroundCombat.Pellets` | `RangeComponent` | RangedFloat |
| `PickupablesG` | `Xenonauts.GroundCombat.Components.Groups.PickupablesGroup` | `IComponent` | Object |
| `Playable` | `Xenonauts.GroundCombat.Boards.Natures.PlayableComponent` | `EnumComponent` | value |
| `PlayersQueue` | `Xenonauts.GroundCombat.Components.PlayersQueueComponent` | `ListComponent` | List (Entity) |
| `Projectile` | `Xenonauts.GroundCombat.Components.ProjectileComponent` | `ShallowCopyReferenceComponent` | Reference (Projectile) |
| `ProjectileAuthorLink` | `Xenonauts.GroundCombat.ProjectileAuthorLink` | `IComponent` | Object (_value) |
| `ProjectilesGroup` | `Xenonauts.GroundCombat.Components.Groups.ProjectilesGroup` | `IComponent` | Object |
| `ProjectilesLink` | `Xenonauts.GroundCombat.ProjectilesLink` | `IComponent` | Object (_values) |
| `QueuedShots` | `Xenonauts.GroundCombat.Components.QueuedShotsComponent` | `ListComponent` | List (Shot) |
| `QuickItemHandLink` | `Xenonauts.GroundCombat.QuickItemHandLink` | `IComponent` | Object (_value) |
| `QuickItemHolderLink` | `Xenonauts.GroundCombat.QuickItemHolderLink` | `IComponent` | Object (_value) |
| `ReactionModifier` | `Xenonauts.GroundCombat.ReactionModifier` | `RangeComponent` | RangedFloat |
| `Recoil` | `Xenonauts.GroundCombat.Recoil` | `RangeComponent` | RangedFloat |
| `Reinforcements` | `Xenonauts.GroundCombat.Components.ReinforcementsComponent` | `ListComponent` | List (SpawnRule) |
| `RoleIcon` | `Xenonauts.GroundCombat.Components.RoleIconComponent` | `ShallowCopyReferenceComponent` | Reference (AssetReference<Sprite>) |
| `RoleName` | `Xenonauts.GroundCombat.Components.RoleNameComponent` | `IComponent` | Object (value) |
| `RuntimeCreated` | `Xenonauts.GroundCombat.Components.RuntimeCreatedComponent` | `ValueComponent` | bool |
| `SearchArea` | `Xenonauts.GroundCombat.SearchAreaComponent` | `ListComponent` | List (SearchBlock) |
| `SelectedCombatant` | `Xenonauts.GroundCombat.SelectedCombatant` | `IComponent` | Object (_value) |
| `Selector` | `Xenonauts.GroundCombat.Selector` | `IComponent` | Object (_value) |
| `ShortRange` | `Xenonauts.GroundCombat.ShortRange` | `RangeComponent` | RangedFloat |
| `ShortRangeBonus` | `Xenonauts.GroundCombat.ShortRangeBonus` | `RangeComponent` | RangedFloat |
| `Shots` | `Xenonauts.GroundCombat.Shots` | `RangeComponent` | RangedFloat |
| `Sight` | `Xenonauts.GroundCombat.Boards.Natures.SightComponent` | `EnumComponent` | value |
| `SightingState` | `Xenonauts.GroundCombat.Components.SightingStateComponent` | `ValueComponent` | Status |
| `SourceAbility` | `Xenonauts.GroundCombat.Components.SourceAbilityComponent` | `ShallowCopyReferenceComponent` | Reference (AbilityState) |
| `SpawnPoint` | `Xenonauts.GroundCombat.Components.SpawnPointComponent` | `IComponent` | Object |
| `SpawnPointsG` | `Xenonauts.GroundCombat.Components.Groups.SpawnPointsGroup` | `IComponent` | Object |
| `SpawnTarget` | `Xenonauts.GroundCombat.Components.SpawnTarget` | `DataLoadedEnum` | Enum (spawn_targets) |
| `StanceState` | `Xenonauts.GroundCombat.Components.StanceStateComponent` | `IComponent` | Object (CurrentState, value) |
| `StressDeltaCause` | `Xenonauts.GroundCombat.Systems.StressDeltaCauseComponent` | `IComponent` | Object (value) |
| `StressDeltaTarget` | `Xenonauts.GroundCombat.Systems.StressDeltaTargetComponent` | `IComponent` | Object (value) |
| `StunDamage` | `Xenonauts.GroundCombat.StunDamage` | `RangeComponent` | RangedFloat |
| `StunDamageModifier` | `Xenonauts.GroundCombat.StunDamageModifier` | `RangeComponent` | RangedFloat |
| `SuppressedGroup` | `Xenonauts.GroundCombat.Components.Groups.SuppressedGroup` | `IComponent` | Object |
| `Suppression` | `Xenonauts.GroundCombat.Suppression` | `RangeComponent` | RangedFloat |
| `SuppressionDamage` | `Xenonauts.GroundCombat.SuppressionDamage` | `RangeComponent` | RangedFloat |
| `Switcher` | `Xenonauts.GroundCombat.Boards.Natures.SwitcherComponent` | `EnumComponent` | value |
| `TeleporterCode` | `Xenonauts.GroundCombat.Components.TeleporterCodeComponent` | `IComponent` | Object (value) |
| `TurnOwnerPlayerTag` | `Xenonauts.GroundCombat.TurnOwnerPlayerTag` | `IComponent` | Object |
| `TurnStatus` | `Xenonauts.GroundCombat.Components.TurnStatusComponent` | `EnumComponent` | Enum |
| `UnitAnimationSetIdentifier` | `Xenonauts.GroundCombat.Components.UnitAnimationSetIdentifierComponent` | `DataLoadedEnum` | Enum (unit_animation_sets) |
| `VisibleCombatants` | `Xenonauts.GroundCombat.VisibleCombatantsComponent` | `IComponent` | Object (value) |
| `VisibleCombatantsAccumulator` | `Xenonauts.GroundCombat.VisibleCombatantsAccumulatorComponent` | `IComponent` | Object (value) |
| `VisualizationTilesGroup` | `Xenonauts.GroundCombat.Components.Groups.VisualizationTilesGroup` | `IComponent` | Object |
| `WeaponID` | `Xenonauts.GroundCombat.Assets.Identifiers.WeaponIdentifierComponent` | `DataLoadedEnum` | Enum (weapon_identifiers) |
| `WeaponsG` | `Xenonauts.GroundCombat.Components.Groups.WeaponsGroup` | `IComponent` | Object |
| `WeaponType` | `Xenonauts.GroundCombat.Components.WeaponTypeComponent` | `EnumComponent` | Enum |
| `WearerLink` | `Xenonauts.GroundCombat.WearerLink` | `IComponent` | Object (_value) |
| `WearingLink` | `Xenonauts.GroundCombat.WearingLink` | `IComponent` | Object (_value) |
| `WorldSpaceUIHaloGroup` | `Xenonauts.GroundCombat.UI.Components.WorldSpaceUIHaloGroup` | `IComponent` | Object |
| `WorldSpaceUIPathGroup` | `Xenonauts.GroundCombat.UI.Components.WorldSpaceUIPathGroup` | `IComponent` | Object |
| `WorldSpaceUISelectionFrameGroup` | `Xenonauts.GroundCombat.UI.Components.WorldSpaceUISelectionFrameGroup` | `IComponent` | Object |

## Libraries Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `TransformationSyncMode` | `Xenonauts.Libraries.Common.Code.Graphics.GameObject.TransformationSyncModeComponent` | `ValueComponent` | SyncMode |

## Main Menu Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `MainMenuUiState` | `Xenonauts.MainMenu.Components.MainMenuUiStateComponent` | `IComponent` | Object (state) |

## Strategy Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `ACAcceleration` | `Xenonauts.Strategy.Components.AirCombatAccelerationComponent` | `ValueComponent` | float |
| `ACAIS` | `Xenonauts.Strategy.Components.AirCombatAIStrategyComponent` | `ReferenceComponent` | Reference (IAirCombatAIBehaviour) |
| `ACAmmo` | `Xenonauts.Strategy.Components.AirCombatAmmoComponent` | `RangeComponent` | RangedFloat |
| `ACArmor` | `Xenonauts.Strategy.Components.AirCombatArmorComponent` | `RangeComponent` | RangedFloat |
| `ACArmorPenetration` | `Xenonauts.Strategy.Components.AirCombatArmorPenetrationComponent` | `RangeComponent` | RangedFloat |
| `ACArmorReduction` | `Xenonauts.Strategy.Components.AirCombatArmorReductionComponent` | `RangeComponent` | RangedFloat |
| `ACAttackMode` | `Xenonauts.Strategy.Components.AirCombatAttackMode` | `DataLoadedEnum` | Enum (aircombat_attack_mode) |
| `ACBalancingArmor` | `Xenonauts.Strategy.Components.AirCombatBalancingArmorComponent` | `ValueComponent` | float |
| `ACBalancingHitPoints` | `Xenonauts.Strategy.Components.AirCombatBalancingHitPointsComponent` | `ValueComponent` | float |
| `ACBattlefieldSize` | `Xenonauts.Strategy.Components.AirCombatBattlefieldSizeComponent` | `ValueComponent` | float |
| `ACDeployRegion` | `Xenonauts.Strategy.Components.ACDeployRegionComponent` | `IComponent` | Object (deployType, player, overrideType) |
| `ACEquipmentTileWidth` | `Xenonauts.Strategy.Components.AirCombatEquipmentTileWidthComponent` | `ValueComponent` | ValueType |
| `ACEvasiveRollAutoActivate` | `Xenonauts.Strategy.Components.AirCombatEvasiveRollAutoActivateComponent` | `ValueComponent` | bool |
| `ACFirePermission` | `Xenonauts.Strategy.Components.AirCombatFirePermissionComponent` | `ValueComponent` | bool |
| `ACFuel` | `Xenonauts.Strategy.Components.AirCombatFuel` | `RangeComponent` | RangedFloat |
| `ACFuelConsumptionRate` | `Xenonauts.Strategy.Components.AirCombatFuelConsumptionRateComponent` | `RangeComponent` | RangedFloat |
| `ACIntendedSpeed` | `Xenonauts.Strategy.Components.AirCombatIntendedSpeedComponent` | `ValueComponent` | float |
| `ACLockRange` | `Xenonauts.Strategy.Components.AirCombatLockRangeComponent` | `ValueComponent` | float |
| `ACManeuverPermitted` | `Xenonauts.Strategy.Components.AirCombatManeuverPermittedComponent` | `ValueComponent` | bool |
| `ACMinWeaponRange` | `Xenonauts.Strategy.Components.AirCombatMinWeaponRangeComponent` | `ValueComponent` | float |
| `ACPatrolPoint` | `Xenonauts.Strategy.Components.ACPatrolPointComponent` | `IComponent` | Object (moveIndex) |
| `ACProjectileG` | `Xenonauts.Strategy.Components.AirCombatProjectileGroup` | `IComponent` | Object |
| `ACShields` | `Xenonauts.Strategy.Components.AirCombatShieldsComponent` | `RangeComponent` | RangedFloat |
| `ACShieldsRegeneration` | `Xenonauts.Strategy.Components.AirCombatShieldsRegenerationComponent` | `RangeComponent` | RangedFloat |
| `ACSpawnPoint` | `Xenonauts.Strategy.Components.ACSpawnPointComponent` | `IComponent` | Object (supportedMembers) |
| `ACSpeed` | `Xenonauts.Strategy.Components.AirCombatSpeedComponent` | `RangeComponent` | RangedFloat |
| `ACStance` | `Xenonauts.Strategy.Components.AirCombatStanceComponent` | `ValueComponent` | Stance |
| `ActionCurve` | `Xenonauts.Strategy.Components.ActionCurveComponent` | `IComponent` | Object (value) |
| `ActivitiesLink` | `Xenonauts.Strategy.Components.ActivitiesLink` | `IComponent` | Object (_values) |
| `ActivityControllerLink` | `Xenonauts.Strategy.Components.ActivityControllerLink` | `IComponent` | Object (_value) |
| `ActivityFSM` | `Xenonauts.Strategy.Components.ActivityStateMachineComponent` | `IComponent` | Object |
| `ActivityIcon` | `Xenonauts.Strategy.Components.ActivityIconComponent` | `ShallowCopyReferenceComponent` | Reference (AssetReference<GameObject>) |
| `ActivityTargetLink` | `Xenonauts.Strategy.Components.ActivityTargetLink` | `IComponent` | Object (_value) |
| `ActorRequisition` | `Xenonauts.Strategy.Components.ActorRequisitionComponent` | `ListComponent` | List (Reference<Template>) |
| `ACTurnAcceleration` | `Xenonauts.Strategy.Components.AirCombatTurnAccelerationComponent` | `ValueComponent` | float |
| `ACTurnSpeed` | `Xenonauts.Strategy.Components.AirCombatTurnSpeedComponent` | `RangeComponent` | RangedFloat |
| `ACUIPortrait` | `Xenonauts.Strategy.Components.AirCombatUIPortraitComponent` | `ShallowCopyReferenceComponent` | Reference (AssetReference<Sprite>) |
| `ACWeaponArc` | `Xenonauts.Strategy.Components.AirCombatWeaponArcComponent` | `ValueComponent` | int |
| `ACWeaponDamage` | `Xenonauts.Strategy.Components.AirCombatWeaponDamageComponent` | `RangeComponent` | RangedFloat |
| `ACWeaponDamageMultiplier` | `Xenonauts.Strategy.Components.AirCombatWeaponDamageMultiplierComponent` | `IComponent` | Object (value) |
| `ACWeaponMeta` | `Xenonauts.Strategy.Components.AirCombatWeaponMetaComponent` | `EnumComponent` | value |
| `ACWeaponRange` | `Xenonauts.Strategy.Components.AirCombatWeaponRangeComponent` | `ValueComponent` | float |
| `ACWeaponReloadCountdown` | `Xenonauts.Strategy.Components.AirCombatWeaponReloadCountdownComponent` | `ValueComponent` | float |
| `ACWeaponReloadTime` | `Xenonauts.Strategy.Components.AirCombatWeaponReloadTimeComponent` | `ValueComponent` | float |
| `ACWeaponVisualizationMode` | `Xenonauts.Strategy.Components.AirCombatWeaponVisualizationModeComponent` | `EnumComponent` | Enum |
| `AdjacencyEffects` | `Xenonauts.Strategy.Components.AdjacencyEffectsComponent` | `ListComponent` | List (PrerequisiteEffect) |
| `AdjacencyEffectsBookkeeping` | `Xenonauts.Strategy.Components.AdjacencyEffectsBookkeepingComponent` | `ListComponent` | List (AppliedAdjacencyEffectRecord) |
| `Age` | `Xenonauts.Strategy.Components.AgeComponent` | `RangeComponent` | RangedFloat |
| `AirCombatAttackersLink` | `Xenonauts.Strategy.Components.AirCombatAttackersLink` | `IComponent` | Object (_values) |
| `AirCombatDestinationLink` | `Xenonauts.Strategy.Components.AirCombatDestinationLink` | `IComponent` | Object (_value) |
| `AirCombatDestinationPointGroup` | `Xenonauts.Strategy.Components.AirCombatDestinationPointGroup` | `IComponent` | Object |
| `AirCombatDestinationType` | `Xenonauts.Strategy.Components.AirCombatDestinationTypeComponent` | `EnumComponent` | Enum |
| `AirCombatHitPointsType` | `Xenonauts.Strategy.Components.AirCombatHitPointsType` | `DataLoadedEnum` | Enum (aircombat_hitpoints_type) |
| `AirCombatMovePathEndLink` | `Xenonauts.Strategy.Components.AirCombatMovePathEndLink` | `IComponent` | Object (_value) |
| `AirCombatMovePathEndsLink` | `Xenonauts.Strategy.Components.AirCombatMovePathEndsLink` | `IComponent` | Object (_values) |
| `AirCombatMovePathGroup` | `Xenonauts.Strategy.Components.AirCombatMovePathGroup` | `IComponent` | Object |
| `AirCombatMovePathsLink` | `Xenonauts.Strategy.Components.AirCombatMovePathsLink` | `IComponent` | Object (_values) |
| `AirCombatMovePathStartLink` | `Xenonauts.Strategy.Components.AirCombatMovePathStartLink` | `IComponent` | Object (_value) |
| `AirCombatMovePathStartsLink` | `Xenonauts.Strategy.Components.AirCombatMovePathStartsLink` | `IComponent` | Object (_values) |
| `AirCombatShieldGroup` | `Xenonauts.Strategy.Components.AirCombatShieldGroup` | `IComponent` | Object |
| `AirCombatStartingSpeed` | `Xenonauts.Strategy.Components.AirCombatStartingSpeedComponent` | `ValueComponent` | float |
| `AirCombatTargetLink` | `Xenonauts.Strategy.Components.AirCombatTargetLink` | `IComponent` | Object (_value) |
| `AirCombatThrottle` | `Xenonauts.Strategy.Components.AirCombatThrottleComponent` | `ValueComponent` | float |
| `AirCombatThrottleActive` | `Xenonauts.Strategy.Components.AirCombatThrottleActiveComponent` | `ValueComponent` | bool |
| `AirCombatThrottleLocked` | `Xenonauts.Strategy.Components.AirCombatThrottleLockedComponent` | `ValueComponent` | bool |
| `AirCombatUILabelGroup` | `Xenonauts.Strategy.Components.AirCombatUILabelGroup` | `IComponent` | Object |
| `AirCombatUILabelsLink` | `Xenonauts.Strategy.Components.AirCombatUILabelsLink` | `IComponent` | Object (_values) |
| `AirCombatUILabelTargetLink` | `Xenonauts.Strategy.Components.AirCombatUILabelTargetLink` | `IComponent` | Object (_value) |
| `AirCombatVisualizeFireWeaponArc` | `Xenonauts.Strategy.Components.AirCombatVisualizeFireWeaponArcComponent` | `ValueComponent` | bool |
| `AirCombatVisualizeLockWeaponArc` | `Xenonauts.Strategy.Components.AirCombatVisualizeLockWeaponArcComponent` | `ValueComponent` | bool |
| `AirCombatWeaponLockCountdown` | `Xenonauts.Strategy.Components.AirCombatWeaponLockCountdownComponent` | `ValueComponent` | float |
| `AirCombatWeaponLockTime` | `Xenonauts.Strategy.Components.AirCombatWeaponLockTimeComponent` | `ValueComponent` | float |
| `AircraftCapacity` | `Xenonauts.Strategy.Components.AircraftCapacityComponent` | `ValueComponent` | int |
| `AircraftEquipmentID` | `Xenonauts.Strategy.Components.AircraftEquipmentIdentifierComponent` | `DataLoadedEnum` | Enum (aircraft_equipment_identifiers) |
| `AircraftEquipmentMeta` | `Xenonauts.Strategy.Components.AircraftEquipmentMetaComponent` | `EnumComponent` | value |
| `AircraftFSM` | `Xenonauts.Strategy.Components.AircraftStateMachineComponent` | `IComponent` | Object |
| `AircraftG` | `Xenonauts.Strategy.Components.AircraftGroup` | `IComponent` | Object |
| `AircraftMeta` | `Xenonauts.Strategy.Components.AircraftMeta` | `DataLoadedEnum` | Enum (aircraft_meta) |
| `AircraftRequisition` | `Xenonauts.Strategy.Components.AircraftRequisitionComponent` | `ListComponent` | List (Reference<Template>) |
| `AirInterceptionSuccessChance` | `Xenonauts.Strategy.Components.AirInterceptionSuccessChance` | `ValueComponent` | float |
| `Alenium` | `Xenonauts.Strategy.Components.AleniumComponent` | `ValueComponent` | int |
| `AlienBaseGroup` | `Xenonauts.Strategy.Components.AlienBaseGroup` | `IComponent` | Object |
| `AlienInvasionT` | `Xenonauts.Strategy.Components.AlienInvasionTag` | `IComponent` | Object |
| `AlienThreat` | `Xenonauts.Strategy.Components.AlienThreat` | `RangeComponent` | RangedFloat |
| `Altitude` | `Xenonauts.Strategy.Components.Altitude` | `DataLoadedEnum` | Enum (altitudes) |
| `AnomalySeverity` | `Xenonauts.Strategy.Components.AnomalySeverity` | `DataLoadedEnum` | Enum (anomaly_severities) |
| `ArmorRepair` | `Xenonauts.Strategy.Components.ArmorRepairComponent` | `IComponent` | Object (amount, duration) |
| `ArmoryBackgroundSprite` | `Xenonauts.Strategy.Components.ArmoryBackgroundSpriteComponent` | `ShallowCopyReferenceComponent` | Reference (AssetReference<Sprite>) |
| `AssignedAircraftLink` | `Xenonauts.Strategy.Components.AssignedAircraftLink` | `IComponent` | Object (_values) |
| `AssignedPersonnelLink` | `Xenonauts.Strategy.Components.Personnel.AssignedPersonnelLink` | `IComponent` | Object (_values) |
| `AssignedPersonnelOwnerLink` | `Xenonauts.Strategy.Components.Personnel.AssignedPersonnelOwnerLink` | `IComponent` | Object (_value) |
| `AssignedStrikeTeamMemberLink` | `Xenonauts.Strategy.Components.AssignedStrikeTeamMemberLink` | `IComponent` | Object (_value) |
| `AssignedStrikeTeamSlotLink` | `Xenonauts.Strategy.Components.AssignedStrikeTeamSlotLink` | `IComponent` | Object (_value) |
| `AssignmentEffects` | `Xenonauts.Strategy.Data.SlotEffects.AssignmentEffectsComponent` | `ListComponent` | List (SlotEffect) |
| `AuthorLink` | `Xenonauts.Strategy.Components.AuthorLink` | `IComponent` | Object (_value) |
| `AutoAssignmentPriority` | `Xenonauts.Strategy.Components.AutoAssignmentPriorityComponent` | `ValueComponent` | float |
| `BiomeOddmentTable` | `Xenonauts.Strategy.Components.BiomeOddmentTableComponent` | `IComponent` | Object (value) |
| `BuildingFSM` | `Xenonauts.Strategy.Components.BuildingStateMachineComponent` | `IComponent` | Object |
| `BuildingG` | `Xenonauts.Strategy.Components.BuildingGroup` | `IComponent` | Object |
| `BuildingGrid` | `Xenonauts.Strategy.Components.BuildingGridComponent` | `ShallowCopyReferenceComponent` | Reference (BuildingGrid) |
| `BuildingGridParameters` | `Xenonauts.Strategy.Components.BuildingGridParametersComponent` | `ShallowCopyReferenceComponent` | Reference (BuildingGridParameters) |
| `BuildingParcel` | `Xenonauts.Strategy.Components.BuildingParcelComponent` | `ReferenceComponent` | Reference (IReference<Template>) |
| `BuildingPersonnelSlotPrerequisites` | `Xenonauts.Strategy.Components.BuildingPersonnelSlotPrerequisitesComponent` | `ListComponent` | List (IPrerequisite) |
| `BuildingPoints` | `Xenonauts.Strategy.Components.BuildingPoints` | `RangeComponent` | RangedFloat |
| `BuildingsLink` | `Xenonauts.Strategy.Components.BuildingsLink` | `IComponent` | Object (_values) |
| `BuildingSprite` | `Xenonauts.Strategy.Components.BuildingSpriteComponent` | `IComponent` | Object (value) |
| `BuildSiteLink` | `Xenonauts.Strategy.Components.BuildSiteLink` | `IComponent` | Object (_value) |
| `BuyPrice` | `Xenonauts.Strategy.Components.BuyPriceComponent` | `ValueComponent` | float |
| `BuyPriceMarketUpdateDelta` | `Xenonauts.Strategy.Components.BuyPriceMarketUpdateDeltaComponent` | `ValueComponent` | float |
| `BuyPriceMax` | `Xenonauts.Strategy.Components.BuyPriceMaxComponent` | `ValueComponent` | float |
| `BuyPriceMin` | `Xenonauts.Strategy.Components.BuyPriceMinComponent` | `ValueComponent` | float |
| `BuyPriceTransactionDelta` | `Xenonauts.Strategy.Components.BuyPriceTransactionDeltaComponent` | `ValueComponent` | float |
| `Cash` | `Xenonauts.Strategy.Components.Cash` | `RangeComponent` | RangedFloat |
| `CityG` | `Xenonauts.Strategy.Components.CityGroup` | `IComponent` | Object |
| `ClaimedItemsLink` | `Xenonauts.Strategy.Components.ClaimedItemsLink` | `IComponent` | Object (_values) |
| `ClockStep` | `Xenonauts.Strategy.Components.ClockStep` | `DataLoadedEnum` | Enum (steps) |
| `CombatRating` | `Xenonauts.Strategy.Components.Ranges.CombatRating` | `RangeComponent` | RangedFloat |
| `CompleteRequest` | `Xenonauts.Strategy.Components.CompleteRequestComponent` | `ValueComponent` | bool |
| `ConstructingLink` | `Xenonauts.Strategy.Components.ConstructingLink` | `IComponent` | Object (_values) |
| `ConstructionAssignmentEffects` | `Xenonauts.Strategy.Data.SlotEffects.ConstructionAssignmentEffectsComponent` | `ListComponent` | List (SlotEffect) |
| `ConstructorLink` | `Xenonauts.Strategy.Components.ConstructorLink` | `IComponent` | Object (_value) |
| `ContainingProjectQueue` | `Xenonauts.Strategy.Components.ContainingProjectQueueComponent` | `ShallowCopyReferenceComponent` | Reference (Entity) |
| `CreatedMissionsLink` | `Xenonauts.Strategy.Components.CreatedMissionsLink` | `IComponent` | Object (_values) |
| `CreationTime` | `Xenonauts.Strategy.Components.MainBase.CreationTimeComponent` | `ValueComponent` | DateTime |
| `DateOfBirth` | `Xenonauts.Strategy.Components.DateOfBirthComponent` | `ValueComponent` | DateTime |
| `DefaultLoadoutProfile` | `Xenonauts.Strategy.Components.DefaultLoadoutProfileComponent` | `ShallowCopyReferenceComponent` | Reference (IDefaultLoadoutProfileStrategy) |
| `DestructionAudio` | `Xenonauts.Strategy.Components.DestructionAudioComponent` | `ListComponent` | List (AssetReference<AudioClip>) |
| `DestructionPrefab` | `Xenonauts.Strategy.Components.DestructionPrefabComponent` | `ShallowCopyReferenceComponent` | Reference (AssetReference<GameObject>) |
| `DetectionLayer` | `Xenonauts.Strategy.Components.Radar.DetectionLayer` | `DataLoadedEnum` | Enum (detection_layers) |
| `DetectionS` | `Xenonauts.Strategy.Components.Radar.DetectionStrategyComponent` | `ShallowCopyReferenceComponent` | Reference (DetectionStrategy) |
| `DetectionState` | `Xenonauts.Strategy.Components.Radar.DetectionStateComponent` | `IComponent` | Object |
| `DivisionType` | `Xenonauts.Strategy.Components.DivisionTypeComponent` | `EnumComponent` | value |
| `DoomsdayCounter` | `Xenonauts.Strategy.Components.DoomsdayCounter` | `RangeComponent` | RangedFloat |
| `Duration` | `Xenonauts.Strategy.Components.MainBase.DurationComponent` | `IComponent` | Object (current, target, active) |
| `EndGamePoints` | `Xenonauts.Strategy.Components.EndGamePoints` | `RangeComponent` | RangedFloat |
| `EngineeringPoints` | `Xenonauts.Strategy.Components.EngineeringPoints` | `RangeComponent` | RangedFloat |
| `EquipmentCapacity` | `Xenonauts.Strategy.Components.EquipmentCapacity` | `RangeComponent` | RangedFloat |
| `EquipmentUsage` | `Xenonauts.Strategy.Components.EquipmentUsage` | `RangeComponent` | RangedFloat |
| `Essential` | `Xenonauts.Strategy.Components.EssentialComponent` | `ValueComponent` | bool |
| `Expense` | `Xenonauts.Strategy.Systems.ExpenseComponent` | `ValueComponent` | float |
| `ExpenseModel` | `Xenonauts.Strategy.Components.ExpenseModelComponent` | `ShallowCopyReferenceComponent` | Reference (IExpenseModel) |
| `Flag` | `Xenonauts.Strategy.Components.FlagComponent` | `IComponent` | Object (value) |
| `FlatRelationsFunding` | `Xenonauts.Strategy.Components.FlatRelationsFunding` | `RangeComponent` | RangedFloat |
| `Fuel` | `Xenonauts.Strategy.Components.Fuel` | `RangeComponent` | RangedFloat |
| `FuelConsumptionRate` | `Xenonauts.Strategy.Components.FuelConsumptionRateComponent` | `ValueComponent` | float |
| `FuelMode` | `Xenonauts.Strategy.Components.FuelModeComponent` | `ValueComponent` | Mode |
| `FuelRefillRate` | `Xenonauts.Strategy.Components.FuelRefillRateComponent` | `ValueComponent` | float |
| `FundingActive` | `Xenonauts.Strategy.Systems.FundingActiveComponent` | `ValueComponent` | bool |
| `FundingCategory` | `Xenonauts.Strategy.Systems.FundingCategory` | `ValueComponent` | Taxonomy |
| `FundingGroupingS` | `Xenonauts.Strategy.Systems.FundingGroupingStrategyComponent` | `ReferenceComponent` | Reference (IGroupingStrategy) |
| `FundingReports` | `Xenonauts.Strategy.Systems.FundingReportsComponent` | `ListComponent` | List (FundingReport) |
| `GameLogicSortOrder` | `Xenonauts.Strategy.Components.GameLogicSortOrder` | `DataLoadedEnum` | Enum (game_logic_sort_orders) |
| `GCMapCounter` | `Xenonauts.Strategy.Components.GCMapCounterComponent` | `IComponent` | Object (value) |
| `GeoBaseGroup` | `Xenonauts.Strategy.Components.GeoBaseGroup` | `IComponent` | Object |
| `GeoRegion` | `Xenonauts.Strategy.Components.GeoRegionComponent` | `EnumComponent` | Enum |
| `GeoRegionG` | `Xenonauts.Strategy.Components.GeoRegionGroup` | `IComponent` | Object |
| `GeoscapeCameraTag` | `Xenonauts.Strategy.Components.GeoscapeCameraTag` | `IComponent` | Object |
| `GeoscapeClockSteps` | `Xenonauts.Strategy.Components.MainBase.GeoscapeClockStepsComponent` | `IComponent` | Object (value) |
| `GeoscapeClockT` | `Xenonauts.Strategy.Components.MainBase.GeoscapeClockTag` | `IComponent` | Object |
| `GeoscapeDateTime` | `Xenonauts.Strategy.Components.MainBase.GeoscapeDateTimeComponent` | `ValueComponent` | DateTime |
| `GeoscapeIconID` | `Xenonauts.Strategy.Components.Assets.GeoscapeIconIdentifier` | `DataLoadedEnum` | Enum (geoscape_icon_identifiers) |
| `GeoscapeInteractFSM` | `Xenonauts.Strategy.Components.GeoscapeInteractStateMachineComponent` | `IComponent` | Object |
| `GeoscapePositionAnchor` | `Xenonauts.Strategy.Components.GeoscapePositionAnchor` | `ShallowCopyReferenceComponent` | Reference (ScreenTrackWorldCoordinatesBehaviour) |
| `GeoscapeScheduler` | `Xenonauts.Strategy.Components.MainBase.GeoscapeSchedulerComponent` | `IComponent` | Object (value) |
| `GeoscapeScheduleTarget` | `Xenonauts.Strategy.Components.MainBase.GeoscapeScheduleTargetComponent` | `IComponent` | Object (Target, Key, ScheduledTask) |
| `GeoscapeZoom` | `Xenonauts.Strategy.Events.GeoscapeZoom` | `DataLoadedEnum` | Enum (geoscape_zoom) |
| `GeoscapeZoomLevel` | `Xenonauts.Strategy.Events.GeoscapeZoomLevelComponent` | `ValueComponent` | GeoscapeZoomLevel |
| `HangaredAircraftLink` | `Xenonauts.Strategy.Components.HangaredAircraftLink` | `IComponent` | Object (_values) |
| `HangarLink` | `Xenonauts.Strategy.Components.HangarLink` | `IComponent` | Object (_value) |
| `HardpointType` | `Xenonauts.Strategy.Components.HardpointType` | `DataLoadedEnum` | Enum (hardpoint_type) |
| `HiringPoolG` | `Xenonauts.Strategy.Components.HiringPoolGroup` | `IComponent` | Object |
| `HitPointRegenerate` | `Xenonauts.Strategy.Components.HitPointRegenerateComponent` | `ValueComponent` | float |
| `HitPointsHealingRate` | `Xenonauts.Strategy.Components.HitPointsHealingRateComponent` | `RangeComponent` | RangedFloat |
| `HomeBaseLink` | `Xenonauts.Strategy.Components.HomeBaseLink` | `IComponent` | Object (_value) |
| `HumanActorAssignmentFSM` | `Xenonauts.Strategy.Components.HumanActorAssignmentStateMachineComponent` | `IComponent` | Object |
| `IgnoreForPortraitManagement` | `Xenonauts.Strategy.Components.IgnoreForPortraitManagementComponent` | `IComponent` | Object |
| `IncomeModel` | `Xenonauts.Strategy.Components.IncomeModelComponent` | `ShallowCopyReferenceComponent` | Reference (IIncomeModel) |
| `InfiltrationDurationPenalty` | `Xenonauts.Strategy.Components.InfiltrationDurationPenalty` | `RangeComponent` | RangedFloat |
| `InfiltrationSuccessPenalty` | `Xenonauts.Strategy.Components.InfiltrationSuccessPenalty` | `RangeComponent` | RangedFloat |
| `InitialPosition` | `Xenonauts.Strategy.Components.InitialPositionComponent` | `ValueComponent` | Vector3 |
| `InitialRotation` | `Xenonauts.Strategy.Components.InitialRotationComponent` | `ValueComponent` | Quaternion |
| `InventorySlotAddPrerequisites` | `Xenonauts.Strategy.Components.InventorySlotAddPrerequisitesComponent` | `ListComponent` | List (IPrerequisite) |
| `InventorySlotRemovePrerequisites` | `Xenonauts.Strategy.Components.InventorySlotRemovePrerequisitesComponent` | `ListComponent` | List (IPrerequisite) |
| `ItemClaimerLink` | `Xenonauts.Strategy.Components.ItemClaimerLink` | `IComponent` | Object (_value) |
| `ItemRequisition` | `Xenonauts.Strategy.Components.ItemRequisitionComponent` | `ListComponent` | List (Reference<Template>) |
| `ItemsRecoveredEffects` | `Xenonauts.Strategy.Components.ItemsRecoveredEffectsComponent` | `ListComponent` | List (IEntityEffect) |
| `KnownAlienCrew` | `Xenonauts.Strategy.Components.KnownAlienCrewComponent` | `ListComponent` | List (TTuple<Species, Rank>) |
| `MainPlayerTag` | `Xenonauts.Strategy.Components.MainPlayerTag` | `IComponent` | Object |
| `MainShopT` | `Xenonauts.Strategy.Components.MainShopTag` | `IComponent` | Object |
| `MarketBuyPrice` | `Xenonauts.Strategy.Components.MarketBuyPriceComponent` | `IComponent` | Object (value) |
| `MarketG` | `Xenonauts.Strategy.Components.MarketGroup` | `IComponent` | Object |
| `MarketSellPrice` | `Xenonauts.Strategy.Components.MarketSellPriceComponent` | `IComponent` | Object (value) |
| `Mask` | `Xenonauts.Strategy.Components.MaskComponent` | `ShallowCopyReferenceComponent` | Reference (AssetReference<Sprite>) |
| `MechanicalActorAssignmentFSM` | `Xenonauts.Strategy.Components.MechanicalActorAssignmentStateMachineComponent` | `IComponent` | Object |
| `Mission` | `Xenonauts.Strategy.Components.MissionComponent` | `ShallowCopyReferenceComponent` | Reference (IMission) |
| `MissionCombatantsLink` | `Xenonauts.Strategy.Components.MissionCombatantsLink` | `IComponent` | Object (_values) |
| `MissionContext` | `Xenonauts.Strategy.Components.MissionContextComponent` | `ListComponent` | List (IReference<Template>) |
| `MissionControllerLink` | `Xenonauts.Strategy.Components.MissionControllerLink` | `IComponent` | Object (_value) |
| `MissionCreatorLink` | `Xenonauts.Strategy.Components.MissionCreatorLink` | `IComponent` | Object (_value) |
| `MissionDebugger` | `Xenonauts.Strategy.Systems.General.MissionDebugger` | `ShallowCopyReferenceComponent` | Reference (GameObject) |
| `MissionDefinitionReference` | `Xenonauts.Strategy.Components.Missions.MissionDefinitionReferenceComponent` | `ReferenceComponent` | Reference (IReference<MissionDefinition>) |
| `MissionParticipantsLink` | `Xenonauts.Strategy.Components.MissionParticipantsLink` | `IComponent` | Object (_values) |
| `MissionResult` | `Xenonauts.Strategy.Data.MissionResultComponent` | `ShallowCopyReferenceComponent` | Reference (IMissionResult) |
| `MissionSpawnCategory` | `Xenonauts.Strategy.Components.MissionSpawnCategory` | `DataLoadedEnum` | Enum (mission_spawn_categories) |
| `MissionSpawnCategoryBookkeeping` | `Xenonauts.Strategy.Components.MissionSpawnCategoryBookkeepingComponent` | `IComponent` | Object (value) |
| `Nationality` | `Xenonauts.Strategy.Components.NationalityComponent` | `DataLoadedEnum` | Enum (nationality) |
| `NavigationControl` | `Xenonauts.Strategy.Components.NavigationControlComponent` | `IComponent` | Object (controlVelocity, controlRotation, controlSpeed) |
| `NextMissionLink` | `Xenonauts.Strategy.Components.NextMissionLink` | `IComponent` | Object (_value) |
| `NotificationGroup` | `Xenonauts.Strategy.Components.NotificationGroup` | `IComponent` | Object |
| `NotificationID` | `Xenonauts.Strategy.Components.NotificationID` | `DataLoadedEnum` | Enum (notifications) |
| `NotificationLink` | `Xenonauts.Strategy.Components.NotificationLink` | `IComponent` | Object (_values) |
| `NotificationStateMachine` | `Xenonauts.Strategy.Components.NotificationStateMachineComponent` | `IComponent` | Object |
| `OnGeoscapeGroup` | `Xenonauts.Strategy.Components.OnGeoscapeGroup` | `IComponent` | Object |
| `Orientation` | `Xenonauts.Strategy.Components.OrientationComponent` | `ValueComponent` | Orientation |
| `PaperDollPivot` | `Xenonauts.Strategy.Components.PaperDollPivotComponent` | `ValueComponent` | Vector2 |
| `ParticipatingMissionLink` | `Xenonauts.Strategy.Components.ParticipatingMissionLink` | `IComponent` | Object (_value) |
| `PersonnelCapacity` | `Xenonauts.Strategy.Components.PersonnelCapacity` | `RangeComponent` | RangedFloat |
| `PersonnelSlotFSM` | `Xenonauts.Strategy.Components.PersonnelSlotStateMachineComponent` | `IComponent` | Object |
| `PersonnelSlotsLink` | `Xenonauts.Strategy.Components.PersonnelSlotsLink` | `IComponent` | Object (_values) |
| `PortraitAndPaperdollLayers` | `Xenonauts.Strategy.Components.PortraitAndPaperdollLayersComponent` | `IComponent` | Object (Portrait, Paperdoll) |
| `PortraitBookkeeping` | `Xenonauts.Strategy.Components.PortraitBookkeepingComponent` | `IComponent` | Object (value) |
| `PortraitCode` | `Xenonauts.Strategy.Components.PortraitCodeComponent` | `IComponent` | Object (value) |
| `PortraitLayers` | `Xenonauts.Strategy.Components.PortraitLayersComponent` | `ListComponent` | List (AssetReference<Sprite>) |
| `PostDeSerializationTasks` | `Xenonauts.Strategy.Systems.PostDeSerializationTasksComponent` | `ListComponent` | List (ADelayedTask) |
| `PowerGeneration` | `Xenonauts.Strategy.Components.PowerGeneration` | `RangeComponent` | RangedFloat |
| `PowerSlotFSM` | `Xenonauts.Strategy.Components.PowerSlotStateMachineComponent` | `IComponent` | Object |
| `PowerSlotOwnerLink` | `Xenonauts.Strategy.Components.PowerSlotOwnerLink` | `IComponent` | Object (_value) |
| `PowerSlotsLink` | `Xenonauts.Strategy.Components.PowerSlotsLink` | `IComponent` | Object (_values) |
| `PowerUsage` | `Xenonauts.Strategy.Components.PowerUsage` | `RangeComponent` | RangedFloat |
| `PreferredRating` | `Xenonauts.Strategy.Components.PreferredRatingComponent` | `ShallowCopyReferenceComponent` | Reference (Type) |
| `PrerequisiteIgnoredEntities` | `Xenonauts.Strategy.Components.PrerequisiteIgnoredEntitiesComponent` | `ListComponent` | List (Entity) |
| `Prerequisites` | `Xenonauts.Strategy.Components.PrerequisitesComponent` | `ListComponent` | List (IPrerequisite) |
| `PreviousHand` | `Xenonauts.Strategy.Components.PreviousHandComponent` | `ShallowCopyReferenceComponent` | Reference (Entity) |
| `PreviousMissionLink` | `Xenonauts.Strategy.Components.PreviousMissionLink` | `IComponent` | Object (_value) |
| `ProgressPoints` | `Xenonauts.Strategy.Components.ProgressPoints` | `RangeComponent` | RangedFloat |
| `ProjectFinishedDateTime` | `Xenonauts.Strategy.Components.ProjectFinishedDateTimeComponent` | `ListComponent` | List (DateTime) |
| `ProjectFSM` | `Xenonauts.Strategy.Components.ProjectStateMachineComponent` | `IComponent` | Object |
| `ProjectG` | `Xenonauts.Strategy.Components.ProjectGroup` | `IComponent` | Object |
| `ProjectileReference` | `Xenonauts.Strategy.Components.ProjectileReferenceComponent` | `ReferenceComponent` | Reference (IReference<Template>) |
| `ProjectLink` | `Xenonauts.Strategy.Components.ProjectLink` | `IComponent` | Object (_value) |
| `ProjectMeta` | `Xenonauts.Strategy.Components.ProjectMetaComponent` | `EnumComponent` | value |
| `ProjectQueue` | `Xenonauts.Strategy.Components.ProjectQueueComponent` | `ListComponent` | List (Entity) |
| `ProjectQueueCapacity` | `Xenonauts.Strategy.Components.ProjectQueueCapacityComponent` | `ValueComponent` | int |
| `ProjectQueueFSM` | `Xenonauts.Strategy.Components.ProjectQueueStateMachineComponent` | `IComponent` | Object |
| `ProjectQueueOwnerLink` | `Xenonauts.Strategy.Components.ProjectQueueOwnerLink` | `IComponent` | Object (_value) |
| `ProjectQueuesLink` | `Xenonauts.Strategy.Components.ProjectQueuesLink` | `IComponent` | Object (_values) |
| `ProjectTaskGroup` | `Xenonauts.Strategy.Components.ProjectTaskGroup` | `IComponent` | Object |
| `ProjectTasksLink` | `Xenonauts.Strategy.Components.ProjectTasksLink` | `IComponent` | Object (_values) |
| `ProjectType` | `Xenonauts.Strategy.Components.ProjectType` | `DataLoadedEnum` | Enum (project_types) |
| `Quantity` | `Xenonauts.Strategy.Components.Quantity` | `RangeComponent` | RangedFloat |
| `RadarLevel` | `Xenonauts.Strategy.Components.RadarLevel` | `RangeComponent` | RangedFloat |
| `RadarQuantum` | `Xenonauts.Strategy.Components.RadarQuantumComponent` | `ValueComponent` | bool |
| `RadarRadius` | `Xenonauts.Strategy.Components.RadarRadiusComponent` | `ValueComponent` | Data |
| `RationConsumption` | `Xenonauts.Strategy.Components.Rations.RationConsumptionComponent` | `ValueComponent` | float |
| `Rearmament` | `Xenonauts.Strategy.Components.RearmamentComponent` | `ValueComponent` | bool |
| `ReArmor` | `Xenonauts.Strategy.Components.ReArmorComponent` | `ValueComponent` | bool |
| `Regiment` | `Xenonauts.Strategy.Components.RegimentComponent` | `IComponent` | Object (value) |
| `RegionalInfiltration` | `Xenonauts.Strategy.Components.RegionalInfiltration` | `RangeComponent` | RangedFloat |
| `RegionalRelations` | `Xenonauts.Strategy.Components.RegionalRelations` | `RangeComponent` | RangedFloat |
| `RegionalRelationsModifierGlobalVarRef` | `Xenonauts.Strategy.Systems.RegionalRelationsModifierGlobalVarRefComponent` | `ReferenceComponent` | Reference (IReference<Template>) |
| `RegionalSupportersLink` | `Xenonauts.Strategy.Components.Supporters.RegionalSupportersLink` | `IComponent` | Object (_values) |
| `RelationshipStatus` | `Xenonauts.Strategy.Components.RelationshipStatusComponent` | `EnumComponent` | Enum |
| `RenderableLogicTag` | `Xenonauts.Strategy.RenderableLogicTag` | `DataLoadedEnum` | Enum (renderable_logic_tags) |
| `Repairable` | `Xenonauts.Strategy.Components.RepairableComponent` | `ValueComponent` | bool |
| `Replaceable` | `Xenonauts.Strategy.Components.ReplaceableComponent` | `ValueComponent` | bool |
| `ResearchPoints` | `Xenonauts.Strategy.Components.ResearchPoints` | `RangeComponent` | RangedFloat |
| `ResourceOwnerLink` | `Xenonauts.Strategy.Components.ResourceOwnerLink` | `IComponent` | Object (_value) |
| `ResourcesLink` | `Xenonauts.Strategy.Components.ResourcesLink` | `IComponent` | Object (_values) |
| `RulesOfEngagement` | `Xenonauts.Strategy.Components.RulesOfEngagementComponent` | `EnumComponent` | value |
| `RushReplaceCost` | `Xenonauts.Strategy.Components.RushReplaceCostComponent` | `ValueComponent` | float |
| `SAbilityDefinitions` | `Xenonauts.Strategy.Abilities.StrategyAbilityDefinitionsComponent` | `ListComponent` | List (StrategyAbilityDefinition) |
| `ScientificRating` | `Xenonauts.Strategy.Components.Ranges.ScientificRating` | `RangeComponent` | RangedFloat |
| `ScopedGuidDefinitions` | `Xenonauts.Strategy.Data.ScopedGuidDefinitionsComponent` | `IComponent` | Object (value) |
| `ScopedGuids` | `Xenonauts.Strategy.Data.ScopedGuidsComponent` | `IComponent` | Object (value) |
| `SellPrice` | `Xenonauts.Strategy.Components.SellPriceComponent` | `ValueComponent` | float |
| `SellPriceMarketUpdateDelta` | `Xenonauts.Strategy.Components.SellPriceMarketUpdateDeltaComponent` | `ValueComponent` | float |
| `SellPriceMax` | `Xenonauts.Strategy.Components.SellPriceMaxComponent` | `ValueComponent` | float |
| `SellPriceMin` | `Xenonauts.Strategy.Components.SellPriceMinComponent` | `ValueComponent` | float |
| `SellPriceTransactionDelta` | `Xenonauts.Strategy.Components.SellPriceTransactionDeltaComponent` | `ValueComponent` | float |
| `ShopG` | `Xenonauts.Strategy.Components.ShopGroup` | `IComponent` | Object |
| `SignpostG` | `Xenonauts.Strategy.Components.SignpostGroup` | `IComponent` | Object |
| `SimulateMission` | `Xenonauts.Strategy.Components.SimulateMissionComponent` | `ValueComponent` | bool |
| `SItemMeta` | `Xenonauts.Strategy.Components.StrategyItemMetaComponent` | `EnumComponent` | value |
| `SortCategoryG` | `Xenonauts.Strategy.Components.SortCategoryGroup` | `IComponent` | Object |
| `SquadronLink` | `Xenonauts.Strategy.Components.SquadronLink` | `IComponent` | Object (_value) |
| `SquadronMembersLink` | `Xenonauts.Strategy.Components.SquadronMembersLink` | `IComponent` | Object (_values) |
| `StaffMemberLink` | `Xenonauts.Strategy.Components.StaffMemberLink` | `IComponent` | Object (_value) |
| `StrategyState` | `Xenonauts.Strategy.Components.StrategyStateComponent` | `IComponent` | Object (state) |
| `StrategyUIState` | `Xenonauts.Strategy.Components.StrategyUIStateComponent` | `IComponent` | Object (state) |
| `StressHealingRate` | `Xenonauts.Strategy.Components.StressHealingRateComponent` | `RangeComponent` | RangedFloat |
| `StrikeTeamHotKey` | `Xenonauts.Strategy.Components.StrikeTeamHotKeyComponent` | `ValueComponent` | int |
| `StrikeTeamPrerequisites` | `Xenonauts.Strategy.Components.StrikeTeamPrerequisitesComponent` | `ListComponent` | List (IPrerequisite) |
| `StrikeTeamUIPrototype` | `Xenonauts.Strategy.Components.StrikeTeamUIPrototypeComponent` | `ShallowCopyReferenceComponent` | Reference (AssetReference<UIElementAsset>) |
| `SupporterFSM` | `Xenonauts.Strategy.Components.Supporters.SupporterStateMachineComponent` | `IComponent` | Object |
| `SupporterMeta` | `Xenonauts.Strategy.Components.Supporters.SupporterMetaComponent` | `EnumComponent` | value |
| `SupporterRegionLink` | `Xenonauts.Strategy.Components.Supporters.SupporterRegionLink` | `IComponent` | Object (_value) |
| `SupporterState` | `Xenonauts.Strategy.Components.Supporters.SupporterState` | `DataLoadedEnum` | Enum (supporter_states) |
| `SupporterTrigger` | `Xenonauts.Strategy.Components.Supporters.SupporterTrigger` | `DataLoadedEnum` | Enum (supporter_triggers) |
| `SupporterType` | `Xenonauts.Strategy.Components.Supporters.SupporterType` | `DataLoadedEnum` | Enum (supporter_types) |
| `SurvivalChance` | `Xenonauts.Strategy.Components.SurvivalChanceComponent` | `RangeComponent` | RangedFloat |
| `TargetingActivityLink` | `Xenonauts.Strategy.Components.TargetingActivityLink` | `IComponent` | Object (_value) |
| `TechnicalRating` | `Xenonauts.Strategy.Components.Ranges.TechnicalRating` | `RangeComponent` | RangedFloat |
| `Timeline` | `Xenonauts.Strategy.Components.TimelineComponent` | `ListComponent` | List (IEntityEffect) |
| `TimelineCounter` | `Xenonauts.Strategy.Components.TimelineCounterComponent` | `IComponent` | Object (value) |
| `TimelineCounterIdentifier` | `Xenonauts.Strategy.Components.TimelineCounterIdentifier` | `DataLoadedEnum` | Enum (timeline_counter_identifiers) |
| `TimelineMeta` | `Xenonauts.Strategy.Components.TimelineMetaComponent` | `EnumComponent` | value |
| `TrainingCapacity` | `Xenonauts.Strategy.Components.TrainingCapacity` | `RangeComponent` | RangedFloat |
| `TrainingPointProduction` | `Xenonauts.Strategy.Components.TrainingPointProduction` | `RangeComponent` | RangedFloat |
| `TrainingProgram` | `Xenonauts.Strategy.Components.TrainingProgramComponent` | `EnumComponent` | value |
| `UFOBehaviourFSM` | `Xenonauts.Strategy.Components.UFOBehaviourStateMachineComponent` | `IComponent` | Object |
| `UFOBehaviourState` | `Xenonauts.Strategy.Components.UFOBehaviourState` | `DataLoadedEnum` | Enum (ufo_behaviour_states) |
| `UFOMissionType` | `Xenonauts.Strategy.Components.UFOMissionType` | `DataLoadedEnum` | Enum (ufo_mission_types) |
| `UIStateSortOrder` | `Xenonauts.Strategy.Components.UIStateSortOrder` | `DataLoadedEnum` | Enum (ui_state_sort_orders) |
| `UsedCallsigns` | `Xenonauts.Strategy.Components.UsedCallsignsComponent` | `ListComponent` | List (string) |
| `VariableRelationsFunding` | `Xenonauts.Strategy.Components.VariableRelationsFunding` | `RangeComponent` | RangedFloat |
| `WaypointGroup` | `Xenonauts.Strategy.Components.WaypointGroup` | `IComponent` | Object |
| `WeaponRearm` | `Xenonauts.Strategy.Components.WeaponRearmComponent` | `IComponent` | Object (amount, duration) |
| `WorkSiteLink` | `Xenonauts.Strategy.Components.WorkSiteLink` | `IComponent` | Object (_value) |
| `WorkSlotLink` | `Xenonauts.Strategy.Components.WorkSlotLink` | `IComponent` | Object (_value) |
| `XenonautAircraftType` | `Xenonauts.Strategy.Components.XenonautAircraftType` | `DataLoadedEnum` | Enum (xenonaut_aircraft_types) |

## Tests Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `TestStateMachine` | `Xenonauts.Tests.Serialization.TestStateMachineComponent` | `IComponent` | Object |

## UI Components

| Key (`$t`) | Full Type | Base Class | Data Type |
|-------------|-----------|------------|-----------|
| `BugReporterUIState` | `Xenonauts.UI.BugReporterUIStateComponent` | `IComponent` | Object (state) |
| `GroundCombatUiState` | `Xenonauts.UI.GroundCombatUiStateComponent` | `IComponent` | Object (state) |
