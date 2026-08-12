# Xenonauts 2 Modding Wiki

Welcome to the modding guide for Xenonauts 2! This wiki covers everything you need to know about creating and managing mods for the game.

## Quick Start -- What do you want to do?

| I want to... | Start here |
|---|---|
| **Tweak game balance** (damage, HP, costs) | [[Data Mod Tutorial\|xenonauts-2-tutorial-content]] then [[Difficulty & Balance\|content-difficulty]] |
| **Add new weapons, armor, or items** | [[Data Mod Tutorial\|xenonauts-2-tutorial-content]] then [[Adding Weapons & Ammo\|content-weapons]] |
| **Add research or engineering projects** | [[Data Mod Tutorial\|xenonauts-2-tutorial-content]] then [[Research & Engineering Projects\|content-adding_projects]] |
| **Modify soldier stats** | [[Data Mod Tutorial\|xenonauts-2-tutorial-content]] then [[Modifying Soldiers & Stats\|content-soldiers]] |
| **Make mods that don't conflict with other mods** | [[JSON Patching & Mod Compatibility\|content-json-patching]] |
| **Add reinforcements, mission loadouts, or objectives** | [[Data Mod Tutorial\|xenonauts-2-tutorial-content]] then [[Mission Scripting\|content-missions]] |
| **Write C# code mods** | [[Code Mod Tutorial\|xenonauts-2-tutorial-code]] then [[Working with the GameAPI\|code-modding-gameapi]] |
| **Understand how the game works** | [[High Level Lifecycle\|high-level-lifecycle]] then [[ECS Components & Archetypes\|x2-101-ecs-components-archetypes]] |

## Getting Started

New to modding Xenonauts 2? Start here:

- **[[Data Mod Tutorial|xenonauts-2-tutorial-content]]** -- Create your first content-only mod (no coding required)
- **[[Code Mod Tutorial|xenonauts-2-tutorial-code]]** -- Build mods with custom C# code and Harmony patching
- **[[Mod Definition|mod-definition]]** -- Manifest format, mod structure, and load order
- **[[Debugging|debugging]]** -- Log files, troubleshooting, and debugging tools

## How Templates Work

Templates are the core data format -- every game entity is a JSON template file. Essential reading for all modders:

- **[[Template Structure & Inheritance|templates-overview]]** -- How templates, components, and Parent inheritance work
- **[[Asset Paths & Naming|asset-structure]]** -- Asset type directories and naming conventions

## Data Modding Guides

Step-by-step guides for common modding tasks:

- **[[Adding Weapons & Ammo|content-weapons]]** -- GC/ST templates, fire modes, ammo types
- **[[Modifying Soldiers & Stats|content-soldiers]]** -- Stat ranges, profiles, actor hierarchy
- **[[Research & Engineering Projects|content-adding_projects]]** -- Prerequisites, effects, and project types
- **[[Difficulty & Balance|content-difficulty]]** -- Difficulty settings, presets, and scaling
- **[[Mission Scripting|content-missions]]** -- Reinforcements, mission loadouts, and objectives (data + code mods)
- **[[JSON Patching & Mod Compatibility|content-json-patching]]** -- Compose field-level edits so multiple mods can change the same file without clobbering each other
- **[[Common Modding Recipes|modding-recipes]]** -- Index of all guides plus quick recipes

## Understanding the Game

Architecture overviews for when you need to go deeper:

- **[[High Level Lifecycle|high-level-lifecycle]]** -- Main Menu, Strategy, Ground Combat flow
- **[[Content Manager & Asset Loading|content-manager-usage]]** -- How assets are loaded and resolved
- **[[Content Packs & AssetBundle Loading|content-pack-loading]]** -- Pack lifecycle, custom-named bundles, and migration off the old AssetBundle manifest
- **[[Strategy Screen Systems|x2-101-strategy-screen-systems]]** -- Base management, research, manufacturing
- **[[Ground Combat Systems|x2-101-ground-combat-screen-systems]]** -- Tactical combat mechanics
- **[[ECS Components & Archetypes|x2-101-ecs-components-archetypes]]** -- Entity system structure

## Code Modding

For C# modders who want to add custom systems, subscribe to events, or patch game methods:

- **[[Working with the GameAPI|code-modding-gameapi]]** -- Calling the ~656 public game methods
- **[[Working with Events|code-modding-events]]** -- Subscribing to Reports, Commands, and lifecycle events

## Reference

API and type catalogs:

- **[[GameAPI Reference|gameapi-reference]]** -- All public game methods
- **[[Event Reference|event-reference]]** -- Events, reports, and commands
- **[[Component Reference|component-reference]]** -- All ECS component types
- **[[Effects Reference|effect-reference]]** -- All entity effect types
- **[[Prerequisites Reference|prerequisite-reference]]** -- All prerequisite types
- **[[Selectors Reference|selector-reference]]** -- All entity selector types
- **[[Technical Design|technical-design]]** -- Type serialization, difficulty system, save/load internals

## Artitas ECS Framework

Xenonauts 2 uses a custom in-house ECS framework named Artitas. Deep reference for code modders:

- **[[Introduction]]** -- What ECS is and how Artitas works
- **[[Concepts]]** -- World, Family, Matcher, Filter, Template, Archetype
- **[[Design-Patterns]]** -- Reactive programming and event handling patterns
- **[[Artitas FAQ|Artitas_FAQ]]** and **[[Common Mistakes|Common-Mistakes]]**

## Need Help?

- Check the **[[Debugging|debugging]]** guide for troubleshooting
- Review **[[Common Mistakes|Common-Mistakes]]** to avoid pitfalls
- Refer to **[[Technical Design|technical-design]]** for deep technical details
- See the **[[Changelog]]** for what changed in recent game versions

Happy modding!
