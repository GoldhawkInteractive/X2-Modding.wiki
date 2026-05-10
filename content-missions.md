# Mission Scripting: Reinforcements, Loadouts & Objectives

This guide covers three mission-scripting subsystems in Xenonauts 2: **enemy reinforcements**, **mission-context loadouts**, and **mission objectives**. It assumes you have read the [[Data Mod Tutorial|xenonauts-2-tutorial-content]] and understand [[How Templates Work|templates-overview]].

> **Mod surface per subsystem.** Reinforcements are a data-mod feature. Mission-context loadouts are data-mod with optional code overrides. Mission objectives are code-first: the engine binds objectives to mission *type* via a polymorphic C# class (`ObjectiveConfig`), not via JSON. Section 3 covers the code-mod extension paths.

---

## Subsystem Map

| Subsystem                               | Mod type | Primary entry point                                  |
| --------------------------------------- | -------- | ---------------------------------------------------- |
| Reinforcements                          | Data mod | `Reinforcements` array on a mission definition JSON  |
| Per-combatant loadout (in spawn tables) | Data mod | `loadout` field on each entry of a mission-crew JSON |
| Soldier loadout profiles                | Data mod | `template/strategy/loadout_profiles/{NAME}.json`     |
| Default profile selection logic         | Code mod | `IDefaultLoadoutProfileStrategy`                     |
| Custom mission objective                | Code mod | Subclass `Objective` and/or `ObjectiveConfig`        |
| New mission type                        | Code mod | Subclass `MissionDefinition` + `ObjectiveConfig`     |

