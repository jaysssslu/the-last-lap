# The Last Lap — Midnight Kart

[![make.fun · best-kart-racer-game-20261222-1600](https://make.fun/badge/best-kart-racer-game-20261222-1600.svg)](https://make.fun/bounty/best-kart-racer-game-20261222-1600?utm_source=github&utm_medium=readme&utm_campaign=best-kart-racer-game-20261222-1600)
[![rank](https://make.fun/badge/best-kart-racer-game-20261222-1600/jaysssslu/the-last-lap/rank.svg)](https://make.fun/bounty/best-kart-racer-game-20261222-1600/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=best-kart-racer-game-20261222-1600)
[![reward](https://make.fun/badge/best-kart-racer-game-20261222-1600/jaysssslu/the-last-lap/reward.svg)](https://make.fun/bounty/best-kart-racer-game-20261222-1600?utm_source=github&utm_medium=readme&utm_campaign=best-kart-racer-game-20261222-1600)

**Bounty:** [Make the best kart racer game](https://make.fun/bounty/best-kart-racer-game-20261222-1600)

One track. Six karts. Three laps. Drift the corners, hit the boost pads, and cross the line first.

## Play

Open `game/index.html` in a desktop browser (Chrome, Edge, Firefox, or Safari). No build step, no external requests, fully offline.

- **Arrow keys / WASD**: steer and throttle/brake
- **Space**: pause / resume
- **Touch**: on-screen buttons appear on touch devices
- **Sound**: toggle with the SOUND button

## Gameplay

- 6 karts on a compact oval circuit, 3 laps.
- Drift the corners to hold speed; hit blue boost pads for a temporary speed surge.
- HUD shows speed (km/h), lap, live position (x/6), and a minimap.
- Win by finishing 1st; the race ends with a victory/finish overlay and a "Race Again" button.

## Screenshots

| Cover | Start Grid |
|---|---|
| ![cover](screenshots/01-cover.png) | ![grid](screenshots/02-grid.png) |

| Drift + Boost | Finish — 1st |
|---|---|
| ![drift](screenshots/03-drift.png) | ![finish](screenshots/04-finish.png) |

## Structure

```
main.ts                 # entry, copies game/ and screenshots/ to output
vendor/makefun-game.ts  # vendored kit (unmodified)
game/index.html         # complete single-file game
screenshots/            # 4 deterministic screenshots via ?shot=
```

## Build (optional)

```bash
mkdir -p out
MAKEFUN_OUTPUT_DIR=out node main.ts
```

This copies game/ and screenshots/ into out/ and writes dossier.json. The game itself requires no build.
