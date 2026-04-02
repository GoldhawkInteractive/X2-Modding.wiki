# GameAPI Reference

This reference documents the public methods marked with the `[GameAPI]` attribute in the Xenonauts 2 codebase. These methods form the official extension points available to modders for interacting with game systems.

**Total:** ~656 methods across ~100 files.

**How this was generated:** Automated grep of `[GameAPI]` across `Assets/Code/`. For the most up-to-date list, run:
```
grep -rn "\[GameAPI\]" Assets/Code/ --include="*.cs"
```

---

## Table of Contents

- [Common Systems](#common-systems)
  - [InventorySystem](#inventorysystem)
  - [InventorySlotsLink (Extensions)](#inventoryslotslink-extensions)
  - [SaveGameSystem](#savegamesystem)
  - [GlobalVariableSystem](#globalvariablesystem)
  - [AchievementSystem](#achievementsystem)
  - [ObjectiveSystem (Extensions)](#objectivesystem-extensions)
  - [XenopediaSystem](#xenopediasystem)
  - [Other Common Systems](#other-common-systems)
- [Strategy Systems](#strategy-systems)
  - [BuildingsManagementSystem](#buildingsmanagementsystem)
  - [GeoBaseSystem](#geobasesystem)
  - [ResearchSystem](#researchsystem)
  - [EngineeringSystem](#engineeringsystem)
  - [TradingSystem](#tradingsystem)
  - [PersonnelManagementSystem](#personnelmanagementsystem)
  - [ActorAssignmentSystem](#actorassignmentsystem)
  - [StrikeTeamSystem](#striketeamsystem)
  - [XenonautAircraftSystem](#xenonautaircraftsystem)
  - [LoadoutProfileSystem](#loadoutprofilesystem)
  - [Other Strategy Systems](#other-strategy-systems)
- [Ground Combat Systems](#ground-combat-systems)
  - [GroundCombatEntityExtensions](#groundcombatentityextensions)
  - [SightSystem](#sightsystem)
  - [Other Ground Combat Systems](#other-ground-combat-systems)
- [Air Combat Systems](#air-combat-systems)
  - [ACAbilitySystem](#acabilitysystem)
  - [ACGameAPI (Extensions)](#acgameapi-extensions)
  - [Other Air Combat Systems](#other-air-combat-systems)

---

## Common Systems

### InventorySystem

**Namespace:** `Xenonauts.Common.Systems`
**File:** `Assets/Code/Screens/Common/Systems/InventorySystem.cs`

The core inventory management system used by both Strategy and Ground Combat screens. Provides methods for adding, removing, and swapping items in inventory slots.

| Method | Parameters | Returns | Description |
|--------|-----------|---------|-------------|
| `DeleteInventory` | `Entity inventory, bool recursive, bool deleteSelf, bool deleteSlots, bool deleteItems` | `void` | Recursively deletes an inventory and its contents |
| `DeleteInventorySlot` | `Entity inventorySlot, bool recursive, bool deleteSelf, bool deleteItems` | `void` | Deletes an inventory slot and optionally its contents |
| `TryFitInInventory` | `Entity inventory, Entity theirSlotable, IEnumerable<IInventorySlotType> targets, IEnumerable<IInventorySlotType> allowSwapping, IP parameters` | `Result` | Attempts to fit an item into any valid slot in an inventory |
| `CanAddOrSwap` | `Entity ourSlot, Optional<Entity> ourSlotable, Entity theirSlot, Entity theirSlotable, IP parameters, bool allowSwap, Optional<PositionData> positionData, Prerequisite.Types variant, bool explainResult` | `AddOrSwapResult` | Checks whether an item can be added or swapped into a slot |
| `TryAddOrSwap` | `Entity ourSlot, Optional<Entity> ourSlotable, Entity theirSlot, Entity theirSlotable, bool allowSwap, IP parameters, Optional<PositionData> positionData, Prerequisite.Types variant, bool explainResult` | `Result` | Attempts to add or swap an item into a slot |
| `CanRemoveFromSlot` | `Entity slot, Entity slotable, IP parameters, bool isSwap, List<Entity> ignoredEntities, Prerequisite.Types variant, bool explainResult` | `Result` | Checks whether an item can be removed from a slot |
| `RemoveFromSlot` | `Entity slot, Entity slotable, IP parameters` | `Optional<PositionData>` | Removes an item from a slot |
| `CanAddToSlot` | `Entity slot, Entity slotable, IP parameters, List<Entity> ignoredEntities, Prerequisite.Types variant, bool explainResult` | `Result` | Checks whether an item can be added to a slot |
| `AddToSlot` | `Entity slot, Entity slotable, IP parameters, Optional<PositionData> positionData` | `void` | Adds an item to a slot (abstract) |
| `CanSwapSlots` | `Entity ourSlot, Entity ourSlotable, Entity theirSlot, Entity theirSlotable, IP parameters, Prerequisite.Types variant, bool explainResult` | `Result` | Checks whether two items can be swapped between slots |
| `SwapSlots` | `Entity ourSlot, Entity ourSlotable, Entity theirSlot, Entity theirSlotable, IP parameters` | `void` | Swaps two items between slots (abstract) |
| `GetLocalizedMessageFromResult` | `Result result` | `Optional<string>` | Translates an inventory operation result to a localized message |
| `GetItemsOrPreviewedItemRequestsFromSlot` | `Entity slot, bool allowPendingItemRequests` | `IEnumerable<Entity>` | Gets items or previewed item requests from a slot |
| `ItemOrPreviewedItemRequestsFilter` | `Entity slotable, bool allowPendingItemRequests` | `bool` | Filters slotables by item or previewed item request criteria |
| `GetItemArchetype` | _(none)_ | `Archetype` | Returns the item archetype (abstract) |
| `ApplyInventoryTemplateToInventory` | `Entity inventory, Template inventoryTemplate, Optional<IItemRequestStrategy> strategy, IP parameters` | `void` | Applies an inventory template to an inventory |
| `ApplyDefaultInventoryRules` | `Entity targetInventory, IItemRequestStrategy strategy, IP parameters` | `void` | Applies default inventory rules (virtual) |
| `InstantiateInventoryOfSlotable` | `Entity slotable` | `void` | Instantiates the inventory of a slotable item |
| `SumRangeInInventory<T>` | `Entity inventory, Optional<Entity> requisition, List<Entity> ignoredEntities` | `float` | Sums a range component value across all items in an inventory |
| `SumRangeInInventory` | `Entity inventory, Type rangeType, Optional<Entity> requisition, List<Entity> ignoredEntities` | `float` | Sums a range component value by type across all items |

---

### InventorySlotsLink (Extensions)

**Namespace:** `Xenonauts.Common.Components.Item`
**File:** `Assets/Code/Screens/Common/Components/Item/InventorySlotsLink.cs`

Extension methods for navigating inventory slot hierarchies.

| Method | Parameters | Returns | Description |
|--------|-----------|---------|-------------|
| `HasInventorySlot` | `this Entity inventory, IInventorySlotType slotType` | `bool` | Checks if an inventory has a specific slot type |
| `GetSlot` | `this Entity inventory, IInventorySlotType slotType` | `Optional<Entity>` | Gets a specific slot by type from an inventory |
| `GetSlots` | `this Entity inventory, IInventorySlotType slotType` | `IEnumerable<Entity>` | Gets all slots of a specific type |
| `GetInventoryOfSlot` | `this Entity inventory, IInventorySlotType slotType` | `IEnumerable<Entity>` | Gets the contents of a specific slot type |
| `GetInventorysOfSlots` | `this Entity inventory, IInventorySlotType slotType` | `IEnumerable<Entity>` | Gets inventories from all slots of a type |
| `GetItem` | `this Entity inventory, IReference<Template> itemReference, IInventorySlotType slotType` | `Optional<Entity>` | Finds a specific item by template reference |
| `GetItems` | `this Entity inventory, IReference<Template> itemReference, IInventorySlotType slotType` | `IEnumerable<Entity>` | Finds all items matching a template reference |
| `RetrieveSlotOwner` | `this Entity target` | `Optional<Entity>` | Walks up the inventory hierarchy to find the slot owner |
| `RetrieveSlotOwners` | `this Entity target` | `IEnumerable<Entity>` | Walks up the full inventory hierarchy chain |
| `IsCarriedBy` | `this Entity target, Entity inventory, int level` | `bool` | Checks if an entity is carried by a specific inventory |

---

### SaveGameSystem

**Namespace:** `Code.Screens.Common.Systems`
**File:** `Assets/Code/Screens/Common/Saving/SaveGameSystem.cs`

Handles saving and loading of game state.

| Method | Parameters | Returns | Description |
|--------|-----------|---------|-------------|
| `ProcessSaveGameRequest` | `SaveGameRequest request` | `Result` | Processes a save game request immediately |
| `GenerateIronManSaveRequest` | `Optional<WorldState> state` | `SaveGameRequest` | Generates an Iron Man save request |
| `CanAutoSave` | `SaveGameGroup group` | `bool` | Checks if auto-save is allowed (disabled in tutorials) |
| `RequestAutoSave` | `SaveGameGroup group, bool serializeWorldNow, bool processNow` | `void` | Requests an auto-save |
| `GenerateAutoSaveRequest` | `SaveGameGroup group, bool serializeWorldNow` | `SaveGameRequest` | Generates an auto-save request |
| `GetSaveGameInjectionTable` | _(none)_ | `Dictionary<string, string>` | Gets the save game metadata injection table |
| `GetSaveGameDescriptors` | _(none)_ | `IEnumerable<FileDescriptor>` | Gets all save game file descriptors |
| `GetLastQuickSaveForCurrentCampaign` | _(none)_ | `Optional<FileDescriptor>` | Gets the last quicksave for the current campaign |
| `GetSaveGameDescriptorsForCurrentCampaign` | _(none)_ | `IEnumerable<FileDescriptor>` | Gets all saves for the current campaign |
| `GetNextSaveIndexForSaveGameGroup` | `SaveGameGroup group` | `int` | Gets the next available save index |
| `LoadGame` | `FileDescriptor saveGameDescriptor, bool resetRNGSeed` | `void` | Loads a game from a save file |
| `CanLoadSaveGame` | `FileDescriptor descriptor` | `bool` | Checks if a save game can be loaded |
| `GetGeoscapeDayString` | `DateTime dateTime` | `string` | Formats a DateTime as a geoscape day string |

---

### GlobalVariableSystem

**Namespace:** `Xenonauts.Common.GlobalVariables`
**File:** `Assets/Code/Screens/Common/GlobalVariables/GlobalVariableSystem.cs`

Manages global game variables that can be read and modified by mods.

| Method | Parameters | Returns | Description |
|--------|-----------|---------|-------------|
| `All` | _(none)_ | `IEnumerable<Entity>` | Gets all global variables |
| `Get` | `IReference<Template> target` | `Entity` | Gets a global variable entity by template reference |
| `GetFloat` | `IReference<Template> target` | `float` | Gets a float value from a global variable |
| `GetBool` | `IReference<Template> target` | `bool` | Gets a bool value from a global variable |
| `GetTimeSpan` | `IReference<Template> target` | `TimeSpan` | Gets a TimeSpan value from a global variable |
| `Get<T>` | `IReference<Template> target` | `T` | Gets a typed component from a global variable |
| `Get` | `IReference<Template> target, Type componentType` | `IComponent` | Gets a component by runtime type from a global variable |

---

### AchievementSystem

**Namespace:** `Xenonauts.Common.Systems`
**File:** `Assets/Code/Screens/Common/Achievement/AchievementSystem.cs`

Manages Steam/platform achievements and achievement stats.

| Method | Parameters | Returns | Description |
|--------|-----------|---------|-------------|
| `PrintSessionData` | _(none)_ | `void` | Prints current session data to log |
| `IncSumAchievementStat` | `AssetReference<Template> achievementStat, int delta` | `void` | Increments an achievement stat by delta |
| `SetMaxAchievementStat` | `AssetReference<Template> achievementStat, int newValue` | `void` | Sets an achievement stat if new value exceeds current |
| `UnlockAchievement` | `AssetReference<Template> achievement` | `void` | Unlocks an achievement |
| `PrintAllAchievementData` | _(none)_ | `void` | Prints all achievement data to log |
| `ResetAchievementsAndAchievementStats` | _(none)_ | `void` | Resets all achievements and stats |
| `TranslateAchievementToAPIKey` | `AssetReference<Template> achievement` | `string` | Converts achievement reference to API key string |
| `TranslateAPIKeyToAchievement` | `string achievementAPIKey` | `AssetReference<Template>` | Converts API key string to achievement reference |
| `TranslateAchievementStatToAPIKey` | `AssetReference<Template> achievementStat` | `string` | Converts stat reference to API key string |
| `TranslateAPIKeyToAchievementStat` | `string statAPIKey` | `AssetReference<Template>` | Converts API key string to stat reference |

---

### ObjectiveSystem (Extensions)

**Namespace:** `Xenonauts.Common.Systems`
**File:** `Assets/Code/Screens/Common/Systems/ObjectiveSystem.cs`

Extension methods for mission objectives (primarily Ground Combat).

| Method | Parameters | Returns | Description |
|--------|-----------|---------|-------------|
| `IsEnoughResourceExtracted` | `this Objective, int resourcesRequired, bool includeDropped, bool includeDestroyed` | `bool` | Checks if enough resources have been extracted |
| `GetTotalCaptureableResources` | `this Objective` | `int` | Gets the total count of capturable resources |
| `GetResourcesCapturedNow` | `this Objective` | `int` | Gets resources currently held by objective owner |
| `GetNumResourcesCarried` | `this Entity actor` | `int` | Gets number of mission resources carried by an actor |
| `GetNumResourcesOnGround` | `this Entity actor` | `int` | Gets number of mission resources on ground near actor |
| `GetNumResources` | `this Entity actor, Optional<IEnumerable<Entity>> alsoConsiderTheseEntitiesIfDead` | `int` | Gets total resource count for an actor |
| `EntitiesOnGround` | `this Entity actor` | `IEnumerable<Entity>` | Gets all entities on the ground at the actor's address |
| `GetResourceCountAtLocations` | `this Objective, bool includeCarried, bool includeDropped, bool includeExtracted, bool includeDestroyed, bool includeAtSource` | `int` | Counts resources at different locations |
| `GetResourcesExtracted` | `this Objective` | `int` | Gets total count of extracted resources |

---

### XenopediaSystem

**Namespace:** `Xenonauts.Common.Xenopedia`
**File:** `Assets/Code/Screens/Common/Xenopedia/XenopediaSystem.cs`

Manages the in-game encyclopedia (Xenopedia).

| Method | Parameters | Returns | Description |
|--------|-----------|---------|-------------|
| `GetXenopediaEntries` | _(none)_ | `IEnumerable<Entity>` | Gets all Xenopedia entries |
| `Get` | `IReference<Template> target` | `Optional<Entity>` | Gets a Xenopedia entry by template reference |
| `GetChildren` | `IReference<Template> target` | `Optional<IEnumerable<Entity>>` | Gets child entries of a Xenopedia entry |
| `GetChildren` | `Entity entry` | `Optional<IEnumerable<Entity>>` | Gets child entries of a Xenopedia entity |
| `GetParent` | `IReference<Template> target` | `Optional<Entity>` | Gets the parent entry by template reference |
| `GetParent` | `Entity entry` | `Optional<Entity>` | Gets the parent entry of a Xenopedia entity |

---

### Other Common Systems

**DifficultyConfigSystem** (`Xenonauts.Common.Systems`) -- 3 methods for difficulty configuration.
**LocalizationSystem** (`Xenonauts.Common.Systems`) -- Methods for localization lookups.
**CampaignLogicSystem** (`Xenonauts.Common.Systems`) -- Campaign logic and state.
**InventoryModifierSystem** -- Inventory modifiers management.
**ItemRequestSystem** -- Item request processing.
**PortraitLayerManagementSystem** -- Portrait layer management.
**XenonautsAudioSystem** -- Audio playback control.
**TutorialNotificationSystem** -- Tutorial notification display.
**CombatantsHitPointsEntityExtensions** -- Hit point utility extensions.

---

## Strategy Systems

### BuildingsManagementSystem

**Namespace:** `Xenonauts.Strategy.Systems`
**File:** `Assets/Code/Screens/Strategy/Systems/Base/BuildingsManagementSystem.cs`

Manages base building construction, demolition, and building state transitions. One of the most extensive strategy APIs with 24 methods.

| Method | Parameters | Returns | Description |
|--------|-----------|---------|-------------|
| `CheckConstructing` | `Entity site, Entity building, Vector3 position, Quaternion rotation` | `Result` | Checks if a building can begin construction |
| `CanConstructBuildingSlow` | `Entity site, Entity building, Vector3 position, Quaternion rotation, bool ignoreUnlock, bool ignoreAfford` | `Result` | Full check if building can be constructed (with explanations) |
| `CanConstructBuildingFast` | `Entity site, Entity building, Vector3 position, Quaternion rotation, bool ignoreUnlock, bool ignoreAfford` | `bool` | Quick check if building can be constructed |
| `ConstructBuilding` | `Entity site, Entity building, Vector3 position, Quaternion rotation, bool playAudio` | `void` | Constructs a building at the specified position |
| `GetBuilding` | `Entity site, Vector3 position` | `Optional<Entity>` | Gets a building at a position on a site |
| `GetBuilding` | `string name` | `Entity` | Gets a building by name |
| `DemolishBuilding` | `Entity site, Entity building, bool playAudio` | `bool` | Demolishes a building |
| `CompleteBuildingAction` | `Entity building` | `void` | Completes the current building action |
| `CancelBuildingAction` | `Entity building, bool playAudio` | `void` | Cancels the current building action |
| `EnableBuilding` | `Entity building, bool playAudio` | `void` | Enables a building |
| `DisableBuilding` | `Entity building, bool playAudio` | `void` | Disables a building |
| `CalculateProgressPointsPerClockStep` | `Entity building` | `float` | Calculates progress points per clock step for a building |
| `CalculateTimeToComplete` | `Entity building` | `TimeSpan` | Calculates time to complete the current action |
| `CalculateTimeToComplete` | `Template building, BuildingState state` | `TimeSpan` | Calculates time to complete a specific state |
| `CalculateTimeToComplete` | `ProgressPoints, float progressPerClockStep` | `TimeSpan` | Calculates time from raw progress values |
| `CanUnlockStateSlow` | `Entity site, Entity building, BuildingState state` | `Result` | Checks unlock prerequisites for a building state |
| `CanAffordStateSlow` | `Entity site, Entity building, BuildingState state` | `Result` | Checks cost prerequisites for a building state |
| `CanUnlockStateFast` | `Entity site, Entity building, BuildingState state` | `bool` | Quick check for unlock prerequisites |
| `CanAffordStateFast` | `Entity site, Entity building, BuildingState state` | `bool` | Quick check for cost prerequisites |
| `GetCostFor` | `IComposable building, BuildingState state` | `Cash` | Gets the cash cost for a building state |
| `GetSpriteFor` | `IComposable building, BuildingState state, Orientation orientation` | `Optional<IReference<Sprite>>` | Gets the sprite for a building state and orientation |
| `MarkNeighboursAndSelfToRecalculateAdjacencyEffects` | `Entity building` | `void` | Marks buildings for adjacency effect recalculation |
| `TestAdjacencyEffectsIfEnabled` | `PrerequisiteEffect, Entity us, Entity them` | `bool` | Tests adjacency effects between two buildings |

---

### GeoBaseSystem

**Namespace:** `Xenonauts.Strategy.Systems`
**File:** `Assets/Code/Screens/Strategy/Systems/Base/GeoBaseSystem.cs`

Manages geoscape bases (founding, selecting, querying).

| Method | Parameters | Returns | Description |
|--------|-----------|---------|-------------|
| `SetSelectedGeoBase` | `Entity newSelectedGeoBase` | `void` | Sets the currently selected geobase |
| `GetAllGeoBases` | _(none)_ | `IEnumerable<Entity>` | Gets all geobases ordered by creation time |
| `GetAllGeoBasesFamily` | _(none)_ | `Family` | Gets the family of all geobases |
| `GetAliveGeoBases` | _(none)_ | `IEnumerable<Entity>` | Gets all alive geobases |
| `GetAliveGeoBasesFamily` | _(none)_ | `Family` | Gets the family of alive geobases |
| `GetDestroyedGeoBases` | _(none)_ | `IEnumerable<Entity>` | Gets all destroyed geobases |
| `GetDestroyedGeoBasesFamily` | _(none)_ | `Family` | Gets the family of destroyed geobases |
| `NearestGeoBase` | `Vector3 position` | `TTuple<Entity, float>` | Finds the nearest alive geobase to a world position |
| `CanBuildGeoBaseHere` | `Vector2 position, bool free` | `Result` | Checks if a geobase can be built at a position |
| `BuildGeoBase` | `string name, Vector2 position` | `Entity` | Builds a new geobase at a position |

---

### ResearchSystem

**Namespace:** `Xenonauts.Strategy.Systems`
**File:** `Assets/Code/Screens/Strategy/Systems/Base/ResearchSystem.cs`

Manages research projects and scientist allocation.

| Method | Parameters | Returns | Description |
|--------|-----------|---------|-------------|
| `CalculateCashConversion` | `Entity researchQueue` | `float` | Calculates cash conversion from unused research |
| `CalculateTotalResearchProduction` | _(none)_ | `float` | Calculates total research point production globally |
| `CalculateTotalProgressPointProduction` | `Entity researchQueue` | `float` | Calculates progress points for a research queue |
| `CalculateTotalResearchProduction` | `Entity geoBase` | `float` | Calculates research production for a specific base |
| `CalculateTimeToComplete` | `Entity projectQueue, Entity it, bool all` | `TimeSpan` | Calculates time to complete a research project |
| `GetAvailableResearchProjects` | _(none)_ | `IEnumerable<Entity>` | Gets all available research projects |
| `GetInTransitScientists` | `Entity geoBase` | `IEnumerable<Entity>` | Gets scientists in transit to a base |
| `GetInTransitScientists` | _(none)_ | `IEnumerable<Entity>` | Gets all scientists in transit |
| `GetOccupiedLaboratorySlots` | `Entity geoBase` | `IEnumerable<Entity>` | Gets occupied lab slots at a base |
| `GetOccupiedLaboratorySlots` | _(none)_ | `IEnumerable<Entity>` | Gets all occupied lab slots |
| `GetAllLaboratorySlots` | `Entity geoBase` | `IEnumerable<Entity>` | Gets all lab slots at a base |
| `GetAllLaboratorySlots` | _(none)_ | `IEnumerable<Entity>` | Gets all lab slots |

---

### EngineeringSystem

**Namespace:** `Xenonauts.Strategy.Systems`
**File:** `Assets/Code/Screens/Strategy/Systems/Base/EngineeringSystem.cs`

Manages engineering projects and engineer allocation. Mirrors ResearchSystem's structure.

| Method | Parameters | Returns | Description |
|--------|-----------|---------|-------------|
| `CalculateCashConversion` | `Entity target, Entity engineeringQueue` | `float` | Calculates cash conversion from unused engineering |
| `CalculateTotalEngineeringProduction` | `Entity target` | `float` | Calculates total engineering points at a base |
| `CalculateTotalProgressPointProduction` | `Entity target, Entity engineeringQueue` | `float` | Calculates progress points for an engineering queue |
| `CalculateTimeToComplete` | `Entity projectQueue, Entity it, bool all` | `TimeSpan` | Calculates time to complete an engineering project |
| `GetInTransitEngineers` | `Entity geoBase` | `IEnumerable<Entity>` | Gets engineers in transit to a base |
| `GetInTransitEngineers` | _(none)_ | `IEnumerable<Entity>` | Gets all engineers in transit |
| `GetOccupiedWorkshopSlots` | `Entity geoBase` | `IEnumerable<Entity>` | Gets occupied workshop slots at a base |
| `GetOccupiedWorkshopSlots` | _(none)_ | `IEnumerable<Entity>` | Gets all occupied workshop slots |
| `GetAllWorkshopSlots` | `Entity geoBase` | `IEnumerable<Entity>` | Gets all workshop slots at a base |
| `GetAllWorkshopSlots` | _(none)_ | `IEnumerable<Entity>` | Gets all workshop slots |

---

### TradingSystem

**Namespace:** `Xenonauts.Strategy.Systems`
**File:** `Assets/Code/Screens/Strategy/Systems/Base/TradingSystem.cs`

Handles buying and selling of items and equipment.

| Method | Parameters | Returns | Description |
|--------|-----------|---------|-------------|
| `GetMainShop` | _(none)_ | `Entity` | Gets the main shop entity |
| `CanBuyFast` | `Entity geoBase, Entity shop, IReference<Template> itemReference, int quantity` | `bool` | Quick check if an item can be bought |
| `CanBuySlow` | `Entity geoBase, Entity shop, IReference<Template> itemReference, int quantity` | `Result` | Full check with explanation if item can be bought |
| `Buy` | `Entity geoBase, Entity shop, IReference<Template> itemID, int quantity` | `void` | Buys an item from the shop |
| `CalculateUnitBuyPrice` | `IReference<Template> itemID, Entity shop, float quantityAlreadyBought, bool applyGlobalMultiplier` | `float` | Calculates buy price for a single unit |
| `CalculateTotalBuyPrice` | `IReference<Template> itemID, Entity shop, float quantityToBuy, bool applyGlobalMultiplier` | `float` | Calculates total buy price for multiple units |
| `CanSellFast` | `Entity geoBase, Entity shop, IReference<Template> itemID, int quantity, Entity item` | `bool` | Quick check if an item can be sold |
| `CanSellSlow` | `Entity geoBase, Entity shop, IReference<Template> itemID, int quantity, Entity item` | `Result` | Full check with explanation if item can be sold |
| `Sell` | `Entity mainPlayer, Entity inventory, IInventorySlotType slotType, Entity shop, IReference<Template> itemID, int quantity, Entity item` | `void` | Sells an item to the shop |
| `CalculateUnitSellPrice` | `IReference<Template> itemID, Entity shop, float quantityAlreadySold, bool applyGlobalMultiplier` | `float` | Calculates sell price for a single unit |
| `CalculateTotalSellPrice` | `IReference<Template> itemID, Entity shop, float quantityToSell, bool applyGlobalMultiplier` | `float` | Calculates total sell price for multiple units |

---

### PersonnelManagementSystem

**Namespace:** `Xenonauts.Strategy.Systems`
**File:** `Assets/Code/Screens/Strategy/Systems/Actors/PersonnelManagementSystem.cs`

Manages hiring, firing, and transferring of personnel.

| Method | Parameters | Returns | Description |
|--------|-----------|---------|-------------|
| `CanFire` | `IEnumerable<Entity> actors` | `Result` | Checks if multiple actors can be fired |
| `CanFire` | `Entity actor` | `Result` | Checks if a single actor can be fired |
| `CanHire` | `IEnumerable<IComposable> actors, Entity geoBase, bool ignoreCost` | `Result` | Checks if actors can be hired at a base |
| `CanHire` | `Entity hiringPool, int quantity, Entity geoBase, bool ignoreCost` | `Result` | Checks if hiring from a pool is possible |
| `Hire` | `Entity geoBase, Entity[] personnel, bool ignoreCost, bool delayed` | `void` | Hires personnel at a base |
| `CanTransfer` | `IEnumerable<Entity> actors, Entity from, Optional<Entity> to` | `Result` | Checks if actors can be transferred between bases |
| `CanTransfer` | `Entity actor, float quantity, Entity from, Optional<Entity> to` | `Result` | Checks if a single actor can be transferred |
| `Transfer` | `IEnumerable<Entity> actors, Entity geoBase` | `void` | Transfers actors to a base |
| `Transfer` | `IEnumerable<TTuple<Entity, float>> actors, Entity geoBase` | `void` | Transfers actors with quantities to a base |

---

### ActorAssignmentSystem

**Namespace:** `Xenonauts.Strategy.Components`
**File:** `Assets/Code/Screens/Strategy/Systems/ActorAssignmentSystem.cs`

Manages actor assignment states (available, working, recovering, KIA, MIA).

| Method | Parameters | Returns | Description |
|--------|-----------|---------|-------------|
| `GetActorsUserCanAssignTo` | `ActorAssignment assignment` | `IEnumerable<Entity>` | Gets actors that can be user-assigned to a state |
| `GetActorsSystemCanAssignTo` | `ActorAssignment assignment` | `IEnumerable<Entity>` | Gets actors that can be system-assigned to a state |
| `GetActorsAtBase` | `Entity geoBase` | `IEnumerable<Entity>` | Gets all actors at a specific base |
| `IsActorActive` | `Entity actor` | `bool` | Checks if actor is in an active state |
| `IsActorInActive` | `Entity actor` | `bool` | Checks if actor is inactive |
| `IsActorDeadOrMissing` | `Entity actor` | `bool` | Checks if actor is KIA or MIA |
| `IsActorAtBase` | `Entity actor` | `bool` | Checks if actor is physically at a base |
| `ReturnActorToBase` | `Entity actor` | `void` | Returns an actor to their base |
| `MakeActorAvailable` | `Entity actor` | `void` | Makes an actor available for assignment |
| `KilledInAction` | `Entity actor` | `void` | Marks an actor as killed in action |
| `MissingInAction` | `Entity actor` | `void` | Marks an actor as missing in action |
| `RecoverActor` | `Entity actor` | `void` | Puts an actor into recovery state |

---

### StrikeTeamSystem

**Namespace:** `Xenonauts.Strategy.Systems`
**File:** `Assets/Code/Screens/Strategy/Systems/StrikeTeamSystem.cs`

Manages strike teams (dropship crew assignment and deployment).

| Method | Parameters | Returns | Description |
|--------|-----------|---------|-------------|
| `GetXenonautStrikeTeams` | `Entity geoBase` | `IEnumerable<Entity>` | Gets all strike teams at a base |
| `GetDefaultStrikeTeamsForGeoBase` | `Entity targetGeoBase` | `List<Entity>` | Gets default strike teams for a base |
| `GetAvailableActorsForStrikeTeamsAtGeoBase` | `Entity targetGeoBase, List<Entity> targetStrikeTeams, bool allowUnassigned, bool excludeActorsNotAtBase` | `List<Entity>` | Gets available actors for strike teams |
| `GetDefaultTargetActorOrStrikeTeamSlot` | `Entity targetGeoBase, List<Entity> targetStrikeTeams, List<Entity> availableActors` | `Optional<Entity>` | Gets the default target slot for actor assignment |
| `GetUnlockedStrikeTeamsForActor` | `Entity actor, IEnumerable<Entity> strikeTeams` | `IEnumerable<Entity>` | Gets strike teams an actor can join |
| `AssignActorToStrikeTeamSlot` | `Entity actor, Entity strikeTeamSlot, Entity returnTarget, IInventorySlotType returnSlotType, bool populateLoadout, bool cleanupFailed` | `void` | Assigns an actor to a strike team slot |
| `CanActorBeAssignedToStrikeTeams` | `Entity it` | `bool` | Checks if an actor can be assigned to strike teams |
| `CanAssignActorToStrikeTeamSlot` | `Entity strikeTeam, Entity strikeTeamSlot, Entity actor, Prerequisite.Types variant, List<Entity> ignoredEntities` | `bool` | Checks if an actor fits a specific slot |
| `UnAssignActorFromStrikeTeam` | `Entity actor, Entity returnTarget, IInventorySlotType type, bool populateLoadout, bool cleanupFailed` | `void` | Removes an actor from their strike team |
| `GetStrikeTeamOfStrikeTeamSlot` | `Entity strikeTeamSlot` | `Optional<Entity>` | Gets the strike team owning a slot |
| `IsActorAssignedToStrikeTeam` | `Entity actor, Entity strikeTeam` | `bool` | Checks if actor is in a specific strike team |
| `IsReadOnlyActor` | `Entity actor` | `bool` | Checks if an actor's loadout is read-only |
| `IsReadOnlyStrikeTeamSlot` | `Entity slot` | `bool` | Checks if a strike team slot is read-only |
| `IsReadOnlyStrikeTeam` | `Entity strikeTeam` | `bool` | Checks if a strike team is read-only |
| `LaunchStrikeTeam` | `Entity strikeTeam` | `void` | Launches a strike team for a mission |
| `ReturnStrikeTeam` | `Entity strikeTeam, Entity targetInventory, IInventorySlotType type` | `void` | Returns a strike team from a mission |
| `AssignStartingSoldiersToStartingDropship` | `World world, Entity geoBase, Family unassignedSoldiers` | `void` | Assigns starting soldiers to the first dropship |

---

### XenonautAircraftSystem

**Namespace:** `Xenonauts.Strategy.Systems`
**File:** `Assets/Code/Screens/Strategy/Systems/Geoscape/Aircraft/XenonautAircraftSystem.cs`

Manages Xenonaut aircraft (creation, disbanding, relocation, repairs).

| Method | Parameters | Returns | Description |
|--------|-----------|---------|-------------|
| `GetLaunchAircraftStatus` | `Entity aircraft` | `string` | Gets the launch status string of an aircraft |
| `GetEmptyHangarInGeoBase` | `Entity geoBase` | `Entity` | Gets an empty hangar at a base |
| `GetXenonautAircraft` | _(none)_ | `IEnumerable<Entity>` | Gets all Xenonaut aircraft |
| `GenerateAircraft` | `Entity creator, Template aircraftTemplate` | `Entity` | Generates a new aircraft from a template |
| `RequisitionAircraft` | `Entity player, Entity hangar, Entity aircraft, bool ignoreCost, bool delayed` | `void` | Requisitions (orders) an aircraft |
| `BuildAircraft` | `Entity hangar, Template aircraftTemplate` | `IEnumerable<Entity>` | Builds an aircraft in a hangar |
| `CalculateDisbandRefund` | `Entity[] aircraft` | `float` | Calculates refund for disbanding multiple aircraft |
| `CalculateDisbandRefund` | `Entity aircraft` | `float` | Calculates refund for disbanding one aircraft |
| `CanDisbandAircraftFast` | `Entity[] aircraft` | `bool` | Quick check if aircraft can be disbanded |
| `CanDisbandAircraftSlow` | `List<Entity> aircraft` | `Result` | Full check with reasons if aircraft can be disbanded |
| `DisbandAircraft` | `Entity player, Entity shop, List<Entity> aircraft, Entity returnTarget, IInventorySlotType type, bool withRefund` | `void` | Disbands aircraft and returns items |
| `CanRelocateAircraft` | `List<Entity> aircraft` | `Result` | Checks if aircraft can be relocated |
| `RelocateAircraft` | `List<Entity> aircraft, Entity geoBase, Entity hangar` | `void` | Relocates aircraft to another base |
| `CanUnlockRushReplaceAircraft` | `Entity aircraft` | `Result` | Checks if rush-replace is unlocked |
| `CanAffordRushReplaceAircraft` | `Entity aircraft` | `Result` | Checks if rush-replace can be afforded |
| `RushReplaceAircraft` | `Entity aircraft` | `void` | Rush-replaces a damaged aircraft |

---

### LoadoutProfileSystem

**Namespace:** `Strategy.Systems`
**File:** `Assets/Code/Screens/Strategy/Systems/LoadoutProfileSystem.cs`

Manages soldier loadout profiles (presets).

| Method | Parameters | Returns | Description |
|--------|-----------|---------|-------------|
| `GetLoadoutProfile` | `AssetReference<Template> loadoutProfile, bool activeOnly` | `Optional<Entity>` | Gets a loadout profile by reference |
| `GetLoadoutProfiles` | `bool activeOnly` | `IEnumerable<Entity>` | Gets all loadout profiles |
| `CreateLoadoutProfile` | `Entity loadout` | `Entity` | Creates a new loadout profile from a loadout |
| `CanAssignLoadoutProfileToSlow` | `Entity loadoutProfile, Entity loadout` | `Result` | Checks if a profile can be assigned (with reasons) |
| `CanAssignLoadoutProfileToFast` | `Entity loadoutProfile, Entity loadout` | `bool` | Quick check if a profile can be assigned |
| `AssignLoadoutProfileTo` | `Entity loadoutProfile, Entity loadout, bool forceUpdateInventoryTemplate` | `void` | Assigns a loadout profile to a loadout |
| `UpdateLoadoutProfile` | `Entity loadoutProfile, Entity loadout, Optional<(Entity, IInventorySlotType)> returnInventory` | `void` | Updates a loadout profile from a loadout |
| `DeleteLoadoutProfile` | `Entity loadoutProfile` | `void` | Deletes a loadout profile |
| `CanPlayerChangeActorsLoadoutProfile` | `Entity actor` | `Result` | Checks if the player can change an actor's profile |
| `TryAssignDefaultLoadoutProfileAndApply` | `Entity strategyActor, Optional<(Entity, IInventorySlotType)> returnInventory, bool asItemRequests, bool cleanupFailed` | `void` | Assigns and applies the default loadout |
| `TryAssignLoadoutProfileAndApply` | `Entity strategyActor, Entity loadoutProfile, Optional<(Entity, IInventorySlotType)> returnInventory, bool asItemRequests, bool cleanupFailed` | `void` | Assigns and applies a specific loadout profile |

---

### Other Strategy Systems

| System | Namespace | Methods | Description |
|--------|-----------|---------|-------------|
| `FundingSystem` | `Xenonauts.Strategy.Systems` | 3 | Funding reports and generation |
| `DoomsdayCounterSystem` | `Xenonauts.Strategy.Systems` | 1 | Doomsday counter daily modifier calculation |
| `RegionalRelationsSystem` | `Xenonauts.Strategy.Systems` | 5 | Regional relations and geo-region queries |
| `MissionSystem` | `Xenonauts.Strategy.Systems` | 1 | Mission queries |
| `RadarSystem` | `Xenonauts.Strategy.Systems` | 1 | Radar range unit conversion |
| `OperationPointSystem` | `Xenonauts.Strategy.Systems` | 1 | Operation point delta calculation |
| `StrategyRequisitionSystem` | `Xenonauts.Strategy.Systems` | 4 | Requisition template queries |
| `StrategyInventorySystem` | `Xenonauts.Strategy.Systems` | 8 | Strategy-specific inventory operations |
| `PersonnelAssignmentSystem` | `Xenonauts.Strategy.Systems` | 6 | Building personnel slot assignment |
| `StrategyActorGenerationSystem` | `Xenonauts.Strategy.Systems` | - | Actor generation |
| `StrategyActorHealthSystem` | `Xenonauts.Strategy.Systems` | - | Actor health management |
| `StrategyExperienceSystem` | `Xenonauts.Strategy.Systems` | - | Actor experience and promotion |
| `StressSystem` | `Xenonauts.Strategy.Systems` | - | Actor stress management |
| `TrainingSystem` | `Xenonauts.Strategy.Systems` | - | Actor training |
| `HiringPoolSystem` | `Xenonauts.Strategy.Systems` | 8 | Hiring pool management and refresh |
| `PersonnelCapacitySystem` | `Xenonauts.Strategy.Systems` | - | Personnel capacity checks |
| `AircraftInventorySystem` | `Xenonauts.Strategy.Systems` | - | Aircraft inventory management |
| `XenonautSquadronSystem` | `Xenonauts.Strategy.Systems` | 10 | Xenonaut squadron operations |
| `SquadronSystem` | `Xenonauts.Strategy.Systems` | - | Squadron management |
| `FuelSystem` | `Xenonauts.Strategy.Systems` | - | Aircraft fuel management |
| `DetectionSystem` | `Xenonauts.Strategy.Systems` | - | UFO detection |
| `GeoscapePositioningSystem` | `Xenonauts.Strategy.Systems` | 8 | Geoscape world positioning |
| `GeoscapeNavigationSystem` | `Xenonauts.Strategy.Systems` | - | Geoscape navigation |
| `GeoscapeCitySystem` | `Xenonauts.Strategy.Systems` | - | Geoscape city management |
| `TimeTransitionSystem` | `Xenonauts.Strategy.Systems` | 4 | Time control and tick management |
| `WaypointSystem` | `Xenonauts.Strategy.Systems` | - | Waypoint management |
| `PowerSystem` | `Xenonauts.Strategy.Systems` | - | Base power management |
| `BuildingPowerSlotSystem` | `Xenonauts.Strategy.Systems` | 6 | Building power slot management |
| `BaseStoresSystem` | `Xenonauts.Strategy.Systems` | 4 | Base stores capacity |
| `ProjectSystem` | `Xenonauts.Strategy.Systems` | 2 | Project task quantity management |
| `StrategyAbilitySystem` | `Xenonauts.Strategy.Systems` | - | Strategy abilities |
| `StrategyInjurySystem` | `Xenonauts.Strategy.Systems` | - | Injury management |
| `StrategyNationalityProfileSystem` | `Xenonauts.Strategy.Systems` | - | Nationality profiles |
| `GeoBaseAirDefenceSystem` | `Xenonauts.Strategy.Systems` | - | Base air defences |
| `AlienSquadronSystem` | `Xenonauts.Strategy.Systems` | - | Alien squadron management |
| `GeoscapeAirTheaterOfWarSystem` | `Xenonauts.Strategy.Systems` | - | Air theater of war |
| `GeoscapePickingSystem` | `Xenonauts.Strategy.Systems` | - | Geoscape picking |

---

## Ground Combat Systems

### GroundCombatEntityExtensions

**Namespace:** `Xenonauts.GroundCombat.Utils`
**File:** `Assets/Code/Screens/GroundCombat/Utils/GroundCombatEntityExtensions.cs`

The largest single API file with 37 extension methods for ground combat entities. Covers combat state queries, targeting, inventory, and more.

| Method | Parameters | Returns | Description |
|--------|-----------|---------|-------------|
| `HighlightEntityArea` | `this Entity entity, Address hit, Color color, Board board` | `void` | Highlights an entity's area on the board |
| `HighlightEntityArea` | `this Entity entity, List<Address> hits, Color color, Board board` | `void` | Highlights entity area for multiple addresses |
| `BodySizeModifier` | `this Entity entity` | `float` | Gets the body size hit chance modifier |
| `BodySizeBonus` | `this Entity entity` | `float` | Gets the body size hit chance bonus |
| `IsTurnedTo` | `this Entity actor, Either<Direction, Address> target` | `bool` | Checks if actor is facing a direction/address |
| `CostToTurnTo` | `this Entity actor, Either<Direction, Address> target` | `int` | Calculates TU cost to turn to a target |
| `UniqueResourceName` | `this Entity r` | `string` | Gets a unique resource name for an entity |
| `InForceFireMode` | `this Entity self` | `bool` | Checks if entity is in force-fire mode |
| `GetHostileCombatantsFor` | `this Entity self, bool filterIncapacitated` | `IEnumerable<Entity>` | Gets hostile combatants relative to entity |
| `GetFriendlyCombatantsFor` | `this Entity self, bool filterIncapacitated` | `IEnumerable<Entity>` | Gets friendly combatants relative to entity |
| `GetNeutralCombatantsFor` | `this Entity self, bool filterIncapacitated` | `IEnumerable<Entity>` | Gets neutral combatants relative to entity |
| `IsCombatantIncapacitated` | `this Entity target` | `bool` | Checks if a combatant is incapacitated |
| `IsCombatantConscious` | `this Entity target` | `bool` | Checks if a combatant is conscious |
| `IsCombatantAlive` | `this Entity target` | `bool` | Checks if a combatant is alive (conscious or unconscious) |
| `IsCombatantDead` | `this Entity target` | `bool` | Checks if a combatant is dead |
| `IsAnimationIdle` | `this Entity target` | `bool` | Checks if entity animation is idle |
| `IsAnimationRunning` | `this Entity target` | `bool` | Checks if entity animation is running |
| `IsControlledByLocalPlayer` | `this Entity unit` | `bool` | Checks if unit is controlled by local player |
| `IsControlledByAIPlayer` | `this Entity target` | `bool` | Checks if unit is controlled by AI |
| `IsControlledByLastLocalPlayer` | `this Entity target` | `bool` | Checks if unit belongs to last active local player |
| `IsActorEquippedWithShield` | `this Entity actor` | `bool` | Checks if actor has a shield equipped |
| `FreeReload` | `this Entity item` | `bool` | Checks if item has free reload |
| `IsReloadable` | `this Entity item` | `bool` | Checks if item can be reloaded |
| `IsDetonator` | `this Entity item` | `bool` | Checks if item is a detonator |
| `IsVisualItem` | `this Entity item` | `bool` | Checks if item has visual animations |
| `IsAmmoCompatible` | `this Entity weapon, Entity ammo` | `bool` | Checks ammo compatibility for a weapon entity |
| `IsAmmoCompatible` | `this Template weapon, Template ammo` | `bool` | Checks ammo compatibility for weapon templates |
| `WeaponsInPossession` | `this Entity combatant` | `IEnumerable<Entity>` | Gets all weapons in a combatant's possession |
| `AvailableTU` | `this Entity comb` | `float` | Gets available time units (minus reserved) |
| `IsTUReservedAndLegal` | `this Entity comb` | `bool` | Checks if TU reservation is valid |
| `GetReservedTuValue` | `this Entity comb` | `float` | Gets the reserved TU amount |
| `HasAlreadySeen` | `this Entity source, Entity target` | `bool` | Checks if source has already seen target |
| `GetRankedName` | `this Entity combatant` | `string` | Gets "Rank Name" formatted string |
| `FindBestAttack` | `this Entity combatant, List<Entity> knownEnemies, bool silentReload, bool inHandItemsOnly` | `Optional<BaseConflict>` | Finds the best available attack against known enemies |

---

### SightSystem

**Namespace:** `Xenonauts.GroundCombat`
**File:** `Assets/Code/Screens/GroundCombat/Systems/Sight/SightSystem.cs`

Manages line-of-sight, fog of war, and visibility calculations. 18 methods.

| Method | Parameters | Returns | Description |
|--------|-----------|---------|-------------|
| `CalculateIsCombatantVisibleFor` | `Entity source, Entity target` | `bool` | Checks if target combatant is visible to source |
| `CalculateIsCombatantVisibleFor` | `Entity source, Entity target, Address sourceAddr, Direction direction, float visionRange, float visionAngle` | `bool` | Checks visibility with explicit parameters |
| `CalculateIsAddressVisibleFor` | `Entity source, Address targetAddress` | `bool` | Checks if address is visible to a combatant |
| `CalculateIsAddressVisibleFor` | `Entity source, Address targetAddress, bool vision360` | `bool` | Checks address visibility with 360 option |
| `CalculateIsAddressVisibleFor` | `Entity combatant, Address source, Direction direction, float visionRange, float visionAngle, Address target` | `bool` | Full visibility check with all parameters |
| `CalculateIsAddressVisibleForPlayer` | `Entity player, Address target, bool vision360` | `bool` | Checks if address is visible to a player |
| `CalculateCombatantsVisibleFor` | `Entity source` | `IEnumerable<Entity>` | Gets all combatants visible to a source |
| `IsCombatantVisibleFor` | `Entity source, Entity target, bool currentOnly` | `bool` | Checks cached visibility of a combatant |
| `IsCombatantVisibleForAnyLocalPlayer` | `Entity target, bool currentOnly` | `bool` | Checks if target is visible to any local player |
| `IsAddressVisibleFor` | `Entity source, Address target` | `bool` | Checks cached address visibility |
| `IsAddressDiscoveredBy` | `Entity player, Address target` | `bool` | Checks if address has been discovered |
| `IsAddressDiscoveredByAnyLocalPlayer` | `World world, Address target` | `bool` | Checks if address is discovered by any local player |
| `GetRevealArea` | `World world` | `HashSet<Address>` | Gets the set of pre-revealed addresses |
| `RevealAreaToPlayer` | `IEnumerable<Address> area, Entity player` | `void` | Reveals an area of addresses to a player |
| `IsAddressVisibleForEnemy` | `Entity target, Address targetAddress` | `bool` | Checks if address is visible to any enemy of target |
| `IsAddressVisibleForAnyLocalPlayer` | `World world, Address targetAddress` | `bool` | Checks if address is visible to any local player |
| `WithinLOSRange` | `Entity unit, Address address` | `bool` | Checks if address is within LOS range of unit |
| `WithinLOSRange` | `Address source, Address address, float range` | `bool` | Checks if address is within LOS range |

---

### Other Ground Combat Systems

| System | Namespace | Methods | Description |
|--------|-----------|---------|-------------|
| `CombatantStateSystem` | `Xenonauts.GroundCombat` | 2 | `Stand(Entity)`, `Crouch(Entity)` -- stance control |
| `BleedingSystem` | `Xenonauts.GroundCombat` | 4 | Bleeding wound setup, reset, eligibility, and status |
| `GCInventorySystem` | `Xenonauts.GroundCombat` | 4 | GC-specific inventory overrides (add/swap with TU costs) |
| `OverwatchSystem` | `Xenonauts.GroundCombat` | 1 | `InterestedIn(Entity, Entity)` -- overwatch interest check |
| `GroundCombatDeploymentSystem` | `Xenonauts.GroundCombat` | 2 | `GetDeploymentArea`, `HasDeploymentArea` |
| `GroundCombatRegionSystem` | `Xenonauts.GroundCombat` | 2 | `GetRegionFootprint`, `GetRegions` |
| `LevelHideSystem` | `Xenonauts.GroundCombat` | 1 | `IsEntityFullyHidden(Entity)` |
| `LightSystem` | `Xenonauts.GroundCombat` | 1 | `IsInRangeOfAnyLightSource(Entity, ...)` -- night vision |
| `GroundCombatUISystem` | `Xenonauts.GroundCombat.UI` | - | UI system methods |
| `FocusMindAct` | `Xenonauts.GroundCombat` | - | Mind focus ability |
| `TurnToAct` | `Xenonauts.GroundCombat` | 5 | Turn-to-face calculations |
| `MapMeta` | `Xenonauts.GroundCombat` | - | Map metadata |

---

## Air Combat Systems

### ACAbilitySystem

**Namespace:** `Xenonauts.AirCombat.Core`
**File:** `Assets/Code/Screens/AirCombat/Core/ACAbilitySystem.cs`

Manages air combat abilities (cooldowns, casting, toggling). 11 methods.

| Method | Parameters | Returns | Description |
|--------|-----------|---------|-------------|
| `GetAbilityCooldownDuration` | `Entity aircraft, string id` | `IRange` | Gets cooldown duration for an ability |
| `GetAbilityCastDuration` | `Entity aircraft, string id` | `IRange` | Gets cast duration for an ability |
| `AbilityToggleValueChanged` | `Entity self, string id, bool isOn, object parameters` | `void` | Toggles an ability on/off |
| `GetAbilityToggleState` | `Entity self, string id` | `bool` | Gets current toggle state of an ability |
| `AbilityToggleInteractable` | `Entity self, string id` | `bool` | Checks if ability toggle is interactable |
| `CanCastOrCancelAbility` | `Entity self, string id, object parameters` | `bool` | Checks if ability can be cast or cancelled |
| `CanCastAbilityOn` | `Entity self, Entity target, string id, object parameters` | `bool` | Checks if ability can be cast on a target |
| `TryCastAbilityOn` | `Entity self, Entity target, string id, object parameters` | `void` | Attempts to cast an ability on a target |
| `HasAbilityOn` | `Entity self, string id` | `bool` | Checks if aircraft has a specific ability |
| `FindAbilityOn` | `Entity self, string id` | `Ability` | Finds an ability by ID on an aircraft |
| `FindAbilitiesOn` | `Entity self, string id` | `IEnumerable<(Entity, Ability)>` | Finds all instances of an ability |

---

### ACGameAPI (Extensions)

**Namespace:** `Xenonauts.AirCombat`
**File:** `Assets/Code/Screens/AirCombat/ACGameAPI.cs`

Extension methods for air combat entities.

| Method | Parameters | Returns | Description |
|--------|-----------|---------|-------------|
| `ACUnitSetToEscapeInOngoingDirection` | `this Entity aircraft` | `void` | Sets aircraft to escape by flying forward at max speed |
| `ACUnitAllWeapons` | `this Entity aircraft` | `IEnumerable<Entity>` | Gets all weapons on an aircraft |
| `ACUnitAllHardpointsWithWeapons` | `this Entity aircraft` | `IEnumerable<Entity>` | Gets all hardpoints that have weapons |
| `ACWeaponRestartReloadCountdown` | `this Entity weapon` | `void` | Restarts a weapon's reload countdown |

---

### Other Air Combat Systems

| System | Namespace | Methods | Description |
|--------|-----------|---------|-------------|
| `ACCommandControlSystem` | `Xenonauts.AirCombat.Core` | 8 | Interact blocks and command control |
| `ACDestinationSystem` | `Xenonauts.AirCombat.Core` | 7 | Destination management (target, patrol, escape, retreat) |
| `ACSelectionSystem` | `Xenonauts.AirCombat.Core` | 4 | Aircraft selection and deselection |
| `ACCollisionSystem` | `Xenonauts.AirCombat.Core` | - | Collision detection |
| `ACDeploymentSystem` | `Xenonauts.AirCombat.Core` | - | Deployment |
| `ACObjectiveSystem` | `Xenonauts.AirCombat.Core` | - | Objective management |
| `ACAircraftSystem` | `Xenonauts.AirCombat.Mechanics` | - | Aircraft mechanics |
| `ACBalancingSystem` | `Xenonauts.AirCombat.Mechanics` | - | Balancing |
| `ACBattlefieldSystem` | `Xenonauts.AirCombat.Mechanics` | - | Battlefield management |
| `ACFormationSystem` | `Xenonauts.AirCombat.Mechanics` | - | Formation management |
| `ACRetreatSystem` | `Xenonauts.AirCombat.Mechanics` | - | Retreat mechanics |
| `ACPatrolPointSystem` | `Xenonauts.AirCombat.Spawning` | - | Patrol point management |
