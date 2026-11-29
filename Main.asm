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

// ------------------------------------------------------------
// 03 | Greek pillars
// ------------------------------------------------------------
// Set the top-left address for each of the four pillars.
// Each call draws a 32 x 40 pixel pillar using the same bitmap patterns.

// Pillar 1: upper left.
    @19208
    D=A
    @base
    M=D

    @PILLAR_1_DONE
    D=A
    @returnAddress
    M=D
    @DRAW_PILLAR
    0;JMP

(PILLAR_1_DONE)

// Pillar 2: upper right.
    @19222
    D=A
    @base
    M=D

    @PILLAR_2_DONE
    D=A
    @returnAddress
    M=D
    @DRAW_PILLAR
    0;JMP

(PILLAR_2_DONE)

// Pillar 3: lower left.
    @22280
    D=A
    @base
    M=D

    @PILLAR_3_DONE
    D=A
    @returnAddress
    M=D
    @DRAW_PILLAR
    0;JMP

(PILLAR_3_DONE)

// Pillar 4: lower right.
    @22294
    D=A
    @base
    M=D

    @PILLAR_4_DONE
    D=A
    @returnAddress
    M=D
    @DRAW_PILLAR
    0;JMP

(PILLAR_4_DONE)

// ------------------------------------------------------------
// 04 | Entrance Hall label
// ------------------------------------------------------------
// Paint seven bitmap rows, each spanning ten screen words.
// COPY_ROW duplicates each row once to produce 2x-high letters.
// Horizontal scaling is already encoded in the decimal patterns.
// HALL row 1
    @24584
    D=-A
    @16971
    M=D
    @1663
    D=-A
    @16972
    M=D
    @32671
    D=A
    @16973
    M=D
    @30752
    D=-A
    @16974
    M=D
    @7807
    D=-A
    @16975
    M=D
    @97
    D=-A
    @16976
    M=D
    @32767
    D=-A
    @16977
    M=D
    @7807
    D=-A
    @16978
    M=D
    @391
    D=A
    @16979
    M=D
    @24
    D=A
    @16980
    M=D
    @16971
    D=A
    @base
    M=D
    @10
    D=A
    @width
    M=D
    @1
    D=A
    @height
    M=D

    @HALL_1_DONE
    D=A
    @returnAddress
    M=D
    @COPY_ROW
    0;JMP

(HALL_1_DONE)
// HALL row 2
    @32744
    D=-A
    @17035
    M=D
    @32377
    D=-A
    @17036
    M=D
    @32383
    D=-A
    @17037
    M=D
    @26599
    D=-A
    @17038
    M=D
    @6535
    D=A
    @17039
    M=D
    @384
    D=A
    @17040
    M=D
    @32767
    D=A
    D=D+1
    @17041
    M=D
    @6529
    D=A
    @17042
    M=D
    @408
    D=A
    @17043
    M=D
    @24
    D=A
    @17044
    M=D
    @17035
    D=A
    @base
    M=D
    @10
    D=A
    @width
    M=D
    @1
    D=A
    @height
    M=D

    @HALL_2_DONE
    D=A
    @returnAddress
    M=D
    @COPY_ROW
    0;JMP

(HALL_2_DONE)
// HALL row 3
    @32744
    D=-A
    @17099
    M=D
    @32377
    D=-A
    @17100
    M=D
    @32383
    D=-A
    @17101
    M=D
    @26599
    D=-A
    @17102
    M=D
    @6535
    D=A
    @17103
    M=D
    @384
    D=A
    @17104
    M=D
    @32767
    D=A
    D=D+1
    @17105
    M=D
    @6529
    D=A
    @17106
    M=D
    @408
    D=A
    @17107
    M=D
    @24
    D=A
    @17108
    M=D
    @17099
    D=A
    @base
    M=D
    @10
    D=A
    @width
    M=D
    @1
    D=A
    @height
    M=D

    @HALL_3_DONE
    D=A
    @returnAddress
    M=D
    @COPY_ROW
    0;JMP

(HALL_3_DONE)
// HALL row 4
    @30728
    D=-A
    @17163
    M=D
    @32359
    D=-A
    @17164
    M=D
    @32641
    D=A
    @17165
    M=D
    @24584
    D=-A
    @17166
    M=D
    @6553
    D=A
    @17167
    M=D
    @32640
    D=A
    @17168
    M=D
    @32767
    D=A
    D=D+1
    @17169
    M=D
    @1537
    D=-A
    @17170
    M=D
    @415
    D=A
    @17171
    M=D
    @24
    D=A
    @17172
    M=D
    @17163
    D=A
    @base
    M=D
    @10
    D=A
    @width
    M=D
    @1
    D=A
    @height
    M=D

    @HALL_4_DONE
    D=A
    @returnAddress
    M=D
    @COPY_ROW
    0;JMP