> **Note on `$type` vs `$t`.** Snippets in this guide use the full `$type` key for readability where it would help you understand the type. The shipped game data uses the abbreviated `$t` form (e.g. `"$t": "MissionEveryXRoundPq"`). Both forms work at runtime. See [[Technical Design|technical-design#type-serialization-and-the-t--type-system]] for the full mapping.

---

# Part 1: Reinforcements (Data Mod)

## 1.1 How Reinforcements Work

Each mission definition (in `Assets/xenonauts/data/strategy/mission_definitions/`) carries a `Reinforcements` array. Each entry in that array is a `SpawnRule`. At ground combat start, the mission's `ObjectiveConfig.Reinforcements` field receives that list, and `ReinforcementsSystem` evaluates each rule per round and on relevant events.

A `SpawnRule` has six fields (defined in `Assets/Code/Screens/GroundCombat/Components/MissionComponents.cs`):

| Field          | Type                           | Default                    | Purpose                                                                                                 |
| -------------- | ------------------------------ | -------------------------- | ------------------------------------------------------------------------------------------------------- |
| `Repeating`    | bool                           | `false`                    | If `true`, the rule re-fires every time its prerequisite passes; if `false`, fires once and is consumed |
| `Pan`          | bool                           | `true`                     | Camera pans to the spawn location                                                                       |
| `SpawnFXType`  | enum                           | `None`                     | Visual on spawn: `None`, `Teleport`, `Explosion`                                                        |
| `RevealRadius` | float                          | `1.5`                      | Squares of fog-of-war reveal around the spawn                                                           |
| `Prerequisite` | `IPrerequisite`                | `MissionRoundPrerequisite` | The condition that gates the spawn                                                                      |
| `Spawner`      | `IReference<PlayerSpawnTable>` | empty                      | Dictionary of `{faction → mission-crew template producer}`                                              |

When a rule's prerequisite passes, the system resolves each entry in `Spawner.value` (one per faction, e.g. `"alien"`), instantiates the referenced crew template, and fires `SpawnCombatantCommand` for each combatant in that crew. Each combatant lands in the named map region (`spawnRegionTarget`) with the configured FX.

## 1.2 SpawnRule JSON Schema

The example below is modeled after `Assets/xenonauts/data/strategy/mission_definitions/eliminate_vip/eliminate_vip^cleaner.json`, with paths in mod style. The mission has two waves: a single wave that fires once on round 10, then a repeating wave that fires every 3 rounds starting round 13.

```json
"Reinforcements": [
    {
        "Repeating": false,
        "Pan": true,
        "SpawnFXType": "None",
        "RevealRadius": 1.5,
        "Prerequisite": {
            "Rounds": 99,
            "StartingRound": 10,
            "IsModifiedByMissionTimersCampaignSetting": true,
            "Variant": "Cost",
            "$type": "Xenonauts.GroundCombat.Data.Prerequisites.MissionEveryXRoundPrerequisite"
        },
        "Spawner": {
            "Value": {
                "value": [
                    {
                        "Key": "alien",
                        "Value": {
                            "$content": "components/reinforcements_cleaner_cell.json",
                            "$type": "Common.Content.AssetReference`1[[Common.Content.ITemplateProducer,...]]"
                        }
                    }
                ]
            }
        }
    },
    {
        "Repeating": true,
        "Pan": true,
        "SpawnFXType": "None",
        "RevealRadius": 1.5,
        "Prerequisite": {
            "Rounds": 3,
            "StartingRound": 13,
            "IsModifiedByMissionTimersCampaignSetting": true,
            "Variant": "Cost",
            "$type": "Xenonauts.GroundCombat.Data.Prerequisites.MissionEveryXRoundPrerequisite"
        },
        "Spawner": {
            "Value": {
                "value": [
                    {
                        "Key": "alien",
                        "Value": {
                            "$content": "components/reinforcements_cleaner_cell_large.json",
                            "$type": "Common.Content.AssetReference`1[[Common.Content.ITemplateProducer,...]]"
                        }
                    }
                ]
            }
        }
    }
]
```

> **Path prefix convention for mods.** Write asset references in your mod files without any content-pack prefix. A bare path like `components/reinforcements_cleaner_finale.json` is correct. The engine resolves references by mod priority order, so prefixing bypasses that order.
> 
> **For `Parent` overrides, use `$next-:-`.** When your mod overrides a base-game file at the same path, the `Parent` field has to point at the version of this file that isn't your override, or the resolver hits a circular self-reference. Write `"$next-:-<path>"` to mean: skip your own pack and find this in the next-priority pack. The `NEXT = "$next"` sentinel lives in `Common/Code/Assets/ContentManager/Descriptors/AssetDescriptor.cs`; `AssetDescriptorResolver.cs` walks the active content packs and skips every pack up to and including the one that loaded the file. `$next` handles chained overrides correctly: each mod's `$next` lands on whichever pack comes next in priority, base game or otherwise. Hardcoding `xenonauts-:-` skips intermediate mods. See [[Asset Paths & Naming|asset-structure]] and [[Template Structure & Inheritance|templates-overview]].

## 1.3 Trigger Prerequisites: The Four You'll Use Most

Reinforcement triggers reuse the [[prerequisite system|prerequisite-reference]]. Four prerequisite types cover the bulk of cases.

### MissionEveryXRoundPq (turn-cyclic)

Fires once at `StartingRound`, then repeats every `Rounds`. If `IsModifiedByMissionTimersCampaignSetting` is `true`, the player's `MISSION_TIMERS` difficulty setting offsets the start.

```json
{
    "Rounds": 3,
    "StartingRound": 6,
    "IsModifiedByMissionTimersCampaignSetting": true,
    "Variant": "Cost",
    "$type": "Xenonauts.GroundCombat.Data.Prerequisites.MissionEveryXRoundPrerequisite"
}
```

### StateComponentPq (entity-state condition)

Fires when a target entity has a state component matching a value. Common use: spawn reinforcements when something gets destroyed (a spawner gateway, a generator, a UFO door). The prerequisite applies to a specific entity, so it normally needs an `ADelegatePq` wrapper that selects the target entity. Fields:

- `Target` (string): the fully-qualified C# type name of the `IStateComponent` to read (e.g. `"Xenonauts.GroundCombat.Components.DamageStateComponent"`)
- `Value` (string): the expected state name (e.g. `"Destroyed"`, `"Damaged"`, `"Pristine"`)
- `Variant` (string): `"Cost"` or `"Unlocks"`

Bare form (must be wrapped to specify the entity it checks):

```json
{
    "Target": "Xenonauts.GroundCombat.Components.DamageStateComponent",
    "Value": "Destroyed",
    "Variant": "Unlocks",
    "$type": "Xenonauts.Strategy.Data.Prerequisites.StateComponentPrerequisite"
}
```

### LogicPq (combine prerequisites)

AND/OR-style combination. Use to require both turn-count *and* entity state, or either-or conditions. Operators: `Any`, `All`, `None`, `AtLeast`, `AtMost`, `Exactly`, `Not`.

```json
{
    "Operator": "All",
    "Number": 0,
    "Children": [
        { "...": "MissionEveryXRoundPq fragment" },
        { "...": "StateComponentPq fragment" }
    ],
    "Variant": "Cost",
    "$type": "Xenonauts.Strategy.Data.Prerequisites.LogicPrerequisite"
}
```

`Number` is used by `AtLeast`, `AtMost`, `Exactly`, and `Not`; ignored by `Any`/`All`/`None`.

### DiffSettingPq (difficulty gate)

Gates on a difficulty setting value. The prerequisite applies to the difficulty config entity, not to the mission, so it must be wrapped in an `ADelegatePq` with a `DiffConfigSe` selector that redirects evaluation. Fields:

- `DifficultySetting` (Record): a `{ Key, Value }` pair where `Key` references a difficulty-setting template and `Value` holds the threshold (e.g. `Reduced` for `EnemyQuantity`)
- `Quantifier` (enum): `Only`, `OrEasier`, or `OrHarder`
- `Variant` (string): `"Cost"` or `"Unlocks"`

Wrapped form (the form that actually appears in shipped data):

```json
{
    "Operator": "All",
    "Number": 0,
    "selector": { "$type": "Xenonauts.Strategy.Data.EntitySelectors.DifficultyConfigSelector" },
    "prerequisites": [
        {
            "DifficultySetting": {
                "Key": { "$content": "difficulty/setting/enemy_quantity" },
                "Value": { "$content": "Reduced", "$t": "EnemyQuantity" }
            },
            "Quantifier": "OrHarder",
            "Variant": "Unlocks",
            "$type": "Xenonauts.Strategy.Data.Prerequisites.DifficultySettingPrerequisite"
        }
    ],
    "Variant": "Unlocks",
    "$type": "Xenonauts.Strategy.Data.Prerequisites.ADelegatePrerequisite"
}
```

See the full [[Prerequisites Reference|prerequisite-reference]] for everything else.

## 1.4 Mission Crew Templates (the `Spawner` target)

The `Spawner` field references a *mission crew template*: a JSON producer that resolves to a list of combatant entries. These live in `Assets/xenonauts/data/common/template_producers/`:

- `mission_crews/cleaner/`, `mission_crews/ufos/`, `mission_crews/abduction/`, etc. (initial mission rosters)
- `components/reinforcements_*.json` (reinforcement-only spawn tables)

Each combatant entry in a crew template has these fields (see any `reinforcements_cleaner_*.json` for examples):

| Field               | Description                                                             |
| ------------------- | ----------------------------------------------------------------------- |
| `species`           | the species template key (e.g. `cleaner`, `sebillian`, `psyon`)         |
| `ethnicity`         | `default` for aliens on average, used to identify ethnicity by `human`  |
| `group`             | Faction / arbitrary grouping key                                        |
| `gender`            | `default`, `male`, `female`                                             |
| `rank`              | `soldier`, `elite`, `commander`, etc.                                   |
| `combatantMeta`     | comma-separated flags: `FullRecover`, `NoExperienceGain`, `NoMedalGain` |
| `quantity`          | `{"_min", "_val", "_max"}` range (use `_val` for fixed counts)          |
| `aiArchetype`       | e.g. `aggressive`, `defensive`                                          |
| `aiTactics`         | e.g. `goto_enemy_spawnzone`, `hold_position`                            |
| `spawnRegionTarget` | name of the map region to spawn in (e.g. `Spawn1`, `Spawn2`)            |
| `loadout`           | optional override `InventoryTemplate` reference (see Part 2)            |
| `recoverable`       | whether the player can recover the body on win                          |
| `randomizePortrait` | true to randomize visual portraits                                      |

Reinforcement crews set `combatantMeta: "FullRecover,NoExperienceGain,NoMedalGain"` so reinforcement units don't pollute the player's experience economy.

A minimal three-spawn crew (from `reinforcements_cleaner_cell.json`):

```json
{
    "version": "0.1.0",
    "asset": {
        "value": [
            {
                "Value": {
                    "species": "cleaner",
                    "ethnicity": "default",
                    "group": "default",
                    "gender": "default",
                    "rank": "soldier",
                    "combatantMeta": "FullRecover,NoExperienceGain,NoMedalGain",
                    "quantity": { "_min": 2.0, "_val": 2.0, "_max": 2.0 },
                    "aiArchetype": { "&v": "aggressive" },
                    "aiTactics": { "&v": "goto_enemy_spawnzone" },
                    "spawnRegionTarget": { "&v": "Spawn1" },
                    "loadout": false,
                    "recoverable": false,
                    "$type": "Xenonauts.GroundCombat.Data.MissionCombatantData"
                }
            }
            // ... two more entries pointed at Spawn2 and Spawn3 ...
        ]
    }
}
```

> **`Optional<T>` shorthand.** Several fields above are `Optional<T>` (`aiArchetype`, `aiTactics`, `spawnRegionTarget`, `loadout`). They accept the minimal form `false` (when not set) or `{"&v": value}` (when set), handled by `OptionalConverter` in `Assets/Plugins/Xenonauts/Artitas/Optional.cs`. The legacy form `{"Value": ..., "IsSet": ...}` still works for back-compat, but new mod files should prefer the `&v` shorthand. It matches what the shipped game's newer files use and keeps your JSON readable.

> **Spawn regions are map-defined.** `spawnRegionTarget: "Spawn1"` only works if the map has a region named `Spawn1`. Check the map's region list before referencing names.

## 1.5 Recipe 1: Add a 4th Wave to a Cleaner Ambush

Goal: make the existing `eliminate_vip^cleaner.json` mission send one additional, large reinforcement wave on round 20.

**Step 1.** Create a mod override for the mission file. In your mod, create:

```
template/strategy/mission_definitions/eliminate_vip/eliminate_vip^cleaner.json
```

with a parent reference back to the base file and the additional SpawnRule appended. The `Parent` uses the `$next-:-` sentinel so this override participates correctly in load-order chains:

```json
{
    "version": "0.1.0",
    "asset": {
        "Parent": {
            "$content": "$next-:-mission_definitions/eliminate_vip/eliminate_vip^cleaner.json",
            "$type": "Common.Content.AssetReference`1[[Artitas.Template,...]]"
        },
        "Reinforcements": [
            { "...": "(copy the two original SpawnRules from the base file)" },
            {
                "Repeating": false,
                "Pan": true,
                "SpawnFXType": "Teleport",
                "RevealRadius": 2.0,
                "Prerequisite": {
                    "Rounds": 99,
                    "StartingRound": 20,
                    "IsModifiedByMissionTimersCampaignSetting": true,
                    "Variant": "Cost",
                    "$type": "Xenonauts.GroundCombat.Data.Prerequisites.MissionEveryXRoundPrerequisite"
                },
                "Spawner": {
                    "Value": {
                        "value": [
                            {
                                "Key": "alien",
                                "Value": {
                                    "$content": "components/reinforcements_cleaner_finale.json",
                                    "$type": "Common.Content.AssetReference`1[[Common.Content.ITemplateProducer,...]]"
                                }
                            }
                        ]
                    }
                }
            }
        ]
    }
}
```

**Step 2.** Create the new crew template at `data/common/template_producers/components/reinforcements_cleaner_finale.json`:

```json
{
    "version": "0.1.0",
    "asset": {
        "value": [
            {
                "Value": {
                    "species": "cleaner",
                    "rank": "elite",
                    "combatantMeta": "FullRecover,NoExperienceGain,NoMedalGain",
                    "quantity": { "_min": 4.0, "_val": 4.0, "_max": 4.0 },
                    "aiArchetype": { "&v": "aggressive" },
                    "aiTactics": { "&v": "goto_enemy_spawnzone" },
                    "spawnRegionTarget": { "&v": "Spawn1" },
                    "loadout": false,
                    "recoverable": false,
                    "$type": "Xenonauts.GroundCombat.Data.MissionCombatantData"
                }
            }
        ]
    }
}
```

> **Why duplicate the original SpawnRules?** The `Reinforcements` field is a list, and JSON list-level inheritance does not append; it replaces. If you only put your new rule in the override, you lose the originals. Either copy them all in, or use the `Append`-style list operator described in [[Template Structure & Inheritance|templates-overview]].

## 1.6 Recipe 2: Spawn Reinforcements When a Generator Is Destroyed

Goal: a UFO interior mission where attacking the central power generator triggers a defensive wave from adjacent rooms.

This requires the map to place an entity holding a `DamageStateComponent`, and to have a spawn region adjacent to it. Your mod's mission JSON adds a SpawnRule whose `Prerequisite` is a `StateComponentPq` wrapped in an `ADelegatePq` that selects the generator entity. The `ADelegatePq` redirects evaluation from the mission entity (the SpawnRule's default target) to whichever entity matches the selector.

```json
{
    "Repeating": false,
    "Pan": true,
    "SpawnFXType": "Explosion",
    "RevealRadius": 3.0,
    "Prerequisite": {
        "Operator": "All",
        "Number": 0,
        "selector": {
            "Group": "Xenonauts.GroundCombat.Components.GeneratorGroup",
            "$type": "Xenonauts.GroundCombat.Data.EntitySelectors.GroupEntitySelector"
        },
        "prerequisites": [
            {
                "Target": "Xenonauts.GroundCombat.Components.DamageStateComponent",
                "Value": "Destroyed",
                "Variant": "Unlocks",
                "$type": "Xenonauts.Strategy.Data.Prerequisites.StateComponentPrerequisite"
            }
        ],
        "Variant": "Unlocks",
        "$type": "Xenonauts.Strategy.Data.Prerequisites.ADelegatePrerequisite"
    },
    "Spawner": {
        "Value": {
            "value": [
                {
                    "Key": "alien",
                    "Value": {
                        "$content": "components/reinforcements_generator_response.json",
                        "$type": "Common.Content.AssetReference`1[[Common.Content.ITemplateProducer,...]]"
                    }
                }
            ]
        }
    }
}
```

The crew template should reference a different `spawnRegionTarget` (e.g. `GeneratorGuards`), a region the map author placed near the generator. `SpawnFXType: "Explosion"` plays the explosive entry FX, fitting a "doors fly open" beat. The `Group` value `"Xenonauts.GroundCombat.Components.GeneratorGroup"` is illustrative; replace with whichever group/tag the map's generator entity actually carries (see [[Selectors Reference|selector-reference]]).

## 1.7 Recipe 3: Difficulty-Gated Reinforcement Wave

Goal: an extra wave that appears on Veteran/Commander/Insane only (i.e. `EnemyQuantity` setting is Normal-or-harder).

Combine `MissionEveryXRoundPq` (which targets the mission entity) with a `DiffSettingPq` (which targets the difficulty config entity). The two prerequisites apply to different entities, so wrap the `DiffSettingPq` in an `ADelegatePq` with a `DifficultyConfigSelector`, then combine via `LogicPq`:

```json
{
    "Repeating": true,
    "Pan": true,
    "SpawnFXType": "None",
    "RevealRadius": 1.5,
    "Prerequisite": {
        "Operator": "All",
        "Number": 0,
        "Children": [
            {
                "Operator": "All",
                "Number": 0,
                "selector": { "$type": "Xenonauts.Strategy.Data.EntitySelectors.DifficultyConfigSelector" },
                "prerequisites": [
                    {
                        "DifficultySetting": {
                            "Key": { "$content": "difficulty/setting/enemy_quantity" },
                            "Value": { "$content": "Normal", "$t": "EnemyQuantity" }
                        },
                        "Quantifier": "OrHarder",
                        "Variant": "Unlocks",
                        "$type": "Xenonauts.Strategy.Data.Prerequisites.DifficultySettingPrerequisite"
                    }
                ],
                "Variant": "Unlocks",
                "$type": "Xenonauts.Strategy.Data.Prerequisites.ADelegatePrerequisite"
            },
            {
                "Rounds": 4,
                "StartingRound": 8,
                "IsModifiedByMissionTimersCampaignSetting": true,
                "Variant": "Cost",
                "$type": "Xenonauts.GroundCombat.Data.Prerequisites.MissionEveryXRoundPrerequisite"
            }
        ],
        "Variant": "Cost",
        "$type": "Xenonauts.Strategy.Data.Prerequisites.LogicPrerequisite"
    },
    "Spawner": { "...": "<your crew template>" }
}
```

> **`EnemyQuantity` values.** `Reduced`, `Normal`, `Increased`, `Excessive`. The `Key` references the difficulty-setting template at `difficulty/setting/enemy_quantity`; `Quantifier` is one of `Only`, `OrEasier`, `OrHarder`. See [[Difficulty & Balance|content-difficulty]] for the full setting catalog.

## 1.8 Recipe 4: Boss Reinforcement With Unique Loadout

Goal: a single elite enemy with a custom loadout teleports in mid-mission.

This combines reinforcements with the per-combatant loadout override (covered fully in Part 2). Crew template:

```json
{
    "version": "0.1.0",
    "asset": {
        "value": [
            {
                "Value": {
                    "species": "cleaner",
                    "rank": "elite",
                    "combatantMeta": "FullRecover,NoExperienceGain,NoMedalGain",
                    "quantity": { "_min": 1.0, "_val": 1.0, "_max": 1.0 },
                    "aiArchetype": { "&v": "aggressive" },
                    "spawnRegionTarget": { "&v": "BossSpawn" },
                    "loadout": {
                        "&v": {
                            "$content": "loadout/combatant/cleaner^boss^plasma.json",
                            "$type": "Common.Content.AssetReference`1[[Artitas.Template,...]]"
                        }
                    },
                    "recoverable": true,
                    "$type": "Xenonauts.GroundCombat.Data.MissionCombatantData"
                }
            }
        ]
    }
}
```

The `loadout` field references an `InventoryTemplate` JSON (see 2.3). Set `recoverable: true` if you want the boss's gear to drop as recoverable items on victory.

---

# Part 2: Mission Loadouts

Loadouts in Xenonauts 2 split into two distinct layers. Pick the right one for your scenario before editing files.

## 2.1 The Two Layers

| Layer                       | Used by                                                 | Storage                                                                                          | Mod surface                                                |
| --------------------------- | ------------------------------------------------------- | ------------------------------------------------------------------------------------------------ | ---------------------------------------------------------- |
| **Soldier loadout profile** | Player xenonauts (recruitable units)                    | `template/strategy/loadout_profiles/{NAME}.json`, references an `InventoryTemplate`              | Add new profiles, change default, override selection logic |
| **Per-combatant loadout**   | Aliens, civilians, reinforcement crews, scripted spawns | `loadout` field on each entry of a mission-crew JSON; references an `InventoryTemplate` directly | Direct InventoryTemplate references                        |

The **InventoryTemplate** holds the loadout data: slot structure plus item references. Both layers point to one.

## 2.2 Soldier Loadout Profiles (extends `content-soldiers.md`)

A `LoadoutProfile` is a strategy-layer entity built from these components: `LoadoutProfileGroup`, `NameComponent`, `PortraitComponent`, `ActiveComponent`, `PrerequisitesComponent`, and `InventoryTemplateComponent` (which references the loadout JSON).

The shipped profiles live in `Assets/xenonauts/template/strategy/loadout_profiles/`: `default`, `rifleman`, `sniper`, `heavy`, `grenadier`, `assault`, `sentry`, `shield`, `ares`, `mars`.

A real profile (`rifleman.json`) is small and inheritance-driven.

```json
{
    "version": "0.1.0",
    "asset": {
        "Parent": {
            "$content": "ST-::-masters/loadout_profiles/humanoid.json",
            "$type": "Common.Content.AssetReference`1[[Artitas.Template,...]]"
        },
        "Name": "rifleman",
        "_components": [
            {
                "$content": "ST-::-loadout/combatant/human^xenonaut^default^rifleman.json",
                "$type": "InventoryTemplate",
                "$valuetypekey": "ar_Template"
            },
            { "$content": "Rifleman", "$type": "Name" },
            { "$content": "ST-::-loadout_profile/rifleman", "$type": "Portrait" }
        ]
    }
}
```

The equipment lives in the referenced `human^xenonaut^default^rifleman.json`. That file uses the `InventorySlotsLink` template-relationship pattern to fill slots:

- **slot_armor**: armor item
- **slot_primary**: main weapon
- **slot_secondary**: pistol/sidearm
- **slot_belt**: grenades, medkits, tools (positional grid)
- **slot_backpack**: **OBSOLETE** and unused - previously: additional ammo, deployables

The slot structures themselves are in `template/groundcombat/masters/loadout/combatant/structure/slot_*.json`.

### Adding a new profile

To add a "Demolitions" profile that uses heavy-armor + rocket launcher + extra grenades:

**Step 1.** Create your inventory template at `template/strategy/loadout/combatant/human^xenonaut^default^demolitions.json`. Inherit from the rifleman one and only override the slots that change. (See [[How Templates Work|templates-overview]] for `Parent` inheritance and the `InventorySlotsLink` slot fill pattern.)

**Step 2.** Create your profile at `template/strategy/loadout_profiles/demolitions.json`:

```json
{
    "version": "0.1.0",
    "asset": {
        "Parent": {
            "$content": "ST-::-masters/loadout_profiles/humanoid.json",
            "$type": "Common.Content.AssetReference`1[[Artitas.Template,...]]"
        },
        "Name": "demolitions",
        "_components": [
            {
                "$content": "loadout/combatant/human^xenonaut^default^demolitions.json",
                "$type": "InventoryTemplate",
                "$valuetypekey": "ar_Template"
            },
            { "$content": "Demolitions", "$type": "Name" },
            { "$content": "loadout_profile/demolitions", "$type": "Portrait" }
        ]
    }
}
```

The profile becomes selectable in the Armory UI. To gate the profile behind research or items, add a `Prerequisites` component referencing a [[prerequisite|prerequisite-reference]]. Players see the profile only after the gate is satisfied.

### Changing a soldier type's default profile

A soldier template references its starting profile via `DefaultLoadoutProfileComponent` (a `ReferencedDefaultLoadoutProfileStrategy`). Look at `template/strategy/actor/combatant/human/xenonauts/soldier_master.json`:

```json
{
    "Target": "ST-::-loadout_profiles/rifleman.json",
    "$type": "Xenonauts.Strategy.Components.ReferencedDefaultLoadoutProfileStrategy",
    "$t": "DefaultLoadoutProfile"
}
```

Override `soldier_master.json` in your mod and point `Target` to your new profile.

## 2.3 Per-Combatant Loadouts in Crew Templates

Aliens, civilians, and any unit spawned via a mission-crew template do **not** use the profile system. Each combatant entry in the crew has a `loadout` field that references an `InventoryTemplate` directly, the same JSON shape that profiles point to.

```json
"loadout": {
    "&v": {
        "$content": "loadout/combatant/cleaner^boss^plasma.json",
        "$type": "Common.Content.AssetReference`1[[Artitas.Template,...]]"
    }
}
```

When the field is set to `false` (the not-set form), the spawner falls back to the species/rank's default inventory (defined on the actor template).

You will use this for:

- Reinforcement crews (Recipe 4 in Part 1)
- Initial mission `Participants` (the equivalent field on the mission JSON, also referencing crew templates)
- Civilians/VIPs that need scripted gear

### Sample InventoryTemplate for an alien

InventoryTemplates parent one of three intermediate masters in `template/groundcombat/masters/loadout/combatant/`:

- `humanoid_create.json` for non-player humanoids (aliens, civilians, cleaner soldiers)
- `humanoid_xenonaut.json` for player xenonaut soldiers
- `mechanical_create.json` / `mechanical_xenonaut.json` for vehicles and drones

Each intermediate master inherits the five slot structures (`slot_armor`, `slot_primary`, `slot_secondary`, `slot_belt`, `slot_backpack`) and adds an `InventoryTaxonomy` so the [[loadout profile|content-soldiers#loadout-profiles]] system knows the unit shape. The actual structure file (`structure/humanoid.json`) is the bare slot list and is rarely the right parent for a finished loadout.

```json
{
    "version": "0.1.0",
    "asset": {
        "Parent": {
            "$content": "GC-::-masters/loadout/combatant/humanoid_create.json",
            "$type": "Common.Content.AssetReference`1[[Artitas.Template,...]]"
        },
        "ManyLinkTemplates": {
            "Xenonauts.Common.Components.Item.InventorySlotsLink": [
                {
                    "Value": {
                        "Parent": "GC-::-masters/loadout/combatant/structure/slot_primary",
                        "ManyLinkTemplates": {
                            "Xenonauts.Common.Components.Item.InventoryLink": [
                                {
                                    "Value": {
                                        "_components": [
                                            { "$content": "ST-::-item/weapon/cleaner_plasma_rifle.json", "$type": "ItemID" },
                                            { "$content": 1, "$type": "Quantity" }
                                        ]
                                    }
                                }
                            ]
                        }
                    }
                }
            ]
        }
    }
}
```

> **Item paths must reference real items.** All `ItemID` values must point to existing item templates. See [[Adding Weapons & Ammo|content-weapons]] for how to add new ones.

## 2.4 The Mission-Start Equip Flow

For the player's xenonauts (the soldiers you assigned to the strike team), the equip flow at mission start is:

1. The strike team slot already holds each soldier's strategy-layer inventory (populated when you assigned them in the Armory).
2. `StrategyToGCMissionStartParameters.CreateCombatantBasedOnStrategyCombatantData()` creates the GC combatant record.
3. `EquipLoadoutFrom()` walks `CombatantSlots.INVENTORY_LOADOUT_SLOTS` (armor, primary, secondary, belt, backpack), calls `TranslateToGCItem()` per slot, and bakes them into `CombatantConfig.Items`.

This snapshot happens at mission start. You cannot data-mod *which* items get sent (that's set by the soldier's strategy inventory, which is set by their assigned profile or by manual armory edits). The data-mod surface is the profile the soldier pulls from.

For aliens and civilians, the flow is simpler: `CreateCombatantBasedOnBodyIdentifierFileTemplate()` reads the `loadout` field on the spawn entry (Section 2.3 above) directly into the GC combatant.

## 2.5 Recipe 5: Custom InventoryTemplate for a Reinforcement Crew

Goal: an "elite cleaner sniper" reinforcement that uses a unique long-range loadout.

**Step 1.** Create the inventory template at `template/strategy/loadout/combatant/cleaner^elite^sniper.json` with a sniper rifle in `slot_primary`, a sidearm in `slot_secondary`, and high-end armor:

```json
{
    "version": "0.1.0",
    "asset": {
        "Parent": {
            "$content": "GC-::-masters/loadout/combatant/humanoid_create.json",
            "$type": "Common.Content.AssetReference`1[[Artitas.Template,...]]"
        },
        "ManyLinkTemplates": {
            "Xenonauts.Common.Components.Item.InventorySlotsLink": [
                { "Value": { "Parent": "GC-::-masters/loadout/combatant/structure/slot_armor",
                             "ManyLinkTemplates": { "Xenonauts.Common.Components.Item.InventoryLink": [
                                 { "Value": { "_components": [ { "$content": "ST-::-item/armour/cleaner/elite.json", "$type": "ItemID" } ] } }
                             ]}}},
                { "Value": { "Parent": "GC-::-masters/loadout/combatant/structure/slot_primary",
                             "ManyLinkTemplates": { "Xenonauts.Common.Components.Item.InventoryLink": [
                                 { "Value": { "_components": [ { "$content": "ST-::-item/weapon/cleaner_plasma_sniper.json", "$type": "ItemID" } ] } }
                             ]}}}
            ]
        }
    }
}
```

**Step 2.** Reference it from the crew template's `loadout` field, as shown in Recipe 4 (Section 1.8).

## 2.6 Recipe 6: Code-Mod Override for Default Profile Selection

For most needs, data-mod profile editing is enough. If you need *dynamic* default profile selection (e.g. "soldiers with Strength > 70 get the Heavy profile by default"), you need a [[code mod|xenonauts-2-tutorial-code]].

The interface is `IDefaultLoadoutProfileStrategy`. The shipped implementation is `ReferencedDefaultLoadoutProfileStrategy`, which returns a static reference. Your custom strategy:

```csharp
using Artitas;
using Xenonauts.Strategy.Components;
using Xenonauts.Common.Components;

