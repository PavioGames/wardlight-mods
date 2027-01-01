# The mods guide

[Português](guia.md) · [Back to the start](../README.en.md)

Written for update 26, the last one the testers have.

- [Where mods live](#where-mods-live)
- [What goes in a mod](#what-goes-in-a-mod)
- [Blocks and items](#blocks-and-items-thingstxt)
- [Recipes](#recipes-recipestxt)
- [Scripts](#scripts)
- [Texture packs](#texture-packs)
- [Playing together](#playing-together)
- [What a mod reaches](#what-a-mod-reaches)
- [When it goes wrong](#when-it-goes-wrong)

## Where mods live

Each world has its own. Copying the world copies its mods; deleting the world deletes
them.

- **Phone:** in the list of worlds, **Mods** → **Add a .zip**. The .zip may hold the
  files directly or a folder with them.
- **PC:** worlds are in the `worlds/` folder of the game's data (on Windows,
  `%APPDATA%\PavioGames\Wardlight\worlds`). The world `name.hpw` uses the folder
  `name.hpw.mods/`: each mod is a folder inside it.

## What goes in a mod

| File | What it is |
|---|---|
| `pack.txt` | name, author, version, description and, if you like, the licence |
| `things.txt` | new blocks and items |
| `recipes.txt` | new recipes, and the game's recipes taken away |
| `textures/` | 16×16 PNG pictures of the new blocks |
| `sounds/` | Ogg sounds that replace or add to the game's (`sounds/sfx/break.ogg`...) |
| `init.lua` | a script in Lua |
| `*.wasm` | a script compiled to WebAssembly, from any language |

Use only what you need: a mod may be a single file.

## Blocks and items (`things.txt`)

```
[block glowing_stone]
name = Glowing stone
name.pt = Pedra brilhante
color = #E0C860
accent = #8A6A20
texture = textures/glowing_stone.png
light = 1
tool = pick
tool_blows = 2

[item cheese]
name = Cheese
name.pt = Queijo
kind = food
food = 3
color = #F0D040
```

The name in brackets is what recipes and scripts use: lower case, no spaces, no
accents.

| Key | For | What it does |
|---|---|---|
| `name`, `name.pt` | both | the name in English and in Portuguese |
| `color`, `accent` | both | the colours, also used when there is no picture |
| `texture` | block | the picture; or `texture.top`, `texture.side`, `texture.bottom` |
| `light` | block | `1`: lights like a lamp |
| `transparent` | block | `1`: you can see through it |
| `solid` | block | `0`: you can walk through it |
| `blows` | block | blows with no tool; `0`: not broken by hand |
| `tool`, `tool_blows` | block | the right tool, and how many blows with it |
| `drops` | block | what it gives when broken, `stone 2` for example |
| `kind` | item | `material`, `tool`, `food` or `clothing` |
| `food` | item | how much it fills, from 0 to 10 |

The game's own things have lower case names too: `planks`, `stone`, `wood`, `stick`,
`flint`, `knife`, `raw_meat`, `berries`, `campfire`...

**Count on about 6 new things per world,** all mods together: that is the room left in
the inventory.

## Recipes (`recipes.txt`)

```
stone 2, lamp 1 -> glowing_stone 2 | tool pick
berries 3 -> cheese 1 | near campfire
remove planks
```

Up to two inputs and one output. If you like, `tool` asks for a tool and `near` asks
for a workstation close by (`kiln`, `stove` or `campfire`). `remove` takes away the
game's recipes that make that thing.

## Scripts

Lua and WebAssembly see the same game. To start, use Lua.

**Events:** the game calls these functions, if you write them.

| Event | When |
|---|---|
| `on_start()` | the world opened |
| `on_tick(dt)` | all the time; `dt` is the seconds since the last call |
| `on_break(x, y, z, thing)` | the player broke a block |
| `on_place(x, y, z, thing)` | the player placed a block |
| `on_cut(x, y, z, thing)` | the player cut a block with the saw |
| `on_eat(thing)` | the player ate |
| `on_craft(thing, count)` | the player crafted |

**Calls:** in Lua, `blocks.name(...)`.

| Call | What it does |
|---|---|
| `get_block(x, y, z)`, `set_block(x, y, z, thing)` | read and change a block |
| `get_form(x, y, z)`, `set_form(x, y, z, form)` | read and change its form (see below) |
| `player()`, `teleport(x, y, z)` | where the player is, and move them |
| `count(thing)`, `give(thing, n)`, `take(thing, n)` | the inventory |
| `health([v])`, `food([v])`, `warmth([v])` | health, food and warmth, 0 to 10; with `v`, changes it |
| `time([v])`, `day()` | the hour (0 to 1; 0.5 is noon) and the days gone by |
| `say(text)` | a message on screen |
| `set(setting, value)` | `hunger`, `cold`, `walk` or `jump`; 1 is normal |
| `replace(system)` | turns off the game's `hunger` or `cold`, for your script to handle |

**The form** is a number: the form, plus 8 × the direction, plus 32 if upside down.
Forms: 0 cube, 1 half, 2 ramp, 3 step, 4 and 5 ramp corners, 6 and 7 step corners.
Directions: 0 is +z, 1 is +x, 2 is −z, 3 is −x.

**In WebAssembly,** things are numbers (`thing_id("stone")`), texts go as a pointer and
a length, and each call is an import from the module `blocks`. An example in C, with
the command to compile it: [`script.c`](../mods/exemplo-wasm/src/script.c).

## Texture packs

A pack only changes how blocks look. A world may have several, and each player chooses
theirs.

1. Copy `texturas/modelo/` (empty) or `texturas/base/` (with the game's pictures).
2. In `pack.txt`, put the name, the author, the version and the size:
   `resolution = 16`, `32`, `64` or `128`.
3. Put the pictures in: square PNGs of that size, named as in
   [`nomes.txt`](../nomes.txt) (`stone.png`, `grass_top.png`...). Whatever is missing
   stays as in the game. A mod's block uses its own name, or with `_top`, `_side`,
   `_bottom`.
4. Zip it and, in the world's menu, **Textures** → **Add a .zip**. On PC, the folder goes
   in `name.hpw.textures/`, beside the world.

Each device shows the pack as far as its graphics quality allows: Light up to 16,
Medium up to 32, Fine the pack's own size. A 128 pack opens on a simple phone, only
less sharp.

## Playing together

The mod runs only on the host's device or server. Whoever joins downloads no file and
no code: they get only what is needed to show the mod's things (names, colours, small
pictures, sounds). Texture packs are the same: whoever joins picks one from the host's
list, and the host may lock everyone to one.

## What a mod reaches

Inside the game, a lot. Outside it, nothing: no files, no network, no programs. It is
the same for every mod, and it is what makes trying them safe.

- **Lua** has the libraries `table`, `string`, `math`, `utf8` and `coroutine`.
- **A script that takes too long** stops, and only that mod stops with it.
- **There are no shaders.**
- **Do a little at a time:** a script that changes many blocks at once weighs on a
  simple phone. Spread the work over several `on_tick`.

## When it goes wrong

- **Before it goes into the game** (with Python installed):
  `python3 tools/check.py mods/my-mod` or `python3 tools/check.py texturas/my-pack`. It
  checks `pack.txt` and the pictures.
- **In the game:** the error shows on screen with the mod's name, and the reason goes to
  the session's report, in the lines `blocks: [mod name]`.
- **The thing shows only as a colour:** the picture is not a 16×16 PNG, or the path in
  `things.txt` differs from the file's.
- **No answer here?** [Open an issue](https://github.com/PavioGames/wardlight-mods/issues).
