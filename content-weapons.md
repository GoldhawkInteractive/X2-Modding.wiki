# Adding Weapons & Ammo

This guide covers how to add new weapons and ammo types to Xenonauts 2 via data modding.

For foundational knowledge, read the **[[Data Mod Tutorial|xenonauts-2-tutorial-content]]** first. For how templates and inheritance work, see **[[How Templates Work|templates-overview]]**.

> **Tip:** Template files are internalized in the shipped game -- unzip `moddable_content.zip` in `Assets/Assets/xenonauts/` to access them. Use existing weapon templates as reference.

---

## Overview

Weapons in Xenonauts 2 have **two template files**:

| Template | Screen | Purpose |
|----------|--------|---------|
| Ground Combat (GC) | `template/groundcombat/item/weapon/` | Damage, fire modes, accuracy, ammo, suppression |
| Strategy (ST) | `template/strategy/item/weapon/` | Display name in armory, buy/sell flags, sort order |

Both templates share the same `Name` (internal identifier) and reference master templates that provide sensible defaults.

---

## Step-by-Step: Add a New Weapon

### 1. Set up your mod folder

Create your mod folder with a `manifest.json` (see [[Mod Definition|mod-definition]]).

### 2. Create the Ground Combat template

Create a file at `<your_mod>/template/groundcombat/item/weapon/<your_weapon>.json`.

Set `Parent` to the appropriate weapon master:

| Weapon Class | Master Template |
|-------------|----------------|
| Primary (rifles, shotguns) | `GC-::-masters/item/weapon/weapon_primary.json` |
| Sidearm (pistols) | `GC-::-masters/item/weapon/weapon_sidearm.json` |
| Heavy (LMGs, rockets) | `GC-::-masters/item/weapon/weapon_heavy.json` |
| Grenade | `GC-::-masters/item/weapon/weapon_grenade.json` |

### 3. Configure key components

These are the most important components for a weapon's GC template:

| Component (`$t`) | Purpose | Example Value |
|-------------------|---------|---------------|
| `Name` | Display name | `"Plasma Carbine"` |
| `Description` | Tooltip text | `"A compact plasma weapon..."` |
| `Damage` | Base damage (`_val` field) | `{ "_val": 45.0 }` |
| `GCAbilityDefinitions` | Fire modes (snap, normal, aimed, burst) | See below |
| `CompatibleAmmo` | Array of ammo IDs this weapon accepts | `["plasma_carbine"]` |
| `SuppressionDamage` | Suppression per hit | `{ "_val": 18.0 }` |
| `ShortRangeBonus` | Accuracy bonus at short range | `{ "_val": 0.02 }` |
| `LongRangeBonus` | Accuracy bonus at long range | `{ "_val": -0.01 }` |
| `ReloadCost` | TU cost to reload | `{ "_val": 30.0 }` |
| `Hands` | `"TwoHanded"` or `"OneHanded"` | `"TwoHanded"` |
| `ItemAnimationSetID` | Animation set (`"rifle"`, `"pistol"`, `"shotgun"`) | `"rifle"` |
| `Portrait` | UI icon path | `"GC-::-ui/item/weapon/plasma_carbine.png"` |
| `Prototype` | 3D model prefab | See example |
| `Silhouette` | Equipment slot silhouette | `"GC-::-ui/item/weapon/ballistic_rifle_mask.png"` |
| `WeaponID` | Weapon group identifier | `"plasma"` |

### 4. Define fire modes

Fire modes are defined in the `GCAbilityDefinitions` component. Each entry in the array is a fire mode:

