# Modifying Soldiers & Stats

This guide covers how to modify soldier base stats, generation profiles, and the actor hierarchy in Xenonauts 2.

For foundational knowledge, read the **[[Data Mod Tutorial|xenonauts-2-tutorial-content]]** first. For how templates and inheritance work, see **[[How Templates Work|templates-overview]]**.

---

## Overview

Soldier definitions follow a **hierarchy of templates**, each layer adding or overriding components:

```
species master (human)
  └── faction master (xenonauts)
      └── soldier master (soldier_master.json)
          └── profile (generated_soldier.json)
              └── individual soldier (generated at runtime)
```

The most common modding targets are:

| What to change | File to override |
|----------------|-----------------|
| Base stat ranges (all soldiers) | `template/strategy/masters/actor/combatant/human/xenonauts/soldier_master.json` |
| Default loadout or profile | `template/strategy/actor/combatant/human/xenonauts/profiles/generated_soldier.json` |

---

## Modifying Base Stats

Soldier base stats (Accuracy, Bravery, HitPoints, Reflexes, Strength, TimeUnits) are defined on the `soldier_master.json` template. Each stat is a component with `_min`, `_val`, and `_max` fields representing the range for randomly generated soldiers.

### Steps

1. **Create an override file** at `<your_mod>/template/strategy/masters/actor/combatant/human/xenonauts/soldier_master.json`. Set the `Parent` to the base game's version so you inherit all default components:

   ```json
   "Parent": {
     "$content": "xenonauts-:-ST-::-masters/actor/combatant/human/xenonauts/soldier_master.json",
     "$t": "ar_Template"
   }
   ```

   > **Note the `xenonauts-:-` prefix:** Because your mod overrides the same file path, you must specify the content pack to avoid a circular reference. See [[How Templates Work -- Content Pack Prefix|templates-overview#content-pack-prefix]].

2. **Include only the stat components you want to change.** Each stat follows this pattern:

   ```json
   { "_min": 35.0, "_val": 50.0, "_max": 65.0, "$t": "Accuracy" }
   ```

   - `_min` -- lowest possible value when randomly generating a soldier
   - `_val` -- the base/default value
   - `_max` -- highest possible value when randomly generating a soldier

3. **Modify the values** you want to change. For example, to make soldiers tougher:

   ```json
   { "_min": 45.0, "_val": 60.0, "_max": 80.0, "$t": "HitPoints" }
   ```

4. **Save and enable your mod.** New soldiers generated after enabling the mod will use your stat ranges. Existing soldiers in a save are not retroactively changed.

### Available Stat Components

| Component | Type Key (`$t`) | Description |
|-----------|-----------------|-------------|
| Accuracy | `Accuracy` | Shooting accuracy |
| Bravery | `Bravery` | Morale / panic resistance |
| HitPoints | `HitPoints` | Health points |
| Reflexes | `Reflexes` | Reaction fire / initiative |
| Strength | `Strength` | Carry weight capacity |
| TimeUnits | `TimeUnits` | Action points per turn |
| NightVisionRange | `NightVisionRange` | Vision range in darkness |
| Age | `Age` | Soldier age range for generation |

### Tips

- By using `Parent` inheritance, you only need to include the components you're changing. All other components are inherited from the base game's `soldier_master.json`, keeping your mod resilient to game updates.
- The `_min` / `_max` range affects random generation. A wider range means more variation between recruits.

---

## Overriding the Generated Profile

If you want to change only the default loadout or generation parameters rather than stat ranges, override the profile template instead:

`template/strategy/actor/combatant/human/xenonauts/profiles/generated_soldier.json`

This template inherits from `soldier_master.json` and can add or override specific components (e.g., default equipment, appearance settings).

---

## The Actor Hierarchy

Understanding the full actor hierarchy helps when making deeper changes:

### Species Level
Templates under `masters/actor/combatant/<species>/` define species-wide properties (e.g., `human`, with shared traits like vision range, movement type).

### Faction Level  
Templates under `masters/actor/combatant/<species>/<faction>/` define faction-specific defaults (e.g., `xenonauts` vs alien factions, with different base stats, AI behavior).

### Role Level
The `soldier_master.json` defines the specific role within a faction. Other roles might include vehicles, drones, or specialist units.

### Profile Level
Profiles under `actor/combatant/<species>/<faction>/profiles/` define concrete generation templates that the game uses to create individual units. Multiple profiles can exist for different unit variants.

---

## See Also

- [[How Templates Work|templates-overview]] -- Template structure, inheritance, and asset references
- [[Component Reference|component-reference]] -- All available component types
- [[Difficulty & Balance|content-difficulty]] -- Adjusting difficulty-scaled values