public class StatBasedDefaultLoadoutProfileStrategy : IDefaultLoadoutProfileStrategy {
    public Entity GetDefault(Entity actor) {
        var stats = actor.GetComponent<StatsComponent>();
        var world = actor.World;
        var profiles = world.FindGroup<LoadoutProfileGroup>();

        if (stats != null && stats.Get("Strength").Value > 70) {
            return profiles.FirstOrDefault(p => p.Name() == "heavy");
        }
        return profiles.FirstOrDefault(p => p.Name() == "rifleman");
    }
}
```

Wire it into the actor template by replacing the `DefaultLoadoutProfileComponent` value with your strategy at world creation time, in your `IModLifecycle.OnWorldCreate(IModLifecycle.Section.Strategy, ...)`. See [[Working with the GameAPI|code-modding-gameapi]] and [[Working with Events|code-modding-events]] for the lifecycle patterns.

---

# Part 3: Mission Objectives

Mission objectives in Xenonauts 2 are code-first. The engine has hard limits on what you can do via JSON alone, and Section 3.1 lays those out so you don't spend days hunting a data-only path that doesn't exist.

## 3.1 Architecture

The objective system has three tiers:

1. **`Objective`** (abstract C# class) - a stateful objective with `[Subscriber]`-decorated methods that listen to events and return `Result.Ongoing | Passed | Failed`. Building blocks: `EliminateTeam`, `RoundLimit`, `KingOfTheHill`, `ObjectInteraction`, `Prerequisite`, `EntityStatus`, `AbortMission`, `RevealEnemies`, `InsideRegion`, `CaptureResourcesPlayer`, `RoundCounter`, `EliminatePlayer`. (Defined in `Assets/Code/Screens/GroundCombat/Systems/Objectives/`.)

2. **`ICompoundObjective`** - a parent objective that holds a list of sub-objectives and decides win/lose based on their states. The shipped compounds (in `Code/Screens/GroundCombat/Systems/Objectives/MissionObjectives/`) include `SimpleCombatMissionGCObjective`, `VipEliminationMissionGCObjective`, `AlienBombMissionGCObjective`, `EndGameMissionGCObjective`, etc.

3. **`ObjectiveConfig`** (abstract C# class in `Code/Screens/GroundCombat/Parameters/GCStateConfiguration.cs`) - a config whose `Spawn(Entity gcMission)` method instantiates the compound and its sub-objectives. The mission *type* binds 1-to-1 to a concrete `ObjectiveConfig` subclass.

> **Where mission JSON connects.** The mission template's `Reinforcements`, `CapturableResources`, `OnWinRecoveryRule`, `Duration`, etc. flow into the matching `ObjectiveConfig` via `MissionDefinition.GenerateGCStateConfiguration()`. You can data-mod those *fields*, but you cannot data-mod which `ObjectiveConfig` subclass the mission uses; that binding is hard-coded in the C# `MissionDefinition`.

### What this means for modders

| You want to...                                                                       | Use                                                                                 |
| ------------------------------------------------------------------------------------ | ----------------------------------------------------------------------------------- |
| Adjust a mission's reinforcement waves, capturable items, duration, win/loss effects | **Data mod**: edit mission template JSON                                            |
| Add a new objective TYPE (new win/fail condition)                                    | **Code mod**: subclass `Objective`                                                  |
| Change which objectives a mission TYPE uses                                          | **Code mod**: subclass `ObjectiveConfig`, register a custom mission                 |
| Vary objectives by *map*                                                             | **Code mod**: custom `Objective` that inspects map taxonomy / regions at evaluation |
| Vary objectives by *crew*                                                            | **Code mod**: custom `Objective` that inspects participants                         |

> **Maps and crews do not select objectives.** The engine binds the `ObjectiveConfig` to the *mission type* (CrashSite → CrashSiteObjectiveConfig, Terror → TerrorObjectiveConfig). Maps supply named regions; crews are unit lists. Sections 3.6 and 3.7 below show the workaround: write a single `Objective` that branches on the map or crew it sees at runtime.

## 3.2 Sub-Objective Catalog

The building blocks for any compound objective. All live in `Assets/Code/Screens/GroundCombat/Systems/Objectives/`. Most are constructed inside `ObjectiveConfig.Spawn()` via either a constructor or a static factory; field assignment from a custom `Spawn()` is the common pattern for mods. Field names below come from the C# definitions; consult the source for the full list.

| Type                                                             | Construction / key fields                                                                                                                                                                                                               | Typical use                                                                                 |
| ---------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------- |
| `EliminateTeamGCObjective` (extends `EntityStatusGCObjective`)   | Static factories: `EliminateTeam(team, percentage)` and `KillTeam(team, percentage)`. The first counts unconscious units; the second requires kills                                                                                     | Kill all units of a target team                                                             |
| `EliminatePlayerGCObjective` (extends `EntityStatusGCObjective`) | Constructor takes target `Entity`, percentage, status mask, and optional `TargetGroup`                                                                                                                                                  | Kill all units controlled by a specific player                                              |
| `RoundLimitGCObjective`                                          | `RoundLimit` (int), `FailOnRound` (bool), `IsModifiedByMissionTimersCampaignSetting` (bool)                                                                                                                                             | Pass or fail at round N                                                                     |
| `RoundCounterGCObjective`                                        | `RoundLimit`, `FailOnRound`, `PrerequisiteShow`, `PrerequisiteAdvance`, `InkStory`                                                                                                                                                      | Round counter with UI text and optional Ink narrative                                       |
| `KingOfTheHillGCObjective`                                       | `Area` (`List<Address>`), `Turns` (int). `TurnsRemaining` is runtime state                                                                                                                                                              | Hold a map region for N turns                                                               |
| `ObjectInteractionGCObjective`                                   | `InteractionsRequired` (Optional<int>, default 1), `RoundLimit`, `MissionEndsOnRoundLimit`, `DestroyedResourcesContributeToWin`, `ObjectiveName`                                                                                        | Interact with N scripted items (defuse bombs, hack terminals)                               |
| `CaptureResourcesPlayerGCObjective`                              | `Item` (Entity), `ResourcesRequired` (int, default 1), `RoundLimit`, `MissionEndsOnRoundLimit`, `DroppedResourcesContributeToWin`, `BespokeAssets`                                                                                      | Pick up N mission items                                                                     |
| `EntityStatusGCObjective` (base for several others)              | `Status` (`LifeStatusComponent.Status`), `TargetsOrigin` (`List<Entity>`), `Matching` (`LogicPrerequisite.Operators`), `Result` (`Objective.Result` to return when condition matches), `TargetCount` (float), `IsFractionTarget` (bool) | Test that a fraction of target entities reach a status (Dead, Unconscious, Extracted, etc.) |
| `InsideRegionGCObjective`                                        | Constructor takes `HashSet<Address> area`. `Targets` (`List<Entity>`) is filled via `Add(entity)`                                                                                                                                       | Owner-controlled targets must be in the area                                                |
| `RevealEnemiesGCObjective`                                       | `Area` (`HashSet<Address>`)                                                                                                                                                                                                             | Reveal all enemies once the area is held                                                    |
| `RevealEnemiesAfterXTurnsGCObjective`                            | `Targets` (`List<Entity>`) plus inherited turn fields                                                                                                                                                                                   | Reveal a list of enemies after a delay                                                      |
| `AbortMissionGCObjective`                                        | (no fields)                                                                                                                                                                                                                             | Listens for `AbortMissionObjectiveCommand` to pass                                          |
| `PrerequisiteGCObjective`                                        | Holds a `PrereqObjData` with `Prerequisite` (`IPrerequisite`), `ResultOnTrue` (Result), `ResultOnFalse` (Result)                                                                                                                        | Gate another sub-objective's win/fail behavior on a prerequisite                            |
| `CaptureEntityGCObjective`                                       | `Targets` (`List<Entity>`) plus inherited base fields                                                                                                                                                                                   | Capture a specific entity (used for VIPs)                                                   |

## 3.3 Existing Mission Types and Their Objectives

| Mission                | Definition file              | ObjectiveConfig                                                       | What it does                               |
| ---------------------- | ---------------------------- | --------------------------------------------------------------------- | ------------------------------------------ |
| Simple Combat          | (default fallback)           | `SimpleCombatObjectiveConfig`                                         | Kill hostiles, abort allowed               |
| Crash Site (UFO)       | `CrashSiteMission.cs`        | `CrashSiteObjectiveConfig : UFOObjectiveConfig`                       | Destroy UFO + eliminate aliens             |
| Land Site (landed UFO) | `LandSiteMission.cs`         | `LandSiteObjectiveConfig : UFOObjectiveConfig`                        | Similar to crash, with landed UFO          |
| Alien Bomb             | `AlienBombMission.cs`        | `AlienBombObjectiveConfig : CaptureResourcesObjectiveConfig`          | Defuse bombs (interaction count) + survive |
| Abduction              | `AbductionMission.cs`        | `AbductionObjectiveConfig : CaptureResourcesObjectiveConfig`          | Rescue abductees + survive turn limit      |
| Capture Resources      | `CaptureResourcesMission.cs` | `CaptureResourcesObjectiveConfig` (parent of AlienBomb and Abduction) | Pick up N items, optionally extract        |
| VIP Eliminate          | `VIPMission.cs`              | `VipEliminateObjectiveConfig : VipObjectiveConfig`                    | Kill the enemy VIP                         |
| VIP Rescue             | `VIPMission.cs`              | `VipRescueObjectiveConfig : VipObjectiveConfig`                       | Escort/extract the friendly VIP            |
| Terror                 | `TerrorMission.cs`           | `TerrorObjectiveConfig`                                               | Rescue civilians, kill aliens              |
| Wave Defense           | `WaveDefenseMission.cs`      | `WaveDefenseObjectiveConfig`                                          | Survive N rounds, kill spawners            |
| Base Attack            | `XenonautBaseMission.cs`     | `BaseAttackObjectiveConfig`                                           | Defend the xenonaut base                   |
| Alien Base             | `AlienBaseMission.cs`        | `AlienBaseObjectiveConfig : SimpleCombatObjectiveConfig`              | Destroy the alien base command center      |
| Endgame                | `ENDGAMEMission.cs`          | `EndGameObjectiveConfig`                                              | Final mission with scripted target types   |
| Extraction             | (used in compounds)          | `ExtractionObjectiveConfig`                                           | Eliminate hostiles + abort to extract      |

## 3.4 Data Mod Hooks

Without writing C#, you can adjust these mission-template fields that flow into `ObjectiveConfig`:

| Mission JSON field                  | Effect                                                                |
| ----------------------------------- | --------------------------------------------------------------------- |
| `Reinforcements`                    | The list of SpawnRules (Part 1)                                       |
| `CapturableResources`               | Items the player can capture for mission rewards                      |
| `Duration`                          | Geoscape duration before the mission expires                          |
| `OnWinRecoveryRule`                 | `Everywhere` / `ExtractionRegion` / `Teleported`: what gets recovered |
| `Participants`                      | Initial spawn crews per faction                                       |
| `SuccessEffects` / `FailureEffects` | Strategy-layer effects on win/loss                                    |
| `MissionRules`                      | Tag-based rule modifiers (e.g. `CleanersNeutralToCivs`)               |
| `CanAbortMission`                   | Whether the abort objective is added                                  |

Data alone cannot:

- Add a new objective type
- Change the *kind* of objectives a mission has (kill-all → defuse-bombs)
- Make objectives conditional on map or crew

## 3.5 Code Mod Pattern: Custom Objective with `[Subscriber]`

The simplest code-mod entry into the objective system. You add a new sub-objective type that hooks into one of the objective-check phase events.

The shipped `RoundLimitGCObjective` is the cleanest reference template (15 lines, single `[Subscriber]` method, `Copy()` override). The custom objective below fails the player if any xenonaut steps outside a pre-supplied area before round 5. It uses the same iteration pattern as `InsideRegionGCObjective`: the area is a `HashSet<Address>` set at construction, and unit-in-area is checked with the canonical helper.

```csharp
using System.Collections.Generic;
using System.Linq;
using Artitas;
using Artitas.Utils;
using Common.Boards;
using Common.FSM.Systems;
using Xenonauts.Common.Components;
using Xenonauts.Common.Systems;
using Xenonauts.GroundCombat.Events;
using Xenonauts.GroundCombat.Systems.Objectives;

