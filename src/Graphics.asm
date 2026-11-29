// ------------------------------------------------------------
// 08 | Drawing routines
// ------------------------------------------------------------
// ------------------------------------------------------------
// DRAW_WALL | Draw a rectangular stone wall.
// Inputs: base (first word), width (words), height (pixel rows),
//         returnAddress (resume label). Width and height must be positive.
// Process: choose a brick/mortar pattern, paint across, move down.
// Changes: base, height, wallRow, pattern, pointer, counter.
// ------------------------------------------------------------

(DRAW_WALL)
    @0
    D=A
    @wallRow
    M=D

// Choose the brick pattern from the current row number.

(WALL_ROW)
    @wallRow
    D=M
    @3
    D=D&A       // Keep low two bits: row modulo 4
    @3
    D=D-A
    @WALL_MORTAR
    D;JEQ
    @wallRow
    D=M
    @4
    D=D&A       // Bit 2 alternates the seam every four rows
    @WALL_SHIFT
    D;JNE
    @2
    D=-A
    @WALL_PATTERN
    0;JMP

// Shift the white seam eight pixels.
(WALL_SHIFT)
    @257
    D=-A
    @WALL_PATTERN
    0;JMP

// Every fourth row is entirely white.
(WALL_MORTAR)
    D=0

// Prepare the pointer and horizontal word count.

(WALL_PATTERN)
    @pattern
    M=D
    @base
    D=M
    @pointer
    M=D
    @width
    D=M
    @counter
    M=D

// Paint across the row, then advance the base by 32.

(WALL_WORD)
    @pattern
    D=M
    @pointer
    A=M
    M=D
    @pointer
    M=M+1
    @counter
    MD=M-1
    @WALL_WORD
    D;JGT
    @32
    D=A
    @base
    M=D+M
    @wallRow
    M=M+1
    @height
    MD=M-1
    @WALL_ROW
    D;JGT

    // Resume execution at the caller's saved label.
    @returnAddress
    A=M
    0;JMP

// ------------------------------------------------------------
// DRAW_PILLAR | Draw a 32 x 40 Greek pillar.
// Inputs: base (top-left word), returnAddress.
// Process: select cap, shoulder or shaft, paint two words per row.
// Changes: base, pillarRow, leftPattern, rightPattern.
// ------------------------------------------------------------

(DRAW_PILLAR)
    @0
    D=A
    @pillarRow
    M=D

// Select cap, shoulder or fluted shaft according to row.

(PILLAR_ROW)
    @pillarRow
    D=M
    @4
    D=D-A
    @PILLAR_CAP
    D;JLT
    @pillarRow
    D=M
    @36
    D=D-A
    @PILLAR_CAP
    D;JGE
    @pillarRow
    D=M
    @7
    D=D-A
    @PILLAR_SHOULDER
    D;JLT
    @pillarRow
    D=M
    @33
    D=D-A
    @PILLAR_SHOULDER
    D;JGE
    @30464
    D=A
    @leftPattern
    M=D
    @247
    D=A
    @rightPattern
    M=D
    @PILLAR_PAINT
    0;JMP

(PILLAR_SHOULDER)
    @16
    D=-A
    @leftPattern
    M=D
    @4095
    D=A
    @rightPattern
    M=D
    @PILLAR_PAINT
    0;JMP

(PILLAR_CAP)
    @1
    D=-A
    @leftPattern
    M=D
    @1
    D=-A
    @rightPattern
    M=D

// Paint the two adjacent words and advance to the next row.

(PILLAR_PAINT)
    @leftPattern
    D=M
    @base
    A=M
    M=D
    @rightPattern
    D=M
    @base
    A=M+1       // Second word in the same screen row
    M=D
    @32
    D=A
    @base
    M=D+M
    @pillarRow
    MD=M+1
    @40
    D=D-A
    @PILLAR_ROW
    D;JLT

    // Resume execution at the caller's saved label.
    @returnAddress
    A=M
    0;JMP

// ------------------------------------------------------------
// COPY_ROW | Repeat a bitmap row vertically.
// Inputs: base (source row), width (words), height (extra rows),
//         returnAddress. Width and height must be positive.
// Process: read each source word and copy it into the next row.
// Changes: height, destination, source, pointer, counter.
// ------------------------------------------------------------

