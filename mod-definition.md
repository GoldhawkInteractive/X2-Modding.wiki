# Mod Definition

A **mod** in Xenonauts 2 is implemented as a **Content Pack** – a self-contained collection of game assets (and optionally code) that can extend or override the base game content. In technical terms, a mod is defined by a **content pack manifest** (a JSON file, usually `manifest.json` in the mod folder) which describes the mod’s identity and dependencies, and a set of asset directories organized in the standard structure. This manifest is represented by a `ContentPackManifest` object in the code and contains various metadata fields:

- **UID** – a unique identifier (usually a GUID string) that distinguishes the mod. This is used to track the mod and resolve dependencies.

- **Name** – the name of the content pack (the mod’s display name).

- **Description** – a brief description of the mod’s content or purpose.

- **Author** – the name of the mod’s author or creator.

- **Website** – an optional URL associated with the mod (for example, a homepage or forum link).

- **Credits** – optional credits or acknowledgments for the mod.

- **Tags** – a list of tags categorizing the mod (e.g. "Official", "Core", "Gameplay", etc.).

- **Version** – the mod’s version number in semantic version format (e.g. 1.0.0).

- **Dependencies** – a list of other content packs/mods that this mod depends on. Each dependency is typically identified by a UID and may include minimum/maximum version requirements. This ensures a mod is loaded only if its required mods are present and compatible.

- **SupportedLanguages** – an optional list of language ISO codes that the mod supports. If this list is empty or not provided, the mod is considered to support all languages.

- **MinimumVersion** and **MaximumVersion** – optional fields specifying the range of Xenonauts 2 game versions that the mod is compatible with (e.g. it might require at least a certain game patch version).

These fields collectively define the mod’s identity and constraints. For example, the core game content pack (named "xenonauts") has a manifest specifying its Name "Xenonauts", a unique UID, description, author, tags, and version. User-created mods would have similar manifest files with their own metadata. The manifest’s **UID** is particularly important: the game will assign a new UID if one isn’t present to ensure every mod is uniquely identified.

In addition to the manifest, a mod content pack consists of a directory (named after the mod) containing the actual assets and data files. The mod’s folder structure mirrors the base game’s asset structure, allowing the mod to **override or add new assets**. When the game loads content packs, it can overlay mod assets on top of the core assets – if a mod provides a file with the same path as one in the base game, it will override the base file. (For example, a mod that includes a texture at `supercoolmod/texture/groundcombat/some_folder/texture_a.png` would replace the original `xenonauts/texture/groundcombat/some_folder/texture_a.png` at runtime.) This content pack system is defined in the game’s AssetConfiguration and managed by the ContentManager, which determines the load order of the core content pack and any optional mod packs. By design, **content packs (mods)** can reside either in the game’s installation (internal mods) or in an external user directory (for manually installed or workshop mods), but all mods follow the same structural and manifest requirements.

Notably, a mod may also include **custom code** in the form of compiled assemblies. If a mod contains C# code (for example, using the provided modding API or Harmony patches), the compiled `.dll` (and an optional `.pdb` for debugging symbols) are placed in an **`assembly`** folder inside the mod’s content pack. The Xenonauts 2 content system recognizes any DLLs in a mod’s assemblies directory as part of that mod’s content, and will load them so the code can execute in-game. 

# Content Pack Asset Directory Structure

All content packs (the base game assets and mods) use a consistent **asset directory structure**. At a high level, the pattern for asset organization is:

**`<ContentPackName>/<TypePrefix>/<Screen>/<TypePostfix*>/<Name>.<Ext>`**.

Each **Content Pack** is simply a top-level folder (for example, `xenonauts` for the base game, or `SuperCoolMod` for a mod). Within that, assets are organized first by **asset type** (the **TypePrefix**), and then by the **game screen or context** where they are used (the **Screen** subfolder). This hierarchy helps the game locate the correct assets and also allows mods to mirror the structure to override specific content. For Xenonauts 2, the recognized **Screen** categories include *groundcombat*, *aircombat*, *strategy*, *mainmenu*, *loading*, *mapeditor*, and a special *common* category for assets used in multiple places. The asset **TypePrefix** denotes the kind of asset (for example, a UI prefab, a texture, a game data template, etc.), and some asset types also use an additional sub-folder or postfix to further categorize the assets (the **TypePostfix**, as defined in the AssetConfiguration). File names and extensions then identify the specific asset.

**Naming conventions:** All asset folders and files use lowercase names, and typically singular nouns for folder names (e.g. use `texture` rather than "textures"). Spaces are avoided (use underscores `_` if needed) and these conventions are enforced so the ContentManager can reliably map files to asset types. For example, the base game uses `template/groundcombat/blueprint/...` rather than "templates/groundcombat/blueprints", and `prefab/groundcombat/...` rather than "Prefabs" etc.. Consistent naming and structure are crucial for the mod override system to function correctly.