```json
{
  "$content": [
    {
      "FireMode": "snap",
      "Trajectory": "Straight",
      "Shots": 1,
      "ShotsDelay": 0.1,
      "Name": "Snap Shot",
      "PercentageCostTimeUnits": 22.0,
      "Accuracy": 35,
      "ConsumesAmmo": true,
      "Ik": true,
      "NoMoveAccuracyBonus": false,
      "ImportanceScale": 1.0,
      "Crosshair": "GC-::-ui/crosshairs/crosshair_snap",
      "Tooltip": false,
      "AbsoluteCostTimeUnits": 0,
      "$t": "114"
    },
    {
      "FireMode": "normal",
      "Trajectory": "Straight",
      "Shots": 1,
      "ShotsDelay": 0.1,
      "Name": "Normal Shot",
      "PercentageCostTimeUnits": 34.0,
      "Accuracy": 68,
      "ConsumesAmmo": true,
      "Ik": true,
      "NoMoveAccuracyBonus": false,
      "ImportanceScale": 1.0,
      "Crosshair": "GC-::-ui/crosshairs/crosshair_normal",
      "Tooltip": false,
      "AbsoluteCostTimeUnits": 0,
      "$t": "114"
    },
    {
      "FireMode": "aimed",
      "Trajectory": "Straight",
      "Shots": 1,
      "ShotsDelay": 0.1,
      "Name": "Aimed Shot",
      "PercentageCostTimeUnits": 46.0,
      "Accuracy": 105,
      "ConsumesAmmo": true,
      "Ik": true,
      "NoMoveAccuracyBonus": false,
      "ImportanceScale": 1.0,
      "Crosshair": "GC-::-ui/crosshairs/crosshair_aimed",
      "Tooltip": false,
      "AbsoluteCostTimeUnits": 0,
      "$t": "114"
    }
  ],
  "$t": "GCAbilityDefinitions"
}
```

Key fire mode fields:

| Field | Description |
|-------|-------------|
| `FireMode` | `"snap"`, `"normal"`, `"aimed"`, `"burst"`, `"auto"` |
| `Trajectory` | `"Straight"` (bullet), `"Parabolic"` (grenade arc) |
| `Shots` | Number of projectiles per use |
| `PercentageCostTimeUnits` | TU cost as percentage of max TUs |
| `AbsoluteCostTimeUnits` | TU cost as a flat amount (additive with percentage) |
| `Accuracy` | Base accuracy value (modified by soldier stats and range) |
| `ConsumesAmmo` | Whether this fire mode uses ammo |
| `Crosshair` | Asset reference to the crosshair UI |

### 5. Create the Strategy template

Create a file at `<your_mod>/template/strategy/item/weapon/<your_weapon>.json`.

Set `Parent` to the matching strategy master (e.g. `"ST-::-masters/items/weapon_primary.json"`). Refer to an existing weapon's strategy template (e.g. `ballistic_rifle.json`) to see available components. At minimum, include the `Name` component (must match the GC template's internal `Name`).

### 6. Add a weapon portrait

Place a portrait image at `<your_mod>/texture/groundcombat/ui/item/weapon/<your_weapon>.png` and reference it in the GC template's `Portrait` component.

### 7. Add ammo (if needed)

If your weapon uses a new ammo type, create an ammo template at `<your_mod>/template/strategy/item/ammo/<your_ammo>.json` inheriting from `"ST-::-masters/items/ammo/ammo.json"`, and reference the ammo ID in the weapon's `CompatibleAmmo` component.

---

## Complete Example: Ground Combat Template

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

**Tips:**
- Reuse an existing weapon's `Prototype` prefab (the 3D model) unless you are also adding custom models.
- The `ItemAnimationSetID` controls which animation set the soldier uses (e.g. `"rifle"`, `"pistol"`, `"shotgun"`).
- To make the weapon obtainable, add it as an output of a research or engineering project. See [[Research & Engineering Projects|content-adding_projects]].

---

## See Also

- [[How Templates Work|templates-overview]] -- Template structure, inheritance, and asset references
- [[Research & Engineering Projects|content-adding_projects]] -- Making weapons obtainable via research/engineering
- [[Component Reference|component-reference]] -- All available component types
