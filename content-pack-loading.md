# Content Packs & AssetBundle Loading

This page describes the v7.24 refactor of how Xenonauts 2 loads content packs and AssetBundles at runtime, and what changes (if any) are required of mods that shipped against the previous design.

Written for modders who already shipped a mod under the old (`AssetBundleBuildManifest`-based) pipeline. If you are new to modding Xenonauts 2, the content-pack folder structure and asset-path convention are documented in [[Asset Paths & Naming|asset-structure]]; read that first. For the runtime resolution model (descriptors, sources, `$next`), see [[Content Manager & Asset Loading|content-manager-usage]].

## TL;DR

- The build-time `manifest.json` artifact that used to sit next to your AssetBundles is gone. If your mod still ships one, the runtime now silently ignores it, so you can delete it. **This is not the same file as your mod's pack-root `manifest.json`** (the one with `Name` / `UID` / `Author` / `Version`, documented in [[Mod Definition|mod-definition]]); that file is still required and unchanged.
- You can now ship AssetBundles with **custom names**. The runtime builds an in-memory index from the bundles in your pack and resolves assets by canonical path, so a bundle named `my_mod_stuff` works just as well as one whose name matches the generated convention.
- Mod activation is now **async** and **order-independent**. All mods being enabled in the same pass have their bundle indices built before any `IModLifecycle.Create` hook runs, so inter-mod asset references resolve correctly regardless of which mod loads first.

## What got deleted, and what replaced it

Removed:

- `AssetBundleBuildManifest` (the serialized asset → bundle map)
- `AssetBundleBuildManifestDescriptor` and `AssetBundleBuildManifestResolver`
- The build-emitted `manifest.json` next to each pack's AssetBundles
- A handful of supporting types: `AssetBundleDescriptor`, `AssetBundleManifestDescriptor`, `AssetBundleResolver`, `AssetBundleManifestResolver`, `AssetBundleLoader`, `AssetBundleUnloader`, `LoadAssetBundleDependenciesProcessor`, `CreateMarkersInMemoryForAllAssetBundlesProcessor`

Added:

- **`ContentPackType`**: enum of `Core`, `DLC`, `Mod`. The runtime can now segregate Mod packs from Core/DLC for selective reset and lifecycle.
- **`ContentPackState`**: one instance per registered pack. Owns the pack's resident `AssetBundle` handles and a pair of indices (bundle → assets, asset → bundle). Replaces the role of the deleted build manifest.

The flow at a glance:

```
pack directory on disk
        │
        ▼  ContentPackState.Enable(cm, ct)   ── async
   scans bundle directory
   loads every *.assetbundle in parallel
   indexes every asset name + scene path
        │
        ▼
   pack is "enabled": bundles resident, indices built
        │
        ▼  asset request via AssetDirectoryDescriptor
   look up bundle by generated name (splits)
   fall back to custom-bundle index (FindBundleForAsset)
   fall back to FileSystem
```

## The new pack lifecycle

A `ContentPackState` is constructed inert with `(path, type, active)`. Nothing happens on disk until `Enable` is called.

```csharp
public async UniTask Enable(IContentManager cm, CancellationToken cancellationToken = default)
```

What `Enable` does:

1. Resolves the platform-specific bundle directory under the pack root.
2. Enumerates every file in that directory. Skips Unity sidecars (`*.manifest`, `*.meta`) and the orphaned legacy `manifest.json`.
3. Fires `AssetBundle.LoadFromFileAsync` for every remaining file **in parallel** and awaits all of them.
4. For each loaded bundle, calls `GetAllAssetNames()` and `GetAllScenePaths()` and records every canonicalised path in the bundle → assets and asset → bundle indices.
5. Keeps the loaded `AssetBundle` resident on the pack for future asset queries.
6. Logs a one-line scan summary (see "Verifying your mod loads" below).

`Enable` is idempotent and safe to call multiple times on the same pack.

