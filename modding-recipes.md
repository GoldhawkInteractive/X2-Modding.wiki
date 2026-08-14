# Common Modding Recipes

Practical, step-by-step guides for common Xenonauts 2 modding tasks. Each guide tells you exactly which files to create or modify, with complete examples you can adapt.

For foundational knowledge, read the **[[Data Mod Tutorial|xenonauts-2-tutorial-content]]** first. For how templates and inheritance work, see **[[How Templates Work|templates-overview]]**. For code mods, see the **[[Code Mod Tutorial|xenonauts-2-tutorial-code]]**.

---

## Data Modding Guides

| Guide | Difficulty | What you'll learn |
|-------|-----------|-------------------|
| **[[Adding Weapons & Ammo|content-weapons]]** | Data mod | Create new weapons with fire modes, ammo types, and portraits |
| **[[Modifying Soldiers & Stats|content-soldiers]]** | Data mod | Change base stat ranges, generation profiles, and the actor hierarchy |
| **[[Research & Engineering Projects|content-adding_projects]]** | Data mod | Add research and engineering projects with prerequisites and effects |
| **[[Difficulty & Balance|content-difficulty]]** | Data mod | Tweak difficulty settings, presets, and balance values |
| **[[Mission Scripting|content-missions]]** | Data + code mod | Add reinforcement waves, mission-context loadouts, and custom objectives (per mission/map/crew) |
| **[[JSON Patching & Mod Compatibility|content-json-patching]]** | Data mod | Edit existing data so several mods can change the same file without conflicts |

---

## Code Modding Guides

| Guide | What you'll learn |
|-------|-------------------|
| **[[Working with the GameAPI|code-modding-gameapi]]** | Calling `[GameAPI]` methods to query and modify game state |
| **[[Working with Events|code-modding-events]]** | Subscribing to game events with `[Subscriber]` and firing custom events |

For a complete code mod walkthrough, see the **[[Code Mod Tutorial|xenonauts-2-tutorial-code]]**.

---

## Quick Recipe: Modify Ground Combat Mechanics (Code Mod)

For small GC behavior changes, here's a quick-start pattern. Create a system that subscribes to combat events:

```csharp
public class MyModLifecycle : IModLifecycle {
    public void OnWorldCreate(IModLifecycle.Section section, WeakReference<World> world) {
        if (section != IModLifecycle.Section.GroundCombat) return;
        if (!world.TryGetTarget(out var w)) return;
        w.Register(new MyCustomGCSystem());
    }
    // ... other IModLifecycle methods (see Code Mod Tutorial)
}

public class MyCustomGCSystem : Artitas.System {
    [Subscriber]
    public void OnTurnStart(PhaseStepReport<GCPhases.TurnBegin, Steps.End> report) {
        var parameters = report.GetParameter0<GCTurnParameters>();
        // React to turn start...
    }

    [Subscriber]
    public void OnStatChange(StatChangeReport report) {
        // React to damage, stun, suppression, etc.
    }
}
```

> **Phase-Step Reference:** Ground combat phases: `TurnBegin` -> `TurnBeginObjectiveCheck` -> `TurnPreSave` -> `TurnMissionBriefing` -> `TurnControl` -> `TurnControlObjectiveCheck` -> `TurnPostSave` -> `TurnEnd` -> `TurnEndObjectiveCheck`. Each fires at `Steps.Begin`, `Steps.Main`, and `Steps.End`. See **[[Event Reference|event-reference]]** for the full list.

**Key references:**
- **[[Event Reference|event-reference]]** -- All ground combat events
- **[[Ground Combat Systems|x2-101-ground-combat-screen-systems]]** -- Overview of existing GC systems
- **[[GameAPI Reference|gameapi-reference]]** -- Public API methods

---

## Quick Recipe: Two Mods Editing the Same File (JSON Patch)

If your mod changes a few fields on an existing template -- a weapon's damage, a building's cost -- ship
a **`.patch`** instead of a whole copy of the file, so it composes with other mods that touch the same
file. Create a `.patch` file at the target's own path with the extension swapped
(`template/groundcombat/item/weapon/ballistic_rifle.patch`); a patch targeting several assets goes in a
top-level `patches/` folder instead:

```json
{
  "$version": 1,
  "target": "template/groundcombat/item/weapon/ballistic_rifle.json",
  "operations": [
    { "op": "replace", "path": "/asset/_components/<Damage>/_val", "value": 45.0 }
  ]
}
```

A second mod patching `<ReloadCost>` on the same file applies too -- both edits land, in any load order.
Shipping whole files, only one would win. Full reference:
**[[JSON Patching & Mod Compatibility|content-json-patching]]**.

---

## General Tips

- **Always start by exploring the base game data.** Unzip `moddable_content.zip` and study existing files to understand which components are available.
- **Use the `Parent` field** to inherit from the original template. This keeps your mod small, readable, and resilient to game updates. When overriding a file at the same path as the base game, prefix the Parent reference with `$next-:-` so it resolves to the next pack down in load order. See [[How Templates Work -- Content Pack Prefix|templates-overview#content-pack-prefix]].
- **The `$t` type keys** (e.g. `"114"` for fire mode definitions, `"4"` for template assets) are auto-generated abbreviations. See [[Technical Design|technical-design]] for the full explanation. You can also use the long-form `$type` with the full C# class name.
- **Test incrementally.** Enable your mod, start a new campaign (or load a save), and verify each change before moving on.
- **Check the logs.** See the [[Debugging|debugging]] guide for log file locations and troubleshooting.