namespace MyMod.Objectives {

    public class StaySafeObjective : Objective, IGCObjective {

        public HashSet<Address> SafeArea { get; set; }
        public int RoundUntilSafe;

        // Required for save/load.
        public StaySafeObjective() { }

        public StaySafeObjective(HashSet<Address> safeArea, int roundUntilSafe) {
            SafeArea = safeArea;
            RoundUntilSafe = roundUntilSafe;
        }

        [Subscriber]
        public Result CheckOnTurnEnd(PhaseStepReport<GCPhases.TurnEndObjectiveCheck, Steps.Main> report) {
            var mission = this.GetMission();
            if (mission.Rounds().Value.Round() >= RoundUntilSafe) return Result.Passed;

            // Iterate combatants controlled by the local players (xenonauts).
            var world = mission.World;
            var players = world.FindGroup<PlayersGroup>().Where(p => p.IsMemberOfLocalPlayers());
            foreach (var player in players) {
                foreach (var unit in player.Controlling()) {
                    if (!unit.IsCombatantConscious()) continue;
                    if (!SafeArea.Contains(unit.Address().value)) return Result.Failed;
                }
            }
            return Result.Ongoing;
        }

        public override Objective Copy() {
            return new StaySafeObjective {
                Owner = Owner,
                SafeArea = SafeArea != null ? new HashSet<Address>(SafeArea) : null,
                RoundUntilSafe = RoundUntilSafe
            };
        }
    }

}
```

Key points:

- **Inherit from `Objective`** (and optionally `IGCObjective` to opt into the GC `GetMission()` extension). The `Receivers` dict on `Objective` auto-discovers `[Subscriber]` methods at construction.
- **Phase events available:** `GCPhases.TurnBeginObjectiveCheck`, `GCPhases.TurnControlObjectiveCheck`, `GCPhases.TurnEndObjectiveCheck`, `GCPhases.RoundEndObjectiveCheck`. Subscribers can also listen to gameplay events directly (e.g. `MovementFinishedReport`, `CombatantDeathReport`); see `InsideRegionGCObjective.Check` and `RevealEnemiesGCObjective` for examples.
- **Return `Result.Ongoing` to keep evaluating.** Returning `Passed` or `Failed` resolves the objective and fires an `ObjectiveEvent`.
- **Implement `Copy()`.** Save/load relies on it; missing `Copy` causes silent state corruption.
- **Find xenonauts** via `world.FindGroup<PlayersGroup>().Where(p => p.IsMemberOfLocalPlayers())` and then `player.Controlling()` for the actor list. There is no `XenonautCombatantGroup`.
- **Don't put gameplay side effects in the check.** A subscriber method should evaluate, not mutate. If you need to spawn something, fire a command and let a normal system react.

## 3.6 Code Mod Pattern: Subclass `ObjectiveConfig`

To use your custom objective in a mission, you need a `Spawn()` that wires it up. Subclass an existing `ObjectiveConfig` and add your sub-objective to its returned compound:

```csharp
using System.Collections.Generic;
using Artitas;
using Xenonauts.GroundCombat;
using Xenonauts.GroundCombat.Parameters;
using Xenonauts.GroundCombat.Systems.Objectives;

