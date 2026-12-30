# Night Watch

Survive in the office from 12 to 6 AM. One hard mode, 3 minutes long. One player on the cameras at a time, any number in the office.

## Install

1. Paste or build `blueprints/night_watch/fnaf-buildonly2.bp`. Don't rotate or flip it.
2. Stand anywhere in the office and run `/function eldencraft:shrines/night_watch/install`.

To remove it, stand nearby and run `/function eldencraft:shrines/night_watch/uninstall`. That puts every block back.

Needs Create (doors) and Supplementaries (the blackboards are how install finds the office).

## Blocks it uses

| Block | Job |
|---|---|
| Button beside the blackboards | Starts the night. During the night, opens the cameras |
| Levers | Close the door on that side |
| Side buttons | Light the window on that side for 2 seconds. Any button type works |
| Black concrete outside the windows | Cleared while the light is on |
| Amethyst | Animatronic spots. Hidden while installed |
| Glass | Camera spots. Hidden while installed |
| `create:scorchia_pillar` | The doors. Install opens them so players can get in, uninstall puts them back |

An invisible barrier fills open doorways during a night so players stay in the office.

## Animatronic routes

| | Start | 1 | 2 | 3 |
|---|---|---|---|---|
| South | Stage | Party room | South hall | South window |
| North | Stage | Back room | Closet | North window |

Nothing moves for the first 15 seconds. At the window they wait 3 seconds, then try the door.

When a night ends early, chat says why: which door was open, the power ran out, or nobody was left in the building.

## Cameras

1 South hall, 2 North hall, 3 Closet, 4 Stage, 5 Party room, 6 Back room. Number keys switch, sneak leaves.

## Changing things

| To change | Edit |
|---|---|
| Difficulty and night length | `settings` |
| Camera angles, spots, animatronic looks | `install/here`, then run install again |
| Loot for winning | `reward` |
| Door block | `door/north_close`, `door/south_close` |

Only install one Night Watch per world. Two would share the same power and clock.
