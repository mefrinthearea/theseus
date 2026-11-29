// ------------------------------------------------------------
// 02 | Stone walls
// ------------------------------------------------------------
// Set base, width (words) and height (pixel rows) for each wall.
// DRAW_WALL paints three brick rows and one mortar row repeatedly.

// Top wall: 32 words wide, 16 pixels high.
    @16384
    D=A
    @base
    M=D
    @32
    D=A
    @width
    M=D
    @16
    D=A
    @height
    M=D

    @TOP_DONE
    D=A
    @returnAddress
    M=D
    @DRAW_WALL
    0;JMP

(TOP_DONE)

// Bottom wall: same dimensions, starting at row 240.
    @24064
    D=A
    @base
    M=D
    @32
    D=A
    @width
    M=D
    @16
    D=A
    @height
    M=D

    @BOTTOM_DONE
    D=A
    @returnAddress
    M=D
    @DRAW_WALL
    0;JMP

(BOTTOM_DONE)

// Left wall: one word wide, excluding the top and bottom bands.
    @16896
    D=A
    @base
    M=D
    @1
    D=A
    @width
    M=D
    @224
    D=A
    @height
    M=D

    @LEFT_DONE
    D=A
    @returnAddress
    M=D
    @DRAW_WALL
    0;JMP

(LEFT_DONE)

// Right wall: same dimensions, last word of each row.
    @16927
    D=A
    @base
    M=D
    @1
    D=A
    @width
    M=D
    @224
    D=A
    @height
    M=D

    @RIGHT_DONE
    D=A
    @returnAddress
    M=D
    @DRAW_WALL
    0;JMP

(RIGHT_DONE)
    @level
    D=M
    @2
    D=D-A
    @LABYRINTH
    D;JEQ
    @level
    D=M
    @3
    D=D-A
    @TRAP_CHAMBER
    D;JEQ

