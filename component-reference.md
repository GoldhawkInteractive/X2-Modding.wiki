# Component Reference

This reference documents all ECS component types available in Xenonauts 2 templates. Components are the building blocks of entities -- each one holds a specific piece of data (health, damage, name, position, etc.).

**How to use:** When editing template JSON files, components appear in the `_components` array. Each component uses a `$t` type key (or `$type` with the full class name). Use this reference to find which components exist and what data they hold.

**Total:** 945 component types.

> This reference is auto-generated from the game's type registry. For the type key abbreviation rules, see [[Technical Design|technical-design#type-serialization-and-the-t--type-system]].

## Air Combat Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `ACAutoEvasiveRollS` | `AirCombat.Components.AirCombatAutoEvasiveRollStrategyComponent` | `ReferenceComponent` | Reference (IAirCombatAutoEvasiveRollStrategy) | Strategy for auto-triggering evasive rolls |
| `ACCollisionFlags` | `AirCombat.Components.AirCombatCollisionFlags` | `DataLoadedEnum` | Enum (aircombat_collision_flags) | Collision flag categories for air combat entities |
| `ACCollisionMatrix` | `AirCombat.Components.AirCombatCollisionMatrixComponent` | `ListComponent` | List (AirCombatCollisionFlags) | List of collision flag entries for the matrix |
| `ACMapReference` | `AirCombat.Components.ACMapReferenceComponent` | `ReferenceComponent` | Reference (IReference<GameObject>) | Reference to the air combat map GameObject |
| `ACTargetModeS` | `AirCombat.Components.AirCombatTargetModeStrategyComponent` | `ReferenceComponent` | Reference (IAirCombatTargetModeStrategy) | Strategy for air combat targeting mode |
| `AllowedFormations` | `AirCombat.Components.AllowedFormationsComponent` | `IComponent` | Object (value) | Stores which formations this entity can use |
| `FormationG` | `AirCombat.Components.FormationGroup` | `IComponent` | Object | Marks entity as part of a formation group |
| `FormationLink` | `AirCombat.Components.FormationLink` | `IComponent` | Object (_value) | Links entity to its formation |
| `SpawnPointsLink` | `AirCombat.Components.SpawnPointsLink` | `IComponent` | Object (_values) | Links to available spawn points |

## Artitas (Core ECS) Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `Bool` | `Artitas.Components.BoolComponent` | `ValueComponent` | bool | Stores a generic boolean value |
| `CascadeAuthor` | `Artitas.Components.CascadeAuthorComponent` | `IComponent` | Object (_value) | Tracks the author of a cascading change |
| `CascadeSubscribers` | `Artitas.Components.CascadeSubscribersComponent` | `IComponent` | Object | Tracks subscribers to cascading changes |
| `ComposableFormatter` | `Artitas.Components.ComposableFormatterComponent` | `IComponent` | Object (value) | Stores a composable text formatter |
| `DateTime` | `Artitas.Components.DateTimeComponent` | `ValueComponent` | DateTime | Stores a date/time value |
| `Debugger` | `Artitas.Components.Unity.Debugger.Debugger` | `ShallowCopyReferenceComponent` | Reference (EntityViewScript) | Reference to the entity's debug view |
| `DeleteInFrames` | `Artitas.Components.DeleteInFramesComponent` | `IComponent` | Object (FramesLeft) | Schedules entity deletion after N frames |
| `DeleteInSeconds` | `Artitas.Components.DeleteInSecondsComponent` | `IComponent` | Object (TimeLeft) | Schedules entity deletion after N seconds |
| `Dirty` | `Artitas.Components.Dirty` | `IComponent` | Object | Marks entity as needing an update |
| `Double` | `Artitas.Components.DoubleComponent` | `ValueComponent` | double | Stores a generic double value |
| `DynamicG` | `Artitas.Components.DynamicGroupComponent` | `IComponent` | Object (_groups, Groups) | Stores dynamically assigned group memberships |
| `DynamicTag` | `Artitas.Components.DynamicTagComponent` | `IComponent` | Object (_tags, Tags) | Stores dynamically assigned tags |
| `EntityLifecycleListener` | `Artitas.Components.EntityLifecycleListenerComponent` | `ListComponent` | List (LifecycleListener) | List of listeners for entity lifecycle events |
| `EntityListener` | `Artitas.Components.EntityListenerComponent` | `ListComponent` | List (AComponentListener) | List of listeners for component changes |
| `ExcludeFromSerialization` | `Artitas.Components.ExcludeFromSerializationComponent` | `IComponent` | Object | Marks entity to be skipped during save |
| `Float` | `Artitas.Components.FloatComponent` | `ValueComponent` | float | Stores a generic float value |
| `GroupManager` | `Artitas.Components.GroupManagerComponent` | `IComponent` | Object (_dynamicGroups, _staticGroups) | Manages group membership for an entity |
| `Int` | `Artitas.Components.IntComponent` | `ValueComponent` | int | Stores a generic integer value |
| `SerializedLinkID` | `Artitas.Components.SerializedLinkIdentifierComponent` | `ValueComponent` | Guid | Stores a GUID for serialized entity links |
| `SerializedLinkTargeting` | `Artitas.Components.SerializedLinkTargetingComponent` | `ListComponent` | List (SerializedLinkTarget) | List of serialized link targets to resolve |
| `SerializedWorld` | `Artitas.Components.SerializedWorldComponent` | `IComponent` | Object (value) | Stores a serialized world snapshot |
| `TagManager` | `Artitas.Components.TagManagerComponent` | `IComponent` | Object (_dynamicTags, _staticTags) | Manages tag membership for an entity |
| `Task` | `Artitas.Components.TaskComponent` | `ReferenceComponent` | Reference (IActionable<Entity>) | Reference to an actionable task |
| `TemplateReference` | `Artitas.Components.TemplateReferenceComponent` | `ReferenceComponent` | Reference (IReference<Template>) | Reference to the entity's source template |
| `TemplateRelationships` | `Artitas.Components.TemplateRelationshipsComponent` | `IComponent` | Object | Stores template parent/child relationships |
| `TimeSpan` | `Artitas.Components.TimeSpanComponent` | `ValueComponent` | TimeSpan | Stores a time duration value |

## Artitas Systems Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `MarkedForDeletionGroup` | `Artitas.Systems.MarkedForDeletionGroup` | `IComponent` | Object | Marks entity as pending deletion |

## Artitas Unity Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `EditorFavorites` | `Artitas.Unity.Editors.EditorFavoritesComponent` | `ListComponent` | List (Type) | List of favorited component types in editor |
| `EditorReadme` | `Artitas.Unity.Editors.EditorReadmeComponent` | `IComponent` | Object (value) | Stores a readme note shown in the editor |
| `EditorViews` | `Artitas.Unity.Editors.EditorViewsComponent` | `ListComponent` | List (IComponentsFilter) | List of component filter views for the editor |
| `TemplateDelta` | `Artitas.Unity.Editors.TemplateDeltaComponent` | `IComponent` | Object (AddedOrChanged, Removed) | Tracks added/changed/removed template components |
| `TemplateEditorDecorators` | `Artitas.Unity.Editors.TemplateEditorDecoratorsComponent` | `ListComponent` | List (IEditorTab) | List of custom editor tab decorators |

## Common AI Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `Behavior` | `Common.AI.BehaviorComponent` | `ShallowCopyReferenceComponent` | Reference (IBehavior) | Reference to the entity's AI behavior |

## Common Animations Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `Animator` | `Common.Animations.AnimatorComponent` | `ValueComponent` | Category | Stores the animation category for this entity |
| `KeyedTween` | `Common.Animations.KeyedTweenComponent` | `IComponent` | Object (value, key) | Stores a single keyed tween animation |
| `KeyedTweens` | `Common.Animations.KeyedTweensComponent` | `IComponent` | Object (value) | Stores a collection of keyed tween animations |

## Common Assets Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `AssetComments` | `Common.Assets.AssetCommentsComponent` | `ListComponent` | List (AssetComment) | List of comments attached to an asset |
| `AssetStatus` | `Common.Assets.AssetStatus` | `DataLoadedEnum` | Enum (asset_statuses.json) | Current status of an asset (e.g. draft, final) |

## Common Audio Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `AudioMaterial` | `Common.Audio.AudioMaterial` | `IComponent` | Object | Stores audio material for surface sounds |

## Common Boards Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `Address` | `Common.Boards.AddressComponent` | `ValueComponent` | Address | Stores the board grid address of this entity |
| `Board` | `Common.Boards.BoardComponent` | `ShallowCopyReferenceComponent` | Reference (Board) | Reference to the board this entity belongs to |
| `BoardParams` | `Common.Boards.BoardParamsComponent` | `ShallowCopyReferenceComponent` | Reference (BoardParam) | Reference to board configuration parameters |
| `BoardTag` | `Common.Boards.BoardTag` | `IComponent` | Object | Marks entity as a board |
| `CurrentFloor` | `Common.Boards.CurrentFloorComponent` | `ValueComponent` | int | Stores the current floor level of this entity |
| `Direction` | `Common.Boards.DirectionComponent` | `ValueComponent` | Direction | Stores the facing direction on the board |
| `FootprintProfile` | `Common.Boards.FootprintProfileComponent` | `IComponent` | Object (value) | Defines the tile footprint shape of this entity |
| `OnBoardG` | `Common.Boards.OnBoardGroup` | `IComponent` | Object | Marks entity as placed on a board |
| `SlotSnap` | `Common.Boards.SlotSnapComponent` | `ValueComponent` | AddressType | Stores the snap mode for board slot placement |
| `UpperVisibleFloor` | `Common.Boards.UpperVisibleFloorComponent` | `ValueComponent` | int | Stores the highest visible floor level |

## Common Cameras Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `ActiveCameraTag` | `Common.Cameras.ActiveCameraTag` | `IComponent` | Object | Marks this camera entity as the active camera |
| `ParallaxMultiplier` | `Common.Cameras.ParallaxMultiplierComponent` | `ValueComponent` | Vector3 | Stores parallax scroll speed multiplier |

## Common ColorPalette Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `ColorPalette` | `Common.ColorPalette.ColorPaletteComponent` | `IComponent` | Object (value) | Stores a named color palette |

## Common Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `Active` | `Common.Components.Generic.ActiveComponent` | `ValueComponent` | bool | Whether this entity is currently active |
| `ActorVisualVariations` | `Common.Components.ActorVisualVariationsComponent` | `ListComponent` | List (AssetReference<Template>) | List of visual variation templates for an actor |
| `Camera` | `Common.Components.CameraComponent` | `IComponent` | Object | Stores camera configuration data |
| `CameraG` | `Common.Components.CameraGroup` | `IComponent` | Object | Marks entity as part of the camera group |
| `Color` | `Common.Components.ColorComponent` | `ValueComponent` | Color | Stores a color value |
| `CommandHistoryTag` | `Common.Components.MapEditor.CommandHistory.CommandHistoryTag` | `IComponent` | Object | Marks entity as the command history tracker |
| `CommandStack` | `Common.Components.MapEditor.CommandHistory.CommandStackComponent` | `ShallowCopyReferenceComponent` | Reference (CommandStack) | Reference to the undo/redo command stack |
| `CommandStackTracker` | `Common.Components.MapEditor.CommandHistory.CommandStackTrackerComponent` | `ShallowCopyReferenceComponent` | Reference (CommandStackTracker) | Reference to the command stack change tracker |
| `CustomLevelHideBehaviour` | `Common.Components.CustomLevelHideBehaviourComponent` | `ValueComponent` | bool | Whether to use custom floor-hide behavior |
| `DecorativeChildren` | `Common.Components.DecorativeChildren` | `IComponent` | Object (_values) | Links to decorative child entities |
| `DecorativeParent` | `Common.Components.DecorativeParent` | `IComponent` | Object (_value) | Links to the decorative parent entity |
| `Description` | `Common.Components.DescriptionComponent` | `IComponent` | Object (value) | Stores a text description for this entity |
| `DisableReactionFire` | `Common.Components.DisableReactionFireComponent` | `ValueComponent` | bool | Whether reaction fire is disabled |
| `EquatorColor` | `Common.Components.EquatorColorComponent` | `ValueComponent` | Color | Stores the equator color for lighting |
| `FieldOfLight` | `Common.Components.FieldOfLightComponent` | `IComponent` | Object | Stores the field of light data |
| `FieldOfNightVision` | `Common.Components.FieldOfNightVisionComponent` | `IComponent` | Object | Stores the field of night vision data |
| `FieldOfView` | `Common.Components.FieldOfViewComponent` | `IComponent` | Object | Stores the field of view data |
| `FieldOfViewAccumulator` | `Common.Components.FieldOfViewAccumulatorComponent` | `IComponent` | Object | Accumulates combined field of view results |
| `FirearmProfile` | `Common.Components.FirearmProfileComponent` | `EnumComponent` | Enum | Stores the firearm profile type |
| `FloorOffsetCompatibility` | `Common.Components.FloorOffsetCompatibilityComponent` | `IComponent` | Object (value, offsets) | Defines compatible floor offsets for placement |
| `FogOfWar` | `Common.Components.FogOfWarComponent` | `IComponent` | Object | Stores fog of war visibility state |
| `FogOfWarVisible` | `Common.Components.FogOfWarVisibleComponent` | `ValueComponent` | bool | Whether entity is visible through fog of war |
| `Footprint` | `Common.Components.FootprintComponent` | `IComponent` | Object | Stores the tile footprint of this entity |
| `GameObject` | `Common.Components.GameObjectComponent` | `IComponent` | Object (destroyOnRemove, IsSerializable) | Links entity to a Unity GameObject |
| `GCStateConfiguration` | `Common.Components.GCStateConfigurationComponent` | `ShallowCopyReferenceComponent` | Reference (GCStateConfiguration) | Reference to ground combat state configuration |
| `GlobalFieldOfLightTag` | `Common.Components.GlobalFieldOfLightTag` | `IComponent` | Object | Marks entity as the global field of light |
| `GlobalLightT` | `Common.Components.GlobalLightTag` | `IComponent` | Object | Marks entity as the global light source |
| `GoalLink` | `Common.Components.GoalLink` | `IComponent` | Object (_value) | Links entity to its current goal |
| `GroundColor` | `Common.Components.GroundColorComponent` | `ValueComponent` | Color | Stores the ground color for lighting |
| `Guid` | `Common.Components.GuidComponent` | `ValueComponent` | Guid | Stores a unique identifier GUID |
| `GUIDReference` | `Common.Components.GUIDReferenceComponent` | `ValueComponent` | Guid | Stores a reference GUID to another entity |
| `Hands` | `Common.Components.HandsComponent` | `ValueComponent` | Hands | Stores hand configuration (one-handed, two-handed) |
| `HearingRange` | `Common.Components.HearingRange` | `RangeComponent` | RangedFloat | Min/value/max hearing detection range |
| `Hideable` | `Common.Components.HideableComponent` | `ValueComponent` | bool | Whether this entity can be hidden |
| `IkLeftHandHandler` | `Common.Components.IkLeftHandHandlerComponent` | `ShallowCopyReferenceComponent` | Reference (GameObject) | Reference to IK left hand target object |
| `IkShootTarget` | `Common.Components.IkShootTargetComponent` | `IComponent` | Object | Stores IK target for shooting animations |
| `Index` | `Common.Components.IndexComponent` | `ValueComponent` | int | Stores a generic index value |
| `Interactive` | `Common.Components.InteractiveComponent` | `ValueComponent` | bool | Whether this entity can be interacted with |
| `KeyedSortOrder` | `Common.Components.KeyedSortOrderComponent` | `IComponent` | Object (value) | Stores keyed sort order entries |
| `KeyedSprite` | `Common.Components.KeyedSpriteComponent` | `IComponent` | Object (value) | Stores keyed sprite entries |
| `KeyedText` | `Common.Components.KeyedTextComponent` | `IComponent` | Object (value) | Stores keyed text entries |
| `KickstarterBackerGroup` | `Common.Components.KickstarterBackerGroup` | `IComponent` | Object | Marks entity as a Kickstarter backer entry |
| `KnowledgeWeight` | `Common.Components.KnowledgeWeightComponent` | `ReferenceComponent` | Reference (Single[]) | Reference to knowledge weight array |
| `LightAngle` | `Common.Components.LightAngle` | `RangeComponent` | RangedFloat | Min/value/max light cone angle |
| `LightIntensity` | `Common.Components.LightIntensity` | `RangeComponent` | RangedFloat | Min/value/max light brightness |
| `LightRange` | `Common.Components.LightRange` | `RangeComponent` | RangedFloat | Min/value/max light distance |
| `LocalizableGUID` | `Common.Components.LocalizableGUIDComponent` | `ListComponent` | List (LocalizableTarget) | List of GUIDs for localizable text entries |
| `MapLayerGlobalStateTag` | `Common.Components.MapLayerGlobalStateTag` | `IComponent` | Object | Marks entity as the global map layer state |
| `MapLayerGroup` | `Common.Components.MapLayerGroup` | `IComponent` | Object | Marks entity as part of a map layer group |
| `MapLayerGUID` | `Common.Components.MapLayerGUIDComponent` | `ValueComponent` | Guid | Stores the GUID identifying a map layer |
| `MapLayerList` | `Common.Components.MapLayerListComponent` | `ListComponent` | List (Entity) | List of entities in this map layer |
| `MapLayerResolveStrategy` | `Common.Components.MapLayerResolveStrategyComponent` | `IComponent` | Object (value) | Strategy for resolving map layer conflicts |
| `Modifiers` | `Common.Components.ModifiersComponent` | `ListComponent` | List (IModifier) | List of stat modifiers applied to this entity |
| `Name` | `Common.Components.NameComponent` | `IComponent` | Object (value) | Stores the display name of this entity |
| `NightVisionIntensity` | `Common.Components.NightVisionIntensity` | `RangeComponent` | RangedFloat | Min/value/max night vision brightness |
| `NightVisionRange` | `Common.Components.NightVisionRange` | `RangeComponent` | RangedFloat | Min/value/max night vision distance |
| `Parity` | `Common.Components.ParityComponent` | `ValueComponent` | Parity | Stores parity (even/odd) for placement |
| `Portrait` | `Common.Components.PortraitComponent` | `ShallowCopyReferenceComponent` | Reference (AssetReference<Sprite>) | Reference to the entity's portrait sprite |
| `Position` | `Common.Components.PositionComponent` | `ValueComponent` | Vector3 | Stores the world position of this entity |
| `PreviewPrototype` | `Common.Components.PreviewPrototypeComponent` | `ReferenceComponent` | Reference (IReference<GameObject>) | Reference to the preview prefab |
| `PreviewTexture` | `Common.Components.PreviewTextureComponent` | `ReferenceComponent` | Reference (IReference<Texture2D>) | Reference to the preview texture |
| `ProjectileSpeed` | `Common.Components.ProjectileSpeedComponent` | `RangeComponent` | RangedFloat | Min/value/max projectile travel speed |
| `Prototype` | `Common.Components.PrototypeComponent` | `IComponent` | Object | Stores prototype instantiation data |
| `Range` | `Common.Components.RangeComponent` | `IComponent` | Object (_min, _val, _max) | Stores a generic min/value/max range |
| `Read` | `Common.Components.Generic.ReadComponent` | `ValueComponent` | bool | Whether this entity has been read/viewed |
| `Recoverable` | `Common.Components.Combatant.RecoverableComponent` | `IComponent` | Object | Marks entity as recoverable after combat |
| `ReflectionSourceCubeMap` | `Common.Components.ReflectionSourceCubeMapComponent` | `ReferenceComponent` | Reference (IReference<Cubemap>) | Reference to a reflection cubemap |
| `ReloadCost` | `Common.Components.ReloadCostComponent` | `RangeComponent` | RangedFloat | Min/value/max time units cost to reload |
| `ReservedAction` | `Common.Components.ReservedActionComponent` | `IComponent` | Object (tuCost, actionID) | Stores a reserved action and its TU cost |
| `Resistances` | `Common.Components.ResistancesComponent` | `IComponent` | Object (value) | Stores damage type resistances |
| `RootGameObjectTag` | `Common.Components.RootGameObjectTag` | `IComponent` | Object | Marks entity as the root GameObject holder |
| `Rotation` | `Common.Components.RotationComponent` | `ValueComponent` | Quaternion | Stores the rotation of this entity |
| `Rounds` | `Common.Components.Rounds` | `RangeComponent` | RangedFloat | Min/value/max ammo rounds in weapon |
| `Selected` | `Common.Components.SelectedComponent` | `ValueComponent` | bool | Whether this entity is currently selected |
| `SelectedAbility` | `Common.Components.SelectedAbilityComponent` | `IComponent` | Object (value) | Stores the currently selected ability |
| `Silhouette` | `Common.Components.SilhouetteComponent` | `ShallowCopyReferenceComponent` | Reference (AssetReference<Sprite>) | Reference to the entity's silhouette sprite |
| `Size` | `Common.Components.SizeComponent` | `ValueComponent` | Vector3 | Stores the dimensions of this entity |
| `Skybox` | `Common.Components.SkyboxComponent` | `ReferenceComponent` | Reference (IReference<Material>) | Reference to the skybox material |
| `SkyColor` | `Common.Components.SkyColorComponent` | `ValueComponent` | Color | Stores the sky color for lighting |
| `SortOrder` | `Common.Components.SortOrderComponent` | `ValueComponent` | float | Stores the rendering sort order |
| `Speed` | `Common.Components.Speed` | `RangeComponent` | RangedFloat | Min/value/max movement speed |
| `SpriteLabel` | `Common.Components.SpriteLabel` | `DataLoadedEnum` | Enum (sprite_labels) | Sprite label category from data |
| `StoppingChance` | `Common.Components.StoppingChanceComponent` | `ValueComponent` | float | Chance a projectile stops on impact |
| `SuppressionModifier` | `Common.Components.SuppressionModifierComponent` | `RangeComponent` | RangedFloat | Min/value/max suppression modifier |
| `TargetedByLink` | `Common.Components.TargetedByLink` | `IComponent` | Object (_values) | Links to entities currently targeting this one |
| `TextLabel` | `Common.Components.TextLabel` | `DataLoadedEnum` | Enum (text_labels) | Text label category from data |
| `Texture2D` | `Common.Components.Texture2DComponent` | `ShallowCopyReferenceComponent` | Reference (Texture2D) | Reference to a 2D texture asset |
| `Transformation` | `Common.Components.Transformation` | `IComponent` | Object (position, rotation, localScale) | Stores full transform (position, rotation, scale) |
| `Tween` | `Common.Components.TweenComponent` | `IComponent` | Object (value, killPrevious, isDone) | Stores an active tween animation |
| `UIControllers` | `Common.Components.UIControllersComponent` | `ListComponent` | List (IUIController) | List of UI controllers for this entity |
| `UnlockedFSM` | `Common.Components.UnlockedStateMachineComponent` | `IComponent` | Object | Stores unlocked state machine data |
| `UnmodifiedHitPoints` | `Common.Components.UnmodifiedHitPoints` | `RangeComponent` | RangedFloat | Min/value/max hit points before modifiers |
| `UnmodifiedTimeUnits` | `Common.Components.UnmodifiedTimeUnits` | `RangeComponent` | RangedFloat | Min/value/max time units before modifiers |
| `ValidationReport` | `Common.Components.ValidationReportComponent` | `ListComponent` | List (Result) | List of validation results for this entity |
| `Velocity` | `Common.Components.VelocityComponent` | `ValueComponent` | Vector3 | Stores the current velocity vector |
| `Version` | `Common.Components.VersionComponent` | `IComponent` | Object (value) | Stores the version number of this entity |
| `Visible` | `Common.Components.VisibleComponent` | `ValueComponent` | bool | Whether this entity is currently visible |
| `VisionAngle` | `Common.Components.VisionAngle` | `RangeComponent` | RangedFloat | Min/value/max field of view angle |
| `VisionRange` | `Common.Components.VisionRange` | `RangeComponent` | RangedFloat | Min/value/max vision distance |
| `VisualChildLink` | `Common.Components.VisualChildLink` | `IComponent` | Object (_value) | Links to a visual child entity |
| `VisualizableG` | `Common.Components.VisualizableGroup` | `IComponent` | Object | Marks entity as visualizable |
| `VisualizationType` | `Common.Components.VisualizationTypeComponent` | `ValueComponent` | Visualization | Stores the visualization rendering type |
| `VisualParentLink` | `Common.Components.VisualParentLink` | `IComponent` | Object (_value) | Links to the visual parent entity |
| `VolumeCenterTop` | `Common.Components.VolumeCenterTopComponent` | `ValueComponent` | Vector3 | Stores the center-top point of the volume |

