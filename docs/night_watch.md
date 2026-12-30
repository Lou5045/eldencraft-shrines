# Night Watch

Survive in the office from 12 to 6 AM. One hard mode, 3 minutes long. Starting it brings everyone inside the building to the office. One player on the cameras at a time, any number in the office.

## Install

1. Paste or build `blueprints/night_watch/fnaf4.bp`. Don't rotate or flip it.
2. Stand anywhere in the office and run `/function eldencraft:shrines/night_watch/install`.

To remove it, stand nearby and run `/function eldencraft:shrines/night_watch/uninstall`. That puts every block back.

Needs Create (doors), Another Furniture (the curtain) and Supplementaries (the blackboards are how install finds the office).

## Blocks it uses

| Block | Job |
|---|---|
| Button beside the blackboards | Starts the night. During the night, opens the cameras |
| Levers | Close the door on that side |
| Side buttons | Light the window on that side for 2 seconds. Any button type works |
| Window blackboards | Swapped for glass while the light is on. Their drawings are saved and put back |
| Amethyst | Animatronic spots. Hidden while installed |
| `another_furniture:purple_curtain` | Opens and closes in front of the third animatronic |
| Glass | Camera spots. Hidden while installed |
| `create:scorchia_pillar` | The doors. Install opens them so players can get in, uninstall puts them back |

An invisible barrier fills open doorways during a night so players stay in the office.

## Animatronic routes

| | Start | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|---|
| South | Stage | Dining room | Kitchen | South hall | Window | Doorway |
| North | Stage | Back room | Closet | Window | Doorway | |

Nothing moves for the first 15 seconds. They stand at the window for 4 seconds, then in the doorway for 4 seconds, then try to get in. A closed door sends them back to the stage.

When a night ends early, chat says why: which door was open, the power ran out, or nobody was left in the building.

## The curtain

A third animatronic hides behind the curtain. It only cares whether someone is watching camera 5. Never checking it loses the night in about 30 seconds.

1. Not watched for 16 seconds: the curtain opens.
2. Watched for 1.5 seconds while open: the curtain closes and the timer starts over.
3. Still not watched for 10 more seconds: it runs down the left hallway. It takes about 4 seconds to reach the left door.
4. Door closed: it knocks three times, takes 10% power and goes back. Door open: the night is lost.

## Cameras

1 North hall, 2 South hall, 3 Closet, 4 Dining room, 5 Curtain, 6 Back room. Number keys switch, sneak leaves. The viewer is invisible, though armor and held items still show. Players can glance around, but turning too far snaps the view back.

The kitchen has no camera. If something stays in there, circus music might play, and it cuts off when it leaves.

## Power meter

Above the hotbar: usage bars and the power left. One bar for being on, plus one for each closed door, each light and the cameras. More bars drain faster.

## Sounds

Cave sounds play every 35 to 80 seconds. Moves sometimes come with a short scary sound. Two scary sounds never play within 12 seconds of each other.

## Changing things

| To change | Edit |
|---|---|
| Difficulty, night length, curtain timing, look limit, music and scare chances | `settings` |
| Kitchen music | `kitchen/song` |
| Scary sounds | `ambient/scare` |
| Camera angles, spots, animatronic looks | `install/here`, then run install again |
| Loot for winning | `reward` |
| Door block | `door/north_close`, `door/south_close` |

Only install one Night Watch per world. Two would share the same power and clock.