namespace MyMod.Objectives {

    public class CrashSiteWithBonusRoundLimitObjectiveConfig : CrashSiteObjectiveConfig {

        public override string Name => "Crash Site with Bonus Time Limit";

        public int BonusRoundLimit { get; set; } = 8;

        public override ICompoundObjective Spawn(Entity gcMission) {
            // Let the base configure the standard CrashSite objectives.
            var compound = base.Spawn(gcMission);

            // Add an optional bonus: pass if you finish before BonusRoundLimit.
            // FailOnRound: false means the objective passes when the limit is reached.
            var bonus = new RoundLimitGCObjective {
                Owner = gcMission,
                RoundLimit = BonusRoundLimit,
                FailOnRound = false,
                IsModifiedByMissionTimersCampaignSetting = true,
                IgnoreInCheatMode = true
            };
            compound.Objectives.Add(bonus);

            return compound;
        }
    }
}
```

> **Why `RoundLimitGCObjective` and not `CaptureResourcesPlayerGCObjective` here?** The CaptureResources objective has a richer field set (`AutoWinOnCapture`, `AllowIndividualManualExtract`, `ResourcesRequired`, etc.) and is wired by the engine to the items in `ObjectiveConfig.CaptureItems` at spawn time. If you want a "rescue N civilians" bonus, populate `CaptureItems` on your subclass and let `SetupCommonObjectInitialization()` (called from your `Spawn()`) do the rest. The `RoundLimitGCObjective` is the cleanest minimal-fields example to start from.

To make a *new mission type* use this config, you also need to subclass the matching `MissionDefinition` and override `GenerateGCStateConfiguration()` to return it. Then register the new mission with the strategy mission factory in your `IModLifecycle.OnWorldCreate(IModLifecycle.Section.Strategy, ...)` hook.

## 3.7 Variation by Map

The engine does not pick a different `ObjectiveConfig` per map. The workaround is a **single `ObjectiveConfig` whose `Spawn()` reads the map's metadata and chooses sub-objectives based on it**.

`MapMetaTag` (in `Xenonauts.Common.Components`) is both a `DataLoadedEnum<MapMetaTag>` value type *and* a component. At GC runtime, the active map's settings entity carries it: find it via `world.FindTagged<MapSettingsTag>()` and call `.MapMeta()` (or `GetComponent<MapMetaTag>()`). The pattern used by the engine is in `GroundCombatInitialization.cs:106-110`. The `Spawn()`-time check below subclasses `SimpleCombatObjectiveConfig` and branches on the tag string:

```csharp
using System.Collections.Generic;
using System.Linq;
using Artitas;
using Common.Boards.System;
using HawkWorks.MapSettings;
using Xenonauts.Common.Components;
using Xenonauts.Common.Systems;
using Xenonauts.GroundCombat;
using Xenonauts.GroundCombat.Parameters;
using Xenonauts.GroundCombat.Systems;
using Xenonauts.GroundCombat.Systems.Objectives;