## Common FSM Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `OtherTestStringFsmState` | `Common.FSM.Test.OtherTestStringFsmStateComponent` | `IComponent` | Object (state) | Test FSM state (string variant, alternate) |
| `PhasedFSMState` | `Common.FSM.Components.PhasedFSMStateComponent` | `IComponent` | Object (state) | Stores the current phase of a phased FSM |
| `TestFsmState` | `Common.FSM.Test.TestFsmStateComponent` | `IComponent` | Object (state) | Test FSM state (base variant) |
| `TestStringFsmState` | `Common.FSM.Test.TestStringFsmStateComponent` | `IComponent` | Object (state) | Test FSM state (string variant) |

## Common Gameplay Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `AttributeGameLogicFunction` | `Common.Gameplay.RPG.AttributeGameLogicFunctionComponent` | `IComponent` | Object (AccuracyAttack, RecoilAttack, DefenceAttack) | Defines stat functions for accuracy, recoil, defence |

## Common Ink Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `InkStoryPlaybackTracker` | `Common.Ink.InkStoryPlaybackTrackerComponent` | `IComponent` | Object (value) | Tracks Ink dialogue story playback state |

## Common Layers Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `FilterLayer` | `Common.Layers.Components.FilterLayerComponent` | `IComponent` | Object (value) | Stores a filter layer definition |
| `FilterLayerState` | `Common.Layers.Components.FilterLayerStateComponent` | `ShallowCopyReferenceComponent` | Reference (Trie<FilterLayer, FilterLayer, AggregateFilterState>) | Reference to the filter layer aggregate state |
| `FilterLayerStateTag` | `Common.Layers.Components.FilterLayerStateTag` | `IComponent` | Object | Marks entity as the filter layer state holder |

## Common MapLayers Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `ExcludeFromMapLayerResolvement` | `Common.MapLayers.ExcludeFromMapLayerResolvementComponent` | `IComponent` | Object | Excludes entity from map layer resolving |

## Common Mechanics Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `Alignment` | `Common.Mechanics.Factions.AlignmentComponent` | `IComponent` | Object (value) | Stores faction alignment (friendly, hostile, etc.) |
| `ControllerLink` | `Common.Mechanics.Factions.ControllerLink` | `IComponent` | Object (_value) | Links to the controlling faction entity |
| `ControllingLink` | `Common.Mechanics.Factions.ControllingLink` | `IComponent` | Object (_values) | Links to entities this faction controls |
| `MembersLink` | `Common.Mechanics.Factions.MembersLink` | `IComponent` | Object (_values) | Links to member entities of this faction |
| `OwnerLink` | `Common.Mechanics.Factions.OwnerLink` | `IComponent` | Object (_value) | Links to the owning faction entity |
| `OwnsLink` | `Common.Mechanics.Factions.OwnsLink` | `IComponent` | Object (_values) | Links to entities owned by this faction |
| `PlayersG` | `Common.Mechanics.Factions.PlayersGroup` | `IComponent` | Object | Marks entity as part of the players group |
| `TeamLink` | `Common.Mechanics.Factions.TeamLink` | `IComponent` | Object (_value) | Links to the team this entity belongs to |
| `TeamsGroup` | `Common.Mechanics.Factions.TeamsGroup` | `IComponent` | Object | Marks entity as part of the teams group |

## Common ObjectLabels Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `AttachedObjectLabelsLink` | `Common.ObjectLabels.Components.AttachedObjectLabelsLink` | `IComponent` | Object (_values) | Links to object labels attached to this entity |
| `LabelledEntityLink` | `Common.ObjectLabels.Components.LabelledEntityLink` | `IComponent` | Object (_value) | Links label back to its labelled entity |
| `ObjectLabel` | `Common.ObjectLabels.Components.ObjectLabelComponent` | `IComponent` | Object | Stores an object label definition |

## Common Parcels Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `LocalResolvedMapMetaStore` | `Common.Parcels.Components.LocalResolvedMapMetaStoreComponent` | `IComponent` | Object (value) | Stores locally resolved map metadata |
| `PackContents` | `Common.Parcels.Components.PackContentsComponent` | `ListComponent` | List (Template) | List of templates contained in this pack |
| `ParcelSource` | `Common.Parcels.Components.ParcelSourceComponent` | `IComponent` | Object (value) | Stores the source path of this parcel |
| `ResolvedMapMetaProperties` | `Common.Parcels.Components.ResolvedMapMetaPropertiesComponent` | `ReferenceComponent` | Reference (IReference<Template>) | Reference to resolved map meta property template |
| `UniqueInMap` | `Common.Parcels.Components.UniqueInMap` | `IComponent` | Object (value) | Marks parcel as unique per map |
| `VariantMapTag` | `Common.Parcels.Components.VariantMapTag` | `IComponent` | Object | Marks entity as a variant map |
| `VariantPath` | `Common.Parcels.Components.VariantPathComponent` | `IComponent` | Object (value) | Stores the file path for this variant |
| `VariantS` | `Common.Parcels.Components.VariantStrategyComponent` | `ReferenceComponent` | Reference (IVariantStrategy) | Reference to the variant selection strategy |

## Common Physics3D Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `Acceleration` | `Common.Physics3D.AccelerationComponent` | `ValueComponent` | Vector3 | Stores the 3D acceleration vector |

## Common Picking Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `PickingMeta` | `Common.Picking.PickingMetaComponent` | `EnumComponent` | value | Stores picking/selection metadata flags |

## Common Regions Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `GeometryRegion` | `Common.Regions.Components.GeometryRegionComponent` | `ShallowCopyReferenceComponent` | Reference (Region) | Reference to a geometry region definition |
| `RegionChildren` | `Common.Regions.Components.RegionChildren` | `IComponent` | Object (_values) | Links to child regions |
| `RegionG` | `Common.Regions.Components.RegionGroup` | `IComponent` | Object | Marks entity as part of the region group |
| `RegionParent` | `Common.Regions.Components.RegionParent` | `IComponent` | Object (_value) | Links to the parent region |
| `SelectedRegionTag` | `Common.Regions.Components.SelectedRegionTag` | `IComponent` | Object | Marks this region as currently selected |

## Common RPG Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `Abilities` | `Common.RPG.AbilitiesComponent` | `IComponent` | Object (value) | Stores ability definitions for this entity |
| `AbilityHistory` | `Common.RPG.AbilityHistoryComponent` | `ListComponent` | List (AbilityEvent) | List of past ability usage events |
| `ActiveAbilityStorage` | `Common.RPG.ActiveAbilityStorageComponent` | `IComponent` | Object (Serialized) | Stores currently active ability instances |
| `BoolModifierStorage` | `Common.RPG.BoolModifierStorageComponent` | `IComponent` | Object (Storage) | Stores active boolean stat modifiers |
| `EnumModifierStorage` | `Common.RPG.EnumModifierStorageComponent` | `IComponent` | Object (Storage) | Stores active enum stat modifiers |
| `FloatModifierStorage` | `Common.RPG.FloatModifierStorageComponent` | `IComponent` | Object (Storage) | Stores active float stat modifiers |
| `IntModifierStorage` | `Common.RPG.IntModifierStorageComponent` | `IComponent` | Object (Storage) | Stores active integer stat modifiers |
| `ListModifierStorage` | `Common.RPG.ListModifierStorageComponent` | `IComponent` | Object (Storage) | Stores active list stat modifiers |
| `ModifierManager` | `Common.RPG.ModifierManagerComponent` | `IComponent` | Object (value) | Manages all stat modifiers on this entity |
| `RangeDictionaryModifierStorage` | `Common.RPG.RangeDictionaryModifierStorageComponent` | `IComponent` | Object (Storage) | Stores active range dictionary stat modifiers |
| `RangeModifierStorage` | `Common.RPG.RangeModifierStorageComponent` | `IComponent` | Object (Storage) | Stores active range stat modifiers |
| `RetargetedModifierStorage` | `Common.RPG.RetargetedModifierStorageComponent` | `IComponent` | Object (value) | Stores modifiers retargeted to another entity |
| `TimeSpanModifierStorage` | `Common.RPG.TimeSpanModifierStorageComponent` | `IComponent` | Object (Storage) | Stores active time span stat modifiers |

## Common Systems Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `PortraitLayerOrder` | `Common.Systems.PortraitLayerOrder` | `DataLoadedEnum` | Enum (portrait_layer_order) | Layer ordering for portrait composition |
| `TooltipReference` | `Common.Systems.TooltipReferenceComponent` | `ReferenceComponent` | Reference (IReference<GameObject>) | Reference to a tooltip prefab |

## Common Taxonomies Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `Taxonomy` | `Common.Taxonomies.TaxonomyComponent` | `ValueComponent` | Taxonomy | Stores the taxonomy classification of this entity |

## Common UI Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `ScribanContext` | `Common.UI.DataStructures.ScribanContextComponent` | `IComponent` | Object (value) | Stores Scriban template rendering context |
| `TestUiState` | `Common.UI.Test.TestUiStateComponent` | `IComponent` | Object (state) | Test UI state data |
| `UIControllerReference` | `Common.UI.DataStructures.UIControllerReferenceComponent` | `ReferenceComponent` | Reference (IReference<UIElementAsset>) | Reference to a UI element asset |
| `UIFragment` | `Common.UI.DataStructures.UIFragmentComponent` | `ShallowCopyReferenceComponent` | Reference (Type) | Reference to a UI fragment type |

## Common UID Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `UID` | `Common.UID.Components.UIDComponent` | `ValueComponent` | int | Stores a unique integer identifier |
| `UIDHeadPointer` | `Common.UID.Components.UIDHeadPointerComponent` | `ValueComponent` | int | Tracks the next available UID |
| `UIDPool` | `Common.UID.Components.UIDPoolComponent` | `ListComponent` | List (int) | Pool of available UIDs for reuse |
| `UIDPoolTag` | `Common.UID.Components.UIDPoolTagComponent` | `IComponent` | Object | Marks entity as a UID pool |

## Common Utilities Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `Sprite` | `Common.Utilities.Components.Generic.SpriteComponent` | `ShallowCopyReferenceComponent` | Reference (IReference<Sprite>) | Reference to a sprite asset |
| `Temporary` | `Common.Utilities.Components.Generic.TemporaryComponent` | `IComponent` | Object | Marks entity as temporary (will be cleaned up) |

## Common Validation Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `IgnoredValidators` | `Common.Validation.IgnoredValidatorsComponent` | `ListComponent` | List (Type) | List of validator types to skip |

## Ground Combat (Legacy) Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `ArmourPenetrationReduction` | `GroundCombat.Components.Damage.ArmourPenetrationReduction` | `RangeComponent` | RangedFloat | Min/value/max armour penetration reduction |
| `DamageAnimatorUpdate` | `GroundCombat.Components.Damage.DamageAnimatorUpdate` | `IComponent` | Object | Triggers an animator update on damage |
| `DamageLocation` | `GroundCombat.Components.Damage.DamageLocation` | `DataLoadedEnum` | Enum (damage_locations) | Body location where damage was applied |
| `DebugArcTrajectoryTest` | `GroundCombat.Components.DebugArcTrajectoryTestComponent` | `IComponent` | Object (Identifier, Angle, Resolution) | Debug data for arc trajectory testing |
| `DebugLineOfSightHoleTest` | `GroundCombat.Components.DebugLineOfSightHoleTestComponent` | `ValueComponent` | float | Debug data for line-of-sight hole testing |
| `DebugMovementTest` | `GroundCombat.Components.DebugMovementTestComponent` | `IComponent` | Object (UpdateEveryXSeconds, UpdateOneStep, Movement) | Debug data for movement system testing |
| `InverseHide` | `GroundCombat.Components.Sight.InverseHideComponent` | `IComponent` | Object (Code, Author) | Inversely hides entity from specified viewers |
| `ItemPack` | `GroundCombat.Components.Data.ItemPackComponent` | `IComponent` | Object (value) | Stores item pack definition for loot/loadout |
| `MaterialPack` | `GroundCombat.Components.Data.MaterialPackComponent` | `IComponent` | Object (value) | Stores material pack for recovered resources |
| `SpeciesDamageModifier` | `GroundCombat.Components.Damage.SpeciesDamageModifierComponent` | `IComponent` | Object (value) | Stores per-species damage modifier values |

## Ground Combat Systems (Legacy) Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `MoraleDeltaCause` | `GroundCombat.Systems.MoraleDeltaCauseComponent` | `IComponent` | Object (value) | Stores the cause of a morale change |
| `MoraleDeltaTarget` | `GroundCombat.Systems.MoraleDeltaTargetComponent` | `IComponent` | Object (value) | Stores the target of a morale change |

## HawkWorks Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `ActiveScene` | `HawkWorks.Components.ActiveSceneComponent` | `ReferenceComponent` | Reference (IReference<ArtitasScene>) | Reference to the currently active scene |
| `ExportedWorkspace` | `HawkWorks.Components.ExportedWorkspaceComponent` | `EnumComponent` | Enum | Stores the exported workspace mode |
| `ExportedWorkspaceSource` | `HawkWorks.Components.ExportedWorkspaceSourceComponent` | `ReferenceComponent` | Reference (IReference<ArtitasScene>) | Reference to the source scene for export |
| `MapEditorTag` | `HawkWorks.Components.MapEditorTag` | `IComponent` | Object | Marks entity as a map editor entity |
| `PillarRepeatFrequency` | `HawkWorks.Components.Tileset.PillarRepeatFrequencyComponent` | `ValueComponent` | int | How often to repeat pillar placement |
| `PlacementHistory` | `HawkWorks.Components.PlacementHistoryComponent` | `ListComponent` | List (IReference<Template>) | List of recently placed templates |
| `PlacePillarsOnCorners` | `HawkWorks.Components.Tileset.PlacePillarsOnCornersComponent` | `ValueComponent` | bool | Whether to auto-place pillars on corners |
| `PreviewModeActive` | `HawkWorks.Components.PreviewModeActiveComponent` | `EnumComponent` | Enum | Stores whether preview mode is active |
| `SearchBoxTemplateFilter` | `HawkWorks.Components.SearchBoxTemplateFilterComponent` | `ShallowCopyReferenceComponent` | Reference (ITemplateFilter) | Reference to the search box filter strategy |
| `SelectedTemplate` | `HawkWorks.Components.SelectedTemplateComponent` | `ReferenceComponent` | Reference (IReference<Template>) | Reference to the currently selected template |
| `TemplateClipboard` | `HawkWorks.Components.TemplateClipboardComponent` | `ReferenceComponent` | Reference (IReference<Template>) | Reference to the clipboard template |
| `TemplatePaletteFilters` | `HawkWorks.Components.TemplatePaletteFiltersComponent` | `ListComponent` | List (ITemplateFilter) | List of filters for the template palette |
| `TemplatePaletteTag` | `HawkWorks.Components.TemplatePaletteTag` | `IComponent` | Object | Marks entity as the template palette |
| `TilesetPillars` | `HawkWorks.Components.Tileset.TilesetPillarsComponent` | `IComponent` | Object (value) | Stores pillar definitions for a tileset |
| `TilesetWalls` | `HawkWorks.Components.Tileset.TilesetWallsComponent` | `IComponent` | Object (value) | Stores wall definitions for a tileset |