(HALL_4_DONE)
// HALL row 5
    @32744
    D=-A
    @17227
    M=D
    @32287
    D=-A
    @17228
    M=D
    @6529
    D=A
    @17229
    M=D
    @26600
    D=-A
    @17230
    M=D
    @6625
    D=A
    @17231
    M=D
    @384
    D=A
    @17232
    M=D
    @32767
    D=A
    D=D+1
    @17233
    M=D
    @6529
    D=A
    @17234
    M=D
    @408
    D=A
    @17235
    M=D
    @24
    D=A
    @17236
    M=D
    @17227
    D=A
    @base
    M=D
    @10
    D=A
    @width
    M=D
    @1
    D=A
    @height
    M=D

    @HALL_5_DONE
    D=A
    @returnAddress
    M=D
    @COPY_ROW
    0;JMP

(HALL_5_DONE)
// HALL row 6
    @32744
    D=-A
    @17291
    M=D
    @32287
    D=-A
    @17292
    M=D
    @24961
    D=A
    @17293
    M=D
    @26600
    D=-A
    @17294
    M=D
    @6625
    D=A
    @17295
    M=D
    @384
    D=A
    @17296
    M=D
    @32767
    D=A
    D=D+1
    @17297
    M=D
    @6529
    D=A
    @17298
    M=D
    @408
    D=A
    @17299
    M=D
    @24
    D=A
    @17300
    M=D
    @17291
    D=A
    @base
    M=D
    @10
    D=A
    @width
    M=D
    @1
    D=A
    @height
    M=D

    @HALL_6_DONE
    D=A
    @returnAddress
    M=D
    @COPY_ROW
    0;JMP

(HALL_6_DONE)
// HALL row 7
    @24584
    D=-A
    @17355
    M=D
    @32383
    D=-A
    @17356
    M=D
    @32383
    D=-A
    @17357
    M=D
    @26599
    D=-A
    @17358
    M=D
    @7807
    D=-A
    @17359
    M=D
    @97
    D=-A
    @17360
    M=D
    @32767
    D=-A
    @17361
    M=D
    @6529
    D=A
    @17362
    M=D
    @104
    D=-A
    @17363
    M=D
    @8185
    D=A
    @17364
    M=D
    @17355
    D=A
    @base
    M=D
    @10
    D=A
    @width
    M=D
    @1
    D=A
    @height
    M=D

    @HALL_7_DONE
    D=A
    @returnAddress
    M=D
    @COPY_ROW
    0;JMP

(HALL_7_DONE)

// ------------------------------------------------------------
// 05 | Game title
// ------------------------------------------------------------
// Paint the seven bitmap rows of the large title.
// COPY_ROW adds three copies beneath each source row for 4x height.
// The horizontal pixel patterns are already scaled.
// TITLE row 1
    @16384
    D=-A
    @17674
    M=D
    @1
    D=-A
    @17675
    M=D
    @963
    D=A
    @17676
    M=D
    @15424
    D=-A
    @17677
    M=D
    @1
    D=-A
    @17678
    M=D
    @1021
    D=-A
    @17679
    M=D
    @15361
    D=-A
    @17680
    M=D
    @1
    D=-A
    @17681
    M=D
    @963
    D=A
    @17682
    M=D
    @960
    D=A
    @17683
    M=D
    @4
    D=-A
    @17684
    M=D
    @3
    D=A
    @17685
    M=D
    @17674
    D=A
    @base
    M=D
    @12
    D=A
    @width
    M=D
    @3
    D=A
    @height
    M=D

    @TITLE_1_DONE
    D=A
    @returnAddress
    M=D
    @COPY_ROW
    0;JMP

(TITLE_1_DONE)
// TITLE row 2
    @960
    D=A
    @17803
    M=D
    @960
    D=A
    @17804
    M=D
    @15424
    D=-A
    @17805
    M=D
    @3
    D=A
    @17806
    M=D
    @960
    D=A
    @17807
    M=D
    @16384
    D=-A
    @17808
    M=D
    @3
    D=A
    @17809
    M=D
    @960
    D=A
    @17810
    M=D
    @15424
    D=-A
    @17811
    M=D
    @3
    D=A
    @17812
    M=D
    @17802
    D=A
    @base
    M=D
    @12
    D=A
    @width
    M=D
    @3
    D=A
    @height
    M=D

    @TITLE_2_DONE
    D=A
    @returnAddress
    M=D
    @COPY_ROW
    0;JMP

