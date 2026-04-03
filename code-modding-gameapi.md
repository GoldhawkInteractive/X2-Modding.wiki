# Working with the GameAPI

The GameAPI is the official set of public methods that Xenonauts 2 exposes for mod interaction. Methods marked with the `[GameAPI]` attribute are stable extension points that mods can call to query and modify game state.

For a complete code mod setup guide, see the **[[Code Mod Tutorial|xenonauts-2-tutorial-code]]** first.

---

## What is the GameAPI?

The GameAPI consists of ~656 public methods across ~100 system classes, each decorated with `[GameAPI]`. These methods provide a supported interface for mods to interact with game systems without patching internal code.

GameAPI methods are defined on **Systems** -- ECS system classes that are registered in the game's World for a specific screen (Strategy, Ground Combat, Air Combat, etc.). To call a GameAPI method, you need a reference to the System instance from the current World.

---

## How to Call GameAPI Methods

### Step 1: Get the World

In your mod's `OnWorldCreate`, you receive a `WeakReference<World>`:

```csharp
public void OnWorldCreate(IModLifecycle.Section section, WeakReference<World> worldRef) {
    if (!worldRef.TryGetTarget(out World world)) return;
    // Use world...
}
```

Inside a System (which you registered into the world), the World is available via `this.World`.

### Step 2: Get the System

Use `World.GetSystem<T>()` to retrieve a system instance:

```csharp
var researchSystem = world.GetSystem<ResearchSystem>();
```

### Step 3: Call the Method

```csharp
var activeProjects = researchSystem.GetActiveResearchProjects(baseEntity);
```

### Common Patterns

**Querying entities:**
```csharp
// Get all entities matching a component set
var family = world.GetOrCreateFamily(
    Matcher.All(typeof(NameComponent), typeof(HitPointsComponent))
);
foreach (var entity in family) {
    var hp = entity.GetComponent<HitPointsComponent>();
    // ...
}
```

**Modifying component values:**
```csharp
// Change a component value on an entity
entity.Set(new HitPointsComponent { _val = 100.0f });
```

**Using GameAPI from a Subscriber:**
```csharp
[Subscriber]
public void OnSomeEvent(SomeReport report) {
    var system = World.GetSystem<InventorySystem>();
    var items = system.GetItems(someEntity);
    // Process items...
}
```

---

## Key Systems by Screen

### Strategy (Geoscape)

| System | Key Methods |
|--------|-------------|
| `ResearchSystem` | `GetActiveResearchProjects`, `StartResearch`, `GetAvailableResearchProjects` |
| `EngineeringSystem` | `GetActiveEngineeringProjects`, `StartEngineering` |
| `BuildingsManagementSystem` | `GetBuildings`, `StartConstruction`, `GetAvailableBuildingTypes` |
| `GeoBaseSystem` | `GetBases`, `GetBaseResources` |
| `PersonnelManagementSystem` | `GetPersonnel`, `HirePersonnel`, `FirePersonnel` |
| `TradingSystem` | `GetAvailableItems`, `BuyItem`, `SellItem` |
| `XenonautAircraftSystem` | `GetAircraft`, `SendAircraft` |
| `LoadoutProfileSystem` | `GetLoadoutProfiles`, `SaveLoadoutProfile` |
| `StrikeTeamSystem` | `GetStrikeTeams`, `AssignToStrikeTeam` |
| `ActorAssignmentSystem` | `AssignActor`, `UnassignActor` |

### Ground Combat

| System | Key Methods |
|--------|-------------|
| `SightSystem` | `IsVisible`, `GetVisibleEntities`, `CalculateLineOfSight` |
| `GroundCombatEntityExtensions` | `GetPosition`, `GetFaction`, `IsAlive` |

### Common (All Screens)

| System | Key Methods |
|--------|-------------|
| `InventorySystem` | `GetItems`, `AddItem`, `RemoveItem`, `TransferItem` |
| `SaveGameSystem` | `ProcessSaveGameRequest`, `GetSaveGameDescriptors`, `CanLoadSaveGame` |
| `GlobalVariableSystem` | `GetVariable`, `SetVariable` |
| `XenopediaSystem` | `UnlockEntry`, `IsEntryUnlocked` |
| `AchievementSystem` | `UnlockAchievement`, `IsAchievementUnlocked` |

For the complete list of all ~656 methods, see the **[[GameAPI Reference|gameapi-reference]]**.

---

## Harmony as an Alternative

If the GameAPI doesn't expose the method you need, you can use **Harmony patches** to hook into internal game methods. However, GameAPI methods are preferred because they represent a stable, supported interface. Internal methods may change between game versions.

See the [[Code Mod Tutorial -- Harmony Patching|xenonauts-2-tutorial-code#adding-a-harmony-patch-example]] for how to write patches.

---

## Tips

- **Discover methods yourself:** The `[GameAPI]` attribute is searchable. If you have access to the game's decompiled source (via dnSpy or ILSpy on `Assembly-CSharp.dll`), search for `[GameAPI]` to find all available methods.
- **Check the section:** GameAPI methods are only available when their System is registered. A `ResearchSystem` method won't be accessible from a Ground Combat world.
- **Error handling:** If `GetSystem<T>()` returns null, the system isn't registered in the current world. Always check for null when calling cross-system APIs.

---

## See Also

- **[[GameAPI Reference|gameapi-reference]]** -- Complete method catalog
- **[[Working with Events|code-modding-events]]** -- Event-based approach (complementary to GameAPI)
- **[[Code Mod Tutorial|xenonauts-2-tutorial-code]]** -- Full walkthrough