## HawkWorks EAGLE Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `ChildrenLink` | `HawkWorks.EAGLE.Editor.Systems.ChildrenLink` | `IComponent` | Object (_values) | Links to child entities in the hierarchy |
| `ExportableLayer` | `HawkWorks.EAGLE.Editor.Systems.ExportableLayerComponent` | `IComponent` | Object | Marks this layer as exportable |
| `ParentLink` | `HawkWorks.EAGLE.Editor.Systems.ParentLink` | `IComponent` | Object (_value) | Links to the parent entity in the hierarchy |

## HawkWorks Map Settings Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `BaseLayerTemplateReference` | `HawkWorks.MapSettings.BaseLayerTemplateReferenceComponent` | `ReferenceComponent` | Reference (IReference<Template>) | Reference to the base layer template |
| `DefaultMasterPack` | `HawkWorks.MapSettings.DefaultMasterPackComponent` | `ReferenceComponent` | Reference (IReference<Template>) | Reference to the default master pack template |
| `EditorMapType` | `HawkWorks.MapSettings.EditorMapTypeComponent` | `EnumComponent` | Enum | Stores the editor map type |
| `EnvironmentLightingTemplateReference` | `HawkWorks.MapSettings.EnvironmentLightingTemplateReferenceComponent` | `ReferenceComponent` | Reference (IReference<Template>) | Reference to the environment lighting template |
| `MapSettingsTag` | `HawkWorks.MapSettings.MapSettingsTag` | `IComponent` | Object | Marks entity as the map settings holder |

## Strategy (Legacy) Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `AssignedActorsLink` | `Strategy.Components.Item.AssignedActorsLink` | `IComponent` | Object (_values) | Links to actors assigned to this item |
| `AssignedLoadoutProfileLink` | `Strategy.Components.Item.AssignedLoadoutProfileLink` | `IComponent` | Object (_value) | Links to the assigned loadout profile |
| `CheckBaseStoresCapacityRequest` | `Strategy.Components.Item.CheckBaseStoresCapacityRequestComponent` | `ValueComponent` | bool | Requests a base stores capacity check |
| `CityFSM` | `Strategy.Components.Geoscape.CityStateMachineComponent` | `IComponent` | Object | Stores city state machine data |
| `CrashSiteMissionDefinition` | `Strategy.Components.Aircraft.CrashSiteMissionDefinitionComponent` | `ReferenceComponent` | Reference (IReference<MissionDefinition>) | Reference to a crash site mission definition |
| `GeoBaseRequisition` | `Strategy.Components.MainBase.GeoBaseRequisitionComponent` | `ListComponent` | List (Reference<Template>) | List of templates required for base setup |
| `GeoBaseStateMachine` | `Strategy.Components.MainBase.GeoBaseStateMachineComponent` | `IComponent` | Object | Stores the base state machine data |
| `GlobalVariableG` | `Strategy.Components.Globals.GlobalVariableGroup` | `IComponent` | Object | Marks entity as a global variable |
| `HiringPoolCapacity` | `Strategy.Components.ActorPools.HiringPoolCapacityComponent` | `ValueComponent` | float | Maximum capacity of the hiring pool |
| `HiringPoolMeta` | `Strategy.Components.ActorPools.HiringPoolMetaComponent` | `EnumComponent` | value | Metadata type for the hiring pool |
| `InventorySnapshotRequest` | `Strategy.Components.Item.InventorySnapshotRequestComponent` | `ValueComponent` | bool | Requests an inventory snapshot |
| `InventoryTemplate` | `Strategy.Components.Item.InventoryTemplateComponent` | `ReferenceComponent` | Reference (IReference<Template>) | Reference to the inventory template |
| `KeyedCounter` | `Strategy.Components.KeyedCounterComponent` | `IComponent` | Object (value) | Stores named counters for tracking |
| `LandSiteMissionDefinition` | `Strategy.Components.Aircraft.LandSiteMissionDefinitionComponent` | `ReferenceComponent` | Reference (IReference<MissionDefinition>) | Reference to a landing site mission definition |
| `LoadoutProfileG` | `Strategy.Components.Item.LoadoutProfileGroup` | `IComponent` | Object | Marks entity as a loadout profile |
| `MaxStackSize` | `Strategy.Components.MaxStackSizeComponent` | `ValueComponent` | float | Maximum stack size for this item |
| `NameFormatter` | `Strategy.Components.NameFormatterComponent` | `IComponent` | Object (value) | Stores a name formatting template |
| `NoActiveResearchWarning` | `Strategy.Components.NoActiveResearchWarningComponent` | `ValueComponent` | bool | Whether to warn about no active research |
| `OperationPoints` | `Strategy.Components.Ranges.OperationPoints` | `RangeComponent` | RangedFloat | Min/value/max operation points |
| `PreferredStrikeTeamSlot` | `Strategy.Components.Aircraft.PreferredStrikeTeamSlotComponent` | `ValueComponent` | int | Preferred slot index in the strike team |
| `SCombatantMeta` | `Strategy.Components.Xenonaut.StrategyCombatantMetaComponent` | `EnumComponent` | value | Metadata type for a strategy combatant |
| `SignalUplinkCapacity` | `Strategy.Components.Ranges.SignalUplinkCapacity` | `RangeComponent` | RangedFloat | Min/value/max signal uplink capacity |
| `SortCategoriesReference` | `Strategy.Components.SortCategoriesReferenceComponent` | `IComponent` | Object (value) | Reference to sort category definitions |
| `SortCategoryMeta` | `Strategy.Components.SortCategoryMetaComponent` | `EnumComponent` | value | Metadata type for a sort category |
| `SquadronLeader` | `Strategy.Components.Aircraft.SquadronLeaderComponent` | `IComponent` | Object | Marks this aircraft as the squadron leader |
| `StrikeTeamIcon` | `Strategy.Components.Aircraft.StrikeTeamIconComponent` | `ShallowCopyReferenceComponent` | Reference (AssetReference<Sprite>) | Reference to the strike team icon sprite |
| `StrikeTeamMeta` | `Strategy.Components.Aircraft.StrikeTeamMetaComponent` | `EnumComponent` | value | Metadata type for a strike team |
| `StrikeTeamSlotExclusionPositions` | `Strategy.Components.Aircraft.StrikeTeamSlotExclusionPositionsComponent` | `ListComponent` | List (Vector3) | Positions excluded from strike team placement |
| `StrikeTeamSlotPreferredPositions` | `Strategy.Components.Aircraft.StrikeTeamSlotPreferredPositionsComponent` | `ListComponent` | List (Vector3) | Preferred positions for strike team placement |
| `WreckageSiteMissionDefinition` | `Strategy.Components.Aircraft.WreckageSiteMissionDefinitionComponent` | `ReferenceComponent` | Reference (IReference<MissionDefinition>) | Reference to a wreckage site mission definition |

## Strategy UI (Legacy) Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `GeoscapeCityMeta` | `Strategy.UI.Components.UI.GeoscapeCityMetaComponent` | `IComponent` | Object | Stores metadata for a geoscape city |
| `GeoscapeIconParentLink` | `Strategy.UI.Components.UI.GeoscapeIconParentLink` | `IComponent` | Object (_value) | Links icon to its parent geoscape entity |
| `GeoscapeIconsLink` | `Strategy.UI.Components.UI.GeoscapeIconsLink` | `IComponent` | Object (_values) | Links entity to its geoscape icons |
| `GeoscapeScreen` | `Strategy.UI.Components.UI.GeoscapeScreenComponent` | `ValueComponent` | Target | Stores the target geoscape screen |

## Air Combat (Xenonauts) Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `ACAbilityDefinitions` | `Xenonauts.AirCombat.Abilities.ACAbilityDefinitionsComponent` | `ListComponent` | List (ACAbilityDefinition) | List of air combat ability definitions |
| `ACState` | `Xenonauts.AirCombat.Core.ACStateComponent` | `IComponent` | Object (state) | Stores the air combat state machine state |
| `AirCombatDamageableLifecycleState` | `Xenonauts.AirCombat.Mechanics.AirCombatDamageableLifecycleStateComponent` | `EnumComponent` | Enum | Lifecycle state of a damageable air entity |
| `AirCombatDamageHistory` | `Xenonauts.AirCombat.Mechanics.AirCombatDamageHistoryComponent` | `ListComponent` | List (Row) | List of damage events in air combat |
| `AirCombatFuelLifecycleState` | `Xenonauts.AirCombat.Mechanics.AirCombatFuelLifecycleStateComponent` | `EnumComponent` | Enum | Lifecycle state based on fuel level |
| `AirCombatRetreatableLifecycleState` | `Xenonauts.AirCombat.Mechanics.AirCombatRetreatableLifecycleStateComponent` | `EnumComponent` | Enum | Lifecycle state for retreat eligibility |
| `AirCombatUIState` | `Xenonauts.AirCombat.UI.AirCombatUIStateComponent` | `IComponent` | Object (state) | Stores the air combat UI state |