(TITLE_2_DONE)
// TITLE row 3
    @960
    D=A
    @17931
    M=D
    @960
    D=A
    @17932
    M=D
    @15424
    D=-A
    @17933
    M=D
    @3
    D=A
    @17934
    M=D
    @960
    D=A
    @17935
    M=D
    @16384
    D=-A
    @17936
    M=D
    @3
    D=A
    @17937
    M=D
    @960
    D=A
    @17938
    M=D
    @15424
    D=-A
    @17939
    M=D
    @3
    D=A
    @17940
    M=D
    @17930
    D=A
    @base
    M=D
    @12
    D=A
    @width
    M=D
    @3
    D=A
    @height
    M=D

    @TITLE_3_DONE
    D=A
    @returnAddress
    M=D
    @COPY_ROW
    0;JMP

(TITLE_3_DONE)
// TITLE row 4
    @960
    D=A
    @18059
    M=D
    @64
    D=-A
    @18060
    M=D
    @15361
    D=-A
    @18061
    M=D
    @16383
    D=A
    @18062
    M=D
    @1024
    D=-A
    @18063
    M=D
    @16321
    D=-A
    @18064
    M=D
    @16383
    D=A
    @18065
    M=D
    @960
    D=A
    @18066
    M=D
    @960
    D=A
    @18067
    M=D
    @16380
    D=A
    @18068
    M=D
    @18058
    D=A
    @base
    M=D
    @12
    D=A
    @width
    M=D
    @3
    D=A
    @height
    M=D

    @TITLE_4_DONE
    D=A
    @returnAddress
    M=D
    @COPY_ROW
    0;JMP

(TITLE_4_DONE)
// TITLE row 5
    @960
    D=A
    @18187
    M=D
    @960
    D=A
    @18188
    M=D
    @15424
    D=-A
    @18189
    M=D
    @3
    D=A
    @18190
    M=D
    @15424
    D=-A
    @18192
    M=D
    @3
    D=A
    @18193
    M=D
    @960
    D=A
    @18194
    M=D
    @960
    D=A
    @18195
    M=D
    @16384
    D=-A
    @18196
    M=D
    @3
    D=A
    @18197
    M=D
    @18186
    D=A
    @base
    M=D
    @12
    D=A
    @width
    M=D
    @3
    D=A
    @height
    M=D

    @TITLE_5_DONE
    D=A
    @returnAddress
    M=D
    @COPY_ROW
    0;JMP

(TITLE_5_DONE)
// TITLE row 6
    @960
    D=A
    @18315
    M=D
    @960
    D=A
    @18316
    M=D
    @15424
    D=-A
    @18317
    M=D
    @3
    D=A
    @18318
    M=D
    @15424
    D=-A
    @18320
    M=D
    @3
    D=A
    @18321
    M=D
    @960
    D=A
    @18322
    M=D
    @960
    D=A
    @18323
    M=D
    @16384
    D=-A
    @18324
    M=D
    @3
    D=A
    @18325
    M=D
    @18314
    D=A
    @base
    M=D
    @12
    D=A
    @width
    M=D
    @3
    D=A
    @height
    M=D

    @TITLE_6_DONE
    D=A
    @returnAddress
    M=D
    @COPY_ROW
    0;JMP

(TITLE_6_DONE)
// TITLE row 7
    @960
    D=A
    @18443
    M=D
    @960
    D=A
    @18444
    M=D
    @15424
    D=-A
    @18445
    M=D
    @1
    D=-A
    @18446
    M=D
    @61
    D=-A
    @18447
    M=D
    @16321
    D=-A
    @18448
    M=D
    @1
    D=-A
    @18449
    M=D
    @1021
    D=-A
    @18450
    M=D
    @16321
    D=-A
    @18451
    M=D
    @16383
    D=A
    @18452
    M=D
    @18442
    D=A
    @base
    M=D
    @12
    D=A
    @width
    M=D
    @3
    D=A
    @height
    M=D

    @TITLE_7_DONE
    D=A
    @returnAddress
    M=D
    @COPY_ROW
    0;JMP

(TITLE_7_DONE)

// ------------------------------------------------------------
// 06 | Exit doorway (shared by both rooms)
(DRAW_EXIT)
// ------------------------------------------------------------
// Exit opening: clear 48 words down the right wall.
    @19743
    D=A
    @pointer
    M=D
    @48
    D=A
    @counter
    M=D

(EXIT_OPENING)
    @pointer
    A=M
    M=0         // Erase the right-wall word
    @32
    D=A
    @pointer
    M=D+M
    @counter
    MD=M-1
    @EXIT_OPENING
    D;JGT