public class MapAwareObjectiveConfig : SimpleCombatObjectiveConfig {

    public override string Name => "Adaptive Combat";

    public override ICompoundObjective Spawn(Entity gcMission) {
        var compound = base.Spawn(gcMission);
        var world = gcMission.World;

        // Read the active map's MapMetaTag.
        var mapSettings = world.FindTagged<MapSettingsTag>();
        var tag = mapSettings?.MapMeta()?.value ?? "";

        if (tag.Contains("Underground")) {
            // Underground maps: reach a named "Surface" region. Build the area
            // from the GC region system before constructing the objective.
            var surface = GroundCombatRegionSystem.GetRegionFootprint(
                world,
                GroundCombatConstants.TaxonomyConstants.REGION_META_LOGIC,
                "Surface");
            var insideRegion = new InsideRegionGCObjective(surface) { Owner = gcMission };
            compound.Objectives.Add(insideRegion);
        } else if (tag.Contains("Urban")) {
            // Urban maps: keep N civilians alive (see Recipe 7 for the
            // EntityStatusGCObjective construction).
        }

        return compound;
    }
}
```

> **Verify access path.** The DSL extension `mapSettings.MapMeta()` is auto-generated for any entity that carries `MapMetaTag`. If your build's entity layout differs, fall back to `mapSettings.GetComponent<MapMetaTag>()`. Both return the same component instance.

You can also read map-level info on the GC side: `gcMission.CurrentMap()` returns the scene asset reference (`AssetReference<ArtitasScene>`), and `GroundCombatRegionSystem.GetRegionFootprint(world, taxonomy, regionName)` gives you region footprints by name.

## 3.8 Variation by Crew

Same pattern, but read the participant list. The strategy mission entity exposes participants via `Instance.MissionParticipants()` (used in `CrashSiteMission.GetMainUFO()` and similar). At GC time, the deployed combatants are reachable through `PlayersGroup` + `Controlling()`. The example below branches on whether any deployed xenonaut carries a chosen taxonomy tag:

```csharp
using System.Linq;
using Artitas;
using Artitas.Utils;
using Common.FSM.Systems;
using Common.Taxonomies;
using Xenonauts.Common.Components;
using Xenonauts.Common.Systems;
using Xenonauts.GroundCombat.Events;
using Xenonauts.GroundCombat.Systems.Objectives;