## Common (Xenonauts) Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `Accuracy` | `Xenonauts.Common.Stats.Accuracy` | `RangeComponent` | RangedFloat | Min/value/max accuracy stat |
| `AchievementG` | `Xenonauts.Common.Achievements.AchievementGroup` | `IComponent` | Object | Marks entity as an achievement |
| `AchievementStatG` | `Xenonauts.Common.Achievements.AchievementStatGroup` | `IComponent` | Object | Marks entity as an achievement statistic |
| `ActiveDifficultyConfigTag` | `Xenonauts.Common.GameDifficulty.ActiveDifficultyConfigTag` | `IComponent` | Object | Marks entity as the active difficulty config |
| `AircraftSlots` | `Xenonauts.Common.Components.Item.AircraftSlots` | `DataLoadedEnum` | Enum (inventory/aircraft_slots) | Aircraft inventory slot type from data |
| `AmmoStandard` | `Xenonauts.Common.Mechanics.Weapons.AmmoStandard` | `DataLoadedEnum` | Enum (ammo_standards) | Ammo standard type (e.g. NATO, alien) |
| `ArmourSlots` | `Xenonauts.Common.Components.Item.ArmourSlots` | `DataLoadedEnum` | Enum (inventory/armour_slots) | Armour inventory slot type from data |
| `BackerChance` | `Xenonauts.Common.Components.BackerChance` | `ValueComponent` | int | Chance weight for Kickstarter backer generation |
| `BackerListReference` | `Xenonauts.Common.Components.BackerListReferenceComponent` | `ReferenceComponent` | Reference (IReference<BackerList>) | Reference to a Kickstarter backer name list |
| `Biome` | `Xenonauts.Common.Components.Biome` | `DataLoadedEnum` | Enum (biomes) | Biome type (e.g. desert, arctic, jungle) |
| `Blackboard` | `Xenonauts.Common.Components.BlackboardComponent` | `IComponent` | Object (value) | Stores shared AI blackboard data |
| `BlockInjuryRecovery` | `Xenonauts.Common.Components.Combatant.BlockInjuryRecoveryComponent` | `ValueComponent` | bool | Whether injury recovery is blocked |
| `BlueprintT` | `Xenonauts.Common.Components.BlueprintTag` | `DataLoadedEnum` | Enum (blueprint_tags) | Blueprint category tag from data |
| `BodyID` | `Xenonauts.Common.Assets.Identifiers.BodyIdentifierComponent` | `IComponent` | Object | Stores the body model identifier |
| `BodySize` | `Xenonauts.Common.Components.BodySize` | `DataLoadedEnum` | Enum (body_sizes) | Body size category (e.g. small, medium, large) |
| `Bravery` | `Xenonauts.Common.Stats.Bravery` | `RangeComponent` | RangedFloat | Min/value/max bravery stat |
| `BuildingLocationCategory` | `Xenonauts.Common.Components.Building.BuildingLocationCategory` | `DataLoadedEnum` | Enum (building_location_categories) | Building location category from data |
| `Callsign` | `Xenonauts.Common.Components.CallsignComponent` | `IComponent` | Object (value) | Stores the soldier's callsign |
| `CampaignPlayTime` | `Xenonauts.Common.Components.CampaignPlayTimeComponent` | `ValueComponent` | TimeSpan | Stores total campaign play time |
| `CampaignSetting` | `Xenonauts.Common.Campaign.CampaignSetting` | `DataLoadedEnum` | Enum (campaign_settings) | Campaign setting type from data |
| `CampaignSettings` | `Xenonauts.Common.Campaign.CampaignSettingsComponent` | `IComponent` | Object (value) | Stores all campaign setting values |
| `CampaignState` | `Xenonauts.Common.Components.CampaignStateComponent` | `EnumComponent` | value | Current state of the campaign |
| `CampaignT` | `Xenonauts.Common.CampaignTag` | `IComponent` | Object | Marks entity as the campaign singleton |
| `CanAbortMission` | `Xenonauts.Common.Components.CanAbortMissionComponent` | `ValueComponent` | bool | Whether the mission can be aborted |
| `CancelBuildingAudio` | `Xenonauts.Common.Components.Building.CancelBuildingAudioComponent` | `ListComponent` | List (AssetReference<AudioClip>) | Audio clips for cancelling building construction |
| `Capacity` | `Xenonauts.Common.Stats.Capacity` | `RangeComponent` | RangedFloat | Min/value/max carrying capacity stat |
| `CarrierLink` | `Xenonauts.Common.Components.Item.CarrierLink` | `IComponent` | Object (_value) | Links item to its carrier entity |
| `ChanceToDestroyOnImpact` | `Xenonauts.Common.Components.ChanceToDestroyOnImpactComponent` | `RangeComponent` | RangedFloat | Min/value/max chance to destroy on impact |
| `CharacterDialogueUIState` | `Xenonauts.Common.UI.Systems.CharacterDialogueUIStateComponent` | `IComponent` | Object (state) | Stores character dialogue UI state |
| `CombatantMeta` | `Xenonauts.Common.Components.Combatant.CombatantMetaComponent` | `EnumComponent` | value | Metadata type for a combatant |
| `CombatantMissionHistory` | `Xenonauts.Common.Components.Combatant.CombatantMissionHistoryComponent` | `ListComponent` | List (Guid) | List of mission GUIDs this combatant was in |
| `CombatantSlots` | `Xenonauts.Common.Components.Item.CombatantSlots` | `DataLoadedEnum` | Enum (inventory/combatant_slots) | Combatant inventory slot type from data |
| `CompatibleAmmo` | `Xenonauts.Common.Mechanics.Weapons.CompatibleAmmoComponent` | `IComponent` | Object (value) | Stores compatible ammo types for this weapon |
| `ConceptG` | `Xenonauts.Common.Concepts.ConceptGroup` | `IComponent` | Object | Marks entity as a concept definition |
| `ConstructBuildingAudio` | `Xenonauts.Common.Components.Building.ConstructBuildingAudioComponent` | `ListComponent` | List (AssetReference<AudioClip>) | Audio clips for building construction |
| `ContainerSlots` | `Xenonauts.Common.Components.Item.ContainerSlots` | `DataLoadedEnum` | Enum (inventory/container_slots) | Container inventory slot type from data |
| `DefaultAmmo` | `Xenonauts.Common.Components.Item.DefaultAmmoComponent` | `ReferenceComponent` | Reference (IReference<Template>) | Reference to the default ammo template |
| `DefaultArmour` | `Xenonauts.Common.Components.Item.DefaultArmourComponent` | `ReferenceComponent` | Reference (IReference<Template>) | Reference to the default armour template |
| `Defence` | `Xenonauts.Common.Stats.Defence` | `RangeComponent` | RangedFloat | Min/value/max defence stat |
| `DemolishBuildingAudio` | `Xenonauts.Common.Components.Building.DemolishBuildingAudioComponent` | `ListComponent` | List (AssetReference<AudioClip>) | Audio clips for demolishing a building |
| `DiffConfigG` | `Xenonauts.Common.GameDifficulty.DifficultyConfigGroup` | `IComponent` | Object | Marks entity as a difficulty config |
| `DifficultyConfigReference` | `Xenonauts.Common.GameDifficulty.DifficultyConfigReferenceComponent` | `ReferenceComponent` | Reference (IReference<Template>) | Reference to a difficulty config template |
| `DifficultyModified` | `Xenonauts.Common.GameDifficulty.DifficultyModifiedComponent` | `ListComponent` | List (Record) | List of difficulty-modified values |
| `DiffLevel` | `Xenonauts.Common.GameDifficulty.DifficultyLevelComponent` | `ValueComponent` | float | Stores the difficulty level value |
| `DiffModifiable` | `Xenonauts.Common.GameDifficulty.DifficultyModifiableComponent` | `ListComponent` | List (DifficultyModifiableTarget) | List of targets modifiable by difficulty |
| `DiffSettingConfig` | `Xenonauts.Common.GameDifficulty.DifficultySettingConfigComponent` | `ReferenceComponent` | Reference (IDifficultySettingConfig) | Reference to a difficulty setting config |
| `DiffSettingG` | `Xenonauts.Common.GameDifficulty.DifficultySettingGroup` | `IComponent` | Object | Marks entity as a difficulty setting |
| `DiffSettings` | `Xenonauts.Common.GameDifficulty.DifficultySettingsComponent` | `ListComponent` | List (Record) | List of all difficulty setting records |
| `DiffSettingType` | `Xenonauts.Common.GameDifficulty.DifficultySettingType` | `DataLoadedEnum` | Enum (difficulty_setting_types) | Difficulty setting type from data |
| `DisableBuildingAudio` | `Xenonauts.Common.Components.Building.DisableBuildingAudioComponent` | `ListComponent` | List (AssetReference<AudioClip>) | Audio clips for disabling a building |
| `DisbandAircraftAudio` | `Xenonauts.Common.Components.Aircraft.DisbandAircraftAudioComponent` | `ListComponent` | List (AssetReference<AudioClip>) | Audio clips for disbanding an aircraft |
| `DropItemAudio` | `Xenonauts.Common.Components.Item.DropItemAudioComponent` | `ListComponent` | List (AssetReference<AudioClip>) | Audio clips for dropping an item |
| `DropshipID` | `Xenonauts.Common.Components.DropshipIdentifier` | `DataLoadedEnum` | Enum (dropships) | Dropship type identifier from data |
| `EnableBuildingAudio` | `Xenonauts.Common.Components.Building.EnableBuildingAudioComponent` | `ListComponent` | List (AssetReference<AudioClip>) | Audio clips for enabling a building |
| `EnemyQuantity` | `Xenonauts.Common.GameDifficulty.EnemyQuantity` | `DataLoadedEnum` | Enum (enemy_quantities) | Enemy quantity setting from data |
| `Ethnicity` | `Xenonauts.Common.Components.Ethnicity` | `DataLoadedEnum` | Enum (ethnicities) | Ethnicity type from data |
| `Experience` | `Xenonauts.Common.Components.Combatant.ExperienceComponent` | `IComponent` | Object (value) | Stores experience points per stat |
| `FirearmSlots` | `Xenonauts.Common.Components.Item.FirearmSlots` | `DataLoadedEnum` | Enum (inventory/firearm_slots) | Firearm inventory slot type from data |
| `FireSounds` | `Xenonauts.Common.Components.Item.FireSoundsComponent` | `IComponent` | Object | Stores weapon firing sound data |
| `FurtherInformation` | `Xenonauts.Common.Components.MissionBriefings.FurtherInformationComponent` | `ListComponent` | List (string) | List of additional mission briefing notes |
| `GameOverG` | `Xenonauts.Common.GameOvers.GameOverGroup` | `IComponent` | Object | Marks entity as a game over condition |
| `GameOverSelectionS` | `Xenonauts.Common.GameOvers.GameOverSelectionStrategyComponent` | `ListComponent` | List (IGameOverSelectionStrategy) | List of game over selection strategies |
| `GameOverType` | `Xenonauts.Common.GameOvers.GameOverType` | `DataLoadedEnum` | Enum (game_over_types) | Game over type from data |
| `GameOverUIState` | `Xenonauts.Common.GameOvers.GameOverUIStateComponent` | `IComponent` | Object (state) | Stores the game over UI state |
| `Gender` | `Xenonauts.Common.Components.Gender` | `DataLoadedEnum` | Enum (genders) | Gender type from data |
| `History` | `Xenonauts.Common.Components.Combatant.HistoryComponent` | `IComponent` | Object (value) | Stores the combatant's career history |
| `HitPoints` | `Xenonauts.Common.Stats.HitPoints` | `RangeComponent` | RangedFloat | Min/value/max hit points |
| `Injuries` | `Xenonauts.Common.Components.Combatant.InjuriesComponent` | `ListComponent` | List (InjuryDefinition) | List of current injuries |
| `InjuriesDuration` | `Xenonauts.Common.Components.Combatant.InjuriesDurationComponent` | `IComponent` | Object (value) | Stores injury recovery duration data |
| `InventoryLink` | `Xenonauts.Common.Components.Item.InventoryLink` | `IComponent` | Object (_values) | Links to items in this entity's inventory |
| `InventoryLookupCacheStrategy` | `Xenonauts.Common.Components.Item.InventoryLookupCacheStrategyComponent` | `ShallowCopyReferenceComponent` | Reference (Type) | Reference to inventory lookup cache strategy type |
| `InventoryRevision` | `Xenonauts.Common.Components.Item.InventoryRevisionComponent` | `ValueComponent` | uint | Tracks inventory change revision number |
| `InventorySlotAddEffects` | `Xenonauts.Common.Components.Item.InventorySlotAddEffectsComponent` | `ListComponent` | List (IEntityEffect) | Effects applied when adding item to slot |
| `InventorySlotMeta` | `Xenonauts.Common.Components.Item.InventorySlotMetaComponent` | `EnumComponent` | value | Metadata type for an inventory slot |
| `InventorySlotOwnerLink` | `Xenonauts.Common.Components.Item.InventorySlotOwnerLink` | `IComponent` | Object (_value) | Links slot to its owning entity |
| `InventorySlotPairLink` | `Xenonauts.Common.Components.Item.InventorySlotPairLink` | `IComponent` | Object (_value) | Links slot to its paired slot |
| `InventorySlotRemoveEffects` | `Xenonauts.Common.Components.Item.InventorySlotRemoveEffectsComponent` | `ListComponent` | List (IEntityEffect) | Effects applied when removing item from slot |
| `InventorySlotSize` | `Xenonauts.Common.Components.Item.InventorySlotSize` | `RangeComponent` | RangedFloat | Min/value/max inventory slot size |
| `InventorySlotsLink` | `Xenonauts.Common.Components.Item.InventorySlotsLink` | `IComponent` | Object (_values) | Links to inventory slot entities |
| `InventorySlotType` | `Xenonauts.Common.Components.Item.InventorySlotTypeComponent` | `ListComponent` | List (IInventorySlotType) | List of accepted item types for this slot |
| `InventorySlotWithSizeDefaultOrientation` | `Xenonauts.Common.Components.Item.InventorySlotWithSizeDefaultOrientationComponent` | `ValueComponent` | Orientation | Default orientation for sized inventory slots |
| `InventoryTaxonomy` | `Xenonauts.Common.Components.InventoryTaxonomyComponent` | `ValueComponent` | Taxonomy | Stores the inventory taxonomy classification |
| `InventoryTemplateReferenceLookupCache` | `Xenonauts.Common.Components.Item.InventoryTemplateReferenceLookupCacheComponent` | `IComponent` | Object (value) | Cache for inventory template reference lookups |
| `ItemID` | `Xenonauts.Common.Components.Item.ItemIDComponent` | `ReferenceComponent` | Reference (IReference<Template>) | Reference to the item's template identity |
| `ItemRequest` | `Xenonauts.Common.Components.Item.ItemRequestComponent` | `ReferenceComponent` | Reference (IItemRequestStrategy) | Reference to an item request strategy |
| `ItemRequestResult` | `Xenonauts.Common.Components.Item.ItemRequestResultComponent` | `ValueComponent` | Result | Stores the result of an item request |
| `ItemRequestStatus` | `Xenonauts.Common.Components.Item.ItemRequestStatusComponent` | `EnumComponent` | value | Status of an item request |
| `LaunchAircraftAudio` | `Xenonauts.Common.Components.Aircraft.LaunchAircraftAudioComponent` | `ListComponent` | List (AssetReference<AudioClip>) | Audio clips for launching an aircraft |
| `LoadProgress` | `Xenonauts.Common.Components.LoadProgress` | `RangeComponent` | RangedFloat | Min/value/max loading progress |
| `LossConditions` | `Xenonauts.Common.Components.MissionBriefings.LossConditionsComponent` | `ListComponent` | List (string) | List of mission loss conditions |
| `MainBaseSlots` | `Xenonauts.Common.Components.Item.MainBaseSlots` | `DataLoadedEnum` | Enum (inventory/main_base_slots) | Main base inventory slot type from data |
| `MapCategory` | `Xenonauts.Common.Components.MapCategory` | `DataLoadedEnum` | Enum (map_categories) | Map category type from data |
| `MapMetaT` | `Xenonauts.Common.Components.MapMetaTag` | `DataLoadedEnum` | Enum (map_meta_tags) | Map metadata tag from data |
| `MarkedForCleanupGroup` | `Xenonauts.Common.Cleanup.MarkedForCleanupGroup` | `IComponent` | Object | Marks entity for cleanup |
| `Medals` | `Xenonauts.Common.Components.Combatant.MedalsComponent` | `ListComponent` | List (IMedalDefinition) | List of medals awarded to this combatant |
| `MeshInstance` | `Xenonauts.Common.Components.MeshInstanceComponent` | `ValueComponent` | int | Stores the mesh instance index |
| `MissionBriefingReference` | `Xenonauts.Common.Components.MissionBriefings.MissionBriefingReferenceComponent` | `ReferenceComponent` | Reference (IReference<Template>) | Reference to a mission briefing template |
| `MissionHistory` | `Xenonauts.Common.Components.Combatant.MissionHistoryComponent` | `ListComponent` | List (MissionInfo) | List of past mission records |
| `MissionReports` | `Xenonauts.Common.Components.MissionReportsComponent` | `ListComponent` | List (IObjectiveReport) | List of mission objective reports |
| `MissionRules` | `Xenonauts.Common.Components.MissionRules` | `DataLoadedEnum` | Enum (mission_rules) | Mission rule set from data |
| `MissionSlots` | `Xenonauts.Common.Components.Item.MissionSlots` | `DataLoadedEnum` | Enum (inventory/mission_slots) | Mission inventory slot type from data |
| `MissionState` | `Xenonauts.Common.Components.MissionState` | `DataLoadedEnum` | Enum (mission_states) | Current mission state from data |
| `ParcelMetaT` | `Xenonauts.Common.Components.ParcelMetaTag` | `DataLoadedEnum` | Enum (parcel_meta_tags) | Parcel metadata tag from data |
| `PickupItemAudio` | `Xenonauts.Common.Components.Item.PickupItemAudioComponent` | `ListComponent` | List (AssetReference<AudioClip>) | Audio clips for picking up an item |
| `PreferredTimeOfDay` | `Xenonauts.Common.Components.PreferredTimeOfDay` | `DataLoadedEnum` | Enum (times_of_day) | Preferred time of day for this mission |
| `PreferredWeather` | `Xenonauts.Common.Components.PreferredWeather` | `DataLoadedEnum` | Enum (weather_types) | Preferred weather for this mission |
| `Priority` | `Xenonauts.Common.Components.PriorityComponent` | `ValueComponent` | float | Stores the priority value for ordering |
| `Progress` | `Xenonauts.Common.Components.Combatant.ProgressComponent` | `IComponent` | Object (value) | Stores combatant stat progression data |
| `ProgressAchievementStatReference` | `Xenonauts.Common.Achievements.ProgressAchievementStatReferenceComponent` | `ReferenceComponent` | Reference (AssetReference<Template>) | Reference to a progress achievement stat template |
| `ProgressHistory` | `Xenonauts.Common.Components.Combatant.ProgressHistoryComponent` | `IComponent` | Object (value) | Stores combatant progression history |
| `PsionicStrength` | `Xenonauts.Common.Stats.PsionicStrength` | `RangeComponent` | RangedFloat | Min/value/max psionic strength stat |
| `Rank` | `Xenonauts.Common.Components.Combatant.Rank` | `DataLoadedEnum` | Enum (ranks) | Military rank from data |
| `RecoveredBody` | `Xenonauts.Common.Components.Combatant.RecoveredBodyComponent` | `IComponent` | Object (value) | Stores data about a recovered alien body |
| `RecoveredItems` | `Xenonauts.Common.Components.Combatant.RecoveredItemsComponent` | `ListComponent` | List (OddmentTable<IReference<Template>>) | Loot table for items recovered from this entity |
| `Reflexes` | `Xenonauts.Common.Stats.Reflexes` | `RangeComponent` | RangedFloat | Min/value/max reflexes stat |
| `RegionAudio` | `Xenonauts.Common.Components.RegionAudioComponent` | `IComponent` | Object (Material, Clip) | Stores audio material and clip for a region |
| `RoleGroup` | `Xenonauts.Common.Components.RoleGroup` | `DataLoadedEnum` | Enum (rolegroups) | Role group type from data |
| `Seed` | `Xenonauts.Common.Components.SeedComponent` | `ShallowCopyReferenceComponent` | Reference (UInt32[]) | Reference to random seed values |
| `SingletonG` | `Xenonauts.Common.Components.SingletonGroup` | `IComponent` | Object | Marks entity as a singleton |
| `SpawnStatus` | `Xenonauts.Common.Components.Combatant.SpawnStatusComponent` | `ValueComponent` | Status | Stores the spawn status of a combatant |
| `Species` | `Xenonauts.Common.Components.Species` | `DataLoadedEnum` | Enum (species) | Species type from data (human, alien, etc.) |
| `SquadAssignment` | `Xenonauts.Common.Components.Combatant.SquadAssignment` | `DataLoadedEnum` | Enum (squad_assignments) | Squad assignment type from data |
| `SquadCombatRole` | `Xenonauts.Common.Components.Combatant.SquadCombatRole` | `DataLoadedEnum` | Enum (squad_combat_roles) | Squad combat role from data |
| `SquadGuid` | `Xenonauts.Common.Components.Combatant.SquadGuidComponent` | `IComponent` | Object (value) | Stores the GUID identifying the squad |
| `SquadSpawnStrategy` | `Xenonauts.Common.Components.Combatant.SquadSpawnStrategy` | `DataLoadedEnum` | Enum (squad_spawn_strategies) | Squad spawn strategy from data |
| `Strength` | `Xenonauts.Common.Stats.Strength` | `RangeComponent` | RangedFloat | Min/value/max strength stat |
| `Stress` | `Xenonauts.Common.Components.Combatant.Stress` | `RangeComponent` | RangedFloat | Min/value/max stress level |
| `Stun` | `Xenonauts.Common.Stats.Stun` | `RangeComponent` | RangedFloat | Min/value/max stun resistance |
| `SubBiome` | `Xenonauts.Common.Components.SubBiome` | `DataLoadedEnum` | Enum (sub_biomes) | Sub-biome type from data |
| `TimeOfDay` | `Xenonauts.Common.Components.TimeOfDay` | `DataLoadedEnum` | Enum (times_of_day) | Time of day setting from data |
| `TimeUnits` | `Xenonauts.Common.Stats.TimeUnits` | `RangeComponent` | RangedFloat | Min/value/max time units (action points) |
| `Turns` | `Xenonauts.Common.Components.Turns` | `RangeComponent` | RangedFloat | Min/value/max turn counter |
| `TutorialNotificationG` | `Xenonauts.Common.Tutorials.TutorialNotificationGroup` | `IComponent` | Object | Marks entity as a tutorial notification |
| `TutorialNotificationUIState` | `Xenonauts.Common.Tutorials.TutorialNotificationUIStateComponent` | `IComponent` | Object (state) | Stores tutorial notification UI state |
| `Tutorials` | `Xenonauts.Common.Tutorials.TutorialsComponent` | `IComponent` | Object (value) | Stores tutorial progress data |
| `UFOType` | `Xenonauts.Common.Components.UFOType` | `DataLoadedEnum` | Enum (ufos) | UFO type from data |
| `VictoryConditions` | `Xenonauts.Common.Components.MissionBriefings.VictoryConditionsComponent` | `ListComponent` | List (string) | List of mission victory conditions |
| `Weather` | `Xenonauts.Common.Components.Weather` | `DataLoadedEnum` | Enum (weather_types) | Weather type from data |
| `Weight` | `Xenonauts.Common.Stats.Weight` | `RangeComponent` | RangedFloat | Min/value/max item weight |
| `XenopediaEntryG` | `Xenonauts.Common.Xenopedia.XenopediaEntryGroup` | `IComponent` | Object | Marks entity as a Xenopedia entry |
| `XenopediaMeta` | `Xenonauts.Common.Xenopedia.XenopediaMetaComponent` | `EnumComponent` | value | Metadata type for a Xenopedia entry |
| `XenopediaParent` | `Xenonauts.Common.Xenopedia.XenopediaParentComponent` | `ReferenceComponent` | Reference (IReference<Template>) | Reference to the parent Xenopedia entry |

