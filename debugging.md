# Debugging Mods

This guide covers the tools and techniques available for debugging Xenonauts 2 mods, from reading log files to attaching a debugger.

## Log File Locations

Xenonauts 2 stores its profile data (saves, settings, logs, mods) under Unity's `Application.persistentDataPath` for the game. Because Unity manages this location, the path is fixed by the OS and is no longer affected by OneDrive/Dropbox redirection of the Documents folder.

| Platform | Path |
|----------|------|
| Windows | `C:\Users\{User}\AppData\LocalLow\Goldhawk Interactive\Xenonauts 2\` |
| macOS | `~/Library/Application Support/Goldhawk Interactive/Xenonauts 2/` |
| Linux | `~/.config/unity3d/Goldhawk Interactive/Xenonauts 2/` |

When running from the Unity Editor, the suffix `-Editor` is appended (e.g. `.../Xenonauts 2-Editor/`) so editor and standalone profiles never collide. The path can still be overridden via `-localGameFolder={path}` (alias `-gameSaveFolder={path}`) on the command line.

> **Migration from earlier versions.** Profiles used to live under `Documents/My Games/Xenonauts 2/` (or, briefly, `[persistentDataPath]/My Games/Xenonauts 2/`). On first launch after upgrading, the game copies any unmigrated `Saves/`, `Logs/`, `Settings/`, `Recordings/`, `BugReports/`, and `Mods/` content from those legacy roots into the new path. Each successfully migrated source folder gets a `.migrated` marker so it is never revisited, and a `.migration` log is appended to the destination. Newer-wins: existing destination files are only overwritten if the source copy is more recent. See `Constants.Folders.Migration` for details.

Within the profile folder the relevant subdirectories are:

| Subdirectory | Contents |
|--------------|----------|
| `Logs/` | The rolling log file `output.log` and up to 5 backups |
| `Mods/` | Local (non-Workshop) mod content packs |
| `Settings/` | User settings including mod configuration |
| `Saves/` | Save game files |
| `BugReports/` | Generated bug report bundles |
| `Recordings/` | Gameplay recordings |

The primary file to check is **`Logs/output.log`**. This is where all game logging ends up when file logging is active.

Unity's own `Player.log` is written by the engine (independent of log4net) and captures `Debug.Log` / `Debug.LogError` output -- useful if the game crashes before log4net initializes. On Windows and Linux it lives in the same root as the profile data above (since both use `Application.persistentDataPath`); on macOS Unity writes it to `~/Library/Logs/Goldhawk Interactive/Xenonauts 2/Player.log` instead.

## Logging System

Xenonauts 2 uses [log4net](https://logging.apache.org/log4net/) for all structured logging. The configuration is loaded from `Assets/Configuration/log4net.xml` relative to the game's install directory.

### Log Levels

The log4net levels available (from most verbose to least) are:

`ALL` > `FINEST` > `VERBOSE` > `FINER` > `TRACE` > `FINE` > `DEBUG` > `INFO` > `NOTICE` > `WARN` > `ERROR` > `SEVERE` > `CRITICAL` > `ALERT` > `FATAL` > `EMERGENCY` > `OFF`

In practice, the game code primarily uses `Debug`, `Info`, `Warn`, `Error`, and `Fatal`.

### Log Appenders

The game configures three log appenders:

1. **RollingFileAppender** -- writes to `{ProfileFolder}/Logs/output.log`. The file rolls over at 10 MB, keeping up to 5 backups. The output format includes a timestamp, level, source file, and line number:
   ```
   2025-01-15 14:30:22,123 [ERROR] (ModManager.cs:161)
   [Mod] Error during harmony patch application for mod My Mod - Assembly: MyMod.dll
   ```

2. **UnityLogAppender** -- forwards log events to Unity's console (`Debug.Log`, `Debug.LogWarning`, `Debug.LogError`). Useful when running in the Unity Editor.

3. **AnalyticsLogAppender** (release builds only) -- forwards `ERROR` and above to the crash/analytics system.

### Build Configuration Differences

The logging thresholds vary by build type:

| Build | Root Level | File Appender | Unity Appender |
|-------|-----------|---------------|----------------|
| Development | `INFO` | `ALL` | `ALL` |
| Editor | `ALL` | `INFO` | `INFO` |
| Release | `OFF` | `OFF` | `OFF` |
| Release with Errors | `ERROR` | `ERROR` | `ERROR` |

**Important for modders:** In a standard Steam release build, all logging is turned **OFF** by default. To enable logging for debugging your mod, you can edit the `log4net.xml` file in the game's install directory. Change the thresholds to `INFO` or `ALL`:

```xml
<root>
  <level value="INFO" />
