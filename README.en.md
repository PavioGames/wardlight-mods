# Wardlight mods

[Português](README.md)

Everything you need to make things for Wardlight: templates to copy, examples
that work, the game's textures and a guide. You can start without knowing how to
program.

> Wardlight is not released yet. Today it is with its testers, and what is here
> may grow with each update.

## The mod is yours

**The mod you make is yours. The server you open is yours.** PavioGames does not
own them, claims no rights over them, does not need to approve them and cannot
forbid them. You choose the licence, the price and where to publish.

That also makes them your responsibility. PavioGames did not make, does not review
and does not guarantee other people's mods or servers, and is not responsible for
what they do, charge or show. Whoever installs a mod or joins a server does so by
their own choice.

## Where to start

| I want to... | Go to |
|---|---|
| make my first mod | [Your first mod](#your-first-mod), just below |
| change how blocks look | [Texture packs](docs/guide.en.md#texture-packs) |
| see a finished mod | [`mods/exemplo/`](mods/exemplo/) |
| know everything a mod may use | [the guide](docs/guide.en.md) |
| ask an AI for help | send it this repository's link; its rules are in [`AGENTS.md`](AGENTS.md) |

**Mod or texture pack?** A pack only changes pictures. A mod adds things: blocks,
foods, recipes, sounds and rules.

## Your first mod

A berry cake that warms whoever eats it. It takes three text files.

1. **Download this repository:** the green **Code** button → **Download ZIP**.
2. **Copy the folder** `mods/modelo/` and name the copy `cake`. In `pack.txt`, put
   the mod's name and yours.
3. **In `things.txt`, the food:**

   ```
   [item berry_cake]
   name = Berry cake
   name.pt = Bolinho de frutas
   kind = food
   food = 3
   color = #A04060
   ```

4. **In `recipes.txt`, how it is made:** three berries, near a campfire.

   ```
   berries 3 -> berry_cake 1 | near campfire
   ```

5. **Create an `init.lua`** with what happens on eating it:

   ```lua
   function on_eat(thing)
       if thing == "berry_cake" then
           blocks.warmth(blocks.warmth() + 1)
           blocks.say("So warm!")
       end
   end
   ```

6. **Zip the folder** and put it in the game:
   - **Phone:** in the list of worlds, **Mods** → **Add a .zip**.
   - **PC:** drop the folder (not zipped) in the world's mods folder. The guide says
     [where it is](docs/guide.en.md#where-mods-live).

That is it. Change the numbers and see what happens. If something goes wrong, the
game shows the mod's name and the error on screen, and the other mods go on.

## Where to publish

**Wherever you like:** your own site, GitHub, itch.io.
[Nexus Mods](https://help.nexusmods.com/article/104-how-can-i-add-a-new-game-to-nexus-mods)
and [CurseForge](https://docs.curseforge.com/docs/getting-started/setting-up-your-game)
take new games, but Wardlight has no page on them yet.

**We do not keep other people's mods here.** This repository holds only our own
templates, examples and guide. Found a mistake in them, or have a question?
[Open an issue](https://github.com/PavioGames/wardlight-mods/issues).

Two tips for whoever publishes:

- use only pictures, sounds and texts that are yours or that you may use;
- say the mod is yours, not an official one from PavioGames.

## For whoever installs

A mod reads and deletes no files on your device, reaches no network and runs no
programs: the game is built to prevent it. But it can change the world it is in a
lot. Before installing, copy the world, and download from people you trust.

## What each folder holds

| Folder | What it holds |
|---|---|
| `mods/modelo/` | an empty mod, to copy |
| `mods/exemplo/` | a block, a food, recipes and a Lua script |
| `mods/exemplo-wasm/` | a script in C, compiled to WebAssembly |
| `texturas/modelo/` | an empty texture pack, to copy |
| `texturas/base/` | textures from the game itself, already a pack |
| `texturas/terreno-natural/` | a finished pack, at 64×64 |
| `nomes.txt` | the names of the textures a pack may replace |
| `tools/check.py` | checks your mod or pack before it goes into the game |

## Licences of what is here

- **Templates, examples, scripts and tools: [MIT No Attribution](LICENSE).** Copy,
  change, sell, with no credit and nothing to ask.
- **Texture packs in `texturas/`: [CC BY 4.0](LICENSE-ART.md).** Use them freely,
  saying whose they are.
- The voice packages in *Releases* are for the game to download and carry their own
  licences inside.

None of this reaches what is yours alone: your mod has the licence you choose.
