# Eldencraft Shrines

One data pack and one resource pack for every shrine. Minecraft 1.21.1, Fabric.

| Folder | What it is |
|---|---|
| `datapack/` | All shrine logic |
| `resourcepack/` | Shrine screens and sounds |
| `blueprints/` | Axiom blueprints, one folder per shrine |
| `docs/` | How each shrine works, and how to add one |
| `tools/` | Check and zip the packs |
| `tests/` | Plays shrines in a small simulator |

## Shrines

| Shrine | ID | Docs |
|---|---|---|
| Night Watch (FNAF style) | `night_watch` | [docs/night_watch.md](docs/night_watch.md) |

## Install

1. Run `python tools/build.py`. The zips land in `dist/`.
2. Put `eldencraft_shrines_data.zip` in the world's `datapacks` folder.
3. Put `eldencraft_shrines_resources.zip` in `resourcepacks` and turn it on.
4. Run `/reload`, then the shrine's install command from its docs.

Delete any older `eldencraft_shrines_data.zip` first. Two copies will fight each other.

## How the right shrine gets called

1. Installing a shrine places one invisible marker. Its data holds the shrine ID and the size of the building.
2. `engine/tick` checks each loaded marker. If nobody is near, it stops there.
3. If a player is inside the building, the engine calls that shrine's `enter` once, then its `tick` every tick.
4. When the last player leaves, it calls that shrine's `leave` once.

Shrines never call each other. Each one keeps its own scores and tags, so they can't clash.