`Disable` unloads every resident bundle with `Unload(false)` and clears the indices. Note the `false`: any assets the bundle has already produced (textures, prefabs, materials, etc.) survive the unload. The compressed bundle data is what gets released. If your mod needs a clean slate (e.g. you're hot-swapping art), restart the game after disabling.

Mods are brought up and down by `ModManager.EnsureModsAreActive`, which is now async (`UniTask`) and runs in three phases:

1. **Disable** every mod the player has toggled off (lifecycle teardown, then `ContentPackState.Disable`).
2. **Reconcile** the pack registrations in place. Mods that are already active keep their existing `ContentPackState` (and its built index). Only the `active` flag changes. New mods get an inert state added.
3. **Enable** every newly-activated mod by awaiting `pack.Enable(cm, token)` for each one, **then** running each mod's `IModLifecycle.Create` hook. Because every pack's index is built before any lifecycle hook runs, your mod's `Create` can resolve assets from any other mod being enabled in the same pass without caring about iteration order.

`ModSettings.ToDefault()` now resets **only** Mod packs; Core and DLC registrations are left alone:

```csharp
AssetReference.ContentManager.GetConfig().ClearContentPacks(ContentPackType.Mod);
```

## Skip rules at scan time

If you shipped under the old system, you may have a `manifest.json` next to your bundles:

- `*.manifest`: Unity sidecar text files. Skipped.
- `*.meta`: Unity metadata. Skipped.
- `manifest.json`: the legacy build-time artifact. Skipped. Old mods continue to load; the file is just dead weight you can remove.
- Anything else in the bundle directory is fed to `LoadFromFileAsync`. A stray non-bundle file will produce a warning in the log.

Bundle-name matching against Unity's internal `bundle.name` is case-insensitive. If your bundle's internal name drifts in case from its on-disk filename, you'll get a one-line warning per bundle (`bundle.name '<X>' != filename '<Y>'`). The mod will still load, but it's a diagnostic worth investigating.

## Custom-named bundles (new capability)

Before this refactor, the resolver only ever asked for bundles whose names matched the convention `config.GetAssetBundleName(assetPath)`. A bundle named anything else was invisible: even with the file sitting in your bundle directory, no asset in it could be loaded.

The new design indexes every bundle in your pack at Enable time and remembers which assets each one contains. When the resolver needs an asset:

1. It first tries every "split" of the generated bundle name (`ContentPackState.GetBundleSplits(baseBundleName)`), same as before.
2. If none of those bundles contain the asset, it falls back to `ContentPackState.FindBundleForAsset(relativePath)`, which does a reverse lookup against the index. If the asset lives in a custom-named bundle, this is where it gets found.

Practical consequences for your mod:

- You can group assets into bundles however you want. Naming matters only for cache/storage purposes, not for resolution.
- You can ship one giant bundle, many small bundles, or a mix.
- Generated-convention bundles still work without any changes.

## What hasn't changed

- Your mod folder layout: a directory under the mods folder, with a pack-root `manifest.json` (the metadata file: `Name`, `UID`, `Author`, `Version`, `Description`, `Tags`, etc.; see [[Mod Definition|mod-definition]]) and a platform-specific bundle subdirectory.
- The `$next` sentinel for content pack pinning still works. Writing `$next` as the content pack on an `AssetDescriptor` still means "resolve this against the next pack after mine, skipping me and everything earlier." See [[Content Manager & Asset Loading|content-manager-usage]] for the full `$next` semantics.
- Content pack iteration order at resolve time: Mods first, then DLC, then Core. First match wins, which is how mod overrides work. (For field-level edits that **compose** across mods instead of one winning, see [[JSON Patching & Mod Compatibility|content-json-patching]].)
- Steam Workshop discovery: unchanged. `ModManager.DiscoverModAssetReferences` still walks the local mods folder and the Workshop manifests the same way.
- The asset-path convention (`<ContentPack>/<TypePrefix>/<Screen>/<TypePostfix>/<Name>.<Ext>`) documented in [[Asset Paths & Naming|asset-structure]].

## Verifying your mod loads

After enabling your mod, look in the log for the `ContentPackState` scan summary:

```
[ContentPackState] Enable('<your-pack-path>', Mod) scan summary: filesSeen=N, filesSkipped(sidecar)=N, filesIndexed=N, filesFailed=N, totalBundles=N, totalAssets=N, residentBundles=N.
```

A working mod should have `filesIndexed >= 1` and `totalAssets > 0`. If `filesFailed > 0`, the lines immediately above the summary will tell you which file failed and why. The most common cause of a null bundle is Unity refusing to load two AssetBundles that share the same internal `bundle.name`; rename the offending bundle to make its internal name unique.

In the Unity editor, the **Content Pack** view in the `ContentManagerInspector` lists every registered pack, its enable status, bundle count, and indexed asset count. Drilling into a pack shows each bundle's load state and the assets it owns.

## Outstanding rough edges

- The `ContentPackState.Disable` path uses `Unload(false)`, which means assets already instantiated outlive the disable. If you toggle a mod off mid-session and depend on its sprites/prefabs being gone, that won't happen until you restart.
- The legacy `AssetBundleBuildManifest`-aware code path inside `FileHandle` is gone, so anything that used to read the manifest at load time now relies on the in-memory index being built by `Enable` first. If you have custom code that resolves assets outside `IModLifecycle.Create` (e.g. on a worker thread that races with mod startup), make sure the pack is enabled before the resolution attempt.

## References

Source files in the Xenonauts 2 code (paths relative to the repo root; verify against the build you are targeting, as signatures can drift between versions):

- `Assets/Code/Libraries/Common/Code/Assets/ContentManager/DataStructures/ContentPackState.cs`: `Enable` / `Disable`, scan summary, `GetBundleSplits`, `FindBundleForAsset`, the bundle/asset indices.
- `.../ContentManager/DataStructures/ContentPackType.cs`: the `Core` / `DLC` / `Mod` enum.
- `Assets/Code/Libraries/Common/Code/Modding/ModManager.cs`: `EnsureModsAreActive` (three-phase async activation), `DiscoverModAssetReferences`.
- `Assets/Code/Screens/Common/Settings/ModSettings.cs`: `ToDefault()` resetting only Mod packs.
- `.../ContentManager/AssetDirectoryDescriptor.cs`: the resolve fallback chain (generated splits → custom-bundle index → file system).
- `.../ContentManager/AssetConfiguration.cs`: active-pack iteration order (Mods → DLC → Core).
- `.../ContentManager/Resolvers/AssetDescriptorResolver.cs` and `.../Processors/Load/JsonDeserializerProcessor.cs`: `$next` handling.
- `.../ContentManager/Editor/ContentManagerInspector.cs`: the editor Content Pack view.