[Subscriber]
public Result CheckCrewBased(PhaseStepReport<GCPhases.TurnBeginObjectiveCheck, Steps.Main> report) {
    var mission = this.GetMission();          // Extension on Objective+IGCObjective
    var world = mission.World;

    // Iterate deployed xenonaut combatants.
    var localPlayers = world.FindGroup<PlayersGroup>().Where(p => p.IsMemberOfLocalPlayers());
    var deployedXenonauts = localPlayers.SelectMany(p => p.Controlling() ?? Enumerable.Empty<Entity>());

    // Branch on whether any unit carries a "heavy_assault" taxonomy.
    bool hasHeavyCrew = deployedXenonauts.Any(unit =>
        unit.GetComponent<TaxonomyComponent>()?.value?.Has("heavy_assault") == true);

    if (hasHeavyCrew) {
        // Heavy crew: succeed only after holding the objective region.
        return HoldsRegion(mission, "Objective") ? Result.Passed : Result.Ongoing;
    }
    // Light crew: succeed only if undetected for 3 turns.
    return StayedUndetectedFor(mission, 3) ? Result.Passed : Result.Failed;
}
```

> **API caveats.** `TaxonomyComponent` and the `.Has(...)` method are illustrative; verify the actual taxonomy component name and accessor on your unit archetype via [[Component Reference|component-reference]]. `HoldsRegion` and `StayedUndetectedFor` are placeholders for project-specific helpers; in real code, build the area via `GroundCombatRegionSystem.GetRegionFootprint(...)` and test membership with `InsideRegionGCObjective.IsControlledByAndInArea`.

The pattern is the same: write one objective, branch its evaluation on the runtime crew composition. This avoids the data-mod path that doesn't exist and keeps the strategy layer ignorant of mission internals.

## 3.9 Recipe 7: Bonus Civilian-Rescue Objective on Crash Sites

Goal: every UFO crash site awards bonus mission rewards if at least 3 civilians are extracted alive.

**Step 1.** Define a custom `ObjectiveConfig` (Section 3.6 pattern). The bonus uses `EntityStatusGCObjective` to check that at least 3 civilians remain alive. Constructor signature (verified against `Assets/Code/Screens/GroundCombat/Systems/Objectives/EntityStatusGCObjective.cs`):

```csharp
EntityStatusGCObjective(Operators match, LifeStatus status, Result result, float targetCount, bool isFraction)
```

`LifeStatusComponent.Status` is a `[Flags]` enum with `Dead = 1`, `Conscious = 1 << 1`, `Unconscious = 1 << 2`. There is no `Extracted` status; "extraction" is a region-and-recovery-rule concern (`OnWinRecoveryRule = ExtractionRegion`). For "alive" use `Conscious` or `Conscious | Unconscious`.

```csharp
using Operators = Xenonauts.Strategy.Data.Prerequisites.LogicPrerequisite.Operators;
using LifeStatus = Xenonauts.GroundCombat.Components.LifeStatusComponent.Status;

