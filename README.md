[README.md](https://github.com/user-attachments/files/36357894/README.md)
# Tails' Sky Patrol — Widescreen PC Port (Game Gear)

A native Windows/Linux port of **Tails' Sky Patrol** (Sega Game Gear, 1995) that plays in **widescreen** instead of the Game Gear's narrow 160×144 screen. It runs on its own small Game Gear engine (Z80, video chip and sound chip) with an SDL2 frontend, and adds an in-game menu with cheats.

**No ROM is included.** You need your own copy of the game.

---

## Features

### Widescreen
- **About 16:9 during levels.** You see 248×144 instead of 160×144, which is 88 extra pixels of real playfield, more than half as much again.
- **Real level graphics, not stretched.** Sky Patrol keeps the console's whole 256-pixel-wide background filled as it scrolls, even though the Game Gear screen only shows 160 pixels of it. This port simply stops cropping that picture. Nothing is drawn in, mirrored or guessed.
- **No seam.** The leftmost 8 pixels, where the game's wrapping background joins up, are hidden.
- **Menus and story screens stay native.** The title, menus and "TRAINING AREA / READY?" screens show the original 160×144 picture, centred, because their text is laid out for the small screen.
- **Widescreen on/off** at any time from the F1 menu.

### Cheats and options (F1 menu, game pauses while open)
- **Invincible:** Tails can't be hurt by enemies or hazards, and stops at the bottom of the screen instead of falling to his death. Tested over about 54,000 frames of random play with no deaths.
- **Unlimited lives:** keeps the life counter at 9.
- **Unlimited flight energy:** keeps Tails' flight meter full.
- **Widescreen** and **vsync** toggles.

### PC features
- **Plug and play:** drop the ROM in the folder and run `play.bat`. The game is recognised automatically.
- **Controller support** through SDL (Xbox/XInput, PlayStation, Switch and more), with hot-plug. Add a `gamecontrollerdb.txt` next to the exe for extra pad mappings.
- **Display options:** fullscreen, sharp or smooth filtering, integer scaling, stretch, black or mirrored side bars, and a resizable window.
- **Accurate timing:** paced at the Game Gear's 59.92 Hz, with SN76489 sound at 44.1 kHz.
- **IPS patch support** (`--patch FILE.ips`), applied in memory. Your ROM file is never modified.
- **Also plays Sonic Blast (Game Gear) in widescreen.** The same program recognises it and uses a separate mode that draws the side areas from the level data, with its own cheats and zone select.
- **Libretro fallback** for other Game Gear ROMs, through a core such as Genesis Plus GX (not included).

---

## Getting started (Windows)

1. Download the latest release zip and extract it.
2. Put your **Tails' Sky Patrol** Game Gear ROM (`.gg`) in the folder. Any file name works.
3. Double-click `play.bat`.

## Controls

| Action | Keyboard | Gamepad |
|---|---|---|
| D-pad | Arrow keys | D-pad / left stick |
| Button 1 | Z | A / X |
| Button 2 | X | B / Y |
| Start | Enter | Start |
| Menu | F1 | — |
| Cycle view (wide / native / 4:3) | V | — |
| Fullscreen | F11 | — |
| Filter / Integer scale / Stretch | F / I / S | — |
| Side bars (black / mirrored) | B | — |
| Quit | Esc | — |

In the F1 menu, use the arrow keys to move, Enter or Z to toggle, and F1 or Esc to close.

## Command line

```
ggfrontend [options] game.gg
  --scale N              initial window scale (default 4)
  --view MODE            wide (default), native, 4:3
  --fullscreen --linear --integer --stretch
  --bars black|mirror    fill for the side bars
  --patch FILE.ips       apply an extra IPS patch in memory
  --engine auto|builtin|libretro, --core PATH   use a libretro core instead
```

---

## Building from source

**Linux** (needs `libsdl2-dev`):
```sh
make
./ggfrontend skypatrol.gg
```

**Windows (MSYS2 MinGW64 shell):**
```sh
pacman -S mingw-w64-x86_64-gcc mingw-w64-x86_64-SDL2 make
make
```

**Cross-compiling for Windows from Linux** (mingw-w64 plus the SDL2 `-mingw` dev package):
```sh
x86_64-w64-mingw32-gcc -O2 -I$SDL/include/SDL2 -Dmain=SDL_main frontend.c ggcore.c \
  -o ggfrontend.exe -L$SDL/lib -lmingw32 -lSDL2main -lSDL2 -static-libgcc
```
Ship `SDL2.dll` next to the exe.

ROM files and third-party DLLs are listed in `.gitignore` so they can't be committed by accident.

---

## Known limits

- **Enemies and items appear late at the new edges.** The game places them for a 160-pixel screen, so they pop in about 48 pixels further in than the edge of the wider picture.
- **The side areas have mostly been checked in the first Training Area stage.** Later stages may show seams or out-of-date tiles at the far edges if the game fills its background less far ahead there. Press F12 at such a spot to save a debug dump, and attach it to an issue.
- **No level select yet.** The game's stage variable hasn't been found.
- **No save states.**

## Technical notes

- The game is recognised by its 256 KB size, its `TMR SEGA` header and its checksum `3368h`.
- **Invincible** works by forcing the game's hit test (at `4032h`) to report "no hit", and by turning the "fell off the bottom" check (at `42E4h`) into a stop at the floor.
- **Unlimited flight energy** holds RAM `$D78E` at its maximum value, `20h`.
- Widescreen frames take rows 24–168 of the 256×192 frame, minus the left 8 pixels.

## Licence

The source code is released under the **MIT License** (see [`LICENSE`](LICENSE)). Windows releases ship with SDL2, which is under the zlib licence.

## Legal

Tails' Sky Patrol, Sonic Blast and Sonic the Hedgehog are trademarks of SEGA. This project is not affiliated with or endorsed by SEGA, and it contains no game data.