(COPY_ROW)
    @32
    D=A
    @base
    D=D+M
    @destination
    M=D

// Reset source and destination pointers for this copy.

(COPY_NEXT_ROW)
    @base
    D=M
    @source
    M=D
    @destination
    D=M
    @pointer
    M=D
    @width
    D=M
    @counter
    M=D

// Copy a word, then advance both pointers.

(COPY_WORD)
    @source
    A=M
    D=M
    @pointer
    A=M
    M=D
    @source
    M=M+1
    @pointer
    M=M+1
    @counter
    MD=M-1
    @COPY_WORD
    D;JGT
    @32
    D=A
    @destination
    M=D+M
    @height
    MD=M-1
    @COPY_NEXT_ROW
    D;JGT

    // Resume execution at the caller's saved label.
    @returnAddress
    A=M
    0;JMP

// ------------------------------------------------------------
// OVERLAY_COLUMN | Add a repeated vertical decoration.
// Inputs: pointer (first word), pattern, counter (positive row count),
//         returnAddress. OR preserves existing black pixels.
// Changes: pointer, counter.
// ------------------------------------------------------------

(OVERLAY_COLUMN)
    @pattern
    D=M
    @pointer
    A=M
    M=D|M       // Combine new and existing black pixels
    @32
    D=A
    @pointer
    M=D+M
    @counter
    MD=M-1
    @OVERLAY_COLUMN
    D;JGT

    // Resume execution at the caller's saved label.
    @returnAddress
    A=M
    0;JMP

// ------------------------------------------------------------
// DRAW_PLAYER | Render Theseus as a 16 x 16 sprite.
// Inputs: playerPosition (word-aligned top-left), returnAddress.
// Process: write a bitmap pattern, advance 32 words, repeat.
// Changes: pointer. playerPosition remains unchanged.
// Each write replaces all 16 pixels, including white pixels.
// ------------------------------------------------------------

(DRAW_PLAYER)
    @playerPosition
    D=M
    @pointer
    M=D

    // Row 01: Helmet top
    @224
    D=A         // Remember the pixel pattern
    @pointer
    A=M         // Retrieve the screen address
    M=D         // Paint all 16 pixels
    @32
    D=A
    @pointer
    M=D+M

    // Row 02: Helmet crest
    @496
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M

    // Row 03: Helmet
    @1016
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M

    // Row 04: Face
    @856
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M

    // Row 05: Helmet and sword tip
    @31752
    D=-A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M

    // Row 06: Neck and sword
    @16624
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M

    // Row 07: Shoulders
    @9212
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M

    // Row 08: Arms
    @6142
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M

    // Row 09: Shield and sword
    @4063
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M

    // Row 10: Shield and torso
    @991
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M

    // Row 11: Armor
    @1023
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M

    // Row 12: Waist
    @510
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M

    // Row 13: Upper legs
    @216
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M

    // Row 14: Legs
    @216
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M

    // Row 15: Lower legs
    @216
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M

    // Row 16: Feet
    @476
    D=A
    @pointer
    A=M
    M=D

    // Resume execution at the caller's saved label.
    @returnAddress
    A=M
    0;JMP


// DRAW_SPIKES | Draw a vertical strip of 16x16 spike tiles.
// Inputs: base, trapTiles, returnAddress. Changes base, trapTiles, pointer.
(DRAW_SPIKES)
    @base
    D=M
    @pointer
    M=D
    @32
    D=A
    @pointer
    M=D+M
    @32
    D=A
    @pointer
    M=D+M
    @2056
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M
    @2056
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M
    @2056
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M
    @7196
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M
    @7196
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M
    @7196
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M
    @15934
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M
    @15934
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M
    @15934
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M
    @32639
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M
    @32639
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M
    @32639
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M
    @32639
    D=A
    @pointer
    A=M
    M=D
    @32
    D=A
    @pointer
    M=D+M
    @512
    D=A
    @base
    M=D+M
    @trapTiles
    MD=M-1
    @DRAW_SPIKES
    D;JGT
    @returnAddress
    A=M
    0;JMP
