# Mod Definition

A **mod** in Xenonauts 2 is implemented as a **Content Pack** – a self-contained collection of game assets (and optionally code) that can extend or override the base game content. In technical terms, a mod is defined by a **content pack manifest** (a JSON file, usually `manifest.json` in the mod folder) which describes the mod's identity and dependencies, and a set of asset directories organized in the standard structure.

## Manifest Structure

Every mod requires a `manifest.json` file in its root directory. Here's the complete structure:

```json
{
    "version": "0.0.4",
    "asset": {
        "Name": "Xenonauts Basic Cover Mod",
        "UID": "56bbba8a-7fb5-44c3-a6d3-834a2fb2d977",
        "Description": "A basic mod for Xenonauts 2 that changes cover values on the full cover master to 80%.",
        "Author": "Goldhawk Interactive",
        "Website": "http://www.goldhawkinteractive.com/",
        "Tags": ["Official", "Mod"],
        "Version": "1.0.0",
        "Dependencies": [
            {
                "UID": "other-mod-uid-here",
                "MinimumVersion": "1.0.0"
            }
        ],
        "SupportedLanguages": ["en", "de", "fr"],
        "MinimumVersion": "1.0.0",
        "MaximumVersion": "2.0.0",
        "Credits": "Special thanks to the modding community",
        "$type": "Common.Content.DataStructures.ContentPackManifest"
    },
    "$type": "Common.Content.DataStructures.VersionedAsset"
}
```

## Field Descriptions

### Required Fields

