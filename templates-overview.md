# How Templates Work

Templates are the core data format in Xenonauts 2. Every game entity -- weapons, soldiers, research projects, buildings, difficulty settings -- is defined as a **template**: a JSON file containing a named collection of components. Understanding how templates work is essential for both data modding and code modding.

## What Is a Template?

A template is a JSON file that defines an entity by listing its **components** (individual pieces of data like damage, health, name, portrait, etc.). At runtime, the game's ECS (Entity-Component-System) framework creates an entity from the template by attaching each component to it.

Templates live under the `template/` directory in a content pack, organized by screen context:

| Path | Screen | Examples |
|------|--------|----------|
| `template/groundcombat/` | Ground Combat | Weapons, ammo, armour, cover, AI |
| `template/strategy/` | Strategy / Geoscape | Research, items, buildings, actors |
| `template/common/` | Shared | Difficulty, achievements, tooltips |

## Template File Structure

Every template file follows this structure:

```json
{
  "version": "0.1.0",
  "asset": {
    "Parent": {
      "$content": "GC-::-masters/item/weapon/weapon_primary.json",
      "$t": "ar_Template"
    },
    "Name": "ballistic_rifle",
    "_components": [
      { "_min": 0.0, "_val": 30.0, "_max": 3.402823E+38, "$t": "Damage" },
      { "$content": "Ballistic Rifle", "$t": "Name" },
      { "$content": "A standard-issue assault rifle.", "$t": "Description" }
    ],
    "$t": "4"
  },
  "$t": "15"
}
```

The key fields:

| Field | Purpose |
|-------|---------|
| `version` | Manifest format version (use `"0.1.0"`) |
| `asset` | The template definition itself |
| `asset.Parent` | (Optional) Parent template to inherit from |
| `asset.Name` | Internal identifier -- must match the filename without extension |
| `asset._components` | Array of component objects that define the entity's data |
| `$t` / `$type` | Type discriminator (see [Type Keys](#the-t-and-type-system) below) |

## Inheritance via Parent

Templates can **inherit** from a parent template. When a Parent is specified, the entity gets all the parent's components first, then the child's `_components` override or add to them. This is the core mechanism for modding: you inherit from the original and only specify what you change.

```json
"Parent": {
  "$content": "GC-::-masters/item/weapon/weapon_primary.json",
  "$t": "ar_Template"
}
```

**How inheritance resolves:**
1. The parent template is loaded (which may itself have a parent, forming a chain)
2. All components from the parent chain are collected
3. Components in the child's `_components` array **replace** matching components from the parent (matched by type key)
4. Components not present in the child are inherited unchanged

This means your mod files can be small and focused -- include only the components you're changing.

### Master Templates

The base game ships a set of **master templates** under `masters/` directories. These define sensible defaults for categories of entities. For example:

| Master | Path | Purpose |
|--------|------|---------|
| Primary weapon | `GC-::-masters/item/weapon/weapon_primary.json` | Default fire modes, animation set, etc. |
| Research project | `ST-::-masters/projects/research/research_duration5.json` | Duration tier, progress points |
| Engineering project | `ST-::-masters/projects/engineering/engineering.json` | Base engineering properties |
| Soldier | `ST-::-masters/actor/combatant/human/xenonauts/soldier_master.json` | Stat ranges, default loadout |

When creating new content, always inherit from the appropriate master rather than building from scratch.

## Components

Components are the individual data entries in a template's `_components` array. Each component has a **type** (identified by `$t` or `$type`) and contains data specific to that type.

Common component patterns:

**Simple value** (a single number or string):
```json
{ "_min": 0.0, "_val": 30.0, "_max": 3.402823E+38, "$t": "Damage" }
```

**Content wrapper** (wraps a string, list, or reference):
```json
{ "$content": "Ballistic Rifle", "$t": "Name" }
{ "$content": ["ballistic_rifle"], "$t": "CompatibleAmmo" }
```

**Complex object** (multiple named fields):
```json
{
  "FireMode": "snap", "Trajectory": "Straight",
  "Shots": 1, "Accuracy": 35,
  "PercentageCostTimeUnits": 22.0,
  "$t": "114"
}
```

For a complete list of all available component types, see the [[Component Reference|component-reference]].

## The `$t` and `$type` System

JSON data files use a **type discriminator** field to tell the deserializer which C# class to instantiate:

- **`$t`** (modern format) -- abbreviated key: `"$t": "CashPq"`
- **`$type`** (legacy format) -- full qualified name: `"$type": "Xenonauts.Strategy.Data.Prerequisites.CashPrerequisite"`

Both formats are accepted everywhere. The game tries `$t` first, then falls back to `$type`. Use whichever you prefer -- `$t` is compact, `$type` is self-documenting.

### How Abbreviations Work

Type keys are generated from C# class names using suffix and token rules:

| Suffix | Abbreviation | Example |
|--------|-------------|---------|
| `Component` | _(stripped)_ | `DamageComponent` → `Damage` |
| `Prerequisite` | `Pq` | `CashPrerequisite` → `CashPq` |
| `EntityEffect` | `Ef` | `AddComponentEntityEffect` → `AddComponentEf` |
| `Selector` | `Se` | `PlayerSelector` → `PlayerSe` |
| `Tag` | `T` | `CampaignTag` → `CampaignT` |
| `Group` | `G` | `ActorGroup` → `ActorG` |

Multi-token rules: `GroundCombat` → `GC`, `AirCombat` → `AC`, `StateMachine` → `FSM`.

Asset references are prefixed with `ar_`: `AssetReference<Template>` → `ar_Template`.

For the complete type key reference, see [[Technical Design -- Type Serialization|technical-design#type-serialization-and-the-t--type-system]].

## Asset Reference Paths

When a template references another asset (a parent template, a texture, a prefab), it uses a **compressed asset reference path**:

```
{ScreenCode}-::-{RelativePath}
```

### Screen Codes

| Code | Screen | Example |
|------|--------|---------|
| `ST` | Strategy | `ST-::-item/alenium.json` |
| `GC` | Ground Combat | `GC-::-item/weapon/ballistic_rifle.json` |
| `MM` | Main Menu | `MM-::-camera/default_camera` |
| `NL` | Shared (no screen) | `NL-::-difficulty/setting/enemy_accuracy.json` |

### Content Pack Prefix

A `-:-` prefix in front of the screen code pins a reference to a content pack instead of letting it resolve by priority:

```
{ContentPack}-:-{ScreenCode}-::-{RelativePath}
```

There are two prefixes you can use here, and they answer different questions.

#### `$next-:-` -- the next pack down (use this for Parent overrides)

When your mod overrides a base game template and its `Parent` points at the same path your mod overrides, a plain reference resolves back to your own file, because mods sit ahead of the base game in load order. That is a circular reference: the template inherits from itself.

Write `$next-:-` to mean "skip my own pack and resolve from the next one down":

```json
// CORRECT -- skips your override, lands on the next pack in load order
"Parent": {
  "$content": "$next-:-GC-::-item/weapon/ballistic_rifle.json",
  "$t": "ar_Template"
}

// WRONG -- resolves to your mod's own file (circular!)
"Parent": {
  "$content": "GC-::-item/weapon/ballistic_rifle.json",
  "$t": "ar_Template"
}
```

`$next` is relative to whichever pack loaded the file, so it survives **chained overrides**. If another mod also overrides this path and loads ahead of yours, your `$next` lands on that mod's version; its own `$next` lands on the base game. Each link in the chain inherits from the one below it.

#### `xenonauts-:-` -- a specific pack by name (rarely what you want)

Naming a pack pins the reference to that exact pack:

```json
"Parent": {
  "$content": "xenonauts-:-GC-::-item/weapon/ballistic_rifle.json",
  "$t": "ar_Template"
}
```

This jumps to the base game and ignores any mod between you and it, so a `xenonauts-:-` Parent drops the changes of any other mod that overrides the same file. Reach for it only when you need one specific pack and not "the next one down." For Parent overrides, prefer `$next-:-`.

If the Parent points at a different file, such as a master template your mod does not override, no prefix is needed; the plain `{ScreenCode}-::-` form resolves by priority.

For the full compressed format and how `$next` is parsed and resolved, see [[Content Manager -- Asset Reference Path Format|content-manager-usage#asset-reference-path-format-compressed-format]].

## Finding Base Game Templates

Template files are **internalized** in the shipped game. To browse them:

1. Navigate to `Assets/Assets/xenonauts/` in your game installation directory
2. Unzip **`moddable_content.zip`** to extract the full template directory tree (along with the supporting `data/`, `parameters/`, and `text/` folders)
3. Browse or search the extracted `template/` directory

Use a text editor with JSON support (VS Code, Notepad++) to read the files and understand what components are available on each entity.

## Override System

To modify an existing template, create a file at the **same relative path** in your mod folder:

```
Base game: xenonauts/template/groundcombat/item/weapon/ballistic_rifle.json
Your mod:   my_mod/template/groundcombat/item/weapon/ballistic_rifle.json
```

The game's ContentManager searches mods first (in mod list order), then falls back to the base game. **The first match wins** -- there is no automatic JSON merging of two files at the same path. (For field-level edits that *do* compose across mods, see [[JSON Patching & Mod Compatibility|content-json-patching]].)

This is why **Parent inheritance** is the recommended approach for overrides your mod alone owns: your override file inherits from the original and only specifies changed components, rather than replacing the entire file. When several mods need to change the **same** file, use [[JSON Patching|content-json-patching]] instead, so their edits compose rather than one silently winning.

## See Also

- [[Data Mod Tutorial|xenonauts-2-tutorial-content]] -- Step-by-step walkthrough of creating a data mod
- [[Mod Definition|mod-definition]] -- Manifest format and mod structure
- [[Component Reference|component-reference]] -- All available component types
- [[Asset Structure|asset-structure]] -- Full asset type directory breakdown