// Paint the EXIT label, frame and arrow over the background.
// OR adds black pixels without clearing the existing stone pattern.
// Repeated vertical strips use OVERLAY_COLUMN.
    @29728
    D=-A
    @19101
    M=D|M
    @30688
    D=-A
    @19133
    M=D|M
    @20512
    D=A
    @19165
    M=D|M
    @8672
    D=A
    @19197
    M=D|M
    @20512
    D=A
    @19229
    M=D|M
    @30688
    D=-A
    @19261
    M=D|M
    @29728
    D=-A
    @19293
    M=D|M
    @19613
    D=A
    @pointer
    M=D
    @4
    D=A
    @counter
    M=D
    @256
    D=-A
    @pattern
    M=D

    @EXIT_29_100_DONE
    D=A
    @returnAddress
    M=D
    @OVERLAY_COLUMN
    0;JMP

(EXIT_29_100_DONE)
    @19741
    D=A
    @pointer
    M=D
    @8
    D=A
    @counter
    M=D
    @255
    D=A
    @pattern
    M=D

    @EXIT_29_104_DONE
    D=A
    @returnAddress
    M=D
    @OVERLAY_COLUMN
    0;JMP

(EXIT_29_104_DONE)
    @20477
    D=A
    @pointer
    M=D
    @2
    D=A
    @counter
    M=D
    @4096
    D=-A
    @pattern
    M=D

    @EXIT_29_127_DONE
    D=A
    @returnAddress
    M=D
    @OVERLAY_COLUMN
    0;JMP

(EXIT_29_127_DONE)
    @21021
    D=A
    @pointer
    M=D
    @8
    D=A
    @counter
    M=D
    @255
    D=A
    @pattern
    M=D

    @EXIT_29_144_DONE
    D=A
    @returnAddress
    M=D
    @OVERLAY_COLUMN
    0;JMP

(EXIT_29_144_DONE)
    @21277
    D=A
    @pointer
    M=D
    @4
    D=A
    @counter
    M=D
    @256
    D=-A
    @pattern
    M=D

    @EXIT_29_152_DONE
    D=A
    @returnAddress
    M=D
    @OVERLAY_COLUMN
    0;JMP

(EXIT_29_152_DONE)
    @4030
    D=A
    @19102
    M=D|M
    @19134
    D=A
    @pointer
    M=D
    @5
    D=A
    @counter
    M=D
    @520
    D=A
    @pattern
    M=D

    @EXIT_30_85_DONE
    D=A
    @returnAddress
    M=D
    @OVERLAY_COLUMN
    0;JMP

(EXIT_30_85_DONE)
    @574
    D=A
    @19294
    M=D|M
    @19486
    D=A
    @pointer
    M=D
    @8
    D=A
    @counter
    M=D
    @1
    D=-A
    @pattern
    M=D

    @EXIT_30_96_DONE
    D=A
    @returnAddress
    M=D
    @OVERLAY_COLUMN
    0;JMP

(EXIT_30_96_DONE)
    @128
    D=A
    @20286
    M=D|M
    @256
    D=A
    @20318
    M=D|M
    @512
    D=A
    @20350
    M=D|M
    @1024
    D=A
    @20382
    M=D|M
    @2048
    D=A
    @20414
    M=D|M
    @4096
    D=A
    @20446
    M=D|M
    @20478
    D=A
    @pointer
    M=D
    @2
    D=A
    @counter
    M=D
    @16383
    D=A
    @pattern
    M=D

    @EXIT_30_127_DONE
    D=A
    @returnAddress
    M=D
    @OVERLAY_COLUMN
    0;JMP

(EXIT_30_127_DONE)
    @4096
    D=A
    @20542
    M=D|M
    @2048
    D=A
    @20574
    M=D|M
    @1024
    D=A
    @20606
    M=D|M
    @512
    D=A
    @20638
    M=D|M
    @256
    D=A
    @20670
    M=D|M
    @128
    D=A
    @20702
    M=D|M
    @21278
    D=A
    @pointer
    M=D
    @8
    D=A
    @counter
    M=D
    @1
    D=-A
    @pattern
    M=D

    @EXIT_30_152_DONE
    D=A
    @returnAddress
    M=D
    @OVERLAY_COLUMN
    0;JMP

(EXIT_30_152_DONE)
    @19487
    D=A
    @pointer
    M=D
    @4
    D=A
    @counter
    M=D
    @1
    D=-A
    @pattern
    M=D

    @EXIT_31_96_DONE
    D=A
    @returnAddress
    M=D
    @OVERLAY_COLUMN
    0;JMP

(EXIT_31_96_DONE)
    @21407
    D=A
    @pointer
    M=D
    @4
    D=A
    @counter
    M=D
    @1
    D=-A
    @pattern
    M=D

    @EXIT_31_156_DONE
    D=A
    @returnAddress
    M=D
    @OVERLAY_COLUMN
    0;JMP

