# Aimbot V3

A lightweight Roblox combat script featuring aimbot, ESP, and bullet modifiers.

## Features

- **Aimbot** — hold RMB to snap your camera to the closest player within the FOV ring
- **ESP** — boxes, names, and health over players. Green = teammate, red = enemy
- **Bullet velocity** — bullets travel at 100,000 studs/s with gravity disabled (no drop-off)
- **Team check** — skips teammates when aiming
- **Target part cycling** — Head / UpperTorso / Torso / HumanoidRootPart / Body

## Hotkeys

| Key | Action |
|-----|--------|
| **RMB** | Hold to aim lock |
| **F1** | Hide / show the whole UI + FOV ring |
| **F2** | Toggle bullet velocity + no drop-off |
| **F3** | Unload the script |
| **F4** | Toggle ESP |
| **F6** | Cycle target body part |
| **F8** | Toggle team check |

## Usage

1. Execute the script in your executor of choice
2. Hold **RMB** to aim — the camera snaps to the nearest player inside the rainbow FOV ring
3. Press **F4** to enable ESP
4. Press **F8** to skip teammates
5. Press **F1** to hide the UI for a clean screen while everything keeps running

## Requirements

- Roblox executor with `Drawing` API support for ESP and FOV ring
- Full metatable access for the bullet velocity hook

## Disclaimer

For educational purposes. Use only in environments where you have permission. Using this in violation of Roblox's Terms of Service or a specific game's rules can result in a ban.
