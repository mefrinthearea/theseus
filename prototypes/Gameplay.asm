// ============================================================
// Theseus Dungeon - ANI's PART: keyboard movement, keys, traps
// Hack assembly. Run in CPUEmulator (animation: No animation).
// Everything is a 16x16 block. col = 0..31 (screen word), row = 0..240 (pixels, step 16)
//
// SHARED VARIABLES (agree with Giorgi):
//   row, col        player position
//   keyRow, keyCol  key position,   keyOn = 1 while key is still on the map
//   trapRow,trapCol trap position
//   keys            how many keys collected
//   deaths          how many times a trap was hit
//
// PAINT (at the bottom) is a simple placeholder drawing routine so my
// part can be tested alone. Giorgi can replace the patterns/graphics.
//   doorRow,doorCol door position,  doorOn = 1 while the door is closed
// Inputs of PAINT: pr, pc (position), color (16-bit pattern), ret (return address)
// ============================================================

// ---------- INITIALIZATION ----------
@15
D=A
@col
M=D
@128
D=A
@row
M=D            // player starts at col 15, row 128

@25
D=A
@keyCol
M=D
@64
D=A
@keyRow
M=D            // key at col 25, row 64

@20
D=A
@trapCol
M=D
@128
D=A
@trapRow
M=D            // trap at col 20, row 128

@keyOn
M=1
@keys
M=0
@deaths
M=0

@28
D=A
@doorCol
M=D
@64
D=A
@doorRow
M=D            // door at col 28, row 64
@doorOn
M=1            // 1 = door is closed

@REDRAW
0;JMP          // draw the first picture

// ---------- MAIN LOOP: wait for a key ----------
(LOOP)
@KBD
D=M
@LOOP
D;JEQ          // no key pressed -> keep waiting
@key
M=D            // remember which key
@row
D=M
@oldRow
M=D
@col
D=M
@oldCol
M=D            // remember old position (to undo a move into a locked door)

// erase player at old position
@row
D=M
@pr
M=D
@col
D=M
@pc
M=D
@color
M=0
@BACK_ERASE
D=A
@ret
M=D
@PAINT
0;JMP
(BACK_ERASE)

// ---------- KEY DECODING (130 left, 131 up, 132 right, 133 down) ----------
@key
D=M
@130
D=D-A
@LEFT
D;JEQ
@key
D=M
@131
D=D-A
@UP
D;JEQ
@key
D=M
@132
D=D-A
@RIGHT
D;JEQ
@key
D=M
@133
D=D-A
@DOWN
D;JEQ
@AFTER_MOVE
0;JMP          // other key: ignore

// ---------- MOVEMENT with border checks ----------
(LEFT)
@col
D=M
@AFTER_MOVE
D;JEQ          // already at left border
@col
M=M-1
@AFTER_MOVE
0;JMP

(RIGHT)
@col
D=M
@31
D=D-A
@AFTER_MOVE
D;JEQ          // already at right border
@col
M=M+1
@AFTER_MOVE
0;JMP

(UP)
@row
D=M
@AFTER_MOVE
D;JEQ          // already at top border
@16
D=D-A
@row
M=D
@AFTER_MOVE
0;JMP

(DOWN)
@row
D=M
@240
D=D-A
@AFTER_MOVE
D;JEQ          // already at bottom border
@row
D=M
@16
D=D+A
@row
M=D
@AFTER_MOVE
0;JMP

// ---------- KEY PICKUP ----------
(AFTER_MOVE)
// ---------- DOOR: needs a key to pass ----------
@doorOn
D=M
@CHECK_KEY
D;JEQ          // door already open
@row
D=M
@doorRow
D=D-M
@CHECK_KEY
D;JNE
@col
D=M
@doorCol
D=D-M
@CHECK_KEY
D;JNE
@keys
D=M
@OPEN_DOOR
D;JGT          // have a key -> open
@oldRow
D=M
@row
M=D
@oldCol
D=M
@col
M=D            // locked: undo the move
@CHECK_KEY
0;JMP
(OPEN_DOOR)
@doorOn
M=0
@keys
M=M-1          // the key is used up

(CHECK_KEY)
@keyOn
D=M
@CHECK_TRAP
D;JEQ          // key already taken
@row
D=M
@keyRow
D=D-M
@CHECK_TRAP
D;JNE
@col
D=M
@keyCol
D=D-M
@CHECK_TRAP
D;JNE
// player is on the key -> collect it
@keyOn
M=0
@keys
M=M+1

// ---------- TRAP CHECK ----------
(CHECK_TRAP)
@row
D=M
@trapRow
D=D-M
@REDRAW
D;JNE
@col
D=M
@trapCol
D=D-M
@REDRAW
D;JNE
// player stepped on the trap -> back to start
@deaths
M=M+1
@15
D=A
@col
M=D
@128
D=A
@row
M=D

// ---------- REDRAW key, trap, player ----------
(REDRAW)
@doorOn
D=M
@SKIP_DOOR
D;JEQ
@doorRow
D=M
@pr
M=D
@doorCol
D=M
@pc
M=D
@32766
D=A
@color
M=D            // door look: big hollow-ish block
@BACK_DOOR
D=A
@ret
M=D
@PAINT
0;JMP
(BACK_DOOR)
(SKIP_DOOR)

@keyOn
D=M
@SKIP_KEY
D;JEQ
@keyRow
D=M
@pr
M=D
@keyCol
D=M
@pc
M=D
@4080
D=A
@color
M=D            // key look: horizontal bar
@BACK_KEY
D=A
@ret
M=D
@PAINT
0;JMP
(BACK_KEY)
(SKIP_KEY)

@trapRow
D=M
@pr
M=D
@trapCol
D=M
@pc
M=D
@21845
D=A
@color
M=D            // trap look: stripes
@BACK_TRAP
D=A
@ret
M=D
@PAINT
0;JMP
(BACK_TRAP)

@row
D=M
@pr
M=D
@col
D=M
@pc
M=D
@color
M=-1           // player look: solid block
@BACK_PLAYER
D=A
@ret
M=D
@PAINT
0;JMP
(BACK_PLAYER)

// ---------- one move per key press ----------
(WAIT_RELEASE)
@KBD
D=M
@WAIT_RELEASE
D;JNE
@LOOP
0;JMP

// ============================================================
// PAINT: draws 'color' into the 16x16 block at (pr, pc)
// addr = SCREEN + pr*32 + pc
// ============================================================
(PAINT)
@pr
D=M
@addr
M=D            // addr = pr
D=D+M
M=D            // pr*2
D=D+M
M=D            // pr*4
D=D+M
M=D            // pr*8
D=D+M
M=D            // pr*16
D=D+M
M=D            // pr*32
@pc
D=M
@addr
M=D+M
@SCREEN
D=A
@addr
M=D+M
@16
D=A
@i
M=D
(PAINT_LOOP)
@color
D=M
@addr
A=M
M=D            // RAM[addr] = color
@32
D=A
@addr
M=D+M          // next pixel row
@i
MD=M-1
@PAINT_LOOP
D;JGT
@ret
A=M
0;JMP          // return to caller