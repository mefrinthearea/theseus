from pathlib import Path

# Hack has no imports: concatenate modules in execution order.
root = Path(__file__).resolve().parent
modules = (
    "Init.asm",
    "RoomWalls.asm",
    "Level1.asm",
    "Exit.asm",
    "Gameplay.asm",
    "Graphics.asm",
    "Level2.asm",
    "TrapControl.asm",
    "Level3.asm",
)
source = b"".join((root / "src" / name).read_bytes() for name in modules)
(root / "Main.asm").write_bytes(source)
print(f"Built Main.asm: {len(source.splitlines())} lines")