Below is an **overview of the directory structure** for a content pack, using the Xenonauts 2 base content pack (`xenonauts`) as an example. (A mod would have a nearly identical structure under its own folder name, potentially including only the types of assets it needs to change or add.) Key folders like **masters** and **blueprints** are highlighted as they play a special role in organizing game data:

```plaintext
xenonauts/                  # Core content pack directory (base game assets)
├── manifest.json           # Content pack manifest defining this pack (Name, UID, Version, etc.)
├── assembly/common/...     # **Assemblies** (compiled .dll mod files, if any; the base game typically has none here)
├── audio/                  # Audio assets (e.g. sound effects, music, audio data files)
├── data/                   # Data files (e.g. localization CSVs, spreadsheets, mission definitions)
├── parameters/             # Game balance and parameter configs (often JSON files)
├── prefab/                 # Unity prefabs (pre-made GameObjects, UI elements, etc.)
│   ├── groundcombat/…       # Prefabs for Ground Combat screens (combat UIs, level objects, etc.)
│   ├── strategy/…           # Prefabs for the Geoscape/Strategy screen
│   ├── mainmenu/…           # Prefabs for the main menu or frontend
│   └── common/…             # Prefabs used across multiple screens
├── texture/                # Textures and images 
├── shader/                 # Shader files (used for rendering effects)
├── template/               # Gameplay data templates (JSON files defining game entities and logic)
│   ├── groundcombat/       # Templates for Ground Combat 
│   │   ├── **blueprints/**…  # Level blueprints (maps) for ground combat, organized by biome/sub-biome:contentReference[oaicite:31]{index=31}:contentReference[oaicite:32]{index=32}
│   │   └── **masters/**…     # Master definitions for ground combat entities and blueprint taxonomy:contentReference[oaicite:33]{index=33} (e.g. definitions of cover types, decorative object categories, etc.)
│   ├── strategy/          # Templates for the Strategy layer (geoscape, base management, etc.)
│   │   ├── **masters/**…    # Master definitions for strategy entities (e.g. master lists of items, weapons, research projects)
│   │   └── ...             # (Other strategy template subcategories, such as `actor/`, `items/`, etc., containing actual game object definitions in JSON)
```

In the above structure, each top-level folder (e.g. `prefab`, `texture`, `template`, etc.) corresponds to an **Asset Type** defined in the game’s asset configuration. The game knows how to load files from each type: for instance, `.json` files under `template/` are parsed as game data templates, images under `texture/` are loaded as textures, `.unity` files under a `scene/` or `map/` folder would be treated as Unity scenes, etc., based on mappings in the `AssetConfiguration`. The **screen subfolders** (such as *groundcombat*, *strategy*, *common*) further segregate assets by context, which also helps to avoid naming collisions and unnecessary loading. For example, an asset in `groundcombat` might only be loaded when the Ground Combat module is active.



Within specific folders like **`template/groundcombat`**, the content pack uses additional subdirectories like **`blueprints`** and **`masters`** (as shown above) to organize complex data sets. The **blueprints** directory contains individual gameplay elements or level pieces (in Ground Combat, these are map blueprint files organized by biome and environment), while the **masters** directory contains overarching definitions or prototypes that those blueprints reference. For instance, the ground combat *masters/blueprints* files define categories of cover or decorative objects (such as "half cover", "full cover" types with variants) which the actual blueprint files use as building blocks. Similarly, in the strategy layer, a folder like `template/strategy/masters/items/` might list all base item definitions (weapons, equipment, etc.) that appear in the game, while the actual instances or variations (if any) would be defined in other template subfolders. These **master files** serve as central reference lists or templates for various game systems, making it easier to balance and override broad categories via mods. A mod can override an entire master list (for example, replace the weapon definitions JSON) or add new entries to it by providing a file with a matching path in its own content pack.



In summary, the content pack directory structure is a **hierarchical, categorical layout** that ensures all mods and base assets conform to the same format. This enables the engine to systematically load content and allows mods to override base assets simply by mimicking the folder path. By following the Xenonauts 2 conventions (content pack naming, asset type prefixes, screen subfolders, singular naming, etc.), modders can organize their files in a way that the game understands, making it straightforward to add or replace content. The **xenonauts** content pack serves as the prime example of this structure, and modders can use it as a reference – creating their own content pack with a similar folder layout and a manifest, thereby creating a technically correct mod that the game can load alongside the core assets.