- **`version`** – The manifest format version (currently "0.0.4")
- **`Name`** – The display name of your mod as it appears in the mod list
- **`UID`** – A unique identifier (GUID) that distinguishes your mod. Use [uuidgenerator.net](https://www.uuidgenerator.net/) to generate one, or leave blank and the game will generate one
- **`Description`** – A brief description of what your mod does
- **`Author`** – Your name or handle as the mod creator
- **`Version`** – Your mod's version number (e.g., "1.0.0")
- **`$type`** fields – Must be exactly as shown for the game to recognize the manifest structure

### Optional Fields

- **`Website`** – URL to your mod's homepage, forum thread, or repository
- **`Tags`** – Array of strings categorizing your mod (e.g., ["Balance", "Gameplay", "Visual"])
- **`Dependencies`** – Array of other mods this mod requires to function properly
- **`SupportedLanguages`** – Array of language codes your mod supports (omit for all languages)
- **`MinimumVersion`** / **`MaximumVersion`** – Game version compatibility range
- **`Credits`** – Acknowledgments for contributors, assets used, etc.

## Dependencies Structure

If your mod depends on another mod, specify it like this:

```json
"Dependencies": [
    {
        "UID": "12345678-1234-1234-1234-123456789abc",
        "MinimumVersion": "1.0.0",
        "MaximumVersion": "2.0.0"
    }
]
```

The game will ensure required mods are loaded before yours and warn users if dependencies are missing.

## Asset Directory Structure

In addition to the manifest, a mod content pack consists of a directory structure that mirrors the base game's asset organization. The general pattern is:

**`<ContentPackName>/<TypePrefix>/<Screen>/<TypePostfix*>/<Name>.<Ext>`**

### Key Concepts

- **ContentPack**: Your mod's folder name (e.g., `my_awesome_mod`)
- **TypePrefix**: Asset type category (e.g., `template`, `texture`, `prefab`)
- **Screen**: Game context (e.g., `groundcombat`, `strategy`, `common`)
- **TypePostfix**: Optional subcategory for further organization
- **Name.Ext**: The specific asset file

### Example Structure

```plaintext
my_awesome_mod/                    # Your mod's content pack directory
├── manifest.json                  # Required manifest file
├── assembly/common/               # Compiled .dll mod files (optional)
├── template/                      # Game data templates (JSON files)
│   ├── groundcombat/             # Ground combat templates
│   │   ├── masters/              # Master definitions
│   │   │   └── blueprints/       # Environment objects, cover, etc.
│   │   └── item/                 # Combat items (weapons, equipment)
│   │       └── weapon/           # Weapon definitions
│   └── strategy/                 # Strategy layer templates
│       └── actor/                # Unit/character definitions
│           └── combatant/        # Combat unit stats
├── texture/                      # Images and textures
├── prefab/                       # Unity prefabs (UI, objects)
└── data/                         # CSV files, localization data
```

### Naming Conventions

Xenonauts 2 enforces strict naming rules:

- **Use lowercase** letters and **underscores** for names
- **Use singular nouns** for folder names (e.g., `texture` not `textures`)
- **No spaces or special characters** - use underscore `_` instead
- Examples: `plasma_rifle.json` ✓, `PlasmaRifle.JSON` ✗

### Override System

To modify existing game content, create a file with the **exact same path** as the base game asset. Your mod's version will override the original. For example:

- Base game: `xenonauts/template/groundcombat/item/weapon/ballistic_rifle.json`
- Your mod: `my_mod/template/groundcombat/item/weapon/ballistic_rifle.json`

When both are present, your mod's version takes precedence.

## Technical Implementation

The manifest is represented by a `ContentPackManifest` object in the game code. The **UID** is particularly important as it's used to:

- Track and identify the mod uniquely
- Resolve dependencies between mods
- Determine load order
- Handle version compatibility

The game's ContentManager handles loading content packs in the correct order, with the base game (`xenonauts` pack) loaded first, followed by enabled mods. This system allows mods to override base content or add entirely new assets while maintaining compatibility and proper load order.

Notably, mods can include **custom code** via compiled assemblies placed in the `assembly/common/` directory. These `.dll` files (and optional `.pdb` debug symbols) are loaded by the game's content system, allowing mods to execute custom logic using the provided modding API or frameworks like Harmony for runtime patching.

## Mod Load Order & Compatibility

Understanding how the game resolves assets across multiple mods is essential for creating compatible mods and diagnosing conflicts.

### How Load Order Is Determined

The game maintains an **ordered list of content packs** in the `AssetConfiguration`. The base game content pack (`xenonauts`) is always the **last** in the list and acts as the fallback. Mod content packs are added as "optional" content packs and appear **before** the core pack in the resolution order.

The order of mods is determined by the order they appear in the `ModSettings.Mods` list, which corresponds to:

1. **Discovery order** -- Mods are discovered by scanning the local mods directory (`My Games/Xenonauts 2/Mods/`) and the Steam Workshop folder. New mods are appended to the existing list as they are found.
2. **Persistence** -- Once discovered, mod order is persisted in your settings. Mods that were already known keep their position; newly discovered mods are added at the end.

There is **no automatic dependency-based sorting** of the content pack list. The `Dependencies` field in the manifest is used for **validation** (warning the user if a required mod is missing or has an incompatible version), but it does not automatically reorder mods. If mod B depends on mod A, you should ensure mod A appears before mod B in the mod list -- though in practice the resolution order (see below) means later mods override earlier ones, so a dependent mod loading after its dependency is the natural and correct arrangement.

### Asset Resolution: First Match Wins

When the game needs to load an asset (a template, texture, prefab, etc.), the `AssetDescriptorResolver` iterates through content packs in order:

1. **Memory** (runtime cache) is checked first.
2. **Optional content packs** (mods) are checked in list order, from first to last.
3. **Core content pack** (`xenonauts`) is checked last as the fallback.

For each content pack, the resolver checks the filesystem (and asset bundles) for the requested asset path. **The first match found is used** -- resolution stops immediately.

This means that a mod **earlier** in the list takes priority over mods later in the list for the same asset path. The base game is always last, so any mod providing the same asset path will override the base game.

**Example:** If both `mod_a` and `mod_b` provide `template/groundcombat/item/weapon/ballistic_rifle.json`, and `mod_a` appears before `mod_b` in the mod list, then `mod_a`'s version is loaded. The base game's version and `mod_b`'s version are never read.

### Whole-File Replacement, Not Merging

The override system operates on **whole files**. When your mod provides a file at the same path as the base game (or another mod), your entire file replaces the original -- the resolver does no automatic JSON merging. For **field-level** changes that combine across mods -- the composable way to edit shared data -- the game provides a dedicated JSON patch system; see [[JSON Patching & Mod Compatibility|content-json-patching]].

This has important implications:

- **Use Parent inheritance** to avoid fragile overrides. Rather than copying the entire original file, create a file at the same path in your mod, set its `Parent` field with the `$next-:-` prefix so it resolves to the next pack down in load order (the base game, or another mod overriding the same path), and only include the components you want to change. Everything else is inherited automatically. See the [Best Practices](#best-practices-for-mod-compatibility) section below and the [[Content Tutorial|xenonauts-2-tutorial-content]] for worked examples.
- If you do **not** use a Parent reference, your file fully replaces the original -- you must then include all fields, as missing ones will be absent.
- If two mods override the same file, only one mod's version will be used (whichever appears first in the content pack list). The other mod's changes are silently ignored. To let two mods edit the **same** file without conflict, both should use [[JSON Patching & Mod Compatibility|content-json-patching]] instead of shipping whole files.

### The Dependencies Field

The `Dependencies` array in your manifest serves as a **compatibility declaration**, not a load-order directive:

```json
"Dependencies": [
    {
        "UID": "12345678-1234-1234-1234-123456789abc",
        "MinimumVersion": "1.0.0",
        "MaximumVersion": "2.0.0"
    }
]
```

When the game loads your mod, it checks:
- Whether each dependency UID corresponds to an installed and enabled mod.
- Whether the installed version falls within the specified range.

If a dependency is missing or has an incompatible version, the game warns the user. However, it does **not** prevent loading or automatically reorder mods.

### Best Practices for Mod Compatibility

1. **Override only what you need.** If you only want to change weapon damage, override just the specific weapon template file -- do not override unrelated files. This minimizes conflicts with other mods.

2. **Use template inheritance.** Rather than copying and modifying a large master template, create a new template that inherits from the existing one via the `Parent` field. This way your template only specifies the components it changes, and inherits everything else from the parent. This approach is more resilient to base game updates.

3. **Prefer adding new files to overriding existing ones.** When possible, add new templates (new weapons, new research projects) rather than modifying existing ones. New files at unique paths cannot conflict with other mods.

4. **Document your overrides.** In your mod description, list which base game files you override. This helps users identify conflicts when running multiple mods.

5. **Use the MinimumVersion / MaximumVersion fields.** Set these in your manifest to indicate which game versions your mod supports. This helps users avoid loading your mod with incompatible game versions.

6. **Test with other popular mods.** If your mod overrides common files (e.g. soldier stats, weapon balance), test it alongside other mods to identify conflicts early.