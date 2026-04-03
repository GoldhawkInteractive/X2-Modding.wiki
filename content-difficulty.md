# Difficulty & Balance

This guide covers how to modify difficulty settings and balance values in Xenonauts 2.

For foundational knowledge, read the **[[Data Mod Tutorial|xenonauts-2-tutorial-content]]** first. For how templates and inheritance work, see **[[How Templates Work|templates-overview]]**.

---

## Overview

Xenonauts 2 uses a data-driven difficulty system with two layers:

- **Difficulty Settings** -- Individual tunable values (enemy accuracy, starting funds, project duration, etc.), each defined as a template file
- **Difficulty Presets** -- Named configurations (Recruit, Soldier, Veteran, Commander) that bundle settings with concrete values

Both are stored under `template/common/difficulty/`:

| Path | Contents |
|------|----------|
| `difficulty/setting/<name>.json` | Individual setting definitions |
| `difficulty/config/<preset>.json` | Preset configurations |

---

## Modifying a Difficulty Setting

Each difficulty setting template defines the **available values** for that setting in the difficulty menu.

### Available Settings

| Setting File | Description | Type |
|-------------|-------------|------|
| `enemy_accuracy` | Multiplier for alien shooting accuracy | Single |
| `starting_funds` | Multiplier for starting money | Single |
| `project_duration` | Multiplier for research/engineering time | Single |
| `soldier_survival_chance` | Chance for soldiers to survive lethal hits | Single |
| `enemy_quantity` | Number of enemies on missions | Enum (Few/Normal/Many/Loads) |
| `combat_shield_effectiveness` | Shield damage reduction modifier | Single |
| `starting_doomsday_counter` | Starting doomsday clock value | Single |
| `doomsday_counter_modifier` | Doomsday counter change rate | Single |
| `operation_points_modifier` | Operation points modifier | Single |
| `starting_operation_points` | Starting operation points | Single |
| `ac_enemy_weapon_damage` | Enemy weapon damage in air combat | Single |
| `regional_relations_funding` | Multiplier on regional funding | Single |
| `starting_regional_relations` | Additive offset to starting relations | Single |
| `mission_timers` | Offset added to mission round limits | Integer |
| `show_enemy_damage` | Whether enemy damage numbers are visible | Boolean |
| `show_enemy_health` | Whether enemy health bars are visible | Boolean |
| `allow_air_combat_auto_resolve` | Allow auto-resolve in air combat | Boolean |
| `allow_night_missions` | Whether night missions can occur | Boolean |
| `free_shooting_rotation` | Allow free rotation when shooting | Boolean |
| `destroy_integrated_items_on_death` | Destroy integrated items on death | Boolean |

### Steps to Modify Setting Values

1. **Create an override file using Parent inheritance.** For example, to modify enemy accuracy:
   - Destination: `<your_mod>/template/common/difficulty/setting/enemy_accuracy.json`
   - Set Parent: `"xenonauts-:-NL-::-difficulty/setting/enemy_accuracy.json"`

2. **Override the `DiffSettingConfig` component.** The `values` array contains the options available in the difficulty menu:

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

> **Note on `NL-::-` prefix:** Difficulty templates use `NL-::-` which resolves to `template/common/`. `NL` is the screen code for screen-independent (shared) assets. See [[How Templates Work -- Screen Codes|templates-overview#screen-codes]].

---

## Modifying a Difficulty Preset

Difficulty presets map each setting to a concrete value. The built-in presets are: `recruit`, `soldier`, `veteran`, `commander`, `custom`, `tutorial`.

### Steps to Modify a Preset

1. **Create an override file.** For example, to modify the Veteran preset:
   - Destination: `<your_mod>/template/common/difficulty/config/veteran.json`
   - Set Parent: `"xenonauts-:-NL-::-difficulty/config/veteran.json"`

2. **Edit the `DiffSettings` component.** This is an array of key-value pairs mapping each setting to its value for this preset:

   ```json
   {
     "Key": "NL-::-difficulty/setting/enemy_accuracy.json",
     "Value": { "$content": 1.1, "$t": "73" }
   }
   ```

   Change the `$content` value to any value that appears in that setting's `values` array.

### Example: More Starting Funds on Veteran

Override `template/common/difficulty/config/veteran.json` and change the starting funds entry:

```json
{
  "Key": "NL-::-difficulty/setting/starting_funds.json",
  "Value": { "$content": 1.5, "$t": "73" }
}
```

This changes Veteran difficulty from 1.0x to 1.5x starting funds.

---

## How Difficulty Scaling Works at Runtime

Understanding the runtime system helps when debugging or making advanced changes.

### The DifficultyModifiable System

At runtime, the active difficulty preset is an entity tagged with `ActiveDifficultyConfigTag` carrying:

| Component | Purpose |
|-----------|---------|
| `DifficultyLevelComponent` | Numeric difficulty level (lower = easier) |
| `DifficultySettingsComponent` | Key-value pairs for every setting |
| `NameComponent` | Display name (e.g. "Soldier") |

When an entity with a `DifficultyModifiableComponent` enters the world, the difficulty system automatically applies the relevant settings to it. Each screen has its own modifier system:

- **`StrategyDifficultyConfigSystem`** -- Applies: AC enemy damage, regional funding, starting relations, project duration, operation points, doomsday counter
- **`GCDifficultyConfigSystem`** -- Applies: enemy accuracy, shield effectiveness, mission timers

### Making Custom Content Respond to Difficulty

To make a modded entity scale with an existing difficulty setting:

1. Add a `DifficultyModifiableComponent` to your entity template with a list entry referencing the desired setting (e.g. `difficulty/setting/enemy_accuracy.json`)
2. The matching difficulty system will automatically apply scaling when the entity enters the world

New *scaling behaviors* (beyond the built-in settings) require code mods that extend `DifficultyConfigSystem`.

### Difficulty Prerequisites

The difficulty system integrates with the prerequisite system:

| Type Key | Full Type | Purpose |
|----------|-----------|---------|
| `DiffConfigPq` | `DifficultyConfigPrerequisite` | Test if active preset matches (Only/OrEasier/OrHarder) |
| `DiffSettingPq` | `DifficultySettingPrerequisite` | Test if a specific setting matches a value |
| `DiffConfigSe` | `DifficultyConfigSelector` | Select the active difficulty config entity |

This allows gating content by difficulty -- e.g., a research project that only appears on Commander difficulty.

---

## See Also

- [[How Templates Work|templates-overview]] -- Template structure, inheritance, and asset references
- [[Technical Design -- Difficulty System|technical-design#difficulty-system]] -- Full technical deep-dive
- [[Prerequisites Reference|prerequisite-reference]] -- All prerequisite types including difficulty prerequisites
