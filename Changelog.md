# Modding Wiki Changelog

Notable changes to the Xenonauts 2 modding documentation, keyed to the **Xenonauts 2 build version** (`versioning.json` → `VERSION` in the game repo) the wiki was updated against. Newest on top.

Entries are filed under the build version a documented change applies to: usually the current build, but a feature documented after the fact is filed under the version it shipped in. See `CLAUDE.md` in this repo for the maintenance rule.

## 8.0.0 - Flag-list patch composition

### Changed
- [[JSON Patching & Mod Compatibility|content-json-patching]]: documented that `add`/`remove`/`merge` treat a flag-set component's comma-joined `$content` (e.g. `SItemMeta`, `Biome`, `GCCombatantMeta`) as a **set** -- so mods can add or remove individual flags composably instead of overwriting the whole list with `replace`. `remove` on such a component takes a `value` naming the flag(s) to drop.

## 7.27 - JSON patching for content packs

### Added
- [[JSON Patching & Mod Compatibility|content-json-patching]]: new page documenting the `.patch` system -- how content packs apply field-level, composable edits (RFC 6902 `add`/`remove`/`replace`/`move`/`copy`/`test` plus the `merge`, `sequence`, and `conditional` extensions, with `exists`/`equals`/`pack`/`all`/`any`/`not` predicates) so multiple mods can change the same file without clobbering each other.

### Changed
- [[Mod Definition|mod-definition]] and [[Template Structure & Inheritance|templates-overview]]: corrected the "no field-level patching / no automatic JSON merging" statements to point at the new patch system for composable, cross-mod edits.

## 7.25 - Launch arguments: start screen & parameter file

### Added
- [[Debugging|debugging]]: documented two new launch arguments:
  - `-startScreen=`: overrides the screen loaded on start. Value is a `GameScreens` name (`MainMenu`, `GroundCombat`, `Strategy`, or `Loading`; `Loading` requires a save game).
  - `-parameters=`: loads a screen parameter file given in asset reference condensed format (e.g. `-parameters=GC-::-missions/my_mission`). Takes priority over the editor selector.

## 7.24 - Content pack & AssetBundle loading refactor

### Added
- [[Content Packs & AssetBundle Loading|content-pack-loading]]: new page documenting the content-pack / AssetBundle loading refactor: the `ContentPackState` lifecycle, custom-named bundles, async order-independent mod activation, scan-summary diagnostics, and migration off the removed `AssetBundleBuildManifest` pipeline.
