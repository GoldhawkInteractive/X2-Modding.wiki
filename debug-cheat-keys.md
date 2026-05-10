# Debug Cheat Keys (Ground Combat)

Reference for every keyboard shortcut and panel button exposed by `DebugCheatPanelFragment` (Ground Combat) plus the global test-crash shortcut from `XenonautsDebugCommandSystem`.

These shortcuts are **developer / QA tools**, not features. They only exist when the appropriate launch flags are present.

## Activation

Launch the game with:

| Flag | Required for |
|------|--------------|
| `-cheatmode` | Sets `XenonautsConstants.CheatMode = true`. Required for every shortcut on this page **except** opening the panel. |
| `-showDebugUI` | Sets `XenonautsConstants.ShowDebugUI = true`. Required (with `-cheatmode`) to open the panel itself with **H**. |

On Steam: right-click the title in your library -> Properties -> Launch Options. Recommended for development:

```
-cheatmode -showDebugUI
```

See [[Debugging|debugging]] for the full list of command-line flags.

## Targeting Conventions

Several shortcuts target an entity. The panel uses two different selection rules -- it is easy to mix them up:

- **"Entity under the cursor"** -- resolved from a `GCPickingReport` attached to the keyboard event. Whichever combatant or interactive item the mouse is hovering at the moment of the keypress. Used by **M / N / U / K / ;** and **Shift+B**.
- **"Last selected"** -- the panel's `_lastSelected` field. Updated whenever:
  - a `SelectedCombatant` component is added to the active player,
  - (Editor only) the Unity Selection changes to a GameObject with `EntityViewScript` or `EntityLifecycleController`.
  - Used by **T / Shift+T / Shift+R / Y**.

If a shortcut "does nothing", first check that the cursor is over a valid entity, or that the right unit is selected.

## Panel Toggle

| Shortcut | Effect | Requires |
|----------|--------|----------|
| **H** | Toggle the Ground Combat debug cheat panel (`DebugCheatPanelFragment`). | `ShowDebugUI` (`-showDebugUI`). Cheat mode not required to open, but most panel buttons call gameplay hacks that mods may flag. |

## Cheat Keys (CheatMode required)

All shortcuts below require `-cheatmode`. The panel itself does **not** need to be visible -- the fragment subscribes to keyboard input as long as it is loaded into the screen.

### Damage / Stat Manipulation

| Shortcut | Target | Effect |
|----------|--------|--------|
| **M** | Cursor | Set HP to maximum on the entity under the cursor. Toast: `<name> HP to max=<value>`. |
| **N** | Cursor | Set HP to 25% of max (preserves max). |
| **Shift+N** | Cursor | Set HP to 50% **and reduce max to 75%** (simulates a wounded unit with permanently lower ceiling). |
| **U** | Cursor | Same as **M** (max HP), but raises both current and max if differently mutated. |
| **Shift+U** | Cursor | Add 1000 to HP min/current/max -- useful for "unkillable" testing. |
| **T** | Last selected | Set TU to maximum. |
| **Shift+T** | Last selected | Add 1000 TU. |
| **Ctrl+T** | All combatants | Set TU to maximum on every combatant in the world. Toast: `Max TU for ALL combatants`. |
| **K** | Cursor | Kill (HP to minimum) the entity under the cursor. |
| **Shift+K** | Cursor | Knock out: 50% HP, stun set just above HP so they go unconscious. |
| **Ctrl+Shift+K** | Cursor | "Nearly knocked out" -- stun is set 1 below the threshold so a follow-up smoke / stun attack will finish them. Useful for repro'ing stun-attack behaviour. |
| **Shift+R** | Last selected | Set the active weapon's loaded ammo to max shots. |
| **Shift+B** | Cursor | Cycle bleed wounds on a `Bleedable` combatant: 0 -> 1 -> 2 -> 3 -> 0. |

### Mission / Objective Cheats

