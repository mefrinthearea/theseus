// ------------------------------------------------------------
// 07 | Player initialization and gameplay
// ------------------------------------------------------------
// Movement follows Ani's 16 x 16 grid and arrow-key decoder.
// row is a pixel coordinate; col is a screen-word coordinate.
// playerPosition is the corresponding screen address.
// Spawn at (64,128), aligned to the movement grid.
    @128
    D=A
    @row
    M=D
    @4
    D=A
    @col
    M=D
    @20484
    D=A
    @playerPosition
    M=D
    @exitReached
    M=0

    @PLAYER_DONE
    D=A
    @returnAddress
    M=D
    @DRAW_PLAYER
    0;JMP

(PLAYER_DONE)
    @WAIT_RELEASE
    0;JMP

// Wait for input and remember the old coordinates.
(LOOP)
    @KBD
    D=M
    @LOOP
    D;JEQ
    @key
    M=D
    @row
    D=M
    @oldRow
    M=D
    @col
    D=M
    @oldCol
    M=D

// Decode arrow keys: 130 left, 131 up, 132 right, 133 down.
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
    @WAIT_RELEASE
    0;JMP

// Propose a move. Stay inside the 16-pixel wall boundary.
(LEFT)
    @col
    D=M
    @1
    D=D-A
    @WAIT_RELEASE
    D;JLE
    @col
    M=M-1
    @CHECK_MOVE
    0;JMP

(RIGHT)
    @col
    D=M
    @30
    D=D-A
    @WAIT_RELEASE
    D;JGE
    @col
    M=M+1
    @CHECK_EXIT
    0;JMP

(UP)
    @row
    D=M
    @16
    D=D-A
    @WAIT_RELEASE
    D;JLE
    @row
    M=D
    @CHECK_MOVE
    0;JMP

(DOWN)
    @row
    D=M
    @224
    D=D-A
    @WAIT_RELEASE
    D;JGE
    @row
    D=M
    @16
    D=D+A
    @row
    M=D
    @CHECK_MOVE
    0;JMP

// The decorative arrow marks the exit trigger. A rightward move
// from column 28 at row 112 or 128 leads to the open doorway.
(CHECK_EXIT)
    @col
    D=M
    @29
    D=D-A
    @CHECK_MOVE
    D;JNE
    @row
    D=M
    @112
    D=D-A
    @EXIT_LEVEL
    D;JEQ
    @row
    D=M
    @128
    D=D-A
    @CHECK_MOVE
    D;JNE

(EXIT_LEVEL)
    @31
    D=A
    @col
    M=D
    @exitReached
    M=1

// Convert row and col into a screen address using Ani's doubling
// method: row * 32 + col + SCREEN. Five doublings multiply by 32.
(CHECK_MOVE)
    @row
    D=M
    @candidate
    M=D
    D=D+M
    M=D
    D=D+M
    M=D
    D=D+M
    M=D
    D=D+M
    M=D
    D=D+M
    M=D
    @col
    D=M
    @candidate
    M=D+M
    @SCREEN
    D=A
    @candidate
    M=D+M

// Exit landing is inside the cleared opening, beyond the arrow.
    @exitReached
    D=M
    @ACCEPT_MOVE
    D;JNE

// Ani-style trap coordinate check comes before solid-pixel collision.
    @level
    D=M
    @3
    D=D-A
    @CHECK_TRAP
    D;JEQ

(CHECK_SOLID)
// Check all 16 words of the destination before erasing the player.
// Any black pixel blocks movement. The old and new tiles do not overlap.
    @candidate
    D=M
    @pointer
    M=D
    @16
    D=A
    @counter
    M=D

(COLLISION_LOOP)
    @pointer
    A=M
    D=M
    @REJECT_MOVE
    D;JNE
    @32
    D=A
    @pointer
    M=D+M
    @counter
    MD=M-1
    @COLLISION_LOOP
    D;JGT

// Accepted: clear the old sprite, then draw at the new address.
(ACCEPT_MOVE)
    @playerPosition
    D=M
    @pointer
    M=D
    @16
    D=A
    @counter
    M=D

(ERASE_PLAYER)
    @pointer
    A=M
    M=0
    @32
    D=A
    @pointer
    M=D+M
    @counter
    MD=M-1
    @ERASE_PLAYER
    D;JGT

    @candidate
    D=M
    @playerPosition
    M=D
    @MOVE_DONE
    D=A
    @returnAddress
    M=D
    @DRAW_PLAYER
    0;JMP

(MOVE_DONE)
    @exitReached
    D=M
    @NEXT_LEVEL
    D;JNE
    @WAIT_RELEASE
    0;JMP

// Rejected: restore the coordinates; the screen was not changed.
(REJECT_MOVE)
    @oldRow
    D=M
    @row
    M=D
    @oldCol
    D=M
    @col
    M=D

// One move per key press, as in Ani's prototype.
(WAIT_RELEASE)
    @KBD
    D=M
    @WAIT_RELEASE
    D;JNE
    @LOOP
    0;JMP

// Advance to the next room; room 3 is the current endpoint.
(NEXT_LEVEL)
    @level
    D=M
    @3
    D=D-A
    @END
    D;JEQ
    @level
    M=M+1
    @LOAD_ROOM
    0;JMP

// Stop at the final implemented exit.
(END)
    @END
    0;JMP

