# JSON Patching & Mod Compatibility

Most data mods change a **handful of fields** on an existing template. The straightforward way -- drop
a file at the same path and override it -- works perfectly on its own, but it does **not** combine with
other mods: when two mods ship a file at the same path, only one of them is ever read and the other's
changes silently vanish. **JSON patching** is the tool that fixes this. A `.patch` file applies a list
of surgical edits to an existing asset, and -- crucially -- **every active mod's patches to the same
file all apply together**. Two mods that patch the same template no longer fight; they compose.

This page is the reference for the patch system: the file format, every operation, how to address data,
and the gotchas that will bite you.

## When to reach for a patch

Use the technique that matches what you're doing:

| You are... | Use | Why |
|---|---|---|
| **Editing existing data** that other mods might also touch | a **`.patch`** file | Patches from all mods compose -- nobody clobbers anybody |
| Adding **brand-new** content (a new weapon, project, mission) | a **new file** | There's nothing to conflict with; ship it normally |
| Replacing or restructuring a **whole template** | a `$next-:-` **Parent** override | Readable, and it **composes** -- a `$next-:-` override chains through the load order, so it coexists with other mods' patches and `$next-:-` overrides. See [[Template Structure & Inheritance|templates-overview]] |

> **The rule of thumb:** if you are *changing values on something the base game (or another mod) already
> defines*, and it's the kind of thing other mods commonly tweak (weapon damage, building costs, soldier
> stats, research times), **patch it**. Shipping a *plain* whole-file copy -- one without `$next-:-` --
> is what makes mods incompatible.

## Why same-path overrides collide