(EXIT_31_156_DONE)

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
// ------------------------------------------------------------
// 09 | Labyrinth layout
// Five staggered walls force the player to alternate between upper and lower passages.
(LABYRINTH)
// Header divider: connect the upper maze walls without covering the title.
// y=32, x=16, width=30 words, height=16 pixels.
    @17409
    D=A
    @base
    M=D
    @30
    D=A
    @width
    M=D
    @16
    D=A
    @height
    M=D
    @MAZE_HEADER_DONE
    D=A
    @returnAddress
    M=D
    @DRAW_WALL
    0;JMP
(MAZE_HEADER_DONE)

// Maze wall 1: x=128, y=48, height=144.
    @17928
    D=A
    @base
    M=D
    @1
    D=A
    @width
    M=D
    @144
    D=A
    @height
    M=D
    @MAZE_WALL_1_DONE
    D=A
    @returnAddress
    M=D
    @DRAW_WALL
    0;JMP
(MAZE_WALL_1_DONE)

// Maze wall 2: x=192, y=96, height=144.
    @19468
    D=A
    @base
    M=D
    @1
    D=A
    @width
    M=D
    @144
    D=A
    @height
    M=D
    @MAZE_WALL_2_DONE
    D=A
    @returnAddress
    M=D
    @DRAW_WALL
    0;JMP
(MAZE_WALL_2_DONE)

// Maze wall 3: x=256, y=48, height=144.
    @17936
    D=A
    @base
    M=D
    @1
    D=A
    @width
    M=D
    @144
    D=A
    @height
    M=D
    @MAZE_WALL_3_DONE
    D=A
    @returnAddress
    M=D
    @DRAW_WALL
    0;JMP
(MAZE_WALL_3_DONE)

// Maze wall 4: x=320, y=96, height=144.
    @19476
    D=A
    @base
    M=D
    @1
    D=A
    @width
    M=D
    @144
    D=A
    @height
    M=D
    @MAZE_WALL_4_DONE
    D=A
    @returnAddress
    M=D
    @DRAW_WALL
    0;JMP
(MAZE_WALL_4_DONE)

// Maze wall 5: x=384, y=48, height=144.
    @17944
    D=A
    @base
    M=D
    @1
    D=A
    @width
    M=D
    @144
    D=A
    @height
    M=D
    @MAZE_WALL_5_DONE
    D=A
    @returnAddress
    M=D
    @DRAW_WALL
    0;JMP
(MAZE_WALL_5_DONE)

// Labyrinth title: bitmap row 1.
    @24584
    D=-A
    @16971
    M=D
    @1663
    D=-A
    @16972
    M=D
    @31
    D=A
    @16973
    M=D
    @24
    D=A
    @16974
    M=D
    @1922
    D=-A
    @16975
    M=D
    @32377
    D=-A
    @16976
    M=D
    @30727
    D=-A
    @16977
    M=D
    @6655
    D=A
    @16978
    M=D
    @104
    D=-A
    @16979
    M=D
    @6169
    D=A
    @16980
    M=D
    @16971
    D=A
    @base
    M=D
    @10
    D=A
    @width
    M=D
    @1
    D=A
    @height
    M=D
    @MAZE_TITLE_0_DONE
    D=A
    @returnAddress
    M=D
    @COPY_ROW
    0;JMP
(MAZE_TITLE_0_DONE)

// Labyrinth title: bitmap row 2.
    @32384
    D=-A
    @17035
    M=D
    @6529
    D=A
    @17036
    M=D
    @32744
    D=-A
    @17038
    M=D
    @6529
    D=A
    @17039
    M=D
    @32360
    D=-A
    @17040
    M=D
    @6169
    D=A
    @17041
    M=D
    @30744
    D=A
    @17042
    M=D
    @6168
    D=A
    @17043
    M=D
    @6168
    D=A
    @17044
    M=D
    @17035
    D=A
    @base
    M=D
    @10
    D=A
    @width
    M=D
    @1
    D=A
    @height
    M=D
    @MAZE_TITLE_1_DONE
    D=A
    @returnAddress
    M=D
    @COPY_ROW
    0;JMP
(MAZE_TITLE_1_DONE)

// Labyrinth title: bitmap row 3.
    @32384
    D=-A
    @17099
    M=D
    @6529
    D=A
    @17100
    M=D
    @32744
    D=-A
    @17102
    M=D
    @6529
    D=A
    @17103
    M=D
    @26136
    D=A
    @17104
    M=D
    @6168
    D=A
    @17105
    M=D
    @30744
    D=A
    @17106
    M=D
    @6168
    D=A
    @17107
    M=D
    @6168
    D=A
    @17108
    M=D
    @17099
    D=A
    @base
    M=D
    @10
    D=A
    @width
    M=D
    @1
    D=A
    @height
    M=D
    @MAZE_TITLE_2_DONE
    D=A
    @returnAddress
    M=D
    @COPY_ROW
    0;JMP
