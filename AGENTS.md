# For AI assistants (Claude, or any other)

This repository helps people make mods and texture packs for the game
Wardlight. Start with `README.md` (Portuguese) or `README.en.md` (English); the
full reference is `docs/guia.md` and `docs/guide.en.md`. Answer the person in
their own language, and explain things simply: many have never programmed.

## The mod belongs to the person

- Everything a person makes is theirs, under any licence and price they choose.
  Never add a PavioGames notice or licence to it, and never call it official.
- This repository keeps no one else's mods: do not open a pull request here with
  a person's mod. Help them publish it where they like.

## How things work

- **A texture pack is pictures only:** `pack.txt` (with `resolution` = 16, 32, 64
  or 128) and square PNGs of that size beside it, named as in `nomes.txt` (a
  mod's block by its own name). Scripts and new blocks go in a mod.
- **A mod reaches nothing outside the game:** the game gives scripts no files, no
  network and no programs, so do not write code that needs them.
- **No shaders**, in mods or packs: the game does not load them.
- `pack.txt` holds `name`, `version` and `author`; `license` is optional and the
  author's choice.
- Use only the events and calls in the guide. Do not invent one: if something is
  not there, say the game does not offer it yet.
- Run `python3 tools/check.py <folder>` and fix every error before saying it is
  done. It does not run the mod: say that the person still has to try it in the
  game.

## Making textures

The pack's resolution (16 by default), opaque unless the block is see-through
(glass, leaves, water). To match the game's look: simple shapes, a few colours,
soft noise. Start from the matching file in `texturas/base/` when there is one.
To make the PNG, use any tool you have (Python's standard library is enough:
`zlib` and `struct` write a valid PNG). Use only material the person made or may
use.

## Changing this repository itself

What is ours here (templates, examples, guide, tools) is original work, and the
two languages say the same thing.