## Ground Combat Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `AccuracyReduction` | `Xenonauts.GroundCombat.Props.AccuracyReductionComponent` | `ValueComponent` | float | Accuracy reduction applied by this prop |
| `ActiveItemLink` | `Xenonauts.GroundCombat.ActiveItemLink` | `IComponent` | Object (_value) | Links to the currently active item |
| `ActivePlayerTag` | `Xenonauts.GroundCombat.ActivePlayerTag` | `IComponent` | Object | Marks the currently active player |
| `ActorG` | `Xenonauts.GroundCombat.Components.Groups.ActorGroup` | `IComponent` | Object | Marks entity as an actor in ground combat |
| `Affliction` | `Xenonauts.GroundCombat.Components.Affliction` | `DataLoadedEnum` | Enum (affliction_types) | Affliction type (burning, bleeding, etc.) |
| `AI` | `Xenonauts.GroundCombat.Components.AIComponent` | `ValueComponent` | Strength | Stores the AI strength level |
| `AIArchetype` | `Xenonauts.GroundCombat.Components.AIArchetypeComponent` | `DataLoadedEnum` | Enum (ai_archetype) | AI archetype from data (e.g. aggressive, cautious) |
| `AIDecision` | `Xenonauts.GroundCombat.Components.AIDecisionComponent` | `IComponent` | Object (MoveChanceModifier, RecklessnessPercent, KillBonusScale) | Stores AI decision-making parameters |
| `AILayerFunctions` | `Xenonauts.GroundCombat.Components.AILayerFunctionsComponent` | `IComponent` | Object (value) | Stores AI evaluation layer functions |
| `AIObjectives` | `Xenonauts.GroundCombat.Components.AIObjectivesComponent` | `ListComponent` | List (string) | List of AI objectives to pursue |
| `AIStatus` | `Xenonauts.GroundCombat.Components.AIStatusComponent` | `ValueComponent` | Status | Current status of the AI system |
| `AITactics` | `Xenonauts.GroundCombat.Components.AITacticsComponent` | `DataLoadedEnum` | Enum (ai_tactics) | AI tactical behavior from data |
| `AIWeightDefinition` | `Xenonauts.GroundCombat.Components.AIWeightDefinitionComponent` | `IComponent` | Object (value) | Defines AI weight calculation parameters |
| `AIWeights` | `Xenonauts.GroundCombat.Components.AIWeightsComponent` | `IComponent` | Object (value) | Stores calculated AI decision weights |
| `AmmoG` | `Xenonauts.GroundCombat.Components.Groups.AmmoGroup` | `IComponent` | Object | Marks entity as ammunition |
| `AmmoID` | `Xenonauts.GroundCombat.Assets.Identifiers.AmmoIdentifierComponent` | `DataLoadedEnum` | Enum (ammo_identifiers) | Ammo identifier from data |
| `AmmoVelocity` | `Xenonauts.GroundCombat.Components.AmmoVelocityComponent` | `ValueComponent` | float | Stores the ammo projectile velocity |
| `Animated` | `Xenonauts.GroundCombat.Components.AnimatedComponent` | `ValueComponent` | bool | Whether this entity has animations |
| `ArmorID` | `Xenonauts.GroundCombat.Assets.Identifiers.ArmorIdentifierComponent` | `DataLoadedEnum` | Enum (armor_identifiers) | Armor identifier from data |
| `ArmourDestruction` | `Xenonauts.GroundCombat.ArmourDestruction` | `RangeComponent` | RangedFloat | Min/value/max armour destruction on hit |
| `ArmourDestructionModifier` | `Xenonauts.GroundCombat.ArmourDestructionModifier` | `RangeComponent` | RangedFloat | Min/value/max armour destruction modifier |
| `ArmourG` | `Xenonauts.GroundCombat.Components.Groups.ArmourGroup` | `IComponent` | Object | Marks entity as armour |
| `ArmourPenetration` | `Xenonauts.GroundCombat.ArmourPenetration` | `RangeComponent` | RangedFloat | Min/value/max armour penetration |
| `AttachmentG` | `Xenonauts.GroundCombat.Components.Groups.AttachmentGroup` | `IComponent` | Object | Marks entity as a weapon attachment |
| `BleedChance` | `Xenonauts.GroundCombat.Mechanics.Afflictions.Bleeding.BleedChance` | `RangeComponent` | RangedFloat | Min/value/max chance to cause bleeding |
| `BleedDamage` | `Xenonauts.GroundCombat.Mechanics.Afflictions.Bleeding.BleedDamage` | `RangeComponent` | RangedFloat | Min/value/max bleed damage per tick |
| `BleedWoundHealChance` | `Xenonauts.GroundCombat.Mechanics.Afflictions.Bleeding.BleedWoundHealChance` | `RangeComponent` | RangedFloat | Min/value/max chance to heal a bleed wound |
| `BleedWounds` | `Xenonauts.GroundCombat.Mechanics.Afflictions.Bleeding.BleedWounds` | `RangeComponent` | RangedFloat | Min/value/max active bleed wounds |
| `BleedWoundsInAttack` | `Xenonauts.GroundCombat.Mechanics.Afflictions.Bleeding.BleedWoundsInAttack` | `RangeComponent` | RangedFloat | Min/value/max bleed wounds inflicted per attack |
| `BodyActorLink` | `Xenonauts.GroundCombat.BodyActorLink` | `IComponent` | Object (_value) | Links body to its actor entity |
| `BodyItemLink` | `Xenonauts.GroundCombat.BodyItemLink` | `IComponent` | Object (_value) | Links body to its item entity |
| `CombatantAnimation` | `Xenonauts.GroundCombat.Components.CombatantAnimationComponent` | `IComponent` | Object (value) | Stores combatant animation state |
| `CombatantsG` | `Xenonauts.GroundCombat.Components.Groups.CombatantsGroup` | `IComponent` | Object | Marks entity as a combatant group member |
| `Cover` | `Xenonauts.GroundCombat.Boards.Natures.CoverComponent` | `EnumComponent` | value | Stores the cover type at this tile |
| `CoverModelGroup` | `Xenonauts.GroundCombat.Components.Groups.CoverModelGroup` | `IComponent` | Object | Marks entity as a cover model |
| `CurrentMap` | `Xenonauts.GroundCombat.Components.CurrentMapComponent` | `ShallowCopyReferenceComponent` | Reference (AssetReference<ArtitasScene>) | Reference to the current ground combat map |
| `Damage` | `Xenonauts.GroundCombat.Damage` | `RangeComponent` | RangedFloat | Min/value/max damage dealt |
| `DamageHistory` | `Xenonauts.GroundCombat.Components.DamageHistoryComponent` | `ListComponent` | List (StatChangeReport) | List of damage events received |
| `DamageModifier` | `Xenonauts.GroundCombat.DamageModifier` | `RangeComponent` | RangedFloat | Min/value/max damage modifier |
| `DamageState` | `Xenonauts.GroundCombat.Components.DamageStateComponent` | `IComponent` | Object (CurrentState, value) | Stores the current damage state of a prop |
| `DamageSyncChildrenLink` | `Xenonauts.GroundCombat.Components.DamageSyncChildrenLink` | `IComponent` | Object (isCyclic, handledInPhase, _values) | Links to children that sync damage |
| `DamageSyncCreationS` | `Xenonauts.GroundCombat.Components.DamageSyncCreationStrategyComponent` | `ReferenceComponent` | Reference (IDamageSyncCreationStrategy) | Strategy for creating damage sync links |
| `DamageSyncParentLink` | `Xenonauts.GroundCombat.Components.DamageSyncParentLink` | `IComponent` | Object (_value) | Links to parent entity for damage syncing |
| `DamageSyncS` | `Xenonauts.GroundCombat.Components.DamageSyncStrategyComponent` | `EnumComponent` | Enum | Strategy for syncing damage between entities |
| `DamageType` | `Xenonauts.GroundCombat.Components.DamageTypeComponent` | `DataLoadedEnum` | Enum (damage_types) | Damage type (kinetic, energy, explosive, etc.) |
| `DamageVector` | `Xenonauts.GroundCombat.Components.DamageVectorComponent` | `IComponent` | Object (value) | Stores per-damage-type damage values |
| `DoorState` | `Xenonauts.GroundCombat.Components.DoorStateComponent` | `IComponent` | Object (CurrentState, value) | Stores the open/closed state of a door |
| `EMPDamage` | `Xenonauts.GroundCombat.EMPDamage` | `RangeComponent` | RangedFloat | Min/value/max EMP damage dealt |
| `EnemyToBeSkipped` | `Xenonauts.GroundCombat.EnemyToBeSkippedComponent` | `IComponent` | Object (value) | Marks an enemy to be skipped during AI turn |
| `EnvironmentEffect` | `Xenonauts.GroundCombat.Components.EnvironmentEffectComponent` | `ListComponent` | List (IEnvironmentEffect) | List of environment effects (fire, smoke, etc.) |
| `EnvironmentEffectState` | `Xenonauts.GroundCombat.Components.EnvironmentEffectStateComponent` | `IComponent` | Object (CurrentState, value) | Stores the state of an environment effect |
| `ExecutingOverwatchTag` | `Xenonauts.GroundCombat.ExecutingOverwatchTag` | `IComponent` | Object | Marks entity as currently executing overwatch |
| `FirearmDefinition` | `Xenonauts.GroundCombat.Components.FirearmDefinitionComponent` | `ShallowCopyReferenceComponent` | Reference (Projectile) | Reference to the firearm projectile definition |
| `FireModes` | `Xenonauts.GroundCombat.Components.FireModes` | `DataLoadedEnum` | Enum (fire_modes) | Fire mode type (single, burst, auto) |
| `FloorOffset` | `Xenonauts.GroundCombat.Boards.Natures.FloorOffsetComponent` | `EnumComponent` | value | Stores the floor offset type for this tile |
| `FloorSubOffset` | `Xenonauts.GroundCombat.Boards.Natures.FloorSubOffsetComponent` | `EnumComponent` | value | Stores the floor sub-offset type |
| `ForceFireOverride` | `Xenonauts.GroundCombat.Components.ForceFireOverrideComponent` | `ValueComponent` | bool | Whether force-fire mode is overridden |
| `FrillsDefinition` | `Xenonauts.GroundCombat.FrillsDefinitionComponent` | `ShallowCopyReferenceComponent` | Reference (IReference<DestructionFrillsPrefabScript>) | Reference to destruction frills prefab definition |
| `FrillsGO` | `Xenonauts.GroundCombat.FrillsGOComponent` | `ShallowCopyReferenceComponent` | Reference (DestructionFrillsPrefabScript) | Reference to active destruction frills GameObject |
| `GameLockTag` | `Xenonauts.GroundCombat.GameLockTag` | `IComponent` | Object | Marks game as locked (blocking input) |
| `GameLogic` | `Xenonauts.GroundCombat.Boards.Natures.GameLogicComponent` | `EnumComponent` | value | Stores tile game logic type |
| `GCAbilityDefinitions` | `Xenonauts.GroundCombat.Components.GCAbilityDefinitionsComponent` | `ListComponent` | List (GCAbilityDefinition) | List of ground combat ability definitions |
| `GCCombatantMeta` | `Xenonauts.GroundCombat.Components.GCCombatantMetaComponent` | `EnumComponent` | value | Metadata type for a ground combat combatant |
| `GCItemMeta` | `Xenonauts.GroundCombat.Components.GCItemMetaComponent` | `EnumComponent` | value | Metadata type for a ground combat item |
| `GCLogicPhaseState` | `Xenonauts.GroundCombat.GCLogicPhaseStateComponent` | `IComponent` | Object (state) | Stores ground combat logic phase state |
| `GCModuleMeta` | `Xenonauts.GroundCombat.Components.GCModuleMetaComponent` | `EnumComponent` | value | Metadata type for a ground combat module |
| `Highlight` | `Xenonauts.GroundCombat.UI.Components.HighlightComponent` | `IComponent` | Object (parts, color) | Stores visual highlight data |
| `HighlightPreference` | `Xenonauts.GroundCombat.UI.Components.HighlightPreferenceComponent` | `ValueComponent` | Method | Stores the preferred highlight method |
| `Hooks` | `Xenonauts.GroundCombat.Scripts.Hooks` | `DataLoadedEnum` | Enum (hooks) | Hooks identifier from data |
| `IgnorableCorner` | `Xenonauts.GroundCombat.Boards.Natures.IgnorableCornerComponent` | `EnumComponent` | value | Stores whether this corner can be ignored |
| `InteractivesG` | `Xenonauts.GroundCombat.Components.Groups.InteractivesGroup` | `IComponent` | Object | Marks entity as an interactive object |
| `InteractiveState` | `Xenonauts.GroundCombat.Components.InteractiveStateComponent` | `IComponent` | Object (CurrentState, value) | Stores the interaction state of an object |
| `InventoryMovementS` | `Xenonauts.GroundCombat.Components.InventoryMovementStrategyComponent` | `ListComponent` | List (ItemTransferCost) | List of TU costs for inventory movements |
| `InventoryMovementTracking` | `Xenonauts.GroundCombat.Components.InventoryMovementTrackingComponent` | `IComponent` | Object (value) | Tracks inventory movement during a turn |
| `ItemActivatorLink` | `Xenonauts.GroundCombat.ItemActivatorLink` | `IComponent` | Object (_value) | Links to the entity that activated this item |
| `ItemAnimationSetID` | `Xenonauts.GroundCombat.Components.ItemAnimationSetIdentifierComponent` | `DataLoadedEnum` | Enum (item_animation_sets) | Item animation set from data |
| `ItemSets` | `Xenonauts.GroundCombat.Components.ItemSetsComponent` | `ListComponent` | List (List<Entity>) | List of item sets (grouped equipment) |
| `ItemSetSlots` | `Xenonauts.GroundCombat.Components.ItemSetSlotsComponent` | `ValueComponent` | int | Number of item set slots available |
| `ItemsG` | `Xenonauts.GroundCombat.Components.Groups.ItemsGroup` | `IComponent` | Object | Marks entity as a ground combat item |
| `LastLocalPlayerTag` | `Xenonauts.GroundCombat.LastLocalPlayerTag` | `IComponent` | Object | Marks the last local player to take a turn |
| `Layer` | `Xenonauts.GroundCombat.Boards.Natures.LayerComponent` | `EnumComponent` | value | Stores the board layer type for this tile |
| `LifeStatus` | `Xenonauts.GroundCombat.Components.LifeStatusComponent` | `EnumComponent` | value | Stores alive/dead/unconscious status |
| `LoadedAmmoLink` | `Xenonauts.GroundCombat.LoadedAmmoLink` | `IComponent` | Object (_value) | Links weapon to its loaded ammo entity |
| `LoadedWeaponLink` | `Xenonauts.GroundCombat.LoadedWeaponLink` | `IComponent` | Object (_value) | Links ammo to the weapon it is loaded in |
| `LocalPlayersGroup` | `Xenonauts.GroundCombat.Components.Groups.LocalPlayersGroup` | `IComponent` | Object | Marks entity as a local player |
| `LongRange` | `Xenonauts.GroundCombat.LongRange` | `RangeComponent` | RangedFloat | Min/value/max long range threshold distance |
| `LongRangeBonus` | `Xenonauts.GroundCombat.LongRangeBonus` | `RangeComponent` | RangedFloat | Min/value/max accuracy bonus at long range |
| `MainHandLink` | `Xenonauts.GroundCombat.MainHandLink` | `IComponent` | Object (_value) | Links combatant to their main hand item |
| `MainHolderLink` | `Xenonauts.GroundCombat.MainHolderLink` | `IComponent` | Object (_value) | Links item to its main hand holder |
| `MaterialID` | `Xenonauts.GroundCombat.Assets.Identifiers.MaterialIdentifierComponent` | `DataLoadedEnum` | Enum (material_identifiers) | Material identifier from data |
| `MeleeDefence` | `Xenonauts.GroundCombat.MeleeDefence` | `RangeComponent` | RangedFloat | Min/value/max melee defence stat |
| `Meta` | `Xenonauts.GroundCombat.Boards.Natures.MetaComponent` | `EnumComponent` | value | Stores tile metadata flags |
| `MindWarAttackerLink` | `Xenonauts.GroundCombat.MindWarAttackerLink` | `IComponent` | Object (_value) | Links to the psionic attacker entity |
| `MindWarTargetsLink` | `Xenonauts.GroundCombat.MindWarTargetsLink` | `IComponent` | Object (_values) | Links to psionic attack target entities |
| `MissionTag` | `Xenonauts.GroundCombat.Components.MissionTag` | `IComponent` | Object | Marks entity as a mission entity |
| `MissionTargetG` | `Xenonauts.GroundCombat.Components.Groups.MissionTargetGroup` | `IComponent` | Object | Marks entity as a mission target |
| `ModuleCategory` | `Xenonauts.GroundCombat.Components.ModuleCategory` | `DataLoadedEnum` | Enum (module_category) | Module category from data |
| `ModuleID` | `Xenonauts.GroundCombat.Assets.Identifiers.ModuleIdentifierComponent` | `DataLoadedEnum` | Enum (module_identifiers) | Module identifier from data |
| `Morale` | `Xenonauts.GroundCombat.Mechanics.Morales.Morale` | `RangeComponent` | RangedFloat | Min/value/max morale level |
| `MoveNode` | `Xenonauts.GroundCombat.Components.MoveNodeComponent` | `ValueComponent` | int | Stores the current movement path node index |
| `Objectives` | `Xenonauts.GroundCombat.Components.ObjectivesComponent` | `ListComponent` | List (Objective) | List of mission objectives |
| `OffHandLink` | `Xenonauts.GroundCombat.OffHandLink` | `IComponent` | Object (_value) | Links combatant to their off hand item |
| `OffHolderLink` | `Xenonauts.GroundCombat.OffHolderLink` | `IComponent` | Object (_value) | Links item to its off hand holder |
| `OriginalSpawnPoint` | `Xenonauts.GroundCombat.Components.OriginalSpawnPointComponent` | `IComponent` | Object (SpawnRegion, Restrictions) | Stores original spawn region and restrictions |
| `OuterBorderGroup` | `Xenonauts.GroundCombat.Components.OuterBorderGroup` | `IComponent` | Object | Marks entity as an outer border tile |
| `OverwatchExecutionQueueGroup` | `Xenonauts.GroundCombat.Components.Groups.OverwatchExecutionQueueGroup` | `IComponent` | Object | Marks entity in the overwatch execution queue |
| `OverwatchGroup` | `Xenonauts.GroundCombat.Components.Groups.OverwatchGroup` | `IComponent` | Object | Marks entity as in overwatch mode |
| `OverwatchingPlayerTag` | `Xenonauts.GroundCombat.OverwatchingPlayerTag` | `IComponent` | Object | Marks the player whose overwatch is resolving |
| `OverwatchReaction` | `Xenonauts.GroundCombat.OverwatchReactionComponent` | `ValueComponent` | bool | Whether overwatch reaction is active |
| `OverwatchTargetTag` | `Xenonauts.GroundCombat.OverwatchTargetTag` | `IComponent` | Object | Marks entity as an overwatch target |
| `PathChildren` | `Xenonauts.GroundCombat.UI.Components.PathChildren` | `IComponent` | Object (_values) | Links to child path visualization entities |
| `PathHighlightedEntities` | `Xenonauts.GroundCombat.UI.Components.PathHighlightedEntitiesComponent` | `ListComponent` | List (Entity) | List of entities highlighted along a path |
| `Pathing` | `Xenonauts.GroundCombat.Boards.Natures.PathingComponent` | `EnumComponent` | value | Stores the pathability type of this tile |
| `PathingCost` | `Xenonauts.GroundCombat.Boards.Natures.PathingCostComponent` | `EnumComponent` | value | Stores the movement cost type of this tile |
| `PathParent` | `Xenonauts.GroundCombat.UI.Components.PathParent` | `IComponent` | Object (_value) | Links to the parent path visualization entity |
| `PatrolDestinationLink` | `Xenonauts.GroundCombat.Components.PatrolDestinationLink` | `IComponent` | Object (_value) | Links to the current patrol destination |
| `PatrolHistory` | `Xenonauts.GroundCombat.Components.PatrolHistoryComponent` | `ListComponent` | List (TTuple<Entity, int>) | List of visited patrol points |
| `PatrolleeLink` | `Xenonauts.GroundCombat.Components.PatrolleeLink` | `IComponent` | Object (_value) | Links patrol point to the entity patrolling it |
| `PatrolMoveChance` | `Xenonauts.GroundCombat.Components.PatrolMoveChanceComponent` | `ValueComponent` | float | Chance an AI will move during patrol |
| `PatrolRouteRestriction` | `Xenonauts.GroundCombat.Components.PatrolRouteRestrictionComponent` | `IComponent` | Object | Stores restrictions on patrol route selection |
| `Pellets` | `Xenonauts.GroundCombat.Pellets` | `RangeComponent` | RangedFloat | Min/value/max pellets per shot (shotguns) |
| `PickupablesG` | `Xenonauts.GroundCombat.Components.Groups.PickupablesGroup` | `IComponent` | Object | Marks entity as a pickupable item |
| `Playable` | `Xenonauts.GroundCombat.Boards.Natures.PlayableComponent` | `EnumComponent` | value | Whether this tile is in the playable area |
| `PlayersQueue` | `Xenonauts.GroundCombat.Components.PlayersQueueComponent` | `ListComponent` | List (Entity) | List of players in turn order |
| `Projectile` | `Xenonauts.GroundCombat.Components.ProjectileComponent` | `ShallowCopyReferenceComponent` | Reference (Projectile) | Reference to the projectile definition |
| `ProjectileAuthorLink` | `Xenonauts.GroundCombat.ProjectileAuthorLink` | `IComponent` | Object (_value) | Links projectile to the entity that fired it |
| `ProjectilesGroup` | `Xenonauts.GroundCombat.Components.Groups.ProjectilesGroup` | `IComponent` | Object | Marks entity as a projectile |
| `ProjectilesLink` | `Xenonauts.GroundCombat.ProjectilesLink` | `IComponent` | Object (_values) | Links to projectile entities |
| `QueuedShots` | `Xenonauts.GroundCombat.Components.QueuedShotsComponent` | `ListComponent` | List (Shot) | List of shots queued for firing |
| `QuickItemHandLink` | `Xenonauts.GroundCombat.QuickItemHandLink` | `IComponent` | Object (_value) | Links combatant to their quick-item hand |
| `QuickItemHolderLink` | `Xenonauts.GroundCombat.QuickItemHolderLink` | `IComponent` | Object (_value) | Links quick-item to its holder |
| `ReactionModifier` | `Xenonauts.GroundCombat.ReactionModifier` | `RangeComponent` | RangedFloat | Min/value/max reaction fire modifier |
| `Recoil` | `Xenonauts.GroundCombat.Recoil` | `RangeComponent` | RangedFloat | Min/value/max recoil stat |
| `Reinforcements` | `Xenonauts.GroundCombat.Components.ReinforcementsComponent` | `ListComponent` | List (SpawnRule) | List of reinforcement spawn rules |
| `RoleIcon` | `Xenonauts.GroundCombat.Components.RoleIconComponent` | `ShallowCopyReferenceComponent` | Reference (AssetReference<Sprite>) | Reference to the combat role icon sprite |
| `RoleName` | `Xenonauts.GroundCombat.Components.RoleNameComponent` | `IComponent` | Object (value) | Stores the combat role display name |
| `RuntimeCreated` | `Xenonauts.GroundCombat.Components.RuntimeCreatedComponent` | `ValueComponent` | bool | Whether entity was created at runtime |
| `SearchArea` | `Xenonauts.GroundCombat.SearchAreaComponent` | `ListComponent` | List (SearchBlock) | List of search area blocks for AI |
| `SelectedCombatant` | `Xenonauts.GroundCombat.SelectedCombatant` | `IComponent` | Object (_value) | Links to the currently selected combatant |
| `Selector` | `Xenonauts.GroundCombat.Selector` | `IComponent` | Object (_value) | Links to the current selection target |
| `ShortRange` | `Xenonauts.GroundCombat.ShortRange` | `RangeComponent` | RangedFloat | Min/value/max short range threshold distance |
| `ShortRangeBonus` | `Xenonauts.GroundCombat.ShortRangeBonus` | `RangeComponent` | RangedFloat | Min/value/max accuracy bonus at short range |
| `Shots` | `Xenonauts.GroundCombat.Shots` | `RangeComponent` | RangedFloat | Min/value/max shots per fire action |
| `Sight` | `Xenonauts.GroundCombat.Boards.Natures.SightComponent` | `EnumComponent` | value | Stores the sight-blocking type of this tile |
| `SightingState` | `Xenonauts.GroundCombat.Components.SightingStateComponent` | `ValueComponent` | Status | Stores the current sighting status |
| `SourceAbility` | `Xenonauts.GroundCombat.Components.SourceAbilityComponent` | `ShallowCopyReferenceComponent` | Reference (AbilityState) | Reference to the ability that created this effect |
| `SpawnPoint` | `Xenonauts.GroundCombat.Components.SpawnPointComponent` | `IComponent` | Object | Marks entity as a spawn point |
| `SpawnPointsG` | `Xenonauts.GroundCombat.Components.Groups.SpawnPointsGroup` | `IComponent` | Object | Marks entity as part of the spawn points group |
| `SpawnTarget` | `Xenonauts.GroundCombat.Components.SpawnTarget` | `DataLoadedEnum` | Enum (spawn_targets) | Spawn target type from data |
| `StanceState` | `Xenonauts.GroundCombat.Components.StanceStateComponent` | `IComponent` | Object (CurrentState, value) | Stores current stance (standing, crouching, prone) |
| `StressDeltaCause` | `Xenonauts.GroundCombat.Systems.StressDeltaCauseComponent` | `IComponent` | Object (value) | Stores the cause of a stress change |
| `StressDeltaTarget` | `Xenonauts.GroundCombat.Systems.StressDeltaTargetComponent` | `IComponent` | Object (value) | Stores the target of a stress change |
| `StunDamage` | `Xenonauts.GroundCombat.StunDamage` | `RangeComponent` | RangedFloat | Min/value/max stun damage dealt |
| `StunDamageModifier` | `Xenonauts.GroundCombat.StunDamageModifier` | `RangeComponent` | RangedFloat | Min/value/max stun damage modifier |
| `SuppressedGroup` | `Xenonauts.GroundCombat.Components.Groups.SuppressedGroup` | `IComponent` | Object | Marks entity as currently suppressed |
| `Suppression` | `Xenonauts.GroundCombat.Suppression` | `RangeComponent` | RangedFloat | Min/value/max suppression level |
| `SuppressionDamage` | `Xenonauts.GroundCombat.SuppressionDamage` | `RangeComponent` | RangedFloat | Min/value/max suppression damage dealt |
| `Switcher` | `Xenonauts.GroundCombat.Boards.Natures.SwitcherComponent` | `EnumComponent` | value | Stores the switcher state type of this tile |
| `TeleporterCode` | `Xenonauts.GroundCombat.Components.TeleporterCodeComponent` | `IComponent` | Object (value) | Stores the teleporter pair code |
| `TurnOwnerPlayerTag` | `Xenonauts.GroundCombat.TurnOwnerPlayerTag` | `IComponent` | Object | Marks the player who owns the current turn |
| `TurnStatus` | `Xenonauts.GroundCombat.Components.TurnStatusComponent` | `EnumComponent` | Enum | Stores the current turn status |
| `UnitAnimationSetIdentifier` | `Xenonauts.GroundCombat.Components.UnitAnimationSetIdentifierComponent` | `DataLoadedEnum` | Enum (unit_animation_sets) | Unit animation set from data |
| `VisibleCombatants` | `Xenonauts.GroundCombat.VisibleCombatantsComponent` | `IComponent` | Object (value) | Stores list of currently visible combatants |
| `VisibleCombatantsAccumulator` | `Xenonauts.GroundCombat.VisibleCombatantsAccumulatorComponent` | `IComponent` | Object (value) | Accumulates visible combatant data |
| `VisualizationTilesGroup` | `Xenonauts.GroundCombat.Components.Groups.VisualizationTilesGroup` | `IComponent` | Object | Marks entity as a visualization tile |
| `WeaponID` | `Xenonauts.GroundCombat.Assets.Identifiers.WeaponIdentifierComponent` | `DataLoadedEnum` | Enum (weapon_identifiers) | Weapon identifier from data |
| `WeaponsG` | `Xenonauts.GroundCombat.Components.Groups.WeaponsGroup` | `IComponent` | Object | Marks entity as a weapon |
| `WeaponType` | `Xenonauts.GroundCombat.Components.WeaponTypeComponent` | `EnumComponent` | Enum | Stores the weapon type category |
| `WearerLink` | `Xenonauts.GroundCombat.WearerLink` | `IComponent` | Object (_value) | Links armour to the combatant wearing it |
| `WearingLink` | `Xenonauts.GroundCombat.WearingLink` | `IComponent` | Object (_value) | Links combatant to the armour they are wearing |
| `WorldSpaceUIHaloGroup` | `Xenonauts.GroundCombat.UI.Components.WorldSpaceUIHaloGroup` | `IComponent` | Object | Marks entity as a world-space UI halo |
| `WorldSpaceUIPathGroup` | `Xenonauts.GroundCombat.UI.Components.WorldSpaceUIPathGroup` | `IComponent` | Object | Marks entity as a world-space UI path |
| `WorldSpaceUISelectionFrameGroup` | `Xenonauts.GroundCombat.UI.Components.WorldSpaceUISelectionFrameGroup` | `IComponent` | Object | Marks entity as a world-space selection frame |