(MAZE_TITLE_2_DONE)

// Labyrinth title: bitmap row 4.
    @32384
    D=-A
    @17163
    M=D
    @1537
    D=-A
    @17164
    M=D
    @7
    D=A
    @17165
    M=D
    @32744
    D=-A
    @17166
    M=D
    @1537
    D=-A
    @17167
    M=D
    @6151
    D=A
    @17168
    M=D
    @2040
    D=A
    @17169
    M=D
    @26600
    D=-A
    @17170
    M=D
    @6169
    D=A
    @17171
    M=D
    @8184
    D=A
    @17172
    M=D
    @17163
    D=A
    @base
    M=D
    @10
    D=A
    @width
    M=D
    @1
    D=A
    @height
    M=D
    @MAZE_TITLE_3_DONE
    D=A
    @returnAddress
    M=D
    @COPY_ROW
    0;JMP
(MAZE_TITLE_3_DONE)

// Labyrinth title: bitmap row 5.
    @32384
    D=-A
    @17227
    M=D
    @6529
    D=A
    @17228
    M=D
    @32744
    D=-A
    @17230
    M=D
    @6529
    D=A
    @17231
    M=D
    @6168
    D=A
    @17232
    M=D
    @408
    D=A
    @17233
    M=D
    @6168
    D=A
    @17234
    M=D
    @6174
    D=A
    @17235
    M=D
    @6168
    D=A
    @17236
    M=D
    @17227
    D=A
    @base
    M=D
    @10
    D=A
    @width
    M=D
    @1
    D=A
    @height
    M=D
    @MAZE_TITLE_4_DONE
    D=A
    @returnAddress
    M=D
    @COPY_ROW
    0;JMP
(MAZE_TITLE_4_DONE)

// Labyrinth title: bitmap row 6.
    @32384
    D=-A
    @17291
    M=D
    @6529
    D=A
    @17292
    M=D
    @32744
    D=-A
    @17294
    M=D
    @6529
    D=A
    @17295
    M=D
    @6168
    D=A
    @17296
    M=D
    @1560
    D=A
    @17297
    M=D
    @6168
    D=A
    @17298
    M=D
    @6174
    D=A
    @17299
    M=D
    @6168
    D=A
    @17300
    M=D
    @17291
    D=A
    @base
    M=D
    @10
    D=A
    @width
    M=D
    @1
    D=A
    @height
    M=D
    @MAZE_TITLE_5_DONE
    D=A
    @returnAddress
    M=D
    @COPY_ROW
    0;JMP
(MAZE_TITLE_5_DONE)

// Labyrinth title: bitmap row 7.
    @32384
    D=-A
    @17355
    M=D
    @1663
    D=-A
    @17356
    M=D
    @31
    D=A
    @17357
    M=D
    @24584
    D=-A
    @17358
    M=D
    @1663
    D=-A
    @17359
    M=D
    @6151
    D=A
    @17360
    M=D
    @26600
    D=-A
    @17361
    M=D
    @6655
    D=A
    @17362
    M=D
    @6168
    D=A
    @17363
    M=D
    @6168
    D=A
    @17364
    M=D
    @17355
    D=A
    @base
    M=D
    @10
    D=A
    @width
    M=D
    @1
    D=A
    @height
    M=D
    @MAZE_TITLE_6_DONE
    D=A
    @returnAddress
    M=D
    @COPY_ROW
    0;JMP
(MAZE_TITLE_6_DONE)

    @DRAW_EXIT
    0;JMP
// 10 | Trap control: adapted from Ani's CHECK_TRAP and death counter.
// Columns 7,19 have safe rows 112 and 128; columns 13,25 have
// safe rows 160 and 176. Only room 3 uses these coordinates.
(CHECK_TRAP)
    @row
    D=M
    @48
    D=D-A
    @CHECK_SOLID
    D;JLT
    @col
    D=M
    @7
    D=D-A
    @TRAP_A
    D;JEQ
    @col
    D=M
    @19
    D=D-A
    @TRAP_A
    D;JEQ
    @col
    D=M
    @13
    D=D-A
    @TRAP_B
    D;JEQ
    @col
    D=M
    @25
    D=D-A
    @CHECK_SOLID
    D;JNE
(TRAP_B)
    @160
    D=A
    @safeStart
    M=D
    @TRAP_GAP
    0;JMP
