# Working with Events

Events are the primary communication mechanism between systems in Xenonauts 2's ECS framework. Mods can subscribe to existing game events, fire new ones, and use events to react to gameplay without patching internal code.

For a complete code mod setup guide, see the **[[Code Mod Tutorial|xenonauts-2-tutorial-code]]** first.

---

## Event Categories

Xenonauts 2 uses three categories of events:

| Category | Naming Convention | Purpose |
|----------|------------------|---------|
| **Reports** | `*Report` | Notifications that something happened (read-only observation) |
| **Commands** | `*Command` | Requests for something to happen (can be consumed to cancel) |
| **Events** | `*Event` | General lifecycle or system events |

All events inherit from `IEvent` (Artitas). The game fires events via `World.HandleEvent()` (synchronous) or `World.QueueEvent()` (deferred).

---

## Subscribing to Events

### The `[Subscriber]` Attribute

The simplest way to receive events. Create a System that extends `EventSystem` and mark methods with `[Subscriber]`:

```csharp
using Artitas.Systems;
using Artitas.Utils;

public class MyModSystem : EventSystem {
    [Subscriber]
    public void OnWorldReady(PostInitializeWorldLifecycleEvent ev) {
        // Fires once when the world finishes initializing
    }

    [Subscriber]
    public void OnStatChange(StatChangeReport report) {
        // Fires whenever damage, stun, or suppression is applied
        var target = report.Target;
        var amount = report.Amount;
        var stat = report.Stat;       // HitPoint, Stun, Suppression, Armour
        var damageType = report.Type;  // The damage type component
    }
}
```

**How it works:** When an `EventSystem` is created, it scans for `[Subscriber]` methods, extracts the event type from the parameter, and registers handlers automatically. The World routes matching events to your methods at runtime.

### Registering Your System

Register your system from `IModLifecycle.OnWorldCreate`:

```csharp
public void OnWorldCreate(IModLifecycle.Section section, WeakReference<World> worldRef) {
    if (!worldRef.TryGetTarget(out var world)) return;

    if (section == IModLifecycle.Section.Strategy) {
        world.RegisterSystem<MyStrategySystem>();
    }
    if (section == IModLifecycle.Section.GroundCombat) {
        world.RegisterSystem<MyGCSystem>();
    }
}
```

Only register systems for the section they're designed for. Strategy events won't fire in Ground Combat and vice versa.

---

## Common Events by Screen

### Strategy Events

| Event | Fires When |
|-------|-----------|
| `ClockTickReport` | Each game-time tick (geoscape time progression) |
| `ProjectFinishedReport` | A research or engineering project completes |
| `BuildingConstructedReport` | A base building finishes construction |
| `PersonnelHiredReport` | A soldier/scientist/engineer is hired |
| `AircraftReturnedReport` | An aircraft returns to base |
| `MissionCompleteReport` | A ground mission finishes (with results) |

### Ground Combat Events

| Event | Fires When |
|-------|-----------|
| `PhaseStepReport<Phase, Step>` | At each phase/step of the turn lifecycle |
| `StatChangeReport` | Damage, stun, suppression, or armour change |
| `ActMoveReport` | A unit finishes moving |
| `ActAbilityReport` | A unit uses an ability (shoot, throw, etc.) |
| `CombatantKilledReport` | A unit is killed |
| `OverwatchTriggeredReport` | Overwatch/reaction fire triggers |
| `TurnBeginReport` (via PhaseStep) | A new turn begins |
| `TurnEndReport` (via PhaseStep) | A turn ends |

### Lifecycle Events (All Screens)

| Event | Fires When |
|-------|-----------|
| `PostInitializeWorldLifecycleEvent` | World initialization complete |
| `PreSaveGameReport` | Just before the game saves |
| `PostSaveGameReport` | Just after the game saves |
| `PreLoadGameReport` | Just before a save is loaded |
| `PostLoadGameReport` | Just after a save is loaded |

For the complete event catalog, see **[[Event Reference|event-reference]]**.

---

## The Phase-Step System (Ground Combat)

Ground Combat uses a **phase-step** system for turn flow. Each turn consists of phases, and each phase fires at three steps:

```
TurnBegin
  ├── Steps.Begin
  ├── Steps.Main
  └── Steps.End        ← TUs reset, active player set
TurnBeginObjectiveCheck
TurnPreSave
TurnMissionBriefing
TurnControl            ← Player/AI takes actions
TurnControlObjectiveCheck
TurnPostSave
TurnEnd
TurnEndObjectiveCheck
```

Subscribe to specific phase-step combinations using the generic `PhaseStepReport`:

```csharp
[Subscriber]
public void OnTurnStart(PhaseStepReport<GCPhases.TurnBegin, Steps.End> report) {
    var parameters = report.GetParameter0<GCTurnParameters>();
    var turnOwner = parameters.TurnOwner;  // Entity whose turn started
}
```

---

## Firing Events

You can fire your own events to communicate between your mod's systems:

```csharp
// Define a custom event
public class MyModEvent : Artitas.Event {
    public string Message { get; set; }
}

// Fire it synchronously (all subscribers run immediately)
World.HandleEvent(new MyModEvent { Message = "Hello from my mod!" });

// Or queue it (runs at end of current frame)
World.QueueEvent(new MyModEvent { Message = "Deferred hello!" });
```

Other systems (including base game systems, if they subscribe to your event type) will receive the event.

---

## Events vs GameAPI

Both are valid approaches for interacting with the game. Use them together:

| Approach | Best for |
|----------|----------|
| **Events** | Reacting to things that happen (damage dealt, turn started, project finished) |
| **GameAPI** | Querying or modifying state on demand (get inventory, start research) |

A typical pattern: subscribe to an event, then call GameAPI methods inside the handler to modify game state in response.

---

## Tips

- **Discover events:** Search for classes inheriting from `Event`, or ending in `Report` or `Command`, in the game's decompiled assembly.
- **Use `report.AddPromise()`:** In PhaseStepReport subscribers, you can queue work to run after all subscribers finish via `report.AddPromise(() => { ... })`.
- **Don't mutate world state in Report handlers carelessly.** Reports are notifications -- the action already happened. If you need to prevent an action, look for the corresponding Command event and consume it.
- **Given Xenonauts 2's ECS architecture**, a lot of functionality that would require Harmony patches in other games can be achieved by subscribing to events or registering new Systems.

---

## See Also

- **[[Event Reference|event-reference]]** -- Complete event catalog
- **[[Working with the GameAPI|code-modding-gameapi]]** -- Complementary approach for state queries
- **[[Code Mod Tutorial|xenonauts-2-tutorial-code]]** -- Full walkthrough
- **[[Artitas Design Patterns|Design-Patterns]]** -- Reactive programming patterns in the ECS