| Shortcut | Effect |
|----------|--------|
| **B** | Print the active mission's full state (`GCCrashLoggingSystem.MissionStateToString`) to the log via `Debug.LogWarning`. No-op if no mission is active. |
| **Ctrl+F** | Interact with all `MissionTargetGroup` entities (using the last-active local player), then **CheatWin all `ICheatWin` objectives**, then end the turn so objectives re-evaluate. Standard "win this mission now" shortcut. |
| **Ctrl+Shift+V** | If the active mission is a **VIP rescue**, transports every human-team combatant into the extraction region and queues a `MovedToReport`. Otherwise kills all conscious aliens (same as the panel's "Kill All" button). |
| **Ctrl+Shift+M** | Stun every VIP (friendly + enemy) on the field, then kill every alien. Used to skip to mission-end conditions where VIP survival matters. |

### Movement / Possession

| Shortcut | Effect |
|----------|--------|
| **Y** | Teleport the last-selected actor to the tile under the cursor. Requires the actor to be `MemberOfOnBoard` and the cursor to have a successful pick. |
| **;** (Semicolon) | Take control of the entity under the cursor: the active turn-owner player becomes its controller. Only valid for entities accepted by the `Combatant` archetype. |

### Visualization / Rendering Toggles

| Shortcut | Effect |
|----------|--------|
| **Alt+L** | Toggle visibility of every wall (`Layer.Divider` entities). Iterates `World.EntityManager` so it is O(N) -- expect a frame hitch on large maps. |
| **Shift+C** | Toggle the Ground Combat camera lock (`GroundCombatCameraSystem.DebugCameraLocked`). Freezes keyboard / edge-pan camera input so you can debug rendering without the camera drifting. Toast confirms `LOCKED (debug)` / `unlocked`. |
| **O** | Toggle `BoardProbe.ENABLE_CORNER_PEEKING`. Logs the new state. Affects line-of-sight resolution against corner cover. |
| **P** | Switch `Bresenhams.TYPE` between `Tile` and `Cell`. Logs the new value. |
| **Shift+P** | Toggle `Time.timeScale` between `0.2` (slow-mo) and `1.0`. |
| **J** | Toggle `StraightProjectile.REVERSE_SHOT_RESOLVEMENT`. Logs `normal` / `reverse`. Used to diagnose shot-resolution ordering bugs. |
| **[** (LeftBracket) | Switch the GC board's attacker-adjacent-cover finder to `ConnectedAdjacentCoverFinder`. Logs the change. |
| **]** (RightBracket) | Switch back to plain `AdjacentCoverFinder`. Logs the change. |

### Debugger / Crash

| Shortcut | Effect |
|----------|--------|
| **F10** | `Debug.Break()` -- pause the Unity Editor on the next frame. Only useful in-Editor; ignored in player builds. |
| **Ctrl+Shift+Alt+Q** | Throws `new Exception("Test Crash")` from `XenonautsDebugCommandSystem`. Used to verify crash reporting / `GCCrashLoggingSystem` output. **Crashes the application.** |

## Panel Button Reference

When the panel is open, the following controls are available. Most have a 1:1 keyboard equivalent above.

### "Global" group

| Button | Effect |
|--------|--------|
| **Max TU** | `UseMaxTu(_lastSelected)` -- TU to max on the last selected entity. |
| **Max HP** | `UseMaxHp(_lastSelected)` -- HP to max on the last selected entity. |
| **Kill** | HP to minimum on `_lastSelected`. |
| **Kill All** | Kill every conscious alien-team combatant. |
| **Stun All** | Set stun to minimum on every alien-team combatant. |
| **Reload** | Refill the loaded ammo on `_lastSelected`'s active item. |
| **Toggle Wall Hide** | Same as **Alt+L** keyboard shortcut. |
| **Reset / Refresh / Save / Restore Seed** | Manipulate `Constants.RNG`. *Refresh* re-displays the current seed; *Reset* re-seeds from `Time.realtimeSinceStartup`; *Save* snapshots the seed into the panel's buffer; *Restore* replays the saved snapshot. |
| **Seed / Times / MTI inputs** | Live edits to the three uint slots of the RNG state (`Constants.RNG.Serialize()`). The panel ignores invalid input without feedback. |

### Visualization sub-panels

The sub-panel tabs (LosFow / Natures / AI / Fol) drive `BoardValueVisualizationSystem` and friends. Switching tabs activates the matching system (`GCVisualizationSightSystem`, `GCVisualizationNatureSystem`, `GCVisualizationAISystem`, `GCVisualizationLightSystem`) and disables the others.

| Sub-panel | Notable controls |
|-----------|------------------|
| **LosFow** (Sight) | *Reveal All*, *Reset All*, *Reset FOW*, *Reset Shroud*, *Toggle Tile Visibility*, *Toggle FOW*. Player + combatant dropdowns scope the visualization to a specific actor. |
| **Natures** | Nature-type dropdown + visualization-mode dropdown. Drives `GCVisualizationNatureSystem`. |
| **AI** | Actor / layer / mood dropdowns + *Trigger AI Turn Start*, *Actor Turn Trigger*, *Toggle Debug AI Behaviour* (which xors `SightingStateModelVisibilitySystem.Modes.RevealAll`). |
| **Fol** (Light) | Drives `GCVisualizationLightSystem` against the selected player. |

The shared **Hide / Show Debug Tiles** button toggles the active visualization system's enabled flag and re-labels itself.

## Source Files

- `Assets/Code/Screens/GroundCombat/UI/Fragments/Debug/DebugCheatPanelFragment.cs` -- panel + `HandleKeyboardInput` subscriber (every shortcut except **Ctrl+Shift+Alt+Q**)
- `Assets/Code/Screens/Common/Systems/XenonautsDebugCommandSystem.cs` -- the test-crash shortcut
- `Assets/Code/Screens/Common/XenonautsConstants.cs` -- `CheatMode`, `ShowDebugUI`, `-cheatmode` / `-showDebugUI` parsing
- `Assets/Code/Screens/GroundCombat/Systems/Debugging/` -- visualization systems referenced by the panel sub-tabs