(TRAP_A)
    @112
    D=A
    @safeStart
    M=D
(TRAP_GAP)
    @row
    D=M
    @safeStart
    D=D-M
    @TRAP_HIT
    D;JLT
    @32
    D=D-A
    @TRAP_HIT
    D;JGE
    @CHECK_SOLID
    0;JMP
(TRAP_HIT)
    @deaths
    M=M+1
    @LOAD_ROOM
    0;JMP
// 11 | Chamber of Traps layout
(TRAP_CHAMBER)
// Stone divider: x=16, y=32, width=30 words, height=16 pixels.
    @17409
    D=A
    @base
    M=D
    @30
    D=A
    @width
    M=D
    @16
    D=A
    @height
    M=D
    @TRAP_HEADER_DONE
    D=A
    @returnAddress
    M=D
    @DRAW_WALL
    0;JMP
(TRAP_HEADER_DONE)
// Spike strip at column 7, rows 48 to 111.
    @17927
    D=A
    @base
    M=D
    @4
    D=A
    @trapTiles
    M=D
    @SPIKE_DONE_0
    D=A
    @returnAddress
    M=D
    @DRAW_SPIKES
    0;JMP
(SPIKE_DONE_0)
// Spike strip at column 7, rows 144 to 239.
    @20999
    D=A
    @base
    M=D
    @6
    D=A
    @trapTiles
    M=D
    @SPIKE_DONE_1
    D=A
    @returnAddress
    M=D
    @DRAW_SPIKES
    0;JMP
(SPIKE_DONE_1)
// Spike strip at column 13, rows 48 to 159.
    @17933
    D=A
    @base
    M=D
    @7
    D=A
    @trapTiles
    M=D
    @SPIKE_DONE_2
    D=A
    @returnAddress
    M=D
    @DRAW_SPIKES
    0;JMP
(SPIKE_DONE_2)
// Spike strip at column 13, rows 192 to 239.
    @22541
    D=A
    @base
    M=D
    @3
    D=A
    @trapTiles
    M=D
    @SPIKE_DONE_3
    D=A
    @returnAddress
    M=D
    @DRAW_SPIKES
    0;JMP
(SPIKE_DONE_3)
// Spike strip at column 19, rows 48 to 111.
    @17939
    D=A
    @base
    M=D
    @4
    D=A
    @trapTiles
    M=D
    @SPIKE_DONE_4
    D=A
    @returnAddress
    M=D
    @DRAW_SPIKES
    0;JMP
(SPIKE_DONE_4)
// Spike strip at column 19, rows 144 to 239.
    @21011
    D=A
    @base
    M=D
    @6
    D=A
    @trapTiles
    M=D
    @SPIKE_DONE_5
    D=A
    @returnAddress
    M=D
    @DRAW_SPIKES
    0;JMP
(SPIKE_DONE_5)
// Spike strip at column 25, rows 48 to 159.
    @17945
    D=A
    @base
    M=D
    @7
    D=A
    @trapTiles
    M=D
    @SPIKE_DONE_6
    D=A
    @returnAddress
    M=D
    @DRAW_SPIKES
    0;JMP
(SPIKE_DONE_6)
// Spike strip at column 25, rows 192 to 239.
    @22553
    D=A
    @base
    M=D
    @3
    D=A
    @trapTiles
    M=D
    @SPIKE_DONE_7
    D=A
    @returnAddress
    M=D
    @DRAW_SPIKES
    0;JMP
