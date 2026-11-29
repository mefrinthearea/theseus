# THESEUS — The Labyrinth of Crete

**A mythological dungeon adventure built entirely in Hack Assembly.**

`Nand2Tetris` · `Hack Assembly` · `Computer Architecture` · `CS411`

---

## Overview

THESEUS is a low-level dungeon adventure inspired by the Greek myth of Theseus and the Minotaur.

Developed for the Nand2Tetris course at Ilia State University, the project demonstrates how an interactive graphical application can operate directly on the Hack computer using memory-mapped input and output, registers, binary instructions and RAM.

The game runs without a game engine, operating system, graphical library or high-level runtime.

## Gameplay

Guide Theseus through a series of ancient chambers, navigate obstacles, avoid deadly traps and progress deeper into the Labyrinth of Crete.

### Controls

| Key | Action     |
| --- | ---------- |
| ↑   | Move up    |
| ↓   | Move down  |
| ←   | Move left  |
| →   | Move right |

Movement occurs on a 16 × 16 pixel grid, with one step per key press.

### Levels

| Level | Chamber            | Description                                                            | Status   |
| ----- | ------------------ | ---------------------------------------------------------------------- | -------- |
| I     | Entrance Hall      | Navigate an ancient hall decorated with stone walls and Greek pillars. | Complete |
| II    | The Labyrinth      | Find a path through alternating stone barriers and narrow passages.    | Complete |
| III   | Chamber of Traps   | Avoid deadly spike strips and navigate through safe passages.          | Complete |
| IV    | Locked Sanctuary   | Collect keys and unlock restricted passages.                           | Planned  |
| V     | Minotaur's Chamber | Confront the guardian of the labyrinth.                                | Planned  |

The current release contains three connected playable levels. Touching a trap in Level III increments the death counter and restarts the chamber.

## Features

- Custom 16 × 16 Theseus character sprite.
- Bitmap-based graphics and typography.
- Ancient Greek architectural decorations.
- Reusable stone wall, pillar and spike rendering routines.
- Memory-mapped keyboard input.
- Grid-based character movement.
- Pixel-based obstacle collision detection.
- Coordinate-based trap detection.
- Automatic level transitions.
- Respawning and RAM-based death tracking.
- Modular assembly source architecture.

## Technical Architecture

### Hack Computer

The project operates within the specifications of the Nand2Tetris Part I hardware platform.

| Component            | Specification         |
| -------------------- | --------------------- |
| CPU                  | Hack 16-bit processor |
| Language             | Hack Assembly         |
| Screen resolution    | 512 × 256 pixels      |
| Screen memory        | RAM[16384–24575]      |
| Keyboard register    | RAM[24576]            |
| Screen word width    | 16 pixels             |
| Words per screen row | 32                    |
| Player movement step | 16 pixels             |

### Memory-Mapped Graphics

Every screen word represents 16 horizontal pixels. A binary value of 1 represents a black pixel, while 0 represents a white pixel.

For a word-aligned horizontal coordinate, the screen address is calculated as:

`address = 16384 + 32 × y + x / 16`

Since the Hack instruction set does not include multiplication, the movement system calculates multiplication by 32 through five consecutive doubling operations.

Character sprites, architectural decorations and lettering are rendered by writing bitmap patterns directly into screen memory.

### Rendering Routines

The graphics system uses reusable assembly routines with manually managed return addresses.

| Routine          | Purpose                              |
| ---------------- | ------------------------------------ |
| `DRAW_WALL`      | Render rectangular brick walls       |
| `DRAW_PILLAR`    | Render Greek architectural pillars   |
| `COPY_ROW`       | Repeat bitmap rows vertically        |
| `OVERLAY_COLUMN` | Overlay vertical decorative patterns |
| `DRAW_PLAYER`    | Render the Theseus character         |
| `DRAW_SPIKES`    | Render vertical spike strips         |

Because Hack Assembly has no native CALL or RET instructions, routines return through an address stored in RAM.

### Gameplay System

The control module reads the keyboard register, decodes arrow-key input and calculates the player's proposed position.

Before accepting movement, the program checks the destination for traps and solid graphics.

- Empty destination: movement accepted.
- Solid obstacle: movement rejected.
- Deadly trap: death counter incremented and chamber restarted.
- Exit: advance to the next implemented level.

## Project Structure

