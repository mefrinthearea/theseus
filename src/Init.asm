// THESEUS - The Labyrinth of Crete
// Levels 1-3: Entrance Hall, Labyrinth and Chamber of Traps
//
// Screen: 512 x 256 pixels; 32 words per row, 16 pixels per word.
// Address = 16384 + 32*y + x/16 (for word-aligned x).
// Bit 0 is the leftmost pixel; 1 is black and 0 is white.
// Decimal constants encode bitmap rows. D=-A loads signed patterns
// whose highest bit is set; @32767 followed by D=D+1 loads 0x8000.
//
// Drawing calls: store the resume label in returnAddress, then jump
// to the routine. A routine returns with @returnAddress / A=M / 0;JMP.
// Scratch variables are shared; calls are not nested.

// ------------------------------------------------------------
// 01 | Screen initialization
// ------------------------------------------------------------
// Clear screen so restarting produces the same scene.

// Start in the Entrance Hall.
    @deaths
    M=0
    @level
    M=1

(LOAD_ROOM)
// Start at SCREEN and clear all 8192 words.
    @16384
    D=A
    @pointer
    M=D
    @8192
    D=A
    @counter
    M=D

(CLEAR_SCREEN)
    @pointer
    A=M         // Retrieve the actual screen address
    M=0
    @pointer
    M=M+1
    @counter
    MD=M-1      // Decrement counter and copy result to D
    @CLEAR_SCREEN
    D;JGT

