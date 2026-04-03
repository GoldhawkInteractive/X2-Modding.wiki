# Common Modding Recipes

Practical, step-by-step guides for common Xenonauts 2 modding tasks. Each recipe tells you exactly which files to create or modify, with complete examples you can adapt.

For foundational knowledge, read the **[[Data Mod Tutorial|xenonauts-2-tutorial-content]]** first. For code mods, see the **[[Code Mod Tutorial|xenonauts-2-tutorial-code]]**.

> **Tip:** The recipes below reference base game templates (e.g. `xenonauts/template/groundcombat/item/weapon/ballistic_rifle.json`). Template files are internalized in the shipped game -- unzip `all_templates.zip` in `Assets/Assets/xenonauts/` to access them.

---

## Table of Contents

- [Recipe: Add a New Weapon](#recipe-add-a-new-weapon)
- [Recipe: Modify Soldier Stats](#recipe-modify-soldier-stats)
- [Recipe: Change Difficulty / Balance Values](#recipe-change-difficulty--balance-values)
- [Recipe: Add a New Research Project](#recipe-add-a-new-research-project)
- [Recipe: Modify Ground Combat Mechanics (Code Mod)](#recipe-modify-ground-combat-mechanics-code-mod)

---

### Recipe: Add a New Weapon

**Difficulty:** Data mod
**Files involved:**
- Ground combat template: `template/groundcombat/item/weapon/<your_weapon>.json`
- Strategy template: `template/strategy/item/weapon/<your_weapon>.json`
- Ammo template (if new ammo type): `template/strategy/item/ammo/<your_ammo>.json`
- Portrait texture: `texture/groundcombat/ui/item/weapon/<your_weapon>.png`

**Overview:**
Weapons in Xenonauts 2 have two template files: one for **ground combat** (GC) behavior (damage, fire modes, accuracy) and one for **strategy** layer properties (name in armory, sort order, buy/sell flags). Both reference master templates that provide sensible defaults.

**Steps:**

1. **Set up your mod folder** with a `manifest.json` (see [[Mod definition|mod-definition]]).

2. **Create a ground combat template file** for your weapon at `<your_mod>/template/groundcombat/item/weapon/plasma_carbine.json`. Set its `Parent` to the appropriate master (see step 3) so you only need to specify the components that differ from the default. You can refer to an existing weapon (e.g. `xenonauts/template/groundcombat/item/weapon/ballistic_rifle.json`) to see which components are available.

3. **Edit the ground combat template.** Key components to modify:

   - `Name` (internal name) -- must match your filename without extension
   - `"$t":"Name"` component -- display name
   - `"$t":"Description"` component -- weapon description
   - `"$t":"Damage"` -- the `_val` field sets base damage
   - `"$t":"GCAbilityDefinitions"` -- fire modes (snap, normal, aimed, burst) with accuracy, TU cost, and shot count
   - `"$t":"CompatibleAmmo"` -- array of ammo IDs this weapon accepts
   - `"$t":"SuppressionDamage"` -- suppression per hit
   - `"$t":"ShortRangeBonus"` / `"$t":"LongRangeBonus"` -- range accuracy modifiers
   - `Parent` -- set to the appropriate master, e.g. `"GC-::-masters/item/weapon/weapon_primary.json"` for a primary weapon

4. **Create the strategy template** at `<your_mod>/template/strategy/item/weapon/plasma_carbine.json`. Set its `Parent` to the appropriate strategy master (e.g. `"ST-::-masters/items/weapon_primary.json"`). You can refer to an existing weapon's strategy template (e.g. `xenonauts/template/strategy/item/weapon/ballistic_rifle.json`) to see the available components. Edit the `Name` component and ensure the internal `Name` field matches.

5. **Add a weapon portrait** image at `<your_mod>/texture/groundcombat/ui/item/weapon/plasma_carbine.png` and reference it in the GC template's `Portrait` component.

6. **If you need new ammo**, create an ammo template at `<your_mod>/template/strategy/item/ammo/plasma_carbine.json` inheriting from `"ST-::-masters/items/ammo/ammo.json"`, and reference the ammo ID in the weapon's `CompatibleAmmo` component.

**Example: Ground combat template (simplified)**

```json
{
  "version": "0.1.0",
  "asset": {
    "Parent": {
      "$content": "GC-::-masters/item/weapon/weapon_primary.json",
      "$t": "ar_Template"
    },
    "Name": "plasma_carbine",
    "_components": [
      { "$content": ["plasma_carbine"], "$t": "CompatibleAmmo" },
      { "_min": 0.0, "_val": 45.0, "_max": 3.402823E+38, "$t": "Damage" },
      { "$content": "A compact plasma weapon with high damage but limited range.", "$t": "Description" },
      {
        "$content": [
          {
            "FireMode": "snap", "Trajectory": "Straight", "NoMoveAccuracyBonus": false,
            "Ik": true, "ConsumesAmmo": true, "Shots": 1, "ShotsDelay": 0.1,
            "Name": "Snap Shot", "AbsoluteCostTimeUnits": 0, "PercentageCostTimeUnits": 22.0,
            "ImportanceScale": 1.0, "Crosshair": "GC-::-ui/crosshairs/crosshair_snap",
            "Accuracy": 35, "Tooltip": false, "$t": "114"
          },
          {
            "FireMode": "normal", "Trajectory": "Straight", "NoMoveAccuracyBonus": false,
            "Ik": true, "ConsumesAmmo": true, "Shots": 1, "ShotsDelay": 0.1,
            "Name": "Normal Shot", "AbsoluteCostTimeUnits": 0, "PercentageCostTimeUnits": 34.0,
            "ImportanceScale": 1.0, "Crosshair": "GC-::-ui/crosshairs/crosshair_normal",
            "Accuracy": 68, "Tooltip": false, "$t": "114"
          },
          {
            "FireMode": "aimed", "Trajectory": "Straight", "NoMoveAccuracyBonus": false,
            "Ik": true, "ConsumesAmmo": true, "Shots": 1, "ShotsDelay": 0.1,
            "Name": "Aimed Shot", "AbsoluteCostTimeUnits": 0, "PercentageCostTimeUnits": 46.0,
            "ImportanceScale": 1.0, "Crosshair": "GC-::-ui/crosshairs/crosshair_aimed",
            "Accuracy": 105, "Tooltip": false, "$t": "114"
          }
        ],
        "$t": "GCAbilityDefinitions"
      },
      { "$content": "TwoHanded", "$t": "Hands" },
      { "$content": "rifle", "$t": "ItemAnimationSetID" },
      { "$content": "Plasma Carbine", "$t": "Name" },
      { "$content": "GC-::-ui/item/weapon/plasma_carbine.png", "$t": "Portrait" },
      {
        "value": "GC-::-item/weapon/human_ballistic_rifle.prefab",
        "addColliders": false, "dontInstantiate": true, "pool": false, "$t": "Prototype"
      },
      { "_min": 0.0, "_val": 30.0, "_max": 3.402823E+38, "$t": "ReloadCost" },
      { "_min": 0.0, "_val": 0.02, "_max": 1.0, "$t": "ShortRangeBonus" },
      { "_min": 0.0, "_val": 18.0, "_max": 3.402823E+38, "$t": "SuppressionDamage" },
      { "$content": "plasma", "$t": "WeaponID" },
      { "$content": "GC-::-ui/item/weapon/ballistic_rifle_mask.png", "$t": "Silhouette" }
    ],
    "$t": "4"
  },
  "$t": "15"
}
```

**Tip:** Reuse an existing weapon's `Prototype` prefab (the 3D model) unless you are also adding custom models. The `ItemAnimationSetID` controls which animation set the soldier uses (e.g. `"rifle"`, `"pistol"`, `"shotgun"`).

**To make the weapon obtainable**, you will also need to add it as an output of a research or engineering project. See the [[Adding Projects|content-adding_projects]] guide.

---

### Recipe: Modify Soldier Stats

**Difficulty:** Data mod
**Files involved:**
- Soldier master: `template/strategy/masters/actor/combatant/human/xenonauts/soldier_master.json`
- Or specific profiles: `template/strategy/actor/combatant/human/xenonauts/profiles/generated_soldier.json`

**Overview:**
Soldier base stats (Accuracy, Bravery, HitPoints, Reflexes, Strength, TimeUnits) are defined on the `soldier_master.json` template. Each stat is a component with `_min`, `_val`, and `_max` fields representing the minimum, starting value, and maximum for randomly generated soldiers.

**Steps:**

1. **Create an override file** at `<your_mod>/template/strategy/masters/actor/combatant/human/xenonauts/soldier_master.json`. Set the `Parent` to the base game's version so you inherit all default components and only need to include the stats you want to change:

   ```json
   "Parent": {
     "$content": "xenonauts-:-ST-::-masters/actor/combatant/human/xenonauts/soldier_master.json",
     "$t": "ar_Template"
   }
   ```

   Refer to the original file at `xenonauts/template/strategy/masters/actor/combatant/human/xenonauts/soldier_master.json` to see all available stat components.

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

**Available stat components on the soldier master:**

| Component | Type Key | Description |
|-----------|----------|-------------|
| Accuracy | `Accuracy` | Shooting accuracy |
| Bravery | `Bravery` | Morale / panic resistance |
| HitPoints | `HitPoints` | Health points |
| Reflexes | `Reflexes` | Reaction fire / initiative |
| Strength | `Strength` | Carry weight capacity |
| TimeUnits | `TimeUnits` | Action points per turn |
| NightVisionRange | `NightVisionRange` | Vision range in darkness |
| Age | `Age` | Soldier age range for generation |

**Tip:** By using `Parent` inheritance, you only need to include the components you're changing. All other components are inherited from the base game's `soldier_master.json`, keeping your mod resilient to game updates.

**Alternative: Override just the generated profile**

If you want to change only the default loadout or profile rather than stat ranges, you can override `template/strategy/actor/combatant/human/xenonauts/profiles/generated_soldier.json` instead. This template inherits from `soldier_master.json` and can add or override specific components.

---

### Recipe: Change Difficulty / Balance Values

**Difficulty:** Data mod
**Files involved:**
- Difficulty settings: `template/common/difficulty/setting/<setting_name>.json`
- Difficulty presets: `template/common/difficulty/config/<preset>.json`

**Overview:**
Xenonauts 2 has a set of difficulty settings (enemy accuracy, starting funds, project duration, etc.) that are defined as individual template files. Difficulty presets (Recruit, Soldier, Veteran, Commander) combine these settings with specific values. You can override either individual settings or entire presets.

**Steps to modify a difficulty setting's available values:**

1. **Find the setting you want to change.** All settings are in:
   `xenonauts/template/common/difficulty/setting/`

   Common settings include:

   | File | Description |
   |------|-------------|
   | `enemy_accuracy.json` | Multiplier for alien shooting accuracy |
   | `starting_funds.json` | Multiplier for starting money |
   | `project_duration.json` | Multiplier for research/engineering time |
   | `soldier_survival_chance.json` | Chance for soldiers to survive lethal hits |
   | `enemy_quantity.json` | Number of enemies on missions |
   | `starting_doomsday_counter.json` | Starting doomsday clock value |
   | `combat_shield_effectiveness.json` | Shield damage reduction modifier |

2. **Create an override file using Parent inheritance.** Rather than copying the entire file, create a minimal override that inherits from the original and only changes what you need:
   - Destination: `<your_mod>/template/common/difficulty/setting/enemy_accuracy.json`
   - Set Parent to the base game's version using the `xenonauts` content pack prefix: `"xenonauts-:-NL-::-difficulty/setting/enemy_accuracy.json"`

3. **Override the `DiffSettingConfig` component.** The `values` array contains the options available in the difficulty menu:

   ```json
   {
     "values": [0.5, 0.8, 1.0, 1.1, 1.3, 1.5],
     "lessIsHarder": false,
     "ignoreFromCompare": false,
     "formatString": "{{value | object.format \"P0\"}}",
     "$t": "DiffSettingConfig",
     "$valuetype": "Xenonauts.Common.GameDifficulty.DifficultySettingSingleListConfig"
   }
   ```

   Each value is a multiplier (1.0 = 100% = baseline). Change or add values as desired.

**Steps to modify a difficulty preset:**

1. **Create an override file using Parent inheritance.** For example, to modify the Veteran preset:
   - Destination: `<your_mod>/template/common/difficulty/config/veteran.json`
   - Set Parent to: `"xenonauts-:-NL-::-difficulty/config/veteran.json"`

2. **Edit the `DiffSettings` component.** This is an array of key-value pairs mapping each setting to its value for this preset:

   ```json
   {
     "Key": "NL-::-difficulty/setting/enemy_accuracy.json",
     "Value": { "$content": 1.1, "$t": "73" }
   }
   ```

   Change the `$content` value to any value that appears in that setting's `values` array.

**Example: Make Veteran difficulty give more starting funds**

Override `template/common/difficulty/config/veteran.json` and change the starting_funds entry:

```json
{
  "Key": "NL-::-difficulty/setting/starting_funds.json",
  "Value": { "$content": 1.5, "$t": "73" }
}
```

This changes Veteran difficulty from 1.0x (default) to 1.5x starting funds.

**Note on `NL-::` prefix:** In difficulty templates, asset references use `NL-::` which resolves to `template/common/`. This is the screen-prefix shorthand for the "common" (no-screen / null-screen) context. See [[Technical Design|technical-design]] for details on the `$t` type system.

---

### Recipe: Add a New Research Project

**Difficulty:** Data mod
**Files involved:**
- Research template: `template/strategy/projects/research/<your_project>.json`
- (Optional) Portrait: `texture/strategy/ui/research/preview/<your_project>.png`

**Overview:**
Research projects inherit from duration-tiered master templates that set how many progress points are needed. You define the project name, description, prerequisites (what unlocks it), and then use a separate mechanism (entity effects on completion) to grant rewards.

For the full guide with detailed prerequisite examples, see **[[Adding Projects|content-adding_projects]]**.

**Steps:**

1. **Choose a duration tier.** Master templates define standard durations:
   - `research_duration0.json` through `research_duration9.json` (increasingly long)
   - Each sets a `ProgressPoints` max value (e.g. duration5 allows up to 40,000 points)

2. **Create your research template** at `<your_mod>/template/strategy/projects/research/my_new_research.json`.

3. **Define prerequisites** to control when the project becomes available.

**Example: A complete minimal research project**

```json
{
  "version": "0.1.0",
  "asset": {
    "Parent": {
      "$content": "ST-::-masters/projects/research/research_duration5.json",
      "$t": "ar_Template"
    },
    "Name": "my_new_research",
    "_components": [
      {
        "$content": "Investigating the alien crystalline structures may yield new insights into advanced materials science.",
        "$t": "Description"
      },
      { "$content": "Crystalline Analysis", "$t": "Name" },
      {
        "$content": "ST-::-ui/research/preview/preview_placeholder.png",
        "$t": "Portrait"
      },
      {
        "$content": [
          {
            "Operator": "All",
            "Number": 0,
            "selector": {
              "Player": "xenonauts",
              "$t": "PlayerSe"
            },
            "prerequisites": [
              {
                "Project": {
                  "$content": "ST-::-projects/research/abstract_advanced_alloys.json",
                  "$t": "ar_Template"
                },
                "Status": "Finished",
                "Variant": "Unlocks",
                "modifierStorage": null,
                "$t": "ProjectPq"
              }
            ],
            "Variant": "Unlocks",
            "modifierStorage": null,
            "$t": "ADelegatePq"
          }
        ],
        "$t": "Prerequisites"
      }
    ],
    "$t": "4"
  },
  "$t": "15"
}
```

This project:
- Inherits research behavior and a medium duration from `research_duration5.json`
- Becomes available after "Advanced Alloys" research is finished
- Uses the placeholder portrait (replace with your own image)

**Key points:**
- The `"ST-::"` prefix resolves to `template/strategy/` -- use this for all strategy asset references
- The `"$t": "ProjectPq"` type key is short for `ProjectPrerequisite`
- The `"$t": "ADelegatePq"` wraps prerequisites with a player selector
- See [[Adding Projects|content-adding_projects]] for item prerequisites, cost prerequisites, and engineering project examples

---

### Recipe: Modify Ground Combat Mechanics (Code Mod)

**Difficulty:** Code mod
**Files involved:**
- Your mod's C# assembly: `assembly/common/<your_mod>.dll`
- Mod lifecycle class implementing `IModLifecycle`

**Overview:**
To change ground combat behavior beyond what data modding allows (e.g. custom damage formulas, new AI behaviors, UI changes), you need a code mod. Code mods create custom Systems that run during ground combat, subscribe to game events, and can use Harmony to patch existing game methods.

For the full setup guide, see the **[[Code Mod Tutorial|xenonauts-2-tutorial-code]]**.

**Steps:**

1. **Set up your mod project** using the [code-skeleton-mod](https://github.com/GoldhawkInteractive/X2-Modding/tree/main/code-skeleton-mod) template.

2. **Implement `IModLifecycle`** to register your system when ground combat starts:

   ```csharp
   using Artitas;
   using Common.Modding;
   using HarmonyLib;

   public class MyModLifecycle : IModLifecycle {
       public void Create(Mod mod, Harmony patcher) {
           // Called once when the mod is enabled
       }

       public void Destroy() {
           // Called when the mod is disabled
       }

       public void OnWorldCreate(IModLifecycle.Section section, WeakReference<World> world) {
           if (section != IModLifecycle.Section.GroundCombat) return;
           if (!world.TryGetTarget(out var w)) return;

           // Register your custom system
           w.Register(new MyCustomGCSystem());
       }

       public void OnWorldDispose(IModLifecycle.Section section, WeakReference<World> world) { }

       public IEnumerable<Descriptor> GetRequiredAssets(IModLifecycle.Section section) {
           yield break;
       }
   }
   ```

3. **Create a System** that subscribes to ground combat events:

   ```csharp
   using Artitas;
   using Artitas.Utils;
   using Common.FSM.Systems;           // PhaseStepReport, Steps
   using Xenonauts.GroundCombat;       // GCPhases, GCTurnParameters
   using Xenonauts.GroundCombat.Events;

   public class MyCustomGCSystem : Artitas.System {

       // Subscribe to the start of each player's turn.
       // GC uses a phase-step system: each phase (TurnBegin, TurnControl, TurnEnd)
       // fires reports at Steps.Begin, Steps.Main, and Steps.End.
       // Steps.End of TurnBegin is when TUs are reset and the active player is set.
       [Subscriber]
       public void OnTurnStart(PhaseStepReport<GCPhases.TurnBegin, Steps.End> report) {
           var parameters = report.GetParameter0<GCTurnParameters>();
           var turnOwner = parameters.TurnOwner;
           // turnOwner is the player Entity whose turn just started.
           // Use report.AddPromise(() => { ... }) to queue work after all subscribers run.
       }

       // Subscribe to stat changes (damage, stun, suppression, armour)
       [Subscriber]
       public void OnStatChange(StatChangeReport report) {
           // React to damage and other stat changes
           // report.Target -- the entity that was hit
           // report.Amount -- the amount of the change
           // report.Stat   -- the stat type (HitPoint, Stun, Suppression, Armour)
           // report.Type   -- the damage type component
       }
   }
   ```

   > **Phase-Step Reference:** Ground combat phases are defined in `GCPhases` (in `GroundCombatLogicSystem.cs`). The full turn lifecycle is: `TurnBegin` -> `TurnBeginObjectiveCheck` -> `TurnPreSave` -> `TurnMissionBriefing` -> `TurnControl` -> `TurnControlObjectiveCheck` -> `TurnPostSave` -> `TurnEnd` -> `TurnEndObjectiveCheck`. Each phase fires at `Steps.Begin`, `Steps.Main`, and `Steps.End`. See **[[Event Reference|event-reference]]** for the full list.

4. **Alternatively, use Harmony patches** to modify existing system behavior without creating new systems:

   ```csharp
   using HarmonyLib;

   [HarmonyPatch(typeof(SomeExistingSystem), nameof(SomeExistingSystem.SomeMethod))]
   public static class MyPatch {
       public static void Postfix(/* parameters */) {
           // Runs after the original method
       }
   }
   ```

**Key references:**
- **[[Event Reference|event-reference]]** -- All ground combat events you can subscribe to (damage reports, turn events, movement events, etc.)
- **[[Ground Combat Systems|x2-101-ground-combat-screen-systems]]** -- Overview of existing GC systems and how they interact
- **[[GameAPI Reference|gameapi-reference]]** -- Public API methods available to mods
- **[[ECS Components & Archetypes|x2-101-ecs-components-archetypes]]** -- How to query entities and components

**Important:** The `IModLifecycle.Section` enum tells you which screen is creating a world. Use `Section.GroundCombat` for GC systems and `Section.Strategy` for strategy systems. Only register systems in the appropriate section.

---

## General Tips

- **Always start by exploring the base game data.** The `xenonauts/` content pack in your game's `assets/` directory contains every template the game uses. Study existing files to understand which components are available before creating your own.
- **Use the `Parent` field** to inherit from the original template. This is the preferred approach: set Parent to the base game's version and only include the components you want to change. This reduces the amount of data you need to specify and makes your mod resilient to game updates. When overriding a template at the same path as the base game, you **must** use the `xenonauts-:-` content pack prefix in the Parent reference (e.g., `"xenonauts-:-GC-::-item/weapon/ballistic_rifle.json"`) — otherwise the Parent resolves to your own mod file, creating a circular reference.
- **The `$t` type keys** (e.g. `"114"` for fire mode definitions, `"4"` for template assets) are auto-generated abbreviations. See [[Technical Design|technical-design]] for the full explanation. You can also use the long-form `$type` with the full C# class name.
- **Test incrementally.** Enable your mod, start a new campaign (or load a save), and verify each change before moving on to the next.
- **Check the logs.** If something is not working, check `My Games/Xenonauts 2/Logs/` for error messages. See the [[Debugging|debugging]] guide for details.