</root>
<!-- ... -->
<appender name="RollingFileAppender" type="log4net.Appender.RollingFileAppender">
  <threshold value="INFO"/>
  <!-- ... -->
</appender>
```

After editing, restart the game. Logs will appear in `output.log`.

### Toggling Log Output at Runtime

Press **F8** during gameplay to cycle through logging modes (handled by `CommonDebugSystem`):

| Mode | Unity Console | File |
|------|--------------|------|
| `All` | Original threshold | Original threshold |
| `File` | ERROR only | Original threshold |
| `None` | ERROR only | ERROR only |

This is useful for temporarily silencing console spam without restarting the game.

### Logging in Your Mod Code

Follow the same pattern used throughout the codebase to get a logger for your classes:

```csharp
using log4net;
using System.Reflection;

public class MyModSystem {

    private static readonly ILog Log = LogManager.GetLogger(MethodBase.GetCurrentMethod().DeclaringType);

    public void DoSomething() {
        if (Log.IsInfoEnabled) Log.Info("[MyMod] Doing something...");
        if (Log.IsWarnEnabled) Log.WarnFormat("[MyMod] Unexpected value: {0}", someValue);
    }
}
```

The `IsXxxEnabled` guard checks are a performance convention used throughout the codebase -- they avoid formatting log strings when that log level is disabled.

## Common Errors

### Mod Does Not Appear in the Mod List

- Verify your `manifest.json` is valid JSON and sits one folder level deep inside the `Mods/` directory.
- The `$type` fields must be exactly `"Common.Content.DataStructures.ContentPackManifest"` and `"Common.Content.DataStructures.VersionedAsset"`.
- Check `output.log` for exceptions during mod discovery (search for `[Mod]`).

### JSON Parse Errors

Template parse failures typically show up in the log as `fsResult` or `ContentRuntimeException` messages. Common causes:

- Missing or extra commas in JSON.
- Incorrect `$t` (type hint) values.
- Incorrect compressed asset reference format (see [Asset Reference Path Format](content-manager-usage.md#asset-reference-path-format-compressed-format)).
- Using the wrong screen code (e.g. `ST-::-` for a Ground Combat asset that should be `GC-::-`).

### Missing Assets / Failed to Resolve

If you see `"Passing the path ... produced the following errors"` or a `ContentRuntimeException` about resolution failure:

- Verify the relative path matches the actual file path within the content pack's folder structure.
- Check that the screen code matches the screen subdirectory the asset lives under.
- Ensure the asset type matches what the code expects (e.g. `ar_Template` for templates, `ar_Sprite` for sprites, `ar_GameObject` for prefabs).

### Harmony Patch Errors

When a mod assembly's Harmony patches fail to apply, the log will show:

```
[Mod] Error during harmony patch application for mod {ID} - Assembly: {AssemblyName}
```

This is a warning, not a fatal error -- the mod continues loading but the failed patches will not be active. Check that your `[HarmonyPatch]` attributes target methods that actually exist in the current game version.

### Assembly / Type Loading Errors

If your mod assembly references types that do not exist or have changed signatures:

```
[Mod] Error scanning assembly for types for mod {ID} - Assembly: {AssemblyName}
```

This usually means a game update changed the API your mod depends on. Recompile your mod against the current game assemblies.

## Debug Modes and Flags

### DeveloperMode

`DeveloperMode` is a boolean flag on `ModSettings` that can be toggled from the **Mod Menu** in the Main Menu (via the developer mode toggle button). When enabled, it signals to the game that the user is a mod developer. The current effect is primarily a UI flag for the mod management screen.

### CheatMode (Command-Line)

Launch the game with the **`-cheatmode`** command-line argument to enable cheat mode. This sets `XenonautsConstants.CheatMode = true` and unlocks:

- The **Debug Cheat Panel** in Ground Combat (press **H** to toggle when `ShowDebugUI` is also active).
- Additional debug keyboard shortcuts in Ground Combat (see below).
- A forced crash shortcut (**Ctrl+Shift+Alt+Q**) for testing crash reporting.

### ShowDebugUI (Command-Line)

Launch with **`-showDebugUI`** to enable debug UI overlays. This sets `XenonautsConstants.ShowDebugUI = true` and is required for the Ground Combat debug cheat panel (**H** key).

### Other Command-Line Arguments

| Argument | Effect |
|----------|--------|
| `-showFPS` | Enables the FPS counter overlay |
| `-debugAI` | Enables AI debug logging and visualization |
| `-localGameFolder={path}` | Overrides the profile/save folder location |
| `-gameSaveFolder={path}` | Alias for `-localGameFolder` |
| `-startScreen={screen}` | Overrides the screen loaded on start. Value is a `GameScreens` name: `MainMenu`, `GroundCombat`, `Strategy`, or `Loading` (`Loading` requires a save game) |
| `-parameters={ref}` | Loads a screen parameter file given in asset reference condensed format, e.g. `-parameters=GC-::-missions/my_mission`. Takes priority over the editor selector |

To use these on Steam: right-click the game in your Steam library, go to Properties, and add the arguments to the Launch Options field.

## Built-In Debug Systems

The game includes several debug systems that provide runtime inspection capabilities. These are primarily useful when running in the Unity Editor but the underlying entity hierarchy is also present in builds.

### DebugSystem (Entity Inspector)

`DebugSystem` (from `Artitas.Unity.Debugger`) creates a Unity GameObject hierarchy mirroring the ECS world. Under a root object called **"Entity Debug"** in the scene, you will find:

- **World {Name}** -- the world root
  - **Systems** -- all registered systems as child GameObjects (with `SystemViewScript` for inspection)
  - **Entities** -- all entities as child GameObjects (with `EntityViewScript` showing components)
  - **Families** -- all registered families
  - **Archetypes** -- debug archetype families

Each entity's debug GameObject is updated periodically, caching component data for inspector display. This is invaluable for understanding what components exist on an entity at runtime.

### CommonDebugSystem

`CommonDebugSystem` extends `DebugSystem` and adds:

- **F8** to toggle logging modes (All / File / None).

### GCDebugSystem (Ground Combat)

`GCDebugSystem` extends `CommonDebugSystem` and registers additional debug visualizations:

- **Sight visualization** (field of view overlay)
- **Nature / biome visualization**
- **AI visualization** (movement values, decision weights)
- **Light visualization**

These are toggled via keyboard shortcuts when CheatMode is active.

### StrategyDebugSystem (Strategy)

`StrategyDebugSystem` registers Strategy and Common archetypes with the debugger and includes `MissionDebugSystem`, which creates a debug hierarchy for missions and their activities. In the Unity Editor, you can inspect mission state, owner, and activities through the "Missions" child under the World debug object.

### Ground Combat Debug Cheat Panel

When both `-cheatmode` and `-showDebugUI` are active, pressing **H** in Ground Combat opens the debug cheat panel (`DebugCheatPanelFragment`). This panel provides shortcuts for:

- Spawning units
- Modifying health / TUs
- Toggling fog of war
- Triggering mission events
- Breaking into the debugger (**F10**)

For the full list of keyboard shortcuts and panel buttons, see **[[Debug Cheat Keys|debug-cheat-keys]]**.

## Attaching a Debugger

If your mod includes compiled C# assemblies, you can attach a debugger to the running game.

### Visual Studio

1. Build your mod DLL with debug symbols (`.pdb` file) and place both in your mod's content pack folder.
2. Launch Xenonauts 2.
3. In Visual Studio, go to **Debug > Attach to Process** (Ctrl+Alt+P).
4. Find and select the `Xenonauts2.exe` (or `Unity` if running in the editor) process.
5. Set breakpoints in your mod code. The debugger will hit them when the game executes that code.

### JetBrains Rider

1. Build your mod DLL with debug symbols.
2. Launch Xenonauts 2.
3. In Rider, go to **Run > Attach to Process**.
4. Select the game process from the list.
5. Rider will load symbols from your `.pdb` and breakpoints will work.

### Unity Editor (for Development Builds)

If you have access to the Unity project:

1. Open the project in Unity.
2. Attach your IDE's debugger to the Unity Editor process.
3. Enable your mod in the mod menu.
4. Play the game in the editor -- breakpoints in both game code and mod code will be hit.

**Tip:** Include your `.pdb` file alongside your `.dll` in the mod folder. Without it, the debugger cannot map execution back to your source code.

## Tips for Efficient Debugging

- **Enable file logging first.** Before anything else, edit `log4net.xml` to enable `INFO`-level logging to the rolling file appender. Most issues are diagnosable from the log alone.

- **Search for `[Mod]` in the log.** The `ModManager` and `Mod` classes prefix their log messages with `[Mod]`, making it easy to filter for mod-related events (enabling, disabling, Harmony patches, lifecycle errors).

- **Use the content tutorial's folder structure.** If your mod's template files are not being picked up, compare your folder structure against the base game's `Assets/Assets/xenonauts/` directory. The relative path within your content pack must mirror the base game's structure for overrides to work. Remember that template files are internalized -- unzip `moddable_content.zip` in the `xenonauts` folder to see the original directory structure.

- **Test one change at a time.** When iterating on template changes, modify a single file, restart the game, and verify the change took effect before moving on.

- **Check asset resolution.** At `INFO` log level, the ContentManager logs which file a descriptor resolved to. Look for messages like `"Found an AssetLoad Field: ..."` and `"Queued: ..."` to verify your assets are being discovered.

- **Validate JSON before loading.** Use a JSON validator (e.g. [jsonlint.com](https://jsonlint.com/)) to catch syntax errors before launching the game.

- **Use `-cheatmode -showDebugUI` during development.** These flags cost nothing in terms of gameplay and give you access to the debug panel and additional shortcuts.

- **Hot-reloading is not supported.** Template changes require a game restart (or at minimum a screen transition that triggers a reload). Plan your test cycles accordingly.

### References

- `GameLogger.cs` -- logging configuration and runtime toggle (`ToggleThroughLogging`)
- `log4net.xml` -- log4net XML configuration (located at `Assets/Configuration/log4net.xml` relative to install)
- `Constants.cs` -- `Constants.Folders.Local/Save/Logs/ExternalMods/...` profile path helpers and `Constants.Folders.Migration` legacy-folder migration
- `ModManager.cs` / `Mod.cs` -- mod discovery, loading, enabling, and Harmony patching
- `ModSettings.cs` -- `DeveloperMode` flag
- `XenonautsConstants.cs` -- `CheatMode`, `ShowDebugUI`, command-line arguments (including `-localGameFolder` / `-gameSaveFolder`)
- `CommonDebugSystem.cs` -- F8 logging toggle
- `GCDebugSystem.cs` -- Ground Combat debug visualizations
- `DebugCheatPanelFragment.cs` -- Ground Combat cheat panel (H key)