(SPIKE_DONE_7)
    @25080
    D=A
    @16938
    M=D
    @16970
    M=D
    @1952
    D=-A
    @16939
    M=D
    @16971
    M=D
    @24673
    D=A
    @16940
    M=D
    @16972
    M=D
    @7682
    D=-A
    @16941
    M=D
    @16973
    M=D
    @385
    D=-A
    @16942
    M=D
    @16974
    M=D
    @1
    D=A
    @16943
    M=D
    @16975
    M=D
    @7688
    D=-A
    @16944
    M=D
    @16976
    M=D
    @127
    D=A
    @16945
    M=D
    @16977
    M=D
    @32736
    D=A
    @16946
    M=D
    @16978
    M=D
    @32258
    D=-A
    @16947
    M=D
    @16979
    M=D
    @481
    D=-A
    @16948
    M=D
    @16980
    M=D
    @32641
    D=A
    @16949
    M=D
    @16981
    M=D
    @26118
    D=A
    @17002
    M=D
    @17034
    M=D
    @1632
    D=A
    @17003
    M=D
    @17035
    M=D
    @31206
    D=A
    @17004
    M=D
    @17036
    M=D
    @26118
    D=A
    @17005
    M=D
    @17037
    M=D
    @1536
    D=A
    @17006
    M=D
    @17038
    M=D
    @6
    D=A
    @17007
    M=D
    @17039
    M=D
    @26118
    D=A
    @17008
    M=D
    @17040
    M=D
    @1536
    D=A
    @17010
    M=D
    @17042
    M=D
    @26118
    D=A
    @17011
    M=D
    @17043
    M=D
    @1632
    D=A
    @17012
    M=D
    @17044
    M=D
    @102
    D=A
    @17013
    M=D
    @17045
    M=D
    @24582
    D=A
    @17066
    M=D
    @17098
    M=D
    @1632
    D=A
    @17067
    M=D
    @17099
    M=D
    @26214
    D=A
    @17068
    M=D
    @17100
    M=D
    @26118
    D=A
    @17069
    M=D
    @17101
    M=D
    @1536
    D=A
    @17070
    M=D
    @17102
    M=D
    @6
    D=A
    @17071
    M=D
    @17103
    M=D
    @26118
    D=A
    @17072
    M=D
    @17104
    M=D
    @1536
    D=A
    @17074
    M=D
    @17106
    M=D
    @26118
    D=A
    @17075
    M=D
    @17107
    M=D
    @1632
    D=A
    @17076
    M=D
    @17108
    M=D
    @102
    D=A
    @17077
    M=D
    @17109
    M=D
    @8186
    D=-A
    @17130
    M=D
    @17162
    M=D
    @385
    D=-A
    @17131
    M=D
    @17163
    M=D
    @26215
    D=A
    @17132
    M=D
    @17164
    M=D
    @7682
    D=-A
    @17133
    M=D
    @17165
    M=D
    @481
    D=-A
    @17134
    M=D
    @17166
    M=D
    @1
    D=A
    @17135
    M=D
    @17167
    M=D
    @6650
    D=-A
    @17136
    M=D
    @17168
    M=D
    @31
    D=A
    @17137
    M=D
    @17169
    M=D
    @1536
    D=A
    @17138
    M=D
    @17170
    M=D
    @7682
    D=-A
    @17139
    M=D
    @17171
    M=D
    @385
    D=-A
    @17140
    M=D
    @17172
    M=D
    @8065
    D=A
    @17141
    M=D
    @17173
    M=D
    @24582
    D=A
    @17194
    M=D
    @17226
    M=D
    @1632
    D=A
    @17195
    M=D
    @17227
    M=D
    @24678
    D=A
    @17196
    M=D
    @17228
    M=D
    @26118
    D=A
    @17197
    M=D
    @17229
    M=D
    @26112
    D=A
    @17198
    M=D
    @17230
    M=D
    @26118
    D=A
    @17200
    M=D
    @17232
    M=D
    @1536
    D=A
    @17202
    M=D
    @17234
    M=D
    @24678
    D=A
    @17203
    M=D
    @17235
    M=D
    @1632
    D=A
    @17204
    M=D
    @17236
    M=D
    @24576
    D=A
    @17205
    M=D
    @17237
    M=D
    @26118
    D=A
    @17258
    M=D
    @17290
    M=D
    @1632
    D=A
    @17259
    M=D
    @17291
    M=D
    @24678
    D=A
    @17260
    M=D
    @17292
    M=D
    @26118
    D=A
    @17261
    M=D
    @17293
    M=D
    @31232
    D=-A
    @17262
    M=D
    @17294
    M=D
    @1
    D=A
    @17263
    M=D
    @17295
    M=D
    @26118
    D=A
    @17264
    M=D
    @17296
    M=D
    @1536
    D=A
    @17266
    M=D
    @17298
    M=D
    @24966
    D=A
    @17267
    M=D
    @17299
    M=D
    @1632
    D=A
    @17268
    M=D
    @17300
    M=D
    @24576
    D=A
    @17269
    M=D
    @17301
    M=D
    @25080
    D=A
    @17322
    M=D
    @17354
    M=D
    @1632
    D=A
    @17323
    M=D
    @17355
    M=D
    @24678
    D=A
    @17324
    M=D
    @17356
    M=D
    @7682
    D=-A
    @17325
    M=D
    @17357
    M=D
    @1663
    D=A
    @17326
    M=D
    @17358
    M=D
    @6
    D=A
    @17327
    M=D
    @17359
    M=D
    @25080
    D=A
    @17328
    M=D
    @17360
    M=D
    @1536
    D=A
    @17330
    M=D
    @17362
    M=D
    @26118
    D=A
    @17331
    M=D
    @17363
    M=D
    @1632
    D=A
    @17332
    M=D
    @17364
    M=D
    @8160
    D=A
    @17333
    M=D
    @17365
    M=D
    @DRAW_EXIT
    0;JMP