## Libraries Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `TransformationSyncMode` | `Xenonauts.Libraries.Common.Code.Graphics.GameObject.TransformationSyncModeComponent` | `ValueComponent` | SyncMode | Stores how transform is synced with Unity |

## Main Menu Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `MainMenuUiState` | `Xenonauts.MainMenu.Components.MainMenuUiStateComponent` | `IComponent` | Object (state) | Stores the main menu UI state |

## Strategy Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `ACAcceleration` | `Xenonauts.Strategy.Components.AirCombatAccelerationComponent` | `ValueComponent` | float | Aircraft acceleration rate in air combat |
| `ACAIS` | `Xenonauts.Strategy.Components.AirCombatAIStrategyComponent` | `ReferenceComponent` | Reference (IAirCombatAIBehaviour) | Reference to air combat AI behavior strategy |
| `ACAmmo` | `Xenonauts.Strategy.Components.AirCombatAmmoComponent` | `RangeComponent` | RangedFloat | Min/value/max air combat weapon ammo |
| `ACArmor` | `Xenonauts.Strategy.Components.AirCombatArmorComponent` | `RangeComponent` | RangedFloat | Min/value/max air combat armor value |
| `ACArmorPenetration` | `Xenonauts.Strategy.Components.AirCombatArmorPenetrationComponent` | `RangeComponent` | RangedFloat | Min/value/max air combat armor penetration |
| `ACArmorReduction` | `Xenonauts.Strategy.Components.AirCombatArmorReductionComponent` | `RangeComponent` | RangedFloat | Min/value/max air combat armor reduction |
| `ACAttackMode` | `Xenonauts.Strategy.Components.AirCombatAttackMode` | `DataLoadedEnum` | Enum (aircombat_attack_mode) | Air combat attack mode from data |
| `ACBalancingArmor` | `Xenonauts.Strategy.Components.AirCombatBalancingArmorComponent` | `ValueComponent` | float | Balancing armor value for air combat |
| `ACBalancingHitPoints` | `Xenonauts.Strategy.Components.AirCombatBalancingHitPointsComponent` | `ValueComponent` | float | Balancing hit points for air combat |
| `ACBattlefieldSize` | `Xenonauts.Strategy.Components.AirCombatBattlefieldSizeComponent` | `ValueComponent` | float | Size of the air combat battlefield |
| `ACDeployRegion` | `Xenonauts.Strategy.Components.ACDeployRegionComponent` | `IComponent` | Object (deployType, player, overrideType) | Stores air combat deploy region settings |
| `ACEquipmentTileWidth` | `Xenonauts.Strategy.Components.AirCombatEquipmentTileWidthComponent` | `ValueComponent` | ValueType | Equipment tile width in air combat UI |
| `ACEvasiveRollAutoActivate` | `Xenonauts.Strategy.Components.AirCombatEvasiveRollAutoActivateComponent` | `ValueComponent` | bool | Whether evasive roll auto-activates |
| `ACFirePermission` | `Xenonauts.Strategy.Components.AirCombatFirePermissionComponent` | `ValueComponent` | bool | Whether weapons have permission to fire |
| `ACFuel` | `Xenonauts.Strategy.Components.AirCombatFuel` | `RangeComponent` | RangedFloat | Min/value/max air combat fuel level |
| `ACFuelConsumptionRate` | `Xenonauts.Strategy.Components.AirCombatFuelConsumptionRateComponent` | `RangeComponent` | RangedFloat | Min/value/max fuel consumption rate |
| `ACIntendedSpeed` | `Xenonauts.Strategy.Components.AirCombatIntendedSpeedComponent` | `ValueComponent` | float | Target speed for air combat movement |
| `ACLockRange` | `Xenonauts.Strategy.Components.AirCombatLockRangeComponent` | `ValueComponent` | float | Weapon lock-on range in air combat |
| `ACManeuverPermitted` | `Xenonauts.Strategy.Components.AirCombatManeuverPermittedComponent` | `ValueComponent` | bool | Whether maneuvers are permitted |
| `ACMinWeaponRange` | `Xenonauts.Strategy.Components.AirCombatMinWeaponRangeComponent` | `ValueComponent` | float | Minimum weapon range in air combat |
| `ACPatrolPoint` | `Xenonauts.Strategy.Components.ACPatrolPointComponent` | `IComponent` | Object (moveIndex) | Stores current patrol point index |
| `ACProjectileG` | `Xenonauts.Strategy.Components.AirCombatProjectileGroup` | `IComponent` | Object | Marks entity as an air combat projectile |
| `ACShields` | `Xenonauts.Strategy.Components.AirCombatShieldsComponent` | `RangeComponent` | RangedFloat | Min/value/max air combat shield value |
| `ACShieldsRegeneration` | `Xenonauts.Strategy.Components.AirCombatShieldsRegenerationComponent` | `RangeComponent` | RangedFloat | Min/value/max shield regeneration rate |
| `ACSpawnPoint` | `Xenonauts.Strategy.Components.ACSpawnPointComponent` | `IComponent` | Object (supportedMembers) | Stores air combat spawn point configuration |
| `ACSpeed` | `Xenonauts.Strategy.Components.AirCombatSpeedComponent` | `RangeComponent` | RangedFloat | Min/value/max air combat speed |
| `ACStance` | `Xenonauts.Strategy.Components.AirCombatStanceComponent` | `ValueComponent` | Stance | Stores air combat stance (aggressive, etc.) |
| `ActionCurve` | `Xenonauts.Strategy.Components.ActionCurveComponent` | `IComponent` | Object (value) | Stores action probability curve data |
| `ActivitiesLink` | `Xenonauts.Strategy.Components.ActivitiesLink` | `IComponent` | Object (_values) | Links to activity entities |
| `ActivityControllerLink` | `Xenonauts.Strategy.Components.ActivityControllerLink` | `IComponent` | Object (_value) | Links activity to its controller entity |
| `ActivityFSM` | `Xenonauts.Strategy.Components.ActivityStateMachineComponent` | `IComponent` | Object | Stores activity state machine data |
| `ActivityIcon` | `Xenonauts.Strategy.Components.ActivityIconComponent` | `ShallowCopyReferenceComponent` | Reference (AssetReference<GameObject>) | Reference to the activity icon prefab |
| `ActivityTargetLink` | `Xenonauts.Strategy.Components.ActivityTargetLink` | `IComponent` | Object (_value) | Links activity to its target entity |
| `ActorRequisition` | `Xenonauts.Strategy.Components.ActorRequisitionComponent` | `ListComponent` | List (Reference<Template>) | List of required actor templates |
| `ACTurnAcceleration` | `Xenonauts.Strategy.Components.AirCombatTurnAccelerationComponent` | `ValueComponent` | float | Turn acceleration rate in air combat |
| `ACTurnSpeed` | `Xenonauts.Strategy.Components.AirCombatTurnSpeedComponent` | `RangeComponent` | RangedFloat | Min/value/max turning speed in air combat |
| `ACUIPortrait` | `Xenonauts.Strategy.Components.AirCombatUIPortraitComponent` | `ShallowCopyReferenceComponent` | Reference (AssetReference<Sprite>) | Reference to the air combat UI portrait |
| `ACWeaponArc` | `Xenonauts.Strategy.Components.AirCombatWeaponArcComponent` | `ValueComponent` | int | Weapon firing arc angle in degrees |
| `ACWeaponDamage` | `Xenonauts.Strategy.Components.AirCombatWeaponDamageComponent` | `RangeComponent` | RangedFloat | Min/value/max air combat weapon damage |
| `ACWeaponDamageMultiplier` | `Xenonauts.Strategy.Components.AirCombatWeaponDamageMultiplierComponent` | `IComponent` | Object (value) | Stores weapon damage multiplier per target type |
| `ACWeaponMeta` | `Xenonauts.Strategy.Components.AirCombatWeaponMetaComponent` | `EnumComponent` | value | Metadata type for an air combat weapon |
| `ACWeaponRange` | `Xenonauts.Strategy.Components.AirCombatWeaponRangeComponent` | `ValueComponent` | float | Weapon firing range in air combat |
| `ACWeaponReloadCountdown` | `Xenonauts.Strategy.Components.AirCombatWeaponReloadCountdownComponent` | `ValueComponent` | float | Current reload countdown timer |
| `ACWeaponReloadTime` | `Xenonauts.Strategy.Components.AirCombatWeaponReloadTimeComponent` | `ValueComponent` | float | Total time to reload weapon |
| `ACWeaponVisualizationMode` | `Xenonauts.Strategy.Components.AirCombatWeaponVisualizationModeComponent` | `EnumComponent` | Enum | Weapon visualization mode in air combat UI |
| `AdjacencyEffects` | `Xenonauts.Strategy.Components.AdjacencyEffectsComponent` | `ListComponent` | List (PrerequisiteEffect) | List of effects from adjacent buildings |
| `AdjacencyEffectsBookkeeping` | `Xenonauts.Strategy.Components.AdjacencyEffectsBookkeepingComponent` | `ListComponent` | List (AppliedAdjacencyEffectRecord) | Tracks applied adjacency effects |
| `Age` | `Xenonauts.Strategy.Components.AgeComponent` | `RangeComponent` | RangedFloat | Min/value/max age of a soldier |
| `AirCombatAttackersLink` | `Xenonauts.Strategy.Components.AirCombatAttackersLink` | `IComponent` | Object (_values) | Links to attacking aircraft entities |
| `AirCombatDestinationLink` | `Xenonauts.Strategy.Components.AirCombatDestinationLink` | `IComponent` | Object (_value) | Links to the air combat destination |
| `AirCombatDestinationPointGroup` | `Xenonauts.Strategy.Components.AirCombatDestinationPointGroup` | `IComponent` | Object | Marks entity as an air combat destination point |
| `AirCombatDestinationType` | `Xenonauts.Strategy.Components.AirCombatDestinationTypeComponent` | `EnumComponent` | Enum | Type of air combat destination |
| `AirCombatHitPointsType` | `Xenonauts.Strategy.Components.AirCombatHitPointsType` | `DataLoadedEnum` | Enum (aircombat_hitpoints_type) | Hit points category for air combat |
| `AirCombatMovePathEndLink` | `Xenonauts.Strategy.Components.AirCombatMovePathEndLink` | `IComponent` | Object (_value) | Links to air combat path end point |
| `AirCombatMovePathEndsLink` | `Xenonauts.Strategy.Components.AirCombatMovePathEndsLink` | `IComponent` | Object (_values) | Links to air combat path end points |
| `AirCombatMovePathGroup` | `Xenonauts.Strategy.Components.AirCombatMovePathGroup` | `IComponent` | Object | Marks entity as an air combat move path |
| `AirCombatMovePathsLink` | `Xenonauts.Strategy.Components.AirCombatMovePathsLink` | `IComponent` | Object (_values) | Links to air combat move path entities |
| `AirCombatMovePathStartLink` | `Xenonauts.Strategy.Components.AirCombatMovePathStartLink` | `IComponent` | Object (_value) | Links to air combat path start point |
| `AirCombatMovePathStartsLink` | `Xenonauts.Strategy.Components.AirCombatMovePathStartsLink` | `IComponent` | Object (_values) | Links to air combat path start points |
| `AirCombatShieldGroup` | `Xenonauts.Strategy.Components.AirCombatShieldGroup` | `IComponent` | Object | Marks entity as an air combat shield |
| `AirCombatStartingSpeed` | `Xenonauts.Strategy.Components.AirCombatStartingSpeedComponent` | `ValueComponent` | float | Starting speed for air combat |
| `AirCombatTargetLink` | `Xenonauts.Strategy.Components.AirCombatTargetLink` | `IComponent` | Object (_value) | Links to the air combat target entity |
| `AirCombatThrottle` | `Xenonauts.Strategy.Components.AirCombatThrottleComponent` | `ValueComponent` | float | Current throttle value in air combat |
| `AirCombatThrottleActive` | `Xenonauts.Strategy.Components.AirCombatThrottleActiveComponent` | `ValueComponent` | bool | Whether throttle control is active |
| `AirCombatThrottleLocked` | `Xenonauts.Strategy.Components.AirCombatThrottleLockedComponent` | `ValueComponent` | bool | Whether throttle is locked |
| `AirCombatUILabelGroup` | `Xenonauts.Strategy.Components.AirCombatUILabelGroup` | `IComponent` | Object | Marks entity as an air combat UI label |
| `AirCombatUILabelsLink` | `Xenonauts.Strategy.Components.AirCombatUILabelsLink` | `IComponent` | Object (_values) | Links to air combat UI label entities |
| `AirCombatUILabelTargetLink` | `Xenonauts.Strategy.Components.AirCombatUILabelTargetLink` | `IComponent` | Object (_value) | Links UI label to its target entity |
| `AirCombatVisualizeFireWeaponArc` | `Xenonauts.Strategy.Components.AirCombatVisualizeFireWeaponArcComponent` | `ValueComponent` | bool | Whether to visualize the fire weapon arc |
| `AirCombatVisualizeLockWeaponArc` | `Xenonauts.Strategy.Components.AirCombatVisualizeLockWeaponArcComponent` | `ValueComponent` | bool | Whether to visualize the lock weapon arc |
| `AirCombatWeaponLockCountdown` | `Xenonauts.Strategy.Components.AirCombatWeaponLockCountdownComponent` | `ValueComponent` | float | Current weapon lock countdown timer |
| `AirCombatWeaponLockTime` | `Xenonauts.Strategy.Components.AirCombatWeaponLockTimeComponent` | `ValueComponent` | float | Total time to acquire weapon lock |
| `AircraftCapacity` | `Xenonauts.Strategy.Components.AircraftCapacityComponent` | `ValueComponent` | int | Maximum aircraft capacity at this base |
| `AircraftEquipmentID` | `Xenonauts.Strategy.Components.AircraftEquipmentIdentifierComponent` | `DataLoadedEnum` | Enum (aircraft_equipment_identifiers) | Aircraft equipment identifier from data |
| `AircraftEquipmentMeta` | `Xenonauts.Strategy.Components.AircraftEquipmentMetaComponent` | `EnumComponent` | value | Metadata type for aircraft equipment |
| `AircraftFSM` | `Xenonauts.Strategy.Components.AircraftStateMachineComponent` | `IComponent` | Object | Stores aircraft state machine data |
| `AircraftG` | `Xenonauts.Strategy.Components.AircraftGroup` | `IComponent` | Object | Marks entity as an aircraft |
| `AircraftMeta` | `Xenonauts.Strategy.Components.AircraftMeta` | `DataLoadedEnum` | Enum (aircraft_meta) | Aircraft metadata type from data |
| `AircraftRequisition` | `Xenonauts.Strategy.Components.AircraftRequisitionComponent` | `ListComponent` | List (Reference<Template>) | List of required aircraft templates |
| `AirInterceptionSuccessChance` | `Xenonauts.Strategy.Components.AirInterceptionSuccessChance` | `ValueComponent` | float | Chance of successful air interception |
| `Alenium` | `Xenonauts.Strategy.Components.AleniumComponent` | `ValueComponent` | int | Amount of alenium resource |
| `AlienBaseGroup` | `Xenonauts.Strategy.Components.AlienBaseGroup` | `IComponent` | Object | Marks entity as an alien base |
| `AlienInvasionT` | `Xenonauts.Strategy.Components.AlienInvasionTag` | `IComponent` | Object | Marks entity as part of the alien invasion |
| `AlienThreat` | `Xenonauts.Strategy.Components.AlienThreat` | `RangeComponent` | RangedFloat | Min/value/max alien threat level |
| `Altitude` | `Xenonauts.Strategy.Components.Altitude` | `DataLoadedEnum` | Enum (altitudes) | Flight altitude from data |
| `AnomalySeverity` | `Xenonauts.Strategy.Components.AnomalySeverity` | `DataLoadedEnum` | Enum (anomaly_severities) | Anomaly severity level from data |
| `ArmorRepair` | `Xenonauts.Strategy.Components.ArmorRepairComponent` | `IComponent` | Object (amount, duration) | Stores armor repair amount and duration |
| `ArmoryBackgroundSprite` | `Xenonauts.Strategy.Components.ArmoryBackgroundSpriteComponent` | `ShallowCopyReferenceComponent` | Reference (AssetReference<Sprite>) | Reference to armory background sprite |
| `AssignedAircraftLink` | `Xenonauts.Strategy.Components.AssignedAircraftLink` | `IComponent` | Object (_values) | Links to assigned aircraft entities |
| `AssignedPersonnelLink` | `Xenonauts.Strategy.Components.Personnel.AssignedPersonnelLink` | `IComponent` | Object (_values) | Links to assigned personnel entities |
| `AssignedPersonnelOwnerLink` | `Xenonauts.Strategy.Components.Personnel.AssignedPersonnelOwnerLink` | `IComponent` | Object (_value) | Links personnel to their assignment owner |
| `AssignedStrikeTeamMemberLink` | `Xenonauts.Strategy.Components.AssignedStrikeTeamMemberLink` | `IComponent` | Object (_value) | Links to assigned strike team member |
| `AssignedStrikeTeamSlotLink` | `Xenonauts.Strategy.Components.AssignedStrikeTeamSlotLink` | `IComponent` | Object (_value) | Links to assigned strike team slot |
| `AssignmentEffects` | `Xenonauts.Strategy.Data.SlotEffects.AssignmentEffectsComponent` | `ListComponent` | List (SlotEffect) | List of effects applied on slot assignment |
| `AuthorLink` | `Xenonauts.Strategy.Components.AuthorLink` | `IComponent` | Object (_value) | Links to the authoring entity |
| `AutoAssignmentPriority` | `Xenonauts.Strategy.Components.AutoAssignmentPriorityComponent` | `ValueComponent` | float | Priority for automatic assignment ordering |
| `BiomeOddmentTable` | `Xenonauts.Strategy.Components.BiomeOddmentTableComponent` | `IComponent` | Object (value) | Stores weighted biome selection table |
| `BuildingFSM` | `Xenonauts.Strategy.Components.BuildingStateMachineComponent` | `IComponent` | Object | Stores building state machine data |
| `BuildingG` | `Xenonauts.Strategy.Components.BuildingGroup` | `IComponent` | Object | Marks entity as a building |
| `BuildingGrid` | `Xenonauts.Strategy.Components.BuildingGridComponent` | `ShallowCopyReferenceComponent` | Reference (BuildingGrid) | Reference to the base building grid |
| `BuildingGridParameters` | `Xenonauts.Strategy.Components.BuildingGridParametersComponent` | `ShallowCopyReferenceComponent` | Reference (BuildingGridParameters) | Reference to building grid parameters |
| `BuildingParcel` | `Xenonauts.Strategy.Components.BuildingParcelComponent` | `ReferenceComponent` | Reference (IReference<Template>) | Reference to the building parcel template |
| `BuildingPersonnelSlotPrerequisites` | `Xenonauts.Strategy.Components.BuildingPersonnelSlotPrerequisitesComponent` | `ListComponent` | List (IPrerequisite) | Prerequisites for building personnel slots |
| `BuildingPoints` | `Xenonauts.Strategy.Components.BuildingPoints` | `RangeComponent` | RangedFloat | Min/value/max building construction points |
| `BuildingsLink` | `Xenonauts.Strategy.Components.BuildingsLink` | `IComponent` | Object (_values) | Links to building entities at this base |
| `BuildingSprite` | `Xenonauts.Strategy.Components.BuildingSpriteComponent` | `IComponent` | Object (value) | Stores building sprite display data |
| `BuildSiteLink` | `Xenonauts.Strategy.Components.BuildSiteLink` | `IComponent` | Object (_value) | Links building to its build site |
| `BuyPrice` | `Xenonauts.Strategy.Components.BuyPriceComponent` | `ValueComponent` | float | Current buy price for this item |
| `BuyPriceMarketUpdateDelta` | `Xenonauts.Strategy.Components.BuyPriceMarketUpdateDeltaComponent` | `ValueComponent` | float | Buy price change per market update |
| `BuyPriceMax` | `Xenonauts.Strategy.Components.BuyPriceMaxComponent` | `ValueComponent` | float | Maximum buy price cap |
| `BuyPriceMin` | `Xenonauts.Strategy.Components.BuyPriceMinComponent` | `ValueComponent` | float | Minimum buy price floor |
| `BuyPriceTransactionDelta` | `Xenonauts.Strategy.Components.BuyPriceTransactionDeltaComponent` | `ValueComponent` | float | Buy price change per transaction |
| `Cash` | `Xenonauts.Strategy.Components.Cash` | `RangeComponent` | RangedFloat | Min/value/max available cash |
| `CityG` | `Xenonauts.Strategy.Components.CityGroup` | `IComponent` | Object | Marks entity as a city |
| `ClaimedItemsLink` | `Xenonauts.Strategy.Components.ClaimedItemsLink` | `IComponent` | Object (_values) | Links to claimed item entities |
| `ClockStep` | `Xenonauts.Strategy.Components.ClockStep` | `DataLoadedEnum` | Enum (steps) | Geoscape clock speed step from data |
| `CombatRating` | `Xenonauts.Strategy.Components.Ranges.CombatRating` | `RangeComponent` | RangedFloat | Min/value/max combat rating |
| `CompleteRequest` | `Xenonauts.Strategy.Components.CompleteRequestComponent` | `ValueComponent` | bool | Requests completion of a project/task |
| `ConstructingLink` | `Xenonauts.Strategy.Components.ConstructingLink` | `IComponent` | Object (_values) | Links to entities under construction |
| `ConstructionAssignmentEffects` | `Xenonauts.Strategy.Data.SlotEffects.ConstructionAssignmentEffectsComponent` | `ListComponent` | List (SlotEffect) | Effects applied during construction assignment |
| `ConstructorLink` | `Xenonauts.Strategy.Components.ConstructorLink` | `IComponent` | Object (_value) | Links to the constructor entity |
| `ContainingProjectQueue` | `Xenonauts.Strategy.Components.ContainingProjectQueueComponent` | `ShallowCopyReferenceComponent` | Reference (Entity) | Reference to the containing project queue |
| `CreatedMissionsLink` | `Xenonauts.Strategy.Components.CreatedMissionsLink` | `IComponent` | Object (_values) | Links to missions created by this entity |
| `CreationTime` | `Xenonauts.Strategy.Components.MainBase.CreationTimeComponent` | `ValueComponent` | DateTime | Stores when this base was created |
| `DateOfBirth` | `Xenonauts.Strategy.Components.DateOfBirthComponent` | `ValueComponent` | DateTime | Stores the soldier's date of birth |
| `DefaultLoadoutProfile` | `Xenonauts.Strategy.Components.DefaultLoadoutProfileComponent` | `ShallowCopyReferenceComponent` | Reference (IDefaultLoadoutProfileStrategy) | Reference to the default loadout profile strategy |
| `DestructionAudio` | `Xenonauts.Strategy.Components.DestructionAudioComponent` | `ListComponent` | List (AssetReference<AudioClip>) | Audio clips for entity destruction |
| `DestructionPrefab` | `Xenonauts.Strategy.Components.DestructionPrefabComponent` | `ShallowCopyReferenceComponent` | Reference (AssetReference<GameObject>) | Reference to destruction visual effect prefab |
| `DetectionLayer` | `Xenonauts.Strategy.Components.Radar.DetectionLayer` | `DataLoadedEnum` | Enum (detection_layers) | Radar detection layer from data |
| `DetectionS` | `Xenonauts.Strategy.Components.Radar.DetectionStrategyComponent` | `ShallowCopyReferenceComponent` | Reference (DetectionStrategy) | Reference to the radar detection strategy |
| `DetectionState` | `Xenonauts.Strategy.Components.Radar.DetectionStateComponent` | `IComponent` | Object | Stores current radar detection state |
| `DivisionType` | `Xenonauts.Strategy.Components.DivisionTypeComponent` | `EnumComponent` | value | Stores the organizational division type |
| `DoomsdayCounter` | `Xenonauts.Strategy.Components.DoomsdayCounter` | `RangeComponent` | RangedFloat | Min/value/max doomsday counter value |
| `Duration` | `Xenonauts.Strategy.Components.MainBase.DurationComponent` | `IComponent` | Object (current, target, active) | Stores current/target duration and active state |
| `EndGamePoints` | `Xenonauts.Strategy.Components.EndGamePoints` | `RangeComponent` | RangedFloat | Min/value/max end game points |
| `EngineeringPoints` | `Xenonauts.Strategy.Components.EngineeringPoints` | `RangeComponent` | RangedFloat | Min/value/max engineering points |
| `EquipmentCapacity` | `Xenonauts.Strategy.Components.EquipmentCapacity` | `RangeComponent` | RangedFloat | Min/value/max equipment storage capacity |
| `EquipmentUsage` | `Xenonauts.Strategy.Components.EquipmentUsage` | `RangeComponent` | RangedFloat | Min/value/max equipment storage used |
| `Essential` | `Xenonauts.Strategy.Components.EssentialComponent` | `ValueComponent` | bool | Whether this entity is essential (cannot remove) |
| `Expense` | `Xenonauts.Strategy.Systems.ExpenseComponent` | `ValueComponent` | float | Stores ongoing expense amount |
| `ExpenseModel` | `Xenonauts.Strategy.Components.ExpenseModelComponent` | `ShallowCopyReferenceComponent` | Reference (IExpenseModel) | Reference to the expense calculation model |
| `Flag` | `Xenonauts.Strategy.Components.FlagComponent` | `IComponent` | Object (value) | Stores a national flag image reference |
| `FlatRelationsFunding` | `Xenonauts.Strategy.Components.FlatRelationsFunding` | `RangeComponent` | RangedFloat | Min/value/max flat relations funding amount |
| `Fuel` | `Xenonauts.Strategy.Components.Fuel` | `RangeComponent` | RangedFloat | Min/value/max aircraft fuel level |
| `FuelConsumptionRate` | `Xenonauts.Strategy.Components.FuelConsumptionRateComponent` | `ValueComponent` | float | Rate of fuel consumption per time unit |
| `FuelMode` | `Xenonauts.Strategy.Components.FuelModeComponent` | `ValueComponent` | Mode | Stores fuel consumption mode |
| `FuelRefillRate` | `Xenonauts.Strategy.Components.FuelRefillRateComponent` | `ValueComponent` | float | Rate of fuel refilling at base |
| `FundingActive` | `Xenonauts.Strategy.Systems.FundingActiveComponent` | `ValueComponent` | bool | Whether funding is active for this region |
| `FundingCategory` | `Xenonauts.Strategy.Systems.FundingCategory` | `ValueComponent` | Taxonomy | Stores the funding source category |
| `FundingGroupingS` | `Xenonauts.Strategy.Systems.FundingGroupingStrategyComponent` | `ReferenceComponent` | Reference (IGroupingStrategy) | Reference to funding grouping strategy |
| `FundingReports` | `Xenonauts.Strategy.Systems.FundingReportsComponent` | `ListComponent` | List (FundingReport) | List of funding report records |
| `GameLogicSortOrder` | `Xenonauts.Strategy.Components.GameLogicSortOrder` | `DataLoadedEnum` | Enum (game_logic_sort_orders) | Game logic execution sort order from data |
| `GCMapCounter` | `Xenonauts.Strategy.Components.GCMapCounterComponent` | `IComponent` | Object (value) | Tracks ground combat map usage counts |
| `GeoBaseGroup` | `Xenonauts.Strategy.Components.GeoBaseGroup` | `IComponent` | Object | Marks entity as a geoscape base |
| `GeoRegion` | `Xenonauts.Strategy.Components.GeoRegionComponent` | `EnumComponent` | Enum | Stores the geographic region |
| `GeoRegionG` | `Xenonauts.Strategy.Components.GeoRegionGroup` | `IComponent` | Object | Marks entity as a geographic region |
| `GeoscapeCameraTag` | `Xenonauts.Strategy.Components.GeoscapeCameraTag` | `IComponent` | Object | Marks entity as the geoscape camera |
| `GeoscapeClockSteps` | `Xenonauts.Strategy.Components.MainBase.GeoscapeClockStepsComponent` | `IComponent` | Object (value) | Stores geoscape clock speed step definitions |
| `GeoscapeClockT` | `Xenonauts.Strategy.Components.MainBase.GeoscapeClockTag` | `IComponent` | Object | Marks entity as the geoscape clock |
| `GeoscapeDateTime` | `Xenonauts.Strategy.Components.MainBase.GeoscapeDateTimeComponent` | `ValueComponent` | DateTime | Stores the current geoscape date and time |
| `GeoscapeIconID` | `Xenonauts.Strategy.Components.Assets.GeoscapeIconIdentifier` | `DataLoadedEnum` | Enum (geoscape_icon_identifiers) | Geoscape icon identifier from data |
| `GeoscapeInteractFSM` | `Xenonauts.Strategy.Components.GeoscapeInteractStateMachineComponent` | `IComponent` | Object | Stores geoscape interaction state machine |
| `GeoscapePositionAnchor` | `Xenonauts.Strategy.Components.GeoscapePositionAnchor` | `ShallowCopyReferenceComponent` | Reference (ScreenTrackWorldCoordinatesBehaviour) | Reference to geoscape position tracking |
| `GeoscapeScheduler` | `Xenonauts.Strategy.Components.MainBase.GeoscapeSchedulerComponent` | `IComponent` | Object (value) | Stores the geoscape event scheduler |
| `GeoscapeScheduleTarget` | `Xenonauts.Strategy.Components.MainBase.GeoscapeScheduleTargetComponent` | `IComponent` | Object (Target, Key, ScheduledTask) | Stores a scheduled geoscape event target |
| `GeoscapeZoom` | `Xenonauts.Strategy.Events.GeoscapeZoom` | `DataLoadedEnum` | Enum (geoscape_zoom) | Geoscape zoom level from data |
| `GeoscapeZoomLevel` | `Xenonauts.Strategy.Events.GeoscapeZoomLevelComponent` | `ValueComponent` | GeoscapeZoomLevel | Stores the current geoscape zoom level |
| `HangaredAircraftLink` | `Xenonauts.Strategy.Components.HangaredAircraftLink` | `IComponent` | Object (_values) | Links to aircraft in this hangar |
| `HangarLink` | `Xenonauts.Strategy.Components.HangarLink` | `IComponent` | Object (_value) | Links aircraft to its hangar |
| `HardpointType` | `Xenonauts.Strategy.Components.HardpointType` | `DataLoadedEnum` | Enum (hardpoint_type) | Aircraft hardpoint type from data |
| `HiringPoolG` | `Xenonauts.Strategy.Components.HiringPoolGroup` | `IComponent` | Object | Marks entity as a hiring pool |
| `HitPointRegenerate` | `Xenonauts.Strategy.Components.HitPointRegenerateComponent` | `ValueComponent` | float | Hit point regeneration rate |
| `HitPointsHealingRate` | `Xenonauts.Strategy.Components.HitPointsHealingRateComponent` | `RangeComponent` | RangedFloat | Min/value/max hit points healing rate |
| `HomeBaseLink` | `Xenonauts.Strategy.Components.HomeBaseLink` | `IComponent` | Object (_value) | Links entity to its home base |
| `HumanActorAssignmentFSM` | `Xenonauts.Strategy.Components.HumanActorAssignmentStateMachineComponent` | `IComponent` | Object | Stores human actor assignment state machine |
| `IgnoreForPortraitManagement` | `Xenonauts.Strategy.Components.IgnoreForPortraitManagementComponent` | `IComponent` | Object | Excludes entity from portrait management |
| `IncomeModel` | `Xenonauts.Strategy.Components.IncomeModelComponent` | `ShallowCopyReferenceComponent` | Reference (IIncomeModel) | Reference to the income calculation model |
| `InfiltrationDurationPenalty` | `Xenonauts.Strategy.Components.InfiltrationDurationPenalty` | `RangeComponent` | RangedFloat | Min/value/max infiltration duration penalty |
| `InfiltrationSuccessPenalty` | `Xenonauts.Strategy.Components.InfiltrationSuccessPenalty` | `RangeComponent` | RangedFloat | Min/value/max infiltration success penalty |
| `InitialPosition` | `Xenonauts.Strategy.Components.InitialPositionComponent` | `ValueComponent` | Vector3 | Stores the initial world position |
| `InitialRotation` | `Xenonauts.Strategy.Components.InitialRotationComponent` | `ValueComponent` | Quaternion | Stores the initial rotation |
| `InventorySlotAddPrerequisites` | `Xenonauts.Strategy.Components.InventorySlotAddPrerequisitesComponent` | `ListComponent` | List (IPrerequisite) | Prerequisites for adding items to slot |
| `InventorySlotRemovePrerequisites` | `Xenonauts.Strategy.Components.InventorySlotRemovePrerequisitesComponent` | `ListComponent` | List (IPrerequisite) | Prerequisites for removing items from slot |
| `ItemClaimerLink` | `Xenonauts.Strategy.Components.ItemClaimerLink` | `IComponent` | Object (_value) | Links item to the entity that claimed it |
| `ItemRequisition` | `Xenonauts.Strategy.Components.ItemRequisitionComponent` | `ListComponent` | List (Reference<Template>) | List of required item templates |
| `ItemsRecoveredEffects` | `Xenonauts.Strategy.Components.ItemsRecoveredEffectsComponent` | `ListComponent` | List (IEntityEffect) | Effects applied when items are recovered |
| `KnownAlienCrew` | `Xenonauts.Strategy.Components.KnownAlienCrewComponent` | `ListComponent` | List (TTuple<Species, Rank>) | List of known alien crew species and ranks |
| `MainPlayerTag` | `Xenonauts.Strategy.Components.MainPlayerTag` | `IComponent` | Object | Marks entity as the main player |
| `MainShopT` | `Xenonauts.Strategy.Components.MainShopTag` | `IComponent` | Object | Marks entity as the main shop |
| `MarketBuyPrice` | `Xenonauts.Strategy.Components.MarketBuyPriceComponent` | `IComponent` | Object (value) | Stores current market buy price data |
| `MarketG` | `Xenonauts.Strategy.Components.MarketGroup` | `IComponent` | Object | Marks entity as a market |
| `MarketSellPrice` | `Xenonauts.Strategy.Components.MarketSellPriceComponent` | `IComponent` | Object (value) | Stores current market sell price data |
| `Mask` | `Xenonauts.Strategy.Components.MaskComponent` | `ShallowCopyReferenceComponent` | Reference (AssetReference<Sprite>) | Reference to a UI mask sprite |
| `MechanicalActorAssignmentFSM` | `Xenonauts.Strategy.Components.MechanicalActorAssignmentStateMachineComponent` | `IComponent` | Object | Stores mechanical actor assignment state machine |
| `Mission` | `Xenonauts.Strategy.Components.MissionComponent` | `ShallowCopyReferenceComponent` | Reference (IMission) | Reference to the mission definition |
| `MissionCombatantsLink` | `Xenonauts.Strategy.Components.MissionCombatantsLink` | `IComponent` | Object (_values) | Links to combatants assigned to this mission |
| `MissionContext` | `Xenonauts.Strategy.Components.MissionContextComponent` | `ListComponent` | List (IReference<Template>) | List of template references for mission context |
| `MissionControllerLink` | `Xenonauts.Strategy.Components.MissionControllerLink` | `IComponent` | Object (_value) | Links mission to its controller entity |
| `MissionCreatorLink` | `Xenonauts.Strategy.Components.MissionCreatorLink` | `IComponent` | Object (_value) | Links mission to the entity that created it |
| `MissionDebugger` | `Xenonauts.Strategy.Systems.General.MissionDebugger` | `ShallowCopyReferenceComponent` | Reference (GameObject) | Reference to the mission debug view object |
| `MissionDefinitionReference` | `Xenonauts.Strategy.Components.Missions.MissionDefinitionReferenceComponent` | `ReferenceComponent` | Reference (IReference<MissionDefinition>) | Reference to a mission definition asset |
| `MissionParticipantsLink` | `Xenonauts.Strategy.Components.MissionParticipantsLink` | `IComponent` | Object (_values) | Links to mission participant entities |
| `MissionResult` | `Xenonauts.Strategy.Data.MissionResultComponent` | `ShallowCopyReferenceComponent` | Reference (IMissionResult) | Reference to the mission result data |
| `MissionSpawnCategory` | `Xenonauts.Strategy.Components.MissionSpawnCategory` | `DataLoadedEnum` | Enum (mission_spawn_categories) | Mission spawn category from data |
| `MissionSpawnCategoryBookkeeping` | `Xenonauts.Strategy.Components.MissionSpawnCategoryBookkeepingComponent` | `IComponent` | Object (value) | Tracks mission spawn category usage |
| `Nationality` | `Xenonauts.Strategy.Components.NationalityComponent` | `DataLoadedEnum` | Enum (nationality) | Nationality from data |
| `NavigationControl` | `Xenonauts.Strategy.Components.NavigationControlComponent` | `IComponent` | Object (controlVelocity, controlRotation, controlSpeed) | Stores navigation control parameters |
| `NextMissionLink` | `Xenonauts.Strategy.Components.NextMissionLink` | `IComponent` | Object (_value) | Links to the next mission in a chain |
| `NotificationGroup` | `Xenonauts.Strategy.Components.NotificationGroup` | `IComponent` | Object | Marks entity as a notification |
| `NotificationID` | `Xenonauts.Strategy.Components.NotificationID` | `DataLoadedEnum` | Enum (notifications) | Notification type identifier from data |
| `NotificationLink` | `Xenonauts.Strategy.Components.NotificationLink` | `IComponent` | Object (_values) | Links to notification entities |
| `NotificationStateMachine` | `Xenonauts.Strategy.Components.NotificationStateMachineComponent` | `IComponent` | Object | Stores notification state machine data |
| `OnGeoscapeGroup` | `Xenonauts.Strategy.Components.OnGeoscapeGroup` | `IComponent` | Object | Marks entity as visible on the geoscape |
| `Orientation` | `Xenonauts.Strategy.Components.OrientationComponent` | `ValueComponent` | Orientation | Stores the item orientation (rotation on grid) |
| `PaperDollPivot` | `Xenonauts.Strategy.Components.PaperDollPivotComponent` | `ValueComponent` | Vector2 | Stores the paper doll pivot point |
| `ParticipatingMissionLink` | `Xenonauts.Strategy.Components.ParticipatingMissionLink` | `IComponent` | Object (_value) | Links entity to the mission it is in |
| `PersonnelCapacity` | `Xenonauts.Strategy.Components.PersonnelCapacity` | `RangeComponent` | RangedFloat | Min/value/max personnel capacity |
| `PersonnelSlotFSM` | `Xenonauts.Strategy.Components.PersonnelSlotStateMachineComponent` | `IComponent` | Object | Stores personnel slot state machine data |
| `PersonnelSlotsLink` | `Xenonauts.Strategy.Components.PersonnelSlotsLink` | `IComponent` | Object (_values) | Links to personnel slot entities |
| `PortraitAndPaperdollLayers` | `Xenonauts.Strategy.Components.PortraitAndPaperdollLayersComponent` | `IComponent` | Object (Portrait, Paperdoll) | Stores portrait and paperdoll layer data |
| `PortraitBookkeeping` | `Xenonauts.Strategy.Components.PortraitBookkeepingComponent` | `IComponent` | Object (value) | Tracks portrait generation bookkeeping |
| `PortraitCode` | `Xenonauts.Strategy.Components.PortraitCodeComponent` | `IComponent` | Object (value) | Stores the encoded portrait generation code |
| `PortraitLayers` | `Xenonauts.Strategy.Components.PortraitLayersComponent` | `ListComponent` | List (AssetReference<Sprite>) | List of sprite layers composing a portrait |
| `PostDeSerializationTasks` | `Xenonauts.Strategy.Systems.PostDeSerializationTasksComponent` | `ListComponent` | List (ADelayedTask) | List of tasks to run after deserialization |
| `PowerGeneration` | `Xenonauts.Strategy.Components.PowerGeneration` | `RangeComponent` | RangedFloat | Min/value/max power generation |
| `PowerSlotFSM` | `Xenonauts.Strategy.Components.PowerSlotStateMachineComponent` | `IComponent` | Object | Stores power slot state machine data |
| `PowerSlotOwnerLink` | `Xenonauts.Strategy.Components.PowerSlotOwnerLink` | `IComponent` | Object (_value) | Links power slot to its owner |
| `PowerSlotsLink` | `Xenonauts.Strategy.Components.PowerSlotsLink` | `IComponent` | Object (_values) | Links to power slot entities |
| `PowerUsage` | `Xenonauts.Strategy.Components.PowerUsage` | `RangeComponent` | RangedFloat | Min/value/max power usage |
| `PreferredRating` | `Xenonauts.Strategy.Components.PreferredRatingComponent` | `ShallowCopyReferenceComponent` | Reference (Type) | Reference to preferred rating type |
| `PrerequisiteIgnoredEntities` | `Xenonauts.Strategy.Components.PrerequisiteIgnoredEntitiesComponent` | `ListComponent` | List (Entity) | List of entities ignored by prerequisites |
| `Prerequisites` | `Xenonauts.Strategy.Components.PrerequisitesComponent` | `ListComponent` | List (IPrerequisite) | List of prerequisites for this entity |
| `PreviousHand` | `Xenonauts.Strategy.Components.PreviousHandComponent` | `ShallowCopyReferenceComponent` | Reference (Entity) | Reference to the previously active hand |
| `PreviousMissionLink` | `Xenonauts.Strategy.Components.PreviousMissionLink` | `IComponent` | Object (_value) | Links to the previous mission in a chain |
| `ProgressPoints` | `Xenonauts.Strategy.Components.ProgressPoints` | `RangeComponent` | RangedFloat | Min/value/max project progress points |
| `ProjectFinishedDateTime` | `Xenonauts.Strategy.Components.ProjectFinishedDateTimeComponent` | `ListComponent` | List (DateTime) | List of project completion dates |
| `ProjectFSM` | `Xenonauts.Strategy.Components.ProjectStateMachineComponent` | `IComponent` | Object | Stores project state machine data |
| `ProjectG` | `Xenonauts.Strategy.Components.ProjectGroup` | `IComponent` | Object | Marks entity as a project |
| `ProjectileReference` | `Xenonauts.Strategy.Components.ProjectileReferenceComponent` | `ReferenceComponent` | Reference (IReference<Template>) | Reference to a projectile template |
| `ProjectLink` | `Xenonauts.Strategy.Components.ProjectLink` | `IComponent` | Object (_value) | Links to a project entity |
| `ProjectMeta` | `Xenonauts.Strategy.Components.ProjectMetaComponent` | `EnumComponent` | value | Metadata type for a project |
| `ProjectQueue` | `Xenonauts.Strategy.Components.ProjectQueueComponent` | `ListComponent` | List (Entity) | List of projects in this queue |
| `ProjectQueueCapacity` | `Xenonauts.Strategy.Components.ProjectQueueCapacityComponent` | `ValueComponent` | int | Maximum capacity of the project queue |
| `ProjectQueueFSM` | `Xenonauts.Strategy.Components.ProjectQueueStateMachineComponent` | `IComponent` | Object | Stores project queue state machine data |
| `ProjectQueueOwnerLink` | `Xenonauts.Strategy.Components.ProjectQueueOwnerLink` | `IComponent` | Object (_value) | Links project queue to its owner |
| `ProjectQueuesLink` | `Xenonauts.Strategy.Components.ProjectQueuesLink` | `IComponent` | Object (_values) | Links to project queue entities |
| `ProjectTaskGroup` | `Xenonauts.Strategy.Components.ProjectTaskGroup` | `IComponent` | Object | Marks entity as a project task |
| `ProjectTasksLink` | `Xenonauts.Strategy.Components.ProjectTasksLink` | `IComponent` | Object (_values) | Links to project task entities |
| `ProjectType` | `Xenonauts.Strategy.Components.ProjectType` | `DataLoadedEnum` | Enum (project_types) | Project type from data (research, engineering) |
| `Quantity` | `Xenonauts.Strategy.Components.Quantity` | `RangeComponent` | RangedFloat | Min/value/max item quantity |
| `RadarLevel` | `Xenonauts.Strategy.Components.RadarLevel` | `RangeComponent` | RangedFloat | Min/value/max radar level |
| `RadarQuantum` | `Xenonauts.Strategy.Components.RadarQuantumComponent` | `ValueComponent` | bool | Whether quantum radar is enabled |
| `RadarRadius` | `Xenonauts.Strategy.Components.RadarRadiusComponent` | `ValueComponent` | Data | Stores radar detection radius data |
| `RationConsumption` | `Xenonauts.Strategy.Components.Rations.RationConsumptionComponent` | `ValueComponent` | float | Rate of ration consumption |
| `Rearmament` | `Xenonauts.Strategy.Components.RearmamentComponent` | `ValueComponent` | bool | Whether rearmament is in progress |
| `ReArmor` | `Xenonauts.Strategy.Components.ReArmorComponent` | `ValueComponent` | bool | Whether re-armoring is in progress |
| `Regiment` | `Xenonauts.Strategy.Components.RegimentComponent` | `IComponent` | Object (value) | Stores regiment affiliation data |
| `RegionalInfiltration` | `Xenonauts.Strategy.Components.RegionalInfiltration` | `RangeComponent` | RangedFloat | Min/value/max regional infiltration level |
| `RegionalRelations` | `Xenonauts.Strategy.Components.RegionalRelations` | `RangeComponent` | RangedFloat | Min/value/max regional relations level |
| `RegionalRelationsModifierGlobalVarRef` | `Xenonauts.Strategy.Systems.RegionalRelationsModifierGlobalVarRefComponent` | `ReferenceComponent` | Reference (IReference<Template>) | Reference to a relations modifier global variable |
| `RegionalSupportersLink` | `Xenonauts.Strategy.Components.Supporters.RegionalSupportersLink` | `IComponent` | Object (_values) | Links to regional supporter entities |
| `RelationshipStatus` | `Xenonauts.Strategy.Components.RelationshipStatusComponent` | `EnumComponent` | Enum | Stores current relationship status |
| `RenderableLogicTag` | `Xenonauts.Strategy.RenderableLogicTag` | `DataLoadedEnum` | Enum (renderable_logic_tags) | Renderable logic tag from data |
| `Repairable` | `Xenonauts.Strategy.Components.RepairableComponent` | `ValueComponent` | bool | Whether this entity can be repaired |
| `Replaceable` | `Xenonauts.Strategy.Components.ReplaceableComponent` | `ValueComponent` | bool | Whether this entity can be replaced |
| `ResearchPoints` | `Xenonauts.Strategy.Components.ResearchPoints` | `RangeComponent` | RangedFloat | Min/value/max research points |
| `ResourceOwnerLink` | `Xenonauts.Strategy.Components.ResourceOwnerLink` | `IComponent` | Object (_value) | Links resource to its owner entity |
| `ResourcesLink` | `Xenonauts.Strategy.Components.ResourcesLink` | `IComponent` | Object (_values) | Links to resource entities |
| `RulesOfEngagement` | `Xenonauts.Strategy.Components.RulesOfEngagementComponent` | `EnumComponent` | value | Stores rules of engagement setting |
| `RushReplaceCost` | `Xenonauts.Strategy.Components.RushReplaceCostComponent` | `ValueComponent` | float | Cost to rush-replace this entity |
| `SAbilityDefinitions` | `Xenonauts.Strategy.Abilities.StrategyAbilityDefinitionsComponent` | `ListComponent` | List (StrategyAbilityDefinition) | List of strategy layer ability definitions |
| `ScientificRating` | `Xenonauts.Strategy.Components.Ranges.ScientificRating` | `RangeComponent` | RangedFloat | Min/value/max scientific rating |
| `ScopedGuidDefinitions` | `Xenonauts.Strategy.Data.ScopedGuidDefinitionsComponent` | `IComponent` | Object (value) | Stores scoped GUID definitions |
| `ScopedGuids` | `Xenonauts.Strategy.Data.ScopedGuidsComponent` | `IComponent` | Object (value) | Stores resolved scoped GUID values |
| `SellPrice` | `Xenonauts.Strategy.Components.SellPriceComponent` | `ValueComponent` | float | Current sell price for this item |
| `SellPriceMarketUpdateDelta` | `Xenonauts.Strategy.Components.SellPriceMarketUpdateDeltaComponent` | `ValueComponent` | float | Sell price change per market update |
| `SellPriceMax` | `Xenonauts.Strategy.Components.SellPriceMaxComponent` | `ValueComponent` | float | Maximum sell price cap |
| `SellPriceMin` | `Xenonauts.Strategy.Components.SellPriceMinComponent` | `ValueComponent` | float | Minimum sell price floor |
| `SellPriceTransactionDelta` | `Xenonauts.Strategy.Components.SellPriceTransactionDeltaComponent` | `ValueComponent` | float | Sell price change per transaction |
| `ShopG` | `Xenonauts.Strategy.Components.ShopGroup` | `IComponent` | Object | Marks entity as a shop |
| `SignpostG` | `Xenonauts.Strategy.Components.SignpostGroup` | `IComponent` | Object | Marks entity as a signpost |
| `SimulateMission` | `Xenonauts.Strategy.Components.SimulateMissionComponent` | `ValueComponent` | bool | Whether to auto-simulate this mission |
| `SItemMeta` | `Xenonauts.Strategy.Components.StrategyItemMetaComponent` | `EnumComponent` | value | Metadata type for a strategy item |
| `SortCategoryG` | `Xenonauts.Strategy.Components.SortCategoryGroup` | `IComponent` | Object | Marks entity as a sort category |
| `SquadronLink` | `Xenonauts.Strategy.Components.SquadronLink` | `IComponent` | Object (_value) | Links aircraft to its squadron |
| `SquadronMembersLink` | `Xenonauts.Strategy.Components.SquadronMembersLink` | `IComponent` | Object (_values) | Links squadron to its member aircraft |
| `StaffMemberLink` | `Xenonauts.Strategy.Components.StaffMemberLink` | `IComponent` | Object (_value) | Links to the assigned staff member |
| `StrategyState` | `Xenonauts.Strategy.Components.StrategyStateComponent` | `IComponent` | Object (state) | Stores the strategy layer state |
| `StrategyUIState` | `Xenonauts.Strategy.Components.StrategyUIStateComponent` | `IComponent` | Object (state) | Stores the strategy UI state |
| `StressHealingRate` | `Xenonauts.Strategy.Components.StressHealingRateComponent` | `RangeComponent` | RangedFloat | Min/value/max stress healing rate |
| `StrikeTeamHotKey` | `Xenonauts.Strategy.Components.StrikeTeamHotKeyComponent` | `ValueComponent` | int | Stores the strike team hotkey binding |
| `StrikeTeamPrerequisites` | `Xenonauts.Strategy.Components.StrikeTeamPrerequisitesComponent` | `ListComponent` | List (IPrerequisite) | Prerequisites for a strike team |
| `StrikeTeamUIPrototype` | `Xenonauts.Strategy.Components.StrikeTeamUIPrototypeComponent` | `ShallowCopyReferenceComponent` | Reference (AssetReference<UIElementAsset>) | Reference to the strike team UI prototype |
| `SupporterFSM` | `Xenonauts.Strategy.Components.Supporters.SupporterStateMachineComponent` | `IComponent` | Object | Stores supporter state machine data |
| `SupporterMeta` | `Xenonauts.Strategy.Components.Supporters.SupporterMetaComponent` | `EnumComponent` | value | Metadata type for a supporter |
| `SupporterRegionLink` | `Xenonauts.Strategy.Components.Supporters.SupporterRegionLink` | `IComponent` | Object (_value) | Links supporter to its region |
| `SupporterState` | `Xenonauts.Strategy.Components.Supporters.SupporterState` | `DataLoadedEnum` | Enum (supporter_states) | Supporter state from data |
| `SupporterTrigger` | `Xenonauts.Strategy.Components.Supporters.SupporterTrigger` | `DataLoadedEnum` | Enum (supporter_triggers) | Supporter trigger type from data |
| `SupporterType` | `Xenonauts.Strategy.Components.Supporters.SupporterType` | `DataLoadedEnum` | Enum (supporter_types) | Supporter type from data |
| `SurvivalChance` | `Xenonauts.Strategy.Components.SurvivalChanceComponent` | `RangeComponent` | RangedFloat | Min/value/max survival chance |
| `TargetingActivityLink` | `Xenonauts.Strategy.Components.TargetingActivityLink` | `IComponent` | Object (_value) | Links to the targeting activity entity |
| `TechnicalRating` | `Xenonauts.Strategy.Components.Ranges.TechnicalRating` | `RangeComponent` | RangedFloat | Min/value/max technical rating |
| `Timeline` | `Xenonauts.Strategy.Components.TimelineComponent` | `ListComponent` | List (IEntityEffect) | List of scheduled timeline effects |
| `TimelineCounter` | `Xenonauts.Strategy.Components.TimelineCounterComponent` | `IComponent` | Object (value) | Stores timeline counter value |
| `TimelineCounterIdentifier` | `Xenonauts.Strategy.Components.TimelineCounterIdentifier` | `DataLoadedEnum` | Enum (timeline_counter_identifiers) | Timeline counter identifier from data |
| `TimelineMeta` | `Xenonauts.Strategy.Components.TimelineMetaComponent` | `EnumComponent` | value | Metadata type for a timeline entry |
| `TrainingCapacity` | `Xenonauts.Strategy.Components.TrainingCapacity` | `RangeComponent` | RangedFloat | Min/value/max training capacity |
| `TrainingPointProduction` | `Xenonauts.Strategy.Components.TrainingPointProduction` | `RangeComponent` | RangedFloat | Min/value/max training point production |
| `TrainingProgram` | `Xenonauts.Strategy.Components.TrainingProgramComponent` | `EnumComponent` | value | Stores the active training program type |
| `UFOBehaviourFSM` | `Xenonauts.Strategy.Components.UFOBehaviourStateMachineComponent` | `IComponent` | Object | Stores UFO behaviour state machine data |
| `UFOBehaviourState` | `Xenonauts.Strategy.Components.UFOBehaviourState` | `DataLoadedEnum` | Enum (ufo_behaviour_states) | UFO behaviour state from data |
| `UFOMissionType` | `Xenonauts.Strategy.Components.UFOMissionType` | `DataLoadedEnum` | Enum (ufo_mission_types) | UFO mission type from data |
| `UIStateSortOrder` | `Xenonauts.Strategy.Components.UIStateSortOrder` | `DataLoadedEnum` | Enum (ui_state_sort_orders) | UI state sort order from data |
| `UsedCallsigns` | `Xenonauts.Strategy.Components.UsedCallsignsComponent` | `ListComponent` | List (string) | List of callsigns already in use |
| `VariableRelationsFunding` | `Xenonauts.Strategy.Components.VariableRelationsFunding` | `RangeComponent` | RangedFloat | Min/value/max variable relations funding |
| `WaypointGroup` | `Xenonauts.Strategy.Components.WaypointGroup` | `IComponent` | Object | Marks entity as a waypoint |
| `WeaponRearm` | `Xenonauts.Strategy.Components.WeaponRearmComponent` | `IComponent` | Object (amount, duration) | Stores weapon rearm amount and duration |
| `WorkSiteLink` | `Xenonauts.Strategy.Components.WorkSiteLink` | `IComponent` | Object (_value) | Links worker to their work site |
| `WorkSlotLink` | `Xenonauts.Strategy.Components.WorkSlotLink` | `IComponent` | Object (_value) | Links worker to their work slot |
| `XenonautAircraftType` | `Xenonauts.Strategy.Components.XenonautAircraftType` | `DataLoadedEnum` | Enum (xenonaut_aircraft_types) | Xenonaut aircraft type from data |

## Tests Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `TestStateMachine` | `Xenonauts.Tests.Serialization.TestStateMachineComponent` | `IComponent` | Object | Test state machine for serialization tests |

## UI Components

| Key (`$t`) | Full Type | Base Class | Data Type | Description |
|-------------|-----------|------------|-----------|-------------|
| `BugReporterUIState` | `Xenonauts.UI.BugReporterUIStateComponent` | `IComponent` | Object (state) | Stores the bug reporter UI state |
| `GroundCombatUiState` | `Xenonauts.UI.GroundCombatUiStateComponent` | `IComponent` | Object (state) | Stores the ground combat UI state |
