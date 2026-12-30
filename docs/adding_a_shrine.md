# Adding a shrine

Pick a short ID, like `sand_run`, and a short prefix for its scores and tags, like `ec.sr`.

1. Make `datapack/data/eldencraft/function/shrines/<id>/` with these files:

| File | When it runs |
|---|---|
| `load` | On `/reload`. Create scoreboards here |
| `enter` | First player walks in |
| `tick` | 20 times a second while someone is inside |
| `leave` | Last player walks out. Put the build back here |
| `player_left` | As a player who died or teleported away mid-shrine |
| `install` | Run once by a builder. Places the markers |

2. Add `load` to `tags/function/shrine_load.json` and `player_left` to `tags/function/shrine_player_left.json`.
3. In `install`, summon the shrine marker:

```
summon minecraft:marker ~ ~ ~ {Tags:["ec.shrine"],data:{id:"<id>",x:-5.5d,y:-1.0d,z:-16.5d,dx:35,dy:5,dz:32}}
```

`x y z` is the building's lowest corner measured from the marker. `dx dy dz` is its size minus 1.

4. While a player is in a run, give them the tag `ec.playing` so the engine can clean up after them.
5. Put screens and sounds in `resourcepack/assets/eldencraft/` under a folder named after the ID.
6. Add the blueprint to `blueprints/<id>/`, a page in `docs/`, and a row in the README.
7. Run `python tools/check.py`.

Keep buildings under 60 blocks from the marker to the farthest corner. Past that, raise the 64 in `engine/tick` and `engine/shrine`.