public class CrashSiteWithCivilianBonusObjectiveConfig : CrashSiteObjectiveConfig {
    public override string Name => "Crash Site with Civilian Bonus";

    public override ICompoundObjective Spawn(Entity gcMission) {
        var compound = base.Spawn(gcMission);
        var world = gcMission.World;

        // Collect civilian combatants (controlled by the civilian player).
        var civilianPlayer = world.FindGroup<PlayersGroup>()
            .FirstOrDefault(p => p.Name() == XenonautsConstants.Players.CIVILIAN);
        if (civilianPlayer == null) return compound;

        var civilians = civilianPlayer.Controlling()?.ToList() ?? new List<Entity>();
        if (civilians.Count == 0) return compound;

        var bonusRescue = new EntityStatusGCObjective(
            match: Operators.AtLeast,
            status: LifeStatus.Conscious,
            result: Objective.Result.Passed,
            targetCount: 3f,
            isFraction: false) {
            Owner = gcMission,
            TargetsOrigin = civilians,
            IgnoreInCheatMode = true
        };
        compound.Objectives.Add(bonusRescue);

        return compound;
    }
}
```

> The bonus passes when 3+ civilians are conscious *at the moment of evaluation*, which is what `EntityStatusGCObjective` checks per phase event. If the bonus should require civilians to actually escape, layer in a region-membership check (`InsideRegionGCObjective` against the extraction region) or a custom `Objective` that listens to `MovementFinishedReport`.

**Step 2.** In your `IModLifecycle.OnWorldCreate(IModLifecycle.Section.Strategy, ...)` hook, replace the mission factory's `CrashSiteMissionDefinition.GenerateGCStateConfiguration()` (via Harmony patch) so it returns your config instead. See [[Code Mod Tutorial|xenonauts-2-tutorial-code]] for Harmony patch patterns.

**Step 3.** Hook the resulting `ObjectiveEvent` (when your bonus passes) and apply a strategy-layer reward. See [[Working with Events|code-modding-events]].

## 3.10 Recipe 8: Map-Aware Objective Variant

See Section 3.7. That pattern is the recipe.

A concrete application: a single `TerrorWithSpecialsObjectiveConfig` that:

- On **night maps** adds a `RoundLimitGCObjective` with `FailOnRound: true` (civilians die if the mission drags on)
- On **day maps** keeps the standard rescue logic
- Both share the same mission type, so the strategy layer doesn't need to know

## 3.11 Recipe 9: Crew-Aware Objective Variant

See Section 3.8 for the same pattern.

A concrete application: a single base-defense mission where:

- If the crew contains a "Scientist" specialist, an extra sub-objective requires keeping that scientist alive
- Otherwise, no extra objective fires

The strategy layer stays ignorant of mission internals. The mission picks its objective tree at GC start, based on what it reads from the deployed crew.

---

## Verifying Your Mod

1. **Enable your mod** in the launcher and start a campaign with a fresh save.
2. **Trigger the mission you modified.** For reinforcement changes, run a Cleaner ambush. For objective code mods, run the matching mission type.
3. **Watch the logs.** See [[Debugging|debugging]] for log file paths. `ReinforcementsSystem` logs each rule's evaluation; `ObjectiveSystem` logs result transitions.
4. **For code mods**, check that your `Objective`'s `[Subscriber]` method is being called by adding a `Log.Info(...)` line. If nothing logs, you missed a `Copy()` override or didn't register the system in your `IModLifecycle.OnWorldCreate`.
5. **For data mods**, if your reinforcement wave never fires, check the `spawnRegionTarget` name matches a real region on the map and that the crew template path is valid.

---

## See Also

- [[Adding Weapons & Ammo|content-weapons]]: items referenced from loadouts
- [[Modifying Soldiers & Stats|content-soldiers]]: actor hierarchy that owns default profiles
- [[Difficulty & Balance|content-difficulty]]: `DiffSettingPq` setting names
- [[Common Modding Recipes|modding-recipes]]: index of all guides
- [[Code Mod Tutorial|xenonauts-2-tutorial-code]]: Harmony patches and `IModLifecycle`
- [[Working with the GameAPI|code-modding-gameapi]]: public API
- [[Working with Events|code-modding-events]]: `[Subscriber]` and event lifecycle
- [[Component Reference|component-reference]]: `ReinforcementsComponent`, `LoadoutProfile*`, `MapMetaTag`
- [[Event Reference|event-reference]]: `GCPhases.*`, `ObjectiveEvent`, `SpawnCombatantCommand`
- [[Prerequisites Reference|prerequisite-reference]]: `MissionEveryXRoundPq`, `StateComponentPq`, `LogicPq`, `DiffSettingPq`
- [[Selectors Reference|selector-reference]]: entity / region selectors used in objectives