When the game loads an asset, it checks each active mod in load order, then the base game, and **the
first match wins** -- resolution stops there. So if two mods both ship
`template/groundcombat/item/weapon/ballistic_rifle.json`, only the higher-priority mod's copy is read;
the other is never loaded, even if the two mods changed completely different fields. (Full model:
[[Mod Definition -- Whole-File Replacement|mod-definition#whole-file-replacement-not-merging]].)

`Parent` inheritance *reduces* this problem but does not remove it:

- A **`$next-:-`** Parent chains through the packs below you, so same-path overrides can stack -- but the
  chain is fragile: a single mod in the stack that uses `xenonauts-:-` or a plain override breaks
  everything below it. (See [[Template Structure & Inheritance|templates-overview]], the `$next-:-`
  section.)
- A **`xenonauts-:-`** Parent jumps straight to the base game and **skips every other mod**, so it always
  drops other mods' changes to that file.

A **`.patch`** sidesteps the whole problem: a patch does **not** put a file at the target path, so it
never competes in first-match resolution. Instead, every active mod's patches for a path are applied
to **every template that loads at that path** -- including a `$next-:-` override another mod stacked
there -- in load order. That is why patching is the compatibility-first choice.

## The `.patch` file

A patch is a JSON file with the `.patch` extension. It names one or more **targets** (the assets it
edits) and a list of **operations**:

```json
{
  "$version": 1,
  "target": "template/groundcombat/item/weapon/ballistic_rifle.json",
  "operations": [
    { "op": "replace", "path": "/_components/<Damage>/_val", "value": 45.0 }
  ]
}
```

| Field | Required | Notes |
|---|---|---|
| `$version` | optional | Patch-format version. Only `1` exists today; omit it or set `1`. |
| `target` | **yes** | A pack-relative asset path, **or an array** of them. The same path space as `manifest.json`'s `RemoveFiles` -- it mirrors the base game's `xenonauts/` tree (e.g. `template/...`, `data/...`, `parameters/...`). Paths are matched case-insensitively. |
| `operations` | **yes** | The edits, applied top to bottom. |

**Targets can use globs:** `*` matches one path segment, `**` crosses `/`. For example
`target: "template/groundcombat/item/weapon/*.json"` patches every weapon file.

> **Where to put it.** A patch can technically live anywhere in your mod except under an `assetbundle/`
> folder -- only the `target` field decides what gets patched. **As a best practice, co-locate a
> single-target patch with the file it edits: place it at the target's own path, with the extension
> swapped to `.patch`.** A patch targeting
> `template/groundcombat/item/weapon/ballistic_rifle.json` belongs at
> `template/groundcombat/item/weapon/ballistic_rifle.patch`. The patch sits exactly where its change
> lands, so browsing your mod's tree shows at a glance which assets it touches. Ship **only** the
> `.patch` at that path -- do **not** also ship a copy of the `.json` itself, or you're back to the
> whole-file override this system exists to avoid. A patch with **multiple targets** (an array, or a
> glob matching several files) has no single home, so keep it in a top-level `patches/` folder under a
> descriptive name.

## Operations

The patch engine implements [RFC 6902 (JSON Patch)](https://datatracker.ietf.org/doc/html/rfc6902) --
`add`, `remove`, `replace`, `move`, `copy`, `test` -- plus three extensions: `merge`, `sequence`, and
`conditional`. Every example below targets the base-game
`template/groundcombat/item/weapon/ballistic_rifle.json`; its `_components` array holds `<Damage>`,
`<ReloadCost>`, `<SuppressionDamage>` and `<ShortRangeBonus>` (each a min/val/max range). Values are
illustrative.

### `replace` -- overwrite an existing value

The target **must already exist**, and the whole node is replaced. Address the **leaf** you want to
change, or you'll drop its siblings.

```json
{ "op": "replace", "path": "/_components/<Damage>/_val", "value": 45.0 }
```

### `add` -- create a value, or insert into an array

On an object, `add` creates the member (or upserts it if present). On an **array**, the final token is a
position: an index, `-` (append), or `+` (prepend). Here it appends a new component:

```json
{ "op": "add", "path": "/_components/-", "value": { "$content": 130.0, "$t": "SortOrder" } }
```

### `remove` -- delete a value

```json
{ "op": "remove", "path": "/_components/<SuppressionDamage>" }
```

### `test` -- guard

If the value at `path` isn't equal to `value`, the rest of the **file** stops (no error is raised). Wrap
it in a `sequence` to scope the guard to a block. Handy for "only patch if the base value is what I
expect":

```json
{ "op": "test", "path": "/_components/<Damage>/_val", "value": 34.0 }
```

### `merge` -- change several fields, keep the rest

Recursively merges an object into the target: each member is upserted, a member set to `null` **deletes**
that key, and **arrays (and any non-object) are replaced wholesale** -- `merge` never edits array
elements individually (use a `<selector>` in the `path` for that). `path` is required (`""` merges the
whole document).

```json
{ "op": "merge", "path": "/_components/<Damage>", "value": { "_val": 45.0, "_min": 5.0 } }
```

### Flag lists -- `add`/`remove`/`merge` on a `$content` set

Some components store a **set of flags** as one comma-joined string in `$content` -- an item's `SItemMeta`
(`"ExcludeFromArmory,Transferable,Sellable"`), a map's `Biome` (`"arid,temperate,tropical"`), a
combatant's `GCCombatantMeta`, and so on. Because that set is a single string, a plain `replace` overwrites
**all** of it -- so two mods each toggling one flag would clobber each other. To avoid that, `add`,
`remove` and `merge` treat a flag `$content` as a **set** and compose.

The examples below all edit one item-metadata component that starts as:

```json
{ "$content": "ExcludeFromArmory,Transferable", "$t": "SItemMeta" }
```

Flag **order is not significant** -- the game reads the string as a set, so `"A,B"` and `"B,A"` are
equivalent; don't rely on a particular order coming out.

**`add` -- union flags in.** `value` names one flag, or several comma-separated. Flags already present are
ignored (no duplicates), so re-adding is safe.

```json
{ "op": "add", "path": "/_components/<SItemMeta>/$content", "value": "Sellable" }
```
`$content`: `"ExcludeFromArmory,Transferable"` → `"ExcludeFromArmory,Sellable,Transferable"`

```json
{ "op": "add", "path": "/_components/<SItemMeta>/$content", "value": "Sellable,Junk" }
```
`$content`: `"ExcludeFromArmory,Transferable"` → `"ExcludeFromArmory,Junk,Sellable,Transferable"`

**`remove` -- subtract flags.** Unlike an ordinary `remove`, this takes a `value` naming the flag(s) to
drop -- one, or several comma-separated. Removing a flag that isn't set is a harmless no-op.

```json
{ "op": "remove", "path": "/_components/<SItemMeta>/$content", "value": "Transferable" }
```
`$content`: `"ExcludeFromArmory,Transferable"` → `"ExcludeFromArmory"`

```json
{ "op": "remove", "path": "/_components/<SItemMeta>/$content", "value": "ExcludeFromArmory,Transferable" }
```
`$content`: `"ExcludeFromArmory,Transferable,Sellable"` → `"Sellable"`

A `remove` with **no** `value` is the ordinary delete -- it drops the whole `$content` member (clearing
every flag), not a single flag.

**`merge` -- union (or clear) through the component.** A `merge` whose `value` sets `$content` to a string
unions it in, exactly like `add` -- convenient when you're already merging other fields of the component in
the same op. Setting `$content` to `null` **clears** the set.

```json
{ "op": "merge", "path": "/_components/<SItemMeta>", "value": { "$content": "Sellable,Junk" } }
```
`{ "$content": "ExcludeFromArmory,Transferable", "$t": "SItemMeta" }` → `{ "$content": "ExcludeFromArmory,Junk,Sellable,Transferable", "$t": "SItemMeta" }`

```json
{ "op": "merge", "path": "/_components/<SItemMeta>", "value": { "$content": null } }
```
`{ "$content": "ExcludeFromArmory,Transferable", "$t": "SItemMeta" }` → `{ "$t": "SItemMeta" }` *(no flags)*

**`replace` -- set the whole list.** `replace` overwrites the **entire** set at once -- use it only when
you mean "exactly these flags, nothing else." Like any scalar `replace` it does **not** compose; the
highest-priority mod wins.

```json
{ "op": "replace", "path": "/_components/<SItemMeta>/$content", "value": "Sellable,Junk" }
```
`$content`: `"ExcludeFromArmory,Transferable"` → `"Sellable,Junk"`

**How they stack.** Two mods each `add`-ing a *different* flag to the same component both apply, in any
load order -- the composable win:

```json
// Mod A's patch
{ "op": "add", "path": "/_components/<SItemMeta>/$content", "value": "Sellable" }
// Mod B's patch
{ "op": "add", "path": "/_components/<SItemMeta>/$content", "value": "Junk" }
```
`$content`: `"ExcludeFromArmory,Transferable"` → `"ExcludeFromArmory,Junk,Sellable,Transferable"` *(both mods' flags, either load order)*

An `add` and a `remove` of the **same** flag follow load order, like any conflicting edit -- the last mod
to touch that flag wins.

> **Flag names are exact, not free text** -- they must be names the component accepts (the same ones in
> the base-game file); an unknown name fails to load. One wrinkle: a few flags are *combinations* of
> others. Removing a sub-flag's name does **not** clear its bit while the combined flag is still present
> -- edit the combined name instead.

### `sequence` -- a block of operations

Runs a nested list of ops (read from `value`). An optional `path` **re-roots** the children at that
node, so their paths are relative to it:

```json
{
  "op": "sequence",
  "path": "/_components/<Damage>",
  "value": [
    { "op": "replace", "path": "/_val", "value": 45.0 },
    { "op": "replace", "path": "/_min", "value": 5.0 }
  ]
}
```

### `conditional` -- branch on a condition

Evaluates `when`; runs `pass` if true, else `fail` (each is one op or an array of ops). The most useful
predicate is **`pack`** -- react to whether another mod is installed (see
[Cross-mod compatibility](#cross-mod-compatibility)):

```json
{
  "op": "conditional",
  "when": { "pack": "author.other_mod" },
  "pass": { "op": "replace", "path": "/_components/<Damage>/_val", "value": 50.0 },
  "fail": { "op": "replace", "path": "/_components/<Damage>/_val", "value": 45.0 }
}
```

### `copy` and `move` (advanced)

`copy` deep-copies the value at `from` to `path`; `move` does the same but **deletes the source**. Both
are rarely needed for ordinary data edits.

```json
{ "op": "copy", "from": "/_components/<Damage>/_val", "path": "/_components/<SuppressionDamage>/_val" }
{ "op": "move", "from": "/staging/value", "path": "/final/value" }
```

## Addressing data: paths and selectors

Paths are [RFC 6901 JSON Pointers](https://datatracker.ietf.org/doc/html/rfc6901): a `/`-separated walk
from the root. The `{ "version": ..., "asset": ... }` envelope is unwrapped before a patch runs, so the
root is the **asset content itself** -- component paths start with `/_components/...`, **not**
`/asset/_components/...`. (Escapes: write `/` as `~1` and `~` as `~0`.)

Array positions by **numeric index** (`/_components/3`) are brittle -- they break the moment the
base game reorders components. Instead, address array elements by **content**, wrapped in `<...>`:

| Selector | Matches |
|---|---|
| `<Damage>` | the element whose `$t` type-key is `Damage` (shorthand) |
| `<id=pistol>` | the element whose `id` member is `"pistol"` |

A selector **must resolve to exactly one element**. If it matches zero or several, the operation fails
(and, by default, is silently skipped -- see below). Selector values are **case-sensitive**: `<damage>`
is not `<Damage>`.

**Insert positions** (for `add`) use a side-sign *outside* the brackets: `<SellPrice>-` inserts **after**
that element, `<SellPrice>+` **before** it; a lone `-`/`+` appends/prepends to the array.

## How patches stack

Patches apply after the file is parsed but before it becomes a C# object, in **load order** (base game
first, the highest-priority mod last). A patch is keyed to the **target path**, not to a single file,
so it applies to every template that loads at that path -- it is not bound to whichever copy won
first-match resolution. So when several mods patch the same file:

- Edits to **different** fields all land -- this is what makes mods compatible.
- Edits to the **same** field follow load order, and the highest-priority mod wins -- exactly like a
  whole-file override, but without wiping the other mod's unrelated edits.

### Cross-mod compatibility

Because a patch can test whether another pack is active, you can adapt to other mods instead of fighting
them. The `when` predicate takes:

| Predicate | Form | True when |
|---|---|---|
| `exists` | `{ "exists": "/_components/<Damage>" }` | the path is present |
| `equals` | `{ "equals": { "path": "/_components/<Damage>/_val", "value": 34.0 } }` | the value matches |
| `pack` | `{ "pack": "author.other_mod" }` or `{ "pack": ["uidA", "uidB"] }` | any named pack is active |
| `all` | `{ "all": [ … ] }` | all child predicates are true |
| `any` | `{ "any": [ … ] }` | any child predicate is true |
| `not` | `{ "not": { … } }` | the child predicate is false |

```json
{ "op": "conditional",
  "when": { "all": [ { "exists": "/_components/<Damage>" }, { "not": { "pack": "author.overhaul" } } ] },
  "pass": { "op": "replace", "path": "/_components/<Damage>/_val", "value": 45.0 } }
```

## Worked example: two mods, one file, no conflict

Two mods want to change the same rifle. One raises its **damage**, the other lowers its **reload cost**.
Shipping whole files, they'd collide -- only one would load. As patches, they touch **different paths**,
so both apply, in any load order.

**Mod A** -- `template/groundcombat/item/weapon/ballistic_rifle.patch`:

```json
{
  "$version": 1,
  "target": "template/groundcombat/item/weapon/ballistic_rifle.json",
  "operations": [
    { "op": "replace", "path": "/_components/<Damage>/_val", "value": 45.0 }
  ]
}
```

**Mod B** -- `template/groundcombat/item/weapon/ballistic_rifle.patch`:

```json
{
  "$version": 1,
  "target": "template/groundcombat/item/weapon/ballistic_rifle.json",
  "operations": [
    { "op": "replace", "path": "/_components/<ReloadCost>/_val", "value": 20.0 }
  ]
}
```

Enable both and the rifle ends up with 45 damage **and** a 20-AP reload. Had either mod instead shipped a
whole `ballistic_rifle.json`, the other's change would be silently lost -- the exact failure this system
exists to prevent.

## Gotchas & troubleshooting

- **A mis-addressed operation is silently skipped.** The engine is best-effort: a bad path, a
  wrong-cased or non-unique `<selector>`, or a `replace` on a missing member logs a warning and
  **skips** -- the file loads unpatched and nothing tells you in-game. This is the single most common
  reason "my patch does nothing." There is **no in-game "fail loud" toggle** for patch errors, so the
  reliable signal is `player.log`, which records `[JsonPatch]` / `[ContentPackState]` warnings naming
  the path an op couldn't resolve -- read it. (Log locations: [[Debugging|debugging]].) To catch
  *cross-mod* clashes before you launch, watch the mods-selector conflict badge (see
  [Seeing conflicts before you launch](#seeing-conflicts-before-you-launch)).
- **Patches apply to every template loaded at the target path -- and coexist with `$next-:-`
  overrides.** A patch is not tied to the single copy that wins first-match resolution; it applies to
  each template that loads at that path. A `$next-:-` override composes with your patch: it chains onto
  the pack below, inherits the full component set, and your patch applies to the result. (If the
  override and a patch touch the **same** component, ordinary last-writer-wins applies.) The case that
  still bites is a **non-`$next` whole-file override** -- a plain copy, or a `xenonauts-:-` override: it
  drops other mods' overrides, and if it lists fewer components than the base file, a `<selector>`
  pointing at a missing component finds nothing and skips. The robust arrangement: overrides use
  `$next-:-`, and value edits ship as **patches**.
- **A removed file can't be patched.** If any mod removes the target via `manifest.json`'s `RemoveFiles`
  (or a `.removed` sidecar), there's nothing there to patch.
- **Some files can't be patched at all:** `manifest.json`, `contentpacks.json`, `distributions.json`, and
  any `.patch` / `.removed` file are excluded.
- **Keys are case-sensitive and PascalCase.** Member names match the game's C# fields exactly (`_val`,
  `Damage`, `$content`), and `<selector>` values are compared exactly.
- **Comments don't survive.** The data format has no comment model; if the game ever rewrites the file,
  any `//` or `/* */` comments are stripped. Keep notes outside the patch.
- **If you package your mod as an AssetBundle,** include the `.patch` files in the bundle -- loose
  `.patch` files are only picked up from unpacked (loose-file) mods.
- **Save compatibility:** patching *existing* fields is save-safe -- it happens before deserialization,
  so a patched template loads exactly like an edited source file, with no campaign-version bump.
  Introducing a **new** typed value (one carrying a `$t`) has the same requirement as authoring it
  normally: its type must be registered.

### Seeing conflicts before you launch

The mods selector flags overlap between the mods you have **enabled**, live, with a colour badge:

- **Green** -- no overlap with another enabled mod.
- **Amber** -- two or more mods touch the same file but **compose** (for example, each patches a
  *different* component); the changes stack.
- **Red** -- two or more mods edit the **same component**, override the same template **without**
  `$next-:-`, or replace the same non-template data file; one mod's change wins and the other's is
  dropped.

Hover a mod for a summary. With **Developer Mode** on, the content-pack info panel adds a detailed,
per-file conflict report.

Two current limitations are worth knowing. It analyses **loose-file mods** -- mods packaged as an
AssetBundle aren't inspected yet. And it doesn't yet diff whole-file overrides precisely, so two mods
that each ship a **full-file `$next-:-` override** of the same template can show **Red** even though
they would actually compose. Patch-against-patch overlap *is* detected precisely, so for the
patch-first workflow this page recommends the badge is reliable; treat a Red on full-file overrides as
"worth a look," not a definite break.

## Testing your patch

1. Put the `.patch` in your mod (at the target's path with a `.patch` extension, or under `patches/`
   if it targets several assets) and enable the mod. Check the mods-selector conflict badge (see
   [Seeing conflicts before you launch](#seeing-conflicts-before-you-launch)) for clashes with your
   other enabled mods.
2. Start a new game (or load a save) and confirm the change in-game.
3. If nothing changed, open `player.log` and search for `[JsonPatch]` -- a skipped op names the path it
   couldn't resolve. The usual culprits: a wrong-cased `<selector>`, a selector matching zero/many
   elements, or a `replace` on a member that doesn't exist (use `add`).

## See Also

- [[Mod Definition|mod-definition]] -- manifest, mod structure, load order, and whole-file resolution
- [[Template Structure & Inheritance|templates-overview]] -- components, `Parent`, and `$next-:-`
- [[Content Packs & AssetBundle Loading|content-pack-loading]] -- how packs load and resolve
- [[Common Modding Recipes|modding-recipes]] -- step-by-step guides
- [[Debugging|debugging]] -- log locations and troubleshooting