```text
Theseus/
├── Main.asm
├── build.py
├── README.md
├── .gitignore
│
├── src/
│   ├── Init.asm
│   ├── RoomWalls.asm
│   ├── Level1.asm
│   ├── Level2.asm
│   ├── Level3.asm
│   ├── Exit.asm
│   ├── Graphics.asm
│   ├── Gameplay.asm
│   └── TrapControl.asm
│
└── prototypes/
    ├── Graphics.asm
    └── Gameplay.asm
```

### Source Modules

| File              | Responsibility                             |
| ----------------- | ------------------------------------------ |
| `Init.asm`        | Initialization and screen clearing         |
| `RoomWalls.asm`   | Shared chamber boundaries                  |
| `Level1.asm`      | Entrance Hall layout                       |
| `Level2.asm`      | Labyrinth layout                           |
| `Level3.asm`      | Chamber of Traps layout                    |
| `Exit.asm`        | Shared exit graphics                       |
| `Graphics.asm`    | Reusable rendering routines                |
| `Gameplay.asm`    | Input, movement, collision and progression |
| `TrapControl.asm` | Trap detection and respawning              |
| `Main.asm`        | Combined, executable assembly program      |
| `build.py`        | Source module concatenation utility        |

The `prototypes/` directory preserves the original graphics and gameplay implementations developed before integration.

## Running the Game

### Requirements

- Nand2Tetris CPU Emulator
- Python 3, only if rebuilding the source modules

### Run

1. Open the Nand2Tetris CPU Emulator.
2. Load `Main.asm`.
3. Set animation mode to **No animation**.
4. Enable keyboard input.
5. Run the program.
6. Use the arrow keys to navigate the labyrinth.

No compilation or additional installation is required when using the provided `Main.asm` in the CPU Emulator.

### Build from Source

Hack Assembly does not support native imports or separate compilation of modules. The project therefore includes a lightweight Python utility that concatenates the assembly modules in the required execution order.

From the project directory:

```bash
python3 build.py
```

The generated `Main.asm` can then be loaded directly into the CPU Emulator.

Python is used exclusively as a development utility. The game itself runs entirely in Hack Assembly.

## Testing

The project has been manually tested using the official Nand2Tetris CPU Emulator.

| Test                       | Status            |
| -------------------------- | ----------------- |
| Screen initialization      | Passed            |
| Character rendering        | Passed            |
| Four-direction movement    | Passed            |
| Wall and pillar collisions | Passed            |
| Entrance Hall navigation   | Passed            |
| Labyrinth navigation       | Passed            |
| Level transitions          | Passed            |
| Trap chamber gameplay      | Manually verified |

Testing is focused on the current three-level prototype. Exhaustive automated testing is not yet included in the repository.

## Development Team

### Giorgi Meparishvili — Graphics and Level Design

- Character sprite design.
- Bitmap graphics and typography.
- Architectural decorations.
- Reusable drawing routines.
- Chamber and labyrinth layouts.
- Graphics and gameplay integration.

GitHub: [@mefrinthearea](https://github.com/mefrinthearea)

### Ani Loladze — Gameplay and Control

- Keyboard input handling.
- Grid-based movement.
- Coordinate management.
- Original trap and respawning logic.
- Original key and locked-door prototype.

GitHub: [@ezekiel-444](https://github.com/ezekiel-444)

### Integration

The original graphics and gameplay prototypes form the basis of the integrated game. Subsequent development combines these components into a modular three-level implementation.

AI assistance was used during development, integration, refactoring and documentation.

## Academic Objectives

This project explores fundamental concepts from Nand2Tetris Part I:

- Binary representation and Boolean operations.
- Registers and memory addressing.
- Hack machine language.
- Memory-mapped input and output.
- CPU instruction execution.
- Assembly labels, loops and conditional jumps.
- Manual implementation of reusable routines.
- Hardware-level application development.

## References

- Nisan, N. and Schocken, S. _The Elements of Computing Systems_. MIT Press.
- [Nand2Tetris — Project 4: Machine Language](https://www.nand2tetris.org/project04)
- [Nand2Tetris — Project 5: Computer Architecture](https://www.nand2tetris.org/project05)
- [Nand2Tetris — Project 6: Assembler](https://www.nand2tetris.org/project06)

---

**Ilia State University — Computer Science**

CS411 · Nand2Tetris · Fall 2026

_Built from the hardware up._
